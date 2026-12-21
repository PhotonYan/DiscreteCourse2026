#!/usr/bin/env bash
# 交付前自动核查，对应《课程笔记整理准则》第四节第 3 条「六项硬验收」中
# 可以自动化的部分：源码正则扫描、编译日志、成品 PDF 目录与书签。
# 人工仍有不可替代的两项：抽读一段跨录像的难证，以及目视检查渲染图。
#
# 用法：
#   ./校验.sh                       # 在当前目录校验 *-讲义.tex 与 *.log、*.pdf
#   ./校验.sh 当前源码 课程名-讲义.tex
#   ./校验.sh --render              # 另外把目录与若干页渲染成 PNG 供目视检查
#
# 退出码：0 全部通过；1 有任一未通过。
set -uo pipefail

src_dir="."
main_tex=""
render=0
for arg in "$@"; do
  case "$arg" in
    --render) render=1 ;;
    -*) echo "未知选项：$arg" >&2; exit 2 ;;
    *.tex) main_tex="$arg" ;;
    *) src_dir="$arg" ;;
  esac
done
cd "$src_dir" || { echo "找不到目录 $src_dir" >&2; exit 2; }

if [ -z "$main_tex" ]; then
  for pat in '*-讲义.tex' '*-修订版-排印.tex' '*-修订版.tex' '*.tex'; do
    for f in ./$pat; do
      [ -f "$f" ] && { main_tex=${f#./}; break 2; }
    done
  done
fi
[ -n "$main_tex" ] && [ -f "$main_tex" ] || { echo "找不到主稿 .tex" >&2; exit 2; }

fail=0
ok()  { printf '  \033[32m通过\033[0m  %s\n' "$1"; }
bad() { printf '  \033[31m未过\033[0m  %s\n' "$1"; fail=1; }
warn(){ printf '  \033[33m提示\033[0m  %s\n' "$1"; }

echo "== 1. 源码扫描（$main_tex 所在目录的 .tex）"
python3 - "$main_tex" <<'PY'
import re, sys, pathlib
main = pathlib.Path(sys.argv[1])
files = sorted(p for p in main.parent.rglob('*.tex'))
files = [p for p in files if not any(part.startswith('.') or part.startswith('_')
         for part in p.parts)]

def strip_comment(line):
    i = 0
    while i < len(line):
        if line[i] == '\\':
            i += 2; continue
        if line[i] == '%':
            return line[:i]
        i += 1
    return line

circled = re.compile(r'[\u2460-\u24ff\u3251-\u32bf]')
meta = re.compile(r'老师说|老师讲|老师写|老师又|写在左板|写在右板|左板|右板|前一段录像|'
                  r'这段录像|录像中|录像里|手记补|板书上|黑板上|播放器时间|课间讲|片尾讲')
amb_num = re.compile(r'[0-9A-Za-z]\s*！')
amb_math = re.compile(r'\$[^$\n]*\$\s*[)）]?\s*[！!]')
display_env = re.compile(r'\\begin\{(align|align\*|gather|gather\*|equation|equation\*|'
                         r'eqnarray|eqnarray\*|multline|multline\*|split|cases)\}')
display_end = re.compile(r'\\end\{(align|align\*|gather|gather\*|equation|equation\*|'
                         r'eqnarray|eqnarray\*|multline|multline\*|split|cases)\}')

hits = {k: [] for k in ('歧义感叹号', '行间公式末尾感叹号', '圆圈数字', '元叙事残留')}
for path in files:
    display = 0
    for n, raw in enumerate(path.read_text(encoding='utf-8', errors='replace').splitlines(), 1):
        line = strip_comment(raw)
        if not line.strip():
            continue
        where = f'{path}:{n}'
        if amb_num.search(line) or amb_math.search(line):
            hits['歧义感叹号'].append((where, raw.strip()))
        if re.search(r'(?<!\\)\\\[', line):
            display = 1
        # 行间公式以 ASCII 感叹号收尾一律可疑：多半是点睛之笔误用，
        # 而真正的阶乘极少恰好落在行末。命中后人工判断，确认是阶乘就拆行或加花括号。
        if display and re.search(r'!\s*(\\\\)?\s*$', line):
            hits['行间公式末尾感叹号'].append((where, raw.strip()))
        if re.search(r'(?<!\\)\\\]', line):
            display = 0
        if display_env.search(line):
            display = 1
        if display_end.search(line):
            display = 0
        if circled.search(line):
            hits['圆圈数字'].append((where, raw.strip()))
        m = meta.search(line)
        if m and '顺手记住' not in line:
            hits['元叙事残留'].append((where, m.group(0)))

quote_hits = []
for path in files:
    text = '\n'.join(strip_comment(l) for l in
                     path.read_text(encoding='utf-8', errors='replace').splitlines())
    a = text.count('「'); b = text.count('“')
    if a and b:
        minor = '「' if a < b else '“'
        for n, raw in enumerate(path.read_text(encoding='utf-8', errors='replace').splitlines(), 1):
            line = strip_comment(raw)
            if minor in line:
                quote_hits.append((f'{path}:{n}', raw.strip()))

labels = {'歧义感叹号': '数字、字母、公式后的歧义感叹号',
          '行间公式末尾感叹号': '行间公式末尾非阶乘 ASCII 感叹号',
          '圆圈数字': '字体缺字的圆圈数字',
          '元叙事残留': '元叙事残留（老师说、写在左板、录像时间等）'}
total = 0
for key, name in labels.items():
    items = hits[key]
    total += len(items)
    if not items:
        print(f'  \033[32m通过\033[0m  {name} = 0')
    else:
        print(f'  \033[31m未过\033[0m  {name} = {len(items)}')
        for where, text in items[:12]:
            print(f'         {where}  {text[:90]}')
# 逐回校对，允许不同回目采用不同字数。
heads = 0
for path in files:
    if path.parent.name not in ('chapters', '正文'):
        continue
    src = '\n'.join(strip_comment(l) for l in path.read_text(encoding='utf-8').splitlines())
    if not re.search(r'\\chapter\s*\{', src):
        continue
    for match in re.finditer(r'\\chapter\s*\{([^{}]*)\}', src):
        heads += 1
        pair = re.split(r'\\quad(?![A-Za-z])', match.group(1))
        lens = [len(re.sub(r'[\s，。、：；！？「」“”]', '', p)) for p in pair]
        if len(pair) != 2 or not lens[0] or lens[0] != lens[1]:
            print(f'  未过  {path} 回目请用 \\quad 分隔两联，当前字数 {lens}')
            total += 1
if heads:
    print(f'  已检查 {heads} 回的上下联字数。')
if quote_hits:
    print(f'  \033[33m提示\033[0m  同一文件内混用「」与“”（{len(quote_hits)} 处少数风格，'
          f'确认是嵌套引用还是个别遗漏）')
    for where, text in quote_hits[:8]:
        print(f'         {where}  {text[:88]}')
else:
    print('  \033[32m通过\033[0m  全书引号风格一致')
sys.exit(0 if total == 0 else 1)
PY
[ $? -eq 0 ] || fail=1

echo
echo "== 2. 编译日志"
shopt -s nullglob
logs=( *.log )
if [ ${#logs[@]} -eq 0 ]; then
  bad "没有 .log，先编译（见 README 的 latexmk 命令）"
else
  for log in "${logs[@]}"; do
    errs=$(grep -c '^!' "$log")
    undef=$(grep -c 'There were undefined references\|Reference `.*undefined\|Citation `.*undefined' "$log")
    dup=$(grep -c 'multiply defined' "$log")
    miss=$(grep -c 'Missing character' "$log")
    over=$(grep -Ec 'Overfull \\[hv]box' "$log")
    token=$(grep -c 'Token not allowed in a PDF string' "$log")
    [ "$errs"  -eq 0 ] || bad "$log 编译错误 $errs 处"
    [ "$undef" -eq 0 ] || bad "$log 未定义引用 $undef 处"
    [ "$dup"   -eq 0 ] || bad "$log 重复定义标签 $dup 处"
    [ "$miss"  -eq 0 ] || bad "$log 缺字 $miss 处"
    [ "$over"  -eq 0 ] || bad "$log 溢框 $over 处"
    # 标题里带 $\sigma$、$L^p$ 时 hyperref 会报这条：书签文字照样正确，
    # 只是上下标被压平（σ、Lp），不影响导航，故只提示不判错。
    [ "$token" -eq 0 ] || warn "$log 书签标题含数学 $token 处，书签里上下标会被压平"
    if [ "$errs$undef$dup$miss$over" = "00000" ] && [ "$token" -eq 0 ]; then
      ok "$log 错误、引用、重复标签、缺字、溢框均为 0"
    fi
  done
fi

echo
echo "== 3. 成品 PDF"
command -v mutool >/dev/null || { echo "需要安装 MuPDF 的 mutool 才能检查成品" >&2; exit 1; }
pdfs=( *.pdf )
if [ ${#pdfs[@]} -eq 0 ]; then
  bad "没有 PDF，先编译"
else
  for pdf in "${pdfs[@]}"; do
    pages=$(mutool info "$pdf" 2>/dev/null | awk '/^Pages:/{print $2}')
    qq=$(mutool draw -F txt -o - "$pdf" 2>/dev/null | grep -o '??' | wc -l | tr -d ' ')
    emb=$(mutool info "$pdf" 2>/dev/null | grep -ci 'embedded file')
    [ -n "$pages" ] && ok "$pdf 共 $pages 页" || bad "$pdf 打不开"
    [ "$qq" -eq 0 ] && ok "$pdf 正文与目录无 ?? 占位符" || bad "$pdf 有 $qq 处 ?? 占位符"
    [ "$emb" -eq 0 ] && ok "$pdf 未嵌入附件（原帧、音视频、压缩包）" \
      || bad "$pdf 检出 $emb 处嵌入文件，核对是否违规附了原帧或音视频"
  done
fi

if [ "$render" -eq 1 ]; then
  echo
  echo "== 4. 渲染图（目视检查用）"
  mkdir -p 校验渲染
  for pdf in "${pdfs[@]}"; do
    base=${pdf%.pdf}
    mutool draw -q -r 110 -o "校验渲染/${base}-第%d页.png" "$pdf" 1-6 2>/dev/null \
      && ok "已渲染 $pdf 前 6 页 → 校验渲染/"
  done
  echo "  还需目视：目录、知识框架、长公式、TikZ 图有无重叠、压字、截断、异常分页。"
fi

echo
if [ "$fail" -eq 0 ]; then
  echo "自动核查全部通过。交付前仍须抽读一段跨录像难证，并合上详版用复习版复述一个核心证明。"
else
  echo "有未通过项，修正后重跑本脚本。" >&2
fi
exit "$fail"
