# 第四部分：组合计数、生成函数与 Pólya 计数

## 4.1 基本计数、组合恒等式与 Catalan 数

| **核心结论** |
| :--- |
| 基本计数回答“选与排”的问题；二项式系数由 Pascal 递推、Vandermonde 卷积与二项式反演串成一套恒等式体系；Catalan 数 $C_n=\frac{1}{n+1}\binom{2n}{n}$ 由卷积递推刻画，反射法给出闭式。 |

### 4.1.1 排列、组合、多重组合与二项式/多项式定理

- **排列（permutation）**：从 $n$ 元集中取 $k$ 个排成一列，$n^{\underline{k}}=\dfrac{n!}{(n-k)!}$；全排列 $n!$。
- **组合（combination）**：从 $n$ 元集中取 $k$ 个不计顺序，$\dbinom{n}{k}=\dfrac{n!}{k!(n-k)!}$（规定 $\binom{n}{k}=0$ 当 $k<0$ 或 $k>n$）。
- **多重组合（可重复组合、隔板法）**：从 $n$ 种元素中可重复地取 $k$ 个，方案数为

$$
\binom{n+k-1}{k}=\binom{n+k-1}{n-1}.
$$

- **直觉**：把 $k$ 个不可区分的球排成一列，用 $n-1$ 块隔板分出 $n$ 个槽（允许空槽），等价于在 $k+n-1$ 个位置中选 $n-1$ 个放隔板。
- **二项式定理（Binomial Theorem）**：$(x+y)^n=\displaystyle\sum_{k=0}^{n}\binom{n}{k}x^ky^{n-k}$。
- **多项式定理（Multinomial Theorem）**：$(x_1+\dots+x_r)^n=\displaystyle\sum_{n_1+\dots+n_r=n}\frac{n!}{n_1!\cdots n_r!}x_1^{n_1}\cdots x_r^{n_r}$；系数 $\frac{n!}{n_1!\cdots n_r!}$ 是把 $n$ 个有标号对象分到 $r$ 个有标号盒子且各盒大小为 $n_i$ 的方案数。

> **易错**：~~“可重复组合 $\binom{n+k-1}{k}$ 是把 $n$ 个球放入 $k$ 个桶”~~ 注意符号方向：从 $n$ 种元素中取 $k$ 个可重复，等于 $\binom{n+k-1}{k}$；若记 $n$ 个不可区分球、$k$ 个可区分桶，则是 $\binom{n+k-1}{n}$。两者一般不相等；当 $n,k\ge1$ 时，仅在 $n=k$ 时相等，列式前先认清“种类数”与“个数”。

### 4.1.2 常用组合恒等式与证明方法

| 恒等式 | 内容 | 证明思路 |
|---|---|---|
| Pascal 恒等式 | $\binom{n}{k}=\binom{n-1}{k-1}+\binom{n-1}{k}$ | 按是否取定某个元素分类（或代数展开） |
| 吸收律 | $\binom{n}{k}=\dfrac{n}{k}\binom{n-1}{k-1}$（$1\le k\le n$），$(k+1)\binom{n}{k+1}=(n-k)\binom{n}{k}$ | 阶乘展开；组合上为带标记元素的对应 |
| Vandermonde 卷积 | $\binom{m+n}{k}=\sum_{j=0}^{k}\binom{m}{j}\binom{n}{k-j}$ | 按从 $m$ 元子集中选 $j$ 个分类；代数上比较 $(1+x)^m(1+x)^n=(1+x)^{m+n}$ 的系数 |
| 行和 | $\sum_{k=0}^{n}\binom{n}{k}=2^n$ | 子集按大小分类；或令 $x=y=1$ |
| 交错和 | $\sum_{k=0}^{n}(-1)^k\binom{n}{k}=0\ (n\ge1)$ | $(1-1)^n$ 展开；组合上为奇偶大小子集的配对 |

**二项式反演（Binomial Inversion）**：若数列满足 $b_n=\displaystyle\sum_{k=0}^{n}\binom{n}{k}a_k$，则

$$
a_n=\sum_{k=0}^{n}(-1)^{n-k}\binom{n}{k}b_k.
$$

**证明思路**：

1. 利用恒等式

$$
\sum_{k=j}^{n}(-1)^{n-k}\binom{n}{k}\binom{k}{j}=\binom{n}{j}\sum_{k=j}^{n}(-1)^{n-k}\binom{n-j}{k-j}=\binom{n}{j}(1-1)^{n-j}=\delta_{n,j}.
$$

2. 将其代入 $\sum_{k=0}^{n}(-1)^{n-k}\binom{n}{k}b_k=\sum_{k=0}^{n}(-1)^{n-k}\binom{n}{k}\sum_{j=0}^{k}\binom{k}{j}a_j$，交换求和并按 $j$ 合并，即可消去求和只剩 $a_n$。

> **易错**：~~“反演公式与正变换同号”~~ 反演多出符号因子 $(-1)^{n-k}$；忽略它会把 $a_n$ 写成 $\sum_k\binom{n}{k}b_k$，得到错误结果。

### 4.1.3 球与桶模型（Twelvefold Way）

把 $n$ 个球放入 $k$ 个桶，按“球是否可区分、桶是否可区分、是否允许空桶”分类。

- **第二类 Stirling 数（Stirling number of the second kind）$S(n,k)$**：把 $n$ 元集划分为 $k$ 个非空无序块的方法数。
- **分拆数（partition number）$p(n)$**：把 $n$ 写成正整数之和、不计顺序的方法数。

