# 第一部分：集合论与数理逻辑

## 1.1 朴素集合论与基数

| **核心结论** |
| :--- |
| 等势由双射刻画，势的比较由单射刻画；Cantor–Bernstein 定理表明双向嵌入即可推出等势，Cantor 定理则断言任意集合的幂集严格更大。 |

### 1.1.1 势的比较

**直觉**：基数衡量集合的“大小”；比较无限集合不能依靠数元素，而要依靠元素之间的对应关系。

- **等势（equinumerous，$A\sim B$）**：若存在双射 $f:A\to B$，则称 $A$ 与 $B$ 等势，记作 $\lvert A\rvert=\lvert B\rvert$（或 $A\sim B$）。
- **势的比较**：$\lvert A\rvert\le\lvert B\rvert$ 当且仅当存在单射 $f:A\to B$；$\lvert A\rvert\ge\lvert B\rvert$ 对偶地表示存在单射 $g:B\to A$。
- **严格小于**：$\lvert A\rvert<\lvert B\rvert$ 表示 $\lvert A\rvert\le\lvert B\rvert$ 且 $\lvert A\rvert\ne\lvert B\rvert$。

| 记号 | 等价刻画（映射语言） | 直观含义 |
|---|---|---|
| $\lvert A\rvert=\lvert B\rvert$ | 存在双射 $f:A\to B$ | 两个集合可以一一配对 |
| $\lvert A\rvert\le\lvert B\rvert$ | 存在单射 $f:A\to B$ | $A$ 可嵌入 $B$ |
| $\lvert A\rvert<\lvert B\rvert$ | 存在单射但不存在双射 | $B$ 严格“更大” |

> **易错**：~~“元素个数相同才是等势”~~ 只有有限集才能通过有限计数比较大小；无限集也以基数衡量大小，且可能与真子集等势（如 $\mathbb{N}\sim\mathbb{N}\setminus\{0\}$），所以必须用双射而非“数元素”来判断。

### 1.1.2 Cantor–Bernstein 定理

**定理（Cantor–Bernstein）**：若 $\lvert A\rvert\le\lvert B\rvert$ 且 $\lvert B\rvert\le\lvert A\rvert$，则 $\lvert A\rvert=\lvert B\rvert$。

**核心证明思路**：

