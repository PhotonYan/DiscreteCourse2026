# 第五部分：概率论与信息论

## 5.1 离散概率基础与概率生成函数（PGF）

| **核心结论** |
| :--- |
| 对取值于 $\mathbb Z_{\ge0}$ 的 $X$，PGF $G_X(z)=\mathbb E[z^X]$（$\lvert z\rvert\le1$）唯一决定分布；$\mathbb E[X]=G_X'(1^-)$（允许 $+\infty$），$\mathbb E[X^2]<\infty$ 时 $\mathrm{Var}(X)=G_X''(1^-)+G_X'(1^-)-\big(G_X'(1^-)\big)^2$；独立和与随机个数和分别对应 PGF 的乘积与复合。 |

### 基本概念

- **离散概率空间（Discrete probability space，$(\Omega,\Pr)$）**：$\Omega$ 至多可数，$p(\omega)=\Pr[\omega]\ge0$，$\sum_\omega p(\omega)=1$；随机变量 $X:\Omega\to\mathcal X$，$p_X(x)=\Pr[X=x]$。

- **期望与线性性（Expectation，linearity）**（设 $X,X_1,\dots,X_n$ 为可积实值随机变量，即 $\mathbb E\lvert X_i\rvert<\infty$）：$\mathbb E[X]=\sum_xx\,p_X(x)$，且

$$
\mathbb E\Big[a_0+\sum_{i=1}^n a_iX_i\Big]=a_0+\sum_{i=1}^n a_i\mathbb E[X_i],
$$

  **无需独立性**。

- **条件概率与条件期望（Conditional probability / expectation）**（设 $X$ 可积，即 $\mathbb E\lvert X\rvert<\infty$）：$\Pr[X=x\mid Y=y]=\frac{\Pr[X=x,Y=y]}{\Pr[Y=y]}$（$\Pr[Y=y]>0$），$\mathbb E[X\mid Y=y]=\sum_xx\Pr[X=x\mid Y=y]$；$\mathbb E[X\mid Y]$ 是 $Y$ 的随机函数。**全期望公式（law of total expectation）**：

$$
\mathbb E[X]=\mathbb E\big[\mathbb E[X\mid Y]\big]=\sum_{y:\Pr[Y=y]>0}\Pr[Y=y]\,\mathbb E[X\mid Y=y].
$$

- **方差与协方差（Variance / covariance）**（设 $\mathbb E[X^2],\mathbb E[Y^2]<\infty$）：$\mathrm{Var}(X)=\mathbb E[X^2]-(\mathbb EX)^2$，$\mathrm{Cov}(X,Y)=\mathbb E[XY]-\mathbb EX\,\mathbb EY$，$\mathrm{Var}(X+Y)=\mathrm{Var}(X)+\mathrm{Var}(Y)+2\mathrm{Cov}(X,Y)$；$X\perp Y\Rightarrow\mathrm{Cov}(X,Y)=0$（反之不成立）。

> **易错**：不相关 $\not\Rightarrow$ 独立。反例：$X\sim\mathrm{Unif}\{-1,0,1\}$，$Y=X^2$，则 $\mathrm{Cov}(X,Y)=\mathbb E[X^3]=0$，但 $Y$ 由 $X$ 完全决定，二者不独立。~~常见误区：把 $\mathrm{Cov}=0$ 当作独立~~。

### 概率生成函数（PGF）

- **定义（Probability Generating Function，PGF；设 $X\in\mathbb Z_{\ge0}$ 几乎必然）**：

$$
G_X(z)=\mathbb E[z^X]=\sum_{k\ge0}\Pr[X=k]\,z^k,\qquad |z|\le1.
$$

- **基本性质**：
  - $G_X(1)=1$，其在 $z=0$ 处的泰勒系数即分布列，故 $G_X$ **唯一决定分布**。
  - 逐项求导得下降阶乘矩（左导数，允许 $+\infty$）$G_X^{(r)}(1^-)=\mathbb E[(X)_r]=\mathbb E[X(X-1)\cdots(X-r+1)]$，于是

$$
\mathbb E[X]=G_X'(1^-),\qquad \mathbb E[X^2]=G_X''(1^-)+G_X'(1^-),
$$

$$
\mathrm{Var}(X)=G_X''(1^-)+G_X'(1^-)-\big(G_X'(1^-)\big)^2\quad(\text{设 }\mathbb E[X^2]<\infty).
$$

- **独立和的 PGF**：$X\perp Y\Rightarrow G_{X+Y}(z)=\mathbb E[z^X]\mathbb E[z^Y]=G_X(z)G_Y(z)$（卷积变乘积）。

- **随机个数求和（复合 PGF，compound PGF）**：设 $N,X_i\in\mathbb Z_{\ge0}$ 几乎必然，$X_i$ i.i.d.，$N$ 独立于整个序列 $\{X_i\}$，$S_N=\sum_{i=1}^NX_i$，由全期望公式

$$
G_{S_N}(z)=\mathbb E\big[G_X(z)^N\big]=G_N\big(G_X(z)\big),\qquad \mathbb E[S_N]=\mathbb EN\,\mathbb EX,\quad \mathrm{Var}(S_N)=\mathbb EN\,\mathrm{Var}(X)+\mathrm{Var}(N)(\mathbb EX)^2,
$$

  其中后两式设 $\mathbb E[N^2],\mathbb E[X_1^2]<\infty$。

### 常见离散分布的 PGF 速查表

| 分布 | 分布列 | $G_X(z)$ | $\mathbb E[X]$ | $\mathrm{Var}(X)$ |
|---|---|---|---|---|
| $\mathrm{Bern}(p)$ | $p^k(1-p)^{1-k},\ k\in\{0,1\}$ | $1-p+pz$ | $p$ | $p(1-p)$ |
| $\mathrm{Bin}(n,p)$ | $\binom nk p^k(1-p)^{n-k}$ | $(1-p+pz)^n$ | $np$ | $np(1-p)$ |
| $\mathrm{Geom}(p)$（取值 $1,2,\dots$，$0<p\le1$） | $(1-p)^{k-1}p,\ k\ge1$ | $\dfrac{pz}{1-(1-p)z}$ | $\dfrac1p$ | $\dfrac{1-p}{p^2}$ |
| $\mathrm{NB}(r,p)$（第 $r$ 次成功时总次数，$0<p\le1$，$r\in\mathbb Z_{\ge1}$，$k\ge r$） | $\binom{k-1}{r-1}p^r(1-p)^{k-r}$ | $\Big(\dfrac{pz}{1-(1-p)z}\Big)^{r}$ | $\dfrac rp$ | $\dfrac{r(1-p)}{p^2}$ |
| $\mathrm{Pois}(\lambda)$ | $e^{-\lambda}\lambda^k/k!$ | $e^{\lambda(z-1)}$ | $\lambda$ | $\lambda$ |

推导即 PGF 运算：二项是 $n$ 个独立 Bernoulli 之**和**，负二项是 $r$ 个独立几何之**和**，故二者的 PGF 分别是相应 PGF 的乘积；Poisson 由 $(1-p+pz)^n=(1+\frac{\lambda(z-1)}{n}+o(\frac1n))^n\to e^{\lambda(z-1)}$（$np\to\lambda$）。

> **易错**：负二项分布有双约定，做题务必先看定义！
> - **总试验次数 $X$**：$X$ 为达到第 $r$ 次成功的**总试验次数**（$X\ge r$），$G_X(z)=\big(\frac{pz}{1-(1-p)z}\big)^r$，$\mathbb E[X]=\frac rp$。
> - **失败次数 $Y$**：$Y$ 为第 $r$ 次成功前的**失败次数**（$Y\ge0$），$G_Y(z)=\big(\frac{p}{1-(1-p)z}\big)^r$，$\mathbb E[Y]=\frac{r(1-p)}{p}$。
> - 二者满足 $X=Y+r$，故 $G_X(z)=z^rG_Y(z)$（等价地 $G_Y(z)=z^{-r}G_X(z)$ 对 $z\ne0$，$z=0$ 处取可去延拓 $G_Y(0)=p^r$）。~~常见误区：不看定义就把 $\frac rp$ 与 $\frac{r(1-p)}p$ 混用~~。

---

## 5.2 信息论基础：熵、散度、互信息与不等式

| **核心结论** |
| :--- |
| 熵满足链式法则与条件不增熵；KL 散度非负（Gibbs 不等式）且经数据处理单调不增，并与 TV 距离由 Pinsker 不等式相连；互信息的链式法则、DPI 与 Shearer 引理构成后续大偏差、压缩与信道编码的共同代数骨架。 |

> **易错**：务必区分 $\log_2$（单位 bit，概率形如 $2^{-nD}$）与 $\ln$（单位 nat，形如 $e^{-nD_{\ln}}$，且 $D_{\ln}=(\ln2)D_2$）。Pinsker 紧形式为 $\mathrm{TV}\le\sqrt{\frac{\ln2}{2}D_2}=\sqrt{\frac12D_{\ln}}$，~~而非 $\sqrt{\frac12D_2}$~~。

### 熵、联合熵与条件熵

- **Shannon 熵（Shannon entropy，$H(X)$）**：$H(X)=-\sum_{x\in\mathcal X}p(x)\log_2p(x)=\mathbb E[-\log_2p(X)]$（约定 $0\log0=0$），单位比特，度量平均不确定性。

- **二元熵（binary entropy）**：$h(p)=-p\log_2p-(1-p)\log_2(1-p)$，在 $[0,1]$ 上凹且对称，$h(0)=h(1)=0$，$h(1/2)=1$。

- **非负性与最大熵界**（设 $1\le\lvert\mathcal X\rvert<\infty$）：$0\le H(X)\le\log_2\lvert\mathcal X\rvert$，右侧取等 $\iff X$ 均匀。*证明*：设 $U$ 均匀，由 Gibbs 不等式（见下）$D(P\Vert U)=\sum_xP(x)\log\frac{P(x)}{1/\lvert\mathcal X\rvert}=\log_2\lvert\mathcal X\rvert-H(P)\ge0$，等号 $\iff P=U$。

- **联合熵与条件熵（joint / conditional entropy）**：

$$
H(X,Y)=-\sum_{x,y}p(x,y)\log p(x,y),\qquad H(X\mid Y)=\sum_y p(y)H(X\mid Y=y)=-\sum_{x,y}p(x,y)\log p(x\mid y),
$$

  两项满足 $H(X,Y)=H(X)+H(Y\mid X)=H(Y)+H(X\mid Y)$。

- **链式法则（chain rule）**：

$$
H(X_1,\dots,X_n)=\sum_{i=1}^nH(X_i\mid X_1,\dots,X_{i-1}),
$$

  *证明*：对 $n$ 归纳，反复用 $H(X,Y)=H(Y)+H(X\mid Y)$。

- **条件不增熵与次可加性（conditioning reduces entropy / subadditivity；设各边缘熵有限）**：$H(X\mid Y)\le H(X)$，等价于 $H(X,Y)\le H(X)+H(Y)$，等号 $\iff X\perp Y$；一般 $H(X^n)\le\sum_iH(X_i)$。

  *证明思路*：
  1. KL 视角：$I(X;Y)=D(P_{X,Y}\Vert P_XP_Y)\ge0$ 且 $I(X;Y)=H(X)-H(X\mid Y)$（KL 非负见下）。
  2. Jensen 视角：设 $Y\sim q$，$t\mapsto-t\log t$ 凹，故 $\sum_yq(y)H(X\mid Y=y)\le H\big(\sum_yq(y)p(\cdot\mid y)\big)=H(X)$。

### 全变差距离与耦合引理

- **全变差距离（Total Variation distance，TV 距离 / 统计距离）与耦合引理（coupling lemma）**：

$$
\mathrm{TV}(P,Q)=\frac12\lVert P-Q\rVert_1=\frac12\sum_x\lvert P(x)-Q(x)\rvert=\sup_{A\subseteq\mathcal X}\lvert P(A)-Q(A)\rvert=\inf_{(X,Y)}\Pr[X\ne Y],
$$

  下确界取遍所有边缘为 $P,Q$ 的耦合 $(X,Y)$。

  *证明思路*：
  1. 上界与取等：取 $A^*=\{x:P(x)>Q(x)\}$，对任意事件 $A$ 有 $P(A)-Q(A)\le\sum_x(P-Q)^+=\frac12\lVert P-Q\rVert_1$，$A^*$ 取等。
  2. 耦合下界：$\Pr[X\ne Y]\ge\Pr[X\in A^*,Y\notin A^*]\ge P(A^*)-Q(A^*)=\mathrm{TV}$。
  3. 耦合上界（显式耦合）：令 $M(x)=\min\{P(x),Q(x)\}$，以概率 $M(x)$ 令 $X=Y=x$；剩余质量 $\mathrm{TV}$ 分别按 $(P-M)/\mathrm{TV}$、$(Q-M)/\mathrm{TV}$ 独立抽取，则 $\Pr[X\ne Y]=\mathrm{TV}$。

### KL 散度与 Gibbs 不等式

- **KL 散度（Kullback–Leibler divergence，相对熵）**：

$$
D(P\Vert Q)=\sum_{x\in\mathcal X}P(x)\log_2\frac{P(x)}{Q(x)}\in[0,+\infty],
$$

  约定 $0\log\frac00=0$，若 $\exists x:P(x)>0=Q(x)$ 则为 $+\infty$。KL 散度**一般不具对称性**（$\exists P,Q:\ D(P\Vert Q)\ne D(Q\Vert P)$，但某些 $P\ne Q$ 也可相等），且不满足三角不等式。

> **易错**：$D(P\Vert Q)$ 与 $D(Q\Vert P)$ 一般不等，且 $D$ 不满足三角不等式——它是"散度"而非度量；$\mathrm{TV}$ 才是度量（对称、满足三角不等式）。~~常见误区：把 KL 散度当距离、或随手交换 $P,Q$~~。

- **Gibbs 不等式（Gibbs' inequality）**：$D(P\Vert Q)\ge0$，等号 $\iff P=Q$。

  *证明*：用 $\ln u\le u-1$（$u=1$ 取等），取 $u=Q(x)/P(x)$：