| 球 | 桶 | 允许空桶 | 不允许空桶 |
|---|---|---|---|
| 可区分 | 可区分 | 函数个数 $k^n$ | 满射个数 $k!\,S(n,k)=\sum_{j=0}^{k}(-1)^j\binom{k}{j}(k-j)^n$ |
| 可区分 | 不可区分 | $\sum_{j=0}^{k}S(n,j)$（至多 $k$ 块） | $S(n,k)$ |
| 不可区分 | 可区分 | 多重组合 $\binom{n+k-1}{n}$ | $\binom{n-1}{k-1}$（隔板法） |
| 不可区分 | 不可区分 | 至多 $k$ 部分的分拆数 $\sum_{j=0}^{k}p(n,j)$（$p(0,0)=1$，$n>0$ 时 $p(n,0)=0$） | 恰 $k$ 部分的分拆数 $p(n,k)$ |

**补充性质**：

- **递推**：$S(n,k)=S(n-1,k-1)+k\,S(n-1,k)$（新元素成单块，或放入已有 $k$ 块之一），$S(n,1)=1$（$n\ge1$），$S(n,n)=1$（$n\ge0$），$S(0,k)=0$（$k>0$）。
- **Bell 数（Bell number）**：$B_n=\sum_{k=0}^{n}S(n,k)$ 计集合的全部分拆。
- **分拆数生成函数**：$\sum_{n\ge0}p(n)x^n=\prod_{j\ge1}(1-x^j)^{-1}$；恰 $k$ 部分的分拆数等于最大部分为 $k$ 的分拆数（Ferrers 图转置）。

> **关键区别**：当球可区分且所有桶均非空时，桶不可区分（无序块）时结果是 $S(n,k)$；桶可区分时还须乘 $k!$ 给块编号，正是满射数 $k!S(n,k)$。

### 4.1.4 Catalan 数

**定义与递推**：$C_n=\dfrac{1}{n+1}\dbinom{2n}{n}$，满足

$$
C_0=1,\qquad C_{n+1}=\sum_{i=0}^{n}C_i\,C_{n-i}\quad(n\ge0),
$$

前几项为 $1,1,2,5,14,42,\dots$。

**反射原理（André 反射法）**：从 $(0,0)$ 到 $(n,n)$、每步走 $E=(1,0)$ 或 $N=(0,1)$、且始终不越过对角线 $y=x$（即 $y\le x$）的格路径数为

$$
\binom{2n}{n}-\binom{2n}{n+1}=\frac{1}{n+1}\binom{2n}{n}.
$$

**核心证明思路**：

1. 总路径数为 $\binom{2n}{n}$。
2. 不合法路径必首次触到直线 $y=x+1$；把首次触线之前的那段路径关于 $y=x+1$ 反射，起点 $(0,0)$ 变为 $(-1,1)$，终点仍为 $(n,n)$。
3. 于是不合法路径与从 $(-1,1)$ 到 $(n,n)$ 的全体路径（需 $n+1$ 个 $E$ 步、$n-1$ 个 $N$ 步）一一对应，共 $\binom{2n}{n+1}$ 条；相减即得。

**常见组合解释**（均由“首次回到对角线的位置作卷积分解”得到同一递推与初值）：

| 对象 | 对应方式 |
|---|---|
| 合法括号序列 | $n$ 对括号的 Dyck 词；左括号视为 $E$，右括号视为 $N$ |
| 满二叉树 | $n$ 个内部结点（$n+1$ 个叶）的有序满二叉树；根分解为左右两棵子树 |
| 凸 $(n+2)$ 边形三角剖分 | 固定一条边，其所在三角形的第三个顶点把多边形分成两个子问题 |
| 栈的出栈序列 | $n$ 次入栈与出栈的合法操作序列数 |

> **易错**：~~“反射后终点也改变”~~ 反射的只是首次触线之前的前缀，起点由 $(0,0)$ 映为 $(-1,1)$，而触线之后的路径保持不动，所以终点仍是 $(n,n)$。

---

## 4.2 容斥原理与抽屉原理

| **核心结论** |
| :--- |
| 容斥原理用 $(-1)^{\lvert S\rvert}$ 加权修正多重交叠，一举给出错排数、满射数、Euler 函数等闭式；抽屉原理及其 Erdős–Szekeres 加强版用“鸽巢”把无序存在性转化为有序单调子序列。 |

### 4.2.1 容斥原理（PIE）及其应用

**公式**：对有限集 $U$ 的子集 $A_1,\dots,A_m$，

$$
\Bigl\lvert\bigcup_{i=1}^{m}A_i\Bigr\rvert=\sum_{\emptyset\ne S\subseteq[m]}(-1)^{\lvert S\rvert+1}\Bigl\lvert\bigcap_{i\in S}A_i\Bigr\rvert,
$$

$$
\Bigl\lvert U\setminus\bigcup_{i=1}^{m}A_i\Bigr\rvert=\sum_{S\subseteq[m]}(-1)^{\lvert S\rvert}\Bigl\lvert\bigcap_{i\in S}A_i\Bigr\rvert$$

（约定 $\bigcap_{i\in\emptyset}A_i=U$）。若 $m$ 个集合对称，则化为 $\sum_{j=0}^{m}(-1)^j\binom{m}{j}\lvert A_{i_1}\cap\dots\cap A_{i_j}\rvert$。

**核心证明思路**：考察 $U$ 中恰属于 $t$ 个集合的元素 $x$。

1. $x$ 在右边被计数的总次数为 $\sum_{j=0}^{t}(-1)^j\binom{t}{j}=(1-1)^t$。
2. 当 $t\ge1$ 时为 $0$，当 $t=0$ 时为 $1$，正好只保留不在任何 $A_i$ 中的元素。

**典型应用**：

- **错排数 $D_n$**：$A_i=\{\pi:\pi(i)=i\}$，$\lvert A_S\rvert=(n-\lvert S\rvert)!$，故

$$
D_n=n!\sum_{k=0}^{n}\frac{(-1)^k}{k!},\qquad D_n=(n-1)(D_{n-1}+D_{n-2}),\quad D_0=1,\ D_1=0.
$$