1. 取单射 $f:A\to B$ 与 $g:B\to A$，令 $A_0=A\setminus g[B]$，$A_{n+1}=g[f[A_n]]$，并令 $A_*=\bigcup_{n\ge0}A_n$。
2. 定义 $h:A\to B$ 为：若 $a\in A_*$，则 $h(a)=f(a)$；若 $a\notin A_*$，则 $h(a)=g^{-1}(a)$。
3. 由 $A\setminus A_*\subseteq g[B]$，第二段确实有定义。若 $f(a)=g^{-1}(a')$，则 $a'=g(f(a))\in A_{n+1}\subseteq A_*$，与 $a'\notin A_*$ 矛盾，故两段像集不交；再利用 $f,g$ 的单射性即可验证 $h$ 为双射。

> **易错**：~~“两边各有单射就能直接拼接成双射”~~ 不能直接拼接：$f[A]$ 与 $g^{-1}[A\setminus A_*]$ 可能重叠，需先用 $A_0,A_1,\dots$ 的交替迭代圈出 $A_*$，再分段定义 $h$。

### 1.1.3 Cantor 定理与对角线法

**定理（Cantor）**：对任意集合 $A$，都有 $\lvert A\rvert<\lvert\mathcal{P}(A)\rvert$。

**核心证明思路**：

1. 映射 $a\mapsto\{a\}$ 是 $A$ 到 $\mathcal{P}(A)$ 的单射，所以 $\lvert A\rvert\le\lvert\mathcal{P}(A)\rvert$。
2. 假设存在满射 $f:A\to\mathcal{P}(A)$，构造对角集合

$$
D=\{a\in A : a\notin f(a)\}\in\mathcal{P}(A).
$$

3. 若 $D=f(a_0)$，则 $a_0\in D\iff a_0\notin f(a_0)\iff a_0\notin D$，矛盾。因此不存在这样的满射，从而不能有 $\lvert A\rvert=\lvert\mathcal{P}(A)\rvert$。

### 1.1.4 Dedekind 有限/无限与 Russell 悖论

- **Dedekind 有限（Dedekind finite）**：集合 $A$ 是 Dedekind 有限的，当且仅当不存在 $A$ 到其真子集 $B\subsetneq A$ 的双射。
- **Dedekind 无限（Dedekind infinite）**：集合 $A$ 是 Dedekind 无限的，当且仅当存在真子集 $B\subsetneq A$ 使 $A\sim B$（等价地，存在非满射的单射 $A\to A$）。
- **典型例子**：$\mathbb{N}\to\mathbb{N}\setminus\{0\}$，$n\mapsto n+1$ 是双射，故 $\mathbb{N}$ 是 Dedekind 无限集。
- **注**：在 ZF 中 Dedekind 有限/无限与通常的有限/无限不必等同；在 ZFC（带选择公理）中二者一致。

**Russell 悖论与公理化动机**：若允许无限制的概括原则，令

$$
R=\{x : x\notin x\}.
$$

则 $R\in R\iff R\notin R$，矛盾。这说明“任意性质都决定一个集合”的朴素概括原则不可靠；因此需要以公理化集合论（如 ZFC）用分离公理模式限制概括的范围。

> **关键区别**：Dedekind 有限/无限用“能否与真子集建立双射”刻画；在 ZFC（带选择公理）中它与通常的有限/无限一致，但定义本身不依赖自然数计数。

---

## 1.2 命题逻辑与自然演绎

| **核心结论** |
| :--- |
| 命题逻辑中 $\Gamma\vdash\varphi\iff\Gamma\models\varphi$（可靠性 + 完备性）；Lindenbaum 引理把一致集扩充为极大一致集，从而由语法对象构造出真值赋值，并直接导出紧致性。 |

### 1.2.1 字母表、命题公式与结构归纳法

- **字母表（alphabet）**：命题变元 $p,q,r,\dots$，联结词 $\neg,\land,\lor,\to$，常元 $\bot$，以及括号。

**命题公式的归纳定义**：

1. 每个命题变元都是公式，$\bot$ 也是公式；
2. 若 $\varphi,\psi$ 是公式，则 $(\neg\varphi)$、$(\varphi\land\psi)$、$(\varphi\lor\psi)$、$(\varphi\to\psi)$ 都是公式；
3. 只有有限次应用以上两条得到的符号串才是公式。

**结构归纳法（Structural Induction）**：要证明所有公式都具有性质 $P$，只需证明：

- **基础情形**：每个命题变元与 $\bot$ 具有 $P$；
- **归纳步骤**：若 $\varphi,\psi$ 具有 $P$，则 $\neg\varphi,\varphi\land\psi,\varphi\lor\psi,\varphi\to\psi$ 也具有 $P$。

理由是满足 $P$ 的公式集合对形成规则封闭，因而包含由归纳定义生成的全部公式。

### 1.2.2 赋值、重言式与语义蕴涵

**赋值（valuation）**是映射 $v:\mathrm{Var}\to\{0,1\}$，并按如下方式递归扩张到全体公式：

$$
v(\bot)=0,\qquad v(\neg\varphi)=1-v(\varphi),
$$

$$
v(\varphi\land\psi)=\min\{v(\varphi),v(\psi)\},\qquad v(\varphi\lor\psi)=\max\{v(\varphi),v(\psi)\},
$$

$$
v(\varphi\to\psi)=\max\{1-v(\varphi),v(\psi)\}.
$$

- **满足（satisfaction）**：$v\models\varphi$ 当且仅当 $v(\varphi)=1$；$v\models\Gamma$ 表示对所有 $\gamma\in\Gamma$ 都有 $v\models\gamma$。
- **重言式（tautology）**：$\models\varphi$ 表示对每个赋值 $v$ 都有 $v\models\varphi$。
- **语义蕴涵（semantic consequence）**：$\Gamma\models\varphi$ 表示对每个赋值 $v$，若 $v\models\Gamma$ 则 $v\models\varphi$。
- **可满足（satisfiable）**：存在赋值 $v$ 使 $v\models\Gamma$。

> **易错**：~~“$\varphi\to\psi$ 要求 $\varphi$ 与 $\psi$ 有因果联系”~~ 命题逻辑中的蕴涵是实质蕴涵：只要 $v(\varphi)=0$ 或 $v(\psi)=1$，就有 $v(\varphi\to\psi)=1$。

> **关键区别**：$\models$ 是语义关系（考察所有赋值），$\vdash$ 是语法关系（考察有限推导树）；二者等价正是可靠性定理与完备性定理的内容。

### 1.2.3 自然演绎系统

记 $\Gamma\vdash\varphi$ 表示存在一棵以 $\varphi$ 为结论、以 $\Gamma$ 中公式为未解除假设的有限推导树。命题规则如下：

| 规则 | 前提与结论 | 说明 |
|---|---|---|
| 假设 | $\varphi\in\Gamma$ 时 $\Gamma\vdash\varphi$ | 推导的叶子 |
| $\land I$ | $\varphi,\ \psi\ \Rightarrow\ \varphi\land\psi$ | 合取引入 |
| $\land E$ | $\varphi\land\psi\ \Rightarrow\ \varphi$，$\varphi\land\psi\ \Rightarrow\ \psi$ | 合取消去 |
| $\lor I$ | $\varphi\ \Rightarrow\ \varphi\lor\psi$，$\psi\ \Rightarrow\ \varphi\lor\psi$ | 析取引入 |
| $\lor E$ | $\varphi\lor\psi$，$[\varphi]\cdots\chi$，$[\psi]\cdots\chi\ \Rightarrow\ \chi$ | 分情形，解除假设 |
| $\to I$ | $[\varphi]\cdots\psi\ \Rightarrow\ \varphi\to\psi$ | 解除假设 $\varphi$ |
| $\to E$ | $\varphi,\ \varphi\to\psi\ \Rightarrow\ \psi$ | 肯定前件（MP） |
| $\neg I$ | $[\varphi]\cdots\bot\ \Rightarrow\ \neg\varphi$ | 否定引入，解除假设 $\varphi$（等价于将 $\neg\varphi$ 视作 $\varphi\to\bot$） |
| $\neg E$ | $\varphi,\ \neg\varphi\ \Rightarrow\ \bot$ | 否定消去（矛盾导出） |
| $\bot E$ | $\bot\ \Rightarrow\ \varphi$ | 爆炸原理（ex falso） |
| RAA | $[\neg\varphi]\cdots\bot\ \Rightarrow\ \varphi$ | 经典归谬，解除假设 $\neg\varphi$ |

- **直觉主义自然演绎**：保留 $\bot E$ 以及“由 $[\varphi]\cdots\bot$ 得 $\neg\varphi$”（即 $\neg I$），但不允许一般性的 RAA（由 $\neg\varphi\Rightarrow\bot$ 推出 $\varphi$）。
- **经典自然演绎**：直觉主义逻辑 + RAA（等价地加入排中律 $\varphi\lor\neg\varphi$ 或双重否定消去 $\neg\neg\varphi\to\varphi$）。

> **易错**：~~“$\bot E$ 与 RAA 是一回事”~~ $\bot E$ 只从 $\bot$ 推出任意公式，是直觉主义也接受的爆炸原理；RAA 则解除 $\neg\varphi$ 假设而得到 $\varphi$，是经典逻辑特有的规则。

### 1.2.4 可靠性定理、一致集与 Lindenbaum 引理

**可靠性定理（Soundness）**：若 $\Gamma\vdash\varphi$，则 $\Gamma\models\varphi$。

**核心证明思路**：对推导树深度作结构归纳。

1. **假设与消去规则**：假设情形显然；每个合取、析取、蕴涵消去规则都保真。
2. **引入规则与 RAA**：$\to I$ 与 RAA 的情形利用“若 $v$ 满足 $\Gamma$ 且不满足结论，则 $v$ 满足被解除的假设”调用归纳假设。
3. **$\bot E$**：若 $v\models\Gamma$ 且推导出 $\bot$，便与 $\bot$ 恒假矛盾，故结论空洞成立。

- **一致集（consistent set）**：$\Gamma$ 一致当且仅当 $\Gamma\nvdash\bot$。
- **极大一致集（maximal consistent set）**：$\Delta$ 一致，且对任意公式 $\varphi$，都有 $\varphi\in\Delta$ 或 $\neg\varphi\in\Delta$（等价地，$\Delta$ 的任何真扩张都不一致）。

**Lindenbaum 引理**：每个一致集 $\Gamma$ 都可以扩充为一个极大一致集 $\Delta$。

**核心证明思路**：

1. 设命题变元集可数（一般基数情形改用 Zorn 引理），将全体公式枚举为 $\varphi_0,\varphi_1,\dots$，令 $\Gamma_0=\Gamma$。
2. 若 $\Gamma_n\cup\{\varphi_n\}$ 一致，则令 $\Gamma_{n+1}=\Gamma_n\cup\{\varphi_n\}$；否则令 $\Gamma_{n+1}=\Gamma_n\cup\{\neg\varphi_n\}$。后一情形必一致：否则结合 $\Gamma_n\cup\{\varphi_n\}$ 不一致，由 RAA 会推出 $\Gamma_n$ 不一致。
3. 令 $\Delta=\bigcup_n\Gamma_n$，由推导的有限性知 $\Delta$ 一致，并且按构造每个 $\varphi_n$ 与其否定恰有一个进入 $\Delta$，故 $\Delta$ 极大一致。

### 1.2.5 命题逻辑完备性定理与紧致性推论

**完备性定理（Completeness）**：若 $\Gamma\models\varphi$，则 $\Gamma\vdash\varphi$。结合可靠性有 $\Gamma\vdash\varphi\iff\Gamma\models\varphi$。

**核心证明思路（Lindenbaum 极大一致集证法）**：

1. 反设 $\Gamma\nvdash\varphi$。则 $\Gamma\cup\{\neg\varphi\}$ 一致：否则由 RAA 可得 $\Gamma\vdash\varphi$。由 Lindenbaum 引理扩充为极大一致集 $\Delta\supseteq\Gamma\cup\{\neg\varphi\}$。
2. 定义赋值 $v(p)=1\iff p\in\Delta$。对公式作结构归纳可证 $v(\psi)=1\iff\psi\in\Delta$：$\bot\notin\Delta$；否定由极大性；合取、析取、蕴涵由极大一致集的封闭性。
3. 于是 $v\models\Gamma$（因 $\Gamma\subseteq\Delta$）而 $v\not\models\varphi$（因 $\neg\varphi\in\Delta$），故 $\Gamma\not\models\varphi$。取逆否即得完备性。

**另证（Kalmár 赋值文字归纳法）**（先对有限 $\Gamma$ 与只含变元 $p_1,\dots,p_n$ 的公式讨论）：

对完备赋值 $v$，令文字集

$$
V(v)=\{p:v(p)=1\}\cup\{\neg p:v(p)=0\}.
$$

1. **归纳命题**：对任意公式 $\varphi$，$v(\varphi)=1\Rightarrow V(v)\vdash\varphi$，且 $v(\varphi)=0\Rightarrow V(v)\vdash\neg\varphi$（两式同时作结构归纳，以供联结词情形调用）。
2. **基础情形**：$v(p)=1$ 时 $p\in V(v)$；$v(p)=0$ 时 $\neg p\in V(v)$；$\bot$ 恒假，而 $\vdash\neg\bot$ 即 $\vdash\bot\to\bot$。
3. **联结词情形**：$\neg,\land,\lor$ 由归纳假设配合相应引入/消去规则与 $\bot E$ 得到；对 $\varphi\to\psi$，若 $v(\varphi\to\psi)=0$，则 $v(\varphi)=1,v(\psi)=0$，假设 $\varphi\to\psi$ 用 $\to E$ 得 $\psi$，与 $\neg\psi$ 矛盾，故得 $\neg(\varphi\to\psi)$；若 $v(\varphi\to\psi)=1$，则 $v(\psi)=1$ 时由 $\psi$ 经 $\to I$ 得 $\varphi\to\psi$，$v(\varphi)=0$ 时由 $\neg\varphi$ 与假设 $\varphi$ 得 $\bot$，经 $\bot E$ 得 $\psi$ 再经 $\to I$ 得 $\varphi\to\psi$。
4. **逐变元消去**：若 $\models\varphi$，则每个完备赋值 $v$ 都有 $v(\varphi)=1$，故 $V(v)\vdash\varphi$。固定 $p_n$ 之外的文字得 $V_0$，分别有 $V_0\cup\{p_n\}\vdash\varphi$ 与 $V_0\cup\{\neg p_n\}\vdash\varphi$；由排中律 $V_0\vdash p_n\lor\neg p_n$ 及 $\lor E$ 得 $V_0\vdash\varphi$。依次对 $p_{n-1},\dots,p_1$ 重复，即得 $\vdash\varphi$。
5. **一般情形**：有限 $\Gamma$ 时对 $\bigwedge\Gamma\to\varphi$ 应用上一步，再用 $\to E$ 得 $\Gamma\vdash\varphi$；一般 $\Gamma$ 由紧致性（或上面的 Lindenbaum 证法）归约到有限子集。

**推论（紧致性）**：若 $\Gamma\models\varphi$，则存在有限子集 $\Gamma_0\subseteq\Gamma$ 使 $\Gamma_0\models\varphi$；等价地，$\Gamma$ 可满足当且仅当其每个有限子集可满足。

**证明思路**：

1. 若 $\Gamma\models\varphi$，由完备性 $\Gamma\vdash\varphi$，而一条推导只使用有限多个假设 $\Gamma_0$，再由可靠性得 $\Gamma_0\models\varphi$。
2. 若 $\Gamma$ 不可满足，则 $\Gamma\models\bot$，同样得到有限 $\Gamma_0$ 不可满足。

### 1.2.6 System K（相继式演算）概览

**相继式（sequent）**形如 $\Gamma\Rightarrow\Delta$，其中 $\Gamma,\Delta$ 是公式的有限多重集。

- **直观含义**：“由 $\Gamma$ 的合取推出 $\Delta$ 的析取”，即 $(\bigwedge\Gamma)\to(\bigvee\Delta)$；空 $\Gamma$ 视为真，空 $\Delta$ 视为假。
- **证明**：一棵以公理为叶、结论相继式为根的树。

**核心规则**（结构性规则与逻辑规则）：

| 类别 | 规则名称 | 形式（上下文省略号表示任意多重集） |
|---|---|---|
| 公理 | Identity | $\varphi\Rightarrow\varphi$ |
| 结构 | 弱化 | 由 $\Gamma\Rightarrow\Delta$ 得 $\Gamma,\varphi\Rightarrow\Delta$ 或 $\Gamma\Rightarrow\Delta,\varphi$ |
| 结构 | 收缩 | 由 $\Gamma,\varphi,\varphi\Rightarrow\Delta$ 得 $\Gamma,\varphi\Rightarrow\Delta$（右侧对偶） |
| 结构 | 切（Cut） | $\Gamma\Rightarrow\Delta,\varphi$ 与 $\Pi,\varphi\Rightarrow\Lambda$ 得 $\Gamma,\Pi\Rightarrow\Delta,\Lambda$ |
| 否定 | $\neg L$ / $\neg R$ | 由 $\Gamma\Rightarrow\Delta,\varphi$ 得 $\Gamma,\neg\varphi\Rightarrow\Delta$；由 $\Gamma,\varphi\Rightarrow\Delta$ 得 $\Gamma\Rightarrow\Delta,\neg\varphi$ |
| 合取 | $\land L$ / $\land R$ | 由 $\Gamma,\varphi,\psi\Rightarrow\Delta$ 得 $\Gamma,\varphi\land\psi\Rightarrow\Delta$；由 $\Gamma\Rightarrow\Delta,\varphi$ 与 $\Gamma\Rightarrow\Delta,\psi$ 得 $\Gamma\Rightarrow\Delta,\varphi\land\psi$ |
| 析取 | $\lor L$ / $\lor R$ | 由 $\Gamma,\varphi\Rightarrow\Delta$ 与 $\Gamma,\psi\Rightarrow\Delta$ 得 $\Gamma,\varphi\lor\psi\Rightarrow\Delta$；由 $\Gamma\Rightarrow\Delta,\varphi,\psi$ 得 $\Gamma\Rightarrow\Delta,\varphi\lor\psi$ |
| 蕴涵 | $\to L$ / $\to R$ | 由 $\Gamma\Rightarrow\Delta,\varphi$ 与 $\Gamma,\psi\Rightarrow\Delta$ 得 $\Gamma,\varphi\to\psi\Rightarrow\Delta$；由 $\Gamma,\varphi\Rightarrow\Delta,\psi$ 得 $\Gamma\Rightarrow\Delta,\varphi\to\psi$ |
| 假 | $\bot L$ | 由 $\Gamma,\bot\Rightarrow\Delta$ 构成闭叶 |

System K 对经典命题逻辑是可靠且完备的：相继式 $\Gamma\Rightarrow\Delta$ 可证当且仅当 $\Gamma\models\bigvee\Delta$（等价地，$\Gamma,\neg\bigvee\Delta$ 不可满足）。

> **易错**：~~“相继式右侧和左侧地位相同”~~ 左侧公式是待消去的假设，右侧公式是待证结论；例如正向推理中 $\neg L$ 由 $\Gamma\Rightarrow\Delta,\varphi$ 得 $\Gamma,\neg\varphi\Rightarrow\Delta$，把 $\varphi$ 从右侧移到左侧并加否定（仅在逆向证明搜索时才反向读作由左侧移至右侧）。

---

## 1.3 一阶逻辑（FOL）、Peano 算术与完备性

| **核心结论** |
| :--- |
| 一阶逻辑的语法与语义由 Tarski 满足关系衔接；替换引理保证量词规则保真，Henkin 构造通过见证常元与项模型证明 $\Gamma\vdash\varphi\iff\Gamma\models\varphi$，并给出紧致性与向下 Löwenheim–Skolem 定理。 |

### 1.3.1 语言：项、公式、自由变量与合法替换

- **一阶语言（first-order language）$\mathcal{L}$**：由以下符号组成：函数符号集合 $\{f,\dots\}$（各有元数）、关系符号集合 $\{P,\dots\}$（各有元数）、常元符号集合 $\{c,\dots\}$；等号 $=$ 作为逻辑符号处理，变元取自 $x,y,z,\dots$。

**项（term）的归纳定义**：

1. 每个变元与每个常元都是项；
2. 若 $f$ 是 $n$ 元函数符号，$t_1,\dots,t_n$ 是项，则 $f(t_1,\dots,t_n)$ 是项；
3. 只有有限次应用以上两条得到的符号串才是项。

不含变元的项称为**闭项（closed term）**。

**谓词公式的归纳定义**：若 $P$ 是 $n$ 元关系符号、$t_i$ 是项，则 $P(t_1,\dots,t_n)$ 与 $t_1=t_2$ 是原子公式；原子公式是公式；$\bot$ 是公式；公式对 $\neg,\land,\lor,\to$ 封闭；若 $\varphi$ 是公式、$x$ 是变元，则 $\forall x\,\varphi$ 与 $\exists x\,\varphi$ 是公式。

- **自由变量与约束变量（free and bound variables）**：量词 $\forall x$ 或 $\exists x$ 在其辖域内约束 $x$ 的出现；不被任何量词约束的变元出现称为自由的。$\mathrm{FV}(\varphi)$ 表示 $\varphi$ 的自由变元集。
- **闭式（sentence）**：不含自由变元的公式，即 $\mathrm{FV}(\varphi)=\emptyset$。

**合法替换（substitution）**：$\varphi[t/x]$ 表示把 $\varphi$ 中 $x$ 的自由出现全部替换为项 $t$。称 $t$ 对 $x$ 在 $\varphi$ 中**可替换（free for $x$）**，当且仅当替换不会产生变量捕获：对 $t$ 中出现的每个变元 $y$，$\varphi$ 中任何 $x$ 的自由出现都不在 $\forall y\,$ 或 $\exists y\,$ 的辖域内。若有捕获风险，先对约束变元作 $\alpha$-换名。

> **易错**：~~“$\varphi[t/x]$ 只要把 $x$ 换掉就行”~~ 若 $t$ 中的某个变元 $y$ 所对应的量词辖域包含待替换的 $x$ 的自由出现，则直接替换会产生变量捕获；必须先验证可替换性，或在有捕获风险时作 $\alpha$-换名。

### 1.3.2 结构、赋值与 Tarski 语义

- **结构（structure）**：$\mathcal{M}=(\lvert\mathcal{M}\rvert;\{f^{\mathcal{M}}\},\{R^{\mathcal{M}}\},\{c^{\mathcal{M}}\})$ 由一个非空论域 $\lvert\mathcal{M}\rvert=M$、各函数符号的解释 $f^{\mathcal{M}}:M^n\to M$、各关系符号的解释 $R^{\mathcal{M}}\subseteq M^n$ 以及各常元的解释 $c^{\mathcal{M}}\in M$ 组成。等号 $=$ 在所有结构中均解释为论域上的真正相等。
- **赋值（assignment）**：$s:\mathrm{Var}\to M$；$s[x\mapsto a]$ 表示把 $s$ 在 $x$ 处改为 $a$ 而其余不变。
- **项的值（value of a term）**：$t^{\mathcal{M},s}$ 递归定义：$x^{\mathcal{M},s}=s(x)$，$c^{\mathcal{M},s}=c^{\mathcal{M}}$，$f(t_1,\dots,t_n)^{\mathcal{M},s}=f^{\mathcal{M}}(t_1^{\mathcal{M},s},\dots,t_n^{\mathcal{M},s})$。

**Tarski 满足关系（Tarski satisfaction）** $\mathcal{M},s\models\varphi$ 递归定义：

- **原子情形**：$\mathcal{M},s\models P(t_1,\dots,t_n)$ 当且仅当 $(t_1^{\mathcal{M},s},\dots,t_n^{\mathcal{M},s})\in P^{\mathcal{M}}$；$\mathcal{M},s\models t_1=t_2$ 当且仅当 $t_1^{\mathcal{M},s}=t_2^{\mathcal{M},s}$。
- **布尔联结词**：按命题逻辑的真值条件递归解释；$\mathcal{M},s\not\models\bot$。
- **量词情形**：

$$
\mathcal{M},s\models\forall x\,\varphi\iff \text{对所有 }a\in M,\ \mathcal{M},s[x\mapsto a]\models\varphi;
$$

$$
\mathcal{M},s\models\exists x\,\varphi\iff \text{存在 }a\in M,\ \mathcal{M},s[x\mapsto a]\models\varphi.
$$

由重合引理（见 1.3.6），若 $\varphi$ 是闭式，则其真假与赋值 $s$ 无关，记作 $\mathcal{M}\models\varphi$。

- **语义蕴涵（semantic consequence）**：$\Gamma\models\varphi$ 当且仅当对每个结构 $\mathcal{M}$ 与每个赋值 $s$，若对所有 $\gamma\in\Gamma$ 有 $\mathcal{M},s\models\gamma$，则 $\mathcal{M},s\models\varphi$；当 $\Gamma\cup\{\varphi\}$ 全为闭式时，可简化为“每个满足 $\Gamma$ 的结构都满足 $\varphi$”。

> **关键区别**：$\mathcal{M},s\models\varphi$ 一般依赖赋值 $s$；只有对闭式 $\varphi$，重合引理才保证真值与 $s$ 无关，从而可简写为 $\mathcal{M}\models\varphi$。

### 1.3.3 一阶自然演绎与相等公理

一阶自然演绎在命题规则（1.2.3）基础上增加以下量词规则与相等规则：

| 规则 | 形式 | 侧条件 |
|---|---|---|
| $\forall E$ | $\forall x\,\varphi\ \Rightarrow\ \varphi[t/x]$ | $t$ 对 $x$ 在 $\varphi$ 中可替换 |
| $\forall I$ | 由 $\Gamma\vdash\varphi[y/x]$ 得 $\Gamma\vdash\forall x\,\varphi$ | $y$ 是不在 $\Gamma$ 与 $\varphi$ 中出现的全新变元（特征变元） |
| $\exists I$ | $\varphi[t/x]\ \Rightarrow\ \exists x\,\varphi$ | $t$ 对 $x$ 在 $\varphi$ 中可替换 |
| $\exists E$ | $\exists x\,\varphi,\ [\varphi[y/x]]\cdots\psi\ \Rightarrow\ \psi$ | $y$ 不在 $\Gamma,\psi,\exists x\,\varphi$ 中自由出现，且可替换 |
| $=I$ | $\Rightarrow\ t=t$ | 相等自反性 |
| $=E$ | $s=t,\ \varphi[s/x]\ \Rightarrow\ \varphi[t/x]$ | $s,t$ 对 $x$ 在 $\varphi$ 中可替换（替换性） |

> **易错**：$\forall I$ 的特征变元 $y$ 必须不在 $\Gamma$ 与 $\varphi$ 中出现；$\exists E$ 的特征变元 $y$ 必须不在 $\Gamma,\psi,\exists x\,\varphi$ 中自由出现且可替换。否则会把特定个体的性质误推广为全称结论，或从特例推出普遍结论。

- **相等公理（equality axioms）**：即自反性 $\forall x(x=x)$ 与替换模式 $\forall x\forall y(x=y\to(\varphi(x)\to\varphi(y)))$；对称性、传递性以及函数、关系符号的同余性质均可由替换性推出。
- **特征变元限制的作用**：保证全称引入与存在消去不会把关于特定个体的假设错误地推广。

### 1.3.4 理论、公理集与 Peano 算术 PA

- **理论（theory）**：$T$ 是语言 $\mathcal{L}$ 中的一组句子（公理集）；其定理集为 $\mathrm{Th}(T)=\{\varphi : T\vdash\varphi\}$。
- **一致（consistent）**：$T\nvdash\bot$。
- **完备（complete）**：对每个闭式 $\varphi$ 有 $T\vdash\varphi$ 或 $T\vdash\neg\varphi$。

**Peano 算术（PA）** 的语言为 $\{0,S,+,\cdot\}$，其中 $S$ 为一元后继函数符号，$+,\cdot$ 为二元函数符号。公理为：

$$
\mathrm{PA1}:\ \forall x\,(Sx\ne 0),\qquad \mathrm{PA2}:\ \forall x\forall y\,(Sx=Sy\to x=y),
$$

$$
\mathrm{PA3}:\ \forall x\,(x+0=x),\qquad \mathrm{PA4}:\ \forall x\forall y\,(x+Sy=S(x+y)),
$$

$$
\mathrm{PA5}:\ \forall x\,(x\cdot 0=0),\qquad \mathrm{PA6}:\ \forall x\forall y\,(x\cdot Sy=x\cdot y+x).
$$

对每个含自由变元 $x$（可带参数 $\vec y$）的公式 $\varphi(x,\vec y)$，有一阶**归纳公理模式（induction schema）**：

$$
\forall\vec y\,\bigl([\varphi(0,\vec y)\land\forall x\,(\varphi(x,\vec y)\to\varphi(Sx,\vec y))]\to\forall x\,\varphi(x,\vec y)\bigr).
$$

PA 的标准模型是自然数结构 $\mathbb{N}=(\mathbb{N};0,S,+,\cdot)$，其中 $S(n)=n+1$。

### 1.3.5 替换引理、可靠性定理与一致性基本性质

**替换引理（Substitution Lemma）**：若 $t$ 对 $x$ 在 $\varphi$ 中可替换，则对任意 $\mathcal{M},s$ 有

$$
\mathcal{M},s\models\varphi[t/x]\iff \mathcal{M},s[x\mapsto t^{\mathcal{M},s}]\models\varphi.
$$

**核心证明思路**：对公式 $\varphi$ 的结构归纳。

1. **原子公式**：由项值定义直接得到。
2. **联结词情形**：直接使用归纳假设。
3. **量词情形**：对 $\varphi=Qy\,\psi$，若 $y=x$ 或 $x\notin\mathrm{FV}(\psi)$，由重合引理处理；否则由可替换性 $y\notin\mathrm{Var}(t)$，故 $t^{\mathcal{M},s[y\mapsto a]}=t^{\mathcal{M},s}$，再利用不同变元赋值更新的交换性和归纳假设。

> **易错**：~~“替换引理对任意项 $t$ 都成立”~~ 必须要求 $t$ 对 $x$ 在 $\varphi$ 中可替换；否则 $t$ 中的变元会被量词捕获，两端可能具有不同真值，因而不能保证该等价式成立。

**可靠性定理（Soundness）**：若 $\Gamma\vdash\varphi$，则 $\Gamma\models\varphi$。

**核心证明思路**：对推导树结构归纳。

1. 命题规则与 1.2.4 相同。
2. $\forall E$ 与 $\exists I$ 由替换引理保证保真。
3. $\forall I$ 中特征变元 $y$ 不在 $\Gamma$ 中出现，任取满足 $\Gamma$ 的 $\mathcal{M},s$，对任意 $a\in M$ 用 $s[y\mapsto a]$ 应用归纳假设，即得 $\forall x\,\varphi$。
4. $\exists E$ 利用存在句给出的见证 $a$ 与特征变元的任意性。
5. 相等公理在任何结构中都为真。

**一致性的基本性质**：

- $T$ 不一致当且仅当 $T\vdash\bot$；一旦不一致，由 $\bot E$ 可得 $T\vdash\varphi$ 对所有闭式 $\varphi$ 成立。
- 若 $T\vdash\varphi$ 且 $T\vdash\neg\varphi$，则 $T$ 不一致（经典逻辑）；反之不一致显然推出一切公式。
- 由可靠性，若 $T$ 有模型则 $T$ 一致；由推导的有限性，$T$ 一致当且仅当 $T$ 的每个有限子集一致。

### 1.3.6 Henkin 完备性证明

以下设 $\Gamma$ 是语言 $\mathcal{L}$ 中的一致闭式集。

- **Henkin 理论（Henkin theory，见证性质）**：理论 $T$ 称为 Henkin 的，若对每个至多含一个自由变元 $x$ 的公式 $\varphi(x)$，存在常元 $c$ 使 $T\vdash\exists x\,\varphi(x)\to\varphi(c)$。常元 $c$ 称为存在句的见证常元。
- **否定完备（negation complete）**：对每个闭式 $\varphi$，$T\vdash\varphi$ 或 $T\vdash\neg\varphi$。

**Henkin 扩张定理**：设语言 $\mathcal{L}$ 可数（不可数语言需用超限递归或 Zorn 引理）。每个一致的 $\mathcal{L}$-闭式集 $\Gamma$ 都可扩张到某个语言 $\mathcal{L}^*$ 中的一致、否定完备且 Henkin 的理论 $T^*$，其中 $\mathcal{L}^*$ 是在 $\mathcal{L}$ 中添加可数多个新常元得到的。

**核心证明思路**：

1. 令 $\mathcal{L}^*=\mathcal{L}\cup\{c_1,c_2,\dots\}$，并枚举 $\mathcal{L}^*$ 中所有至多含一个自由变元的公式 $\varphi_0(x_0),\varphi_1(x_1),\dots$。
2. 逐阶段加入见证公理：在第 $n$ 步加入 $\exists x_n\varphi_n(x_n)\to\varphi_n(c_{k_n})$，其中 $c_{k_n}$ 未在 $\varphi_n$ 及此前已加入的公理中出现。此步保持一致性：若加入后不一致，则旧理论已推出 $\exists x_n\varphi_n(x_n)$ 与 $\neg\varphi_n(c_{k_n})$；由 $c_{k_n}$ 全新可对 $c_{k_n}$ 作全称推广，得到 $\forall x_n\neg\varphi_n(x_n)$，与 $\exists x_n\varphi_n(x_n)$ 矛盾。
3. 对最终得到的一致集使用 Lindenbaum 引理扩充为极大一致集 $T^*$。极大一致性给出否定完备性，而全部见证公理已在构造中保留，故 $T^*$ 是一致、否定完备的 Henkin 理论。

**等价构造（$\omega$-阶段逐层加见证常元）**：

1. 令 $T_0=\Gamma$。公平枚举最终语言 $\mathcal{L}^*$ 中的公式，使每个至多含一个自由变元的公式都在其所含常元引入后得到处理；第 $n$ 阶段对枚举到的公式 $\varphi_n(x)$ 取全新常元 $c_n$，令 $T_{n+1}=T_n\cup\{\exists x\,\varphi_n(x)\to\varphi_n(c_n)\}$（或每阶段为当前语言的全部此类公式同时添加各自的新见证常元）。
2. **每步保守扩张**：若 $T_{n+1}\vdash\sigma$ 且 $\sigma$ 为不含 $c_n$ 的旧语言句子，则由演绎定理 $T_n\vdash(\exists x\,\varphi_n(x)\to\varphi_n(c_n))\to\sigma$；把 $c_n$ 换为新变元 $y$ 作 $\forall I$，再利用逻辑有效式 $\exists y\,(\exists x\,\varphi_n(x)\to\varphi_n(y))$ 与 $\exists E$ 消去见证公理，得 $T_n\vdash\sigma$。特别地，每步保持一致性。
3. **取并后再极大一致化**：$T_\omega=\bigcup_nT_n$ 一致且已具见证性质（公平枚举保证最终语言中的每个相应公式都被处理）；再对 $T_\omega$ 用 Lindenbaum 引理扩充为极大一致集 $T^*$，见证公理保留，故与上文一次枚举并加入见证公理的构造等价。

> **易错**：~~“可以用原语言中已有的常元充当见证常元”~~ 不能任意指定已有常元作为见证：取全新常元是一般构造中保证一致性的充分条件；若 $T\vdash\exists x\,\varphi(x)\to\varphi(c)$，则已有常元 $c$ 也可以充当见证。最终极大一致集也应在扩充语言 $\mathcal{L}^*$ 中取。

**项模型（Term Model）**：设 $T$ 是 $\mathcal{L}$ 中一致、否定完备的 Henkin 理论。令 $\mathrm{CT}$ 为所有闭项之集，在 $\mathrm{CT}$ 上定义

$$
s\sim t\iff T\vdash s=t.
$$

由相等公理，$\sim$ 是等价关系，且与函数符号相容：若 $s_i\sim t_i$，则 $f(s_1,\dots,s_n)\sim f(t_1,\dots,t_n)$。取论域 $M=\mathrm{CT}/{\sim}$，定义 $c^{\mathcal{M}}=[c]$，$f^{\mathcal{M}}([t_1],\dots,[t_n])=[f(t_1,\dots,t_n)]$，$P^{\mathcal{M}}([t_1],\dots,[t_n])$ 当且仅当 $T\vdash P(t_1,\dots,t_n)$。由替换性和否定完备性，这些解释是良定义的，所得结构称为 $T$ 的项模型。

**Henkin 真值引理**：若 $T$ 是 $\mathcal{L}$ 中一致、否定完备的 Henkin 理论，$\mathcal{M}$ 是其项模型，则对每个 $\mathcal{L}$-闭式 $\varphi$，

$$
\mathcal{M}\models\varphi\iff T\vdash\varphi.
$$

**核心证明思路**：对闭式复杂度作结构归纳。

1. **原子闭式**：由项模型定义与商等号定义得到。
2. **布尔情形**：使用 $T$ 的一致性与否定完备性，或使用其闭式演绎闭包 $\{\sigma:\sigma\text{ 为闭式且 }T\vdash\sigma\}$ 的极大一致性（例如 $T\vdash\neg\varphi\iff T\nvdash\varphi$）。
3. **存在情形**：若 $T\vdash\exists x\,\varphi(x)$，Henkin 见证常元 $c$ 给出 $T\vdash\varphi(c)$，由归纳假设 $\mathcal{M}\models\varphi(c)$，故 $\mathcal{M}\models\exists x\,\varphi(x)$；反之若 $\mathcal{M}\models\exists x\,\varphi(x)$，取见证的闭项 $t$，则 $\mathcal{M}\models\varphi(t)$，归纳得 $T\vdash\varphi(t)$，再由 $\exists I$ 得 $T\vdash\exists x\,\varphi(x)$。
4. **全称情形**：化归为 $\neg\exists\neg$ 或类似论证。

**重合引理（Coincidence Lemma）**：若两个赋值 $s,s'$ 在公式 $\varphi$ 的全部自由变元上相同，则 $\mathcal{M},s\models\varphi\iff\mathcal{M},s'\models\varphi$；对项 $t$，若 $s,s'$ 在 $t$ 的变元上相同，则 $t^{\mathcal{M},s}=t^{\mathcal{M},s'}$。