$$
D_{\ln}(P\Vert Q)\ge\sum_{x:P(x)>0}P(x)\Big(1-\frac{Q(x)}{P(x)}\Big)=1-\sum_{x:P(x)>0}Q(x)\ge0,
$$

  等号要求逐点 $P(x)=Q(x)$ 且 $Q$ 不在 $P=0$ 处放质量，即 $P=Q$。

- **Bernoulli KL 散度**：$d(p\Vert q)=p\log_2\frac pq+(1-p)\log_2\frac{1-p}{1-q}$（约定 $0\log\frac00=0$）；如 $d(p\Vert\frac12)=1-h(p)$。

- **与均匀分布熵的关系**（设 $1\le\lvert\mathcal X\rvert<\infty$）：$U$ 为均匀分布时 $D(P\Vert U)=\log_2\lvert\mathcal X\rvert-H(P)$，故"最大熵 = 均匀"是 Gibbs 不等式的推论；同理 $\log\lvert\mathcal X\rvert-H(X\mid Y)=D(P_{X\mid Y}\Vert U\mid P_Y)\ge0$。

### 随机核、条件 KL 与 KL 链式法则

- **随机核（Markov kernel）**：给定 $P_X$，随机核 $P_{Y\mid X}=\{P_{Y\mid X}(\cdot\mid x)\}_{x\in\mathcal X}$ 定义联合分布 $P_{X,Y}(x,y)=P_X(x)P_{Y\mid X}(y\mid x)$，诱导 $P_Y(y)=\sum_xP_X(x)P_{Y\mid X}(y\mid x)$。

- **条件 KL 散度（conditional KL divergence）**：

$$
D(P_{Y\mid X}\Vert Q_{Y\mid X}\mid P_X)=\sum_xP_X(x)\,D\big(P_{Y\mid X}(\cdot\mid x)\,\Vert\,Q_{Y\mid X}(\cdot\mid x)\big)\ge0.
$$

- **KL 散度的链式法则（chain rule for KL）**：

$$
D(P_{X,Y}\Vert Q_{X,Y})=D(P_X\Vert Q_X)+D(P_{Y\mid X}\Vert Q_{Y\mid X}\mid P_X),
$$

$$
D(P_{X^n}\Vert Q_{X^n})=\sum_{i=1}^nD\big(P_{X_i\mid X^{i-1}}\Vert Q_{X_i\mid X^{i-1}}\mid P_{X^{i-1}}\big).
$$

  *证明*：$\log\frac{P(x,y)}{Q(x,y)}=\log\frac{P(x)}{Q(x)}+\log\frac{P(y\mid x)}{Q(y\mid x)}$，乘 $P(x,y)$ 对 $x,y$ 求和；迭代即得第二式。若 $P_{X^n}=\prod_iP_{X_i}$、$Q_{X^n}=\prod_iQ_{X_i}$，则 $D(P_{X^n}\Vert Q_{X^n})=\sum_iD(P_{X_i}\Vert Q_{X_i})$；i.i.d. 时为 $nD(P\Vert Q)$。

### Pinsker 不等式

- **Pinsker 不等式（Pinsker's inequality）**：自然对数形式 $\mathrm{TV}(P,Q)\le\sqrt{\tfrac12D_{\ln}(P\Vert Q)}$；以 2 为底时 $D_{\ln}=(\ln2)D_2$，故紧形式为

$$
\mathrm{TV}(P,Q)\le\sqrt{\frac{\ln2}{2}\,D_2(P\Vert Q)}\approx0.5887\sqrt{D_2(P\Vert Q)},\qquad \lVert P-Q\rVert_1\le\sqrt{2\ln2\cdot D_2(P\Vert Q)}.
$$

  注意 $\mathrm{TV}\le\sqrt{\frac12D_2}$ 虽成立但常数非最优（紧常数是 $\frac{\ln2}{2}$）。

  *证明思路*：
  1. 取 $A^*=\{x:P(x)\ge Q(x)\}$，$\mathrm{TV}=P(A^*)-Q(A^*)$。
  2. 把 $x$ 粗粒化为二元变量 $\mathbf 1_{A^*}(x)$，由 KL 链式法则（数据处理）

$$
D_{\ln}(P\Vert Q)\ge d_{\ln}\big(P(A^*)\Vert Q(A^*)\big)\ge2\big(P(A^*)-Q(A^*)\big)^2=2\,\mathrm{TV}(P,Q)^2,
$$

  3. 其中 $d_{\ln}(a\Vert b)\ge2(a-b)^2$ 对一切 $a,b\in[0,1]$ 成立，开方即得。

### 互信息与数据处理不等式

- **互信息（mutual information）**：

$$
I(X;Y)=D(P_{X,Y}\Vert P_X\times P_Y)\ge0
$$

（KL 定义恒有意义；当相关熵有限时 $I(X;Y)=H(X)-H(X\mid Y)=H(Y)-H(Y\mid X)=H(X)+H(Y)-H(X,Y)$；无限熵时避免 $\infty-\infty$，应保留 KL 定义）。

- **条件互信息（conditional mutual information）**：

$$
I(X;Y\mid Z)=D(P_{X,Y\mid Z}\Vert P_{X\mid Z}P_{Y\mid Z}\mid P_Z)
$$

（相关条件熵有限时 $=H(X\mid Z)-H(X\mid Y,Z)$）。

- **基本性质**：$I(X;Y)=0\iff X\perp Y$，$I(X;X)=H(X)$。
- **链式法则**：$I(X_1,\dots,X_n;Y)=\sum_{i=1}^nI(X_i;Y\mid X_1,\dots,X_{i-1})$（对 $H(X^n)-H(X^n\mid Y)$ 用熵链式法则）；另有 $I(X;Y,Z)=I(X;Y)+I(X;Z\mid Y)$。

> **易错**：$I(X;Y)$ 与 $I(X;Y\mid Z)$ 无固定大小关系。
> - *条件化增加信息*：$X,Z$ 独立均匀比特，$Y=X\oplus Z$。$Y\perp X$ 故 $I(X;Y)=0$，但 $I(X;Y\mid Z)=H(X\mid Z)-H(X\mid Y,Z)=1$。
> - *条件化抹去信息*：$X=Y$ 为均匀比特，$Z=X$。$I(X;Y)=1$，但 $I(X;Y\mid Z)=0$。

- **Markov 链**：$X\to Y\to Z$ 指 $P_{X,Y,Z}=P_XP_{Y\mid X}P_{Z\mid Y}$，等价于 $P_{X,Z\mid Y}=P_{X\mid Y}P_{Z\mid Y}$，即 $I(X;Z\mid Y)=0$。

- **数据处理不等式（Data Processing Inequality，DPI）——互信息版本**：$X\to Y\to Z\Rightarrow I(X;Z)\le I(X;Y)$ 且 $I(X;Z)\le I(Y;Z)$。

  *证明*：$I(X;Y)=I(X;Y,Z)=I(X;Z)+I(X;Y\mid Z)\ge I(X;Z)$。

- **DPI——KL 版本**：设 $P_{XYZ}=P_XP_{Y\mid X}W_{Z\mid Y}$，$Q_{XYZ}=Q_XQ_{Y\mid X}W_{Z\mid Y}$（同通道 $W$ 后处理），则 $D(P_{XZ}\Vert Q_{XZ})\le D(P_{XY}\Vert Q_{XY})$；更一般 $D(P_{Z\mid X}\Vert Q_{Z\mid X}\mid P_X)\le D(P_{Y\mid X}\Vert Q_{Y\mid X}\mid P_X)$。

  *证明思路*：
  1. 对 $D(P_{XYZ}\Vert Q_{XYZ})$ 用两种顺序的链式法则。
  2. 按 $Y$ 再按 $Z\mid Y$：因两者过同一 $W$，含 $Z$ 的条件项为 0，得 $=D(P_{XY}\Vert Q_{XY})$。
  3. 按 $(X,Z)$ 再按 $Y\mid XZ$：$=D(P_{XZ}\Vert Q_{XZ})+D(P_{Y\mid XZ}\Vert Q_{Y\mid XZ}\mid P_{XZ})\ge D(P_{XZ}\Vert Q_{XZ})$。
  4. 取 $P_X=Q_X$、$Q_{Y\mid X}=P_Y$ 即得互信息版本。

### Shearer 引理与 Loomis–Whitney 不等式

- **Shearer 引理（Shearer's lemma）**：设 $X_1,\dots,X_n$ 离散，$\mathcal S$ 为 $[n]$ 的子集族，存在整数 $k\in\mathbb Z_{\ge1}$ 使每个 $i$ 至少属于 $k$ 个 $S\in\mathcal S$，记 $X_S=(X_i)_{i\in S}$，则

$$
H(X_1,\dots,X_n)\le\frac1k\sum_{S\in\mathcal S}H(X_S);\qquad\text{三元特例（}k=2\text{）：}\quad 2H(X,Y,Z)\le H(X,Y)+H(Y,Z)+H(Z,X).
$$

  *证明思路*：
  1. 固定指标顺序，对每个 $S$ 用链式法则 $H(X_S)=\sum_{i\in S}H(X_i\mid X_{S\cap[i-1]})$。
  2. 求和交换次序并利用条件不增熵（$S\cap[i-1]\subseteq[i-1]$）：

$$
\sum_{S\in\mathcal S}H(X_S)=\sum_{i=1}^n\sum_{S\ni i}H\big(X_i\mid X_{S\cap[i-1]}\big)\ge\sum_{i=1}^n\lvert\{S\ni i\}\rvert H\big(X_i\mid X_{[i-1]}\big)\ge kH(X^n).
$$

- **应用：Loomis–Whitney 不等式（Loomis–Whitney inequality）**：设 $S\subseteq\mathbb Z^3$ 有限，$S_{xy},S_{yz},S_{zx}$ 为三个坐标平面投影，则 $\lvert S\rvert^2\le\lvert S_{xy}\rvert\,\lvert S_{yz}\rvert\,\lvert S_{zx}\rvert$。

  *证明*：$(X,Y,Z)$ 在 $S$ 上均匀，则 $H(X,Y,Z)=\log\lvert S\rvert$ 且 $H(X,Y)\le\log\lvert S_{xy}\rvert$ 等，代入三元 Shearer：$2\log\lvert S\rvert\le\log\lvert S_{xy}\rvert+\log\lvert S_{yz}\rvert+\log\lvert S_{zx}\rvert$。高维：对 $S\subseteq\mathbb Z^d$，去掉第 $i$ 坐标的投影满足 $\lvert S\rvert^{d-1}\le\prod_{i=1}^d\lvert S_{-i}\rvert$。

---

## 5.3 集中不等式：Chernoff 与 Sanov 界

| **核心结论** |
| :--- |
| Chernoff 界 = 指数变换 + Markov + 对参数优化；Sanov 定理用类型计数给出 i.i.d. 大偏差的精确指数 $\inf_{\mathcal E}D(Q\Vert P)$。二者在 Bernoulli 尾概率上给出同一指数 $d(q\Vert p)$，前因子只差多项式级。 |

### 基本集中不等式

- **Markov 不等式（Markov's inequality）**：$X\ge0,a>0\Rightarrow\Pr[X\ge a]\le\frac{\mathbb EX}{a}$（由 $a\mathbf 1_{\{X\ge a\}}\le X$ 取期望）。

- **Chebyshev 不等式（Chebyshev's inequality）**：设 $a>0$ 且 $\mathbb E[X^2]<\infty$，则 $\Pr[\lvert X-\mathbb EX\rvert\ge a]\le\frac{\mathrm{Var}(X)}{a^2}$（对 $(X-\mathbb EX)^2$ 用 Markov）。

- **Chernoff 界（Chernoff bound，通用推导）**：对 $t>0$，$\Pr[X\ge a]=\Pr[e^{tX}\ge e^{ta}]\le e^{-ta}M_X(t)$，其中 $M_X(t)=\mathbb E[e^{tX}]$，故

$$
\Pr[X\ge a]\le\inf_{t>0}\exp\big(\ln M_X(t)-ta\big),\qquad \Pr[X\le a]\le\inf_{t<0}\exp\big(\ln M_X(t)-ta\big).
$$

  推导要点：1. 指数变换 $X\mapsto e^{tX}$；2. 用 Markov 不等式；3. 对 $t$ 优化，若存在有限可微的内部极小点 $t^*$ 则满足 $\frac{d}{dt}\ln M_X(t^*)=a$，否则取相应边界极限或下确界。

### 独立 Bernoulli 和的 Chernoff 界

设 $S_n=\sum_{i=1}^nX_i$，$X_i\sim\mathrm{Bern}(p_i)$ 独立，$\mu=\mathbb ES_n$。由 $1-p_i+p_ie^t\le e^{p_i(e^t-1)}$ 得 $M_{S_n}(t)\le e^{\mu(e^t-1)}$，代入优化：

- **乘法型（上尾，multiplicative upper tail）**：对 $\delta>0$，

$$
\Pr[S_n\ge(1+\delta)\mu]\le\Big(\frac{e^\delta}{(1+\delta)^{1+\delta}}\Big)^\mu,
$$

  简化：$\delta\le1$ 时 $\le e^{-\mu\delta^2/3}$，$\delta>1$ 时 $\le e^{-\mu\delta/3}$。

- **乘法型（下尾，multiplicative lower tail）**：对 $\delta\in(0,1)$，

$$
\Pr[S_n\le(1-\delta)\mu]\le\Big(\frac{e^{-\delta}}{(1-\delta)^{1-\delta}}\Big)^\mu\le e^{-\mu\delta^2/2}.
$$

- **加法型（Hoeffding，additive form）**：由 Hoeffding 引理 $\mathbb E[e^{\lambda(X_i-p_i)}]\le e^{\lambda^2/8}$ 得 $M_{S_n-\mu}(\lambda)\le e^{n\lambda^2/8}$，优化得对任意 $t>0$

$$
\Pr[S_n\ge\mu+t]\le e^{-2t^2/n},\qquad \Pr[\lvert S_n-\mu\rvert\ge t]\le2e^{-2t^2/n}.
$$

- **精确 KL 形式（i.i.d. $\mathrm{Bern}(p)$，$0<p<q<1$）**：直接对 $\Pr[S_n\ge nq]\le e^{-tnq}(1-p+pe^t)^n$ 优化，令 $e^t=\frac{q(1-p)}{p(1-q)}$（此时 $1-p+pe^t=\frac{1-p}{1-q}$），代入即得