- **满射计数**：$[m]\to[k]$ 的满射数（$A_i$ 为不与第 $i$ 个像元对应的函数）为

$$
k!\,S(m,k)=\sum_{j=0}^{k}(-1)^j\binom{k}{j}(k-j)^m.
$$

- **Euler $\varphi(n)$**：设 $n\ge1$ 的不同素因子为 $p_1,\dots,p_r$，$A_i=\{k\in\mathbb{Z}:1\le k\le n,\ p_i\mid k\}$，则

$$
\varphi(n)=n\prod_{i=1}^{r}\Bigl(1-\frac{1}{p_i}\Bigr)=\sum_{d\mid n}\mu(d)\frac{n}{d}.
$$

- **错位限制的变形**：如 $n$ 封信装入 $n$ 个信封且恰有 $k$ 封装对，方案数为 $\binom{n}{k}D_{n-k}$（先选对的位置，其余错排）。

> **易错**：~~“容斥只减去交集一次即可”~~ 两个集合时减一次交集足够，但三个及以上集合会重复多减，必须按子集大小交替加减；并集的统一写法是 $\sum_{\emptyset\ne S\subseteq[m]}(-1)^{\lvert S\rvert+1}\bigl\lvert\bigcap_{i\in S}A_i\bigr\rvert$，而全子集求和 $\sum_{S}(-1)^{\lvert S\rvert}\lvert\bigcap_{i\in S}A_i\rvert$ 计数的是补集。

### 4.2.2 抽屉原理及其加强版

- **抽屉原理（鸽笼原理，Pigeonhole Principle）**：把 $n$ 个物体放入 $m$ 个盒中，若 $n>m$，则至少一个盒中有不少于 $2$ 个物体。
- **加强版（平均数形式）**：把 $n$ 个物体放入 $m$ 个盒中，至少一个盒中有不少于 $\lceil n/m\rceil$ 个物体。
- **集合形式**：若将集合 $A$ 划分为（或覆盖为）$m$ 个子集 $A_1,\dots,A_m$ 且 $\lvert A\rvert>m\cdot r$，则至少存在一个子集 $A_i$ 满足 $\lvert A_i\rvert\ge r+1$；等价地，对映射 $f:A\to B$，某纤维大小 $\ge\lceil\lvert A\rvert/\lvert B\rvert\rceil$。

**经典例题 1（Erdős–Szekeres 单调子序列定理）**：任意 $rs+1$ 个互不相同的实数排成的序列，必含长度 $r+1$ 的递增子序列或长度 $s+1$ 的递减子序列。

**证明思路**：

1. 对第 $i$ 项 $a_i$，令 $I_i$ 为以 $a_i$ 结尾的最长递增子序列长度，$D_i$ 为以 $a_i$ 结尾的最长递减子序列长度。
2. 若 $i<j$，则 $a_i<a_j$ 时 $I_j\ge I_i+1>I_i$，$a_i>a_j$ 时 $D_j\ge D_i+1>D_i$，故数对 $(I_i,D_i)$ 两两不同。
3. 若不存在长度为 $r+1$ 的递增子序列与长度为 $s+1$ 的递减子序列，则所有 $(I_i,D_i)\in[r]\times[s]$，至多 $rs$ 个，与共有 $rs+1$ 项矛盾。

> **注（非严格单调版）**：若序列允许重复元素，则把“递增/递减”改为“不减/不增”（即 $a_{i_1}\le\dots\le a_{i_k}$ 或 $a_{i_1}\ge\dots\ge a_{i_k}$，下标严格递增），结论同样成立：任意 $rs+1$ 项序列必含长度 $r+1$ 的不减子序列或长度 $s+1$ 的不增子序列。证明只需把第 2 步改为：$a_i\le a_j$ 时 $I_j\ge I_i+1>I_i$，$a_i\ge a_j$ 时 $D_j\ge D_i+1>D_i$（相等时两者同时成立，数对仍两两不同），其余不变。

**经典例题 2（子集和 / 连续段和同余）**：任意 $n$ 个整数 $a_1,\dots,a_n$ 中，必存在非空连续子段，其和能被 $n$ 整除。

**证明思路**：考虑前缀和 $s_0=0,\ s_k=a_1+\dots+a_k$（$k=1,\dots,n$），共 $n+1$ 个数模 $n$ 只取 $n$ 个余数。由抽屉原理存在 $0\le i<j\le n$ 使 $s_i\equiv s_j\pmod n$，于是连续段 $a_{i+1}+\dots+a_j=s_j-s_i\equiv0\pmod n$（且 $j>i$ 保证非空）。

---

## 4.3 生成函数（OGF 与 EGF）

| **核心结论** |
| :--- |
| OGF 以 $A(x)=\sum a_nx^n$ 编码“有序拼接”，擅长有理函数与线性递推；EGF 以 $\hat A(x)=\sum a_n\frac{x^n}{n!}$ 编码“标号集划分”，使 $\mathrm{SET}$ 化为指数 $\exp(\hat A)$，从而系统求解 Bell 数、排列与 Cayley 树。 |

### 4.3.1 形式幂级数环 $\mathbb{C}[[x]]$

**形式幂级数（formal power series）**是形式记号 $F(x)=\sum_{n\ge0}a_nx^n$（$a_n\in\mathbb{C}$），不要求收敛；$[x^n]F$ 记其 $n$ 次项系数。

**运算定义**：

- **加法**：$[x^n](F+G)=a_n+b_n$。
- **乘法（Cauchy 卷积）**：$[x^n](FG)=\sum_{k=0}^{n}a_kb_{n-k}$。
- **复合**：$F(G(x))=\sum_{n\ge0}a_nG(x)^n$，要求 $G(0)=0$ 以使每个系数只依赖有限项。