**证明思路**：对项与公式的结构直接归纳；唯一用到赋值处是变元情形，量词情形改变的是约束变元，不影响自由变元上的取值。

**模型存在引理**：每个一致的 $\mathcal{L}$-闭式集 $\Gamma$ 都有模型。

**核心证明思路**：由 Henkin 扩张定理得到 $\mathcal{L}^*$ 中的 $T^*\supseteq\Gamma$ 及项模型 $\mathcal{M}$；由 Henkin 真值引理，$\mathcal{M}\models T^*$，从而 $\mathcal{M}\models\Gamma$。把 $\mathcal{M}$ 限制到原语言 $\mathcal{L}$ 上即为 $\Gamma$ 的模型；若 $\mathcal{L}$ 可数，则项模型至多可数；一般情形可构造基数至多为 $\max(\lvert\mathcal{L}\rvert,\aleph_0)$ 的模型。

**Gödel 完备性定理**：对任意闭式集 $\Gamma$ 与闭式 $\varphi$，

$$
\Gamma\vdash\varphi\iff\Gamma\models\varphi.
$$

**核心证明思路**：

1. ($\Rightarrow$) 为可靠性定理。
2. ($\Leftarrow$) 用逆否命题：若 $\Gamma\nvdash\varphi$，则 $\Gamma\cup\{\neg\varphi\}$ 一致（否则由 RAA 推出 $\Gamma\vdash\varphi$）；由模型存在引理存在 $\mathcal{M}\models\Gamma\cup\{\neg\varphi\}$，于是 $\mathcal{M}\models\Gamma$ 但 $\mathcal{M}\not\models\varphi$，故 $\Gamma\not\models\varphi$。

