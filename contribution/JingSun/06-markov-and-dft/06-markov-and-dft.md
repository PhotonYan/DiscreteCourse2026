# 第六部分：马尔可夫链与离散傅里叶变换

## 6.1 马尔可夫链基础、命中时间与稳态分布

| **核心结论** |
| :--- |
| 命中概率与期望时间满足以 $P$ 为系数的线性方程组（首次步分析）；有限不可约链存在唯一稳态分布 $\pi$，且 Kac 公式给出 $\pi(x)=1/\mathbb E_x[\tau_x^+]$。 |

### 6.1.1 离散时间时齐马尔可夫链

**直觉**：一个「无记忆」的随机过程——已知现在，未来与过去条件独立。

- **时齐马尔可夫链（time-homogeneous Markov chain）**：设 $\Omega$ 为有限或可数状态空间，$(X_t)_{t\ge0}$ 取值于 $\Omega$，$P=(P(x,y))_{x,y\in\Omega}$ 满足 $P(x,y)\ge0$、$\sum_{y\in\Omega}P(x,y)=1$。若对任意 $t\ge0$ 及任意满足 $\Pr[X_0=x_0,\dots,X_t=x]>0$ 的 $x_0,\dots,x_{t-1},x,y$ 有马尔可夫性

  $$
  \Pr[X_{t+1}=y\mid X_0=x_0,\dots,X_{t-1}=x_{t-1},X_t=x]=\Pr[X_{t+1}=y\mid X_t=x]=P(x,y),
  $$

  则称 $(X_t)$ 是以 $P$ 为转移矩阵的离散时间时齐马尔可夫链。

- **随机矩阵（stochastic matrix）**：每个行和为 $1$ 的非负矩阵 $P$。

- **分布演化**：把分布写成行向量 $p_t(x)=\Pr[X_t=x]$，则 $p_{t+1}=p_tP$，$p_t=p_0P^t$，$\Pr[X_t=y\mid X_0=x]=(P^t)(x,y)$，且 $P^{t+s}=P^tP^s$（Chapman–Kolmogorov 方程）。$P^t(x,y)$ 是从 $x$ 走 $t$ 步到 $y$ 的总概率。

> **易错**：$P(x,y)$ 是从 $x$ 到 $y$ 的一步转移概率，$P^t(x,y)$ 是矩阵幂 $P^t$ 的 $(x,y)$ 元；行随机矩阵配行向量分布满足 $p_t=p_0P^t$；若把分布写成列向量，则用转置矩阵 $p_t=P^\top p_{t-1}=(P^\top)^tp_0$，两种写法切勿混用。

### 6.1.2 状态分类

| 概念 | 严格定义 | 直觉 |
|---|---|---|
| 可达 $x\to y$ | 存在 $t\ge0$ 使 $P^t(x,y)>0$ | 从 $x$ 有可能走到 $y$ |
| 互通 $x\leftrightarrow y$ | $x\to y$ 且 $y\to x$ | 等价关系，其等价类叫互通类 |
| 不可约 | 所有状态两两互通 | 链不能被分成互不往来的部分 |
| 闭类 | 互通类 $C$ 满足 $\sum_{y\in C}P(x,y)=1\ (\forall x\in C)$ | 进入后再也出不去 |
| 常返 | $\Pr_x[\tau_x^+<\infty]=1$ | 从 $x$ 几乎必然重返 $x$ |
| 暂留 | $\Pr_x[\tau_x^+<\infty]<1$ | 有正概率一去不返（等价于 $\mathbb E_x\sum_{t\ge0}\mathbf 1_{X_t=x}<\infty$） |
| 吸收态 | $P(x,x)=1$ | 进入后永远停留 |

有限状态空间中，闭互通类中的状态均为常返态，不在任何闭类中的状态均为暂留态，故有限不可约链常返（见 6.1.5 的两行论证）。

**非 Markov 与 Markov 的典型例子：Pólya 罐**：设 $r_0,b_0>0$，罐中有 $r_0$ 红球、$b_0$ 蓝球；每步随机取出一个球记下颜色后放回，并再放入一个同色球。记 $C_t$ 为第 $t$ 次抽到的颜色。

- **颜色序列 $(C_t)$ 不是 Markov 链**：$\Pr[C_{t+1}=\text{红}\mid C_1,\dots,C_t]$ 取决于历史上红色出现的总次数（决定罐中红球比例），而不只取决于 $C_t$。

- **扩充状态 $(R_t,B_t)$ 后是 Markov 链**：转移只依赖当前状态 $\Pr[(R,B)\to(R+1,B)]=\frac{R}{R+B}$，满足（时齐的）马尔可夫性，只是状态空间是可数无穷的（总球数随时间增长）。可见是否具有 Markov 性取决于状态如何选取。

**对比例子**：

- 整数上的简单随机游走 $X_{t+1}=X_t+\xi_t$（$X_0$ 固定或与整列 $(\xi_t)$ 独立，$\xi_t$ 独立，取 $\pm1$ 各 $\frac12$）是时齐 Markov 链，$P(i,i\pm1)=\frac12$。

- 两状态链 $P=\begin{pmatrix}1-\alpha&\alpha\\ \beta&1-\beta\end{pmatrix}$ 也是时齐的。

### 6.1.3 命中时间、返回时间与首次步分析

- **首次命中时间（hitting time）**：$\tau_x=\min\{t\ge0:X_t=x\}$（空集下确界为 $+\infty$）。

- **首次返回时间（return time）**：$\tau_x^+=\min\{t\ge1:X_t=x\}$。

- **命中概率、期望命中时间、期望返回时间**：$h(y)=\Pr_y[\tau_x<\infty]$，$t(y)=\mathbb E_y[\tau_x]$，$m_x=\mathbb E_x[\tau_x^+]\in[0,\infty]$。

**首次步分析（First-Step Analysis）**：对 $y\ne x$，从 $y$ 走一步到 $z$ 后剩余问题是「从 $z$ 出发」的同一问题（条件是 Markov 性），于是

$$
h(y)=\sum_{z}P(y,z)h(z),\quad h(x)=1;\qquad t(y)=1+\sum_{z}P(y,z)t(z),\quad t(x)=0;\qquad m_x=1+\sum_{y}P(x,y)\,\mathbb E_y[\tau_x].
$$

这是全部分析的基本工具：**把概率/期望写成关于 $P$ 的线性方程组再求解**。

### 6.1.4 三个经典计算

**例 1（赌徒破产：两端吸收的一维随机游走）**：状态空间 $\{0,1,\dots,N\}$，$0,N$ 吸收，$1\le i\le N-1$ 时 $P(i,i+1)=p$、$P(i,i-1)=q=1-p$（设 $0<p<1$；$p=0$ 的退化情形见下）。

- **吸收概率**：从 $i$ 出发先到 $N$（而非 $0$）的概率 $h_i$ 满足 $h_0=0,h_N=1$ 及 $h_i=ph_{i+1}+qh_{i-1}$，即 $p(h_{i+1}-h_i)=q(h_i-h_{i-1})$。差分 $d_i=h_i-h_{i-1}$ 满足 $d_{i+1}=\frac qp d_i$，求和并代入边界得

$$
h_i=\begin{cases}\dfrac{1-(q/p)^i}{1-(q/p)^N}, & 0<p<1,\ p\ne q,\\[2mm] \dfrac{i}{N}, & p=q=\frac12.\end{cases}
$$

（$p=0$ 时游走确定地走向 $0$，$h_i=\mathbf 1_{\{i=N\}}$。）

- **公平情形的吸收时间**：$p=q=\frac12$ 时，期望吸收时间 $e_i$ 满足 $e_i=1+\frac12(e_{i-1}+e_{i+1})$、$e_0=e_N=0$，通解 $e_i=-i^2+Ci$ 给出 $e_i=i(N-i)$。直观：公平游走是鞅，$X_{t\wedge\tau}$ 的期望恒为 $i$，到达边界时给出 $i=Nh_i+0\cdot(1-h_i)$，即得 $h_i=i/N$。

**例 2（半直线上的随机游走）**：状态空间 $\mathbb Z_{\ge0}$，$0$ 吸收，$i\ge1$ 上 $P(i,i\pm1)=\frac12$。从 $1$ 出发：

- 命中 $0$ 的概率为 $1$：在 $\{0,\dots,N\}$ 截断中用例 1 得 $\Pr_1[\tau_0<\tau_N]=1-\frac1N$，从而 $\Pr_1[\tau_0<\infty]\ge\Pr_1[\tau_0<\tau_N]=1-\frac1N\to1$（$N\to\infty$）；

- 期望命中时间为 $\infty$：若 $t_i=\mathbb E_i[\tau_0]<\infty$，首次步分析给出 $t_i=1+\frac12(t_{i-1}+t_{i+1})$，通解 $t_i=-i^2+Ci$ 当 $i\to\infty$ 趋于 $-\infty$，与 $t_i\ge0$ 矛盾。

可见**几乎必然命中不蕴含有限期望命中时间**；若将 $0$ 改为反射边界（$P(0,1)=1$）或考虑 $\mathbb Z$ 上对称随机游走，则 $\tau_0^+$ 与从 $1$ 到 $0$ 的 $\tau_0$ 仅差 $1$ 步，故状态 $0$ 几乎必然返回但 $\mathbb E_0[\tau_0^+]=\infty$，即**零常返**。

**例 3（优惠券收集，Coupon Collector）**：每步独立均匀得到 $n$ 种券之一，$T$ 为集齐全部所需步数。令 $X_t$ 为已收集的不同种类数，则 $(X_t)$ 是 Markov 链：从 $k$ 以概率 $\frac{n-k}{n}$ 到 $k+1$，否则原地。令 $T_k$ 为从 $k$ 种到 $k+1$ 种的步数，由 Markov 性 $T_0,\dots,T_{n-1}$ 独立且 $T_k\sim\mathrm{Geom}(\frac{n-k}{n})$，$\mathbb E[T_k]=\frac{n}{n-k}$，故

$$
\mathbb E[T]=\sum_{k=0}^{n-1}\frac{n}{n-k}=n\sum_{j=1}^{n}\frac1j=nH_n=n\ln n+O(n).
$$

尾部：$t$ 步后仍有某张券未出现的事件为 $A_t\ne\varnothing$（$A_t$ 为从未抽到的券集），每个券未出现概率 $(1-\frac1n)^t$，故 $\Pr[T>t]\le n(1-\frac1n)^t\le n\,e^{-t/n}$。取 $t=\lceil n\ln(n/\varepsilon)\rceil$ 得 $\Pr[T>t]\le\varepsilon$；此尾部估计将在超立方体混合时间中复用。

### 6.1.5 稳态分布的存在唯一性与 Kac 公式

**直觉**：稳态分布是「走一步后分布不变」的不动点，描述长期停留在各状态的时间比例。

- **稳态分布（stationary distribution）**：概率分布 $\pi$（行向量）若满足 $\pi P=\pi$，即 $\pi(y)=\sum_x\pi(x)P(x,y)\ (\forall y)$，则称为稳态分布。等价地，$X_0\sim\pi\Rightarrow X_t\sim\pi\ (\forall t)$。

> **易错**：首次命中 $\tau_x=\min\{t\ge0:X_t=x\}$ 允许 $t=0$（故 $X_0=x$ 时 $\tau_x=0$），而首次返回 $\tau_x^+=\min\{t\ge1:X_t=x\}$ 要求至少走一步。Kac 公式中的是 $\tau_x^+$ 而非 $\tau_x$（后者为 $0$），切勿混淆。

**定理（有限不可约链的稳态分布）**：设 $P$ 为有限状态空间 $\Omega$ 上的不可约转移矩阵，则：

1. 对每个 $x$，$m_x=\mathbb E_x[\tau_x^+]<\infty$；

2. 存在唯一稳态分布 $\pi$，且 $\pi(x)>0$；

3. **Kac 公式（Kac's formula）**：$\pi(x)=\dfrac{1}{\mathbb E_x[\tau_x^+]}=\dfrac1{m_x}$。

**核心证明思路（Key Proof Sketch）**：

1. **$m_x<\infty$**：固定 $x$。由有限性与不可约性，存在 $T,\delta>0$ 使 $\Pr_y[\tau_x^+\le T]\ge\delta$ 对一切 $y$ 成立。于是 $\Pr_x[\tau_x^+>kT]\le(1-\delta)^k\to0$，故 $m_x\le T/\delta<\infty$。

2. **存在性与 Kac 公式（游程访问次数构造法）**：固定 $x$，在首次返回前累计对各状态的访问次数，令

   $$
   \tilde\pi(y)=\mathbb E_x\Big[\sum_{t=0}^{\tau_x^+-1}\mathbf 1_{X_t=y}\Big]\qquad(y\in\Omega).
   $$

   - **总和有限**：$\sum_y\tilde\pi(y)=\mathbb E_x[\tau_x^+]=m_x<\infty$；且 $\tilde\pi(x)=\mathbb E_x[\mathbf 1_{X_0=x}]=1$（$1\le t\le\tau_x^+-1$ 时 $X_t\ne x$）。

   - **一步不变性 $\tilde\pi P=\tilde\pi$**：对任意 $y$，

     $$
     (\tilde\pi P)(y)=\sum_z\tilde\pi(z)P(z,y)=\mathbb E_x\Big[\sum_{t=0}^{\tau_x^+-1}P(X_t,y)\Big]=\mathbb E_x\Big[\sum_{t=1}^{\tau_x^+}\mathbf 1_{X_t=y}\Big].
     $$

     而和 $\sum_{t=1}^{\tau_x^+}\mathbf 1_{X_t=y}$ 与 $\sum_{t=0}^{\tau_x^+-1}\mathbf 1_{X_t=y}$ 只在端点 $t=\tau_x^+$（此处 $X_{\tau_x^+}=x$，贡献 $\mathbf 1_{y=x}$）与 $t=0$（此处 $X_0=x$，贡献 $\mathbf 1_{y=x}$）处有差，两者恰好相消，故 $(\tilde\pi P)(y)=\tilde\pi(y)$。

   - **归一化得 Kac 公式**：令 $\pi=\tilde\pi/m_x$，则 $\pi P=\pi$ 且 $\pi(x)=\tilde\pi(x)/m_x=1/m_x$。这一个构造同时给出**存在性**与 **Kac 公式**。