$$
\Pr\Big[\frac{S_n}{n}\ge q\Big]\le2^{-n\,d(q\Vert p)}.
$$

  再由 Pinsker 不等式 $d(q\Vert p)\ge\frac{2}{\ln2}(q-p)^2$（二元分布 $\mathrm{TV}=\lvert q-p\rvert$），立得 Hoeffding 型尾界 $e^{-2n(q-p)^2}$——Chernoff 与 Sanov 由此贯通。端点 $p=0$ 或 $q=1$ 时优化式无定义，由极限或直接计算延拓到 $0\le p<q\le1$（此时 $d(1\Vert p)=\log_2\frac1p$ 直接计算）。

> **易错**：乘法型界中的 $\delta$ 是**相对偏差**（$S_n\ge(1+\delta)\mu$），简化式 $e^{-\mu\delta^2/3}$ 仅用于 $\delta\le1$；加法型（Hoeffding）中的 $t$ 是**绝对偏差**（$S_n\ge\mu+t$），$e^{-2t^2/n}$ 对任意 $t>0$ 成立。~~常见误区：把 $\delta$ 与 $t/\mu$ 混用，或对 $\delta>1$ 仍套 $e^{-\mu\delta^2/3}$~~。

**例：公平硬币的偏差**。$S_n\sim\mathrm{Bin}(n,\tfrac12)$，$\mu=n/2$，$\hat p=S_n/n$。Hoeffding 型：$\Pr[\hat p\ge\frac12+\varepsilon]\le e^{-2n\varepsilon^2}$，$\Pr[\lvert\hat p-\frac12\rvert\ge\varepsilon]\le2e^{-2n\varepsilon^2}$；乘法型（$\delta=2\varepsilon$）：$\Pr[\hat p\ge\frac12+\varepsilon]\le e^{-2n\varepsilon^2/3}$。对称情形加法型严于所展示的简化乘法界 $e^{-2n\varepsilon^2/3}$；若计入精确 KL 界，则对 $0<\varepsilon\le\frac12$ 精确 KL 界严格紧于 $e^{-2n\varepsilon^2}$。乘法型适合刻画相对偏差 $\delta$。

### 类型方法（Method of Types）

设字母表 $\mathcal X$ 有限，$x^n\in\mathcal X^n$。

- **经验分布（type / empirical distribution）**：$\hat P_{x^n}(a)=\frac{N(a\mid x^n)}{n}$，$N(a\mid x^n)=\lvert\{i:x_i=a\}\rvert$。

- **类型类（type class）**：$T_n(Q)=\{x^n:\hat P_{x^n}=Q\}$；**合法类型集** $\mathcal P_n(\mathcal X)=\{Q\in\Delta(\mathcal X):nQ(a)\in\mathbb Z_{\ge0}\ \forall a\in\mathcal X\}$。

- **类型数（number of types）**：类型由 $|\mathcal X|$ 个非负整数 $N(a)\in\{0,\dots,n\}$ 决定且 $\sum_aN(a)=n$，故

$$
\lvert\mathcal P_n(\mathcal X)\rvert=\binom{n+\lvert\mathcal X\rvert-1}{\lvert\mathcal X\rvert-1}\le(n+1)^{\lvert\mathcal X\rvert-1},
$$

  比粗界 $(n+1)^{\lvert\mathcal X\rvert}$ 紧一次幂。

- **类型类大小（size of type class；设 $Q\in\mathcal P_n(\mathcal X)$，否则 $T_n(Q)=\varnothing$）**：

$$
\lvert T_n(Q)\rvert=\frac{n!}{\prod_a(nQ(a))!},\qquad \frac{1}{(n+1)^{\lvert\mathcal X\rvert-1}}\,2^{nH(Q)}\le\lvert T_n(Q)\rvert\le2^{nH(Q)},\qquad\text{即 }\lvert T_n(Q)\rvert\doteq2^{nH(Q)}.
$$

  *证明思路（上界）*：在 $(\sum_aQ(a))^n=1$ 中只保留类型 $Q$ 的项，$1\ge\frac{n!}{\prod(nQ(a))!}\prod Q(a)^{nQ(a)}=\lvert T_n(Q)\rvert2^{-nH(Q)}$。

  *证明思路（下界：众数极大性）*：
  1. 设 $Z^n\sim Q^n$，记计数向量 $K=(N(a\mid Z^n))_a$，$k=nQ$。对任意合法类型 $Q'$（$k'=nQ'$），先排除满足 $\Pr[K=k']=0$ 的向量（其 $\Pr[K=k]\ge0=\Pr[K=k']$ 平凡）。对满足 $\Pr[K=k']>0$ 且 $k'\ne k$ 的向量，必有 $k'_a=0$ 每当 $k_a=0$；取 $a$ 使 $k'_a>k_a\ge1$、$b$ 使 $k'_b<k_b$，令 $k''=k'-e_a+e_b$，则 $\Pr[K=k'']>0$ 且多项分布概率之比为

$$
\frac{\Pr[K=k'']}{\Pr[K=k']}=\frac{k'_a}{k'_b+1}\cdot\frac{Q_b}{Q_a}=\frac{k'_a}{k'_b+1}\cdot\frac{k_b}{k_a}>1
$$

  （因 $k'_a\ge k_a+1$ 且 $k'_b+1\le k_b$）。故在正概率计数向量内把计数逐份移向 $k=nQ$ 总使概率严格增大，最终得**众数极大性**

$$
Q^n\big(T_n(Q)\big)=\Pr[K=k]\ge\Pr[K=k']=Q^n\big(T_n(Q')\big).
$$

  2. 合法类型共 $\binom{n+\lvert\mathcal X\rvert-1}{\lvert\mathcal X\rvert-1}\le(n+1)^{\lvert\mathcal X\rvert-1}$ 个，其类型类划分 $\mathcal X^n$，故最大类型概率至少为类型总数的倒数：

$$
Q^n\big(T_n(Q)\big)\ge\frac{1}{\binom{n+\lvert\mathcal X\rvert-1}{\lvert\mathcal X\rvert-1}}\ge(n+1)^{-(\lvert\mathcal X\rvert-1)}.
$$

  3. 对 $x^n\in T_n(Q)$，$Q^n(x^n)=\prod_aQ(a)^{nQ(a)}=2^{-nH(Q)}$，一步得

$$
\lvert T_n(Q)\rvert=\frac{Q^n(T_n(Q))}{2^{-nH(Q)}}\ge(n+1)^{-(\lvert\mathcal X\rvert-1)}2^{nH(Q)}.
$$

- **序列概率（sequence probability；设 $Q\in\mathcal P_n(\mathcal X)$）**：对 $x^n\in T_n(Q)$，$P^n(x^n)=\prod_aP(a)^{nQ(a)}=2^{-n(H(Q)+D(Q\Vert P))}$（$Q\not\ll P$ 时取 $0$）。同一类型类内序列等概率，且

$$
P^n\big(T_n(Q)\big)=\lvert T_n(Q)\rvert\,2^{-n(H(Q)+D(Q\Vert P))}\in\big[(n+1)^{-(\lvert\mathcal X\rvert-1)}2^{-nD(Q\Vert P)},\ 2^{-nD(Q\Vert P)}\big].
$$

  当 $Q\ll P$ 时写作 $P^n(T_n(Q))\doteq2^{-nD(Q\Vert P)}$；若 $Q\not\ll P$，则 $P^n(T_n(Q))=0$。

> **记号**：对正序列，$a_n\doteq b_n$ 表示**指数相等**（$\frac1n\log_2\frac{a_n}{b_n}\to0$，即 $a_n=b_n2^{o(n)}$）；仅当 $b_n=2^{-nE+o(n)}$ 时才推得 $a_n=2^{-nE+o(n)}$。它不要求比值趋于 1，并吸收 $(n+1)^{\lvert\mathcal X\rvert-1}$ 这类多项式前因子。~~常见误区：把 $\doteq$ 当作 $\sim$（比值趋于 1）~~。

**Sanov 定理（Sanov's theorem）**：$X_1,\dots,X_n$ i.i.d. $\sim P$，$\mathcal E\subseteq\Delta(\mathcal X)$，则

$$
\Pr\big[\hat P_{X^n}\in\mathcal E\big]\le(n+1)^{\lvert\mathcal X\rvert-1}\,2^{-n\inf_{Q\in\mathcal E}D(Q\Vert P)}.
$$

若满足正则条件（令 $\mathcal E_P=\mathcal E\cap\Delta(\mathrm{supp}\,P)$，内点 $\mathcal E_P^\circ$ 相对于单纯形 $\Delta(\mathrm{supp}\,P)$ 取）

$$
\inf_{Q\in\mathcal E_P^\circ}D(Q\Vert P)=\inf_{Q\in\mathcal E}D(Q\Vert P)<\infty,
$$

则指数阶紧：$\Pr[\hat P_{X^n}\in\mathcal E]\doteq2^{-n\inf_{\mathcal E}D(Q\Vert P)}$，$\inf_{Q\in\mathcal E}D(Q\Vert P)$ 即偏离 $P$ 的**指数代价**。

*证明思路*：

1. *上界*（样本按类型分组）：

$$
\Pr[\hat P\in\mathcal E]=\sum_{Q\in\mathcal P_n\cap\mathcal E}\Pr[T_n(Q)]\le\sum_{Q\in\mathcal P_n\cap\mathcal E}\lvert T_n(Q)\rvert2^{-n(H(Q)+D(Q\Vert P))}\le\sum_{Q\in\mathcal P_n\cap\mathcal E}2^{-nD(Q\Vert P)}\le(n+1)^{\lvert\mathcal X\rvert-1}2^{-n\inf_{\mathcal E}D(Q\Vert P)}.
$$

2. *下界*：对任意 $\eta>0$，取内点近似极小元 $Q_\eta\in\mathcal E_P^\circ$ 使 $D(Q_\eta\Vert P)\le\inf_{\mathcal E}D(Q\Vert P)+\eta$，并在 $\mathcal E\cap\mathcal P_n(\mathrm{supp}\,P)$ 中取类型序列 $Q_n\to Q_\eta$（无需下确界可达）；由众数极大性下界 $\Pr[T_n(Q_n)]\ge(n+1)^{-(\lvert\mathcal X\rvert-1)}2^{-nD(Q_n\Vert P)}$，令 $n\to\infty$ 再令 $\eta\downarrow0$ 得匹配指数。

**二项分布特例**：$\mathcal X=\{0,1\}$，$P=\mathrm{Bern}(p)$，$0\le p<a\le1$。$d(q\Vert p)$ 在 $q\in[p,1]$ 上增，故

$$
\Pr\Big[\frac{S_n}{n}\ge a\Big]\le(n+1)\,2^{-n\,d(a\Vert p)}.
$$

这与二元 Chernoff 界的精确 KL 形式 $\Pr[\frac{S_n}{n}\ge a]\le2^{-n d(a\Vert p)}$ 指数一致（自然对数形式 $d_{\ln}(a\Vert p)=\sup_{t>0}[ta-\ln(1-p+pe^t)]$）；Sanov 把它推广到任意有限字母表与任意经验分布偏差事件，是随机编码界与错误指数的统一计数原理。

> **关键区别**：Chernoff 由矩母函数 $M_X(t)$ 出发，对独立和的尾概率有效；Sanov 由类型计数出发，对任意有限字母表的 i.i.d. 经验分布落入集合的事件成立。Bernoulli 情形两者指数同为 $d(q\Vert p)$——Chernoff 给出干净的 $2^{-nd}$，Sanov 多一个多项式前因子 $(n+1)$。

---

## 5.4 无损信源压缩与分布式编码

| **核心结论** |
| :--- |
| 无损压缩极限速率为 $H(X)$——前缀码达到 $H(X)\le L^*<H(X)+1$（Huffman 最优），分块编码达到 $H(X)$；有解码端旁信息时极限为 $H(X\mid Y)$；Slepian–Wolf 分布式编码在联合译码下和速率极限仍为 $H(X,Y)$，不损失压缩率。 |

### 变长编码模型

- **模型**：信源 $X\sim p$，编码 $c:\mathcal X\to\{0,1\}^+$（要求非空码字，单符号信源已知块数时可另行特判）单射，码长 $\ell(x)=\lvert c(x)\rvert$，平均码长 $L(c)=\sum_xp(x)\ell(x)$。

- **一般单射码（injective code）**：只要求 $x\ne x'\Rightarrow c(x)\ne c(x')$，不要求拼接后唯一译码，不受 Kraft 约束，平均码长可略低于 $H(X)$。例：$\mathcal X=\{a,b,c\}$，$c(a)=0,c(b)=1,c(c)=01$，$p=(0.45,0.45,0.1)$，$L=1.1<H(p)\approx1.369$（此码并非唯一可译：$01$ 既可读作 $c(c)$，也可读作 $c(a)c(b)$）。但其节省有限：对非空二元单射码恒有 $\mathbb E[L]\ge H(X)-\log_2(H(X)+1)-\log_2 e$（渐近每符号速率仍 $\ge H(X)$）。

  *证明*：令 $L=\ell(X)$，$\mu=\mathbb E[L]$，则 $L$ 是 $X$ 的函数，故

$$
H(X)=H(X,L)=H(L)+H(X\mid L)\le H(L)+\mu,
$$

  其中同长码字互异，长度 $\ell$ 的可用码字至多 $2^\ell$ 个，故 $H(X\mid L=\ell)\le\ell$，即 $H(X\mid L)\le\mu$。又由固定均值非负整数随机变量的几何最大熵界，

$$
H(L)\le(\mu+1)\log_2(\mu+1)-\mu\log_2\mu\le\log_2(\mu+1)+\log_2 e.
$$

  若 $\mu<H(X)$，代入得 $\mu\ge H(X)-\log_2(H(X)+1)-\log_2 e$；若 $\mu\ge H(X)$ 则结论平凡。

  *注*：把符号按概率降序 $p_1\ge p_2\ge\cdots$ 排列并赋码长 $\lfloor\log_2 i\rfloor$（若允许空串；非空码则取 $\lfloor\log_2(i+1)\rfloor$），可证甚至存在 $\mathbb E[L]\le H(X)$ 的单射码；但非前缀码无法即时译码。