**推论**：

- **紧致性（Compactness）**：若 $\Gamma\models\varphi$，则存在有限子集 $\Gamma_0\subseteq\Gamma$ 使 $\Gamma_0\models\varphi$；等价地，若 $\Gamma$ 的每个有限子集都有模型，则 $\Gamma$ 有模型。证明：由完备性得 $\Gamma\vdash\varphi$，推导只使用有限多个假设；反向同理。
- **Löwenheim–Skolem（向下形式）**：可数语言中任意可满足的闭式集都有可数模型；这直接由 Henkin 构造中的项模型（闭项集可数，商集仍可数）得到。

---

## 1.4 ZFC 公理集合论与 Gödel 不完备定理

| **核心结论** |
| :--- |
| ZFC 用九条公理（模式）替代无限制概括，既排除 Russell 悖论又支撑通常数学；在足够强的递归公理化理论中，对角线引理给出自指句，从而导致 Gödel 第一、第二不完备定理。 |

### 1.4.1 ZFC 九条公理

**直觉**：ZFC 以公理模式替代无限制概括，既避免 Russell 悖论，又保留数学所需的基本集合构造。

| 公理 | 形式化表述（简写） | 直觉 |
|---|---|---|
| 外延公理 | $\forall x\forall y(\forall z(z\in x\leftrightarrow z\in y)\to x=y)$ | 集合由元素唯一决定 |
| 分离公理模式 | 对不含自由变元 $y$ 的公式 $\varphi(z,\vec p)$：$\forall\vec p\forall x\exists y\forall z(z\in y\leftrightarrow z\in x\land\varphi(z,\vec p))$ | 从已有集合中按性质分离出子集 |
| 配对公理 | $\forall x\forall y\exists z\forall w(w\in z\leftrightarrow w=x\lor w=y)$ | 无序对 $\{x,y\}$ 存在 |
| 并集公理 | $\forall x\exists y\forall z(z\in y\leftrightarrow\exists w(w\in x\land z\in w))$ | 集合族的并 $\bigcup x$ 存在 |
| 幂集公理 | $\forall x\exists y\forall z(z\in y\leftrightarrow\forall w(w\in z\to w\in x))$ | 全体子集构成集合 |
| 无穷公理 | $\exists x(\emptyset\in x\land\forall y(y\in x\to y\cup\{y\}\in x))$ | 存在归纳集，从而有无穷集 |
| 替换公理模式 | 对不含自由变元 $B$ 的公式 $\varphi(x,y,\vec p)$：$\forall\vec p\forall A[(\forall x\in A\,\exists!y\,\varphi(x,y,\vec p))\to\exists B\forall y(y\in B\leftrightarrow\exists x\in A\,\varphi(x,y,\vec p))]$ | 集合在可定义函数下的像仍是集合 |
| 正则（基础）公理 | $\forall x(x\ne\emptyset\to\exists y(y\in x\land y\cap x=\emptyset))$ | 非空集合有 $\in$-极小元，排除 $x\in x$ 与无限下降链 |
| 选择公理（AC） | 对由非空集合组成的集合 $x$，存在函数 $f$ 定义在 $x$ 上且 $\forall y\in x\,f(y)\in y$ | 可同时从每个非空集合中选一个元素 |