**可逆条件**：$F\in\mathbb{C}[[x]]$ 在乘法下可逆（存在 $G$ 使 $FG=1$）当且仅当常数项 $[x^0]F=a_0\ne0$。此时逆元系数递归确定：

$$
b_0=\frac{1}{a_0},\qquad b_n=-\frac{1}{a_0}\sum_{k=1}^{n}a_kb_{n-k}\quad(n\ge1).
$$

由此 $\mathbb{C}[[x]]$ 是整环，且 $1+x$、$e^x$ 等常数项非零的级数均可逆；求 $(1-x)^{-1}=\sum_{n\ge0}x^n$ 是最基本的可逆性应用。

> **注**：形式幂级数可逆当且仅当存在 $G\in\mathbb{C}[[x]]$ 使 $FG=1$，这等价于常数项 $a_0\ne0$（若 $a_0=0$，则 $FG$ 的常数项恒为 $0$，不可能等于 $1$）。

### 4.3.2 普通生成函数（OGF）

**定义**：数列 $\{a_n\}$ 的 OGF 为 $A(x)=\sum_{n\ge0}a_nx^n$。

**线性递推与有理函数**：若 $a_n=c_1a_{n-1}+\dots+c_da_{n-d}$（$n\ge d$），分母 $Q(x)=1-c_1x-\dots-c_dx^d$，则 $Q(x)A(x)=P(x)$ 为次数 $<d$ 的多项式，故 $A(x)=P(x)/Q(x)$。

**部分分式展开**：在 $\mathbb{C}$ 上分解 $Q(x)=\prod_i(1-\lambda_ix)^{m_i}$，一般有理函数可写为

$$
A(x)=H(x)+\sum_i\sum_{j=1}^{m_i}\frac{\alpha_{ij}}{(1-\lambda_ix)^j},\qquad [x^n]\frac{1}{(1-\lambda x)^j}=\binom{n+j-1}{j-1}\lambda^n,
$$

其中 $H(x)$ 为多项式部分（当 $\deg P\ge\deg Q$ 时出现；若递推首项系数 $c_d\ne0$，则 $\deg P<d=\deg Q$，故 $H(x)=0$）。从而 $a_n$ 是多项式乘指数 $\lambda_i^n$ 的有限和；对特征根 $\lambda_i$（重数 $k$）的贡献为 $P_i(n)\lambda_i^n$，其中 $\deg P_i\le k-1$；$Q(x)$ 的根正是 $\lambda_i$ 的倒数，而 $j$ 阶极点项贡献 $j-1$ 次多项式。

**例（Fibonacci 数列）**：$F_0=0,F_1=1,F_n=F_{n-1}+F_{n-2}$。设 $F(x)=\sum F_nx^n$，则 $F(x)-xF(x)-x^2F(x)=x$，即

$$
F(x)=\frac{x}{1-x-x^2}.
$$

设 $\phi=\frac{1+\sqrt5}{2}$，$\hat\phi=\frac{1-\sqrt5}{2}$，则 $1-x-x^2=(1-\phi x)(1-\hat\phi x)$，部分分式得

$$
F(x)=\frac{1}{\sqrt5}\Bigl(\frac{1}{1-\phi x}-\frac{1}{1-\hat\phi x}\Bigr),\qquad F_n=\frac{\phi^n-\hat\phi^n}{\sqrt5}.
$$

> **注意**：Fibonacci 数列常见两种初值约定：$F_0=0,F_1=1$ 对应 $F(x)=\dfrac{x}{1-x-x^2}$；另一种 $f_0=f_1=1$ 对应 $f(x)=\dfrac{1}{1-x-x^2}$，二者满足 $f_n=F_{n+1}$，只是下标平移。

**广义二项式定理**：对任意 $\alpha\in\mathbb{C}$，

$$
(1+x)^\alpha=\sum_{n\ge0}\binom{\alpha}{n}x^n,\qquad \binom{\alpha}{n}=\frac{\alpha(\alpha-1)\cdots(\alpha-n+1)}{n!}.
$$

**Catalan 数的 OGF 推导**：设 $C(x)=\sum_{n\ge0}C_nx^n$。由递推 $C_{n+1}=\sum_{i=0}^nC_iC_{n-i}$ 得

$$
C(x)-1=x\,C(x)^2.
$$

用求根公式并取满足 $C(0)=1$ 的根：$C(x)=\dfrac{1-\sqrt{1-4x}}{2x}$。由广义二项式定理，$\sqrt{1-4x}=1-2\sum_{n\ge1}\frac{1}{n}\binom{2n-2}{n-1}x^n$，整理得

$$
C(x)=\sum_{n\ge0}\frac{1}{n+1}\binom{2n}{n}x^n.
$$

**状态机/递推建方程示例（$3\times n$ 多米诺骨牌覆盖）**：$3\times n$ 棋盘仅当 $n$ 为偶数可覆盖。按从左到右逐列扫描，以“当前列已被左侧横骨牌占据的格子轮廓”为状态。仅靠上下对称并不能把轮廓化为两类；可达的对称类共四类：$\{000\},\{111\},\{001,100\},\{011,110\}$。消去中间轮廓或直接分解完整棋盘与缺角棋盘，得两类辅助序列并建立递推：

1. 令 $a_n$ 为 $3\times 2n$ 棋盘的覆盖数，$d_n$ 为 $3\times(2n+1)$ 棋盘去掉一个角格后的覆盖数。
2. 得

$$
a_0=d_0=1,\qquad a_n=a_{n-1}+2d_{n-1},\qquad d_n=a_n+d_{n-1}.
$$

3. 消去 $d_n$ 得 $a_n=4a_{n-1}-a_{n-2}$，即 $a_0=1,a_1=3$，$a_n=3,11,41,153,\dots$。
4. 对 $A(x)=\sum a_nx^n$ 两边乘 $1-4x+x^2$ 得 $A(x)=\dfrac{1-x}{1-4x+x^2}$。

