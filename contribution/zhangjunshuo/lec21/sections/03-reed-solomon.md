# Reed–Solomon 码与纠错解码

这一节给出一个具体的最优纠错码：**Reed–Solomon 码**。它通过“在有限域上取多项式值”构造，能达到 Singleton 界，因此是 MDS 码；解码可以用 Berlekamp–Welch 算法。

**本节用到的记号：** 有限域 $\mathbb F_q$；码长 $n$、消息长度 $m$、最小距离 $d$；$[n,m,d]_q$ 码；$\alpha_1,\dots,\alpha_n\in\mathbb F_q$ 为互异求值点；Hamming 距离 $\Delta(\cdot,\cdot)$。

## 码的参数与 Singleton 界

一个 $[n,m,d]_q$ 码是 $\mathbb F_q^n$ 的一个子集，满足：

- 码字长度 $n$；
- 码字个数 $q^m$（信息量 $m$ 个符号）；
- 任意两个不同码字的最小 Hamming 距离为 $d$。

**Singleton 界.**

$$
d\le n-m+1.
$$

也就是说，给定长度和信息量，最小距离不可能超过 $n-m+1$。达到这个界的码称为 **MDS 码**（maximum distance separable）。

## Reed–Solomon 构造

取有限域 $\mathbb F_q$ 中 $n$ 个互异点

$$
\alpha_1,\dots,\alpha_n\in\mathbb F_q,\qquad n\le q.
$$

消息是 $m$ 个符号 $(w_0,\dots,w_{m-1})\in\mathbb F_q^m$，对应多项式

$$
f_w(x)=w_0+w_1x+\cdots+w_{m-1}x^{m-1},
\qquad \deg f_w\le m-1.
$$

编码为

$$
w\longmapsto
\bigl(f_w(\alpha_1),\dots,f_w(\alpha_n)\bigr).
$$

这是 $[n,m,n-m+1]_q$ 的 Reed–Solomon 码。

**距离证明.** 两个不同消息 $f,g$ 的差 $f-g$ 是一个非零、次数 $\le m-1$ 的多项式，最多有 $m-1$ 个根。因此 $f,g$ 在 $n$ 个点中最多有 $m-1$ 个相同，至少 $n-m+1$ 个不同：

$$
d\ge n-m+1.
$$

结合 Singleton 界，$d=n-m+1$，所以 RS 码是 MDS 码。

## 解码：擦除与错误

**只有擦除（erasure）.** 若已知丢失了 $e$ 个位置，剩下 $n-e$ 个点的值。只要

$$
n-e\ge m,
$$

就可以用剩下的点插值恢复次数 $\le m-1$ 的多项式，从而恢复所有位置。因此 RS 码可以纠正 $n-m$ 个擦除。

**有错误（error）.** 若最多有 $t$ 个位置被改错，且

$$
2t\le d-1=n-m,
$$

则唯一解码是可能的。

## Berlekamp–Welch 解码

设收到的向量为 $y_1,\dots,y_n$；其中至多 $t$ 个位置有错。我们要找消息多项式 $f$（$\deg f\le m-1$）。

**构造两个多项式.**

- 错误定位多项式
  $$
  g(x)=\prod_{i:\,y_i\ne f(\alpha_i)}(x-\alpha_i),
  $$
  它在所有错误位置为零，$\deg g\le t$；
- 辅助多项式
  $$
  F(x)=f(x)g(x),
  $$
  其次数 $\le(m-1)+t$。

对每个 $i$，都有

$$
F(\alpha_i)=f(\alpha_i)g(\alpha_i)=g(\alpha_i)y_i.
$$

这是一个关于 $F,g$ 系数的线性方程组；未知数个数约为 $(m+t)+ (t+1)$，方程有 $n$ 个。当 $2t\le n-m$ 时可解。

**解码步骤.**

1. 解线性方程组，求 $F,g$；
2. 若 $g\ne0$，输出
   $$
   f=\frac{F}{g};
   $$
3. 对 $f$ 重新编码，验证与接收向量一致（或检查错误数）。

在正确位置 $g(\alpha_i)\ne0$，有 $F(\alpha_i)/g(\alpha_i)=y_i=f(\alpha_i)$；在错误位置 $g(\alpha_i)=0$，不影响比值。因此恢复出 $f$。

## 优缺点

**优点.**

- 达到 Singleton 界，距离最优；
- 有高效的代数解码算法；
- 适合符号较大的字母表（如 $q=256$ 的存储/通信）。

**缺点.**

- 需要 $n\le q$，字母表不能太小；
- 二元信道不能直接用大字母表 RS；小字母表需要其他码（BCH、LDPC、极化码等）；
- 解码复杂度高于简单线性码。

## 常见错误

- 把 $[n,m,d]$ 中的 $m$ 当成码字长度；$m$ 是消息符号数/维数。
- 把 RS 码的距离写成 $n-m$；应为 $n-m+1$。
- 忘记 $n\le q$ 的条件；RS 需要足够大的域。
- 把“纠错”与“检错”混淆：距离 $d$ 可纠正 $\lfloor(d-1)/2\rfloor$ 个错误。
