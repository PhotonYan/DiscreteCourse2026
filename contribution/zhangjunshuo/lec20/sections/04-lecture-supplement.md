# 课堂补充：充分统计量的核证明与倾斜分布

这一节补上课堂转写里讲得较多、但正文只写了结论的两块：

1. 似然比为什么是充分统计量（用核/条件分布严格构造）；
2. 错误指数的倾斜分布公式与 Stein/Chernoff 的细节。

## 记号约定

手写稿和作业使用的是

$$
L(x)=\log\frac{Q(x)}{P(x)}
$$

（$Q$ 相对 $P$ 的对数似然比）。本笔记前面为了配合 LRT 的“高→判 $P$”写法，曾用 $Y=\log(P/Q)=-L$。两者只差一个负号：

$$
Y=-L,\qquad \text{阈值也要变号}.
$$

做作业时按题目定义的 $L$ 写；把本笔记的 $Y$ 换成 $-L$ 即可。

## 似然比是充分统计量：核构造

固定 $L(X)=\ell$。在同一个水平集

$$
\{x:L(x)=\ell\}
$$

上，$Q(x)/P(x)=e^\ell$ 是常数。因此

$$
Q(x\mid L=\ell)
=\frac{Q(x)}{Q(L=\ell)}
=\frac{e^\ell P(x)}{e^\ell P(L=\ell)}
=P(x\mid L=\ell).
$$

也就是说：

> 给定 $L$ 后，$X$ 在 $P$ 和 $Q$ 下的条件分布相同。

因此对任意区分器 $D$，可以构造一个只依赖 $L$ 的随机化区分器 $D'$：给定 $L=\ell$，用同一个条件分布 $P_{X\mid L=\ell}$ 抽一个“虚拟样本”再跑 $D$。于是 $D$ 在 $P,Q$ 下的输出分布分别等于 $D'$ 在 $P,Q$ 下的输出分布：

$$
P(D(X)=1)=P(D'(L(X))=1),\qquad
Q(D(X)=0)=Q(D'(L(X))=0).
$$

这就是“似然比（充分统计量）不丢失关于假设的信息”的严格含义。

## 倾斜分布

令

$$
P_\lambda(x)
=\frac{P(x)e^{\lambda L(x)}}{Z_P(\lambda)},
\qquad
Z_P(\lambda)=\sum_xP(x)e^{\lambda L(x)}.
$$

由于 $e^{\lambda L(x)}=(Q(x)/P(x))^\lambda$，也可写成几何插值

$$
P_\lambda(x)\propto P(x)^{1-\lambda}Q(x)^\lambda.
$$

选择 $\lambda$ 使得

$$
E_{P_\lambda}[L]=\tau
$$

（$\tau$ 是 LRT 阈值对应的对数似然比）。同理，在 $Q$ 下用倾斜

$$
Q_\mu(x)\propto Q(x)e^{\mu L(x)}
$$

选择 $\mu$ 使 $E_{Q_\mu}[L]=\tau$。可以验证 $P_\lambda$ 与 $Q_\mu$ 在合适的参数下是**同一个分布**（几何插值），因此两个错误指数由同一个倾斜分布给出：

$$
\alpha_n
=P(\bar L_n\ge\tau)
\approx\exp\bigl(-nD(P_\lambda\Vert P)\bigr),
$$

$$
\beta_n
=Q(\bar L_n<\tau)
\approx\exp\bigl(-nD(P_\lambda\Vert Q)\bigr).
$$

## Stein 与 Chernoff

- **Stein 引理**：固定第一类错误 $\alpha\in(0,1)$，最优第二类错误满足
  $$
  \beta_n=\exp\bigl(-nD(P\Vert Q)+o(n)\bigr).
  $$
  直观：阈值靠近 $P$ 的高概率区域，倾斜分布趋于 $P$。
- **Chernoff 指数**：若要求两类错误同时指数下降，最优指数为
  $$
  C(P,Q)=-\log\min_{0\le s\le1}\sum_xP(x)^sQ(x)^{1-s}.
  $$
  此时 $\alpha_n,\beta_n\approx e^{-nC(P,Q)}$。

## 与作业 3 的对应

作业 3 要证明：对任意 $D$，存在只依赖 $L$ 的 $D'$，使两类错误概率不变。证明的核心正是上面的条件分布等式

$$
Q(x\mid L=\ell)=P(x\mid L=\ell).
$$

把 $D'$ 定义为“给定 $L$ 后按条件分布抽样再跑 $D$”即可。
