# 第七部分：图论与谱图论

## 7.1 图论基础与图的矩阵表示

| **核心结论** |
| :--- |
| 图的结构可由邻接矩阵 $A$、度矩阵 $D$、带符号关联矩阵 $B$ 与拉普拉斯矩阵 $L=D-A=BB^\top$ 代数化；$L$ 的 $n-1$ 阶主余子式（等价地带符号余子式 $C_{ij}=(-1)^{i+j}\det L_{\widehat i,\widehat j}$）由矩阵树定理计数生成树，$A$ 的幂计数游走，DAG 的路径总数可由 $(I-A)^{-1}$ 直接给出。 |

### 7.1.1 基本概念

**直觉**：图是「点 + 连接关系」的抽象，矩阵是图的代数化身。

- **简单无向图（simple graph）**：由顶点集 $V$（$\lvert V\rvert=n$）与边集 $E\subseteq\binom{V}{2}$ 组成（无自环、无重边），$\lvert E\rvert=m$。若允许自环或重边则称多重图；若边有方向则为有向图（见 7.1.6）。

- **子图（subgraph）与诱导子图（induced subgraph）**：称 $G'=(V',E')$ 是 $G$ 的子图（$V'\subseteq V$，$E'\subseteq E$）；若进一步 $E'=\binom{V'}{2}\cap E$ 则称 $G'$ 为诱导子图 $G[V']$。

| 概念 | 定义 |
|---|---|
| 游走（walk） | 顶点序列 $v_0,v_1,\dots,v_k$ 且 $\{v_{i-1},v_i\}\in E$；长度为 $k$，允许重复顶点与边 |
| 路径（path） | 顶点互不相同的游走；$u$ 到 $v$ 可达指存在从 $u$ 到 $v$ 的路径 |
| 环（cycle） | 长度 $\ge3$、除首尾外顶点互不相同的闭游走 $v_0v_1\dots v_{k-1}v_0$；奇环指长度为奇数的环 |
| 连通 | 任意两顶点间存在路径 |
| 连通分量 | 极大连通子图（连通关系是 $V$ 上的等价关系，其等价类给出分量） |
| 度 $\deg(v)$ | 与 $v$ 关联的边数；$\sum_v\deg(v)=2m$；$d$-正则图指所有顶点度均为 $d$ |

### 7.1.2 树、森林与生成树

- **树（tree）**：无环的连通图；**森林（forest）**：无环图（每个连通分量是树）。

- **生成树（spanning tree）**：满足 $V(T)=V(G)$ 的树子图。

**定理（树的等价刻画）**：设 $G$ 是 $n\ge1$ 个顶点的有限简单图，以下等价：(1) $G$ 连通且无环；(2) 任意两点间恰有唯一一条简单路径；(3) $G$ 连通且 $m=n-1$；(4) $G$ 无环且 $m=n-1$。

**核心证明思路（Key Proof Sketch）**：

1. (1)$\Rightarrow$(2)：连通给出存在性；若两条不同路径，它们合起来含环，矛盾。

2. (2)$\Rightarrow$(3)：连通下，沿路径不断加入尚未连到已建部分的边可构造含全部顶点的树；若有多余的边则形成环（与唯一路径矛盾），故 $m=n-1$。

3. (3)$\Rightarrow$(4)：只需证连通且 $m=n-1$ 无环；若含环，删去环上一条边仍连通，所得连通图有 $m-1=n-2<n-1$ 条边，立即与「连通图至少 $n-1$ 条边」矛盾。

4. (4)$\Rightarrow$(1)：对森林，每个分量是一棵 $n_i$ 点树且 $m_i=n_i-1$；设分量数为 $c$，则 $m=n-c$，由 $m=n-1$ 得 $c=1$，故连通。

**推论**：每个 $n$ 点连通图至少有 $n-1$ 条边，且至少有 $m-n+1$ 个「多余」边（称圈秩）；$G$ 连通 $\iff$ 有生成树（不断删去环上的边直至无环）。

### 7.1.3 图的矩阵表示：$A, D, B, L$

设 $G=(V,E)$ 为 $n$ 点简单图，为每条边任选方向 $e=(u,v)$。

- **邻接矩阵（adjacency matrix）** $A\in\{0,1\}^{n\times n}$：$A_{uv}=1$ 当且仅当 $\{u,v\}\in E$（$A_{uu}=0$）；对称。

- **度矩阵（degree matrix）** $D=\mathrm{diag}(\deg(v))$。

- **带符号关联矩阵（signed incidence matrix）** $B\in\{-1,0,1\}^{n\times m}$：第 $e=\{u,v\}$ 列在 $u$ 行取 $+1$、在 $v$ 行取 $-1$，其余为 $0$。

- **拉普拉斯矩阵（Laplacian）** $L=D-A$。

**定理（$L=BB^\top$）**：$BB^\top=D-A=L$。

证明：第 $e=\{u,v\}$ 列为 $\mathbf e_u-\mathbf e_v$，故 $(BB^\top)_{xy}=\sum_e B_{xe}B_{ye}$。当 $x=y$ 时，仅与 $x$ 关联的边贡献 $1$，得 $\deg(x)$；当 $x\ne y$ 时，仅边 $\{x,y\}$ 的列贡献 $(+1)(-1)=-1$，其余为 $0$，得 $-A_{xy}$。于是 $L=BB^\top$ 对称半正定，且 $L\mathbf 1=\mathbf 0$（$B^\top\mathbf 1=\mathbf 0$：每列一正一负相消）。

### 7.1.4 Cauchy–Binet 公式与 Kirchhoff 矩阵树定理

**定理（Cauchy–Binet 公式）**：设 $M\in\mathbb R^{p\times q}$、$N\in\mathbb R^{q\times p}$，$p\le q$，则

$$
\det(MN)=\sum_{S\subseteq[q],\ |S|=p}\det\big(M_{[p],S}\big)\det\big(N_{S,[p]}\big),
$$

其中 $M_{[p],S}$ 表示取 $S$ 中的 $p$ 列组成的方阵。

**定理（Kirchhoff 矩阵树定理）**：设 $G$ 连通，$\tau(G)$ 为 $G$ 的生成树个数。则对任意顶点 $r$，删去 $L$ 的第 $r$ 行第 $r$ 列所得的余子式满足 $\tau(G)=\det(L^{(r)})$，且与 $r$ 的选取无关。等价地（谱形式），若 $L$ 的特征值为 $0=\lambda_1<\lambda_2\le\dots\le\lambda_n$，则 $\tau(G)=\frac1n\prod_{i=2}^n\lambda_i$。

**核心证明思路（Key Proof Sketch）**：

1. 记 $B_r$ 为 $B$ 删去第 $r$ 行得到的 $(n-1)\times m$ 矩阵。由 $L=BB^\top$ 得 $L^{(r)}=B_rB_r^\top$。

2. 对 $M=B_r$、$N=B_r^\top$ 用 Cauchy–Binet：

$$
\det(L^{(r)})=\sum_{S\subseteq E,\ |S|=n-1}\det(B_r[S])^2,
$$

其中 $B_r[S]$ 是 $S$ 对应的 $(n-1)\times(n-1)$ 子方阵。

3. 断言：$\det(B_r[S])\ne0$ 当且仅当 $S$ 是生成树，此时 $|\det(B_r[S])|=1$。若 $S$ 含环 $C$，对每条 $e\in C$ 取符号 $\varepsilon_e=1$（与所选环遍历方向一致）或 $-1$（否则），则带符号和 $\sum_{e\in C}\varepsilon_eB_{\cdot e}=0$，故列线性相关；若 $S$ 无环且 $|S|=n-1$，则它是森林且分量数 $n-|S|=1$，即生成树。

4. 若 $S$ 是生成树，把每条边朝根 $r$ 定向；按「父先子后」排列 $V\setminus\{r\}$ 的行，并按子顶点排列列（列取子到父的方向），矩阵成为对角元为 $\pm1$ 的三角阵，故 $|\det(B_r[S])|=1$。

5. 于是 $\det(L^{(r)})=\sum_{S\text{ 为生成树}}1=\tau(G)$。谱形式由特征多项式 $\det(\lambda I-L)=\lambda\prod_{i=2}^n(\lambda-\lambda_i)$ 比较一次项与余子式之和（$\sum_r\det(L^{(r)})=n\tau(G)$）得到。

### 7.1.5 团、独立集与二分图

- **团（clique）**：$S\subseteq V$ 使 $G[S]$ 为完全图。

- **独立集（independent set）**：$S\subseteq V$ 使 $G[S]$ 无边，即任意两点不相邻。$\alpha(G)$ 为最大独立集大小。

- **二分图（bipartite）**：存在划分 $V=X\sqcup Y$ 使所有边都在 $X$ 与 $Y$ 之间（$X,Y$ 各自为独立集）。

**定理**：$G$ 是二分图 $\iff$ $G$ 不含奇环。

**核心证明思路**：($\Rightarrow$) 二分图中沿路径每走一步在 $X,Y$ 间切换，回到起点必须走偶数步，故无奇环。( $\Leftarrow$ ) 对每个连通分量取根 $r$，令 $X$ = 与 $r$ 距离为偶数的点、$Y$ = 距离为奇数的点；取 $r$ 处的 BFS 树，若某条边 $uv$ 两端同属 $X$（或同属 $Y$），取树中 $u,v$ 到 $r$ 的路径，舍去它们经最近公共祖先的公共前缀，剩余两条路径与边 $uv$ 构成简单奇环，矛盾。

### 7.1.6 有向图、游走计数与 DAG

- **有向图（directed graph）**：$G=(V,E)$ 中 $E\subseteq V\times V$ 为有向边；$v$ 可达 $u$ 指存在有向路径 $v\to\cdots\to u$。

- **定理（邻接矩阵幂计数）**：对有向（或简单无向）图的邻接矩阵 $A$，$(A^k)_{uv}$ 等于从 $u$ 到 $v$ 的长度为 $k$ 的游走条数。证明：对 $k$ 归纳，$(A^{k+1})_{uv}=\sum_w(A^k)_{uw}A_{wv}$，把长度为 $k+1$ 的游走按倒数第二个顶点 $w$ 分类即得。

- **拓扑序（topological order）**：若存在顶点排序 $v_1,\dots,v_n$ 使每条边从编号小的指向编号大的，称其为拓扑序。**定理**：有向图存在拓扑序 $\iff$ 无有向环（是 DAG）。

- **拓扑序存在性的证明思路**：有向环显然无法拓扑排序；反之反复取入度为 $0$ 的顶点删去即得拓扑序（每步若无入度为 $0$ 的点必存在有向环）。

- **DAG 上的动态规划计数**：在拓扑序下计数 $u\to v$ 路径：初始化 $f(u)=1$、$f(x)=0\ (\forall x\ne u)$，按拓扑序处理 $x$，对每条出边 $x\to y$ 执行 $f(y)\leftarrow f(y)+f(x)$，则终值 $f(v)$ 等于 $u$ 到 $v$ 的路径总数（每条路径在其终点处被唯一累加）。这正是「图上动态规划」。

**定理（DAG 路径计数的矩阵求逆 / 伴随行列式公式）**：设 $A$ 是 $n$ 点 DAG 的邻接矩阵（按拓扑序编号 $1,\dots,n$），DAG 无有向环故 $A^n=0$。则无论顶点如何编号都有

$$
\sum_{\ell\ge0}A^\ell=(I-A)^{-1},\qquad \det(I-A)=1,\qquad (I-A)^{-1}=\mathrm{adj}(I-A),
$$

且对任意 $u,v$，$\big((I-A)^{-1}\big)_{uv}$ 等于从 $u$ 到 $v$ 的（有向）路径数。特别地，从顶点 $1$ 到顶点 $n$ 的全部路径数为

$$
\big((I-A)^{-1}\big)_{1,n}=(-1)^{n+1}\det\big((I-A)_{\text{删第 }1\text{ 列、第 }n\text{ 行}}\big)=\det\big((A-I)_{\text{删第 }1\text{ 列、第 }n\text{ 行}}\big).
$$

**证明思路**：

1. **几何级数截断**：由 $A^n=0$，$(I-A)\sum_{\ell=0}^{n-1}A^\ell=I-A^n=I$，故 $\sum_{\ell=0}^{n-1}A^\ell=(I-A)^{-1}$。又 $\det(I-A)=1$（若按拓扑序编号，$A$ 严格上三角，故 $I-A$ 为单位上三角矩阵、行列式为 $1$；任意编号下 $\det(I-A)$ 与拓扑编号下相同），由 $M^{-1}=\mathrm{adj}(M)/\det M$ 得 $(I-A)^{-1}=\mathrm{adj}(I-A)$。

2. **组合解释**：$(A^\ell)_{u,v}$ 计数从 $u$ 到 $v$ 的长 $\ell$ 游走；DAG 无有向环，任何游走都不重复顶点，即是一条路径（故 $\ell\le n-1$，与 $A^n=0$ 吻合）。对 $\ell$ 求和即得全部路径数：$\big((I-A)^{-1}\big)_{uv}=\sum_{\ell=0}^{n-1}(A^\ell)_{uv}$。

3. **行列式展开**：按逆矩阵的 $(i,j)$ 元公式 $(M^{-1})_{ij}=(-1)^{i+j}\det(M_{\text{删第 }j\text{ 行、第 }i\text{ 列}})/\det M$，取 $i=1,j=n$、$M=I-A$、$\det M=1$，得第一等式。第二等式来自 $I-A=-(A-I)$ 与子阵阶数 $n-1$：$(-1)^{n+1}(-1)^{n-1}\det((A-I)_{\text{删第 }1\text{ 列、第 }n\text{ 行}})=\det((A-I)_{\text{删第 }1\text{ 列、第 }n\text{ 行}})$。

> **易错**：$(I-A)^{-1}$ 的 $(1,n)$ 元只计「从编号 $1$ 的点到编号 $n$ 的点」的路径，拓扑编号并非公式成立的必要条件（任意编号下 $A^n=0$、$\det(I-A)=1$ 与 $(I-A)^{-1}$ 的路径计数公式照样成立，拓扑编号只是使 $A$ 严格上三角、上述矩阵求逆计算显然可用）。对任意 $u,v$ 的路径数，相应公式为 $\big((I-A)^{-1}\big)_{uv}=(-1)^{u+v}\det\big((I-A)_{\text{删第 }v\text{ 行、第 }u\text{ 列}}\big)$（下标顺序是「删行 $v$、删列 $u$」）；且 $A$ 幂零是 DAG 的本质特征，有向环时级数不收敛、$(I-A)$ 可能奇异。

---

## 7.2 平面图、对偶图与顶点染色

| **核心结论** |
| :--- |
| 连通平面图满足欧拉公式 $V-E+F=2$，由此推出 $E\le3V-6$（无三角形时 $E\le2V-4$）与 $K_5,K_{3,3}$ 非平面；每个平面图有 $\deg\le5$ 的顶点，从而可用归纳 + Kempe 链（或缩边）证明五色定理。 |

### 7.2.1 平面图与欧拉公式

- **平面图（planar graph）与平面嵌入（planar embedding）**：若图 $G$ 能画在平面上使边只在公共端点处相交，则称 $G$ 为平面图；这样的画法称为平面嵌入。嵌入把平面分成若干区域，称为**面（face）**，无界的面称为外面。连通平面图的每个面边界由边围成（可重复经过桥两侧）。

**定理（欧拉公式）**：设 $G$ 是连通平面图，$V=|V|$，$E=|E|$，$F$ 为面数（含外面），则

$$
V-E+F=2.
$$

更一般地，有 $c$ 个连通分量的平面图满足 $V-E+F=1+c$（$c=1$ 时即 $2$）。

**核心证明思路（Key Proof Sketch）（对边数归纳）**：

1. 若 $G$ 是树：$E=V-1$，且树无环不分割平面，只有一个面 $F=1$，$V-(V-1)+1=2$。

2. 否则 $G$ 含环，取环上一条边 $e$；删去 $e$ 后图仍连通。在嵌入中 $e$ 的两侧原来是两个不同的面，删去 $e$ 后这两个面合并为一个面：$V$ 不变，$E$ 减 $1$，$F$ 减 $1$，故 $V-E+F$ 不变。由归纳假设得结论。

**推论 1（边数上界）**：设 $G$ 为 $V\ge3$ 的简单平面图，则 $E\le3V-6$；若 $G$ 无三角形，则 $E\le2V-4$。

证明：设连通（否则对分量求和并调整）。每个面的边界长度 $\ell(f)\ge3$（无重边、无自环），每条边对全部面的边界长度总和的贡献为 $2$（桥的两侧是同一个面，也计两次），故 $2E=\sum_f\ell(f)\ge3F$，即 $F\le\frac23E$。代入欧拉公式 $2=V-E+F\le V-\frac13E$ 得 $E\le3V-6$。若无三角形，每个面的边界长度 $\ge4$，故 $2E\ge4F$，$F\le\frac12E$，得 $E\le2V-4$。

**推论 2**：$K_5$ 与 $K_{3,3}$ 都不是平面图。

- $K_5$：$V=5,E=10>3\cdot5-6=9$，违反 $E\le3V-6$。

- $K_{3,3}$：$V=6,E=9>2\cdot6-4=8$，且它是二分图、无三角形，违反 $E\le2V-4$。

（Kuratowski 定理：图是平面图当且仅当不含与 $K_5$ 或 $K_{3,3}$ 同胚的子图。）

### 7.2.2 平面对偶图与环面嵌入

**定义（对偶图）**：对连通平面图 $G$ 的平面嵌入，定义对偶图 $G^*$：$G$ 的每个面 $f$ 对应 $G^*$ 的一个顶点 $f^*$；$G$ 的每条边 $e$ 对应 $G^*$ 的一条边 $e^*$，连接 $e$ 两侧的面所对应的顶点（若 $e$ 是桥，则两侧是同一个面，$e^*$ 是自环）。于是 $|V(G^*)|=F(G)$，$|E(G^*)|=E(G)$，$|F(G^*)|=V(G)$，且 $(G^*)^*=G$。

**欧拉示性数对比**：平面/球面嵌入满足 $V-E+F=2$；在闭合连通可定向曲面（亏格 $g$，例如环面 torus 为 $g=1$）上作**胞腔嵌入**时

$$
V-E+F=2-2g\qquad(\text{环面 }g=1\text{ 时为 }0),
$$

即欧拉示性数为 $\chi=2-2g$。例如 $K_7$（$V=7,E=21$）与 $K_{3,3}$ 都可在环面上作胞腔嵌入，此时按 $V-E+F=0$ 得面数 $F=E-V$ 分别为 $14$ 与 $3$。这也说明：建立在 $E\le3V-6$ 上的非平面性判据本质上是「球面/平面」的判据，亏格越大的曲面容纳的边数越多（环面上 $K_7$ 的边数 $21=3\cdot7$ 已超过 $3V-6=15$）。

### 7.2.3 顶点染色与平面图的五色定理

- **色数（chromatic number）**：给 $V(G)$ 中每个顶点染色使相邻顶点异色，所需最少颜色数称为色数 $\chi(G)$。图 $G$ 可 $k$-染色等价于 $V$ 可划分为至多 $k$ 个独立集（即允许空颜色类）。

- **引理（平面图必存在低度顶点）**：每个**非空**简单平面图存在度数 $\le5$ 的顶点。

  - **均值法证明**：$V=1,2$ 时结论直接成立（度数至多 $1$）；$V\ge3$ 时由 $E\le3V-6$，平均度 $\frac{2E}{V}\le6-\frac{12}{V}<6$，故存在顶点 $\deg\le5$。

  - **放缩配权直证**：若已有顶点 $\deg\le2$ 则结论成立；否则设图的最小度 $\ge3$。此时每个面的边界闭游走长度 $\ell(f)\ge3$，因为边界长度为 $1$ 或 $2$ 的面只可能由一条悬挂边（桥）两次经过构成，会迫使某个端点度为 $1$。给每个顶点与每个面赋初始权 $+1$、每条边赋 $-1$，总权为 $V-E+F=2>0$（连通情形；一般情形由欧拉公式 $V-E+F=1+c>0$ 同样为正）。把每条边的权 $-1$ 平分给它的两个端点（每端 $-1/2$）；把每个面的权 $+1$ 按边界长度 $\ell(f)$ 平分给其边界上的各个「角」（角 = 顶点在面边界上的一次出现）。顶点 $v$ 的净权为

$$
w(v)=1-\frac{\deg(v)}{2}+\sum_{\text{角 }c\ni v}\frac{1}{\ell(f_c)}.
$$

  在 $v$ 处共有 $\deg(v)$ 个角（含桥时按重数计），每个角所属的面 $f_c$ 满足 $\ell(f_c)\ge3$，故每项 $\le\frac13$，于是 $w(v)\le1-\frac{\deg(v)}{2}+\frac{\deg(v)}{3}=1-\frac{\deg(v)}{6}$。若所有顶点 $\deg(v)\ge6$，则每个 $w(v)\le0$，总权 $\sum_vw(v)\le0$，与总权 $>0$ 矛盾。故必有顶点 $\deg(v)\le5$。这一「权守恒 + 局部分摊」正是 7.2.4 放缩法的雏形。

**定理（五色定理）**：每个简单平面图 $G$ 都满足 $\chi(G)\le5$。

**核心证明思路（Key Proof Sketch，Kempe 链）**：对 $V$ 归纳。取度数 $\le5$ 的顶点 $v$，由归纳假设 $G-v$ 可用 $5$ 色染好。

1. 若 $v$ 的邻居用了至多 $4$ 种颜色，给 $v$ 用剩下的颜色即可。

2. 否则 $\deg(v)=5$ 且五个邻居 $v_1,\dots,v_5$ 恰好用了 $5$ 种不同颜色 $1,2,3,4,5$（按嵌入中的循环次序）。

3. 考察由颜色 $1$ 与 $3$ 的顶点诱导的子图，其连通分量称为 **Kempe 链**（每条链在两种颜色间交替）。若 $v_1$ 与 $v_3$ 属于不同的 Kempe 链，则把含 $v_1$ 的分量上 $1\leftrightarrow3$ 互换，$v_1$ 变颜色 $3$，于是 $v$ 的邻居只出现 $2,3,4,5$ 四色，$v$ 用颜色 $1$。

4. 若 $v_1,v_3$ 属于同一条 $1$-$3$ 链（Kempe 分量可能分叉或含圈，不能直接用整个分量），在该分量内取一条简单的 $v_1$-到-$v_3$ 路径 $P$，则 $P$ 加上边 $v_1v,vv_3$ 构成一条闭曲线（Jordan 曲线），把 $v_2$ 与 $v_4$ 分隔在两侧（由平面性）；而 $2$-$4$ 的 Kempe 链不能跨越该闭曲线，故 $v_2,v_4$ 必属于不同的 $2$-$4$ 分量。对含 $v_2$ 的分量交换 $2\leftrightarrow4$，于是邻居只出现 $1,3,4,5$ 四色，$v$ 用颜色 $2$。

两种情况都可完成 5-染色，归纳完成。

**另证（缩边 / 合并两非邻接邻居，更短且不依赖 Jordan 曲线定理）**：仍对 $V$ 归纳，取 $\deg(u)\le5$ 的顶点 $u$。

1. 若 $\deg(u)\le4$：归纳染 $G-u$ 为 $5$-色，邻居至多用 $4$ 色，给 $u$ 留出的一色即可。

2. 若 $\deg(u)=5$：由 7.2.1 推论 2，$K_5$ 非平面，而平面图的任何子图仍平面；若 $u$ 的 $5$ 个邻点两两相邻，则取其中任意 $4$ 个与 $u$ 便诱导出 $K_5$，矛盾。故必有两个邻点 $x,y$ 不相邻。

3. 把 $u,x,y$ 缩并为一个新顶点 $w$：删去 $u,x,y$，加入新顶点 $w$，使其邻接 $u,x,y$ 的其余邻点之并（去掉自环与重边使之成为简单图）。缩并保持平面性（在嵌入中把边 $ux,uy$ 收缩到一点即可，$x,y$ 不相邻故不产生交叉），得到顶点数少 $2$ 的简单平面图 $G'$。

4. 由归纳假设 $G'$ 可 $5$-染色。把 $w$ 的颜色分别赋给 $x,y$，再把 $u$ 染回：$x,y$ 不相邻故同色合法；$u$ 的其余至多 $3$ 个邻点都与 $w$ 相邻于 $G'$，故均不取 $w$ 的颜色，于是 $u$ 的 $5$ 个邻点共至多 $4$ 色，给它用剩下的第 $5$ 色即可。

2–4 步只用「$K_5$ 非平面」与「缩边保持平面性」，完全避开 Jordan 曲线定理。

**注**：Kempe 的这套论证对「五色」完全有效；用于「四色」时第 4 步的链交换论证存在缺陷（Kempe 1879 年的四色「证明」被 Heawood 1890 年指出漏洞），四色定理需要更强的工具。

### 7.2.4 放缩法、不可避免构型与四色定理

**放缩法（Discharging Method）的基本思想**：把图的「欧拉公式约束」转化为局部电荷平均：

1. 给每个顶点（及/或面）赋初始电荷，使所有元素电荷之和由欧拉公式确定为固定常数。例如简单平面三角剖分中令顶点电荷 $c(v)=6-\deg(v)$，则 $\sum_vc(v)=6V-2E=12>0$。

2. 制定局部「放电规则」，沿边把电荷从一类元素转移给另一类，总电荷不变。

3. 设计规则使：若图中不出现某有限构型集 $\mathcal U$ 中的任何构型，则每个元素放电后的电荷「不可能为正」（正电荷的存在会强制局部邻域中出现 $\mathcal U$ 中某个构型）。由于总电荷为正，至少有一个元素最终带正电，从而**必出现 $\mathcal U$ 中某个构型**——$\mathcal U$ 称为**不可避免构型集**（unavoidable set）。

4. 再证明 $\mathcal U$ 中每个构型都是**可约的**（reducible）：若最小反例含有它，则删改局部后用更小图的染色回推原图的染色，矛盾。于是不存在反例。

**四色定理（背景）**：每个简单平面图满足 $\chi(G)\le4$（等价于每个平面地图可用四色染色）。Appel 与 Haken（1976）用放缩法找出一组约 $1936$ 个构型的不可避免集，并借助计算机逐一验证其可约性，首次完成证明；Robertson–Sanders–Seymour–Thomas（1996）把构型数精简到 $633$ 个并给出更简洁的放缩规则。本课程不展开计算机验证与构型表。

---

## 7.3 谱图论基础与随机游走

| **核心结论** |
| :--- |
| 拉普拉斯矩阵 $L=D-A$ 半正定、$0$ 的重数等于连通分量数，$\lambda_2(L)>0$ 度量连通强度；$d$-正则图的谱落在 $[-d,d]$，$\mu_n=-d$ 刻画二分性，Hoffman 界给出 $\chi\ge1-\mu_1/\mu_n$；随机游走 $W=A/d$ 的 TV 收敛速度由绝对谱隙 $1-\lambda$ 控制，惰性化把 $\lambda_n=-1$ 的振荡压掉。 |

### 7.3.1 拉普拉斯二次型与代数连通度

**定理（二次型表示与半正定性）**：对任意 $x\in\mathbb R^V$，

$$
x^\top L x=\sum_{\{u,v\}\in E}(x_u-x_v)^2\ge0.
$$

证明：由 $L=BB^\top$ 得 $x^\top Lx=\|B^\top x\|_2^2=\sum_{e=(u,v)}(x_u-x_v)^2$；或直接展开 $\sum_u\deg(u)x_u^2-2\sum_{uv\in E}x_ux_v=\sum_{uv\in E}(x_u^2+x_v^2-2x_ux_v)$。故 $L$ 对称半正定，特征值 $0=\lambda_1(L)\le\lambda_2(L)\le\dots\le\lambda_n(L)$。

**定理（零特征值重数）**：$\lambda=0$ 的重数等于 $G$ 的连通分量个数 $c(G)$。

证明：$Lx=0\iff x^\top Lx=0\iff x_u=x_v$ 对每条边成立 $\iff$ $x$ 在每个连通分量上取常值。故 $L$ 的零空间恰由各分量的指示向量张成，维数为 $c(G)$。

**定义（代数连通度）**：若 $G$ 连通且 $n\ge2$，称 $\lambda_2(L)>0$ 为 $G$ 的代数连通度（algebraic connectivity）；由 Courant–Fischer 定理，

$$
\lambda_2(L)=\min_{x\perp\mathbf 1,\ x\ne0}\frac{x^\top Lx}{x^\top x}=\min_{x\perp\mathbf 1,\ x\ne0}\frac{\sum_{\{u,v\}\in E}(x_u-x_v)^2}{\sum_vx_v^2}.
$$

它在谱意义下度量图的「连通强度」：$\lambda_2$ 大表示任何非平凡划分的边界边都多。

### 7.3.2 $d$-正则图的邻接谱

设 $G$ 是 $d$-正则图，$A$ 为邻接矩阵（对称实矩阵，特征值均为实数），特征值排序为

$$
d=\mu_1\ge\mu_2\ge\dots\ge\mu_n\ge-d.
$$

**定理（谱界与极值特征值）**：

1. 全部特征值在 $[-d,d]$ 内。

2. $\mu_1=d$，对应特征向量 $\mathbf 1$；$\mu=d$ 的重数等于 $G$ 的连通分量个数。

3. 对连通分量 $C$，$\mu_{\min}(C)=-d\iff C$ 是二分图；故一般地 $\mu_n=-d\iff$ 至少有一个连通分量是二分图（连通图即 $\mu_n=-d\iff G$ 二分）。随机游走矩阵 $W=A/d$ 仅在 $d\ge1$ 时有定义。

**核心证明思路（Key Proof Sketch）**：

- 对特征值 $\mu$ 及特征向量 $x$，取 $v$ 使 $|x_v|=\|x\|_\infty$，则 $|\mu|\|x\|_\infty=|\mu x_v|=|\sum_{u\sim v}x_u|\le d\|x\|_\infty$，故 $|\mu|\le d$；又 $A\mathbf 1=d\mathbf 1$，得 $\mu_1=d$。

- 重数：设 $Ax=dx$，取 $v$ 使 $|x_v|$ 最大。$|dx_v|=|\sum_{u\sim v}x_u|\le d|x_v|$ 取等号迫使每个邻点 $x_u=x_v$；在连通图上传播得 $x$ 为常值，故 $\mu=d$ 对应空间在单个分量上为 $1$ 维。

- $\mu_{\min}=-d$：若连通分量二分 $(X,Y)$，则 $x=+\mathbf 1_X-\mathbf 1_Y$ 满足 $Ax=-dx$。反之若 $Ax=-dx$，上述取等号论证给出每个邻点 $x_u=-x_v$ 且 $|x|$ 在连通分量上为正常数，按 $x$ 的正负号把顶点分成 $X,Y$ 两部分，则同号顶点不相邻（每部分内无边），且两部分都非空（图有边），故该分量是二分图。

**注**：$d$-正则时 $L=dI-A$，故 $L$ 的特征值为 $\lambda_i(L)=d-\mu_i$，其中 $i$ 按同一组正交特征向量编号（$\lambda_1(L)=d-\mu_1=0$）。对二分 $d$-正则图，谱关于 $0$ 对称（$\mu$ 是特征值 $\Rightarrow-\mu$ 也是）。

**注（一般连通图的二分谱刻画）**：上述「二分 $\iff\mu_{\min}=-d$」实际上不限于正则图：对**任意连通图** $G$（邻接矩阵特征值 $\mu_1\ge\dots\ge\mu_n$，由 Perron–Frobenius 定理 $\mu_1=\rho(A)\ge0$，连通且 $n\ge2$ 时 $\mu_1>0$，且对应特征向量可全取正），仍有

$$
G\text{ 二分}\iff\mu_n=-\mu_1.
$$

证明：

1. ($\Rightarrow$) 若 $(X,Y)$ 为二分划分，令 $J=\mathrm{diag}(+1\text{ 于 }X,\ -1\text{ 于 }Y)$，二分性给出 $JAJ=-A$。取 $\mu_1$ 的特征向量 $v$，则 $Jv$ 满足 $A(Jv)=-JAv=-\mu_1(Jv)$，故 $-\mu_1$ 是特征值，即 $\mu_n=-\mu_1$。

2. ($\Leftarrow$) 取 $-\mu_1$ 的特征向量 $x$（实），令 $\lvert x\rvert$ 为逐分量绝对值。因 $\mu_1$ 是 $A$ 的最大 Rayleigh 商，且对每条边 $\lvert x_u\rvert\lvert x_v\rvert\ge -x_ux_v$，有

$$
\mu_1=\frac{\mu_1\lvert x\rvert^\top\lvert x\rvert}{\lvert x\rvert^\top\lvert x\rvert}\ \ge\ \frac{\lvert x\rvert^\top A\lvert x\rvert}{\lvert x\rvert^\top\lvert x\rvert}\ \ge\ \frac{-x^\top Ax}{x^\top x}=\mu_1.
$$

3. 全链取等。第二不等式取等迫使每条边两端 $\lvert x_u\rvert\lvert x_v\rvert=-x_ux_v$，即 $x_ux_v\le0$ 对每条边成立，故相邻两点的 $x$ 值不会同号。第一不等式取等说明 $\lvert x\rvert$ 本身是 $\mu_1$ 的特征向量；连通性与 Perron–Frobenius 定理给出 $\lvert x\rvert$ 在全图严格为正，故 $x$ 无零分量；结合 $x_ux_v\le0$，每条边两端 $x_u,x_v$ 必异号。

4. 按 $x_v>0$ 与 $x_v<0$ 把顶点分成 $X,Y$ 两部分，每条边都跨越 $X,Y$，故 $G$ 二分。□

### 7.3.3 Hoffman 色数下界

**定理（Hoffman 界）**：设 $G$ 为非空 $d$-正则图（$d>0$），最小特征值 $\mu_n<0$，则

$$
\chi(G)\ge1-\frac{\mu_1}{\mu_n}=1+\frac{d}{|\mu_n|}.
$$

**核心证明思路（Key Proof Sketch）**：

1. 取 $S$ 为最大独立集，记 $\alpha=\alpha(G)=|S|$。令 $x=\mathbf 1_S-\frac{\alpha}{n}\mathbf 1$，则 $x\perp\mathbf 1$，$\|x\|^2=\alpha-\frac{\alpha^2}{n}$。

2. $\mathbf 1_S^\top A\mathbf 1_S=0$（$S$ 内无边），而 $\mathbf 1_S=\frac\alpha n\mathbf 1+x$，展开并用 $A\mathbf 1=d\mathbf 1$ 得

$$
0=\frac{\alpha^2}{n}d+x^\top Ax\ \ge\ \frac{\alpha^2}{n}\mu_1+\mu_n\Big(\alpha-\frac{\alpha^2}{n}\Big),
$$

其中用了 $x\perp\mathbf 1$ 使 $x^\top Ax\ge\mu_n\|x\|^2$ 且 $\mu_n<0$。

3. 整理得 $\alpha(\mu_1-\mu_n)\le n(-\mu_n)$，即 $\alpha\le\frac{n(-\mu_n)}{\mu_1-\mu_n}$。

4. 取最优染色，它把 $V$ 分为 $k=\chi(G)$ 个独立集，每个大小 $\le\alpha=\alpha(G)$，故 $n\le\chi(G)\,\alpha(G)$，从而 $\chi(G)\ge\frac n\alpha\ge\frac{\mu_1-\mu_n}{-\mu_n}=1-\frac{\mu_1}{\mu_n}$。

例：$K_n$（$d=n-1,\ \mu_n=-1$）给出 $\chi\ge1+\frac{n-1}{1}=n$，取等；偶环 $C_{2k}$（$d=2,\ \mu_n=-2$）给出 $\chi\ge1+1=2$，取等。

### 7.3.4 典型图谱速查

| 图 $G$ | $A$ 的特征值 | $L=D-A$ 的特征值 | 说明 |
|---|---|---|---|
| 完全图 $K_n$ | $n-1$（1 重），$-1$（$n-1$ 重） | $0$（1 重），$n$（$n-1$ 重） | $A=J-I$；$L=nI-J$；正则 $d=n-1$ |
| 星图 $K_{1,d}$（$n=d+1$） | $\sqrt d$，$-\sqrt d$，$0$（$d-1$ 重） | $0$，$1$（$d-1$ 重），$d+1$ | 二分图；最小 $A$ 特征值 $-\sqrt d$；仅 $d=1$ 时正则 |
| 环图 $C_n$ | $2\cos\frac{2\pi k}{n}$，$k=0,\dots,n-1$ | $2-2\cos\frac{2\pi k}{n}=4\sin^2\frac{\pi k}{n}$ | $n$ 偶：$A$ 含 $-2$（二分），$L$ 含 $4$；$n$ 奇：$\mu_n=-2\cos\frac\pi n$ |
| 完全二分图 $K_{d,d}$（$d$-正则，$2d$ 个顶点） | $d$，$0$（$2d-2$ 重），$-d$ | $0$，$d$（$2d-2$ 重），$2d$ | 二分正则，$\mu_n=-d$ |

星图的谱验证：中心与叶子的邻接作用给出 $A^2$ 的特征值 $d,d,0^{(d-1)}$，故 $A$ 的特征值为 $\pm\sqrt d,0^{(d-1)}$。环图由 $C_n=\mathrm{Cay}(\mathbb Z_n,\{\pm1\})$ 的特征标计算得到（见 7.4.6）。

### 7.3.5 $d$-正则图上的随机游走、绝对谱隙与收敛

本节设 $d\ge1$（$d=0$ 时图只有孤立顶点，$W=A/d$ 无定义）。

**随机游走矩阵**：在 $d$-正则图 $G$ 上，简单随机游走的转移矩阵为

$$
W=\frac1dA,\qquad W(x,y)=\begin{cases}1/d,&\{x,y\}\in E,\\0,&\text{否则}.\end{cases}
$$

$W$ 对称、双随机（行和、列和均为 $1$）。设 $A$ 的特征值为 $\mu_1=d\ge\dots\ge\mu_n\ge-d$，则 $W$ 的特征值为

$$
1=\lambda_1\ge\lambda_2\ge\dots\ge\lambda_n\ge-1,\qquad \lambda_i=\frac{\mu_i}{d},
$$

稳态分布为均匀分布 $u=\frac1n\mathbf 1$（$Wu=u$）。

**定义（绝对谱隙与第二大绝对特征值）**：令

$$
\lambda=\max(|\lambda_2|,\ |\lambda_n|)=\frac{\max(|\mu_2|,\ |\mu_n|)}{d},
$$

称 $1-\lambda$ 为**绝对谱隙**；若只关心 $\lambda_2$（非二分情形），$1-\lambda_2$ 称为谱隙。

**注（负特征值 $-1$ 与二分振荡、惰性化）**：二分 $d$-正则图有 $\lambda_n=-1$（例如 $C_{2k}$ 与 $K_{d,d}$），即使 $\lambda_2$ 很小（扩张很好），仍有 $\lambda=\max(|\lambda_2|,1)=1$：随机游走在两个部分之间来回振荡。具体地，对连通二分 $d$-正则图（两部分 $X,Y$），$W^tp\to u$ 当且仅当 $p(X)=p(Y)=\frac12$；特别地从单点出发不收敛到 $u$。**惰性随机游走** $\widetilde W=\frac12(I+W)$ 的特征值为 $\frac{1+\lambda_i}{2}\in[0,1]$（关于 $\lambda_i$ 单调增，二分图的 $\lambda_n=-1$ 变为 $0$），故第二大绝对特征值为 $\max_{i\ge2}\frac{1+\lambda_i}{2}=\frac{1+\lambda_2}{2}<1$（只要 $G$ 连通即 $\lambda_2<1$），从而消除了二分振荡；代价是弛豫时间 $1/(1-\lambda_2)$ 加倍（实际混合时间未必恰好翻倍）。

**定理（由谱隙控制的收敛速度）**：设 $p$ 为 $V$ 上任意初始概率分布，$u=\frac1n\mathbf 1$，则对一切 $t\ge0$，

$$
\|W^tp-u\|_2\le\lambda^t\,\|p-u\|_2,
$$

$$
\mathrm{TV}(W^tp,u)=\frac12\|W^tp-u\|_1\le\frac12\sqrt n\,\|W^tp-u\|_2\le\frac12\sqrt n\,\lambda^t\|p-u\|_2\ \le\ \frac12\sqrt n\,\lambda^t,
$$

最后一个不等式对从单顶点出发的 $p=\delta_x$（此时 $\|\delta_x-u\|_2=\sqrt{1-\frac1n}<1$）成立。

**核心证明思路（Key Proof Sketch）**：$W$ 实对称，取标准正交特征向量 $\mathbf 1/\sqrt n=v_1,v_2,\dots,v_n$，特征值 $\lambda_i$。因 $p,u$ 均为概率分布，$\sum_v(p_v-u_v)=0$，故 $p-u=\sum_{i\ge2}c_iv_i$，于是 $W^t(p-u)=\sum_{i\ge2}c_i\lambda_i^tv_i$，由正交性

$$
\|W^t(p-u)\|_2^2=\sum_{i\ge2}c_i^2\lambda_i^{2t}\le\lambda^{2t}\sum_{i\ge2}c_i^2=\lambda^{2t}\|p-u\|_2^2.
$$

TV 上界用 Cauchy–Schwarz：$\|d\|_1\le\sqrt n\|d\|_2$。因此当 $0<\lambda<1$ 且 $0<\varepsilon<1$ 时，达到 $\mathrm{TV}(W^tp,u)\le\varepsilon$ 只需

$$
t\ge\frac{\ln(\sqrt n/(2\varepsilon))}{\ln(1/\lambda)}=O\!\left(\frac{\log(n/\varepsilon)}{1-\lambda}\right).
$$

（$\lambda=0$ 时一步即达 $u$；$\lambda=1$ 时不保证从一切初始分布收敛。）

**典型图收敛阶**：$C_n$（$n$ 奇）上 $\lambda=\cos\frac\pi n$，谱隙 $1-\cos\frac\pi n\approx\frac{\pi^2}{2n^2}$ 给出 $O(n^2\log\frac n\varepsilon)$ 的收敛界，而 6.2.4 的耦合分析给 $O(n^2/\varepsilon)$——固定常数 $\varepsilon$ 时分别是 $O(n^2\log n)$ 与 $O(n^2)$，并不同阶（更精细的全谱求和给 $O(n^2\log\frac1\varepsilon)$，$0<\varepsilon\le\frac12$）；$n$ 偶时需惰性化。超立方体 $Q_n$（$|V|=2^n$）为二分图，惰性化后 $\widetilde\lambda=1-\frac1n$、谱隙 $\frac1n$（见 7.4.6）：直接套用单特征值界因 $\log|V|=\Theta(n)$ 得 $O(n^2+n\log\frac1\varepsilon)$；若用全谱求和 $\sum_{k=1}^n\binom nk(1-\frac kn)^{2t}\le(1+e^{-2t/n})^n-1$（6.3.4 的 Fourier TV 上界），则精确恢复 6.2.4 耦合给出的紧界 $O(n\log\frac n\varepsilon)$。

---

## 7.4 扩张图（Expander Graph）与 Cayley 图

| **核心结论** |
| :--- |
| $(n,d,\lambda)$-谱扩张图由 $\lvert \lambda_i\rvert \le\lambda$（$i\ge2$）定义，顶点扩张、边扩张（Cheeger 不等式）、Expander Mixing Lemma 都受 $\lambda$ 控制；Alon–Boppana 界给出 $\theta\ge2\sqrt{d-1}-o(1)$（即 $\lambda\ge2\sqrt{d-1}/d-o(1)$），非二分连通 Ramanujan 图达到绝对谱界 $\lambda\le2\sqrt{d-1}/d$（二分 Ramanujan 图按绝对谱定义有 $\lambda=1$）；Abel 群 Cayley 图的特征标就是 $A$ 的特征向量，特征值 $\sum_{s\in S}\chi(s)$。 |

本节设 $d\ge1$（凡出现 $W=A/d$、$\theta/d$ 或归一化边界扩张处）。设 $G$ 为 $d$-正则图，$A$ 的特征值为 $\mu_1=d\ge\mu_2\ge\dots\ge\mu_n\ge-d$，$W=A/d$ 的特征值为 $1=\lambda_1\ge\dots\ge\lambda_n\ge-1$（$\lambda_i=\mu_i/d$），记

$$
\theta=\max(|\mu_2|,|\mu_n|)\ (\text{未正规化}),\qquad \lambda=\frac{\theta}{d}=\max(|\lambda_2|,|\lambda_n|)\ (\text{正规化}).
$$

### 7.4.1 谱扩张图的定义

**定义（$(n,d,\lambda)$-扩张图）**：称一个 $n$ 顶点、$d$-正则简单图为 $(n,d,\lambda)$-谱扩张图（spectral expander），若其正规化第二大绝对特征值 $\max(|\lambda_2|,|\lambda_n|)\le\lambda$。等价地（未正规化记号），$|\mu_i|\le\lambda d$ 对所有 $i\ge2$。$\lambda$ 越小（谱隙 $1-\lambda$ 越大）扩张性越强；理想的「好」扩张图族满足 $\lambda=O(1/\sqrt d)$（即未正规化 $\theta=\lambda d=O(\sqrt d)$）。要定义绝对谱扩张图族，还需一致的界 $\lambda\le1-\delta$（某个 $\delta>0$）。这样的图族在 $n\to\infty$ 时仍存在：对每个固定 $d\ge3$，沿允许的 $n\to\infty$，均匀随机简单 $d$-正则图以高概率满足 $\lambda\le2\sqrt{d-1}/d+o(1)$；非二分 Ramanujan 图给出显式构造（见 7.4.5）。

**两类等价的扩张观**：

- **顶点扩张**：对 $S\subseteq V$，$|S|\le n/2$，$S$ 的（闭）邻域 $N[S]$ 至少放大一个常数倍。形式化：存在一致常数 $\alpha>1$ 使 $|N[S]|\ge\alpha|S|$ 对一切 $|S|\le n/2$ 成立（$\alpha\le1$ 时条件空洞无意义），$\alpha$ 为顶点扩张常数。

- **边扩张**：定义 Cheeger 常数（边界扩张率）

$$
h(G)=\min_{\substack{S\subseteq V\\0<|S|\le n/2}}\frac{|\partial S|}{d|S|},\qquad \partial S=\{\{u,v\}\in E:|\{u,v\}\cap S|=1\}.
$$

（若用未归一化边界比 $|\partial S|/|S|$，则相应量是 $d\,h(G)$。）$h(G)$ 越大，任何「半个图以内」的集合被切出的边比例越大，越难割开。

### 7.4.2 一步随机游走、碰撞概率与顶点扩张

**碰撞概率的谱估计**：设 $S\subseteq V$，$S\ne\varnothing$，$p=\mathbf 1_S/|S|$ 为 $S$ 上均匀分布。一步随机游走后分布为 $Wp$，其 $\ell_2$ 平方为

$$
\|Wp\|_2^2=\sum_{x}(Wp)(x)^2=\Pr[X=Y],
$$

其中 $X,Y$ 独立：先独立均匀取起点 $S$ 上一点，再各走一步。即 $\|Wp\|_2^2$ 是两条从 $S$ 出发的随机游走一步后**碰撞概率**。

**两项估计**：

1. **谱上界**：写 $p=u+(p-u)$，其中 $u=\mathbf 1/n$ 且 $p-u\perp\mathbf 1$。$Wp=u+W(p-u)$，两项正交，故

$$
\|Wp\|_2^2=\frac1n+\|W(p-u)\|_2^2\le\frac1n+\lambda^2\|p-u\|_2^2=\frac1n+\lambda^2\Big(\frac1{|S|}-\frac1n\Big).
$$

2. **支撑下界**：$Wp$ 只支撑在 $N[S]$（与 $S$ 相邻或属于 $S$ 的点）上，且总质量为 $1$，由 Cauchy–Schwarz

$$
\|Wp\|_2^2\ge\frac{1}{|N[S]|}\Big(\sum_{x\in N[S]}(Wp)(x)\Big)^2=\frac{1}{|N[S]|}.
$$

**推论（由谱界估计集合邻域大小）**：合并两式，

$$
\frac{1}{|N[S]|}\le\frac1n+\lambda^2\Big(\frac1{|S|}-\frac1n\Big)\ \Longrightarrow\ |N[S]|\ge\frac{|S|}{\lambda^2+(1-\lambda^2)|S|/n}.
$$

当 $|S|\le n/2$ 时分母 $\le\lambda^2+\frac{1-\lambda^2}{2}=\frac{1+\lambda^2}{2}$，故 $|N[S]|\ge\frac{2}{1+\lambda^2}|S|$；若记开邻域 $N(S)=N[S]\setminus S$，则 $|N(S)|\ge\frac{1-\lambda^2}{1+\lambda^2}|S|$。可见 $\lambda$ 越小顶点扩张越强（例如 $\lambda\le\frac12$ 时 $|N(S)|\ge\frac35|S|$）。

### 7.4.3 扩张图混合引理（Expander Mixing Lemma）

对 $S,T\subseteq V$，记 $e(S,T)=|\{(u,v)\in S\times T:\{u,v\}\in E\}|$（有序对计数；当 $S=T$ 时 $e(S,S)=2|E(S)|$）。

**定理（Expander Mixing Lemma）**：设 $G$ 为 $n$ 点 $d$-正则图，正规化第二绝对特征值 $\lambda=\max(|\lambda_2|,|\lambda_n|)$（未正规化 $\theta=\lambda d$）。则对一切 $S,T\subseteq V$，

$$
\Big|e(S,T)-\frac dn|S||T|\Big|\le\lambda d\sqrt{|S||T|}=\theta\sqrt{|S||T|}.
$$

**直觉**：「随机-like」：按有序对计数，均匀随机简单 $d$-正则图中 $\mathbb E[e(S,T)]=\frac{d}{n-1}\big(|S||T|-|S\cap T|\big)$（无自环）；$\frac{d}{n}|S||T|$ 是谱混合的基准量，扩张图在谱意义下与随机图一样均匀分布边，误差由 $\lambda$ 控制。

**证明（特征向量正交分解 + Cauchy–Schwarz）**：

1. 把指示向量分解为 $\mathbf 1_S=\frac{|S|}{n}\mathbf 1+x$、$\mathbf 1_T=\frac{|T|}{n}\mathbf 1+y$，其中 $x,y\perp\mathbf 1$，且 $\|x\|_2^2=|S|-\frac{|S|^2}{n}\le|S|$，$\|y\|_2^2\le|T|$。

2. 因 $e(S,T)=\mathbf 1_S^\top A\mathbf 1_T=d\,\mathbf 1_S^\top W\mathbf 1_T$，且 $W\mathbf 1=\mathbf 1$、$\mathbf 1^\top W=\mathbf 1^\top$，交叉项 $\mathbf 1^\top Wy=\mathbf 1^\top y=0$、$x^\top W\mathbf 1=x^\top\mathbf 1=0$，故

$$
e(S,T)=d\Big(\frac{|S||T|}{n^2}\mathbf 1^\top W\mathbf 1+x^\top Wy\Big)=\frac{d}{n}|S||T|+d\,x^\top Wy.
$$

3. $W$ 在 $\mathbf 1^\perp$ 上对称且特征值绝对值 $\le\lambda$，故 $\|W\|_{\mathbf 1^\perp\to\mathbf 1^\perp}\le\lambda$，于是

$$
|x^\top Wy|\le\|x\|_2\,\|Wy\|_2\le\lambda\|x\|_2\|y\|_2\le\lambda\sqrt{|S||T|}.
$$

4. 乘上 $d$ 即得 $|e(S,T)-\frac dn|S||T||\le\lambda d\sqrt{|S||T|}$。□

**典型应用**：取 $T=V\setminus S$，$|S|\le n/2$：$e(S,V\setminus S)=|\partial S|=\frac dn|S|(n-|S|)\pm\lambda d\sqrt{|S|(n-|S|)}$，主项 $\ge\frac d2|S|$，误差项至多 $\lambda d\sqrt{|S|n}$，从而对 $|S|\ge16\lambda^2n$ 的集合给出 $|\partial S|\ge\frac d4|S|$ 型的边扩张界（更小集合需用 Cheeger 不等式，见下节）。

### 7.4.4 边扩张与谱隙：Cheeger 不等式

**定理（谱 Cheeger 不等式）**：设 $G$ 为 $n$ 点 $d$-正则图，$W$ 的第二大特征值为 $\lambda_2$，$h(G)$ 为归一化 Cheeger 常数（$h(G)=\min_{0<|S|\le n/2}\frac{|\partial S|}{d|S|}$），则

$$
\frac{1-\lambda_2}{2}\le h(G)\le\sqrt{2(1-\lambda_2)}.
$$

（若 $h$ 用未归一化边界比 $|\partial S|/|S|$，则两端同乘 $d$：$\frac{d(1-\lambda_2)}{2}\le\min\frac{|\partial S|}{|S|}\le d\sqrt{2(1-\lambda_2)}$。）

**核心证明思路（Key Proof Sketch）**：

- **左方向（易方向）**：对任意 $S$ 使 $0<|S|\le n/2$（$S=\varnothing$ 时测试向量为零、Rayleigh 商无定义），取测试向量 $x=\mathbf 1_S-\frac{|S|}{n}\mathbf 1\perp\mathbf 1$。直接计算 $x^\top(I-W)x=\frac{|\partial S|}{d}$、$\|x\|^2=|S|(1-\frac{|S|}{n})$，故

$$
1-\lambda_2\le\frac{x^\top(I-W)x}{x^\top x}=\frac{|\partial S|}{d|S|}\cdot\frac{1}{1-|S|/n}\le\frac{2|\partial S|}{d|S|},
$$

即 $\frac{1-\lambda_2}{2}\le\frac{|\partial S|}{d|S|}$，对所有 $0<|S|\le n/2$ 取下确界得 $\frac{1-\lambda_2}{2}\le h(G)$。

- **右方向（非平凡方向）**：取特征向量 $f$（$Wf=\lambda_2f$，$f\perp\mathbf 1$），必要时整体变号，使 $g=f_+$ 的支撑大小 $\le n/2$。截断不增能量，$\sum_{uv\in E}(g_u-g_v)^2\le\sum_{uv\in E}(f_u-f_v)^2=d(1-\lambda_2)\sum_vf_v^2=d(1-\lambda_2)\sum_vg_v^2$。对 $t>0$ 扫掠水平集 $S_t=\{v:g_v^2>t\}$，由余面积恒等式与 Cauchy–Schwarz：

$$
\int_0^\infty|\partial S_t|\,dt
=\sum_{uv\in E}|g_u^2-g_v^2|
\le d\sqrt{2(1-\lambda_2)}\sum_vg_v^2,
\qquad
\int_0^\infty|S_t|\,dt=\sum_vg_v^2,
$$

其中 $\sum_{uv\in E}|g_u^2-g_v^2|=\sum_{uv\in E}|g_u-g_v|(g_u+g_v)\le\sqrt{\sum_{uv\in E}(g_u-g_v)^2}\sqrt{\sum_{uv\in E}(g_u+g_v)^2}$，而 $\sum_{uv\in E}(g_u+g_v)^2\le2\sum_{uv\in E}(g_u^2+g_v^2)=2d\sum_vg_v^2$。由加权平均，存在某个 $t$ 使 $|S_t|\le n/2$ 且 $\frac{|\partial S_t|}{d|S_t|}\le\sqrt{2(1-\lambda_2)}$，故 $h(G)\le\sqrt{2(1-\lambda_2)}$。

**等价意义**：$1-\lambda_2$ 与 $h(G)$ 相互控制到平方量级：**单侧谱隙大 $\iff$ 边扩张好**（仅差常数/平方因子）。Cheeger 不等式控制的是 $1-\lambda_2$；对固定度数图族，它刻画一致的边扩张与顶点扩张，并控制**惰性**随机游走的混合。普通随机游走的快速混合除 $1-\lambda_2$ 外还需控制 $1+\lambda_n$（二分扩张图是反例）。

### 7.4.5 固定度数下的下界：Alon–Boppana 界与 Ramanujan 图

**定理（Alon–Boppana 界）**：对任意固定 $d\ge3$ 与任意 $\varepsilon>0$，存在 $N=N(d,\varepsilon)$，使任意 $n\ge N$ 顶点的 $d$-正则图 $G$ 满足

$$
\mu_2(G)\ge2\sqrt{d-1}-\varepsilon,
$$

简记为 $\mu_2\ge2\sqrt{d-1}-o_n(1)$（$o_n(1)$ 随 $n\to\infty$ 趋于 $0$）。即 $d$-正则图的第二大特征值不可能低于约 $2\sqrt{d-1}$，扩张程度有极限。

**核心证明思路（Key Proof Sketch）**：先看无限 $d$-正则树 $\mathbb T_d$ 上的径向函数。对深度 $j\ge1$ 的顶点（邻点由 $1$ 个父节点与 $d-1$ 个子节点组成）取 $f(x)=r^{|x|}$（$r\in(0,1)$），则 $(Af)(x)=r^{j-1}+(d-1)r^{j+1}=r^j\big(\frac1r+(d-1)r\big)$；取 $r=\frac1{\sqrt{d-1}}$ 时括号为 $2\sqrt{d-1}$，此时该式在根处因缺父节点而不成立，故称之为满足特征方程的径向测试函数（精确的广义特征函数可取 $f(x)=\big(1+\frac{d-2}{d}|x|\big)(d-1)^{-|x|/2}$）。一般情形的严格证明用通用覆盖树与高围长逐步逼近（不能假设任意正则图中圈只带来 $O(1/k)$ 扰动；限制在围长 $>2k+1$ 的图中时，半径 $k$ 球才必与 $\mathbb T_d$ 的半径 $k$ 球同构，围长 $>2k$ 不够，因为可能有长 $2k+1$ 的环）：设 $\pi:\mathbb T_d\to G$ 为覆盖映射，对截断的非负树测试函数 $f$ 定义 $g(v)=\sqrt{\sum_{\pi(x)=v}f(x)^2}$，由 Cauchy–Schwarz 得 $\|g\|_2=\|f\|_2$ 且 $g^\top A_Gg\ge f^\top A_{\mathbb T_d}f$；取两个距离大于 $2k+1$ 的中心得到两个支撑不相交的测试函数，作非零线性组合使其 $\perp\mathbf 1$，由 Courant–Fischer 得 $\mu_2\ge2\sqrt{d-1}-O(1/k)$；令 $k\to\infty$ 足够慢（$k=o(\log_{d-1}n)$）即得 $\mu_2\ge2\sqrt{d-1}-o_n(1)$。

**Ramanujan 图**：称**连通** $d$-正则图 $G$ 为 Ramanujan 图，若所有非平凡特征值（排除 $\mu_1=d$；二分图亦排除 $\mu_n=-d$）均满足

$$
\max_{|\mu_i|<d}|\mu_i|\le2\sqrt{d-1}\qquad\Big(\text{连通非二分图即 }\max(|\mu_2|,|\mu_n|)\le2\sqrt{d-1},\ \lambda\le\frac{2\sqrt{d-1}}{d}\Big).
$$

- 由 Alon–Boppana 界，$2\sqrt{d-1}$ 在 $n\to\infty$ 时是渐近最优的二阶谱界。连通非二分 Ramanujan 图达到按本章定义的渐近最优绝对谱界；二分 Ramanujan 图按绝对谱定义有 $\lambda=1$。

- 存在性：Lubotzky–Phillips–Sarnak（1988）用 Ramanujan 猜想的证明对 $d=p+1$（$p$ 为素数且 $p\equiv1\pmod4$、辅以适当辅助素数）的情形构造了显式 Ramanujan 图（更广的度数覆盖需要该构造的推广）；Marcus–Spielman–Srivastava（2015）证明对每个 $d\ge3$ 都存在无穷族二分 Ramanujan 图，在同时排除 $d$ 与 $-d$ 后达到最优非平凡谱界。

### 7.4.6 有限 Abel 群上的 Cayley 图：特征标即特征向量

**定义（Cayley 图）**：设 $G$ 为有限 Abel 群（加法），$S\subseteq G\setminus\{0\}$ 满足 $S=-S$（逆元封闭；对 $\mathbb Z_2^n$ 自动成立）。**Cayley 图** $\mathrm{Cay}(G,S)$ 以 $G$ 为顶点集，$x$ 与 $x+s$ 相连（对每个 $s\in S$）。它是 $|S|$-正则无向图，$d=|S|$。

**定理（特征标作为特征向量）**：对每个特征 $\chi\in\widehat G$，函数 $x\mapsto\chi(x)$ 是 $A$ 的特征向量，特征值为

$$
\mu_\chi=\sum_{s\in S}\chi(s)\qquad(\text{实值}),
$$

且 $\{\chi\}_{\chi\in\widehat G}$ 构成 $\mathbb C^G$ 的一组正交特征基；当 $S\ne\varnothing$（即 $d\ge1$）时 $W=A/d$ 的特征值为 $\lambda_\chi=\frac1d\sum_{s\in S}\chi(s)$，其中平凡特征对应 $\lambda_{\mathbf 1}=1$。

**证明**：由 Cayley 图的定义

$$
(A\chi)(x)=\sum_{s\in S}\chi(x+s)=\chi(x)\sum_{s\in S}\chi(s)=\mu_\chi\,\chi(x).
$$

由 6.3 节，$\{\chi\}$ 是 $|G|$ 个两两正交的非零向量，构成 $\mathbb C^{|G|}$ 的基，故全部特征值恰为 $\{\mu_\chi\}$。因 $S=-S$ 及 $\chi(-s)=\overline{\chi(s)}$，$\mu_\chi=\overline{\mu_\chi}$ 为实数。等价地，$G$ 上以 $Q=$ 在 $S$ 上均匀的随机游走，其一步分布满足 $\widehat Q(\chi)=\frac1d\sum_s\overline{\chi(s)}=\lambda_\chi$——**转移矩阵的特征值正是步长分布在 6.3 节意义上的 Fourier 系数**，独立和分布的 Fourier 变换 $\widehat Q(\chi)^t$ 与 $W^t$ 的谱展开是同一件事。

**验证：环图 $C_n$**。$G=\mathbb Z_n$，$S=\{\pm1\}$，$d=2$，特征 $\chi_k(x)=e^{2\pi ikx/n}$（$\omega=e^{2\pi i/n}$）。则

$$
\mu_k=\omega^k+\omega^{-k}=2\cos\frac{2\pi k}{n},\qquad \lambda_k=\cos\frac{2\pi k}{n},\qquad k=0,1,\dots,n-1,
$$

与 7.3.4 表中一致。按上述有序编号 $\lambda_k=\cos\frac{2\pi k}{n}$（$k=0,\dots,n-1$）不是单调排序；记 $\lambda_{(2)}$ 为第二大有序特征值，则 $\lambda_{(2)}=\lambda_1=\lambda_{n-1}=\cos\frac{2\pi}{n}$，故非惰性单侧谱隙 $1-\cos\frac{2\pi}{n}\approx\frac{2\pi^2}{n^2}$。$n$ 奇时 $\lambda=\max(\lvert\lambda_2\rvert,\lvert\lambda_n\rvert)=\cos\frac{\pi}{n}$，绝对谱隙 $1-\cos\frac{\pi}{n}\approx\frac{\pi^2}{2n^2}$。$n$ 偶时 $\lambda_{n/2}=-1$（二分振荡），惰性化后特征值 $\frac{1+\cos(2\pi k/n)}{2}=\cos^2\frac{\pi k}{n}$，惰性单侧谱隙 $1-\cos^2\frac{\pi}{n}=\sin^2\frac{\pi}{n}\approx\frac{\pi^2}{n^2}$，给出混合时间 $O(n^2\log\frac n\varepsilon)$，而 6.2.4 的耦合界为 $O(n^2/\varepsilon)$——固定常数 $\varepsilon$ 时二者分别为 $O(n^2\log n)$ 与 $O(n^2)$，并不同阶。

**验证：超立方体 $Q_n$**。$G=\mathbb Z_2^n$，$S=\{e_1,\dots,e_n\}$，$d=n$，特征 $\chi_T(x)=(-1)^{T\cdot x}$。则

$$
\mu_T=\sum_{i=1}^n(-1)^{\mathbf 1_{i\in T}}=n-2|T|,\qquad \lambda_T=1-\frac{2|T|}{n}.
$$

非惰性 $Q_n$ 为二分图（$\lambda_{[n]}=-1$）；惰性化后 $\widetilde\lambda_T=1-\frac{|T|}{n}$，故 $\widetilde\lambda=1-\frac1n$，谱隙为 $\frac1n$。直接代入单特征值界（$|V|=2^n$）得 $O(n^2+n\log\frac1\varepsilon)$；结合 6.3.4 的 Fourier TV 上界对全谱求和 $\sum_{k=1}^n\binom nk(1-\frac kn)^{2t}\le(1+e^{-2t/n})^n-1$，即得紧混合时间 $O(n\log\frac n\varepsilon)$，与 6.2.4 的优惠券收集耦合界一致。

**验证：完全图 $K_n$**。$G=\mathbb Z_n$，$S=\mathbb Z_n\setminus\{0\}$，$d=n-1$。$\chi_0$ 给出 $\mu_0=n-1$；对非平凡 $\chi_k$，$\sum_{s\in\mathbb Z_n}\chi_k(s)=0$ 故 $\mu_k=-1$（$n-1$ 重），与 7.3.4 一致。

| Cayley 图 | 群 $G$ | 生成集 $S$ | $A$ 的特征值 $\sum_{s\in S}\chi(s)$ |
|---|---|---|---|
| 环图 $C_n$ | $\mathbb Z_n$ | $\{\pm1\}$ | $2\cos\frac{2\pi k}{n}$ |
| 超立方体 $Q_n$ | $\mathbb Z_2^n$ | $\{e_1,\dots,e_n\}$ | $n-2\lvert T\rvert$（$T\subseteq[n]$） |
| 完全图 $K_n$ | $\mathbb Z_n$ | $\mathbb Z_n\setminus\{0\}$ | $n-1$（平凡），$-1$（其余） |

**推论（Cayley 图的扩张性）**：当 $S\ne\varnothing$（$d\ge1$）时，Cayley 图的绝对谱隙完全由生成集 $S$ 的 Fourier 系数决定：$1-\max_{\chi\ne\mathbf 1}\big|\frac1d\sum_{s\in S}\chi(s)\big|$（单侧谱隙为 $1-\max_{\chi\ne\mathbf 1}\frac1d\sum_{s\in S}\chi(s)$）。选取「伪随机」生成集 $S$（使 $\big|\sum_{s\in S}\chi(s)\big|$ 对所有非平凡 $\chi$ 都小）即可得到好的 Cayley 扩张图；这与 6.3.5 的 smudger/small-bias 思想一脉相承。

---

## 本章核心定理与公式速查表

| 主题 | 条件 | 结论 / 公式 |
|---|---|---|
| 握手引理 | 无向图（自环在度中计 $2$）；有向图 | $\sum_v\deg(v)=2m$；有向图 $\sum_v\deg^+(v)=\sum_v\deg^-(v)=m$ |
| 树的等价刻画 | $n\ge1$ 有限简单图 | 连通无环 $\iff$ 任意两点唯一路径 $\iff$ 连通且 $m=n-1$ $\iff$ 无环且 $m=n-1$ |
| 拉普拉斯分解 | 带符号关联矩阵 $B$ | $L=D-A=BB^\top$；$L\mathbf 1=0$ |
| Cauchy–Binet | $M\in\mathbb R^{p\times q},N\in\mathbb R^{q\times p}$ | $\det(MN)=\sum_{\lvert S\rvert=p}\det(M_{[:,S]})\det(N_{[S,:]})$ |
| Kirchhoff 矩阵树定理 | 连通图 $G$，$S\subseteq E,\ \lvert S\rvert=n-1$ | $\tau(G)=\det(L^{(r)})=\frac1n\prod_{i=2}^n\lambda_i(L)$；$\det B_r[S]\in\{0,\pm1\}$ 非零 $\iff S$ 生成树（任意无符号子式不必等于 $\tau(G)$，须取 $n-1$ 阶主余子式或带符号余子式 $C_{ij}=(-1)^{i+j}\det L_{\widehat i,\widehat j}=\tau(G)$） |
| 二分图 | — | $G$ 二分 $\iff$ 无奇环；连通图 $G$ 二分 $\iff\mu_n=-\mu_1$（连通 $d$-正则图即 $\mu_n=-d$） |
| 邻接矩阵幂 | $A$ 为邻接矩阵 | $(A^k)_{uv}=$ 从 $u$ 到 $v$ 长 $k$ 游走数；DAG 按拓扑序 DP 计数路径（初始 $f(u)=1$、其余 $0$） |
| DAG 路径计数（矩阵求逆） | DAG（任意顶点编号），$A$ 幂零、$\det(I-A)=1$ | 对任意编号均有 $\sum_{\ell\ge0}A^\ell=(I-A)^{-1}=\mathrm{adj}(I-A)$ 且 $((I-A)^{-1})_{uv}$ 计数 $u\to v$ 路径；$((I-A)^{-1})_{1,n}=(-1)^{n+1}\det((I-A)_{\text{删第 }1\text{ 列、第 }n\text{ 行}})=\det((A-I)_{\text{删第 }1\text{ 列、第 }n\text{ 行}})$；拓扑编号仅使 $(I-A)$ 成为单位上三角矩阵 |
| 欧拉公式 | 平面图（连通分量数 $c$）；闭合连通可定向亏格 $g$ 曲面上的胞腔嵌入 | $V-E+F=1+c$（$c=1$ 即 $V-E+F=2$，旧记 $d-e+f=2$）；亏格 $g$：$V-E+F=2-2g$（环面 $g=1$ 为 $0$） |
| 平面边数界 | $V\ge3$ 简单平面图 | $E\le3V-6$；无三角形时 $E\le2V-4$；$K_5,K_{3,3}$ 非平面 |
| 五色定理 | 非空简单平面图 | $\chi(G)\le5$；平面图有 $\deg\le5$ 的顶点（$V\le2$ 直接验证；均值法 / 放缩配权）；Kempe 链交换，或缩并 $u$ 与其两不相邻邻居 |
| 拉普拉斯二次型 | $L=D-A$ | $x^\top Lx=\sum_{uv\in E}(x_u-x_v)^2\ge0$；$0$ 的重数 $=c(G)$ |
| 代数连通度 | $G$ 连通且 $n\ge2$ | $\lambda_2(L)=\min_{x\perp\mathbf 1,\ x\ne0}\frac{\sum_{uv}(x_u-x_v)^2}{\sum_vx_v^2}>0$ |
| $d$-正则图谱 | $A$ 的特征值 $\mu_i$（$d\ge1$ 时才有 $W=A/d$） | $-d\le\mu_n\le\dots\le\mu_2\le\mu_1=d$；$\mu_1$ 重数 $=$ 分量数；$\mu_n=-d\iff$ 存在二分连通分量 |
| Hoffman 界 | 非空 $d$-正则图，$d>0$，$\mu_n<0$ | $\chi(G)\ge1-\frac{\mu_1}{\mu_n}$ |
| 典型图谱 | $K_n$ / $K_{1,d}$ / $C_n$ | $K_n$: $\{n-1,-1^{(n-1)}\}$；$K_{1,d}$: $\{\pm\sqrt d,0^{(d-1)}\}$；$C_n$: $\{2\cos\frac{2\pi k}{n}\}$（正则图的 $L$ 为 $d-\mu_i$） |
| 随机游走收敛 | $W=A/d$，$d\ge1$，$\lambda=\max(\lvert\lambda_2\rvert,\lvert\lambda_n\rvert)<1$，$0<\varepsilon<1$ | $\lVert W^tp-u\rVert_2\le\lambda^t\lVert p-u\rVert_2$；$\mathrm{TV}(W^tp,u)\le\frac12\sqrt n\lambda^t\lVert p-u\rVert_2$；充分上界 $t_{\mathrm{mix}}(\varepsilon)\le t=O\big(\frac{\log(n/\varepsilon)}{1-\lambda}\big)$（未必紧；$\lambda=0$ 时一步即达） |
| 惰性化 | $\widetilde W=\frac12(I+W)$ | 特征值 $\frac{1+\lambda_i}{2}\ge0$，消除二分图 $-1$ 振荡 |
| 顶点扩张 | $S$ 满足 $\lvert S\rvert\le n/2$（$\alpha>1$ 一致常数） | $\lvert N[S]\rvert\ge\frac{\lvert S\rvert}{\lambda^2+(1-\lambda^2)\lvert S\rvert/n}\ge\frac{2}{1+\lambda^2}\lvert S\rvert$ |
| Expander Mixing Lemma | $d$-正则（$d\ge1$），正规化 $\lambda$ | $\bigl\lvert e(S,T)-\frac dn\lvert S\rvert\lvert T\rvert\bigr\rvert\le\lambda d\sqrt{\lvert S\rvert\lvert T\rvert}$（未正规化 $\theta=\lambda d$） |
| Cheeger 不等式 | $d$-正则（$d\ge1$），归一化 $h(G)$ | $\frac{1-\lambda_2}{2}\le h(G)\le\sqrt{2(1-\lambda_2)}$；单侧谱隙 $\leftrightarrow$ 边扩张、顶点扩张、惰性游走混合（普通游走还需 $1+\lambda_n$） |
| Alon–Boppana | 固定 $d\ge3$，$n\to\infty$ | $\mu_2\ge2\sqrt{d-1}-o(1)$（即 $\theta\ge2\sqrt{d-1}-o(1)$） |
| Ramanujan 图 | 连通 $d$-正则图（$d\ge1$） | $\max_{\lvert\mu_i\rvert<d}\lvert\mu_i\rvert\le2\sqrt{d-1}$（渐近最优；连通非二分图即 $\max(\lvert\mu_2\rvert,\lvert\mu_n\rvert)\le2\sqrt{d-1}$；二分图按绝对谱有 $\lambda=1$） |
| Cayley 图 | 有限 Abel 群 $G$，$S\subseteq G\setminus\{0\}$ 且 $S=-S$（$S\ne\varnothing$ 时 $W$ 有定义） | 特征标 $\chi$ 是特征向量，特征值 $\sum_{s\in S}\chi(s)$；$C_n$: $2\cos\frac{2\pi k}{n}$；$Q_n$: $n-2\lvert T\rvert$ |