- **唯一可译码（Uniquely Decodable，UD）**：任意非空码字串拼接可唯一分割。

- **前缀码（Prefix-free / Instantaneous code）**：码字非空且任一码字不是别的码字的前缀，必为 UD 码，可即时从左到右译码（若允许空串，单符号码 $c(x)=\varepsilon$ 满足前缀条件却无法区分任意次拼接）。UD 码仍服从 Kraft 不等式，故 $L\ge H(X)$。

> **关键区别**：单射码 $\supsetneq$ UD 码 $\supsetneq$ 前缀码（条件逐级加强）。单射只保证单个码字互异；UD 要求任意拼接唯一分割（Kraft 不等式仍成立）；前缀码还要求无需缓冲即时译码。$L\ge H(X)$ 对 UD/前缀码成立；一般单射码可略低于 $H(X)$，但无法即时译码，渐近节省也有限。

### Kraft–McMillan 不等式与最优前缀码

- **Kraft–McMillan 不等式（Kraft–McMillan inequality）**：二元唯一可译码（特别地任何前缀码）满足 $\sum_{x\in\mathcal X}2^{-\ell(x)}\le1$；反之满足此式的码长可构造前缀码。

  *证明思路*：
  1. 前缀码：把码字 $b_1\cdots b_\ell$ 对应区间 $[0.b_1\cdots b_\ell,\ 0.b_1\cdots b_\ell+2^{-\ell})$，前缀性使区间不交且含于 $[0,1)$，总长 $\le1$。
  2. UD 码（McMillan）：对有限字母表记 $\ell_{\max}=\max_x\ell(x)$（可数无限字母表则对每个有限子码应用再取单调极限），则 $\big(\sum_x2^{-\ell(x)}\big)^k=\sum_{j\le k\ell_{\max}}N_j2^{-j}$，其中 $N_j$ 为总长 $j$ 的码字串数；UD 给出 $N_j\le2^j$，故 $\big(\sum_x2^{-\ell(x)}\big)^k\le k\ell_{\max}$，开 $k$ 次方令 $k\to\infty$。
  3. 逆命题：把码长升序排列，依次放到二叉树"最左可用"的深度 $\ell$ 节点，归纳总有空位。

- **最优前缀码平均码长界**（限定编码字母表为有限正概率支撑集 $\mathcal X=\mathrm{supp}\,P$ 且 $\lvert\mathcal X\rvert\ge2$；单符号信源 $\lvert\mathcal X\rvert=1$ 时 $H(X)=0$，非空编码给 $L^*=1$）：记 $L^*=\min_{c\text{ 前缀码}}L(c)$，则

$$
H(X)\le L^*<H(X)+1.
$$

  *证明思路*：
  1. *下界（Kraft + Gibbs）*：令 $q(x)=2^{-\ell(x)}$，$S=\sum q\le1$，$Q'=q/S$，则

$$
L-H(X)=\sum_xp(x)\log\frac{p(x)}{2^{-\ell(x)}}=D(P\Vert Q')+\log\frac1S\ge0.
$$

  2. *下界（另证：补 $\bot^\infty$ 按位链式法则）*：把码字补齐为无穷串 $Y=(c(X),\bot^\infty)$，由前缀性 $X$ 可从 $Y$ 即时恢复，故 $H(X)=H(Y)$。逐位链式法则 $H(Y)=\sum_{t\ge1}H(Y_t\mid Y_{<t})$：若 $\ell(X)<t$，则 $Y_t=\bot$ 已由 $Y_{<t}$ 确定（前缀码能识别码字结束位置），条件熵为 0；若 $\ell(X)\ge t$，则 $Y_t\in\{0,1\}$，条件熵 $\le1$。故 $H(Y_t\mid Y_{<t})\le\Pr[\ell(X)\ge t]$，求和得

$$
H(X)\le\sum_{t\ge1}\Pr[\ell(X)\ge t]=\mathbb E[\ell(X)].
$$

  3. *上界*：取 $\ell(x)=\lceil\log\frac1{p(x)}\rceil$，则 $2^{-\ell(x)}\le p(x)$ 故 $\sum2^{-\ell}\le1$，由 Kraft 逆命题存在前缀码，且 $L<H(X)+1$。

- **Huffman 编码（Huffman coding；设有限正概率支撑集 $\lvert\mathcal X\rvert\ge2$）**：反复合并当前概率最小的两个符号（概率相加为复合符号），递归建二叉树，左边标 0 右边标 1，根到叶路径即码字。*最优性思路*：交换论证——最优满二叉树必在最大深度处存在**一对兄弟叶节点**，把两个最小概率符号交换到该对兄弟位置不增平均码长，故可先合并，对 $\lvert\mathcal X\rvert-1$ 个符号归纳。于是 $L_{\text{Huff}}=L^*\in[H(X),H(X)+1)$。

- **分块编码逼近熵（block coding）**：对 i.i.d. 信源 $X^n\sim P_X^{\otimes n}$ 做前缀编码，$H(X^n)=nH(X)$，故单符号平均码长 $L_n^*/n\in[H(X),\,H(X)+\frac1n)\to H(X)$（1 bit 冗余被 $n$ 个符号分摊）；一般信源有 $H(X^n)/n\le L_n^*/n<(H(X^n)+1)/n$。

### 典型集与信源编码定理

- **典型集（Typical Set）与 AEP（Asymptotic Equipartition Property）**：对 $\varepsilon>0$，

$$
T_\varepsilon^{(n)}=\Big\{x^n:\Big\lvert-\frac1n\log_2P^n(x^n)-H(X)\Big\rvert\le\varepsilon\Big\}=\big\{x^n:2^{-n(H+\varepsilon)}\le P^n(x^n)\le2^{-n(H-\varepsilon)}\big\}.
$$

  三条性质：
  1. $\Pr[X^n\in T_\varepsilon^{(n)}]\to1$（弱大数定律：$-\frac1n\log P^n(X^n)=-\frac1n\sum_i\log P(X_i)\to H(X)$）；
  2. $\lvert T_\varepsilon^{(n)}\rvert\le2^{n(H+\varepsilon)}$；
  3. $n$ 充分大时 $\lvert T_\varepsilon^{(n)}\rvert\ge(1-\varepsilon)2^{n(H-\varepsilon)}$。

  综合 2、3 得渐近指数速率：

$$
\lim_{\varepsilon\downarrow0}\limsup_{n\to\infty}\frac1n\log_2\lvert T_\varepsilon^{(n)}\rvert=\lim_{\varepsilon\downarrow0}\liminf_{n\to\infty}\frac1n\log_2\lvert T_\varepsilon^{(n)}\rvert=H(X),
$$

  有效典型序列指数阶仅为 $2^{nH(X)}$（远小于全部 $\lvert\mathcal X\rvert^n$ 个序列）——压缩之源。

- **Shannon 信源编码定理（固定长度，i.i.d.）**：
  - *可达性*：对任意 $R>H(X)$，存在 $2^{nR}$ 个码字的固定长度编码使 $P_e=\Pr[\hat X^n\ne X^n]\to0$。取 $\varepsilon$ 使 $H+\varepsilon<R$：典型序列用 $n(H+\varepsilon)<nR$ 比特索引，非典型序列统一输出固定码字；错误概率 $=\Pr[X^n\notin T_\varepsilon^{(n)}]\to0$。
  - *逆定理*：若码字数 $2^{nR}$ 且 $P_e\to0$，则 $R\ge H(X)$。由 Fano 不等式 $H(X^n\mid\hat X^n)\le1+P_en\log_2\lvert\mathcal X\rvert$ 且 $H(\hat X^n)\le nR$，

$$
nH(X)=H(X^n)=I(X^n;\hat X^n)+H(X^n\mid\hat X^n)\le H(\hat X^n)+H(X^n\mid\hat X^n)\le nR+1+P_en\log_2\lvert\mathcal X\rvert\ \Rightarrow\ H(X)\le R.
$$

- **压缩率极限**：无损压缩极限速率恰为 $H(X)$ 比特/符号。

### 随机压缩

- **随机压缩（随机哈希 / random binning）**：设 $R>H(X)$，$H+\varepsilon<R$。对每个 $x^n$ 独立均匀赋桶号 $h(x^n)\in[2^{nR}]$。编码发 $h(x^n)$；译码在桶中找**唯一**典型序列，否则任取典型序列。对固定典型 $x^n$，由并集界

$$
\Pr\big[\exists\,x'^n\ne x^n\text{ 典型}:h(x'^n)=h(x^n)\big]\le\lvert T_\varepsilon^{(n)}\rvert\,2^{-nR}\le2^{-n(R-H-\varepsilon)}\to0,
$$

  与 $x^n$ 无关；加上非典型概率 $\to0$，总错误概率 $\to0$。要点：随机分桶**编码器**不依赖分布 $P$，上述典型集**译码器**仍需已知 $P$（若改用最小经验熵译码可实现通用译码）。

- **随机线性压缩（random linear compression）**：设二元信源 $X_i\in\mathbb F_2$，取随机矩阵 $A\in\mathbb F_2^{m\times n}$ 且各元 $A_{ij}\overset{\mathrm{i.i.d.}}{\sim}\mathrm{Bern}(1/2)$，$m=\lceil nR\rceil$；编码 $x^n\mapsto Ax^n$；译码在陪集 $\{x^n:Ax^n=b\}$ 中找唯一典型序列。对典型 $x^n\ne x'^n$，$d=x^n+x'^n\ne0$，$A$ 的每行 $a$ 满足 $a\cdot d\sim\mathrm{Unif}\{0,1\}$ 且独立，故 $\Pr[Ad=0]=2^{-m}\le2^{-nR}$；与其余典型序列碰撞的期望数 $\le2^{n(H+\varepsilon)}2^{-nR}\to0$（$R>H+\varepsilon$）。故随机线性压缩同样达到任意 $R>H(X)$：编码仅需矩阵乘法，但典型集陪集译码一般仍需搜索。

### 旁信息与分布式编码

- **解码端旁信息（Side Information）**：$(X^n,Y^n)$ i.i.d. $\sim P_{X,Y}$，编码器只看 $X^n$ 发 $M$，译码器看 $(M,Y^n)$。**可达压缩率** $R>H(X\mid Y)$。

  *证明思路（随机分桶 + 联合典型译码，定义联合典型集同时满足联合与两边缘 $\varepsilon$-弱典型）*：
  1. 把 $x^n$ 均匀分入 $2^{nR}$ 桶；译码器在桶中找与 $y^n$ **联合典型**的 $x^n$（唯一则输出）。
  2. 错误来源 ①：真实对不联合典型（联合 AEP，概率 $\to0$）。
  3. 错误来源 ②：对边缘典型的 $y^n$，条件典型集大小 $\lvert T_\varepsilon^{(n)}(X\mid y^n)\rvert\le2^{n(H(X\mid Y)+2\varepsilon)}$，每个 $x'^n$ 与 $x^n$ 同桶概率 $2^{-nR}$，碰撞期望数 $\le2^{n(H(X\mid Y)+2\varepsilon-R)}\to0$（取 $R>H(X\mid Y)+2\varepsilon$）。
  4. 由 Markov 与对称性存在确定桶函数，令 $\varepsilon\downarrow0$。

  *逆定理*：$M$ 是 $X^n$ 的函数，Fano 给出 $H(X^n\mid M,Y^n)\le1+P_en\log_2\lvert\mathcal X\rvert$，故

$$
nR\ge H(M\mid Y^n)\ge I(X^n;M\mid Y^n)=H(X^n\mid Y^n)-H(X^n\mid M,Y^n)\ge nH(X\mid Y)-1-P_en\log_2\lvert\mathcal X\rvert\ \Rightarrow\ R\ge H(X\mid Y).
$$

- **分布式源编码与 Slepian–Wolf 定理**：$(X^n,Y^n)$ i.i.d.；分离编码器 $M_1=f_1(X^n)\in[2^{nR_1}]$、$M_2=f_2(Y^n)\in[2^{nR_2}]$，联合译码器恢复 $(\hat X^n,\hat Y^n)$。**可达率域**

$$
\mathcal R_{\mathrm{SW}}=\big\{(R_1,R_2):\ R_1\ge H(X\mid Y),\ R_2\ge H(Y\mid X),\ R_1+R_2\ge H(X,Y)\big\},
$$

  为无界凸多面体区域（特殊情形可退化）；极限和速率 $H(X,Y)$ 与"单一编码器看 $(X^n,Y^n)$"相同——**分布式不损失压缩率**，且随机分桶编码器无需知道联合分布（配合最小联合经验熵译码可实现通用 Slepian–Wolf 编码）。

- **联合典型集计数界**（联合典型集 $T_\varepsilon^{(n)}(X,Y)$ 定义为同时满足 $(x^n,y^n)$ 联合 $\varepsilon$-弱典型及 $x^n,y^n$ 各自边缘 $\varepsilon$-弱典型）：$\lvert T_\varepsilon^{(n)}(X,Y)\rvert\le2^{n(H(X,Y)+\varepsilon)}$，$\lvert T_\varepsilon^{(n)}(X\mid y^n)\rvert\le2^{n(H(X\mid Y)+2\varepsilon)}$，$\lvert T_\varepsilon^{(n)}(Y\mid x^n)\rvert\le2^{n(H(Y\mid X)+2\varepsilon)}$；且若 $(\tilde X^n,\tilde Y^n)\sim P_X^{\otimes n}\times P_Y^{\otimes n}$ 独立，

$$
\Pr\big[(\tilde X^n,\tilde Y^n)\in T_\varepsilon^{(n)}\big]\le2^{n(H(X,Y)+\varepsilon)}\cdot2^{-n(H(X)+H(Y)-2\varepsilon)}=2^{-n(I(X;Y)-3\varepsilon)},
$$

  （每个联合典型对的独立概率 $\le2^{-n(H(X)+H(Y)-2\varepsilon)}$）。

