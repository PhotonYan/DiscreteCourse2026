# 课堂补充：Hamming 球体积与 Gilbert–Varshamov 界

这一节补上课堂没有展开、但作业第 2 题需要的编码存在性方法：用 Hamming 球体积 + 随机/贪心构造得到 $[\ell,n,d]_2$ 码。

## 基本对象

一个 $[\ell,n,d]_2$ 码是 $\{0,1\}^\ell$ 的一个子集，大小为 $2^n$，任意两个码字距离至少 $d$。

令

$$
V=V(\ell,d-1)
=\sum_{i=0}^{d-1}\binom{\ell}{i}
$$

为半径 $d-1$ 的 Hamming 球大小。若一个码的最小距离为 $d$，则这些球两两不交。

## 随机编码 + union bound

随机独立选 $M=2^n$ 个码字。坏事件是“某两个码字距离 $<d$”。对一对码字，

$$
\Pr[\Delta(C_i,C_j)<d]
=\frac{V}{2^\ell}.
$$

由 union bound：

$$
\Pr[\text{存在坏对}]
\le\binom M2\frac{V}{2^\ell}
\le\frac{M^2V}{2^\ell}.
$$

因此若

$$
M^2V<2^\ell,
$$

就存在一个最小距离为 $d$、大小为 $M$ 的码。取 $M=2^n$：

$$
2^{2n}V<2^\ell.
$$

## 贪心构造

按任意顺序扫描所有可能的码字：若它与已选码字距离都 $\ge d$，就加入。每加入一个码字，至多排除 $V$ 个候选；要选出 $M$ 个码字，只需

$$
M V<2^\ell.
$$

取 $M=2^n$：

$$
2^nV<2^\ell.
$$

贪心比随机 union bound 少一个 $n$ 因子，这正是作业第 2 题 (1)(2) 两个条件的差别来源。

## 球体积估计

题目给的熵不等式可推出（对 $d\le\ell/2$）

$$
\log_2 V
\le d\log_2\frac{e\ell}{d}
=d\log_2e\cdot\ln\frac{\ell}{d}.
$$

因此：

- 随机 union bound：若
  $$
  \ell>2n+d\log_2\frac{e\ell}{d},
  $$
  则存在 $[\ell,n,d]_2$ 码；
- 贪心：若
  $$
  \ell>n+d\log_2\frac{e\ell}{d},
  $$
  则存在。

把 $\log_2e$ 等常数吸收进题目里的 $\alpha$，就得到题目中的两个充分条件。

## 与作业 2 的对应

- (1) 用“随机选 $2^n$ 个码字 + union bound”，得到 $\ell\ge2n+\alpha d\ln(\ell/d)$；
- (2) 用“贪心逐个加入”，把 $2n$ 改进为 $n$，得到 $\ell\ge n+\alpha d\ln(\ell/d)$。

具体常数不需要在笔记里定死；关键是**随机/贪心 + 球体积估计**这两步。