前八条合称 ZF；加入选择公理后称为 ZFC。

> **易错**：~~“分离公理能从任意性质凭空造出集合”~~ 分离公理模式只能从**已有集合**中按公式 $\varphi$ 分离出子集，不能像朴素概括原则那样由任意性质直接得到集合；这正是它绕开 Russell 悖论的关键。

### 1.4.2 集合论基本构造

**Kuratowski 有序对**：定义 $(a,b)=\{\{a\},\{a,b\}\}$。其根本性质是

$$
(a,b)=(c,d)\iff a=c\land b=d.
$$

**核心证明思路**：

1. ($\Leftarrow$) 显然。
2. ($\Rightarrow$) 若 $a=b$，则左边为 $\{\{a\}\}$，右边必须也是单元素集，故 $c=d=a$。
3. 若 $a\ne b$，则 $\{a\}$ 是左边的唯一单元集，必须等于右边的单元集 $\{c\}$（否则右边只有 $\{\{c\},\{c,d\}\}$ 而无法同时匹配两个不同元素），故 $c=a$；再比较二元集得 $\{a,b\}=\{a,d\}$，从而 $b=d$。

- **笛卡尔积（Cartesian product）**：$A\times B=\{(a,b):a\in A,\ b\in B\}$，其存在性由配对、并集、幂集与分离（或替换）公理保证。
- **关系（relation）**：从 $A$ 到 $B$ 的二元关系是任意子集 $R\subseteq A\times B$；$A$ 上的关系是 $R\subseteq A\times A$。记 $aRb\iff(a,b)\in R$，并定义定义域 $\operatorname{dom}R$ 与值域 $\operatorname{ran}R$。自反、对称、传递等性质按通常方式定义；满足自反、对称、传递的关系称为等价关系。
- **函数（function）**：函数是从 $A$ 到 $B$ 的关系 $f\subseteq A\times B$，满足 $\forall a\in A\,\exists!b\in B\,(a,b)\in f$，记作 $f:A\to B$。单射、满射、双射按存在性与唯一性条件定义。
- **von Neumann 自然数**：$0=\emptyset$，$n+1=n\cup\{n\}$（后继 $S(n)=n\cup\{n\}$）。每个自然数 $n=\{0,1,\dots,n-1\}$ 都是传递集且被 $\in$ 良序；无穷公理保证存在归纳集，其交给出最小归纳集 $\omega$，即自然数集，并满足 Peano 公理。

