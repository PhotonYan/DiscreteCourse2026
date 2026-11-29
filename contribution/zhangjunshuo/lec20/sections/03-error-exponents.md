# 错误指数：Sanov、Stein 与 Chernoff

有了 LRT，下一步要问：当样本数 $n\to\infty$ 时，两类错误能以多快的指数速度下降？答案由 KL 散度给出：**Stein 引理**、**Chernoff 指数**和**倾斜分布**。

**本节用到的记号：** $Y_i=\log(P(X_i)/Q(X_i))$；$D(P\Vert Q)$ 为 KL；$R_\tau$ 为倾斜分布；$C(P,Q)$ 为 Chernoff 信息；$\alpha_n,\beta_n$ 为两类错误。

## 单样本对数似然比

令

$$
Y=\log\frac{P(X)}{Q(X)}.
$$

则

$$
E_{X\sim P}[Y]=D(P\Vert Q)>0,\qquad
E_{X\sim Q}[Y]=-D(Q\Vert P)<0.
$$

也就是说，在 $P$ 下 $Y$ 平均为正，在 $Q$ 下平均为负；LRT 就是在看 $Y$ 的和偏向哪一边。

对 $n$ 个样本，

$$
\bar Y_n=\frac1n\sum_{i=1}^n\log\frac{P(X_i)}{Q(X_i)}.
$$

由大数定律，$P$ 下 $\bar Y_n\to D(P\Vert Q)$，$Q$ 下 $\bar Y_n\to-D(Q\Vert P)$。阈值 $\tau$ 取在两者之间时，两类错误都是大偏差事件。

## 倾斜分布与指数

设阈值对应的倾斜分布为 $R_\tau$，它满足

$$
R_\tau(x)\propto P(x)\exp\Bigl(\lambda\log\frac{P(x)}{Q(x)}\Bigr)
$$

（$\lambda$ 的选择使得 $E_{R_\tau}[\log(P/Q)]=\tau$）。直观：$R_\tau$ 是“在 $P$ 与 $Q$ 之间、使似然比均值恰好为 $\tau$”的分布。

由 Sanov 大偏差（或 Chernoff 型估计）：

$$
\boxed{
\alpha_n=P(\bar Y_n\ge\tau)
\approx\exp\bigl(-nD(R_\tau\Vert P)\bigr),
}
$$

$$
\boxed{
\beta_n=Q(\bar Y_n<\tau)
\approx\exp\bigl(-nD(R_\tau\Vert Q)\bigr).
}
$$

这两个指数就是 Neyman–Pearson 区域边界在 $n\to\infty$ 时的“斜率”：第一类错误降得快，第二类错误就降得慢，反之亦然。

## Stein 引理

固定第一类错误 $\alpha\in(0,1)$（不随 $n\to\infty$ 指数小，只要求不超过常数 $\alpha$）。在最优检验下，第二类错误满足

$$
\boxed{
\beta_n=\exp\bigl(-nD(P\Vert Q)+o(n)\bigr)
}.
$$

也就是说，固定一个方向的错误后，另一个方向的最优指数就是 $D(P\Vert Q)$。

**直观.** 要让第一类错误保持常数，阈值只能放在 $P$ 的高概率区域附近；此时倾斜分布 $R_\tau\to P$，所以第二类错误的指数趋于 $D(P\Vert Q)$。

## Chernoff 指数

如果要求两类错误同时以指数速度下降（例如先验等概率、最小化总错误），最优指数由 **Chernoff 信息**给出：

$$
\boxed{
C(P,Q)
=-\log\min_{0\le s\le1}\sum_xP(x)^sQ(x)^{1-s}
}.
$$

在最优检验下，两类错误都约为

$$
\exp\bigl(-nC(P,Q)\bigr).
$$

**理解.** $s$ 在 $P$ 与 $Q$ 之间插值；最优的 $s$ 对应 Neyman–Pearson 区域边界上与对角线相交的点。$C(P,Q)$ 是对称的量：$C(P,Q)=C(Q,P)$。

## 与假设检验区域的关系

把 $R(P,Q)$ 的边界参数化：阈值 $\tau$ 从 $-\infty$ 到 $+\infty$，对应倾斜分布从 $Q$ 到 $P$。

- 左上角附近：第一类错误小，第二类错误大；
- 右下角附近：第二类错误小，第一类错误大；
- 边界上的指数由 $D(R_\tau\Vert P)$ 与 $D(R_\tau\Vert Q)$ 给出；
- 固定一个错误为常数，另一个错误的最优指数是 Stein 的 $D(P\Vert Q)$；
- 要求两个错误同阶，得到 Chernoff 指数。

## 例子：Bernoulli 假设

若 $P=\mathrm{Bern}(p)$、$Q=\mathrm{Bern}(q)$，则

$$
D(P\Vert Q)=p\log\frac pq+(1-p)\log\frac{1-p}{1-q}.
$$

Stein 引理说：固定第一类错误后，第二类错误的最优指数是 $D(P\Vert Q)$；Chernoff 指数则通过最小化 $\sum_xP^sQ^{1-s}$ 得到。

## 常见错误

- 把 Stein 指数写成 $D(Q\Vert P)$；固定第一类错误时是 $D(P\Vert Q)$（方向取决于哪个假设固定）。
- 把 Chernoff 指数与 $D(P\Vert Q)$ 混为一谈；后者是单边固定错误时的指数，前者是两边同时下降时的指数。
- 把倾斜分布写成 $P$ 或 $Q$；它一般是二者的几何插值。
- 忘记“指数相同”不等于“常数相同”：$e^{-nD}$ 前面还可能有多项式因子。