### 4.3.3 指数生成函数（EGF）

**定义**：数列 $\{a_n\}$ 的 EGF 为 $\hat A(x)=\sum_{n\ge0}a_n\dfrac{x^n}{n!}$。当 $a_n$ 计数“$n$ 元有标号集合上的组合结构”时使用。

**有标号乘积（二项卷积）**：若结构 $C$ 由 $A$-结构与 $B$-结构把标号集划分为两部分独立构造，则 $c_n=\sum_{k=0}^{n}\binom{n}{k}a_kb_{n-k}$，等价于

$$
\hat C(x)=\hat A(x)\hat B(x).
$$

**$\exp$ 公式（集合分解）**：若结构是“若干互不相交的非空 $A$-结构组成的无序集合（$\mathrm{SET}$）”（要求 $a_0=\hat A(0)=0$），则

$$
\hat C(x)=\exp(\hat A(x))=\sum_{k\ge0}\frac{\hat A(x)^k}{k!}.
$$

这里 $\frac{1}{k!}$ 正好消去 $k$ 个相同 $A$-分量之间的排列；并且 $c_n=\sum_k \frac{1}{k!}n![x^n]\hat A^k$ 等价于按分量数 $k$ 划分标号集。

> **关键区别**：$\mathrm{SET}$ 公式只对 EGF 成立（$\hat C=\exp(\hat A)$）；对 OGF，无标号多重集需用 Pólya 型变换 $\exp\bigl(\sum_{k\ge1}A(x^k)/k\bigr)$，不能直接把 $A(x)$ 代入指数。

**典型例子**：

| 有标号结构 | 构造描述 | EGF 方程与结果 |
|---|---|---|
| 集合的划分 / Bell 数 | 非空块的无序集合；块 $=$ 原子（非空集） | $\hat A=e^x-1$，故 $\hat B(x)=\exp(e^x-1)$，$B_n=\sum_k S(n,k)$ |
| 排列 | 循环的无序集合；$k$ 元循环有 $(k-1)!$ 种 | 循环 EGF $\sum_{k\ge1}(k-1)!\frac{x^k}{k!}=-\ln(1-x)$，故 $\hat P(x)=\frac{1}{1-x}=\sum n!\frac{x^n}{n!}$ |
| 有标号根树（Cayley） | 根 $=$ 一个标号 $\times$ 子树的无序集合 | $\hat R(x)=x\exp(\hat R(x))$，Lagrange 反演得 $R_n=n^{n-1}$，无根树 $T_n=n^{n-2}$ |
| 有标号平面二叉树 | 结点 $=$ 标号 $\times$（左、右子树各为空或二叉树） | $\hat T(x)=x(1+\hat T(x))^2$，故 $t_n=n!\,C_n$（$n\ge1$），且 $t_0=0$ |

**Lagrange 反演（用于 $\hat R=xe^{\hat R}$，$n\ge1$）**：若 $R=x\phi(R)$ 且 $\phi(0)\ne0$，则 $[x^n]R(x)=\frac{1}{n}[u^{n-1}]\phi(u)^n$。取 $\phi(u)=e^u$ 得 $[x^n]R=\frac{1}{n}\frac{n^{n-1}}{(n-1)!}=\frac{n^{n-1}}{n!}$，即 $R_n=n^{n-1}$（$n\ge1$）；无根树由每棵 $n$ 顶点树对应 $n$ 个根的选择，得 $T_n=n^{n-2}$（$n\ge1$）。

### 4.3.4 自然数幂和与 Bernoulli 数

**Bernoulli 数（Bernoulli numbers）**由 EGF 定义：

$$
\frac{x}{e^x-1}=\sum_{n\ge0}B_n\frac{x^n}{n!},\qquad B_0=1,\ B_1=-\frac12,\ B_2=\frac16,\ B_4=-\frac1{30},\ B_{2k+1}=0\ (k\ge1).
$$

由 $\frac{x}{e^x-1}(e^x-1)=x$ 比较 $x^{n+1}$ 系数得递推 $\sum_{k=0}^{n}\binom{n+1}{k}B_k=0$（$n\ge1$）。奇数下标消失源于 $\frac{x}{e^x-1}+\frac{x}{2}=\frac{x}{2}\coth\frac{x}{2}$ 是偶函数。

**幂和公式（Faulhaber）**：令 $S_m(n)=\sum_{k=0}^{n-1}k^m$（$m\ge0$）。由几何级数

$$
\sum_{m\ge0}S_m(n)\frac{x^m}{m!}=\sum_{k=0}^{n-1}e^{kx}=\frac{e^{nx}-1}{e^x-1}=\frac{e^{nx}-1}{x}\cdot\frac{x}{e^x-1}.
$$

展开 $\frac{e^{nx}-1}{x}=\sum_{i\ge0}\frac{n^{i+1}}{(i+1)!}x^i$ 并与 Bernoulli 级数相乘，比较 $x^m$ 系数得

$$
S_m(n)=\sum_{k=0}^{m}\binom{m}{k}B_k\frac{n^{m-k+1}}{(m-k+1)}=\frac{1}{m+1}\sum_{k=0}^{m}\binom{m+1}{k}B_k\,n^{m+1-k}.
$$

例如 $m=1$：$S_1(n)=\frac{n^2}{2}-\frac{n}{2}=\binom{n}{2}$；$m=2$：$S_2(n)=\frac{1}{3}(n^3-\frac32n^2+\frac12n)=\frac{n(n-1)(2n-1)}{6}$。

> **易错**：Bernoulli 数约定 $B_1=-\frac12$（由 $\frac{x}{e^x-1}$ 的展开决定）；另一些教材用 $B_1=+\frac12$ 的约定，代入幂和公式时符号会不同，查表或套公式前须核对约定。

### 4.3.5 OGF 与 EGF 对比速查表