> **关键区别**：Kuratowski 有序对用集合编码“先左后右”的顺序，因此当 $a\ne b$ 时 $(a,b)\ne(b,a)$，而 $\{a,b\}=\{b,a\}$；这正是关系与函数能有方向性的集合论基础。

### 1.4.3 Gödel 编码与两条不完备定理

- **Gödel 编码（arithmetization）**：给每个符号、项、公式、有限公式序列分配自然数编号，使得这些对象的语法操作（如取子公式、替换、拼接、判定“$p$ 是 $T$ 中公式 $\varphi$ 的证明”）成为原始递归关系（要求公理判定关系为原始递归，或在证明编码中附加公理枚举的有限计算见证，使 $\mathrm{Proof}_T(p,q)$ 成为原始递归关系）；在足够强的算术理论（如 PA）中，这些递归关系可由公式表示。
- **记号**：记 $\ulcorner\varphi\urcorner$ 为公式 $\varphi$ 的 Gödel 数，$\mathrm{Prov}_T(x)$ 为表示“$x$ 是 $T$ 中某个公式的 Gödel 数且该公式在 $T$ 中可证”的公式；$\mathrm{Con}(T)$ 表示 $\neg\mathrm{Prov}_T(\ulcorner\bot\urcorner)$。

**对角线引理（不动点引理）**：设 $T$ 是能表示足够算术的递归公理化理论，$\psi(x)$ 是恰含一个自由变元的公式，则存在闭式 $G$ 使

