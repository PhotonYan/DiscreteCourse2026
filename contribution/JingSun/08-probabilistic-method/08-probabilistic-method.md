# 第八部分：概率方法

## 8.1 基础概率方法与一阶矩方法（First Moment Method）

| **核心结论** |
| :--- |
| 对非负整数随机变量 $X$ 有 $\Pr[X\ge1]\le\mathbb E[X]$，故 $\mathbb E[X]<1\Rightarrow\Pr[X=0]>0$。由此得 $R(k,k)>2^{k/2-1}$、EKR 定理 $\lvert\mathcal F\rvert\le\binom{n-1}{k-1}$、Bollobás 集合对不等式 $m\le\binom{k+l}{k}$、无和子集 $\lvert A\rvert>\lvert B\rvert/3$，以及竞赛图的 Hamilton 路、Hamilton 圈与 $S_k$ 性质。 |

- **概率方法（Probabilistic Method）**：在有限概率空间上随机选取对象。若 $\Pr[E]>0$，则存在满足 $E$ 的对象；若 $\mathbb E[X]\ge a$（或 $\le a$），则存在样本使 $X\ge a$（或 $\le a$）。
- **一阶矩方法（First Moment Method）**：对非负整数随机变量 $X$，由 Markov 不等式

$$
\Pr[X\ge1]\le\mathbb E[X].
$$

于是 $\mathbb E[X]<1\Rightarrow\Pr[X=0]\ge1-\mathbb E[X]>0$；更一般地，$\mathbb E[X]\to0\Rightarrow\Pr[X=0]\to1$。

- **坏结构计数**：令 $X$ 为随机对象中坏结构的个数，则 $\mathbb E[X]<1$ 保证存在无坏结构的对象；$\mathbb E[X]\to0$ 给出坏结构消失的渐近结论。

> **关键区别**：若无上界约束（如 $0\le X\le M$ 时仍有 $\Pr[X>0]\ge\mathbb E[X]/M$），仅靠期望只能给出 $\Pr[X\ge1]$ 的上界，无法推出普遍的定量正下界；一般情形的定量正下界常借助二阶矩（Paley–Zygmund）等高阶信息。

> **易错**：$\mathbb E[X]\to\infty$ 不能推出 $\Pr[X>0]\to1$。例如 $X=n^2$ 以概率 $1/n$ 取值、否则为 $0$，则 $\mathbb E[X]=n\to\infty$ 而 $\Pr[X>0]=1/n\to0$。一阶矩只证存在性，不直接给出构造。

### 随机图模型

- **$G(n,p)$**：$n$ 个顶点，每条边独立地以概率 $p$ 出现，各边指示变量相互独立。
- **$G(n,m)$**：从全部 $\binom n2$ 条边中均匀随机选取 $m$ 条。
- 以下期望计算以 $G(n,p)$ 为主；两种模型在渐近计数中常互相转化。

### Ramsey 数

- **定义（Ramsey Number，$R(k,l)$）**：使任意红蓝染色的 $K_N$ 必含红色 $K_k$ 或蓝色 $K_l$ 的最小整数 $N$。
- **上界递推**：对 $k,l\ge2$，

$$
R(k,l)\le R(k-1,l)+R(k,l-1)\le\binom{k+l-2}{k-1}.
$$

1. 取 $N=R(k-1,l)+R(k,l-1)$ 及任意顶点 $v$。若 $v$ 的红邻点不少于 $R(k-1,l)$，其中由归纳假设含红色 $K_{k-1}$ 或蓝色 $K_l$，前者与 $v$ 合成红色 $K_k$；否则红邻点少于 $R(k-1,l)$，蓝邻点至少 $R(k,l-1)$，同理得红色 $K_k$ 或含 $v$ 的蓝色 $K_l$。
2. 递推反复展开即得 $\binom{k+l-2}{k-1}$。

- **Erdős 下界**：对 $k\ge3$，在 $G(n,1/2)$ 中令 $X$ 为 $k$-团个数与 $k$-独立集个数之和。每个 $k$-集为团的概率为 $2^{-\binom k2}$，故

$$
\mathbb E[X]=2\binom nk2^{-\binom k2}\le\frac{2n^k}{k!}2^{-\frac{k(k-1)}{2}}.
$$

取 $n=\lfloor2^{k/2}\rfloor$，则 $n^k\le2^{k^2/2}$，得

$$
\mathbb E[X]\le\frac{2^{k/2+1}}{k!}<1\qquad(k\ge3),
$$

其中 $k=3$ 时右端约为 $0.943$，且比值随 $k$ 递减。故存在 $G(n,1/2)$ 既无 $k$-团又无 $k$-独立集，即 $R(k,k)>n=\lfloor2^{k/2}\rfloor\ge2^{k/2-1}$。精细的 Stirling 估计给出

$$
R(k,k)\ge(1+o(1))\frac{k}{e\sqrt2}\,2^{k/2},
$$

结合上界 $R(k,k)\le\binom{2k-2}{k-1}\le4^k$，得 $R(k,k)=2^{\Theta(k)}$。

> **易错**：$G(n,1/2)$ 中只数 $k$-团会漏掉 $k$-独立集（补图中的团），必须同时计入因子 $2$；且只有 $\mathbb E[X]<1$ 直接推出存在染色，$\mathbb E[X]=\Theta(1)$ 仅给概率上界。

### 集合交问题

- **Erdős–Ko–Rado 定理（EKR）**：设 $1\le k\le n/2$，若 $\mathcal F\subseteq\binom{[n]}{k}$ 两两相交，则

$$
\lvert\mathcal F\rvert\le\binom{n-1}{k-1}.
$$

- **下界构造**：取固定元素 $1$，令 $\mathcal F=\{S\in\binom{[n]}{k}:1\in S\}$，则 $\lvert\mathcal F\rvert=\binom{n-1}{k-1}$ 且两两相交。
- **Katona 圆周随机排列法**：

1. 将 $[n]$ 均匀随机排成一圆周，考察圆周上 $n$ 条长为 $k$ 的连续弧。
2. 令 $X$ 为属于 $\mathcal F$ 的弧数。每条弧的顶点集是均匀随机的 $k$-子集，故 $\mathbb E[X]=n\lvert\mathcal F\rvert/\binom nk$。
3. 因 $k\le n/2$，圆周上两两相交的长为 $k$ 的弧至多 $k$ 条（固定其中一条弧后，其余与其相交的弧可配成 $k-1$ 对互不相交的弧，每对至多取一条，故总共至多 $1+(k-1)=k$ 条），即 $X\le k$。
4. 取期望得 $n\lvert\mathcal F\rvert/\binom nk\le k$，即

$$
\lvert\mathcal F\rvert\le\frac{k}{n}\binom nk=\binom{n-1}{k-1}.
$$

> **关键区别**：当 $n>2k$ 时 EKR 的极值族恰为星形族（含固定元素的全体 $k$-集）；而边界情形 $n=2k$ 时，从每对互补 $k$-集中任取其一均取到等号。上界通过随机圆周排列把集合族问题化为期望计数，关键是每个 $k$-集作为随机弧出现的概率相同。

### Bollobás 集合对不等式

- **设定**：$(A_1,B_1),\dots,(A_m,B_m)$ 满足 $\lvert A_i\rvert=k$、$\lvert B_i\rvert=l$、$A_i\cap B_i=\varnothing$，且 $i\ne j\Rightarrow A_i\cap B_j\ne\varnothing$。则

$$
m\le\binom{k+l}{k}.
$$