| 维度 | 普通生成函数 OGF | 指数生成函数 EGF |
|---|---|---|
| 定义 | $A(x)=\sum a_nx^n$ | $\hat A(x)=\sum a_n\frac{x^n}{n!}$ |
| 适用对象 | 无标号（不可区分）对象、序列计数 | 有标号（可区分）对象、组合结构 |
| 乘积意义 | 卷积 $c_n=\sum_k a_kb_{n-k}$（有序拼接） | 二项卷积 $c_n=\sum_k\binom{n}{k}a_kb_{n-k}$（标号集划分） |
| 集合构造 | 一般无简单闭式（多重集需 $\exp(\sum A(x^k)/k)$ 型变换） | $\mathrm{SET}(A)\Rightarrow\hat C=\exp(\hat A)$ |
| 典型方程 | $C=1+xC^2$（Catalan） | $\hat R=xe^{\hat R}$（Cayley 树）、$\hat B=\exp(e^x-1)$（Bell） |
| 典型系数公式 | 部分分式 + $\binom{n+j-1}{j-1}\lambda^n$ | 展开 $\hat A^k/k!$ 或 Lagrange 反演 |

---

## 4.4 Burnside 引理与 Pólya 计数定理

| **核心结论** |
| :--- |
| Burnside 引理把轨道数化为不动点数的平均 $\lvert X/G\rvert=\frac{1}{\lvert G\rvert}\sum_g\lvert X^g\rvert$；Pólya 计数把 $g$-不动染色数化为轮换指数 $Z_G$，取代变量即得无权或带权的等价类计数。 |

### 4.4.1 群作用回顾与 Burnside 引理

**群作用（group action）**：有限群 $G$ 在集合 $X$ 上的作用是同态 $\rho:G\to\mathrm{Sym}(X)$，即映射 $G\times X\to X$，$(g,x)\mapsto g\cdot x$，满足 $e\cdot x=x$，$(gh)\cdot x=g\cdot(h\cdot x)$。Burnside 引理的有限计数版本要求 $X$ 为有限集（下节设 $G$ 作用于有限集 $X$）。

- **轨道（orbit）**：$Gx=\{g\cdot x:g\in G\}$；$X$ 被划分为若干轨道，等价类即“在 $G$ 作用下同构”的对象，轨道集记 $X/G$。
- **稳定子（stabilizer）**：$G_x=\{g\in G:g\cdot x=x\}$；轨道–稳定子定理 $\lvert Gx\rvert=\dfrac{\lvert G\rvert}{\lvert G_x\rvert}$。
- **不动点集（fixed point set）**：$X^g=\{x\in X:g\cdot x=x\}$。

**Burnside 引理**：设有限群 $G$ 作用于有限集 $X$，则 $\lvert X/G\rvert=\dfrac{1}{\lvert G\rvert}\displaystyle\sum_{g\in G}\lvert X^g\rvert$。

**核心证明思路**：对 $(g,x)$ 满足 $g\cdot x=x$ 的双重计数。

1. 按 $g$ 求和得 $\sum_g\lvert X^g\rvert$。
2. 按 $x$ 求和得 $\sum_x\lvert G_x\rvert$。
3. 对每个轨道 $Gx$，$\sum_{y\in Gx}\lvert G_y\rvert=\lvert Gx\rvert\cdot\lvert G_x\rvert=\lvert G\rvert$（稳定子共轭，大小相同），故总和等于 $\lvert G\rvert\cdot\lvert X/G\rvert$。
4. 除以 $\lvert G\rvert$ 即得。

> **易错**：~~“Burnside 引理只统计单位元的不动点”~~ 必须对**所有** $g\in G$ 的不动点数求平均；只算恒等置换相当于直接数全部染色，得到的是 $\lvert X\rvert$ 而非轨道数。

### 4.4.2 轮换指数多项式

对 $g\in G$ 作为 $n$ 元集上的置换，记 $c_k(g)$ 为 $g$ 的轮换分解中长为 $k$ 的轮换个数，$\sum_k k\,c_k(g)=n$。

**轮换指数多项式（cycle index polynomial）**定义为

$$
Z_G(s_1,s_2,\dots,s_n)=\frac{1}{\lvert G\rvert}\sum_{g\in G}\prod_{k=1}^{n}s_k^{c_k(g)}.
$$

**常见群的轮换指数**：

| 群 | 作用 | 轮换指数 $Z_G$ |
|---|---|---|
| 循环群 $C_n$（$n$ 阶） | 正 $n$ 边形旋转 | $\displaystyle\frac{1}{n}\sum_{d\mid n}\varphi(d)\,s_d^{\,n/d}$ |
| 二面体群 $D_n$（$2n$ 阶） | 正 $n$ 边形旋转与反射 | $n$ 奇：$\frac12 Z_{C_n}+\frac12 s_1s_2^{(n-1)/2}$；$n$ 偶：$\frac12 Z_{C_n}+\frac14\bigl(s_1^2s_2^{(n-2)/2}+s_2^{n/2}\bigr)$ |
| 对称群 $S_n$ | $n$ 元集合的置换 | $\displaystyle\sum_{\sum kc_k=n}\prod_k\frac{s_k^{c_k}}{k^{c_k}c_k!}$ |
| 正方体旋转群（$24$ 阶） | 作用于 $6$ 个面 | $\frac{1}{24}\bigl(s_1^6+6s_1^2s_4+3s_1^2s_2^2+8s_3^2+6s_2^3\bigr)$ |
| 正方体旋转群（$24$ 阶） | 作用于 $8$ 个顶点 | $\frac{1}{24}\bigl(s_1^8+8s_1^2s_3^2+6s_4^2+9s_2^4\bigr)$ |
| $S_4$ | 作用于 $K_4$ 的 $6$ 条边 | $\frac{1}{24}\bigl(s_1^6+9s_1^2s_2^2+8s_3^2+6s_2s_4\bigr)$ |