$$
T\vdash G\leftrightarrow\psi(\ulcorner G\urcorner).
$$

**核心证明思路**：

1. 定义对角函数 $d$：若 $n$ 编码公式 $\theta(x)$，则 $d(n)$ 编码 $\theta(\bar n)$（用数字 $\bar n$ 代入 $x$）。$d$ 是递归函数，故在 $T$ 中可由公式 $D(x,y)$ 表示。
2. 取 $\theta(x)\equiv\exists y(D(x,y)\land\psi(y))$，令 $m=\ulcorner\theta(x)\urcorner$，$G\equiv\theta(\bar m)$。
3. 则 $d(m)=\ulcorner G\urcorner$，且 $T$ 能验证 $D(\bar m,\overline{d(m)})$ 的唯一性，从而 $T\vdash G\leftrightarrow\psi(\overline{d(m)})$，即 $T\vdash G\leftrightarrow\psi(\ulcorner G\urcorner)$。

**Gödel 第一不完备定理**：设 $T$ 是递归公理化的理论，且能表示足够算术（例如 $T$ 包含 PA 或解释 Robinson 算术 Q）。对原 Gödel 句 $G$，一致性保证 $T\nvdash G$，$\omega$-一致性进一步保证 $T\nvdash\neg G$；Rosser 加强形式仅需一致性即可得到两端均不可证的句子 $R$。