3. **存在性的另一证法（Cesàro 平均）**：任取 $p_0$，令 $\mu_T=\frac1T\sum_{t=0}^{T-1}p_0P^t$。单纯形列紧，取子列 $\mu_{T_k}\to\pi$；由 $\|\mu_TP-\mu_T\|_{\mathrm{TV}}=\frac1T\|p_0P^T-p_0\|_{\mathrm{TV}}\le\frac2T\to0$ 得 $\pi P=\pi$。

4. **Kac 公式的另一证法（对稳态分布直接求和）**：设 $\pi$ 为稳态分布，固定 $x$，令 $h(y)=\mathbb E_y[\tau_x]<\infty$，$h(x)=0$。对 $y\ne x$ 乘 $\pi(y)$ 求和：

   $$
   \sum_{y\ne x}\pi(y)h(y)=(1-\pi(x))+\sum_{y\ne x}\pi(y)\sum_zP(y,z)h(z)=(1-\pi(x))+\sum_z h(z)\big(\pi(z)-\pi(x)P(x,z)\big).
   $$

   左端等于 $\sum_z\pi(z)h(z)$（因 $h(x)=0$），两端相消得 $0=1-\pi(x)-\pi(x)\sum_zP(x,z)h(z)=1-\pi(x)m_x$，故 $\pi(x)=1/m_x$。这也直接给出严格正性 $\pi(x)>0$。

5. **唯一性（调和函数极值原理）**：先看右核。设 $v\in\mathbb R^\Omega$ 满足 $Pv=v$（即 $v(x)=\sum_yP(x,y)v(y)$，称为调和函数）。取 $x_0$ 使 $v(x_0)=\max_xv(x)$，则

   $$
   v(x_0)=\sum_yP(x_0,y)v(y)\le\sum_yP(x_0,y)v(x_0)=v(x_0),
   $$

   取等迫使对所有 $P(x_0,y)>0$ 的 $y$ 都有 $v(y)=v(x_0)$。由不可约性，最大值点沿所有出边把该值传递给每个状态，故 $v$ 为常值：$\ker(P-I)=\mathrm{span}\{\mathbf 1\}$，$\dim\ker(P-I)=1$。于是 $\mathrm{rank}(P-I)=|\Omega|-1$；又 $\mathrm{rank}(P^\top-I)=\mathrm{rank}(P-I)$（行秩等于列秩），故 $\dim\ker(P^\top-I)=1$。若 $\pi,\pi'$ 均为稳态分布，则 $h=\pi-\pi'$ 满足 $hP=h$，即 $h^\top\in\ker(P^\top-I)$。因 $\pi^\top\in\ker(P^\top-I)$ 且该核为一维，故 $h=c\pi$；又 $0=\sum_xh(x)=c$，得 $h=0$，即 $\pi=\pi'$，唯一性得证。

**注**：有限链的稳态分布唯一当且仅当恰有一个闭互通类。可约时，每个闭互通类上有唯一稳态分布，整条链的稳态分布是各闭类稳态分布的凸组合；闭类多于一个时这族稳态分布不唯一。

### 6.1.6 时间反演链与细致平衡

**直觉**：把处于稳态的链「倒放电影」仍得 Markov 链，即时间反演链；若正放倒放不可区分，则链可逆。

**定义（时间反演链）**：设 $P$ 不可约、稳态分布为 $\pi$（$\pi(x)>0$）。令 $P^*(x,y)=\dfrac{\pi(y)P(y,x)}{\pi(x)}$。则行和 $\sum_yP^*(x,y)=\frac{1}{\pi(x)}\sum_y\pi(y)P(y,x)=1$，且 $\sum_x\pi(x)P^*(x,y)=\sum_x\pi(y)P(y,x)=\pi(y)$，故 $P^*$ 是转移矩阵并以 $\pi$ 为稳态分布。在稳态下 $\Pr[X_t=y\mid X_{t+1}=x]=\frac{\pi(y)P(y,x)}{\pi(x)}=P^*(x,y)$，所以 $P^*$ 是逆向链 $(X_{-t})$ 的转移矩阵；且 $(P^*)^*=P$。

**定义（可逆链与细致平衡）**：若 $P^*=P$，即 $\pi(x)P(x,y)=\pi(y)P(y,x)\ (\forall x,y)$，则称 $P$ 关于 $\pi$ 满足细致平衡（Detailed Balance），$P$ 为可逆马尔可夫链。反之，若概率分布 $\pi$ 使 $P$ 满足细致平衡，则 $\sum_x\pi(x)P(x,y)=\sum_x\pi(y)P(y,x)=\pi(y)\sum_xP(y,x)=\pi(y)$，故 $\pi$ 是稳态分布。

> **关键区别**：稳态分布 $\pi P=\pi$ 是「全局平衡」（每列总流入等于总流出），较弱；细致平衡 $\pi(x)P(x,y)=\pi(y)P(y,x)$ 是「逐对平衡」，更强。细致平衡 + 归一化必推出稳态，但反之不成立（有环流时失败，见下方反例）。

**生灭链**：设链不可约（每条相邻边上 $p_j,q_{j+1}>0$），状态空间 $\{0,1,\dots,N\}$（或 $\mathbb Z_{\ge0}$），只发生相邻转移 $P(i,i+1)=p_i$、$P(i,i-1)=q_i$。细致平衡要求 $\pi(i)p_i=\pi(i+1)q_{i+1}$，故 $\pi(i)=\pi(0)\prod_{j=0}^{i-1}\frac{p_j}{q_{j+1}}$，再由归一化 $\sum_i\pi(i)=1$ 确定 $\pi(0)$（级数发散时无稳态分布）。生灭链状态图是一条路径（树），无环流，故存在稳态分布时自动满足细致平衡。小例：$P(0,1)=1$，$P(1,0)=P(1,2)=\frac12$，$P(2,1)=1$，细致平衡给出 $\pi=(\frac14,\frac12,\frac14)$。

**反例（不可逆）**：有向三角形 $0\to1\to2\to0$ 各以概率 $1$ 转移。均匀分布 $\pi=(\frac13,\frac13,\frac13)$ 是稳态分布，但 $\pi(0)P(0,1)=\frac13\ne0=\pi(1)P(1,0)$；其时间反演链是反向三角形。

| 性质 | 稳态分布 $\pi P=\pi$ | 细致平衡 $\pi(x)P(x,y)=\pi(y)P(y,x)$ |
|---|---|---|
| 强度 | 全局平衡，较弱 | 逐对平衡，较强 |
| 是否必有 | 有限不可约链必有且唯一 | 不一定（有环流时不成立） |
| 推出关系 | — | 结合归一化直接推出 $\pi P=\pi$ |
| 时间反演 | $P^*$ 的稳态分布仍为 $\pi$ | $P^*=P$ |

---

## 6.2 收敛性、MCMC 与混合时间

| **核心结论** |
| :--- |
| 有限不可约非周期链的 $P^t$ 以指数速度收敛到稳态分布 $\pi$（Doeblin 压缩与谱/Jordan 两种视角）；MCMC 通过细致平衡构造以目标 $\pi$ 为稳态的链，混合时间由耦合或谱隙控制。 |

### 6.2.1 周期性与遍历收敛定理

**定义（周期与非周期）**：状态 $x$ 的周期为 $d(x)=\gcd\{t\ge1:P^t(x,x)>0\}$，$d(x)=1$ 时称 $x$ 非周期（aperiodic）。不可约链中所有状态周期相同（可由互通路径拼出闭游走）。例子：偶环 $C_{2k}$ 上的简单随机游走周期为 $2$；奇环 $C_{2k+1}$ 上既有长度 $2$ 的往返又有长度 $2k+1$ 的绕圈，周期为 $1$；有自环（$P(x,x)>0$）的状态周期为 $1$。等价刻画：有限不可约链非周期 $\iff$ 存在 $t_0$ 使一切 $t\ge t_0$ 与一切 $x,y$ 有 $P^t(x,y)>0$（$P$ 本原）。

**定理（遍历收敛定理）**：设 $P$ 为有限状态空间上的不可约、非周期转移矩阵，稳态分布为 $\pi$。则对一切 $x,y$ 有 $\lim_{t\to\infty}P^t(x,y)=\pi(y)$（即 $P^t(x,\cdot)\to\pi$ in TV），且收敛是指数速度：存在 $C>0$、$\rho\in(0,1)$ 使 $\max_{x,y}\lvert P^t(x,y)-\pi(y)\rvert\le C\rho^t$。

**核心证明思路（Key Proof Sketch）**：

**路线一：谱 / Jordan 视角**

1. 视 $P$ 为 $\mathbb C^{|\Omega|}$ 上的线性算子，特征值在单位圆盘内；不可约性给出特征值 $1$ 的几何重数为 $1$（右特征向量 $\mathbf 1$，左特征向量 $\pi$）。

2. 若特征值 $\lambda$ 满足 $|\lambda|=1$，取特征向量 $v$ 及模长最大的坐标，由 $|(Pv)(x)|\le\sum_yP(x,y)|v(y)|$ 可推出沿每条有向边（$P(x,y)>0$）模长不变。复三角不等式取等还迫使 $v(y)=\lambda v(x)$ 对一切 $P(x,y)>0$ 成立；沿任意长为 $t$ 的闭游走（返回长度）累乘得 $\lambda^t=1$，故 $\lambda^d=1$（$d$ 为周期）。非周期性排除 $d\ge2$ 的纯相位振荡，故除 $\lambda=1$ 外所有特征值满足 $|\lambda|<1$。

3. 由 $\|P^t\|_\infty=1$ 可排除单位圆上的非平凡 Jordan 块（特征值 $1$ 半单）。对每个剩余块 $J_\lambda=\lambda I+N$（阶 $m$），$J_\lambda^t=\sum_{j=0}^{\min(t,m-1)}\binom tj\lambda^{t-j}N^j$，而零特征值块在 $t\ge m$ 时消失。于是 $P^t=\mathbf 1\pi+\sum_{\lambda\ne1}\sum_j t^j\lambda^t R_{\lambda,j}$，其中 $t^j|\lambda|^t\to0$，故按几何速度趋于 $0$。

**路线二：纯概率 Doeblin 压缩（minorization）证明**

1. **一致正下界**：由不可约性与非周期性（6.2.1 开头的本原性等价刻画），存在 $N$ 使 $P^N(x,y)>0$ 对一切 $x,y$ 成立；令 $c=\min_{x,y}P^N(x,y)>0$。

2. **Minorization 分解**：对任意 $x$ 与 $y$，$c\pi(y)\le c\le P^N(x,y)$（因 $\pi(y)\le1$），且 $\sum_y(P^N(x,y)-c\pi(y))=1-c$，故 $P^N(x,\cdot)\ge c\,\pi(\cdot)$。把剩余质量归一化为 $\nu_x$：

   $$
   P^N(x,\cdot)=c\,\pi+(1-c)\,\nu_x,\qquad \nu_x(y)=\frac{P^N(x,y)-c\pi(y)}{1-c}.
   $$

   （$|\Omega|\ge2$ 时由行和为 $1$ 必有 $c<1$；$|\Omega|=1$ 时链平凡。）