- **可达性证明（随机分桶 + 联合典型译码）**：$x^n$ 均匀分入 $2^{nR_1}$ 桶、$y^n$ 均匀分入 $2^{nR_2}$ 桶，发 $(h_1(x^n),h_2(y^n))$；译码器在同时匹配两桶的序列对中找唯一联合典型对。设真实对联合典型，用并集界与 Markov 界估计其余同时匹配两桶的联合典型对期望数，分三类：
  1. $(x'^n,y^n)$：候选数 $\le2^{n(H(X\mid Y)+2\varepsilon)}$，同桶概率 $2^{-nR_1}$，期望 $\le2^{n(H(X\mid Y)+2\varepsilon-R_1)}\to0$；
  2. $(x^n,y'^n)$：期望 $\le2^{n(H(Y\mid X)+2\varepsilon-R_2)}\to0$；
  3. $(x'^n,y'^n)$：联合典型对总数 $\le2^{n(H(X,Y)+\varepsilon)}$，落入给定桶对概率 $2^{-n(R_1+R_2)}$，期望 $\le2^{n(H(X,Y)+\varepsilon-R_1-R_2)}\to0$。

  故 $R_1>H(X\mid Y)+2\varepsilon,R_2>H(Y\mid X)+2\varepsilon,R_1+R_2>H(X,Y)+\varepsilon$ 时碰撞期望 $\to0$，随机分桶以正概率给出好码；令 $\varepsilon\downarrow0$ 得内点可达，边界由逼近得到。

- **逆定理**：设 $P_e=\Pr[(\hat X^n,\hat Y^n)\ne(X^n,Y^n)]\to0$。
  - 和速率：Fano 给出 $H(X^n,Y^n\mid M_1,M_2)\le1+P_en\log(\lvert\mathcal X\rvert\lvert\mathcal Y\rvert)$，故

$$
nH(X,Y)=H(X^n,Y^n)\le I(X^n,Y^n;M_1,M_2)+1+P_en\log(\lvert\mathcal X\rvert\lvert\mathcal Y\rvert)\le n(R_1+R_2)+1+P_en\log(\lvert\mathcal X\rvert\lvert\mathcal Y\rvert),
$$

    得 $R_1+R_2\ge H(X,Y)$。

  - 单边：$H(X^n\mid Y^n,M_1)=H(X^n\mid Y^n,M_1,M_2)$（$M_2$ 是 $Y^n$ 的函数），故

$$
nH(X\mid Y)=H(X^n\mid Y^n)\le H(X^n\mid Y^n,M_1)+I(X^n;M_1\mid Y^n)\le1+P_en\log_2\lvert\mathcal X\rvert+nR_1,
$$

    得 $R_1\ge H(X\mid Y)$；对称地 $R_2\ge H(Y\mid X)$。

---

## 5.5 二元假设检验与错误指数

| **核心结论** |
| :--- |
| Neyman–Pearson 引理给出给定水平下最有力的 LRT；由大数定律、Sanov 与指数倾斜，两类错误指数沿曲线 $(D_{\ln}(P_\lambda\Vert P),D_{\ln}(P_\lambda\Vert Q))$ 此消彼长，满足 $\min\{E_1,E_2\}\le C_{\ln}(P,Q)$；固定水平时 Chernoff–Stein 指数为 $D(P\Vert Q)$，等先验贝叶斯错误指数为 Chernoff 信息 $C(P,Q)$。 |

### 模型与 Neyman–Pearson 引理

- **模型**：观测 $X\in\mathcal X$，检验 $H_0:X\sim P$ vs $H_1:X\sim Q$。

- **随机化检验（临界函数，test function）**：$\phi:\mathcal X\to[0,1]$，$\phi(x)=\Pr[\text{判 }H_1\mid X=x]$；确定检验对应拒绝域 $A=\{x:\phi(x)=1\}$。

- **两类错误**：

$$
\alpha(\phi)=\Pr_{H_0}[\text{判 }H_1]=\sum_xP(x)\phi(x)\ \text{（Type I，虚警）},\qquad \beta(\phi)=\Pr_{H_1}[\text{判 }H_0]=\sum_xQ(x)(1-\phi(x))\ \text{（Type II，漏检）}.
$$

  $\alpha$ 为水平（size），$1-\beta$ 为功效（power）。

- **Neyman–Pearson 区域（NP region）** $\mathcal R=\{(\alpha(\phi),\beta(\phi))\}\subseteq[0,1]^2$ 是**凸集**（$\phi_\lambda=\lambda\phi_1+(1-\lambda)\phi_2$ 以概率 $\lambda$ 随机选 $\phi_1$）；有限 $\mathcal X$ 时为闭凸集，每个极端点均可由某个确定性检验实现（反之确定性检验未必是极端点，如 $P=Q=(\frac12,\frac12)$ 时单点拒绝域对应中点 $(\frac12,\frac12)$），且 $(0,1),(1,0)\in\mathcal R$。

- **NP 准则**：给定 $\alpha_0$，在 $\alpha(\phi)\le\alpha_0$ 中最小化 $\beta(\phi)$。

- **似然比与 LRT（Likelihood Ratio Test）**：忽略 $P(x)=Q(x)=0$ 的结果，记 $L(x)=P(x)/Q(x)\in[0,+\infty]$，$\Lambda(x)=\log_2 L(x)$。给定阈值 $\tau>0$（$P\not\ll Q$ 时另允许 $\tau=+\infty$ 并在 $\{P>0,Q=0\}$ 上随机化），

$$
\phi^*(x)=\begin{cases}1,&L(x)<\tau\ \ (\Lambda(x)<\gamma:=\log_2\tau),\\ 0,&L(x)>\tau,\\ \gamma_0,&L(x)=\tau.\end{cases}
$$

- **Neyman–Pearson 引理（Neyman–Pearson lemma）**：设 $P\ll Q$（否则在 $\alpha_0$ 较大时取 $\tau=+\infty$ 并在 $\{P>0,Q=0\}$ 上随机化，其余不变）；对任意 $\alpha_0\in(0,1)$，取 $\tau>0,\gamma_0\in[0,1]$ 使 $\alpha(\phi^*)=\alpha_0$（由 $L(X)$ 在 $P$ 下分布的单调性可做到）；则任意 $\alpha(\phi)\le\alpha_0$ 的检验满足 $\beta(\phi)\ge\beta(\phi^*)$，即 LRT 给定水平下最有力。

  *证明思路*：
  1. 逐点有 $(\phi^*(x)-\phi(x))(P(x)-\tau Q(x))\le0$（$L<\tau$：$\phi^*\ge\phi$ 且 $P-\tau Q<0$；$L>\tau$：$\phi^*\le\phi$ 且 $P-\tau Q>0$；$L=\tau$：因子为 0）。
  2. 求和：

$$
0\ge\sum_x(\phi^*-\phi)(P-\tau Q)=(\alpha^*-\alpha)-\tau(\beta-\beta^*)\ \Rightarrow\ \tau(\beta-\beta^*)\ge\alpha_0-\alpha(\phi)\ge0.
$$

### 充分统计量

- **充分统计量（Sufficient Statistic）**：统计量 $T(X)$ 称为 $\{P,Q\}$ 的充分统计量，若存在与假设无关的共同条件核 $K(x\mid t)$ 使 $P(X=x\mid T=t)=K(x\mid t)$（对 $P(T=t)>0$）且 $Q(X=x\mid T=t)=K(x\mid t)$（对 $Q(T=t)>0$）；在共同支撑下即 $P(X=x\mid T=t)=Q(X=x\mid T=t)$，等价于 Markov 链 $X\to T(X)\to H$（参数族情形 $X\to T(X)\to\Theta$）。

- **互信息刻画**：设全支撑先验 $\Pr[H=0]>0,\Pr[H=1]>0$，$X\mid H$ 依假设取值，则 $T$ 充分 $\iff I(H;X)=I(H;T)$。*证明*：总有 $I(H;T)\le I(H;X)$；链式法则 $I(H;X)=I(H;T)+I(H;X\mid T)$，故等号 $\iff I(H;X\mid T)=0\iff H\perp X\mid T$。

- **对数似然比是充分统计量**：$T=\Lambda(X)=\log_2\frac{P(X)}{Q(X)}\in[-\infty,+\infty]$。*证明*：令 $A_\lambda=\{x:\Lambda(x)=\lambda\}$。对有限 $\lambda$，其上 $P(x)=2^\lambda Q(x)$ 且 $P(A_\lambda)=2^\lambda Q(A_\lambda)$，当 $P(A_\lambda),Q(A_\lambda)>0$ 时 $P(x\mid\Lambda=\lambda)=\frac{P(x)}{P(A_\lambda)}=\frac{Q(x)}{Q(A_\lambda)}=Q(x\mid\Lambda=\lambda)$；对仅在单一假设下有正概率的纤维（含 $\Lambda=+\infty$ 即 $\{P>0,Q=0\}$ 与 $\Lambda=-\infty$ 即 $\{P=0,Q>0\}$），直接取该假设的条件分布作共同条件核即可。

- **合并相同似然比不损失性能**：最优检验是 LRT，只依赖 $\Lambda(X)$。用共同条件核定义 $\tilde\phi(t)=\sum_x K(x\mid t)\phi(x)$，则 $\alpha(\tilde\phi)=\mathbb E_P[\tilde\phi(T)]=\alpha(\phi)$，$\beta(\tilde\phi)=\beta(\phi)$。

### $n$ 次观测、指数倾斜与错误指数

- **模型与大数定律**：$X_1,\dots,X_n$ i.i.d.，$H_0:P$ vs $H_1:Q$，以下指数倾斜与权衡推导设 $P\ne Q$ 且具共同有限正支撑（一般情形见下方说明）。记 $Z=\ln\frac{P(X)}{Q(X)}$，$\Lambda_n=\ln\frac{P^n(X^n)}{Q^n(X^n)}=\sum_{i=1}^nZ_i$，则

$$
\frac{\Lambda_n}{n}\xrightarrow{\ P\ }D_{\ln}(P\Vert Q),\qquad \frac{\Lambda_n}{n}\xrightarrow{\ Q\ }-D_{\ln}(Q\Vert P).
$$

- **指数倾斜分布（Exponential Tilting）**：对 $\lambda\in[0,1]$，

$$
P_\lambda(x)=\frac{P(x)^{1-\lambda}Q(x)^\lambda}{Z(\lambda)},\qquad Z(\lambda)=\sum_xP(x)^{1-\lambda}Q(x)^\lambda\le1,\qquad \Lambda(\lambda)=\ln Z(\lambda)\le0.
$$

  性质：
  1. $P_0=P,P_1=Q$；$\Lambda(\lambda)$ 凸，$\Lambda(0)=\Lambda(1)=0$（由 Hölder）。
  2. $\Lambda'(\lambda)=\sum_xP_\lambda(x)\ln\frac{Q(x)}{P(x)}=-\mathbb E_{P_\lambda}[\ln\frac{P(X)}{Q(X)}]$，且

$$
\frac{d}{d\lambda}\mathbb E_{P_\lambda}\!\Big[\ln\frac PQ\Big]=-\mathrm{Var}_{P_\lambda}\!\Big(\ln\frac PQ\Big)\le0,
$$

     故 $\mathbb E_{P_\lambda}[\ln\frac PQ]$ 从 $D_{\ln}(P\Vert Q)>0$ 单调递减至 $-D_{\ln}(Q\Vert P)<0$，在共同支撑假设下于 Chernoff 最优点 $\lambda^*\in(0,1)$ 处穿过 $0$。
  3. **变分恒等式**：对任意分布 $R$，

$$
D_{\ln}(R\Vert P_\lambda)=(1-\lambda)D_{\ln}(R\Vert P)+\lambda D_{\ln}(R\Vert Q)+\Lambda(\lambda),
$$

     故 $P_\lambda$ 是 $\min_R\{(1-\lambda)D_{\ln}(R\Vert P)+\lambda D_{\ln}(R\Vert Q)\}$ 的唯一极小点，极小值 $-\Lambda(\lambda)$。
  4. 唯一驻点 $\lambda^*\in(0,1)$ 满足 $\Lambda'(\lambda^*)=0$，则 $\mathbb E_{P_{\lambda^*}}[\ln\frac PQ]=0$ 且 $D_{\ln}(P_{\lambda^*}\Vert P)=D_{\ln}(P_{\lambda^*}\Vert Q)=-\Lambda(\lambda^*)=:C_{\ln}(P,Q)$（由 $D_{\ln}(P_\lambda\Vert P)=\lambda\Lambda'(\lambda)-\Lambda(\lambda)$、$D_{\ln}(P_\lambda\Vert Q)=-(1-\lambda)\Lambda'(\lambda)-\Lambda(\lambda)$）。

- **两类错误指数的最优权衡**（设 $P\ne Q$ 具共同有限正支撑，阈值取区间 $-D_{\ln}(Q\Vert P)<\gamma<D_{\ln}(P\Vert Q)$；区间外阈值由大数定律使一类错误不指数衰减而另行处理）：对 LRT（$\Lambda_n<n\gamma$ 判 $H_1$），由大数定律、Sanov 与倾斜分布，

$$
E_1=\inf\big\{D_{\ln}(R\Vert P):\mathbb E_R[\ln\tfrac PQ]\le\gamma\big\},\qquad E_2=\inf\big\{D_{\ln}(R\Vert Q):\mathbb E_R[\ln\tfrac PQ]\ge\gamma\big\},\qquad \alpha_n\doteq2^{-nE_1/\ln2},\ \beta_n\doteq2^{-nE_2/\ln2},
$$

  两约束问题的拉格朗日极小点同为 $P_\lambda$（对应 $\gamma=-\Lambda'(\lambda)$），权衡曲线由 $\lambda\in(0,1)$ 参数化并连续延拓至端点 $[0,1]$（自然对数单位）：

$$
E_1(\lambda)=D_{\ln}(P_\lambda\Vert P)=\lambda\Lambda'(\lambda)-\Lambda(\lambda),\qquad E_2(\lambda)=D_{\ln}(P_\lambda\Vert Q)=-(1-\lambda)\Lambda'(\lambda)-\Lambda(\lambda).
$$

  - 端点由连续性得：$\lambda\downarrow0$ 趋于 $(0,D_{\ln}(P\Vert Q))$；$\lambda\uparrow1$ 趋于 $(D_{\ln}(Q\Vert P),0)$。两类指数此消彼长。
  - 关于 $\lambda$ 的凸分析给出最优点 $\Lambda'(\lambda^*)=0$，此时

$$
E_1(\lambda^*)=E_2(\lambda^*)=-\Lambda(\lambda^*)=C_{\ln}(P,Q),\qquad \min\{E_1,E_2\}\le C_{\ln}(P,Q).
$$

- **Chernoff 信息（Chernoff information）**：一般分布定义（允许 $+\infty$，如支撑不相交时 $Z(\lambda)=0$ 对 $\lambda\in(0,1)$）

$$
C(P,Q)=-\log_2\inf_{\lambda\in(0,1)}Z(\lambda)=\sup_{\lambda\in(0,1)}\Big(-\log_2\sum_xP(x)^{1-\lambda}Q(x)^\lambda\Big)\in[0,+\infty].
$$

  在共同有限正支撑下 $\inf$ 可改写为 $[0,1]$ 上的 $\max$，边界极值情形则单独处理。
  - $C(P,Q)=C(Q,P)$（$\lambda\mapsto1-\lambda$）。
  - 由 $\Lambda$ 的凸性 $\Lambda(\lambda)\ge\Lambda(0)+\lambda\Lambda'(0)=-\lambda D_{\ln}(P\Vert Q)$、$\Lambda(\lambda)\ge\Lambda(1)+(\lambda-1)\Lambda'(1)=-(1-\lambda)D_{\ln}(Q\Vert P)$，得 $C(P,Q)\le\min\{D(P\Vert Q),D(Q\Vert P)\}$。

- **等先验贝叶斯错误**（共同有限正支撑下）：$P_e^*(n)=\min_\phi\frac12(\alpha+\beta)=\frac12\sum_x\min(P^n(x),Q^n(x))$。
  - 上界：$\min(a,b)\le a^{1-\lambda}b^\lambda$ 得 $P_e^*(n)\le\frac12Z(\lambda^*)^n$。
  - 下界：在 $P_{\lambda^*}^n$ 下 $\Lambda_n/n\to0$（$\mathbb E_{P_{\lambda^*}}[\ln\frac PQ]=0$），故事件 $\{\lvert\Lambda_n\rvert\le n\delta\}$ 的 $P_{\lambda^*}^n$-概率 $\to1$；在其上 $\frac{P^n}{P_{\lambda^*}^n}=Z(\lambda^*)^n e^{\lambda^*\Lambda_n}\ge Z(\lambda^*)^n e^{-\lambda^*n\delta}$，$\frac{Q^n}{P_{\lambda^*}^n}=Z(\lambda^*)^n e^{-(1-\lambda^*)\Lambda_n}\ge Z(\lambda^*)^n e^{-n\delta}$，求和得 $P_e^*(n)\ge\frac12Z(\lambda^*)^n e^{-n\delta}(1-o(1))$。
  - 于是 $P_e^*(n)\doteq2^{-nC(P,Q)}$（一般情形 $\lim_{n\to\infty}-\frac1n\log_2P_e^*(n)=C(P,Q)$）。又 $E_1'(\lambda)=\lambda\Lambda''(\lambda)\ge0$（$E_1$ 递增）、$E_2'(\lambda)=-(1-\lambda)\Lambda''(\lambda)\le0$（$E_2$ 递减），二者在 $\lambda^*$ 处交叉于 $C_{\ln}$，故任何检验均满足 $\min\{E_1,E_2\}\le C_{\ln}$，最大值在 $\lambda^*$ 取到。

### Chernoff–Stein 引理

- **Chernoff–Stein 引理（Chernoff–Stein lemma）**：固定 $\alpha_0\in(0,1)$，令 $\beta_n^*=\inf\{\beta(\phi):\alpha(\phi)\le\alpha_0\}$（$n$ 次 i.i.d. 观测），则在广义实数意义下（约定 $-\log_20=+\infty$）

$$
\lim_{n\to\infty}-\frac1n\log_2\beta_n^*=D(P\Vert Q)\qquad\big(\text{当 }D(P\Vert Q)<\infty\text{ 时即 }\beta_n^*\doteq2^{-nD(P\Vert Q)}\big).
$$

  指数不对称，只含 $D(P\Vert Q)$：约束只加在 $H_0$ 的错误上。达到它的 LRT 取似然比在 $P^n$ 下的相应分位数作为阈值 $\tau_n$ 并在边界处随机化使 $\alpha=\alpha_0$（当 $D(P\Vert Q)<\infty$ 时满足 $\frac1n\log_2\tau_n\to D(P\Vert Q)$）。

  *证明思路（有限字母表，$D(P\Vert Q)<\infty$；$D=+\infty$ 时存在 $P(x)>0=Q(x)$，直接对支撑判别即得 $\beta_n^*=0$ 对充分大 $n$）*：
  1. *可达性*：取 $\mathcal E_\varepsilon=\{R\in\Delta(\mathcal X):\lVert R-P\rVert_1\le\varepsilon\}$ 及接受域 $A_n=\{\hat P_{X^n}\in\mathcal E_\varepsilon\}$，由大数定律 $\alpha=P^n(A_n^c)\to0$；由 Sanov 定理 $\beta=Q^n(A_n)\le(n+1)^{\lvert\mathcal X\rvert-1}2^{-n\inf_{R\in\mathcal E_\varepsilon}D(R\Vert Q)}$，有限字母表下 $\inf_{R\in\mathcal E_\varepsilon}D(R\Vert Q)\to D(P\Vert Q)$（$\varepsilon\downarrow0$）。
  2. *逆定理*：对任意容许随机化检验 $\phi_n$（令接受函数 $a_n=1-\phi_n\in[0,1]$，满足 $\mathbb E_{P^n}[a_n]=1-\alpha(\phi_n)\ge1-\alpha_0$），记 $T_n=\log_2\frac{P^n}{Q^n}$，$B_n=\{\lvert T_n/n-D(P\Vert Q)\rvert\le\delta\}$，则 $P^n(B_n)\to1$，故 $n$ 充分大时 $\mathbb E_{P^n}[a_n\mathbf 1_{B_n}]\ge1-\alpha_0-P^n(B_n^c)\ge\frac{1-\alpha_0}{2}$。在 $B_n$ 上 $Q^n\ge P^n2^{-n(D+\delta)}$，于是

$$
\beta(\phi_n)=\mathbb E_{Q^n}[a_n]\ge\mathbb E_{Q^n}[a_n\mathbf 1_{B_n}]\ge2^{-n(D(P\Vert Q)+\delta)}\mathbb E_{P^n}[a_n\mathbf 1_{B_n}]\ge\frac{1-\alpha_0}{2}\,2^{-n(D(P\Vert Q)+\delta)}.
$$

     对所有容许检验取下确界即得 $\beta_n^*\ge\frac{1-\alpha_0}{2}\,2^{-n(D(P\Vert Q)+\delta)}$。
  3. 令 $\delta\downarrow0$ 合并两界即得；沿最优权衡曲线当 $E_1\downarrow0$ 时 $E_2\to D_{\ln}(P\Vert Q)$（固定 $\alpha_0\in(0,1)$ 对应 Type I 错误指数恰为 $E_1=0$）。

> **易错**：Chernoff–Stein 的指数是 $D(P\Vert Q)$，~~而非 $D(Q\Vert P)$ 或 Chernoff 信息 $C(P,Q)$~~——水平约束只加在 $H_0$（分布 $P$）的 Type I 错误上；若交换 $H_0,H_1$（约束改加在 $Q$ 上），指数才变为 $D(Q\Vert P)$。等先验贝叶斯（两类错误同权）得到的是 $C(P,Q)$。

> **关键区别**：三种指数对应三种准则——① NP 固定水平 $\alpha_0\in(0,1)$：Type II 指数 $D(P\Vert Q)$（Chernoff–Stein）；② 等先验贝叶斯：总错误指数 $C(P,Q)=\max_\lambda(-\log_2Z(\lambda))$；③ 一般 LRT 阈值权衡：$(E_1,E_2)$ 沿曲线 $P_\lambda$ 此消彼长，且 $\min\{E_1,E_2\}\le C_{\ln}(P,Q)$，$E_1\to0^+$ 时 $E_2\to D_{\ln}(P\Vert Q)$。

---

## 5.6 信道编码、信道容量与 Reed–Solomon 码

| **核心结论** |
| :--- |
| DMC 可靠通信速率恰为 Shannon 容量 $C=\max_{P_X}I(X;Y)$（信息密度随机编码证可达性，Fano 或误差指示变量法证逆定理）；容量有 min–max 对偶，常见信道容量可闭式计算；组合码受 Singleton 与 GV 界约束，Reed–Solomon 码是达到 Singleton 界的 MDS 码，可由 Berlekamp–Welch 唯一纠错。 |

### 信道编码模型

- **离散无记忆信道（Discrete Memoryless Channel，DMC）**：设有限输入字母表 $\mathcal X$ 与有限输出字母表 $\mathcal Y$，$P_{Y^n\mid X^n}(y^n\mid x^n)=\prod_{i=1}^nP_{Y\mid X}(y_i\mid x_i)$（下述 DMC 定理与证明均在有限字母表下表述）。

- **编码与码率**：编码 $f:\{1,\dots,M\}\to\mathcal X^n$，码本 $\mathcal C=\{x^n(1),\dots,x^n(M)\}$，**码率** $R=\frac{\log_2M}{n}$（比特/信道使用）。

- **译码与错误概率**：消息 $M$ 均匀，译码 $g:\mathcal Y^n\to\{1,\dots,M\}$，平均错误概率 $P_e=\frac1M\sum_m\Pr[g(Y^n)\ne m\mid M=m]$。

- **最大似然译码（Maximum Likelihood，ML）**：$g_{\text{ML}}(y^n)=\arg\max_mP_{Y^n\mid X^n}(y^n\mid x^n(m))$，逐点最小化 $\Pr[M\ne m\mid Y^n=y^n]$，故最小化 $P_e$。

- **信道容量（Channel Capacity）**：有限字母表下 $C=\max_{P_X}I(X;Y)$（$I(X;Y)$ 关于 $P_X$ 在紧单纯形上凹且连续，最大值在 $P_X^*$ 处可达；一般字母表定义为 $\sup_{P_X}I(X;Y)$）。

### 逆定理

**逆定理（Converse）**：任何 $P_e\to0$ 的码序列满足 $R\le C$。

- **证法一：Fano 视角**：$H(M\mid Y^n)\le h(P_e)+P_e\log_2(2^{nR}-1)\le1+P_enR$，故

$$
nR=H(M)=I(M;Y^n)+H(M\mid Y^n)\le I(X^n;Y^n)+1+P_enR\le\sum_{i=1}^nI(X_i;Y_i)+1+P_enR\le nC+1+P_enR,
$$

  其中用 $I(M;Y^n)\le I(X^n;Y^n)=H(Y^n)-\sum_iH(Y_i\mid X_i)\le\sum_iI(X_i;Y_i)$。于是 $R\le C+\frac1n+P_eR\to C$。

- **假设检验视角**：译码即从输出分布族 $\{P_{Y^n\mid X^n(m)}\}_{m=1}^M$ 中判别假设；Fano 不等式给出 $I(M;Y^n)\ge H(M)-h(P_e)-P_e\log_2(M-1)$，在有限码率可靠通信区即 $I(M;Y^n)\ge\log_2 M-o(n)$，配合 $I(M;Y^n)\le nC$ 得 $M\le2^{nC+o(n)}$。

- **证法二（误差指示变量法，不依赖 Fano 不等式）**：设消息 $M$ 均匀，记 $p_m=\Pr[\hat M\ne m\mid M=m]$，$\varepsilon=\max_m p_m$（先设 $\varepsilon<1$；$\varepsilon=1$ 时未除以 $1-\varepsilon$ 的不等式平凡）。仅在分析中补充随机化（不改变原码 $(M,\hat M)$ 的联合分布）：当 $\hat M\ne M$ 时令 $Z=1$；当 $\hat M=M$ 且 $M=m$ 时，以概率 $\frac{\varepsilon-p_m}{1-p_m}$ 令 $Z=1$（其余 $Z=0$；$p_m=1$ 时 $\hat M=M$ 为零概率事件，该分支任意）。则

$$
\Pr[Z=1\mid M=m]=p_m+(1-p_m)\frac{\varepsilon-p_m}{1-p_m}=\varepsilon,
$$

  与 $m$ 无关，故 $Z\perp M$，$Z\sim\mathrm{Bern}(\varepsilon)$，且 $Z=0\Rightarrow\hat M=M$。对 $\varepsilon<1$，

$$
(1-\varepsilon)\log_2M=(1-\varepsilon)I(M;\hat M\mid Z=0)\le I(M;\hat M\mid Z)\le I(M;\hat M)+H(Z)\le nC+h(\varepsilon).
$$

  各步理由：1. 由 $Z\perp M$ 得 $H(M\mid Z=0)=\log_2M$，又 $Z=0$ 时 $\hat M=M$，故 $I(M;\hat M\mid Z=0)=\log_2M$；2. $I(M;\hat M\mid Z)$ 是 $Z=0,1$ 两个条件互信息的加权平均；3. 条件化至多增加 $H(Z)$ 的互信息；4. 原码满足 Markov 链 $M\to X^n\to Y^n\to\hat M$，数据处理给 $I(M;\hat M)\le I(X^n;Y^n)\le nC$，且 $H(Z)=h(\varepsilon)$。因此（$\varepsilon<1$）

$$
R=\frac{\log_2M}{n}\le\frac{C}{1-\varepsilon}+\frac{h(\varepsilon)}{n(1-\varepsilon)}\ \xrightarrow{\ \varepsilon\to0\ }\ C,
$$

  无需引用 Fano 不等式即得逆定理。若只知平均错误 $P_e\to0$，取 $\delta=\sqrt{P_e}$，删去满足 $p_m>\delta$ 的坏消息（其比例至多 $P_e/\delta=\sqrt{P_e}$），剩余消息上极大错误 $\varepsilon\le\delta\to0$ 而速率仅损失 $\frac1n\log_2\frac{1}{1-\sqrt{P_e}}\to0$，同样得 $R\le C$。

> **关键区别**：Fano 证法直接适用于平均错误 $P_e$，核心是 $H(M\mid Y^n)\le h(P_e)+P_e\log(M-1)$；无 Fano 证法用误差指示变量 $Z$ 把"无错事件"隔离出来，天然给出极大错误 $\varepsilon$ 的界，平均错误情形需先删去少量坏消息。两者殊途同归，均得 $R\le C$。

### 可达性：信息密度与随机编码

- **信息密度（information density）**：固定 $P_X$，$P_Y(y)=\sum_xP_X(x)P_{Y\mid X}(y\mid x)$，$i(x;y)=\log_2\frac{P_{Y\mid X}(y\mid x)}{P_Y(y)}$，满足 $\mathbb E[i(X;Y)]=I(X;Y)$；对 i.i.d. 输入 $X^n\sim P_X^{\otimes n}$（从而 $Y^n\sim P_Y^{\otimes n}$），块信息密度可加：$i(x^n;y^n)=\log_2\frac{P_{Y^n\mid X^n}(y^n\mid x^n)}{P_Y^{\otimes n}(y^n)}=\sum_{i=1}^ni(x_i;y_i)$。

- **Shannon 随机编码界**：从 $P_X^{\otimes n}$ 独立抽取 $M=2^{nR}$ 个码字；取 $R<R'<I(X;Y)$，阈值译码规则为：若存在**唯一**消息 $m$ 使 $i(x^n(m);y^n)>nR'$ 则输出 $m$，若不存在或不唯一则判错（或输出固定默认消息）。
  1. 对固定 $m$，并集界＋码字对称性：

$$
\Pr[\text{错}\mid M=m]\le\Pr\big[i(X^n(m);Y^n)\le nR'\big]+(M-1)\Pr\big[i(\bar X^n;Y^n)>nR'\big],
$$

  其中 $\bar X^n\sim P_X^{\otimes n}$ 独立于真实码字。
  2. 第一项：$i(X^n;Y^n)$ 是 $n$ 个 i.i.d. 项之和，$\mathbb E[i(X^n;Y^n)]=nI(X;Y)$，由弱大数定律 $i(X^n;Y^n)/n\xrightarrow{P}I(X;Y)>R'$，故该项 $\to0$。
  3. 第二项：对独立 $(\bar X^n,Y^n)\sim P_X^{\otimes n}\times P_Y^{\otimes n}$，

$$
\mathbb E\big[2^{i(\bar X^n;Y^n)}\big]=\prod_{i=1}^n\sum_{x,y}P_X(x)P_Y(y)\frac{P_{Y\mid X}(y\mid x)}{P_Y(y)}=\prod_{i=1}^n\sum_xP_X(x)\cdot1=1,
$$

  Markov 不等式给 $\Pr[2^i>2^{nR'}]\le2^{-nR'}$，故第二项 $\le(2^{nR}-1)2^{-nR'}\le2^{-n(R'-R)}\to0$。
  4. 平均错误 $\to0$，故存在确定码本达到；令 $R'\downarrow R$ 得任意 $R<I(X;Y)$ 可达。

- **DMC 信道编码定理（Shannon）**：对有限字母表 DMC，一切 $R<C=\max_{P_X}I(X;Y)$ 均可靠可达（取容量达到分布 $P_X^*$ 用随机编码），一切 $R>C$ 均不可达（Fano 或无 Fano 逆定理）；在标准渐近定义 $\liminf R_n\ge R$ 下可达区为 $0\le R\le C$（如无噪二元信道零错误达到 $R=C=1$）。

### 信道容量计算表

| 信道 | 模型 | 容量 $C$ | 说明 |
|---|---|---|---|
| BEC($\varepsilon$) | 以概率 $\varepsilon$ 输出擦除 $e$ | $1-\varepsilon$ | 均匀输入；$I=(1-\varepsilon)H(X)$ |
| BSC($p$) | $Y=X\oplus Z,\ Z\sim\mathrm{Bern}(p),\ Z\perp X$ | $1-h(p)$ | 均匀输入；$H(Y\mid X)=h(p)$ |
| 有限群对称噪声 | $Y=X+Z$（$G$ 上群运算），$Z\sim P_Z\perp X$ | $\log_2\lvert G\rvert-H(Z)$ | 均匀输入使 $Y$ 均匀；$H(Y\mid X)=H(Z)$ |
| 一般对称信道 | 每行是首行置换且列和相等 | $\log_2\lvert\mathcal Y\rvert-H(\text{行})$ | 均匀输入达到 |
| Z 信道（$0<\varepsilon<1$） | $0\mapsto0$；$1\mapsto0$ 以概率 $\varepsilon$ | $\log_2\big(1+(1-\varepsilon)\varepsilon^{\varepsilon/(1-\varepsilon)}\big)$ | 端点 $C(0)=1,\ C(1)=0$，见下 |

- **BEC**：$H(X\mid Y)=\varepsilon H(X)$，故 $I(X;Y)=(1-\varepsilon)H(X)\le1-\varepsilon$，均匀取等。
- **BSC**（$Z\sim\mathrm{Bern}(p)$ 且 $Z\perp X$）：$H(Y\mid X)=h(p)$，$I(X;Y)=H(Y)-h(p)\le1-h(p)$，均匀取等。
- **Z 信道**：$\Pr[X=1]=p$ 时 $P(Y=1)=p(1-\varepsilon)$，$H(Y\mid X)=ph(\varepsilon)$，$I(X;Y)=h(p(1-\varepsilon))-ph(\varepsilon)$。对 $0<\varepsilon<1$ 优化 $p$ 得 $C=\log_2\big(1+(1-\varepsilon)\varepsilon^{\varepsilon/(1-\varepsilon)}\big)$（如 $\varepsilon=\frac12$ 时 $C=\log_2\frac54\approx0.3219$，$p^*=\frac25$），此时信道不对称、均匀输入严格非最优；端点处 $C(0)=1$、$C(1)=0$（两端点均匀输入均为最优）。

### 信道容量的 min–max 刻画

$$
C=\max_{P_X}\min_{Q_Y}D\big(P_{Y\mid X}\Vert Q_Y\mid P_X\big)=\min_{Q_Y}\max_{x\in\mathcal X}D\big(P_{Y\mid X}(\cdot\mid x)\Vert Q_Y\big).
$$

*证明思路*：

1. 对固定 $P_X$ 展开

$$
D(P_{Y\mid X}\Vert Q_Y\mid P_X)=\sum_{x,y}P_X(x)P_{Y\mid X}(y\mid x)\log\frac{P_{Y\mid X}(y\mid x)}{P_Y(y)}+\sum_yP_Y(y)\log\frac{P_Y(y)}{Q_Y(y)}=I(X;Y)+D(P_Y\Vert Q_Y),
$$

  关于 $Q_Y$ 的极小点在 $Q_Y=P_Y$，极小值 $I(X;Y)$；故左端 $=\max_{P_X}I(X;Y)=C$。
2. 为避开单纯形边界上 KL 散度取 $+\infty$ 的问题，先限制 $Q_Y$ 于紧凸子集 $\{Q_Y:Q_Y(y)\ge\eta>0\}$（其上目标函数连续，关于 $P_X$ 线性、关于 $Q_Y$ 凸），由经典极小极大定理交换 $\max$ 与 $\min$，再令 $\eta\downarrow0$（或直接用广义实值极小极大定理）。
3. 对固定 $Q_Y$，$\max_{P_X}$ 是线性函数在单纯形上的最大值，在顶点 $\delta_x$ 达到，即 $\max_xD(P_{Y\mid X}(\cdot\mid x)\Vert Q_Y)$。最优 $Q_Y^*$ 使各活跃输入的 KL 距离相等。

### 组合纠错码与 GV 界

- **Hamming 距离与最小距离**：$x,y\in\Sigma^n$，$d_H(x,y)=\lvert\{i:x_i\ne y_i\}\rvert$；对 $\lvert\mathcal C\rvert\ge2$，码最小距离 $d(\mathcal C)=\min_{x,y\in\mathcal C,\ x\ne y}d_H(x,y)$。

- **纠错（error correction）**：可唯一纠正 $t=\lfloor(d-1)/2\rfloor$ 个错误——若两码字到 $y$ 距离均 $\le t$，则它们距离 $\le2t\le d-1$，矛盾（半径 $t$ 的 Hamming 球不交）。

- **纠擦除（erasure correction）**：可恢复任意 $d-1$ 个擦除位置——两码字若在未擦除的 $n-d+1$ 位全同，则距离 $\le d-1$，矛盾。

- **Singleton 界（Singleton bound）**：字母表大小 $q$、信息符号数 $k=\log_q\lvert\mathcal C\rvert$ 时 $\lvert\mathcal C\rvert\le q^{n-d+1}$，即 $k\le n-d+1$。*证明*：删去任意 $d-1$ 个坐标；两码字若剩余 $n-d+1$ 位全同则距离 $\le d-1$，故剩余部分是单射。取等的码称 **MDS（Maximum Distance Separable）码**。

- **随机线性码（GV 型界，Gilbert–Varshamov bound）**：随机 $k\times n$ 矩阵 $G$ 生成 $\mathcal C=\{m^\top G:m\in\mathbb F_2^k\}$，$R=k/n$。对非零消息 $m$，$m^\top G$ 的 $n$ 位独立均匀，故对 $0<d\le n/2$，

$$
\Pr[\mathrm{wt}(m^\top G)<d]=\Pr\big[\mathrm{Bin}(n,\tfrac12)<d\big]\le2^{-n(1-h(d/n))},
$$

  并集界给出：若 $R<1-h(d/n)$，存在最小距离 $\ge d$ 的线性码（即对相对距离 $0\le\delta\le1/2$，渐近最大可达码率 $R^*(\delta)\ge1-h(\delta)$）。

### Reed–Solomon 码

- **Reed–Solomon（RS）码**：取有限域 $\mathbb F_q$、参数 $1\le k\le n\le q$ 与 $n$ 个互异求值点 $\alpha_1,\dots,\alpha_n\in\mathbb F_q$；消息为次数 $\le k-1$ 的多项式 $P(x)=a_0+\cdots+a_{k-1}x^{k-1}$，码字

$$
\mathrm{RS}(P)=\big(P(\alpha_1),\dots,P(\alpha_n)\big)\in\mathbb F_q^n,\qquad\text{码率 }R=k/n.
$$

  （常取 $\alpha_i$ 遍历 $\mathbb F_q^*$ 得 $n=q-1$，或遍历 $\mathbb F_q$ 得 $n=q$。）

- **最小距离 $d=n-k+1$（MDS，达到 Singleton 界）**：对 $P\ne P'$，非零多项式 $P-P'$ 次数 $\le k-1$ 至多有 $k-1$ 个根，故两码字至多 $k-1$ 处相等、至少 $n-k+1$ 处不同，即 $d\ge n-k+1$；因 $n\ge k$，编码为单射，由 Singleton 界 $d\le n-k+1$。于是可纠 $\lfloor(n-k)/2\rfloor$ 个错误、恢复 $n-k$ 个擦除。

- **擦除恢复（Lagrange 插值）**：至多 $n-k$ 处擦除时保留至少 $k$ 个正确求值 $(\alpha_{i_j},y_{i_j})$，

$$
P(x)=\sum_{j=1}^ky_{i_j}L_j(x),\qquad L_j(x)=\prod_{\substack{1\le m\le k\\ m\ne j}}\frac{x-\alpha_{i_m}}{\alpha_{i_j}-\alpha_{i_m}},
$$

  次数 $\le k-1$ 的多项式由 $k$ 个不同点唯一确定，故恢复唯一。

- **错误纠正：Berlekamp–Welch（BW）算法**：收到 $y=(y_1,\dots,y_n)$，错误数 $t\le\lfloor(n-k)/2\rfloor$。寻找**错误定位多项式** $E(x)$（$\deg E\le t$）与 $Q(x)$（$\deg Q\le k+t-1$）使

$$
Q(x)=E(x)P(x),\qquad Q(\alpha_i)=y_i\,E(\alpha_i)\quad(i=1,\dots,n).
$$

  1. *线性方程组*：把 $E(x)=\sum_{j=0}^te_jx^j$、$Q(x)=\sum_{j=0}^{k+t-1}q_jx^j$ 的系数作为未知量（共 $k+2t+1$ 个），得 $n$ 个齐次线性方程 $\sum_{j=0}^{k+t-1}q_j\alpha_i^j-y_i\sum_{j=0}^te_j\alpha_i^j=0\ (i=1,\dots,n)$。
  2. *解的存在性*：取 $E^*(x)=\prod_{i\in I_{\mathrm{err}}}(x-\alpha_i)$（$\lvert I_{\mathrm{err}}\rvert\le t$）、$Q^*=E^*P$；正确位置 $Q^*(\alpha_i)=y_iE^*(\alpha_i)$ 自动满足，错误位置 $E^*(\alpha_i)=Q^*(\alpha_i)=0$，故 $(E^*,Q^*)\ne0$ 是解，从而系数矩阵满足 $\mathrm{rank}\,A<k+2t+1$，高斯消元必得非零解（特别地当 $2t=n-k$ 时未知量数 $k+2t+1=n+1>n$，仅由维数计数即知存在非零解）。
  3. *恢复 $P$*：任取非零解 $(E,Q)$。$Q-PE$ 次数 $\le k+t-1$，在所有正确位置（至少 $n-t$ 个）为 0，而 $n-t-(k+t-1)=n-k-2t+1\ge1$，故根数超过次数，$Q=EP$，做除法得 $P=Q/E$；错误位置满足 $(y_i-P(\alpha_i))E(\alpha_i)=0$，故 $E(\alpha_i)=0$（错误数恰为 $t$ 时 $E$ 即错误定位多项式）。
  4. *唯一性核心证明*：设 $(E_1,Q_1),(E_2,Q_2)$ 为任意两个解。在每个 $\alpha_i$ 处 $Q_1(\alpha_i)E_2(\alpha_i)=y_iE_1(\alpha_i)E_2(\alpha_i)=Q_2(\alpha_i)E_1(\alpha_i)$，故 $R=Q_1E_2-Q_2E_1$ 以全部 $n$ 个 $\alpha_i$ 为根，而 $\deg R\le(k+t-1)+t=k+2t-1\le n-1$，于是 $R\equiv0$，即 $Q_1E_2=Q_2E_1$。非零解必有 $E\not\equiv0$（否则 $Q$ 在 $n$ 点为零且 $\deg Q\le n-1\Rightarrow Q\equiv0$），故 $Q_1/E_1=Q_2/E_2$：**所有非零解定义同一有理函数 $P$**，BW 输出唯一。

---

## 本章核心定理与公式速查表

### 概率与 PGF

| 工具 | 公式 |
|---|---|
| 全期望 | $\mathbb E[X]=\mathbb E[\mathbb E[X\mid Y]]$（$\mathbb E\lvert X\rvert<\infty$，仅对 $\Pr[Y=y]>0$ 求和） |
| PGF | $X\in\mathbb Z_{\ge0}$：$G_X(z)=\mathbb E[z^X]$，$G_X(1)=1$，$G_X'(1^-)=\mathbb E[X]$（允许 $+\infty$） |
| PGF 求方差 | $\mathbb E[X^2]<\infty$：$\mathrm{Var}(X)=G_X''(1^-)+G_X'(1^-)-(G_X'(1^-))^2$ |
| 独立和 / 随机和 | $G_{X+Y}=G_XG_Y$；$N,X_i\in\mathbb Z_{\ge0}$ 且 $N\perp\{X_i\}$：$G_{S_N}(z)=G_N(G_X(z))$ |
| 常见 PGF | $1-p+pz$；$(1-p+pz)^n$；$\frac{pz}{1-(1-p)z}$（$0<p\le1$）；其 $r$ 次幂（NB 总次数约定，$r\ge1$）；$e^{\lambda(z-1)}$ |

### 熵、散度、互信息与不等式

| 量 / 结果 | 定义或公式 | 关键性质 |
|---|---|---|
| $H(X)$ | $-\sum_xp\log p$ | $1\le\lvert\mathcal X\rvert<\infty$ 时 $0\le H\le\log\lvert\mathcal X\rvert$（均匀取最大）；$h(p)=-p\log p-(1-p)\log(1-p)$ |
| $H(X,Y)$ | $-\sum p_{XY}\log p_{XY}$ | $=H(X)+H(Y\mid X)\le H(X)+H(Y)$ |
| $H(X\mid Y)$ | $\sum_yp(y)H(X\mid Y=y)$（有限熵时 $=H(X,Y)-H(Y)$） | $\le H(X)$；链式法则 $H(X^n)=\sum_iH(X_i\mid X_{<i})$ |
| $I(X;Y)$ | $D(P_{XY}\Vert P_XP_Y)$（有限熵时 $=H(X)-H(X\mid Y)$） | $\ge0$，$=0\iff$ 独立；DPI：$X\to Y\to Z\Rightarrow I(X;Z)\le I(X;Y)$ |
| $I(X;Y\mid Z)$ | $D(P_{XY\mid Z}\Vert P_{X\mid Z}P_{Y\mid Z}\mid P_Z)$（有限熵时 $=H(X\mid Z)-H(X\mid YZ)$） | 与 $I(X;Y)$ 无固定大小（XOR / $Z=X$ 反例） |
| $D(P\Vert Q)$ | $\sum P\log(P/Q)$ | Gibbs $\ge0$，$=0\iff P=Q$；$1\le\lvert\mathcal X\rvert<\infty$ 时 $D(P\Vert U)=\log\lvert\mathcal X\rvert-H(P)$；链式法则 |
| $\mathrm{TV}(P,Q)$ | $\frac12\lVert P-Q\rVert_1=\sup_A\lvert P(A)-Q(A)\rvert$ | 耦合引理 $=\inf\Pr[X\ne Y]$ |
| Pinsker | $\mathrm{TV}\le\sqrt{\frac12D_{\ln}}=\sqrt{\frac{\ln2}{2}D_2}$ | $\lVert P-Q\rVert_1\le\sqrt{2\ln2\cdot D_2}$ |
| 条件 KL 链式法则 | $D(P_{XY}\Vert Q_{XY})=D(P_X\Vert Q_X)+D(P_{Y\mid X}\Vert Q_{Y\mid X}\mid P_X)$ | i.i.d.：$D(P^n\Vert Q^n)=nD(P\Vert Q)$ |
| Shearer | $k\in\mathbb Z_{\ge1}$：$kH(X^n)\le\sum_{S\in\mathcal S}H(X_S)$ | $2H(XYZ)\le H(XY)+H(YZ)+H(ZX)$；Loomis–Whitney $\lvert S\rvert^2\le\lvert S_{xy}\rvert\lvert S_{yz}\rvert\lvert S_{zx}\rvert$ |

### 集中不等式与类型方法

| 结果 | 公式 |
|---|---|
| Markov / Chebyshev | $X\ge0,a>0$：$\Pr[X\ge a]\le\mathbb EX/a$；$a>0,\mathbb E[X^2]<\infty$：$\Pr[\lvert X-\mathbb EX\rvert\ge a]\le\mathrm{Var}/a^2$ |
| Chernoff | $\Pr[X\ge a]\le\inf_{t>0}e^{-ta}M_X(t)$ |
| Bern 精确 KL | i.i.d. $\mathrm{Bern}(p)$，$0\le p<q\le1$：$\Pr[\frac{S_n}{n}\ge q]\le2^{-nd(q\Vert p)}\le e^{-2n(q-p)^2}$（Pinsker） |
| Bern 乘性上尾 | 独立 Bern 和，$\delta>0$：$\Pr[S\ge(1+\delta)\mu]\le\big(\frac{e^\delta}{(1+\delta)^{1+\delta}}\big)^\mu$；$\delta\le1$: $\le e^{-\mu\delta^2/3}$；$\delta>1$: $\le e^{-\mu\delta/3}$ |
| Bern 乘性下尾 | 独立 Bern 和，$0<\delta<1$：$\Pr[S\le(1-\delta)\mu]\le\big(\frac{e^{-\delta}}{(1-\delta)^{1-\delta}}\big)^\mu\le e^{-\mu\delta^2/2}$ |
| 加法型（Hoeffding） | 独立 Bern 和，$t,\varepsilon>0$：$\Pr[\lvert S-\mu\rvert\ge t]\le2e^{-2t^2/n}$；公平硬币 $\Pr[\lvert\hat p-\frac12\rvert\ge\varepsilon]\le2e^{-2n\varepsilon^2}$ |
| 类型数与类型类 | $\lvert\mathcal P_n(\mathcal X)\rvert=\binom{n+\lvert\mathcal X\rvert-1}{\lvert\mathcal X\rvert-1}\le(n+1)^{\lvert\mathcal X\rvert-1}$；对 $Q\in\mathcal P_n(\mathcal X)$：$(n+1)^{-(\lvert\mathcal X\rvert-1)}2^{nH(Q)}\le\lvert T_n(Q)\rvert\le2^{nH(Q)}$ |
| 序列概率 | 对 $Q\in\mathcal P_n(\mathcal X)$：$P^n(x^n)=2^{-n(H(Q)+D(Q\Vert P))}$；$Q\ll P$ 时 $P^n(T_n(Q))\doteq2^{-nD(Q\Vert P)}$（否则为 $0$） |
| Sanov | $\Pr[\hat P\in\mathcal E]\le(n+1)^{\lvert\mathcal X\rvert-1}2^{-n\inf_{\mathcal E}D(Q\Vert P)}$（满足内点正则条件时指数紧）；二元（$0\le p<a\le1$）：$\Pr[\frac{S_n}{n}\ge a]\le(n+1)2^{-nd(a\Vert p)}$ |

### 无损压缩与分布式编码

| 结果 | 内容 |
|---|---|
| Kraft–McMillan | 非空 UD 码（含前缀码）满足 $\sum_x2^{-\ell(x)}\le1$，逆命题成立 |
| 最优前缀码 | 有限正支撑 $\lvert\mathcal X\rvert\ge2$：$H(X)\le L^*<H(X)+1$；Huffman 达到 $L^*$；亦由补 $\bot^\infty$ 链式法则直得 |
| 分块编码 | i.i.d. $X^n\sim P_X^{\otimes n}$：$L_n^*/n\in[H(X),H(X)+1/n)\to H(X)$（一般信源用 $H(X^n)/n$） |
| 一般单射码 | 可略低于 $H(X)$，但 $\mathbb E[L]\ge H(X)-\log_2(H(X)+1)-\log_2 e$；证明 $H(X)=H(L)+H(X\mid L)\le H(L)+\mathbb E[L]$ |
| 固定长度几乎无损 | $R>H(X)$ 可达（典型集）；逆：$R\ge H(X)$ |
| 随机哈希 / 随机线性 | $R>H(X)$ 时碰撞期望 $\le2^{n(H+\varepsilon-R)}\to0$（二元线性 $A_{ij}\overset{\mathrm{i.i.d.}}{\sim}\mathrm{Bern}(1/2)$：$\Pr[Ad=0]=2^{-m}$） |
| 旁信息 | 可达 $R>H(X\mid Y)$；逆 $R\ge H(X\mid Y)$ |
| Slepian–Wolf | $R_1\ge H(X\mid Y),\ R_2\ge H(Y\mid X),\ R_1+R_2\ge H(X,Y)$；联合且边缘弱典型下，独立 $(\tilde X^n,\tilde Y^n)\sim P_X^{\otimes n}\times P_Y^{\otimes n}$ 满足 $\Pr[(\tilde X^n,\tilde Y^n)\in T_\varepsilon^{(n)}]\le2^{-n(I(X;Y)-3\varepsilon)}$ |

### 假设检验

| 结果 | 内容 |
|---|---|
| 两类错误 | $\alpha=\sum P\phi$，$\beta=\sum Q(1-\phi)$；$(\alpha,\beta)$ 区域凸 |
| NP 引理 | $P\ll Q$ 时 LRT（$L=P/Q<\tau$ 判 $H_1$，边界随机化）在 $\alpha\le\alpha_0$ 下使 $\beta$ 最小（否则允许 $\tau=+\infty$） |
| 充分统计量 | 共同条件核 / $X\to T(X)\to H$；全支撑先验（$\Pr[H=0],\Pr[H=1]>0$）下 $\iff I(H;X)=I(H;T)$；$\Lambda(X)=\log(P/Q)$ 充分；合并同似然比无损 |
| 对数似然比 LLN | $\Lambda_n/n\to D_{\ln}(P\Vert Q)$（在 $P$ 下），$\to-D_{\ln}(Q\Vert P)$（在 $Q$ 下） |
| 指数倾斜 | 共同有限正支撑：$P_\lambda\propto P^{1-\lambda}Q^\lambda$，$Z(\lambda)=\sum P^{1-\lambda}Q^\lambda$，$\ln Z$ 凸；$D_{\ln}(R\Vert P_\lambda)=(1-\lambda)D_{\ln}(R\Vert P)+\lambda D_{\ln}(R\Vert Q)+\ln Z(\lambda)$ |
| 最优权衡 | 共同有限正支撑，$P\ne Q$，$-D_{\ln}(Q\Vert P)<\gamma<D_{\ln}(P\Vert Q)$：$(E_1,E_2)=(D_{\ln}(P_\lambda\Vert P),D_{\ln}(P_\lambda\Vert Q))$；$\min\{E_1,E_2\}\le C_{\ln}$，在 $\Lambda'(\lambda^*)=0$ 达最大 |
| Chernoff 信息 | $C(P,Q)=-\log_2\inf_{\lambda\in(0,1)}Z(\lambda)\in[0,+\infty]$，$\le\min\{D(P\Vert Q),D(Q\Vert P)\}$；等先验 $-\frac1n\log_2P_e^*(n)\to C(P,Q)$ |
| Chernoff–Stein | 固定 $\alpha_0\in(0,1)$：$\lim_{n\to\infty}-\frac1n\log_2\beta_n^*=D(P\Vert Q)$（广义实数） |

### 信道编码

| 结果 / 信道 | 公式 |
|---|---|
| 容量 | 有限字母表 DMC：$C=\max_{P_X}I(X;Y)$；$R<C$ 可达、$R>C$ 不可达（渐近可达区 $0\le R\le C$） |
| 逆定理 | Fano：$nR\le nC+1+P_enR\Rightarrow R\le C$；无 Fano（$\varepsilon<1$）：$(1-\varepsilon)\log M\le nC+h(\varepsilon)$（$\varepsilon=\max_mp_m$） |
| 信息密度随机编码 | $i(x;y)=\log\frac{P_{Y\mid X}}{P_Y}$，对独立 $(\bar X,\bar Y)\sim P_X\times P_Y$（$P_Y$ 由 $P_X$ 经信道诱导）有 $\mathbb E[2^{i(\bar X;\bar Y)}]=1$；$R<I(X;Y)$ 可达 |
| min–max | $C=\min_{Q_Y}\max_xD(P_{Y\mid X=x}\Vert Q_Y)$ |
| BEC($\varepsilon$) / BSC($p$) | $1-\varepsilon$ / $1-h(p)$（BSC 需 $Z\perp X$） |
| 有限群对称噪声 | $Y=X+Z$（$Z\perp X$，固定噪声律）$\Rightarrow C=\log\lvert G\rvert-H(Z)$（均匀输入） |
| Z 信道 | $0<\varepsilon<1$：$C=\max_p[h(p(1-\varepsilon))-ph(\varepsilon)]=\log_2\big(1+(1-\varepsilon)\varepsilon^{\varepsilon/(1-\varepsilon)}\big)$；端点 $C(0)=1,\ C(1)=0$ |
| Hamming 距离 | $d(\mathcal C)=\min_{x,y\in\mathcal C,\ x\ne y}d_H(x,y)$；纠 $\lfloor(d-1)/2\rfloor$ 错、$d-1$ 擦除 |
| Singleton 界 | $k\le n-d+1$；MDS 取等 |
| GV 界 | 随机线性码（$0<d/n\le1/2$）：$R<1-h(d/n)\Rightarrow$ 存在最小距离 $\ge d$ 的码；渐近 $0\le\delta\le1/2$ 时 $R^*(\delta)\ge1-h(\delta)$ |
| Reed–Solomon | $1\le k\le n\le q$：$d=n-k+1$（MDS）；擦除：Lagrange 插值；纠错：BW 解 $Q(\alpha_i)=y_iE(\alpha_i)$，$Q=EP$，唯一性由 $\deg(Q_1E_2-Q_2E_1)\le n-1$ 且 $n$ 个根推出 |