**说明**：

- $C_n$ 中旋转 $j$ 步的置换由 $\gcd(j,n)$ 个长为 $n/\gcd(j,n)$ 的轮换组成，按 $d=n/\gcd(j,n)$ 分类，轮换步数是 $\varphi(d)$。
- 二面体群的反射在 $n$ 奇时均为“$1$ 个不动点 $+$ $(n-1)/2$ 个对换”，在 $n$ 偶时分为过对顶点（$2$ 个不动点 $+$ $(n-2)/2$ 个对换）与过对边中点（$n/2$ 个对换）两类。
- 正方体旋转按其转轴分类：过对面中心（$90^\circ/270^\circ$ 共 $6$ 个、$180^\circ$ 共 $3$ 个）、过对顶点（$120^\circ$ 共 $8$ 个）、过对棱中点（$180^\circ$ 共 $6$ 个），加上恒等置换共 $24$ 个。

### 4.4.3 Pólya 计数定理

设有限群 $G$ 作用于 $n$ 个位置，每个位置用颜色集 $C$ 中的颜色染色，$X=C^n$ 为全部染色；$G$ 通过置换位置作用于 $X$，轨道即“在 $G$ 下等价的染色模式”。

**Pólya 计数定理（无权形式）**：用 $m$ 种颜色染色的不等价模式数为

$$
\lvert X/G\rvert=\frac{1}{\lvert G\rvert}\sum_{g\in G}m^{\,c(g)}=Z_G(m,m,\dots,m),
$$

其中 $c(g)=\sum_k c_k(g)$ 是 $g$ 的轮换总数。

**核心证明思路**：染色被 $g$ 固定当且仅当同一轮换内的位置同色，每个轮换可独立选 $m$ 种颜色，故 $\lvert X^g\rvert=m^{c(g)}$；再代入 Burnside 引理。

**Pólya 计数定理（带权形式）**：给颜色 $i$ 赋形式权 $w_i$，染色的权为各位置颜色权之积，令幂和 $p_k(w)=\sum_{i}w_i^k$，则不等价染色的权生成函数为

$$
F(w)=\frac{1}{\lvert G\rvert}\sum_{g\in G}\prod_{k}p_k(w)^{c_k(g)}=Z_G\bigl(p_1(w),p_2(w),\dots,p_n(w)\bigr),
$$

即把 $s_k$ 替换为 $p_k(w)$。特别地，若每种颜色对应单变量权生成函数 $f(t)=\sum_i t^{w_i}$，则 $p_k$ 化为 $f(t^k)$，总权生成函数为 $F(t)=Z_G\bigl(f(t),f(t^2),\dots,f(t^n)\bigr)$。

**核心证明思路**：

1. 对固定的 $g$，一个被 $g$ 固定的染色在每个长为 $k$ 的轮换上取同一种颜色 $i$，对权的贡献为 $w_i^k$。
2. 故所有不动染色的权和为 $\prod_k\bigl(\sum_iw_i^k\bigr)^{c_k(g)}=\prod_kp_k^{c_k(g)}$。
3. 在 Burnside 引理中对求和与加权同时进行即得。

> **易错**：~~“Pólya 定理只能数颜色数固定的染色”~~ 带权形式用 $p_k(w)=\sum_iw_i^k$ 携带颜色权重，可同时处理不同颜色规则（如项链按珠子种类计权、烷基按碳数计权）；无权形式只是把每个 $w_i$ 取 $1$ 的特例。

### 4.4.4 经典应用

- **项链染色（循环群 $C_n$）**：$n$ 颗珠、$m$ 色，旋转等价：

$$
N(n,m)=Z_{C_n}(m,\dots,m)=\frac{1}{n}\sum_{d\mid n}\varphi(d)\,m^{n/d}.
$$

- **手环染色（二面体群 $D_n$）**：在项链基础上再计入翻转：

$$
B(n,m)=\frac{1}{2n}\Bigl(\sum_{d\mid n}\varphi(d)m^{n/d}+R(n,m)\Bigr),
$$

其中 $R(n,m)=n\,m^{(n+1)/2}$（$n$ 奇）；$R(n,m)=\frac{n}{2}\bigl(m^{n/2+1}+m^{n/2}\bigr)$（$n$ 偶）。例：$n=4,m=2$ 时项链数为 $6$，手环数为 $\frac12\cdot6+\frac14(2^3+2^2)=6$。

- **正方体面染色**：由 4.4.2 中面作用的轮换指数，

$$
\text{模式数}=\frac{1}{24}\bigl(m^6+3m^4+12m^3+8m^2\bigr),
$$

$m=2$ 时得 $10$ 种；顶点染色代 $s_k=m$ 得 $\frac{1}{24}\bigl(m^8+17m^4+6m^2\bigr)$，$m=2$ 时得 $23$ 种。

- **四点图的同构计数（$S_4$ 作用于 $K_4$ 的 $6$ 条边）**：边染 $2$ 色（有边/无边），代入上表：

$$
\frac{1}{24}\bigl(2^6+9\cdot 2^4+8\cdot 2^2+6\cdot 2^2\bigr)=\frac{64+144+32+24}{24}=11,
$$

即 $4$ 个顶点上恰有 $11$ 个互不同构的简单图。

- **无标号根树（Pólya 迭代思路）**：无标号根树可视为“根接上若干棵无标号根树组成的多重集”，多重集的轮换指数来自对称群 $S_k$，由此得到

$$
t(x)=x\exp\Bigl(\sum_{k\ge1}\frac{t(x^k)}{k}\Bigr).
$$