**核心证明思路**：

1. 取 $\psi(x)=\neg\mathrm{Prov}_T(x)$，由对角线引理得 Gödel 句 $G$ 满足 $T\vdash G\leftrightarrow\neg\mathrm{Prov}_T(\ulcorner G\urcorner)$，即 $G$ 断言“自身不可证”。
2. 若 $T\vdash G$，则 $T$ 内可验证这一证明的存在性，故 $T\vdash\mathrm{Prov}_T(\ulcorner G\urcorner)$；结合上式得 $T\vdash\neg\mathrm{Prov}_T(\ulcorner G\urcorner)$，与 $T$ 的一致性矛盾。因此 $T\nvdash G$。
3. 对原 Gödel 句，若外加 $\omega$-一致性，则由 $T\vdash\neg G$ 可推出 $T\vdash\mathrm{Prov}_T(\ulcorner G\urcorner)$，进而存在标准自然数编码的 $G$ 的证明，与 $T\nvdash G$ 矛盾；若仅假设一致性，使用 Rosser 句可同时排除 $T\vdash\neg G$。故 $T$ 不完备。

> **可计算性直觉（停机问题规约视角）**：若一致、递归公理化且能表示足够算术的理论 $T$ 还是完备的，则同时枚举 $T$ 的全部证明，必在有限步内遇到任一闭式 $\varphi$ 或 $\neg\varphi$ 的证明，且一致性保证二者恰遇其一，于是 $\mathrm{Th}(T)$ 可判定。
> 但停机集 $K$ 是递归可枚举而不可判定的；在 $\Sigma_1$-完备性与 $\Sigma_1$-可靠性下，“机器 $e$ 在输入 $n$ 上停机”可在 $T$ 中译为 $\Sigma_1$ 句 $\sigma_{e,n}$ 使停机 $\iff T\vdash\sigma_{e,n}$，这将导致 $K$ 可判定，矛盾。仅假设一致性时，改用两个递归不可分的递归可枚举集合证明不可判定性。

**Gödel 第二不完备定理**：设 $T$ 是递归公理化、包含足够强算术（如 PA，足以形式化 Hilbert–Bernays–Löb 可证性条件）的一致理论，则

$$
T\nvdash\mathrm{Con}(T),
$$

即 $T$ 不能证明自身的一致性。

**核心证明思路**：

1. 记 $\Box A=\mathrm{Prov}_T(\ulcorner A\urcorner)$。由可证性条件得 $T\vdash\Box G\to\Box\neg\Box G$ 和 $T\vdash\Box G\to\Box\Box G$，故 $T\vdash\Box G\to\Box\bot$，进而 $T\vdash\neg\Box\bot\to G$（即 $T\vdash\mathrm{Con}(T)\to G$）。
2. 若 $T\vdash\mathrm{Con}(T)$，则由该蕴涵得 $T\vdash G$，与第一不完备定理的 $T\nvdash G$ 矛盾。因此 $T\nvdash\mathrm{Con}(T)$。

> **易错**：~~“不完备定理说明 PA 是错的或自相矛盾的”~~ 第一定理的 Gödel 句在标准自然数模型中为真但在 PA 中不可证；第二定理说明 PA 若一致则无法在自身内部证明一致性，并不蕴含 PA 不一致。

---

## 本章核心定理与公式速查表

| 主题 | 核心内容 |
|---|---|
| 势的比较 | $\lvert A\rvert\le\lvert B\rvert$ 存在单射；$\lvert A\rvert=\lvert B\rvert$ 存在双射；Cantor–Bernstein：双向嵌入推出双射 |
| Cantor 定理 | $\lvert A\rvert<\lvert\mathcal{P}(A)\rvert$；对角线集 $D=\{a\in A:a\notin f(a)\}$ |
| 命题语义 | $\Gamma\models\varphi$：每个满足 $\Gamma$ 的赋值都满足 $\varphi$；$\models\varphi$ 为重言式 |
| 自然演绎 | $\land I/\land E,\ \lor I/\lor E,\ \to I/\to E,\ \bot E$；经典逻辑额外允许 RAA |
| 命题完备性 | $\Gamma\vdash\varphi\iff\Gamma\models\varphi$；Lindenbaum 证法由极大一致集构造反例赋值，Kalmár 证法从各赋值对应的文字集构造推导再逐变元消去假设；推论为紧致性 |
| FOL 语义 | 结构 $\mathcal{M}$、赋值、Tarski 递归定义；$\Gamma\models\varphi$ 为所有模型与赋值均保真 |
| 一阶量词规则 | $\forall I$ 与 $\exists E$ 必须满足特征变元限制；相等规则为 $t=t$ 与替换性 |
| PA | 语言 $\{0,S,+,\cdot\}$，公理 PA1–PA6 加一阶归纳公理模式 |
| 替换与可靠性 | 若 $t$ 对 $x$ 在 $\varphi$ 中可替换（或已作避免捕获的 $\alpha$-换名），则 $\mathcal{M},s\models\varphi[t/x]\iff\mathcal{M},s[x\mapsto t^{\mathcal{M},s}]\models\varphi$；$\Gamma\vdash\varphi\Rightarrow\Gamma\models\varphi$ |
| Henkin 完备性 | Henkin 扩张 → 项模型（按 $\sim$ 商）→ 真值引理 → 模型存在 → $\Gamma\vdash\varphi\iff\Gamma\models\varphi$ |
| ZFC | 外延、分离、配对、并集、幂集、无穷、替换、正则、选择；Kuratowski 有序对 $(a,b)=\{\{a\},\{a,b\}\}$ |
| 不完备性 | 对角线引理给出不动点；对一致、递归公理化且包含 PA 的理论 $T$，第一不完备定理（Rosser 形式）给出不可判定句；对满足 Hilbert–Bernays–Löb 条件的标准可证性谓词，第二不完备定理给出 $T\nvdash\mathrm{Con}(T)$ |