- **证明**：令 $X=\bigcup_{i=1}^m(A_i\cup B_i)$，在 $X$ 上取均匀随机全序。

1. 记 $E_i$ 为“$A_i$ 中元素全排在 $B_i$ 中元素之前”。在 $A_i\cup B_i$ 的相对次序中 $A_i$ 占据 $\binom{k+l}{k}$ 个位置等可能，故 $\Pr[E_i]=\binom{k+l}{k}^{-1}$。
2. 若 $i\ne j$，取 $a\in A_i\cap B_j$ 与 $b\in A_j\cap B_i$。$E_i$ 给出 $a<b$（$a\in A_i$，$b\in B_i$），$E_j$ 给出 $b<a$，矛盾。故 $E_1,\dots,E_m$ 两两互斥。
3. 于是 $1\ge\Pr[\bigcup_{i=1}^mE_i]=\sum_{i=1}^m\Pr[E_i]=m/\binom{k+l}{k}$，即 $m\le\binom{k+l}{k}$。

### 无和集

- **定义（Sum-free Set）**：$A\subseteq\mathbb Z$ 满足 $a,b\in A\Rightarrow a+b\notin A$（允许 $a=b$）。
- **Erdős 定理**：任意有限非空 $B\subset\mathbb Z\setminus\{0\}$ 存在无和子集 $A\subseteq B$ 满足

$$
\lvert A\rvert>\frac{\lvert B\rvert}{3}.
$$

- **证明**：

1. 取素数 $p=3k+2>\max_{b\in B}\lvert b\rvert$，令 $I=\{k+1,\dots,2k+1\}\subseteq\mathbb Z_p$，则 $\lvert I\rvert=k+1$。两个 $I$ 中元素之和落在 $[2k+2,4k+2]$，模 $p=3k+2$ 后属于 $[2k+2,3k+1]\cup[0,k]$，与 $I$ 不交，故 $I$ 在 $\mathbb Z_p$ 中无和。
2. 均匀随机取 $x\in\mathbb Z_p^\times$，令 $A_x=\{b\in B:xb\bmod p\in I\}$。因 $p>\max_{b\in B}\lvert b\rvert$，每个 $b\in B$ 非零，$xb\bmod p$ 均匀遍历 $\mathbb Z_p^\times$，故

$$
\Pr[xb\bmod p\in I]=\frac{\lvert I\rvert}{p-1}=\frac{k+1}{3k+1}>\frac13.
$$

3. 由期望线性性，$\mathbb E[\lvert A_x\rvert]=\sum_{b\in B}\Pr[xb\bmod p\in I]=\frac{k+1}{3k+1}\lvert B\rvert>\lvert B\rvert/3$，故存在 $x$ 使 $\lvert A_x\rvert>\lvert B\rvert/3$。
4. 验证无和：若 $a,b,c\in A_x$ 且 $a+b=c$，则 $xa\bmod p,xb\bmod p\in I$ 且 $xc\equiv xa+xb\pmod p$，由 $I$ 在 $\mathbb Z_p$ 中无和得 $xc\bmod p\notin I$，与 $c\in A_x$ 矛盾。

> **易错**：必须强调 $I$ 在 $\mathbb Z_p$ 中无和（模 $p$ 后的区间 $[0,k]$ 需单独排除）；$x$ 取自 $\mathbb Z_p^\times$ 而非 $\mathbb Z_p$，才能让 $xb\bmod p$ 在 $p-1$ 个非零元上均匀分布。

### 竞赛图

- **定义（Tournament）**：对完全图每条边任选方向，使任意两点间恰有一条有向边。
- **多 Hamilton 路**：均匀随机定向每条边，固定顶点排列构成有向 Hamilton 路的概率为 $2^{-(n-1)}$，故

$$
\mathbb E[\text{有向 Hamilton 路数}]=n!\,2^{-(n-1)},
$$

存在 $n$ 点竞赛图含至少 $n!/2^{n-1}$ 条有向 Hamilton 路。

- **多 Hamilton 圈**：对 $n\ge3$，共 $(n-1)!$ 个有向循环排列，每个指定有向圈的 $n$ 条边方向都匹配的概率为 $2^{-n}$，故存在竞赛图含至少 $(n-1)!/2^n$ 条有向 Hamilton 圈。
- **$S_k$ 性质**：要求顶点数 $n\ge k$，且对任意 $k$-元顶点集 $T$，存在 $u\notin T$ 使 $u\to t$ 对一切 $t\in T$ 成立。记满足 $S_k$ 的竞赛图最小点数为 $f(k)$（在 $n\ge k$ 中取最小）。
- **上界**：随机竞赛图中，固定 $T$ 后每个 $u\notin T$ 同时支配 $T$ 的概率为 $2^{-k}$。由并集界

$$
\Pr[\text{失效}]\le\binom nk(1-2^{-k})^{n-k}<n^ke^{-(n-k)2^{-k}}.
$$

取 $n=Ck^22^k$，则 $(n-k)2^{-k}\sim Ck^2$ 而 $k\ln n=O(k^2)$，$C$ 充分大时上式趋于 $0$，故 $f(k)=O(k^22^k)$。

- **下界**：对 $k$ 归纳证 $f(k)\ge2^{k+1}-1$。$f(1)=3$（2 点竞赛图不满足 $S_1$，3 点有向圈满足）。设 $f(k-1)\ge2^k-1$，取满足 $S_k$ 的 $n$ 点竞赛图（$n\ge k$）及任意顶点 $v$，令 $A=N^-(v)$。先证 $\lvert A\rvert\ge k-1$：从 $S=\{v\}$ 出发，只要 $\lvert S\rvert\le k-1$，将其任意扩充为 $k$-集 $T\supseteq S$ 并应用 $S_k$，得新顶点 $u\notin T$ 支配 $T$，从而 $u\in A\setminus S$，将 $u$ 加入 $S$，重复 $k-1$ 次即得 $\lvert A\rvert\ge k-1$。再对任意 $X\subseteq A$ 且 $\lvert X\rvert=k-1$，由 $S_k$ 存在 $u\notin X\cup\{v\}$ 支配 $X\cup\{v\}$；因 $u\to v$ 有 $u\in A$、$u\notin X$。故 $A$ 满足 $S_{k-1}$，$\lvert A\rvert\ge f(k-1)$。对所有 $v$ 求和：

$$
\frac{n(n-1)}{2}=\sum_{v\in V}d^-(v)\ge nf(k-1)\implies n\ge2f(k-1)+1\ge2^{k+1}-1.
$$

> **关键区别**：Hamilton 路与 Hamilton 圈由一阶矩直接得到；$S_k$ 上界用并集界处理 $\binom nk$ 个 $k$-集，下界利用“每个顶点的入邻域仍满足 $S_{k-1}$”的归纳结构与平均入度。

---

## 8.2 修正法（Alteration Method）

| **核心结论** |
| :--- |
| 先随机构造，再对每个坏结构做局部修改：存在不含 $k\times k$ 全 $1$ 子矩阵的 $n\times n$ $01$ 矩阵，含 $\Omega(n^{2-\frac{2}{k+1}})$ 个 $1$；对任意整数 $k,l\ge3$，存在围长至少 $l$ 且色数至少 $k$ 的图。 |