- **烷基自由基（$\mathrm{C}_n\mathrm{H}_{2n+1}$）**：碳骨架是根的度 $\le3$、其余顶点度 $\le4$（即每个结点至多有 $3$ 个子树）的无标号根树。把根下 $3$ 个可空子树视作 $S_3$ 作用下的等价类，用 $Z_{S_3}(s_1,s_2,s_3)=\frac16(s_1^3+3s_1s_2+2s_3)$ 代入 $s_k=R(x^k)$，再加上空树 $1$，得优雅的闭式函数方程：

$$
R(x)=1+\frac{x}{6}\Big(R(x)^3+3R(x)R(x^2)+2R(x^3)\Big).
$$

其中 $R(x)=\sum r_nx^n$ 以 $r_n$ 记 $\mathrm{C}_n\mathrm{H}_{2n+1}$ 的异构体数（$r_0=1$ 对应空树），展开得 $R(x)=1+x+x^2+2x^3+4x^4+8x^5+17x^6+\cdots$。若不使用闭式迭代，也可按 4.4.2 的对称群轮换指数（$S_0,S_1,S_2,S_3$ 分别为 $1$、$s_1$、$\frac12(s_1^2+s_2)$、$\frac16(s_1^3+3s_1s_2+2s_3)$）逐层比较系数求得；无标号平面二叉树则直接由 Catalan 数 $C_n$ 计数。

> **易错**：~~“烷基自由基的根也必须有 $4$ 个碳-碳键”~~ 自由基碳形成三个单键并具有一个未成对电子，其中至多三个单键为碳–碳键，故根结点的子树数上限是 $3$；其余碳原子度 $\le4$ 也即最多 $3$ 个子树，这正是方程中 $S_3$ 的来历。

---

## 本章核心定理与公式速查表

| 主题 | 核心公式 |
|---|---|
| 基本计数 | $n^{\underline k}=\frac{n!}{(n-k)!}$；$\binom{n}{k}$；隔板法 $\binom{n+k-1}{k}$；$(x_1+\dots+x_r)^n$ 的多项式定理 |
| 恒等式 | Pascal：$\binom{n}{k}=\binom{n-1}{k-1}+\binom{n-1}{k}$；Vandermonde：$\binom{m+n}{k}=\sum_j\binom{m}{j}\binom{n}{k-j}$；吸收律 $\binom{n}{k}=\frac{n}{k}\binom{n-1}{k-1}$（$1\le k\le n$）；反演 $a_n=\sum_k(-1)^{n-k}\binom{n}{k}b_k$ |
| 球与桶 | $k^n$；$\sum_{j=0}^{k}S(n,j)$；$k!S(n,k)$；$\binom{n+k-1}{n}$；$\binom{n-1}{k-1}$；$S(n,k)$；$S(n,k)=S(n-1,k-1)+kS(n-1,k)$ |
| Catalan 数 | $C_n=\frac{1}{n+1}\binom{2n}{n}$；$C_{n+1}=\sum_{i=0}^nC_iC_{n-i}$；$C(x)=1+xC(x)^2=\frac{1-\sqrt{1-4x}}{2x}$ |
| 容斥原理 | $\lvert U\setminus\bigcup A_i\rvert=\sum_S(-1)^{\lvert S\rvert}\lvert\bigcap_{i\in S}A_i\rvert$；$D_n=n!\sum_{k=0}^n\frac{(-1)^k}{k!}$；$k!S(m,k)=\sum_{j=0}^k(-1)^j\binom{k}{j}(k-j)^m$；$\varphi(n)=n\prod_{p\mid n}(1-\frac1p)$ |
| 抽屉原理 | $n>m$ 则某盒 $\ge2$ 个；至少 $\lceil n/m\rceil$ 个；Erdős–Szekeres：$rs+1$ 项必有长 $r+1$ 递增或长 $s+1$ 递减子序列（允许重复时改为不减/不增） |
| 形式幂级数 | $F$ 可逆 $\iff [x^0]F\ne0$；$b_0=a_0^{-1}$，$b_n=-a_0^{-1}\sum_{k=1}^na_kb_{n-k}$ |
| OGF | 常系数齐次线性递推数列的 OGF 为 $A=P/Q$，部分分式 $[x^n](1-\lambda x)^{-j}=\binom{n+j-1}{j-1}\lambda^n$；$F(x)=\frac{x}{1-x-x^2}$；$A(x)=\frac{1-x}{1-4x+x^2}$ |
| EGF | $\hat A\hat B$ 乘积为二项卷积；$\mathrm{SET}$：$\exp(\hat A)$；Bell：$\exp(e^x-1)$；排列：$\frac{1}{1-x}$；根树：$R=xe^R$，$R_n=n^{n-1}$，$T_n=n^{n-2}$ |
| Bernoulli 数 | $\frac{x}{e^x-1}=\sum B_n\frac{x^n}{n!}$；$\sum_{k=0}^n\binom{n+1}{k}B_k=0$（$n\ge1$）；$\sum_{k=0}^{n-1}k^m=\frac{1}{m+1}\sum_{k=0}^m\binom{m+1}{k}B_kn^{m+1-k}$ |
| Burnside / Pólya | $\lvert X/G\rvert=\frac{1}{\lvert G\rvert}\sum_g\lvert X^g\rvert$；$Z_G(s_1,\dots,s_n)=\frac{1}{\lvert G\rvert}\sum_g\prod_k s_k^{c_k(g)}$；无权 $Z_G(m,\dots,m)$；带权 $Z_G(p_1,p_2,\dots)$ |
| 轮换指数 | $Z_{C_n}=\frac1n\sum_{d\mid n}\varphi(d)s_d^{n/d}$；$Z_{D_n}$ 分奇偶；正方体面：$\frac{1}{24}(s_1^6+6s_1^2s_4+3s_1^2s_2^2+8s_3^2+6s_2^3)$；烷基：$R(x)=1+\frac{x}{6}(R(x)^3+3R(x)R(x^2)+2R(x^3))$ |