3. **每 $N$ 步压缩 TV 距离**：对任意分布 $\mu$，

   $$
   \mu P^N=c\pi+(1-c)\nu,\qquad \nu=\sum_x\mu(x)\nu_x,
   $$

   于是

   $$
   \mathrm{TV}(\mu P^N,\pi)=\mathrm{TV}\big(c\pi+(1-c)\nu,\ c\pi+(1-c)\pi\big)=(1-c)\,\mathrm{TV}(\nu,\pi)\le1-c.
   $$

   更一般地，对任意两分布 $\mu,\mu'$，由 $\nu-\nu'=\sum_x(\mu(x)-\mu'(x))\nu_x$ 与三角不等式 $\|\nu-\nu'\|_1\le\sum_x|\mu(x)-\mu'(x)|\,\|\nu_x\|_1=2\mathrm{TV}(\mu,\mu')$ 得

   $$
   \mathrm{TV}(\mu P^N,\mu' P^N)=(1-c)\,\mathrm{TV}(\nu,\nu')\le(1-c)\,\mathrm{TV}(\mu,\mu'),
   $$

   即 $P^N$ 在 TV 距离下是压缩因子 $1-c$ 的压缩映射。

4. **迭代得指数收敛**：取 $\mu'=\pi$（$\pi P^N=\pi$），反复用压缩不等式得

   $$
   \mathrm{TV}\big(P^{kN}(x,\cdot),\pi\big)\le(1-c)^k\,\mathrm{TV}\big(P^0(x,\cdot),\pi\big)\le(1-c)^k,\qquad \forall x\in\Omega,
   $$

   故 $\max_x\mathrm{TV}(P^t(x,\cdot),\pi)\le(1-c)^{\lfloor t/N\rfloor}\to0$ 指数收敛（$\rho=(1-c)^{1/N}<1$）。又 $|P^t(x,y)-\pi(y)|\le\mathrm{TV}(P^t(x,\cdot),\pi)$，故逐点差也以几何速度趋于 $0$。

> **易错**：Doeblin 压缩中 $c=\min_{x,y}P^N(x,y)$ 依赖「一致正下界」的存在性，这只对有限不可约非周期链成立；可约链或周期链（如 $C_{2k}$）不存在这样的 $N$，故上述严格正性论证失效。要注意这只说明该论证失效，并非可约链不能压缩到唯一稳态：例如 $P=\begin{pmatrix}1&0\\1&0\end{pmatrix}$ 一步就把任意分布压到 $\delta_1$。另外压缩因子是每 $N$ 步乘 $1-c$，收敛速率是 $(1-c)^{t/N}$，不要误写成 $(1-c)^t$。路线一与路线二各司其职：谱/Jordan 视角给出精确的渐近结构，Doeblin 视角给出不依赖特征值、可定量估计（甚至可推广到无穷状态空间和一般遍历系数）的显式指数界。

**惰性化（Lazy Markov Chain）**：令 $P_{\mathrm{lazy}}=\frac12(I+P)$，即每步以概率 $\frac12$ 原地不动、以概率 $\frac12$ 按 $P$ 转移。(1) 自动非周期：$P_{\mathrm{lazy}}(x,x)\ge\frac12>0$；(2) 保持不可约性、稳态分布与可逆性：$\pi P_{\mathrm{lazy}}=\frac12\pi+\frac12\pi P=\pi$；(3) 谱映射：$\lambda$ 是 $P$ 的特征值 $\Rightarrow\frac{1+\lambda}{2}$ 是 $P_{\mathrm{lazy}}$ 的特征值，且 $\big|\frac{1+\lambda}{2}\big|\le1$，等号仅当 $\lambda=1$，故周期链的 $|\lambda|=1,\lambda\ne1$ 被压到模长 $<1$；(4) 二项式展开：$I$ 与 $P$ 交换，故 $P_{\mathrm{lazy}}^t=2^{-t}\sum_{k=0}^{t}\binom tkP^k$，即惰性链等价于「随机时刻 $K\sim\mathrm{Bin}(t,\frac12)$ 的 $P^K$」。

### 6.2.2 MCMC 与 Metropolis–Hastings

**设定**：给定有限状态空间 $\Omega$ 上的目标分布 $\pi$（可能只知道 $\pi(x)\propto w(x)$，配分函数难算），构造以 $\pi$ 为稳态分布的 Markov 链并运行足够久来近似采样，即马尔可夫链蒙特卡洛（MCMC）。

**Metropolis–Hastings 构造**：限制在 $\operatorname{supp}\pi$ 上；选易采样的提议核 $Q(x,y)$，仅当 $Q(x,y)>0$ 时计算比值，$Q(x,y)=0$ 时令 $P(x,y)=0$。对 $x\ne y$ 定义接受概率与转移矩阵

$$
\alpha(x,y)=\min\left\{1,\ \frac{\pi(y)\,Q(y,x)}{\pi(x)\,Q(x,y)}\right\},\qquad P(x,y)=Q(x,y)\alpha(x,y)\ (y\ne x),\quad P(x,x)=1-\sum_{y\ne x}P(x,y)
$$

（被拒绝时原地不动；比值中 $\pi$ 的归一化常数自动约掉）。**对称提议核特例**：$Q(x,y)=Q(y,x)$ 时 $\alpha(x,y)=\min\big\{1,\frac{\pi(y)}{\pi(x)}\big\}$：新状态概率更高则必接受，更低则以 $\pi(y)/\pi(x)$ 接受。

**细致平衡验证**：对 $x\ne y$，

$$
\pi(x)P(x,y)=\pi(x)Q(x,y)\min\left\{1,\frac{\pi(y)Q(y,x)}{\pi(x)Q(x,y)}\right\}=\min\{\pi(x)Q(x,y),\ \pi(y)Q(y,x)\},
$$

右端关于 $x,y$ 对称，故等于 $\pi(y)P(y,x)$；$x=y$ 平凡。于是 $\pi$ 是稳态分布；若原 MH 链 $P$ 不可约，则取惰性版本 $\frac12(I+P)$ 保证非周期，此时 $P^t(x,\cdot)\to\pi$。

**应用 1：图中独立集采样**。$G=(V,E)$，$\mathcal I(G)$ 为所有独立集，目标硬核分布 $\pi(I)\propto\lambda^{|I|}$（设 $\lambda>0$；$\lambda=1$ 即均匀）。提议：均匀选顶点 $v$，令 $I'=I\triangle\{v\}$；若 $I'$ 非独立集则拒绝。MH 接受概率：加入顶点时 $\min(1,\lambda)$，删去时 $\min(1,1/\lambda)$；$\lambda=1$ 时每个合法翻转概率为 $1/|V|$、保持不动的概率为 $1-\deg_{\mathcal I}(I)/|V|$，并非 $\mathcal I(G)$（独立集邻接图）上的简单随机游走。链关于 $\pi$ 可逆；因 $\lambda>0$，任意独立集可逐个删点到达 $\varnothing$ 再逐个加点，故不可约。

**应用 2：二元配置采样**。$\Omega=\{0,1\}^n$，目标 $\pi(x)\propto w(x)$。提议核：均匀选坐标 $i$ 翻转（$Q(x,x\oplus e_i)=\frac1n$，对称），接受概率 $\min(1,\pi(x\oplus e_i)/\pi(x))$；若 $\pi(x)\propto\prod_iw_i(x_i)$ 为乘积分布，则比率只依赖 $i$ 与 $x_i$。与之相关的热浴（Gibbs）更新是：选坐标 $i$ 后按条件分布 $\pi(x_i\mid x_{-i})$ 重抽 $x_i$；对乘积分布，条件分布正比于 $w_i(x_i)$，与 $x_i$ 的旧值无关；当各 $w_i$ 均匀时即独立均匀重抽第 $i$ 位，等价于超立方体上的惰性随机游走（见 6.2.4）。

### 6.2.3 混合时间与耦合方法

**全变差距离**：$\|p-q\|_{\mathrm{TV}}=\frac12\sum_x|p(x)-q(x)|=\max_{A\subseteq\Omega}(p(A)-q(A))$，刻画区分 $p,q$ 两个样本的最优优势。

**定义（混合时间）**：设链定义在有限状态空间上、不可约、非周期，稳态分布为 $\pi$，$0<\varepsilon<1$，则

$$
t_{\mathrm{mix}}(\varepsilon)=\min\left\{t\ge0:\ \max_{x\in\Omega}\mathrm{TV}\big(P^t(x,\cdot),\pi\big)\le\varepsilon\right\}.
$$

它关于 $\varepsilon$ 单调不增；常取 $\varepsilon=\frac14$（或任何常数 $\varepsilon<\frac12$）代表混合时间。

**定义（双边距离 $\bar d$）**：对 $t\ge0$，记单边距离 $d(t)=\max_x\mathrm{TV}\big(P^t(x,\cdot),\pi\big)$，双边距离

$$
\bar d(t)=\max_{x,y\in\Omega}\mathrm{TV}\big(P^t(x,\cdot),P^t(y,\cdot)\big).
$$

由三角不等式，$\bar d(t)\le d(t)+d(t)=2d(t)$；另一方面，由平稳性 $\pi=\sum_y\pi(y)P^t(y,\cdot)$ 及 TV 距离的凸性，

$$
\mathrm{TV}\big(P^t(x,\cdot),\pi\big)=\mathrm{TV}\Big(P^t(x,\cdot),\sum_y\pi(y)P^t(y,\cdot)\Big)\le\sum_y\pi(y)\,\mathrm{TV}\big(P^t(x,\cdot),P^t(y,\cdot)\big)\le\bar d(t).
$$

故 $d(t)\le\bar d(t)\le2d(t)$。记以 $\bar d$ 定义的混合时间为 $\bar t_{\mathrm{mix}}(\varepsilon)$，则 $t_{\mathrm{mix}}(\varepsilon)\le\bar t_{\mathrm{mix}}(\varepsilon)\le t_{\mathrm{mix}}(\varepsilon/2)$；又 $\bar d$ 次可乘 $\bar d(s+t)\le\bar d(s)\bar d(t)$ 给出 $\bar d(2t)\le\bar d(t)^2$，故对 $\varepsilon<1$，若 $d(t)\le\varepsilon/2$ 则 $\bar d(2t)\le\bar d(t)^2\le(2d(t))^2\le\varepsilon^2\le\varepsilon$，从而 $\bar t_{\mathrm{mix}}(\varepsilon)\le2t_{\mathrm{mix}}(\varepsilon/2)$（单双边混合时间至多差因子 $2$）。耦合不等式天然控制的是 $\bar d(t)$。

**耦合定义**：分布 $\mu,\nu$ 的耦合是边缘分别为 $\mu,\nu$ 的联合分布；两条 Markov 链的耦合是联合过程，使每个边缘过程都按 $P$ 转移。

**基本耦合不等式**：对 $(\mu,\nu)$ 的任何耦合 $(X,Y)$，$\mathrm{TV}(\mu,\nu)\le\Pr[X\ne Y]$。证明：对任意 $A$，$\mu(A)-\nu(A)=\mathbb E[\mathbf 1_{X\in A}-\mathbf 1_{Y\in A}]\le\Pr[X\ne Y]$，取最大即得。

**Markov 链耦合不等式**：设 $(X_t,Y_t)$ 是两条按 $P$ 转移的链的合并型耦合（一旦 $X_t=Y_t$ 此后用相同随机性永远相等），$\tau_{\mathrm{couple}}=\min\{t:X_t=Y_t\}$，则

$$
\mathrm{TV}\big(P^t(x,\cdot),P^t(y,\cdot)\big)\le\Pr_{(x,y)}[\tau_{\mathrm{couple}}>t].
$$

证明：因 $\{\tau_{\mathrm{couple}}\le t\}$ 时 $X_t=Y_t$，由基本不等式 $P^t(x,A)-P^t(y,A)=\mathbb E[\mathbf 1_{X_t\in A}-\mathbf 1_{Y_t\in A}]\le\Pr[X_t\ne Y_t]=\Pr[\tau_{\mathrm{couple}}>t]$。若取 $Y_0\sim\pi$（则 $Y_t\sim\pi$），得 $\max_x\mathrm{TV}(P^t(x,\cdot),\pi)\le\max_{x,y}\Pr_{(x,y)}[\tau_{\mathrm{couple}}>t]$。因此可用 $\Pr[\tau_{\mathrm{couple}}>t]$ 控制混合时间：如 $\max_{x,y}\mathbb E_{(x,y)}[\tau_{\mathrm{couple}}]\le T$ 时，Markov 不等式给 $t_{\mathrm{mix}}(\varepsilon)\le T/\varepsilon$。

### 6.2.4 两个经典耦合分析

**（1）环图 $\mathbb Z_n$ 上的惰性随机游走：$O(n^2)$**：链为 $X_{t+1}=X_t+\xi_t\pmod n$，$\Pr[\xi_t=0]=\frac12$，$\Pr[\xi_t=\pm1]=\frac14$，稳态分布为均匀分布 $u$。

- **耦合**：从任意 $x,y$ 出发，记 $d=(x-y)\bmod n\in\{0,\dots,n-1\}$。在首次相遇之前，每步只抛公平硬币决定哪条链移动：被选中的链 $\pm1$（各 $\frac12$），另一条不动——每条边缘链都以概率 $\frac12$ 不动、$\frac14$ 各以 $\pm1$ 移动，恰为惰性随机游走；一旦两链首次相遇，此后每步给两条链施加**相同的**惰性游走增量，使其永远相等（合并型耦合）。

- **差值链**：相遇前 $D_t=X_t-Y_t\pmod n$ 每步以各 $\frac12$ 走 $\pm1$，是从 $d$ 出发命中 $0$ 的对称随机游走；命中 $0$ 等价于路径 $\{0,\dots,n\}$ 上从 $d$ 出发、两端 $0,n$（同一点）吸收的公平赌徒破产。由例 1 的 $e_i=i(N-i)$，

$$
\mathbb E_d[\tau_0]=d(n-d)\le\frac{n^2}{4}\quad\Longrightarrow\quad t_{\mathrm{mix}}(\varepsilon)\le\frac{n^2}{4\varepsilon}=O\!\left(\frac{n^2}{\varepsilon}\right).
$$

常数 $\varepsilon$ 时混合时间 $O(n^2)$；7.4 节将看到非惰性 $C_n$ 的谱隙 $1-\cos\frac{2\pi}{n}\approx\frac{2\pi^2}{n^2}$，惰性版本为 $\frac12(1-\cos\frac{2\pi}{n})\sim\frac{\pi^2}{n^2}$，与之吻合。

**（2）超立方体 $\{0,1\}^n$ 上的惰性随机游走：$O(n\log n)$**：

- **等价描述**：每步独立均匀选 $I_t\in[n]$ 与 $B_t\in\{0,1\}$，把第 $I_t$ 位设为 $B_t$。验证：新旧第 $I_t$ 位以概率 $\frac12$ 相同、$\frac12$ 翻转，故 $P(x,x)=\frac12$、$P(x,x\oplus e_i)=\frac{1}{2n}$，正是「以概率 $\frac12$ 惰性、以概率 $\frac12$ 均匀翻转一位」；稳态分布为均匀分布（对称且每步只在 $n+1$ 个位置间转移）。这也正是按 $I_t$ 的 Gibbs 热浴更新。

- **耦合**：两条链每步使用**相同的** $(I_t,B_t)$，把两条链第 $I_t$ 位同时置为同一 $B_t$。一旦坐标 $i$ 被选中过，两条链在该坐标上永远相等，故 $\tau_{\mathrm{couple}}\le T_{\mathrm{cc}}:=\min\{t:\{I_1,\dots,I_t\}=[n]\}$，$T_{\mathrm{cc}}$ 正是 $n$ 种优惠券的收集时间（每步抽到 $I_t\in[n]$）。

- **估计**：由例 3，$\mathbb E[T_{\mathrm{cc}}]=nH_n=O(n\log n)$，且 $\Pr[T_{\mathrm{cc}}>t]\le n(1-\frac1n)^t\le ne^{-t/n}$。取 $t=\lceil n\ln\frac n\varepsilon\rceil$ 得

$$
t_{\mathrm{mix}}(\varepsilon)\le\left\lceil n\ln\frac{n}{\varepsilon}\right\rceil\le n\ln\frac{n}{\varepsilon}+1=O\!\left(n\log\frac{n}{\varepsilon}\right).
$$

对比：环图 $\Theta(n^2)$，超立方体仅 $\Theta(n\log n)$。7.4 节将用惰性超立方体的 Cayley 图谱隙 $\frac1n$（非惰性单侧谱隙为 $\frac2n$）给出谱解释。

---

## 6.3 有限 Abel 群上的离散傅里叶变换（DFT）

设 $G$ 为有限 Abel 群（加法记号，单位元 $0$，$|G|=n$），典型例子为循环群 $\mathbb Z_n$ 与布尔立方体 $\mathbb Z_2^n=\{0,1\}^n$（运算为逐位异或 $\oplus$）。

| **核心结论** |
| :--- |
| 有限 Abel 群 $G$ 恰有 $\lvert G\rvert$ 个特征，构成 $\mathbb C^G$ 的标准正交基；Fourier 变换把卷积化为逐点乘法、把固定平移化为相位旋转、把独立随机平移化为卷积，从而用频谱控制全变差距离。 |

### 6.3.1 特征与对偶群

**直觉**：特征是加法群到复数乘法群的「谐波」；$\mathbb Z_n$ 上它们是 $e^{2\pi ikx/n}$，$\mathbb Z_2^n$ 上是取值 $\pm1$ 的 Walsh 函数。

- **特征（character）**：函数 $\chi:G\to\mathbb C^\times$ 若满足 $\chi(x+y)=\chi(x)\chi(y)\ (\forall x,y\in G)$，则称为 $G$ 的特征；恒等特征 $\chi\equiv1$ 称为平凡特征，记作 $\mathbf 1$。基本性质：$\chi(0)=1$；$\chi(-x)=\chi(x)^{-1}=\overline{\chi(x)}$；由 $|G|x=0$ 得 $\chi(x)^{|G|}=1$，故 $\lvert\chi(x)\rvert=1$，取值于 $|G|$ 次单位根；特征逐点相乘、逐点共轭仍为特征。

- **对偶群（dual group）**：记 $\widehat G=\{\chi:G\to\mathbb C^\times\text{ 特征}\}$，在逐点乘法下构成 Abel 群，称为 $G$ 的对偶群。**事实**：$\lvert\widehat G\rvert=\lvert G\rvert$ 且 $\widehat G\cong G$（同构不典范）；典范同构为二次对偶 $\widehat{\widehat G}\cong G$，$x\mapsto[\chi\mapsto\chi(x)]$。

- **$|\widehat G|=|G|$ 的显式构造（由有限 Abel 群结构定理）**：$G\cong\prod_{j=1}^r\mathbb Z_{n_j}$，取生成元 $e_j$ 与 $\omega_{n_j}=e^{2\pi i/n_j}$，对 $a=(a_1,\dots,a_r)\in\prod_j\mathbb Z_{n_j}$ 定义

  $$
  \chi_a(x)=\prod_{j=1}^r\omega_{n_j}^{a_jx_j}\quad\Big(x=\sum_jx_je_j\Big).
  $$

  每个 $a$ 给一个特征，且不同 $a$ 给出不同特征（在 $e_j$ 上取值不同），反过来任一特征由其在生成元上的取值 $\chi(e_j)=\omega_{n_j}^{a_j}$ 唯一决定，故 $|\widehat G|=\prod_jn_j=|G|$。

- **例子**：$G=\mathbb Z_n$：记 $\omega=e^{2\pi i/n}$，全部 $n$ 个特征为 $\chi_k(x)=\omega^{kx}$（$k=0,\dots,n-1$）；$G=\mathbb Z_2^n$：对每个 $S\subseteq[n]$ 定义 $\chi_S(x)=\prod_{i\in S}(-1)^{x_i}=(-1)^{\sum_{i\in S}x_i}$，共 $2^n$ 个，$\chi_S\chi_T=\chi_{S\triangle T}$；直积 $G\times H$ 的特征恰为 $\chi(x,y)=\chi_1(x)\chi_2(y)$。

### 6.3.2 内积、正交性与 Fourier 展开

**两种归一化约定**：$\mathbb C^G$ 上有两种自洽的内积约定，**切不可混用**：

| 项目 | 约定 A：求和型（未归一化） | 约定 B：期望型（概率归一化） |
|---|---|---|
| 内积 | $\displaystyle\langle f,g\rangle_{\mathrm{sum}}=\sum_{x\in G}f(x)\overline{g(x)}$ | $\displaystyle\langle f,g\rangle=\mathbb E_{x\sim U(G)}[f(x)\overline{g(x)}]=\frac1{\lvert G\rvert}\sum_{x}f(x)\overline{g(x)}$ |
| Fourier 系数 | $\displaystyle\widehat f_{\mathrm A}(\chi)=\sum_{x}f(x)\overline{\chi(x)}$ | $\displaystyle\widehat f_{\mathrm B}(\chi)=\langle f,\chi\rangle=\mathbb E_x[f(x)\overline{\chi(x)}]$ |
| 关系 | $\widehat f_{\mathrm A}=\lvert G\rvert\,\widehat f_{\mathrm B}$ | — |
| 特征正交性 | $\langle\chi,\psi\rangle_{\mathrm{sum}}=\lvert G\rvert\delta_{\chi,\psi}$ | $\langle\chi,\psi\rangle=\delta_{\chi,\psi}$（标准正交基） |
| 反演公式 | $f(x)=\frac1{\lvert G\rvert}\sum_{\chi}\widehat f_{\mathrm A}(\chi)\chi(x)$ | $f(x)=\sum_{\chi}\widehat f_{\mathrm B}(\chi)\chi(x)$ |
| Plancherel / Parseval | $\sum_xf\overline g=\frac1{\lvert G\rvert}\sum_\chi\widehat f_{\mathrm A}\overline{\widehat g_{\mathrm A}}$；$f=g$ 时 $\sum_x\lvert f\rvert^2=\frac1{\lvert G\rvert}\sum_\chi\lvert\widehat f_{\mathrm A}\rvert^2$ | $\mathbb E_x[f\overline g]=\sum_\chi\widehat f_{\mathrm B}\overline{\widehat g_{\mathrm B}}$；$f=g$ 时 $\mathbb E_x\lvert f\rvert^2=\sum_\chi\lvert\widehat f_{\mathrm B}\rvert^2$ |
| 卷积 | $(f*g)(x)=\sum_{y}f(y)g(x-y)$ | $(f*g)(x)=\mathbb E_y[f(y)g(x-y)]$ |
| 卷积定理 | $\widehat{f*g}_{\mathrm A}=\widehat f_{\mathrm A}\,\widehat g_{\mathrm A}$ | $\widehat{f*g}_{\mathrm B}=\widehat f_{\mathrm B}\,\widehat g_{\mathrm B}$ |
| 两次 Fourier | $\widehat{\widehat f_{\mathrm A}}(x)=\lvert G\rvert\,f(-x)$ | $\widehat{\widehat f_{\mathrm B}}(x)=\frac1{\lvert G\rvert}\,f(-x)$ |
| 典型用途 | 概率分布（$\widehat P(\mathbf 1)=1$） | 布尔函数分析（$\lvert G\rvert=2^n$ 时即 6.4 节约定） |

其中 $\widehat{\widehat f}$ 指把 $\widehat f$ 视为 $\widehat G$ 上的函数再做 Fourier 变换，并经 $\widehat{\widehat G}\cong G$ 写回 $G$；系数中用 $\overline{\chi(x)}$ 共轭是必要的。$G=\mathbb Z_2^n$ 时 $-x=x$ 且特征实值，故实函数的 $\widehat f$ 为实数，约定 A 下两次变换即乘 $|G|=2^n$。

> **易错**：切勿混用两套归一化。若混用未归一卷积 $(f*g)(x)=\sum_y f(y)g(x-y)$（约定 A）与期望型系数 $\widehat f=\frac1{|G|}\sum_x f\,\overline\chi$（约定 B），卷积定理会多出因子 $\widehat{f*g}=|G|\,\widehat f\,\widehat g$。坚持「系数、卷积、内积、Parseval 用同一约定」，即有干净的 $\widehat{f*g}=\widehat f\,\widehat g$。

**正交性引理**：对 $\chi,\psi\in\widehat G$，$\mathbb E_{x\sim U(G)}[\chi(x)\overline{\psi(x)}]=\delta_{\chi,\psi}$。**核心证明思路**：$\chi\overline\psi=\chi\psi^{-1}$ 仍是特征，平凡当且仅当 $\chi=\psi$。若 $\chi$ 非平凡，取 $a$ 使 $\chi(a)\ne1$；因 $x\mapsto x+a$ 是双射，$\mathbb E_x[\chi(x)]=\mathbb E_x[\chi(x+a)]=\chi(a)\mathbb E_x[\chi(x)]$，故 $(1-\chi(a))\mathbb E_x[\chi(x)]=0$，即均值为 $0$；平凡特征均值为 $1$。于是 $\widehat G$ 的 $|G|$ 个特征在 $\mathbb C^G$ 中构成标准正交基（约定 B），每个 $f:G\to\mathbb C$ 有唯一展开 $f=\sum_{\chi}\widehat f_{\mathrm B}(\chi)\chi$，且 Parseval/Plancherel 成立。

**期望、方差、协方差的频域表达**（约定 B，$x$ 均匀，实值 $f,g$）：

$$
\mathbb E_x[f]=\widehat f_{\mathrm B}(\mathbf 1),\qquad
\mathrm{Var}_x(f)=\sum_{\chi\ne\mathbf 1}\lvert\widehat f_{\mathrm B}(\chi)\rvert^2,\qquad
\mathrm{Cov}_x(f,g)=\sum_{\chi\ne\mathbf 1}\widehat f_{\mathrm B}(\chi)\overline{\widehat g_{\mathrm B}(\chi)}.
$$

即均值是零频系数；正交分解后不同频率互不相关，方差是按频率的能量谱。约定 A 下均值右端乘以 $\frac1{|G|}$，方差与协方差右端乘以 $\frac1{|G|^2}$。

### 6.3.3 卷积定理与两次 Fourier 变换

**卷积**：约定 A 下 $(f*g)(x)=\sum_yf(y)g(x-y)$；约定 B 下为期望 $\mathbb E_y[f(y)g(x-y)]$。**定理（卷积定理）**：$\widehat{f*g}(\chi)=\widehat f(\chi)\widehat g(\chi)$（两约定形式相同），即 Fourier 变换把卷积变成逐点乘法。

**核心证明思路（约定 A）**：令 $z=x-y$，

$$
\widehat{f*g}(\chi)=\sum_{x}\sum_yf(y)g(x-y)\overline{\chi(x)}=\sum_yf(y)\overline{\chi(y)}\sum_zg(z)\overline{\chi(z)}=\widehat f(\chi)\widehat g(\chi),
$$

其中用了 $\chi(x)=\chi(y)\chi(z)$ 与 $|\chi(y)|=1$。推论：$\delta_0$ 是卷积单位元；$f*g=g*f$，结合律成立；在约定 A 下 $\chi*g=\widehat g(\chi)\chi$（特征被卷积算子乘以特征值）。

**两次连续 Fourier 变换**：$\widehat{\widehat f}(x)=|G|\,f(-x)$（约定 A）或 $\frac1{|G|}f(-x)$（约定 B）。约定 B 的证明：在 $\widehat{\widehat G}\cong G$ 下 $\widehat{\widehat f}_{\mathrm B}(x)=\mathbb E_{\chi}[\widehat f_{\mathrm B}(\chi)\overline{\chi(x)}]=\mathbb E_y[f(y)\,\mathbb E_\chi[\overline{\chi(x+y)}]]=\mathbb E_y[f(y)\mathbf 1_{y=-x}]=\frac1{|G|}f(-x)$，倒数第二步用了 $\mathbb E_\chi[\chi(z)]=\mathbf 1_{z=0}$。$\mathbb Z_n$（约定 A）上即 $\widehat f(k)=\sum_xf(x)\omega^{-kx}\Rightarrow\widehat{\widehat f}(j)=nf(-j\bmod n)$。

### 6.3.4 概率分布的 Fourier 变换

本节对概率分布 $P$ 使用**约定 A（求和型）**，使 $\widehat P(\mathbf 1)=1$：

$$
\widehat P(\chi)=\sum_{x\in G}P(x)\overline{\chi(x)}=\mathbb E_{X\sim P}[\chi(-X)],\qquad
P(x)=\frac1{|G|}\sum_{\chi\in\widehat G}\widehat P(\chi)\,\chi(x).
$$

性质：$\widehat P(\mathbf 1)=1$，$|\widehat P(\chi)|\le1$；对 $\mathbb Z_2^n$ 的实特征，$\widehat P(S)=\mathbb E_P[\chi_S(X)]$ 即偏差/相关量。

**独立和的分布 = 卷积**：若 $X\sim P$、$Y\sim Q$ 独立，则 $Z=X+Y$ 的分布为 $(P*Q)(z)=\sum_xP(x)Q(z-x)$，由卷积定理 $\widehat{P*Q}(\chi)=\widehat P(\chi)\widehat Q(\chi)$。特别地，若 $X_t=X_0+\xi_1+\dots+\xi_t$，且 $X_0,\xi_1,\dots,\xi_t$ 相互独立，$\xi_j$ 同分布于 $Q$，则 $\widehat{P_{X_t}}(\chi)=\widehat{P_{X_0}}(\chi)\,\widehat Q(\chi)^t$。

**随机平移**：令 $(T_aP)(x)=P(x-a)$ 为 $X+a$ 的分布，则对固定的 $a$，

$$
\widehat{T_aP}(\chi)=\sum_yP(y)\overline{\chi(y+a)}=\overline{\chi(a)}\,\widehat P(\chi),
$$

固定平移只旋转各系数的相位，不改变模长 $|\widehat{T_aP}(\chi)|=|\widehat P(\chi)|$（对随机 $a$ 则 $X+a$ 的分布是混合，模长一般会改变）。而若 $R\sim Q$ 与 $X\sim P$ 独立，则 $Y=X+R$ 的分布为卷积 $P*Q$，$\widehat{P_Y}(\chi)=\widehat P(\chi)\widehat Q(\chi)$。

**全变差距离的 Fourier 上界**：设 $U_G$ 为均匀分布，则 $\mathrm{TV}(P,U_G)\le\frac12\sqrt{\sum_{\chi\ne\mathbf 1}|\widehat P(\chi)|^2}$。

**核心证明思路（Key Proof Sketch）**：记 $d(x)=P(x)-\frac1{|G|}$。因 $\widehat d(\mathbf 1)=0$，对 $\chi\ne\mathbf 1$ 有 $\widehat d(\chi)=\widehat P(\chi)$，反演给出 $d(x)=\frac1{|G|}\sum_{\chi\ne\mathbf 1}\widehat P(\chi)\chi(x)$。由约定 A 的 Parseval，$\sum_x|d(x)|^2=\frac1{|G|}\sum_{\chi\ne\mathbf 1}|\widehat P(\chi)|^2$。再由 Cauchy–Schwarz（$\ell_1\le\sqrt{|G|}\,\ell_2$）：

$$
2\,\mathrm{TV}(P,U_G)=\sum_x|d(x)|\le\sqrt{|G|}\sqrt{\sum_x|d(x)|^2}=\sqrt{\sum_{\chi\ne\mathbf 1}|\widehat P(\chi)|^2}.
$$

右边除以 $2$ 即得；在偶校验分布上取等号（见 6.3.5(b)），常数 $\frac12$ 不可改进。

### 6.3.5 密码学与伪随机应用例

**(a) 分布平移与线性种子 smudger**。固定平移不改变 $|\widehat P(\chi)|$；若取 $R\sim Q$ 与 $X\sim P$ 独立，则 $Y=X+R$ 的分布为 $P*Q$，$\widehat{P_Y}(\chi)=\widehat P(\chi)\widehat Q(\chi)$。因 $|\widehat P(\chi)|\le1$，若 $Q$ 在所有非平凡特征上 $|\widehat Q(\chi)|\le\varepsilon$，则**无论 $P$ 是什么分布**，都有

$$
\mathrm{TV}(P*Q,U_G)\le\frac12\sqrt{\sum_{\chi\ne\mathbf 1}|\widehat Q(\chi)|^2}\le\frac{\varepsilon}{2}\sqrt{|G|-1}.
$$

这是「smudger（涂抹器）」的核心思想：不必知道如何从 $P$ 采到均匀，只需用一个容易生成的随机平移把 $P$ 的频谱「涂抹」到接近均匀。若 $G=\mathbb Z_2^n$ 且平移量由种子 $s\in\{0,1\}^r$ 经**线性**映射 $L:\mathbb F_2^r\to\mathbb F_2^n$ 生成，使分布 $Q$ 在所有非平凡特征上偏差 $<1$，则 $L$ 必须满秩，故 $r\ge n$——短线性种子不能产生严格小于 $1$ 的非平凡偏差。特别地，若 $L$ 的像恰为子空间 $H\le\mathbb Z_2^n$（$Q=U_H$），则 $\widehat Q(\chi)=\mathbf 1_{\chi|_H\equiv1}$（在正交补 $H^\perp$ 上为 $1$，含平凡特征），故 $\operatorname{supp}(\widehat{P*U_H})\subseteq H^\perp$，而 $P*U_H-U_G$ 的频谱支撑在 $H^\perp\setminus\{\mathbf 1\}$，$\mathrm{TV}\le\frac12\sqrt{|H^\perp|-1}$。

**(b) 布尔立方体上的分布：分量均匀但联合不均匀**。设 $n\ge2$。取 $G=\mathbb Z_2^n$，$P$ 为偶校验子空间 $H=\{x:\bigoplus_ix_i=0\}$ 上的均匀分布（$2^{n-1}$ 个点）。每个坐标的边缘分布均匀；任意 $n-1$ 个坐标也联合均匀，但全部 $n$ 个坐标不独立：$P$ 只支撑在半个立方体上，$\mathrm{TV}(P,U_G)=\frac12$。频域：$\widehat P(S)=\mathbb E_P[(-1)^{\sum_{i\in S}X_i}]$，$S=\varnothing$ 或 $S=[n]$ 时为 $1$，对其余非空真子集 $S$，取 $i\in S$、$j\notin S$：映射 $x\mapsto x\oplus e_i\oplus e_j$ 是 $H$ 到自身的双射，但把 $\chi_S(x)$ 变为 $-\chi_S(x)$（符号只由第 $i$ 位翻转），故 $\chi_S$ 在 $H$ 上正负各半、均值为 $0$。非平凡 Fourier 能量全部集中在唯一最高频 $[n]$：$\sum_{S\ne\varnothing}|\widehat P(S)|^2=1$，全变差上界取等号。小例：$n=3$，$X_1,X_2$ 独立均匀，$X_3=X_1\oplus X_2$，三坐标两两独立（甚至任意两坐标联合均匀）但联合不均匀。

**(c) XOR of permutations 思想**。设 $\pi$ 是 $G$ 的置换（不一定是群同态），$P^\pi(y):=P(\pi^{-1}(y))$ 的系数为 $\widehat{P^\pi}(\chi)=\mathbb E_{X\sim P}[\overline{\chi(\pi(X))}]$。

- 若 $\pi$ 是群自同构（线性置换），则 $\chi\circ\pi$ 仍是特征，$\widehat{P^\pi}(\chi)=\widehat P(\chi\circ\pi)$：谱只被重新标号，能量分布不变。线性变换 $L\in GL_n(\mathbb F_2)$ 把偶校验子空间映为另一子空间，变换后分布的唯一非平凡非零频率是 $L^{-\top}\mathbf 1$，与独立同分布副本异或后 $\big|\widehat{P^L*P^L}(L^{-\top}\mathbf 1)\big|=1$，仍远离均匀。

- 若 $\pi$ 是一般非线性置换，$\chi\circ\pi$ 通常不再是特征，频谱被打散。把多个经不同置换的独立副本异或：$Z=\pi_1(X_1)\oplus\cdots\oplus\pi_k(X_k)$（即卷积），则 $\widehat{P_Z}(\chi)=\prod_{j=1}^k\widehat{P_j^{\pi_j}}(\chi)$：乘积中只要有一个因子在某频率很小整体就小。对群上同一分布 $P$ 作 $k$ 个独立均匀随机置换再卷积，非平凡平方 Fourier 质量期望为 $(N-1)\big(\frac{N\sum_xP(x)^2-1}{N-1}\big)^k$（$N=|G|>1$）；只要 $P$ 不是点质量（$N\sum_xP(x)^2-1<N-1$）就指数衰减，点质量显然不衰减。偶校验例子取随机置换 $\pi$，$\widehat{P^\pi}(\chi_{[n]})$ 是 $\chi_{[n]}$ 在随机 $2^{n-1}$ 元子集上的平均，典型量级 $O(2^{-n/2})$，故 $P*P^\pi$ 已接近均匀。这一「先置换、再 XOR 混合」是构造伪随机分布的常见手法。

**(d) 二次剩余与 Legendre 符号序列的子串伪随机性（Weil 界推论的频域分析）**。设 $p$ 为奇素数，$\big(\frac{x}{p}\big)\in\{-1,0,1\}$ 为 Legendre 符号（$x\not\equiv0$ 时按是否为二次剩余取 $\pm1$，$x\equiv0$ 时为 $0$），视为 $\mathbb Z_p$ 上函数 $f(x)=\big(\frac{x}{p}\big)$。

- **整条序列谱平坦（Gauss 和）**：$\widehat f(0)=\sum_x\big(\frac{x}{p}\big)=0$；对 $k\ne0$ 作代换 $y=kx$ 得 $\widehat f(k)=\big(\frac{k}{p}\big)\widehat f(1)$（差相位），而 $|\widehat f(1)|=\sqrt p$，所有非零频率系数模长均为 $\sqrt p$。

- **局部窗口**：随机选起点 $r\in\mathbb Z_p$，看长度 $\ell$ 的窗口 $W_r=(f(r+1),\dots,f(r+\ell))$。条件于窗口不含 $0$（坏起点至多 $\ell$ 个，概率 $\le\ell/p$），把 $W_r$ 视为 $\{\pm1\}^\ell$ 上的分布 $P$。

- **频域分析**：对非空 $S\subseteq[\ell]$（忽略条件化误差 $O(\ell/p)$），

$$
\widehat P(S)=\frac1p\sum_{r\in\mathbb Z_p}\Big(\frac{Q_S(r)}{p}\Big)+O\!\left(\frac{\ell}{p}\right),\qquad Q_S(r)=\prod_{j\in S}(r+j).
$$

$Q_S$ 无重根、次数 $|S|\le\ell\le p-1$ 且非平方，由 Weil 界 $\big|\sum_r\big(\frac{Q_S(r)}{p}\big)\big|\le(|S|-1)\sqrt p$，得 $|\widehat P(S)|\le\frac{\ell}{\sqrt p}+O(\frac{\ell}{p})$。代入 TV 上界得 $\mathrm{TV}(P,U_{\{\pm1\}^\ell})\le\frac12\sqrt{\sum_{S\ne\varnothing}|\widehat P(S)|^2}\lesssim\frac{\ell}{2}\sqrt{\frac{2^\ell-1}{p}}+\frac12\sqrt{2^\ell-1}\cdot O\!\left(\frac{\ell}{p}\right)$。取固定常数 $0<c<1$ 并令 $\ell\le c\log_2p$，则 $\frac{\ell}{\sqrt p}\sqrt{2^\ell}\le\ell p^{-(1-c)/2}$，故 $\mathrm{TV}=O(\ell p^{-(1-c)/2})=p^{-\Omega(1)}$：长度 $O(\log p)$ 的二次剩余子串与真随机 $\pm1$ 串不可区分。这是「频域 + 字符和上界 $\Rightarrow$ 伪随机性」的范本。

---

## 6.4 布尔函数傅里叶分析

在布尔立方体上采用期望型内积 $\langle f,g\rangle=\mathbb E_{x\sim U}[f(x)g(x)]$，布尔函数取 $f:\{0,1\}^n\to\{-1,1\}$ 或等价地 $f:\{-1,1\}^n\to\{-1,1\}$。

| **核心结论** |
| :--- |
| 布尔函数在 Walsh 特征 $\{\chi_S\}$ 下有唯一 Fourier 展开，Parseval 给出 $\sum_S\widehat f(S)^2=1$；影响、噪声稳定性、低次谱集中与 BLR 检验等核心概念都可统一写成 Fourier 系数的表达式。 |

### 6.4.1 布尔立方体的双编码与 Fourier 展开

- **双编码**：$\{0,1\}^n$ 与 $\{-1,1\}^n$ 通过 $x_i=(-1)^{z_i}$ 一一对应；$\mathbb Z_2^n$ 的异或 $z\oplus z'$ 在 $\{-1,1\}^n$ 中对应逐坐标乘法 $x\odot x'$。$\{0,1\}^n$ 上写 $\chi_S(x)=(-1)^{\sum_{i\in S}x_i}$；$\{-1,1\}^n$ 上写 $\chi_S(x)=\prod_{i\in S}x_i$。

- **Walsh 特征（character）**：对 $S\subseteq[n]$，$\chi_S(x)=\prod_{i\in S}x_i=\prod_{i\in S}(-1)^{z_i}=(-1)^{\sum_{i\in S}z_i}$（$\chi_\varnothing\equiv1$）。它们是群 $\mathbb Z_2^n$ 的全部 $2^n$ 个特征，由 6.3 节的正交性，在期望内积下是 $\mathbb C^{\{0,1\}^n}$ 的标准正交基：$\langle\chi_S,\chi_T\rangle=\mathbb E_x[\chi_{S\triangle T}(x)]=\delta_{S,T}$。

- **Fourier 系数与展开**：对 $f:\{0,1\}^n\to\mathbb R$，

  $$
  \widehat f(S)=\langle f,\chi_S\rangle=\mathbb E_{x\sim\{0,1\}^n}\big[f(x)\,\chi_S(x)\big]=2^{-n}\sum_xf(x)(-1)^{\sum_{i\in S}x_i},\qquad f(x)=\sum_{S\subseteq[n]}\widehat f(S)\,\chi_S(x).
  $$

- **多重线性多项式表示**：把 $\chi_S(x)=\prod_{i\in S}x_i$ 代入，可见每个 $f:\{-1,1\}^n\to\mathbb R$ 唯一表示为关于 $x_1,\dots,x_n$ 的多重线性多项式 $f(x)=\sum_S\widehat f(S)\prod_{i\in S}x_i$，$\widehat f(S)$ 是单项式 $\prod_{i\in S}x_i$ 的系数。在 $\{0,1\}^n$ 编码下等价地有唯一的 $(-1)^{z_i}$ 多重线性表示。

- **Parseval 等式**：对任意 $f,g$，$\langle f,g\rangle=\sum_S\widehat f(S)\widehat g(S)$，$\mathbb E_x[f^2]=\sum_S\widehat f(S)^2$。对布尔 $f$，$f^2\equiv1$，故 $\sum_{S\subseteq[n]}\widehat f(S)^2=1$，$|\widehat f(S)|\le1$。这把 $\{\widehat f(S)^2\}_S$ 解释为一个概率分布（Fourier 质量分布）。

- **平衡性（balanced）**：布尔函数 $f$ 平衡若 $\mathbb E_x[f(x)]=0$，即 $f$ 平衡 $\iff\widehat f(\varnothing)=0$。

**例（多数函数 $\mathrm{Maj}_3$）**：在 $\{-1,1\}^3$ 上 $\mathrm{Maj}_3(x)=\mathrm{sgn}(x_1+x_2+x_3)$，直接验证恒等式

$$
\mathrm{Maj}_3(x)=\frac12\big(x_1+x_2+x_3-x_1x_2x_3\big),
$$

这正是其 Fourier（多重线性）展开：$\widehat f(\varnothing)=0$，$\widehat f(\{1\})=\widehat f(\{2\})=\widehat f(\{3\})=\frac12$，$\widehat f(\{1,2,3\})=-\frac12$，其余为 $0$。检查：平衡；Parseval 给出 $3\cdot\frac14+\frac14=1$；一阶平方和 $\frac34$，三阶 $\frac14$。

### 6.4.2 BLR 线性检验

**设定**：$f:\{0,1\}^n\to\{-1,1\}$，线性函数（群特征）为 $\chi_S(x)=(-1)^{S\cdot x}$，满足 $\chi_S(x)\chi_S(y)=\chi_S(x\oplus y)$。**BLR 线性检验**（Blum–Luby–Rubinfeld）：独立均匀取 $x,y\in\{0,1\}^n$，接受当且仅当 $f(x)f(y)=f(x\oplus y)$。

**定理（接受概率的 Fourier 公式）**：$\Pr_{x,y}\big[f(x)f(y)=f(x\oplus y)\big]=\frac12+\frac12\sum_{S\subseteq[n]}\widehat f(S)^3$。

**核心证明思路（Key Proof Sketch）**：布尔等式 $A=B$ 的指示函数为 $\frac{1+AB}{2}$。取 $A=f(x)f(y)$、$B=f(x\oplus y)$ 得 $\Pr[\text{接受}]=\frac12+\frac12\mathbb E_{x,y}[f(x)f(y)f(x\oplus y)]$。把三个 $f$ 展开为 $\sum\widehat f(S)\chi_S$；乘积含 $\chi_S(x)\chi_T(y)\chi_U(x\oplus y)$，而 $\chi_U(x\oplus y)=\chi_U(x)\chi_U(y)$，对 $x,y$ 分别取期望得 $\mathbb E_x[\chi_{S\triangle U}]\mathbb E_y[\chi_{T\triangle U}]=\delta_{S,U}\delta_{T,U}$，故三重期望等于 $\sum_S\widehat f(S)^3$。

**推论（通过 $\Rightarrow$ 接近线性函数）**：记拒绝概率 $\delta=\Pr[f(x)f(y)\ne f(x\oplus y)]$，则存在 $S_0$ 使 $\Pr_x[f(x)\ne\chi_{S_0}(x)]\le\delta$。证明：$\sum_S\widehat f(S)^3=1-2\delta$。令 $\alpha=\max_S\widehat f(S)$，则 $1-2\delta\le\alpha\sum_S\widehat f(S)^2=\alpha$。取 $S_0$ 使 $\widehat f(S_0)=\alpha\ge1-2\delta$，由 $f,\chi_{S_0}\in\{\pm1\}$，

$$
\Pr_x[f(x)\ne\chi_{S_0}(x)]=\frac{1-\mathbb E_x[f\chi_{S_0}]}{2}=\frac{1-\widehat f(S_0)}{2}\le\delta.
$$

**逆方向**：若对每个 $S$ 有 $\Pr[f\ne\chi_S]>\varepsilon$，则 $\widehat f(S)<1-2\varepsilon$，$\alpha\le1-2\varepsilon$，$\sum\widehat f(S)^3\le\alpha\le1-2\varepsilon$，故拒绝概率 $=1-\Pr[\text{接受}]=\frac12(1-\sum\widehat f(S)^3)\ge\varepsilon$。

**重复检验**：独立重复 $k$ 次全部通过才接受。若 $f$ 距所有线性函数 $>\varepsilon$，通过概率 $\le(1-\varepsilon)^k\le e^{-k\varepsilon}$，取 $k=\lceil\varepsilon^{-1}\ln\frac1\eta\rceil$ 即得以概率 $\ge1-\eta$ 拒绝。

**局部自纠错（Self-correction）**：若已知 $f$ 距 $\chi_{S_0}$ 至多 $\varepsilon<\frac14$，可以不查 $x$ 处的值，只随机查 $z$ 与 $x\oplus z$：若二者都与 $\chi_{S_0}$ 一致，则 $f(x\oplus z)f(z)=\chi_{S_0}(x\oplus z)\chi_{S_0}(z)=\chi_{S_0}(x)$。由并集界，单个随机 $z$ 出错的概率至多 $2\varepsilon<\frac12$；取 $m=O\big((1-4\varepsilon)^{-2}\ln\frac1\eta\big)$ 个独立 $z$（当 $\varepsilon\le\frac18$ 等常数时仅需 $O(\ln\frac1\eta)$ 次）对 $m$ 个 $\pm1$ 值取多数，Hoeffding/Chernoff 界给出错误概率 $\le\eta$。即使 $f$ 在 $x$ 处被「损坏」也能恢复 $\chi_{S_0}(x)$，这是 6.4.7 节 Goldreich–Levin 类算法的技术基础。（注：本过程并不要求 $f(x)$ 正确，且均匀随机 $z$ 取到 $z=x$ 或 $z=0$ 时实际上会查询 $f(x)$；若要求绝不查询 $f(x)$，可对 $x=0$ 直接输出 $\chi_{S_0}(0)=1$，对 $x\ne0$ 在 $\{0,x\}$ 之外均匀取 $z$，误差分析作相应调整。）

> **易错**：$m=O\big((1-4\varepsilon)^{-2}\ln\frac1\eta\big)$ 中 $(1-4\varepsilon)^{-2}$ 的来历：单个 $z$ 正确概率 $p\ge1-2\varepsilon=\frac12+(\frac12-2\varepsilon)$，与 $\frac12$ 的裕量为 $\frac12-2\varepsilon=\frac{1-4\varepsilon}{2}$，多数表决的 Chernoff 指数正比于裕量平方 $\Theta((1-4\varepsilon)^2)$；由此取 $m=O\big((1-4\varepsilon)^{-2}\log\frac1\eta\big)$ 即足够（Chernoff 上界给出的是充分性，并非必要性）。当 $\varepsilon\to\frac14$ 时次数发散，这是 $\varepsilon<\frac14$ 阈值的来源。

### 6.4.3 离散导数、影响与敏感度

- **离散偏导数（discrete derivative）**：令 $x^{\oplus i}$ 为只翻转第 $i$ 位的点，$D_if(x)=\frac{f(x|_{x_i=1})-f(x|_{x_i=-1})}{2}$，它只依赖 $x_{-i}$。对特征，$D_i\chi_S=\mathbf 1_{i\in S}\,\chi_{S\setminus\{i\}}$，故 $D_if=\sum_{S\ni i}\widehat f(S)\chi_{S\setminus\{i\}}$，且 $\mathbb E_x[(D_if)^2]=\sum_{S\ni i}\widehat f(S)^2$。

- **坐标影响（influence）**：$\mathrm{Inf}_i[f]=\Pr_x[f(x)\ne f(x^{\oplus i})]$。**定理（影响的 Fourier 公式）**：$\mathrm{Inf}_i[f]=\sum_{S\ni i}\widehat f(S)^2=\mathbb E_x[(D_if)^2]$。证明：布尔 $f$ 的 $D_if\in\{-1,0,1\}$，$D_if(x)\ne0$ 当且仅当翻转第 $i$ 位改变函数值，此时 $(D_if)^2=1$；故 $\mathbb E[(D_if)^2]=\Pr[f(x)\ne f(x^{\oplus i})]$，结合上式即得。

- **总影响与敏感度**：点 $x$ 的敏感度 $s(f,x)=\lvert\{i:f(x)\ne f(x^{\oplus i})\}\rvert$，$s(f)=\max_xs(f,x)$。总影响

  $$
  \mathbf I[f]=\sum_{i=1}^n\mathrm{Inf}_i[f]=\sum_{S\subseteq[n]}|S|\,\widehat f(S)^2=\mathbb E_x[s(f,x)]\le s(f)\le n.
  $$

若 Fourier 次数 $\deg(f)\le d$，则 $\mathbf I[f]\le d\sum_S\widehat f(S)^2=d$。

- **例子**：Dictator $f(x)=x_i$：$\mathrm{Inf}_i=1$，其余 $0$，$\mathbf I=1$，$s=1$。$\mathrm{Maj}_3$：每坐标影响 $\Pr[\text{另两位不同}]=\frac12$，$\mathbf I=\frac32$，$s=2$（验证：$1\cdot3\cdot\frac14+3\cdot\frac14=\frac32$，全同输入敏感度 $0$，二比一输入敏感度 $2$）。奇偶校验 $\chi_{[n]}$：每个影响为 $1$，$\mathbf I=n$，$s=n$。

**单调布尔函数的特例**：设 $g:\{0,1\}^n\to\{0,1\}$ 单调不减（逐坐标增大不使 $g$ 减少），令 $f(z)=(-1)^{g(z)}$（用 $x_i=(-1)^{z_i}$ 编码）。把 $\mathbb E[f\chi_{\{i\}}]=\mathbb E_z[(-1)^{g(z)}(-1)^{z_i}]$ 的求和按配对 $\{z,z^{\oplus i}\}$（取 $z_i=0$ 为代表）分组。一对的贡献为 $2^{-n}\big[(-1)^{g(z)}-(-1)^{g(z^{\oplus i})}\big]$：若 $g$ 在该对中不变则为 $0$；由单调性，变化必为 $g(z)=0$ 而 $g(z^{\oplus i})=1$，贡献为 $2^{1-n}$。因此

$$
\widehat f(\{i\})=2\Pr_z\big[z_i=0,\ g(z)=0,\ g(z^{\oplus i})=1\big]=\Pr_z\big[g(z)\ne g(z^{\oplus i})\big]=\mathrm{Inf}_i[g]\ge0,
$$

其中第二个等号用了单调性：在「翻转使函数值改变」的事件中，每一对 $\{z,z^{\oplus i}\}$ 恰含一个 $0\to1$ 方向。于是 $\mathbf I[g]=\sum_{i=1}^n\widehat f(\{i\})$：单调函数的一阶系数非负且恰等于各坐标影响，总影响是一阶系数之和。

### 6.4.4 噪声算子与噪声稳定性

- **噪声算子（noise operator $T_\rho$）**：对 $\rho\in[-1,1]$，$T_\rho$ 在 Fourier 基上由 $T_\rho\chi_S=\rho^{|S|}\chi_S$ 线性定义，即 $T_\rho f(x)=\sum_{S}\rho^{|S|}\widehat f(S)\,\chi_S(x)$。

- **概率解释（$\rho\in[0,1]$）**：令 $y$ 由 $x$ 逐坐标生成：以概率 $\rho$ 保持 $y_i=x_i$，以概率 $1-\rho$ 把 $y_i$ 取为独立均匀的 $\pm1$。则 $\mathbb E_{y\mid x}[\chi_S(y)]=\rho^{|S|}\chi_S(x)$，由线性性 $T_\rho f(x)=\mathbb E_{y\mid x}[f(y)]$。

- **噪声稳定性（noise stability）**：对布尔 $f$，

  $$
  \mathrm{Stab}_\rho[f]=\langle f,T_\rho f\rangle=\mathbb E_{x,y}[f(x)f(y)]=\sum_{S\subseteq[n]}\rho^{|S|}\widehat f(S)^2,
  $$

其中 $(x,y)$ 为 $\rho$-相关对：$x_i$ 均匀，$y_i=x_i$ 以概率 $\frac{1+\rho}{2}$、$y_i=-x_i$ 以概率 $\frac{1-\rho}{2}$ 坐标独立决定（此时 $\mathbb E[y_i\mid x_i]=\rho x_i$）。因 $f(x)f(y)=1\iff f(x)=f(y)$，

$$
\Pr[f(x)=f(y)]=\frac12+\frac12\mathrm{Stab}_\rho[f],\qquad \Pr[f(x)\ne f(y)]=\frac12-\frac12\mathrm{Stab}_\rho[f].
$$

- **基本性质**：$\mathrm{Stab}_1[f]=1$；$\mathrm{Stab}_0[f]=\widehat f(\varnothing)^2=\mathbb E[f]^2$；$\mathrm{Stab}_{-1}[f]=\mathbb E[f(x)f(-x)]=\sum_S(-1)^{|S|}\widehat f(S)^2$；布尔函数的 $\mathrm{Stab}_\rho[f]\in[-1,1]$。

- **噪声敏感度（noise sensitivity）**：令 $y$ 由 $x$ 以概率 $\varepsilon$ 逐坐标独立翻转，则 $\mathbb E[y_i\mid x_i]=(1-2\varepsilon)x_i$，即 $\rho=1-2\varepsilon$，故

$$
\mathrm{NS}_\varepsilon[f]:=\Pr_{x,y}[f(x)\ne f(y)]=\frac12-\frac12\mathrm{Stab}_{1-2\varepsilon}[f]=\frac12\sum_{S}\Big(1-(1-2\varepsilon)^{|S|}\Big)\widehat f(S)^2.
$$

低次函数对独立噪声稳定（当 $\varepsilon|S|\ll1$ 时 $(1-2\varepsilon)^{|S|}\approx1$）；奇偶校验 $\chi_{[n]}$ 的 $\mathrm{Stab}_\rho=\rho^n$ 对固定 $|\rho|<1$ 指数衰减，极不稳定（$\rho=-1$ 时 $\rho^n=(-1)^n$ 不衰减）。

**三候选人 Arrow 不可能定理的 Fourier 证明思路**：$n$ 个选民、$3$ 个候选人 $a,b,c$，规则把每个选民的严格全序偏好组合（所有偏好剖面）映射为**严格全序**的社会偏好。条件：

- **(i) 帕累托（Pareto）**：对任意有序对 $(x,y)$，所有选民认为 $x\succ y$ 则社会认为 $x\succ y$；

- **(ii) 无关备选方案独立性（IIA）**：对每一有序候选人对 $(x,y)$，社会对 $x,y$ 的比较只依赖各选民对 $x,y$ 的两两比较；

- **(iii) 非独裁**：不存在选民 $i$ 使社会对任意一对候选人的比较总等于 $i$ 的比较。

结论：满足 (i)(ii) 且对一切剖面输出严格全序（可传递）的规则必独裁（与 (iii) 矛盾，故不存在同时满足三条的规则）。Fourier 证明主干：

1. 由 IIA，对每个有序对 $(x,y)$ 社会比较是布尔函数 $f_{xy}:\{-1,1\}^n\to\{-1,1\}$（$+1$ 表示 $x\succ y$，$-1$ 表示 $y\succ x$），且 $f_{yx}=-f_{xy}$。

2. 帕累托给出 $f_{xy}(\mathbf 1)=+1$、$f_{xy}(-\mathbf 1)=-1$（排除常函数与反独裁）。

3. **中立性（各对比较为同一函数）**：对任意比较向量 $x$，把 $x$ 延拓为所有选民一致认为 $b\succ c$ 的偏好剖面；由传递性与帕累托，$f_{ab}(x)=+1\Rightarrow a\succ b\succ c\Rightarrow f_{ac}(x)=+1$，故 $f_{ab}(x)\le f_{ac}(x)$；同理令所有选民一致认为 $c\succ b$ 得 $f_{ac}(x)\le f_{ab}(x)$，于是 $f_{ab}=f_{ac}$。对其余各对重复得同一函数 $f$。

4. 传递性作为零概率事件：每个选民的完整排序在 $6$ 种全序中均匀。取循环定向 $(a,b),(b,c),(c,a)$，记 $x^{ab}_i,x^{bc}_i,x^{ca}_i\in\{\pm1\}$ 为选民 $i$ 对这三对的有向比较（$+1$ 表示前者 $\succ$ 后者）；三元组在 $6$ 个传递三元组上均匀（排除循环三元组），直接计算得任意两向量间相关系数均为 $-\frac13$。（若后两对改用 $(b,c),(a,c)$ 定向，则 $\operatorname{Corr}(x^{ab},x^{bc})=-\frac13$，$\operatorname{Corr}(x^{ab},x^{ac})=\operatorname{Corr}(x^{bc},x^{ac})=+\frac13$。）

5. 社会偏好必须传递，故循环事件 $\{f(x^{ab})=f(x^{bc})=f(x^{ca})=+1\}$ 概率为 $0$，即无循环概率为 $1$。把指示函数 $\frac{1+f(x^{ab})}{2}\cdot\frac{1+f(x^{bc})}{2}\cdot\frac{1+f(x^{ca})}{2}$ 与反向循环之和取期望，按 $\chi_S$ 展开得（循环定向下）$\Pr[\text{无循环}]=\frac34-\frac34\mathrm{Stab}_{-1/3}[f]$（原定向 $x^{ab},x^{bc},x^{ac}$ 下为 $\frac34-\frac14\mathrm{Stab}_{-1/3}[f]+\frac12\mathrm{Stab}_{1/3}[f]$）。由于 $(-1/3)^k>-1/3$ 对一切 $k\ne1$，$\mathrm{Stab}_{-1/3}[f]\ge-1/3$ 且取等当且仅当全部 Fourier 质量集中在第 $1$ 层（$W^1[f]=1$）。于是 $f$ 只能是独裁 $\chi_{\{i\}}$ 或反独裁 $-\chi_{\{i\}}$；帕累托排除反独裁，即规则必独裁。

### 6.4.5 相关坐标、Dictator、Junta、次数与谱集中

- **相关坐标（relevant coordinate）**：称 $i$ 为 $f$ 的相关坐标，若存在 $x$ 使 $f(x)\ne f(x^{\oplus i})$。等价地 $i$ 相关 $\iff D_if\not\equiv0\iff\exists S\ni i,\widehat f(S)\ne0\iff\mathrm{Inf}_i[f]>0$。

- **Dictator 与 $k$-Junta**：Dictator 为 $f(x)=\pm x_i$，其 Fourier 系数仅 $\widehat f(\{i\})=\pm1$ 非零，$\mathrm{Inf}_i=1$，$\mathbf I=1$。$k$-Junta：存在 $K\subseteq[n]$，$|K|\le k$，使 $f$ 只依赖 $x_K$。Fourier 刻画：$f$ 是 $k$-junta $\iff\exists K,\ |K|\le k,\ \mathrm{supp}(\widehat f)\subseteq2^K\iff f$ 至多有 $k$ 个相关坐标（若 $f$ 只依赖 $x_K$，则 $f$ 与 $S\not\subseteq K$ 对应频率正交，故 $\widehat f(S)=0$；反之由展开式直接看出）。

- **Fourier 次数（degree）与各层权重**：$\deg(f)=\max\{|S|:\widehat f(S)\ne0\}$（非零常函数次数为 $0$）。令

  $$
  W^k[f]=\sum_{|S|=k}\widehat f(S)^2,\qquad W^{\le k}[f]=\sum_{|S|\le k}\widehat f(S)^2,\qquad W^{>k}[f]=1-W^{\le k}[f].
  $$

  对布尔函数 $\sum_{k=0}^nW^k[f]=1$，$\deg(f)=\max\{k:W^k[f]>0\}$，$\mathbf I[f]=\sum_kkW^k[f]$。

- **低次谱集中（low-degree concentration）**：若 $\deg(f)\le d$，则 $W^{>d}[f]=0$，全部 Fourier 质量集中在低层；更一般地，若 $W^{>d}[f]\le\eta$，则低次截断 $f_{\le d}=\sum_{|S|\le d}\widehat f(S)\chi_S$ 满足 $\|f-f_{\le d}\|_2^2=W^{>d}[f]\le\eta$，即 $f$ 在 $\ell_2$ 意义下被 $d$ 次多项式逼近。

**定理（Nisan–Szegedy：低次布尔函数只依赖少数坐标）**：若布尔 $f:\{-1,1\}^n\to\{-1,1\}$ 的 Fourier 次数为 $d$，则 $f$ 至多有 $d\,2^{d-1}$ 个相关坐标（是 $d2^{d-1}$-junta）。

**核心证明思路（Key Proof Sketch）**：

1. **影响下界**：设 $i$ 相关，按 $x_i$ 分离得 $f(x)=A(x_{-i})+x_iB(x_{-i})$，其中 $B=D_if$ 取值于 $\{-1,0,1\}$、不恒为零、次数 $\le d-1$。故 $\mathrm{Inf}_i[f]=\mathbb E[B^2]=\Pr[B\ne0]$。

2. **多项式支集引理**：任一非零、关于 $m$ 个变量、次数至多 $k$ 的多重线性多项式在 $\{\pm1\}^m$ 上至少有 $2^{m-k}$ 个点取值非零（即零点至多 $2^m-2^{m-k}$ 个）。证明对 $m$ 归纳：写成 $p=p_0(x_{-m})+x_mp_1(x_{-m})$，两个切片 $q_\pm=p_0\pm p_1$（关于 $m-1$ 个变量、次数至多 $k$）。若 $q_+,q_-$ 都非零，各由归纳有至少 $2^{m-1-k}$ 个非零点，合计 $\ge2^{m-k}$；若某个切片恒为零（如 $q_+\equiv0$），则 $p=(x_m-1)p_1$ 且 $\deg p_1\le k-1$，$p$ 的非零点恰为「$p_1\ne0$ 且 $x_m=-1$」，由归纳至少 $2^{(m-1)-(k-1)}=2^{m-k}$ 个。

3. 对 $B$ 用引理（$m=n-1,k=d-1$）：$\mathrm{Inf}_i[f]\ge2^{-(d-1)}=2^{1-d}$。

4. **计数**：$\mathbf I[f]\le d$ 且 $\mathbf I[f]=\sum_i\mathrm{Inf}_i[f]\ge2^{1-d}\cdot\#\{\text{相关坐标}\}$，故相关坐标数 $\le d\,2^{d-1}$。

注：次数至多 $1$ 的布尔函数是常函数或带符号独裁 $\pm x_i$（$1$-junta），其中次数恰为 $1$ 的恰是带符号独裁 $\pm x_i$；次数 $d$ 的奇偶校验 $\chi_{[d]}$ 恰有 $d$ 个相关坐标，远低于上界。

### 6.4.6 子空间、决策树的频谱与随机限制

- **随机限制（restriction）**：设 $F\subseteq[n]$，把 $F$ 中坐标固定为 $a\in\{-1,1\}^F$，得 $f_{F\to a}(x_{F^c})=f(x_F=a,x_{F^c})$。把展开按 $S\cap F^c=T$ 分组：

  $$
  f_{F\to a}(x_{F^c})=\sum_{T\subseteq F^c}\Big(\sum_{U\subseteq F}\widehat f(T\cup U)\,\chi_U(a)\Big)\chi_T(x_{F^c})\ \Longrightarrow\ \widehat{f_{F\to a}}(T)=\sum_{U\subseteq F}\widehat f(T\cup U)\,\chi_U(a),
  $$

  即限制后的系数是原系数沿固定坐标方向的带符号求和。

- **随机限制的平均效应**：若 $a$ 在 $\{-1,1\}^F$ 上均匀，由正交性 $\mathbb E_a[\chi_U(a)\chi_{U'}(a)]=\delta_{U,U'}$ 得

  $$
  \mathbb E_a\big[\widehat{f_{F\to a}}(T)\big]=\widehat f(T),\qquad
  \mathbb E_a\big[\widehat{f_{F\to a}}(T)^2\big]=\sum_{U\subseteq F}\widehat f(T\cup U)^2.
  $$

  频率 $T\subseteq F^c$ 处的期望平方系数等于原函数中所有「在 $F^c$ 上与 $T$ 一致」的系数平方和；对 $T$ 求和得能量守恒 $\sum_T\mathbb E_a[\widehat{f_{F\to a}}(T)^2]=\sum_S\widehat f(S)^2$。即固定频率 $T$ 为 $T\cap F^c$，得到原系数按 $U\subseteq F$ 的纤维。

- **子空间限制**：限制在子立方体（固定部分坐标）上由上述公式刻画；限制在仿射子空间 $a+H$ 上时令 $g(h)=f(a+h)$，在 $\{-1,1\}^n$ 的期望型约定下 $\widehat g(\psi)=\sum_{\chi:\,\chi|_H=\psi}\widehat f(\chi)\chi(a)$（相位因子 $\chi(a)$ 不可省略），即限制后的系数是原系数沿正交补方向纤维和并带相位。

- **决策树频谱**：设 $f$ 由深度至多 $d$ 的决策树计算（内部结点查询坐标，叶子标 $\pm1$），且沿每条根到叶路径**每个坐标至多被查询一次**。每条根到叶路径给出一组坐标赋值，指示多项式形如 $\prod_j\frac{1+\sigma_jx_{i_j}}{2}$（次数等于路径长度 $\le d$），叶子贡献为标签乘该指示多项式。因此：

  1. $f$ 是若干次数 $\le d$ 的多项式之和，故 $\deg(f)\le d$，谱集中在 $k\le d$ 的层，$\mathbf I[f]\le d$，由 Nisan–Szegedy 至多依赖 $d\,2^{d-1}$ 个坐标；

  2. 每条路径指示的 Fourier 系数 $\ell_1$ 范数为 $1$（概率型乘积），故整棵深度 $d$ 决策树的 Fourier $\ell_1$ 范数至多等于叶子数 $\le2^d$。（若某路径上坐标被重复查询，则相应指示多项式可能恒为 $0$ 或次数下降，此时只能得 $\deg(f)\le d$ 与每条路径指示的 $\ell_1$ 范数 $\le1$。）

  这给出「计算复杂度 $\Rightarrow$ 谱结构」：浅决策树 $\Rightarrow$ 低次、低影响、少数相关坐标。

### 6.4.7 低次逼近学习与 Goldreich–Levin 算法

**（1）低次算法（Low-degree algorithm）**。设定：查询访问 $f:\{0,1\}^n\to\{-1,1\}$，已知 $f$ 在 $\ell_2$ 意义下近似 $d$ 次：$W^{>d}[f]\le\varepsilon_0^2$。

1. **枚举频率集**：令 $\mathcal F_d=\{S\subseteq[n]:|S|\le d\}$，$N=|\mathcal F_d|=\sum_{k=0}^d\binom nk\le(en/d)^d=O(n^d)$（$1\le d\le n$；$d=0$ 时 $N=1$；$d$ 常数时为 $n$ 的多项式）。

2. **经验估计**：对每个 $S\in\mathcal F_d$，独立均匀采样 $m$ 个点 $x^{(1)},\dots,x^{(m)}$，用经验平均 $\widetilde{\widehat f}(S)=\frac1m\sum_{j=1}^mf(x^{(j)})\chi_S(x^{(j)})$ 估计 $\widehat f(S)$。

3. **输出**：$\widetilde f(x)=\sum_{|S|\le d}\widetilde{\widehat f}(S)\chi_S(x)$（若要求布尔输出，取 $\mathrm{sgn}(\widetilde f(x))$，并约定平局 $\mathrm{sgn}(0)=+1$）；查询访问可用同一批样本。

**分析**：每个 $f(x)\chi_S(x)\in[-1,1]$，由 Hoeffding 不等式与并集界，取 $\eta=\varepsilon/\sqrt N$、样本数 $m=O(\eta^{-2}\log(N/\delta))=O(\frac{N}{\varepsilon^2}\log\frac N\delta)$ 可使所有 $S\in\mathcal F_d$ 同时满足 $|\widetilde{\widehat f}(S)-\widehat f(S)|\le\eta$（概率 $\ge1-\delta$）。于是 $\|f-\widetilde f\|_2^2=\sum_{|S|\le d}(\widehat f(S)-\widetilde{\widehat f}(S))^2+\sum_{|S|>d}\widehat f(S)^2\le N\eta^2+\varepsilon_0^2=\varepsilon^2+\varepsilon_0^2$。复用同一批样本时，总查询（样本）数为 $m=O(\frac{N}{\varepsilon^2}\log\frac N\delta)$，计算时间为 $O(m\cdot N)=O(\frac{N^2}{\varepsilon^2}\log\frac N\delta)=\mathrm{poly}(n^d,\frac1\varepsilon,\log\frac1\delta)$。它利用了「低次 $\Rightarrow$ 频率个数受限（$O(n^d)$）$\Rightarrow$ 均匀采样同时估计所有系数」。

> **易错**：低次算法的**样本数（查询数）**是 $O(N\varepsilon^{-2}\log(N/\delta))$，但**计算时间**是 $O(N^2\varepsilon^{-2}\log(N/\delta))$（每个样本要计算 $N$ 个 $\chi_S(x)$ 并累加，共 $m\cdot N$ 次运算）；两者相差一个 $N$ 因子，写复杂度时切勿把查询复杂度当成运行时间。

**（2）Goldreich–Levin 算法（寻找所有重 Fourier 系数）**。目标：查询访问 $f:\{0,1\}^n\to\{-1,1\}$ 与阈值 $0<\tau\le1$，用 $\mathrm{poly}(n,1/\tau)$ 次查询以概率至少 $1-\delta$ 找出所有 $|\widehat f(S)|\ge\tau$ 的 $S$（不依赖 $d$）。

- **核心引理（前缀 Fourier 权重的无偏估计）**：对 $I\subseteq[n]$、$A\subseteq I$，令 $\rho(I,A)=\sum_{S:\ S\cap I=A}\widehat f(S)^2$。独立均匀采样 $x\in\{0,1\}^{[n]\setminus I}$ 与 $y,y'\in\{0,1\}^{I}$，则 $Z=f(x,y)f(x,y')\chi_A(y)\chi_A(y')$ 满足 $\mathbb E[Z]=\rho(I,A)$。

- **证明思路**：代入 $f(x,y)=\sum_S\widehat f(S)\chi_{S\setminus I}(x)\chi_{S\cap I}(y)$；对 $y,y'$ 的期望各给出 $\mathbb E_y[\chi_{S\cap I}(y)\chi_A(y)]=\delta_{S\cap I,A}$（正交性），对 $x$ 给出 $\delta_{S\setminus I,T\setminus I}$；合起来只剩 $S=T$ 且 $S\cap I=A$ 的项，恰为 $\rho(I,A)$。因 $|Z|=1$，重复 $m=O(\tau^{-4}\log(n/(\delta\tau^2)))$ 次取平均即可用 Hoeffding 以加性误差 $\tau^2/4$、失败概率 $\le\delta/n$ 估计单个 $\rho$，并由并集界对全部 $O(n/\tau^2)$ 个估计同时成立。

- **逐比特分枝算法**：初始化 $\mathcal L_0=\{\varnothing\}$（空模式，$\rho(\varnothing,\varnothing)=1$）。对 $k=1,2,\dots,n$：对每个候选模式 $A\subseteq[k-1]$，分别估计 $\rho([k],A)$（第 $k$ 位取 $0$）与 $\rho([k],A\cup\{k\})$（第 $k$ 位取 $1$）；保留估计值 $\ge\tau^2/2$ 的分支，得 $\mathcal L_k$，并把每个列表截断为至多 $\lfloor4/\tau^2\rfloor$ 个模式，一旦溢出即中止报错（高概率不发生）。终止时 $\mathcal L_n$ 含所有满足 $\widehat f(S)^2=\rho([n],S)\ge\tau^2$ 的 $S$，即所有 $|\widehat f(S)|\ge\tau$ 的 $S$。

- **正确性与复杂度**：若 $|\widehat f(S)|\ge\tau$，则每个前缀 $A=S\cap[k]$ 满足 $\rho([k],A)\ge\widehat f(S)^2\ge\tau^2$，估计误差 $<\tau^2/4$ 时不被剪枝，故不漏。候选数：对固定 $k$，$\sum_A\rho([k],A)=\sum_S\widehat f(S)^2=1$，故 $\rho([k],A)\ge\tau^2/4$ 的模式至多 $4/\tau^2$ 个，截断上限 $\lfloor4/\tau^2\rfloor$ 以高概率不被触及，列表大小始终 $O(1/\tau^2)$。总查询数 $O\!\left(n\cdot\frac1{\tau^2}\cdot\frac1{\tau^4}\log\frac{n}{\delta\tau^2}\right)=O\!\left(n\tau^{-6}\log\frac{n}{\delta\tau^2}\right)=\mathrm{poly}(n,\frac1\tau)$，以概率至少 $1-\delta$ 成功。

- **与低次算法对比**：低次算法枚举 $\sum_{k\le d}\binom nk$ 个低频系数，复杂度 $\mathrm{poly}(n^d,1/\varepsilon)$，适合 $d$ 小；Goldreich–Levin 不枚举所有系数，而是用随机子集查询估计前缀权重并分枝，只花 $\mathrm{poly}(n,1/\tau)$ 找出全部重系数。两者都把 Fourier 系数转化为可由均匀随机查询无偏估计的量（$f\chi_S$ 或 $f(x,y)f(x,y')\chi_A(y)\chi_A(y')$）。

---

## 本章核心定理与公式速查表

| 主题 | 条件 | 结论 / 公式 |
|---|---|---|
| 马尔可夫性 | $P(x,y)\ge0$，行和为 $1$ | 对一切正概率历史 $\Pr[X_{t+1}=y\mid X_0=x_0,\dots,X_t=x]=P(x,y)$；分布为行向量时 $p_t=p_0P^t$（列向量时 $p_t=(P^\top)^tp_0$）；$P^{t+s}=P^tP^s$ |
| 首次步分析 | $y\ne x$ | $h(y)=\sum_zP(y,z)h(z)$，$h(x)=1$；$t(y)=1+\sum_zP(y,z)t(z)$，$t(x)=0$ |
| 赌徒破产 | $\{0,\dots,N\}$ 两端吸收，$p+q=1$，$0<p<1$ | $h_i=\frac{1-(q/p)^i}{1-(q/p)^N}$（$p\ne q$），$h_i=\frac iN$（$p=q$）；$p=0$ 时 $h_i=\mathbf 1_{\{i=N\}}$；公平期望时间 $e_i=i(N-i)$ |
| 半直线随机游走 | $0$ 吸收（或 $0$ 反射），$i\ge1$ 对称 | 命中 $0$ 概率 $1$，但 $\mathbb E_1[\tau_0]=\infty$（反射边界或 $\mathbb Z$ 上为零常返） |
| 优惠券收集 | $n$ 种均匀独立 | $\mathbb E[T]=nH_n=n\ln n+O(n)$；$\Pr[T>t]\le ne^{-t/n}$ |
| 稳态分布 | 有限不可约链 | 存在唯一 $\pi$，$\pi(x)>0$，$\pi P=\pi$ |
| Kac 公式 | 有限不可约链 | $\pi(x)=\dfrac{1}{\mathbb E_x[\tau_x^+]}=\dfrac1{m_x}$ |
| 时间反演 | $\pi$ 稳态、$\pi(x)>0$ | $P^*(x,y)=\dfrac{\pi(y)P(y,x)}{\pi(x)}$；$P^*=P\iff$ 细致平衡 |
| 细致平衡 | $\pi(x)P(x,y)=\pi(y)P(y,x)$，$\pi(x)\ge0$，$\sum_x\pi(x)=1$ | 推出 $\pi$ 为稳态；生灭链 $\pi(i)=\pi(0)\prod_{j<i}\frac{p_j}{q_{j+1}}$ |
| 遍历收敛 | 有限、不可约、非周期 | $P^t(x,y)\to\pi(y)$，几何速度 |
| 惰性链 | $P_{\mathrm{lazy}}=\frac12(I+P)$ | 非周期；稳态不变；特征值 $\frac{1+\lambda}{2}$；$P_{\mathrm{lazy}}^t=2^{-t}\sum_k\binom tkP^k$ |
| Metropolis–Hastings | 提议 $Q$，目标 $\pi$ | $\alpha(x,y)=\min\{1,\frac{\pi(y)Q(y,x)}{\pi(x)Q(x,y)}\}$；对称时 $\min\{1,\frac{\pi(y)}{\pi(x)}\}$；满足细致平衡 |
| 混合时间 | 有限状态空间、不可约、非周期、$0<\varepsilon<1$ | $t_{\mathrm{mix}}(\varepsilon)=\min\{t:\max_x\mathrm{TV}(P^t(x,\cdot),\pi)\le\varepsilon\}$ |
| 耦合不等式 | 合并型耦合 | $\mathrm{TV}(P^t(x,\cdot),P^t(y,\cdot))\le\Pr[\tau_{\mathrm{couple}}>t]$；$\max_x\mathrm{TV}(P^t(x,\cdot),\pi)\le\max_{x,y}\Pr[\tau_{\mathrm{couple}}>t]$ |
| 环图惰性游走 | 合并型耦合，相遇前差值 $\pm1$ | $\max_{x,y}\mathbb E_{(x,y)}[\tau_{\mathrm{couple}}]\le n^2/4$，$t_{\mathrm{mix}}(\varepsilon)\le\frac{n^2}{4\varepsilon}=O(n^2/\varepsilon)$ |
| 超立方体惰性游走 | 共同坐标刷新 = 优惠券收集 | $\Pr[\tau_{\mathrm{couple}}>t]\le ne^{-t/n}$；$t_{\mathrm{mix}}(\varepsilon)\le\lceil n\ln\frac n\varepsilon\rceil$；固定 $\varepsilon$ 时 $O(n\log n)$ |
| 特征正交性 | 有限 Abel 群 $G$，$\chi\ne\mathbf 1$ | $\mathbb E_x[\chi(x)]=0$；$\langle\chi,\psi\rangle=\delta_{\chi,\psi}$（期望约定） |
| Fourier 展开 | 约定 B（期望型） | $f(x)=\sum_\chi\widehat f_{\mathrm B}(\chi)\chi(x)$，$\widehat f_{\mathrm B}(\chi)=\mathbb E_x[f\overline\chi]$ |
| 约定 A（求和型） | $\widehat f_{\mathrm A}=\sum_xf\overline\chi$ | $f(x)=\frac1{\lvert G\rvert}\sum_\chi\widehat f_{\mathrm A}(\chi)\chi(x)$；$\sum_x\lvert f\rvert^2=\frac1{\lvert G\rvert}\sum_\chi\lvert\widehat f_{\mathrm A}\rvert^2$ |
| 均值/方差/协方差 | 约定 B，均匀 $x$ | $\mathbb E f=\widehat f(\mathbf 1)$，$\mathrm{Var}(f)=\sum_{\chi\ne1}\lvert\widehat f(\chi)\rvert^2$，$\mathrm{Cov}(f,g)=\sum_{\chi\ne1}\widehat f\overline{\widehat g}$ |
| 卷积与两次变换 | 约定 A / 约定 B | $\widehat{f*g}=\widehat f\widehat g$；$\widehat{\widehat f}=\lvert G\rvert f(-x)$（A）或 $\frac1{\lvert G\rvert}f(-x)$（B） |
| 独立和与随机平移 | $X\sim P,Y\sim Q$ 独立；固定平移 $a$ | $\widehat{P*Q}=\widehat P\widehat Q$；$\widehat{T_aP}(\chi)=\overline{\chi(a)}\widehat P(\chi)$（随机平移则由卷积给出） |
| 分布 TV 上界 | $U_G$ 均匀，约定 A | $\mathrm{TV}(P,U_G)\le\frac12\sqrt{\sum_{\chi\ne\mathbf 1}\lvert\widehat P(\chi)\rvert^2}$ |
| 偶校验分布 | $n\ge2$，$P=U_{\{x:\oplus x_i=0\}}$ | 边缘均匀，联合不均匀；$\widehat P([n])=1$，其余非平凡为 $0$；$\mathrm{TV}=\frac12$ |
| Legendre 子串 | $Q_S$ 次数 $\le\ell$ 非平方 | $\lvert\widehat P(S)\rvert\le\frac{\ell}{\sqrt p}+O(\frac{\ell}{p})$；$\ell\le c\log_2p$（固定 $0<c<1$）时 $\mathrm{TV}=O(\ell p^{-(1-c)/2})=p^{-\Omega(1)}$ |
| BLR 检验 | $f:\{0,1\}^n\to\{\pm1\}$ | $\Pr[\text{接受}]=\frac12+\frac12\sum_S\widehat f(S)^3$；拒绝概率 $\delta\Rightarrow$ 距某 $\chi_{S_0}$ 至多 $\delta$ |
| 自纠错 | $f$ 距 $\chi_{S_0}$ 为 $\varepsilon<\frac14$ | 随机 $z$：$f(x\oplus z)f(z)=\chi_{S_0}(x)$ 以概率 $\ge1-2\varepsilon$；多数表决 $O((1-4\varepsilon)^{-2}\log\frac1\eta)$ 次 |
| 离散导数与影响 | $D_i\chi_S=\mathbf 1_{i\in S}\chi_{S\setminus\{i\}}$ | $\mathrm{Inf}_i[f]=\sum_{S\ni i}\widehat f(S)^2=\mathbb E[(D_if)^2]$；$\mathbf I[f]=\sum_S\lvert S\rvert\widehat f(S)^2\le s(f)$ |
| 单调函数 | $g:\{0,1\}^n\to\{0,1\}$ 单调，$f=(-1)^g$ | $\widehat f(\{i\})=\mathrm{Inf}_i[g]\ge0$，$\mathbf I[g]=\sum_i\widehat f(\{i\})$ |
| 噪声算子/稳定性 | $T_\rho\chi_S=\rho^{\lvert S\rvert}\chi_S$ | $\mathrm{Stab}_\rho[f]=\sum_S\rho^{\lvert S\rvert}\widehat f(S)^2$；$\Pr[f(x)=f(y)]=\frac12+\frac12\mathrm{Stab}_\rho[f]$ |
| 噪声敏感度 | $\varepsilon$-翻转噪声，$\rho=1-2\varepsilon$ | $\mathrm{NS}_\varepsilon[f]=\frac12\sum_S(1-(1-2\varepsilon)^{\lvert S\rvert})\widehat f(S)^2$ |
| Nisan–Szegedy | 布尔 $f$，$\deg(f)=d$ | 相关坐标数 $\le d2^{d-1}$；每个相关坐标 $\mathrm{Inf}_i[f]\ge2^{1-d}$ |
| 随机限制 | 固定 $F$ 为 $a$，$a\sim U(\{-1,1\}^F)$ | $\widehat{f_{F\to a}}(T)=\sum_{U\subseteq F}\widehat f(T\cup U)\chi_U(a)$；当 $a$ 在 $\{-1,1\}^F$ 上均匀时 $\mathbb E_a[\widehat{f_{F\to a}}(T)^2]=\sum_{U\subseteq F}\widehat f(T\cup U)^2$ |
| 低次算法 | $f$ 近似 $d$ 次，$N=O(n^d)$ | 复用同批均匀样本同时估计全部 $\widehat f(S)$：样本数 $O(N\varepsilon^{-2}\log(N/\delta))$，计算时间 $O(N^2\varepsilon^{-2}\log(N/\delta))$ |
| Goldreich–Levin | 查询访问 $f$，阈值 $0<\tau\le1$ | 估计 $\rho(I,A)$ 并逐比特分枝（列表截断为 $\lfloor4/\tau^2\rfloor$，溢出即中止），$O(n\tau^{-6}\log(n/(\delta\tau^2)))=\mathrm{poly}(n,1/\tau)$ 次查询以概率 $\ge1-\delta$ 找出所有 $\lvert\widehat f(S)\rvert\ge\tau$ |