- **修正法（Alteration Method）**：随机生成对象使期望规模足够大；若出现坏结构，对每个坏结构仅做局部修正（删元素、删顶点或删边），最后对修正后的规模取期望并优化随机参数。
- **期望扣除**：若随机对象期望含 $M$ 个元素、期望有 $T$ 个坏结构，每个坏结构至多删去 $r$ 个元素，则存在对象剩余至少 $M-rT$ 个元素；只需 $M-rT>0$。

> **关键区别**：一阶矩通常回答“是否存在某种染色或子集”；修正法回答“是否存在规模达到某下界的对象”，代价是必须从随机构造中扣除坏结构的期望数量。

### 不含全 $1$ 子矩阵的 $01$ 矩阵

- **结论（Zarankiewicz 型下界）**：对任意整数 $k\ge2$，存在 $n\times n$ 的 $01$ 矩阵不含 $k\times k$ 全 $1$ 子矩阵，且 $1$ 的个数为 $\Omega(n^{2-\frac{2}{k+1}})$。
- **证明**：

1. 独立地以概率 $p$ 将每个位置填 $1$，否则填 $0$。令 $X$ 为全 $1$ 的 $k\times k$ 子矩阵个数（按行集与列集计），则 $\mathbb E[\text{1 的个数}]=n^2p$，$\mathbb E[X]=\binom nk^2p^{k^2}$。
2. 对每个全 $1$ 的 $k\times k$ 子矩阵删去其中一个 $1$。不同坏子矩阵可能共享 $1$，但总删除次数至多为 $X$，故剩余 $1$ 的个数至少为“$1$ 的个数 $-X$”，取期望得

$$
\mathbb E[\text{剩余 1 的个数}]\ge n^2p-\binom nk^2p^{k^2}.
$$

3. 取 $p=cn^{-\frac{2}{k+1}}$（$c>0$ 待定）。由 $\binom nk\le n^k/k!$ 得

$$
\binom nk^2p^{k^2}\le\frac{n^{2k}}{(k!)^2}c^{k^2}n^{-\frac{2k^2}{k+1}}=\frac{c^{k^2}}{(k!)^2}n^{\frac{2k}{k+1}},\qquad n^2p=c\,n^{\frac{2k}{k+1}}.
$$

4. 取 $c$ 充分小使 $c^{k^2}/(k!)^2\le c/2$，则 $\mathbb E[\text{剩余 1 的个数}]\ge\frac c2n^{\frac{2k}{k+1}}=\frac c2n^{2-\frac{2}{k+1}}$，故存在所求矩阵，$1$ 的个数为 $\Omega(n^{2-\frac{2}{k+1}})$。

> **易错**：$p$ 的平衡条件为 $n^2p\asymp n^{2k}p^{k^2}$，即 $p=\Theta(n^{-\frac{2}{k+1}})$；删去 $1$ 可能重复作用于同一位置，但重复删除只会低估剩余 $1$ 的个数，期望下界仍有效。

### Erdős 大围长高色数定理

- **围长（Girth）**：图 $G$ 的最短环长记为 $g(G)$，无环时约定 $g(G)=\infty$。
- **定理**：对任意整数 $k,l\ge3$，存在有限图 $G$ 满足 $g(G)\ge l$ 且 $\chi(G)\ge k$。
- **证明（删点法）**：取 $0<\theta<1/l$，令 $p=n^{\theta-1}$，在 $G=G(n,p)$ 中估计短环数与独立数。

1. **短环数**：令 $X$ 为长度小于 $l$ 的环数。长度 $i$ 的环期望个数为 $\binom ni\frac{(i-1)!}{2}p^i\le n^ip^i$，故

$$
\mathbb E[X]\le\sum_{i=3}^{l-1}n^ip^i=\sum_{i=3}^{l-1}n^{\theta i}\le(l-2)n^{\theta(l-1)}=o(n)
$$

（因 $\theta(l-1)<1$）。由 Markov 不等式，充分大 $n$ 时 $\Pr[X\ge n/2]\le2\mathbb E[X]/n=o(1)<1/2$。
2. **独立数**：令 $a=\lceil\frac{3\ln n}{p}\rceil=\lceil3n^{1-\theta}\ln n\rceil$。对任意 $a$-顶点集 $S$，其独立的概率为 $(1-p)^{\binom a2}\le e^{-p\binom a2}$，由并集界

$$
\Pr[\alpha(G)\ge a]\le\binom na(1-p)^{\binom a2}\le\Big(ne^{-\frac{p(a-1)}{2}}\Big)^a.
$$

因 $p(a-1)/2\ge\frac32\ln n-O(1)$，括号内为 $O(n^{-1/2})=o(1)$，故 $\Pr[\alpha(G)\ge a]\to0$，充分大 $n$ 时小于 $1/2$。
3. **同时成立**：由并集界，存在图 $G_0$ 同时满足 $X<n/2$ 与 $\alpha(G_0)<a$。
4. **删点**：从 $G_0$ 的每个短环中删去一个顶点，共删去至多 $X<n/2$ 个顶点得 $G'$。于是

