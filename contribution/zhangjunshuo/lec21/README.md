# Lec 21：信道编码、容量与 Reed–Solomon 码

阅读入口：[Markdown](lec21.md) · [LaTeX](lec21.tex) · [PDF](lec21.pdf)

本目录整理 2026 年 11 月 26 日的课堂，依据三页手写稿和两段课堂转写。上一份笔记是 Lec20（11 月 24 日），所以本次编号为 **Lec21**。原始手写稿归档在 [`../手写稿/Lec21-手写原稿.pdf`](../手写稿/Lec21-手写原稿.pdf)。

课堂主线：信道编码/容量 $\to$ 逆定理（DPI+Fano）$\to$ 随机编码可达性/常见信道 $\to$ Reed–Solomon 码与解码。

## 分节

1. [信道编码、容量与逆定理](sections/01-channel-capacity.md)
2. [可达性、随机编码与常见信道](sections/02-achievability.md)
3. [Reed–Solomon 码与纠错解码](sections/03-reed-solomon.md)

## 补充

- [课堂补充：Hamming 球体积与 Gilbert–Varshamov 界](sections/04-coding-bounds.md)

## 本讲必须写清的点

- 容量是 $\max_{P_X}I(X;Y)$，不是某个固定输入分布下的互信息。
- 逆定理的 Fano 项不能漏。
- BEC 与 BSC 的容量公式不要混。
- RS 码的距离 $n-m+1$，条件 $n\le q$。
- Berlekamp–Welch 的 $F=f g$ 与线性方程组。