$$
\lvert V(G')\rvert>\frac n2,\qquad g(G')\ge l,\qquad \alpha(G')\le\alpha(G_0)<a.
$$

删点不增大独立数，故由 $\chi(G')\ge\lvert V(G')\rvert/\alpha(G')$ 得

$$
\chi(G')\ge\frac{\lvert V(G')\rvert}{\alpha(G')}>\frac{n}{2a}=\Omega\!\left(\frac{n^\theta}{\ln n}\right)\to\infty.
$$

取充分大 $n$ 使 $\chi(G')\ge k$，即得所求图 $G'$。

> **易错**：删点直接保证 $\alpha(G')\le\alpha(G_0)<a$ 且保持 $g(G')\ge l$，因而最简洁；若改用删边，$\chi\ge\lvert V\rvert/\alpha$ 依然恒成立，但须额外利用 $X=o(n)$ 推出 $\alpha(G')\le\alpha(G_0)+X=o(n)$ 才能控制独立数的增幅。

> **关键区别**：随机图 $G_0$ 只负责“短环少”和“独立数小”；最终高色数来自删点后图 $G'$ 的顶点数与独立数之比，而不是直接对随机图 $G_0$ 估计色数。

---

## 8.3 二阶矩方法（Second Moment Method）

| **核心结论** |
| :--- |
| 对 $X\ge0$ 且 $0<\mathbb E[X^2]<\infty$ 有 $\Pr[X>0]\ge(\mathbb E[X])^2/\mathbb E[X^2]$（Paley–Zygmund）与 $\Pr[X=0]\le\operatorname{Var}(X)/(\mathbb E[X])^2$（Chebyshev）；若 $X=\sum I_i$ 且 $\mathbb E[X]\to\infty$、$\Delta=o((\mathbb E[X])^2)$，则 a.a.s. $X>0$。由此得 $K_3$ 的阈值为 $n^{-1}$、$K_4$ 的阈值为 $n^{-2/3}$；Hardy–Ramanujan 定理给出 $\nu(x)=(1+o(1))\ln\ln n$。 |

- **二阶矩方法（Second Moment Method）**：用 $\mathbb E[X^2]$ 或 $\operatorname{Var}(X)$ 控制分布，得到存在性的正下界或集中于期望附近的高概率结论。
- **二阶矩不等式**：设 $X\ge0$、$0<\mathbb E[X]<\infty$ 且 $\operatorname{Var}(X)<\infty$，则

$$
\Pr[X>0]\ge\frac{(\mathbb E[X])^2}{\mathbb E[X^2]}\ge1-\frac{\operatorname{Var}(X)}{(\mathbb E[X])^2},
\qquad \Pr[X=0]\le\frac{\operatorname{Var}(X)}{(\mathbb E[X])^2}.
$$

- **证明**：由 Cauchy–Schwarz，$\mathbb E[X]=\mathbb E[X\mathbf 1_{X>0}]\le\sqrt{\mathbb E[X^2]\Pr[X>0]}$，平方即得第一式；结合 $\mathbb E[X^2]=\operatorname{Var}(X)+(\mathbb E[X])^2$ 得第二式；最后一式可由 Chebyshev 不等式 $\Pr[X=0]\le\Pr[\lvert X-\mathbb E[X]\rvert\ge\mathbb E[X]]\le\operatorname{Var}(X)/(\mathbb E[X])^2$（或直接由第二式）推出。
- **Chebyshev 集中性**：对 $0<\theta<1$，$\Pr[\lvert X-\mathbb E[X]\rvert\ge\theta\mathbb E[X]]\le\operatorname{Var}(X)/(\theta^2(\mathbb E[X])^2)$。故 $\operatorname{Var}(X)=o((\mathbb E[X])^2)$ 时 $X=(1+o(1))\mathbb E[X]$ 以概率 $1-o(1)$ 成立。
- **指示变量和的方差**：设 $X=\sum_{i=1}^mI_i$，则

$$
\operatorname{Var}(X)=\sum_{i=1}^m\operatorname{Var}(I_i)+2\sum_{i<j}\operatorname{Cov}(I_i,I_j).
$$

记 $\Delta=\sum_{(i,j):\,i\sim j}\Pr[I_i=I_j=1]$（对所有有序不独立对 $i\ne j$ 求和）。由 $\operatorname{Var}(I_i)\le\mathbb E[I_i]$ 与 $\operatorname{Cov}(I_i,I_j)=\Pr[I_i=I_j=1]-\mathbb E[I_i]\mathbb E[I_j]\le\Pr[I_i=I_j=1]$ 得

$$
\operatorname{Var}(X)\le\mathbb E[X]+\Delta.
$$

于是若 $\mathbb E[X]\to\infty$ 且 $\Delta=o((\mathbb E[X])^2)$，则 $\operatorname{Var}(X)=o((\mathbb E[X])^2)$，由二阶矩得 $\Pr[X>0]\to1$（渐近几乎必然成立，a.a.s.）。

> **关键区别**：一阶矩在 $\mathbb E[X]\to0$ 时给出 $\Pr[X=0]\to1$；二阶矩在 $\mathbb E[X]\to\infty$ 且 $\Delta=o((\mathbb E[X])^2)$ 时给出 $\Pr[X>0]\to1$。若 $\operatorname{Var}(X)=\Theta((\mathbb E[X])^2)$，Paley–Zygmund 仍给出 $\Pr[X>0]=\Omega(1)$，但仅凭二阶矩无法推出概率趋于 $1$。

> **易错**：$\mathbb E[X]\to\infty$ 不能直接推出 $\Pr[X>0]\to1$，一个充分条件是证明 $\Delta=o((\mathbb E[X])^2)$（直接证 $\operatorname{Var}(X)=o((\mathbb E[X])^2)$ 同样充分）；在 $G(n,p)$ 中仅共享顶点不共享边的子图对相互独立（协方差为 $0$），真正须计入 $\Delta$ 的是至少共享一条边的配对，漏掉任何一类共享边结构都会低估方差。

### 随机图 $G(n,p)$ 中固定团的出现阈值

- **阈值函数（Threshold Function）**：单调递增性质 $\mathcal P$ 的阈值 $p^*(n)$ 满足 $p\ll p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to0$ 且 $p\gg p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to1$。

#### 三角形 $K_3$：$p^*(n)=n^{-1}$

- $X$ 为三角形数，则 $\mathbb E[X]=\binom n3p^3=\Theta(n^3p^3)$。
- **$p\ll n^{-1}$**：$\mathbb E[X]\to0$，由一阶矩 $\Pr[X\ge1]\to0$。
- **$p\gg n^{-1}$**：不独立的三角形对仅当共享一条边，共 $O(n^4)$ 对且联合出现概率 $p^5$，故

$$
\Delta=O(n^4p^5)=o(n^6p^6)=o((\mathbb E[X])^2).
$$

又 $\mathbb E[X]\to\infty$，由二阶矩 $\Pr[X\ge1]\to1$。

#### 四元团 $K_4$：$p^*(n)=n^{-2/3}$

- $\mathbb E[X]=\binom n4p^6=\Theta(n^4p^6)$，下侧由一阶矩得 $\Pr[X\ge1]\to0$。不独立的 $K_4$ 对分两类：

| 共享结构 | 对数 | 联合概率 |
| :--- | :--- | :--- |
| 2 点 1 边 | $O(n^6)$ | $p^{11}$ |
| 3 点 3 边 | $O(n^5)$ | $p^9$ |

- 当 $p\gg n^{-2/3}$ 时 $n^6p^{11}+n^5p^9=o(n^8p^{12})=o((\mathbb E[X])^2)$，二阶矩即得阈值 $n^{-2/3}$。

> **易错**：由于 $K_4$ 是完全图，任意共享 $3$ 个顶点的两个不同 $K_4$ 必然同时共享这 $3$ 个顶点之间的全部 $3$ 条边（不可能仅共享 $3$ 点 $2$ 边），故 $3$ 点重叠只对应 $3$ 点 $3$ 边一类。

> **一般结论**：对含至少一条边（$e(H)\ge1$）的固定图 $H$，平衡子图的阈值为 $n^{-v(H)/e(H)}$；一般非平衡图由最稠密子图控制，阈值为 $n^{-1/m(H)}$，其中 $m(H)=\max_{H'\subseteq H,\ v(H')\ge1}e(H')/v(H')$。

### Hardy–Ramanujan 定理

- **记号**：$\nu(x)=\#\{p:\ p\text{ 为素数且 }p\mid x\}$。
- **定理**：$X\sim U(\{1,\dots,n\})$，则几乎所有不超过 $n$ 的正整数满足 $\nu(x)=(1+o(1))\ln\ln n$；更强地，对任意 $\lambda=\lambda(n)\to\infty$ 且 $\lambda=o(\sqrt{\ln\ln n})$，

$$
\Pr\Big[\lvert\nu(X)-\ln\ln n\rvert\ge\lambda\sqrt{\ln\ln n}\Big]\to0.
$$

- **证明**：

1. **参数估计**：用 Mertens 估计 $\sum_{p\le n}\frac1p=\ln\ln n+O(1)$ 与 Chebyshev 上界 $\pi(n)=O(n/\ln n)$。
2. **指示变量**：令 $X_p=\mathbf 1_{p\mid X}$（$p\le n$），则 $\nu(X)=\sum_{p\le n}X_p$，且 $\Pr[X_p=1]=\frac{\lfloor n/p\rfloor}{n}\in(\frac1p-\frac1n,\frac1p]$。
3. **期望**：$\mathbb E[\nu(X)]=\sum_{p\le n}\frac{\lfloor n/p\rfloor}{n}=\sum_{p\le n}\frac1p+O(\pi(n)/n)=\ln\ln n+O(1)$。
4. **协方差**：对 $p<q$，

$$
\operatorname{Cov}(X_p,X_q)=\frac{\lfloor n/(pq)\rfloor}{n}-\frac{\lfloor n/p\rfloor}{n}\frac{\lfloor n/q\rfloor}{n}\le\frac{1}{pq}-\Big(\frac1p-\frac1n\Big)\Big(\frac1q-\frac1n\Big)\le\frac1n\Big(\frac1p+\frac1q\Big),
$$

$pq>n$ 时首项为 $0$ 更显然。故 $2\sum_{p<q}\operatorname{Cov}(X_p,X_q)\le\frac{2}{n}(\sum_{p\le n}\frac1p)\pi(n)=O(\frac{\ln\ln n}{\ln n})=o(1)$。
5. **方差上界**：由 $\operatorname{Var}(X_p)\le\mathbb E[X_p]$ 及上述协方差上界，得 $\operatorname{Var}(\nu(X))=\sum_{p\le n}\operatorname{Var}(X_p)+2\sum_{p<q}\operatorname{Cov}(X_p,X_q)\le\ln\ln n+O(1)$。
6. **二阶矩集中**：记 $L=\ln\ln n$，则 $\mathbb E[(\nu(X)-L)^2]=\operatorname{Var}(\nu(X))+(\mathbb E[\nu(X)]-L)^2\le L+O(1)$。对 $(\nu(X)-L)^2$ 用 Markov 不等式，对任意 $\lambda>0$，

$$
\Pr\big[\lvert\nu(X)-L\rvert\ge\lambda\sqrt L\big]\le\frac{L+O(1)}{\lambda^2 L}=\frac{1+O(1/\ln\ln n)}{\lambda^2},
$$

取 $\lambda\to\infty$ 且 $\lambda=o(\sqrt{\ln\ln n})$ 即得。

> **关键区别**：Hardy–Ramanujan 是“集中型”二阶矩应用（$F=\{\lvert X-\mathbb E[X]\rvert<\theta\mathbb E[X]\}$），用 Chebyshev；团阈值是“存在型”应用（$E=\{X>0\}$），用 Paley–Zygmund。

> **易错**：$\operatorname{Cov}(X_p,X_q)$ 不保证非负（可能为负），只需其上界 $\le\frac1n(\frac1p+\frac1q)$ 即可推出 $\operatorname{Var}(\nu(X))\le\ln\ln n+O(1)$；结合 $\mathbb E[\nu(X)]=\ln\ln n+O(1)$，方差 $O(\ln\ln n)$ 足以对任意固定 $\varepsilon>0$ 推出 $\Pr[\lvert\nu(X)-\ln\ln n\rvert\ge\varepsilon\ln\ln n]\to0$（且偏差尺度更细到 $O(\sqrt{\ln\ln n})$）。

### 简明附例

- **符号和向量**：对 $v_1,\dots,v_n\in\{-1,1\}^\ell$，均匀随机 $a\in\{-1,1\}^n$，令 $Z=\sum_{i=1}^na_iv_i$。则 $\mathbb E[\lVert Z\rVert_2^2]=n\ell$，故存在 $a$ 使 $\lVert Z\rVert_2\ge\sqrt{n\ell}$，也存在 $a$ 使 $\lVert Z\rVert_2\le\sqrt{n\ell}$。
- **中心二项式系数下界**：$S\sim\operatorname{Bin}(2n,1/2)$，$\operatorname{Var}(S)=n/2$。由 Chebyshev $\Pr[\lvert S-n\rvert<\sqrt n]\ge1/2$，区间内至多 $2\sqrt n+1$ 个整数点，故 $\binom{2n}{n}2^{-2n}\ge\frac{1}{2(2\sqrt n+1)}$。

---

## 8.4 单调图性质的阈值与连通性的尖锐阈值

| **核心结论** |
| :--- |
| 每个非平凡单调递增图性质 $\mathcal P$ 都有阈值函数 $p^*(n)$（Bollobás–Thomason）；$G(n,p)$ 连通性的尖锐阈值为 $p^*=\frac{\ln n}{n}$，任意固定概率水平间的窗口宽度为 $\Theta(1/n)$；三角形 $K_3$ 在 $p=c/n$（一般含边固定子图 $H$ 在 $p=c\,n^{-1/m(H)}$）处只有粗阈值，不出现 $0$-$1$ 跳变。 |

- **单调递增图性质（Monotone Increasing Property）**：$G\in\mathcal P$ 且 $G\subseteq G'\Rightarrow G'\in\mathcal P$（加边保持）。
- **阈值函数（Threshold Function）**：$p^*(n)$ 满足 $p\ll p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to0$ 且 $p\gg p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to1$。

### Bollobás–Thomason 定理

- **定理**：每个非平凡单调递增图性质 $\mathcal P$ 都有阈值函数；可取 $p^*(n)$ 满足 $\Pr[G(n,p^*)\in\mathcal P]=1/2$。
- **证明（并图耦合复制法）**：

1. **并图**：取 $k$ 个独立同分布的 $G(n,p')$，其并图中每条边至少出现一次的概率为 $1-(1-p')^k$，故并图服从 $G(n,1-(1-p')^k)$。
2. **耦合**：当 $p\ge kp'$ 时，由 Bernoulli 不等式 $1-kp'\le(1-p')^k$，即 $1-(1-p')^k\le kp'\le p$，故并图可耦合成 $G(n,p)$ 的子图。
3. **单调性**：加边不破坏 $\mathcal P$，故

$$
\Pr[G(n,p)\notin\mathcal P]\le\Pr[\text{并图}\notin\mathcal P]\le\big(\Pr[G(n,p')\notin\mathcal P]\big)^k.
$$

4. **上侧**：对 $p\gg p^*$，取整数 $k=\lfloor p/p^*\rfloor\to\infty$ 并令 $p'=p^*$，则 $kp'\le p$，由 $\Pr[G(n,p^*)\notin\mathcal P]=1/2$ 得 $\Pr[G(n,p)\notin\mathcal P]\le2^{-k}\to0$。
5. **下侧**：对 $p'\ll p^*$，取整数 $k=\lfloor p^*/p'\rfloor\to\infty$ 并令 $p=p^*$，则 $kp'\le p^*$，并图可耦合成 $G(n,p^*)$ 的子图，故并图以概率**至多** $1/2$ 属于 $\mathcal P$，从而 $\frac12\le\Pr[\text{并图}\notin\mathcal P]\le\big(1-\Pr[G(n,p')\in\mathcal P]\big)^k$，即 $\Pr[G(n,p')\in\mathcal P]\le1-2^{-1/k}\to0$。

> **关键区别**：Bollobás–Thomason 只保证阈值函数存在，不给出窗口宽度：阈值可能很粗（如三角形 $K_3$ 在 $p=c/n$ 处极限概率为 $1-e^{-c^3/6}\in(0,1)$），也可能极尖锐（连通性在任意两个固定概率水平 $0<a<b<1$ 之间的窗口宽度为 $\Theta(1/n)$，而取得极限概率 $0$ 与 $1$ 需偏移 $c_n/n$ 且 $c_n\to\mp\infty$）。

### 尖锐阈值

- **尖锐阈值（Sharp Threshold）**：对任意 $\varepsilon>0$，$p\ge(1+\varepsilon)p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to1$ 且 $p\le(1-\varepsilon)p^*\Rightarrow\Pr[G(n,p)\in\mathcal P]\to0$，即窗口宽度 $o(p^*)$；反之称为**粗阈值（Coarse Threshold）**。
- **固定子图无尖锐阈值**：设 $p=c/n$（$c>0$ 常数），$X$ 为 $K_3$ 数，则 $\mathbb E[X]\to c^3/6$，公共边三角形对期望数 $O(n^4)(c/n)^5=O(1/n)\to0$，故 $\mathbb E[X^2]=\mathbb E[X]+\mathbb E[X]^2+o(1)$，由 Paley–Zygmund

$$
\Pr[X\ge1]\ge\frac{(\mathbb E[X])^2}{\mathbb E[X^2]}\to\frac{c^3/6}{1+c^3/6}=\frac{c^3}{c^3+6}>0.
$$

又 $c$ 小时 $\Pr[X\ge1]\le\mathbb E[X]\to c^3/6<1$。

- 于是对任意 $0<c<\sqrt[3]{6}$，取 $0<c_1<c<c_2<\sqrt[3]{6}$，由关于 $p$ 的单调性，$n$ 充分大时

$$
0<\frac{c_1^3}{c_1^3+6}\le\Pr[G(n,c/n)\text{ 含 }K_3]\le\frac{c_2^3}{6}<1.
$$

故跨越 $(1-\varepsilon)/n$ 到 $(1+\varepsilon)/n$ 不出现 $0$-$1$ 跳变。

### 连通性的尖锐阈值

- **Erdős–Rényi 定理**：$p=\frac{\ln n+c_n}{n}$ 为连通性的尖锐阈值（$p^*=\frac{\ln n}{n}$，任意固定概率水平间窗口宽度为 $\Theta(1/n)$）：$c_n\to-\infty$ 时 a.a.s. 不连通；$c_n\to+\infty$ 时 a.a.s. 连通。

#### 下侧：$c_n=-\alpha(n)$，$\alpha(n)\to\infty$

1. **孤立点数**：令 $X=\sum_{v=1}^nX_v$，$X_v\sim\operatorname{Bern}((1-p)^{n-1})$。对 $p\le\frac{\ln n}{n}$，

$$
(1-p)^{n-1}=\exp\!\big(-(n-1)(p+O(p^2))\big)=(1+o(1))e^{-np},
$$

故 $\mathbb E[X]=(1+o(1))e^{\alpha(n)}\to\infty$。
2. **协方差与方差**：对 $u\ne v$，$\operatorname{Cov}(X_u,X_v)=(1-p)^{2n-3}-(1-p)^{2n-2}=p(1-p)^{2n-3}$，于是

$$
\operatorname{Var}(X)\le\mathbb E[X]+n^2p(1-p)^{2n-3}=\mathbb E[X]+O\!\Big(\frac{\ln n}{n}\Big)(\mathbb E[X])^2=o((\mathbb E[X])^2),
$$

其中 $(1-p)^{2n-3}=(1+o(1))e^{-2np}=(1+o(1))e^{2\alpha}/n^2$。
3. **结论**：由二阶矩 $\Pr[X=0]\le\operatorname{Var}(X)/(\mathbb E[X])^2\to0$，即 a.a.s. 存在孤立点，$G$ 不连通。

#### 上侧：$c_n=+\alpha(n)$，$\alpha(n)\to\infty$

由单调性不失一般性设 $\alpha(n)\le\ln n$（更大 $p$ 时连通概率不降）。

1. **孤立连通块**：$G$ 不连通当且仅当存在大小 $1\le k\le\lfloor n/2\rfloor$ 的孤立连通块（取最小分支）。每个 $k$-连通分支含一棵生成树，共 $k^{k-2}$ 棵，故存在大小 $k$ 的孤立连通块的概率至多为

$$
q_k=\binom nk k^{k-2}p^{k-1}(1-p)^{k(n-k)}.
$$

2. **$k=1,2$**：$q_1=n(1-p)^{n-1}\le ne^{-p(n-1)}=O(e^{-\alpha(n)})=o(1)$；$q_2=\binom n2p(1-p)^{2n-4}=O(\frac{\ln n}{n}e^{-2\alpha(n)})=o(1)$（即使用较松估计 $n-2\ge\frac34n$ 也有 $q_2=O(\frac{\ln n}{\sqrt n})=o(1)$）。
3. **$3\le k\le\lfloor n/2\rfloor$**：用 $\binom nk\le(en/k)^k$ 与 $n-k\ge n/2$ 得

$$
q_k\le\Big(\frac{en}{k}\Big)^kk^{k-2}p^{k-1}e^{-pk(n-k)}\le\frac1p\Big(enp\,e^{-pn/2}\Big)^k.
$$

4. **等比求和**：记公比 $r=enp\,e^{-pn/2}=O(\frac{\ln n}{\sqrt n})=o(1)$，则

$$
\sum_{k=3}^{\lfloor n/2\rfloor}q_k\le\frac{r^3}{p(1-r)}=O\!\Big(\frac{(\ln n)^2}{\sqrt n}\Big)=o(1).
$$

5. **结论**：$\Pr[G\text{ 不连通}]\le\sum_{k=1}^{\lfloor n/2\rfloor}q_k\to0$，即 a.a.s. 连通。

> **易错**：$k=1$ 必须单独保留精确指数 $e^{-p(n-1)}=O(e^{-\alpha(n)}/n)$，否则放缩到 $n-k\ge n/2$ 会得到 $n\cdot n^{-1/2}\to\infty$；而对 $3\le k\le\lfloor n/2\rfloor$，统一使用 $n-k\ge n/2$ 得到公比 $r=O(\ln n/\sqrt n)$，其首项 $r^3/p=O((\ln n)^2/\sqrt n)=o(1)$ 已足以完成求和（无需在 $n/4$ 处再分段）。

> **关键区别**：下侧用二阶矩证明孤立点数集中在其巨大期望附近，从而 a.a.s. 不连通；上侧用一阶矩加并集界证明“孤立连通块”坏事件族的总概率趋于 $0$，从而 a.a.s. 连通。

> **易错**：$p=\frac{\ln n}{n}$ 时 $\Pr[\text{连通}]\to e^{-1}$（孤立点数趋于 $\operatorname{Poisson}(1)$），故称尖锐阈值而非 $0$-$1$ 跳变：$p=(1\pm\varepsilon)\frac{\ln n}{n}$ 时 $c_n=\pm\varepsilon\ln n\to\pm\infty$。

---

## 8.5 Lovász 局部引理（Lovász Local Lemma，LLL）

| **核心结论** |
| :--- |
| 设 $D$ 为坏事件 $A_1,\dots,A_n$ 的依赖图。若存在 $x_i\in[0,1)$ 使 $\Pr[A_i]\le x_i\prod_{j\in N_D(i)}(1-x_j)$，则 $\Pr[\bigcap_{i=1}^n\overline{A_i}]\ge\prod_{i=1}^n(1-x_i)>0$。对称推论：$\Pr[A_i]\le p$ 且依赖度至多 $d$ 时，$ep(d+1)\le1$（或 $d\ge1$ 时 $4pd\le1$）即可。应用：$d$-正则图（$d\ge2$）当 $c\ge\sqrt{e(3d-5)}$ 时存在无单色三角形的边 $c$-染色；$k$-SAT 在每子句恰含 $k$ 个不同变元文字且至多与 $d$ 个其他子句共享变元时，满足 $e2^{-k}(d+1)\le1$ 即可满足。 |

- **并集界的局限**：并集界要求 $\sum_i\Pr[A_i]<1$；坏事件数量极多而单个概率极小时过松。LLL 在存在有效依赖图且各坏事件概率足够小（满足非对称或对称 LLL 不等式）时，即使 $\sum_i\Pr[A_i]\ge1$ 仍可保证避开全部坏事件。
- **两两独立不足以排除全覆盖**：在 $\{0,1\}^2$ 的均匀分布上取 $E_1=\{x_1=0\}$、$E_2=\{x_2=0\}$、$E_3=\{x_1=x_2\}$。三者两两独立且 $\Pr[E_i]=\frac12$，但 $(0,0)\in E_1\cap E_2$、$(0,1)\in E_1$、$(1,0)\in E_2$、$(1,1)\in E_3$，故 $E_1\cup E_2\cup E_3$ 覆盖全空间，$\Pr[\overline{E_1}\cap\overline{E_2}\cap\overline{E_3}]=0$。

> **关键区别**：并集界（一阶矩）要求坏事件期望数小于 $1$；LLL 要求在给定依赖图下存在 $x_i\in[0,1)$ 使 $\Pr[A_i]\le x_i\prod_{j\in N_D(i)}(1-x_j)$，在同时满足“局部依赖稀疏”与“单事件概率够小”时，即使坏事件期望数很大仍可保证全部坏事件同时不发生。

### 依赖图

- **依赖图（Dependency Graph）**：$D=([n],E)$ 称为 $A_1,\dots,A_n$ 的依赖图，若对每个 $i$，$A_i$ 与事件族 $\{A_j:j\notin N_D(i)\cup\{i\}\}$ 相互独立，即对任意由该事件族生成的事件 $B$ 有 $\Pr[A_i\cap B]=\Pr[A_i]\Pr[B]$（从而对任意满足 $\Pr[\bigcap_{j\in S}\overline{A_j}]>0$ 的 $S\subseteq[n]\setminus(N_D(i)\cup\{i\})$ 有 $\Pr[A_i\mid\bigcap_{j\in S}\overline{A_j}]=\Pr[A_i]$）。
- **由独立变量自动获得**：若 $A_i$ 只依赖变量集 $X_i$，取 $\{i,j\}\in E\iff X_i\cap X_j\ne\varnothing$ 即得依赖图，上述联合独立性自动成立。

> **易错**：依赖图要求的是联合独立而非两两独立。例如在 $\{0,1\}^2$ 上取 $A_1=\{x_1=x_2\}$、$A_2=\{x_1=1\}$、$A_3=\{x_2=1\}$，三者两两独立，但 $\Pr[A_1\cap A_2\cap A_3]=\frac14\ne\frac18=\Pr[A_1]\Pr[A_2]\Pr[A_3]$；仅验证两两独立不足以支撑 LLL 的归纳论证。

### 一般非对称形式

- **Lovász 局部引理（一般形式）**：设 $D=([n],E)$ 是 $A_1,\dots,A_n$ 的依赖图，若存在 $x_1,\dots,x_n\in[0,1)$ 使对每个 $i\in[n]$，

$$
\Pr[A_i]\le x_i\prod_{j\in N_D(i)}(1-x_j),
$$

则

$$
\Pr\Big[\bigcap_{i=1}^n\overline{A_i}\Big]\ge\prod_{i=1}^n(1-x_i)>0.
$$

- **核心引理**：对任意 $i\in[n]$ 与 $S\subseteq[n]\setminus\{i\}$，若 $\Pr[\bigcap_{j\in S}\overline{A_j}]>0$，则 $\Pr[A_i\mid\bigcap_{j\in S}\overline{A_j}]\le x_i$。
- **证明（对 $\lvert S\rvert$ 归纳）**：

1. 基例 $S=\varnothing$：由假设及 $\prod_{j\in N_D(i)}(1-x_j)\le1$ 得 $\Pr[A_i]\le x_i$。
2. 归纳：设 $S\ne\varnothing$，分 $S_1=S\cap N_D(i)$、$S_2=S\setminus(N_D(i)\cup\{i\})$，记 $S_1=\{j_1,\dots,j_r\}$，并令 $B=\bigcap_{j\in S_2}\overline{A_j}$、$C=\bigcap_{j\in S_1}\overline{A_j}$，则

$$
\Pr[A_i\mid B\cap C]=\frac{\Pr[A_i\cap C\mid B]}{\Pr[C\mid B]}\le\frac{\Pr[A_i\mid B]}{\Pr[C\mid B]}.
$$

3. **分子**：因 $A_i$ 与 $S_2$ 生成的事件布尔组合独立，$\Pr[A_i\mid B]=\Pr[A_i]$；再由假设（$S_1\subseteq N_D(i)$）得 $\Pr[A_i\mid B]\le x_i\prod_{j\in S_1}(1-x_j)$。
4. **分母**：由链式法则，

$$
\Pr[C\mid B]=\prod_{s=1}^r\Big(1-\Pr\Big[A_{j_s}\mid B\cap\bigcap_{t<s}\overline{A_{j_t}}\Big]\Big).
$$

条件中的下标集 $S_2\cup\{j_1,\dots,j_{s-1}\}\subseteq S\setminus\{j_s\}$ 且大小小于 $\lvert S\rvert$，由归纳假设相应条件概率不超过 $x_{j_s}$，故 $\Pr[C\mid B]\ge\prod_{j\in S_1}(1-x_j)>0$。
5. **相除**：$\Pr[A_i\mid B\cap C]\le x_i\prod_{j\in S_1}(1-x_j)/\prod_{j\in S_1}(1-x_j)=x_i$。归纳完成，且各步分母为正，顺带得 $\Pr[\bigcap_{j\in S}\overline{A_j}]\ge\prod_{j\in S}(1-x_j)>0$。

- **推得主结论**：由链式法则，依次取 $S=\{1,\dots,i-1\}$，

$$
\Pr\Big[\bigcap_{i=1}^n\overline{A_i}\Big]=\prod_{i=1}^n\Big(1-\Pr\Big[A_i\mid\bigcap_{j<i}\overline{A_j}\Big]\Big)\ge\prod_{i=1}^n(1-x_i)>0.
$$

> **易错**：$S_2$ 必须剔除整个 $N_D(i)\cup\{i\}$，否则分子中无法消去 $S_1$ 的条件；步骤 4 中调用归纳假设的集合是 $S_2\cup\{j_1,\dots,j_{s-1}\}$，它严格小于 $S$ 且不含 $j_s$，调用合法。

### 对称形式

- **对称形式**：设 $D$ 为依赖图，对每个 $i$ 有 $\Pr[A_i]\le p$ 且 $\lvert N_D(i)\rvert\le d$。若 $ep(d+1)\le1$（或 $d\ge1$ 时另一充分条件 $4pd\le1$，其在 $d=1,2$ 时更宽松、$d\ge3$ 时更严格），则 $\Pr[\bigcap_i\overline{A_i}]>0$。当 $d=0$ 时依赖图无边，事件相互独立，只要 $p<1$ 就有 $\Pr[\bigcap_i\overline{A_i}]=\prod_i(1-\Pr[A_i])>0$。
- **证明**：$d=0$ 已由相互独立性直接得证（此时 $ep(0+1)\le1$ 自动保证 $p\le1/e<1$）。当 $d\ge1$ 时，取 $x_i=\frac{1}{d+1}\in[0,1)$，由 $(1-\frac{1}{d+1})^d>\frac1e$ 得

$$
x_i(1-x_i)^d=\frac1{d+1}\Big(1-\frac1{d+1}\Big)^d>\frac1{e(d+1)}\ge p\ge\Pr[A_i].
$$

同理当 $d\ge1$ 且 $4pd\le1$ 时取 $x_i=\frac1{2d}\in[0,1)$，由 Bernoulli 不等式 $(1-\frac1{2d})^d\ge\frac12$ 得

$$
x_i(1-x_i)^d=\frac1{2d}\Big(1-\frac1{2d}\Big)^d\ge\frac1{4d}\ge p\ge\Pr[A_i].
$$

两种情形均由一般形式得证。

> **关键区别**：对称条件 $ep(d+1)\le1$ 要求 $p\lesssim1/(ed)$；当不同事件的概率或依赖度差异较大时须回到非对称形式，为各事件单独选取 $x_i$。

### 经典应用

#### $d$-正则图边染色避开单色三角形

- **命题**：设 $G$ 为 $d$-正则简单图（$d\ge2$），则当 $c\ge\sqrt{e(3d-5)}$ 时，存在 $c$ 种颜色的边染色使 $G$ 不含单色三角形。
- **随机化与坏事件**：每条边独立均匀染 $c$ 种颜色；对每个三角形 $T$，令 $A_T$ 为“三边同色”，则 $\Pr[A_T]=c^{-2}$。
- **依赖图**：对共享边的三角形连边。每个三角形含 $3$ 条边，每条边除自身所在三角形外至多再属于 $d-2$ 个三角形（固定边的两端各至多有 $d-1$ 个其他邻点，除去本三角形），故依赖度 $\Delta_D\le3(d-2)$。
- **代入对称 LLL**：需 $ec^{-2}(3(d-2)+1)=ec^{-2}(3d-5)\le1$，即 $c\ge\sqrt{e(3d-5)}$。$d=2$ 时公式给出 $c\ge\sqrt e\approx1.65$，取 $c\ge2$ 即可（任意 $2$-正则简单图是若干不相交的圈，对每个 $3$-圈用两种颜色即可避开单色三角形）。

> **易错**：依赖度上界为 $\Delta_D\le3(d-2)$ 而非 $3(d-1)$；对称条件中的乘积项为 $\Delta_D+1\le3(d-2)+1=3d-5$，不要漏掉“加一”，也不要把原图正则度 $d$ 与依赖度 $\Delta_D$ 混用。

#### $k$-SAT 可满足性判据

- **设定**：每个子句恰含 $k$ 个不同变元的文字，且每个子句至多与 $d$ 个其他子句共享变元。
- **随机赋值**：对每个变元独立均匀取真/假。对子句 $C$，令 $A_C$ 为“$C$ 不满足”，则 $\Pr[A_C]=2^{-k}$。
- **依赖图**：两子句共享至少一个变元时连边，每个子句依赖度至多 $d$。
- **结论**：当 $e\,2^{-k}(d+1)\le1$ 时，$\Pr[\bigcap_C\overline{A_C}]>0$，存在使公式为真的赋值，公式可满足。

> **关键区别**：LLL 的应用统一分三步：定义坏事件并计算概率；构造依赖图并估计最大度（由变量或边的重叠范围决定）；代入对称条件并解出参数。重叠结构不对称时应对各事件单独选 $x_i$ 使用非对称形式。

---

## 本章核心定理与公式速查表

| 方法或定理 | 核心公式或结论 | 关键条件与要点 |
| :--- | :--- | :--- |
| 一阶矩方法 | $\Pr[X\ge1]\le\mathbb E[X]$ | 非负整数 $X$；$\mathbb E[X]<1\Rightarrow\Pr[X=0]>0$ |
| Ramsey 上界 | $R(k,l)\le\binom{k+l-2}{k-1}$ | 递推归纳 |
| Ramsey 下界 | $R(k,k)>2^{k/2-1}$ | $G(n,1/2)$ 中 $k$-团与 $k$-独立集总数期望 $<1$ |
| EKR 定理 | $\lvert\mathcal F\rvert\le\binom{n-1}{k-1}$ | 两两相交 $k$-集族，$k\le n/2$；Katona 圆周法 |
| Bollobás 集合对 | $m\le\binom{k+l}{k}$ | 随机全序下 $E_i$ 两两互斥，$\Pr[E_i]=\binom{k+l}{k}^{-1}$ |
| 无和集 | $\lvert A\rvert>\lvert B\rvert/3$ | 有限非空 $B\subseteq\mathbb Z\setminus\{0\}$，$A\subseteq B$；素数 $p=3k+2>\max_{b\in B}\lvert b\rvert$，$I=\{k+1,\dots,2k+1\}\subseteq\mathbb Z_p$ 无和 |
| 竞赛图 Hamilton 路 | 至少 $n!/2^{n-1}$ 条 | 随机定向，固定排列概率 $2^{-(n-1)}$ |
| 竞赛图 $S_k$ 性质 | $2^{k+1}-1\le f(k)\le O(k^22^k)$ | $n\ge k$；上界并集界，下界入邻域归纳 |
| 修正法（$01$ 矩阵） | $\Omega(n^{2-\frac{2}{k+1}})$ 个 $1$ | 删去每个全 $1$ 子矩阵中一个 $1$，$p=\Theta(n^{-\frac{2}{k+1}})$ |
| 大围长高色数 | $g\ge l$ 且 $\chi\ge k$ | 删短环顶点；$\chi\ge\lvert V\rvert/\alpha$，$\alpha$ 不增 |
| Paley–Zygmund | $\Pr[X>0]\ge\frac{(\mathbb E[X])^2}{\mathbb E[X^2]}$ | $X\ge0$ 且 $0<\mathbb E[X^2]<\infty$；$\operatorname{Var}(X)=o((\mathbb E[X])^2)\Rightarrow\Pr[X>0]\to1$ |
| 指示变量方差 | $\operatorname{Var}(X)\le\mathbb E[X]+\Delta$ | $\mathbb E[X]\to\infty$ 且 $\Delta=o((\mathbb E[X])^2)\Rightarrow$ a.a.s. $X>0$ |
| 团阈值 | $K_3$：$n^{-1}$；$K_4$：$n^{-2/3}$ | 含边固定图 $H$：平衡图 $n^{-v(H)/e(H)}$；一般图 $n^{-1/m(H)}$ |
| Hardy–Ramanujan | $\nu(X)=(1+o(1))\ln\ln n$（概率 $1-o(1)$） | $X\sim U([n])$；$\mathbb E[\nu(X)]=\ln\ln n+O(1)$，$\operatorname{Var}(\nu(X))\le\ln\ln n+O(1)$ |
| Bollobás–Thomason | 每个非平凡单调性质有阈值 | $k$ 个 $G(n,p')$ 并图与 $G(n,kp')$ 耦合 |
| 连通性尖锐阈值 | $p=\frac{\ln n+c_n}{n}$ | $c_n\to-\infty$ a.a.s. 不连通；$c_n\to+\infty$ a.a.s. 连通 |
| LLL 一般形式 | $\Pr[A_i]\le x_i\prod_{j\in N_D(i)}(1-x_j)$ | $D$ 为依赖图且 $x_i\in[0,1)$；结论 $\Pr[\bigcap_i\overline{A_i}]\ge\prod_i(1-x_i)>0$ |
| LLL 对称形式 | $ep(d+1)\le1$（或 $4pd\le1$，$d\ge1$） | $\Pr[A_i]\le p$ 且依赖度至多 $d$ |
| LLL：$c$-边染色 | $c\ge\sqrt{e(3d-5)}$（充分条件，$d\ge2$） | 依赖度 $\Delta_D\le3(d-2)$，$\Pr[A_T]=c^{-2}$ |
| LLL：$k$-SAT | $e\,2^{-k}(d+1)\le1$ | 每子句恰含 $k$ 个不同变元文字，且至多与 $d$ 个其他子句共享变元 |
