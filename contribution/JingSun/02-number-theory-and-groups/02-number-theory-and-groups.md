# 第二部分：初等数论与群论

## 2.1 初等数论

| **核心结论** |
| :--- |
| 带余除法是整数的欧几里得结构之源，由此导出 Bézout 恒等式与唯一素因子分解；同余与 CRT 把模 $n$ 的问题拆成两两互素的素数幂分量，Euler / Fermat 定理则是单位群 $\mathbb{Z}_n^\times$ 上的 Lagrange 定理。 |

### 2.1.1 整除、带余除法与最大公因数

- **整除（Divisibility）**：对 $a,b\in\mathbb{Z}$，$b\neq 0$，若存在 $q\in\mathbb{Z}$ 使 $a=qb$，称 $b\mid a$。

- **带余除法（Division Algorithm）**：对任意 $a\in\mathbb{Z}$ 与 $b>0$，存在唯一 $q,r\in\mathbb{Z}$ 使

$$
a=qb+r,\qquad 0\le r<b.
$$

  *证明思路*：

  1. 存在性：取 $q=\lfloor a/b\rfloor$，$r=a-qb$。
  2. 唯一性：若 $a=qb+r=q'b+r'$，则 $b(q-q')=r'-r$，由 $0\le r,r'<b$ 得 $\lvert r'-r\rvert<b$，故 $q=q'$，$r=r'$。$\square$

- **最大公因数（Greatest Common Divisor，GCD）**：设 $a,b\in\mathbb{Z}$ 不全为 $0$，$d=\gcd(a,b)$ 指 $d\mid a$、$d\mid b$，且任意公因子均整除 $d$（约定 $d>0$；另约定 $\gcd(0,0)=0$）。

- **Bézout 恒等式（Bézout's Identity）**：对不全为 $0$ 的整数 $a,b$，存在 $x,y\in\mathbb{Z}$ 使

$$
\gcd(a,b)=ax+by.
$$

  *证明思路*：

  1. 令 $S=\{ax+by:x,y\in\mathbb{Z},\ ax+by>0\}$，由 $a,b$ 不全为 $0$ 知 $S\neq\varnothing$，取最小元 $d=ax_0+by_0$。
  2. 对 $a$ 作带余除法 $a=qd+r$（$0\le r<d$），则 $r=a(1-qx_0)+b(-qy_0)\in S\cup\{0\}$，由 $d$ 最小知 $r=0$，故 $d\mid a$；同理 $d\mid b$，故 $d$ 为公因子。
  3. 若 $c\mid a,b$，则 $c\mid ax_0+by_0=d$，故 $d=\gcd(a,b)$。$\square$

- **欧几里得算法（Euclidean Algorithm）**：设 $a\in\mathbb{Z},b>0$，令 $r_0=a,r_1=b$，反复作带余除法

$$
r_{i-1}=q_i r_i+r_{i+1},\qquad 0\le r_{i+1}<r_i,
$$

  直到 $r_{k+1}=0$，则 $r_k=\gcd(a,b)$。理由是 $\gcd(r_{i-1},r_i)=\gcd(r_i,r_{i+1})$，且最后 $\gcd(r_k,0)=r_k$。

- **扩展欧几里得算法（Extended Euclidean Algorithm）**：在递推中同步维护 $r_i=s_i a+t_i b$。初值 $(s_0,t_0)=(1,0)$，$(s_1,t_1)=(0,1)$，由 $r_{i+1}=r_{i-1}-q_i r_i$ 得

$$
s_{i+1}=s_{i-1}-q_i s_i,\qquad t_{i+1}=t_{i-1}-q_i t_i.
$$

  终止时 $r_k=s_k a+t_k b=\gcd(a,b)$，同时给出 Bézout 系数，时间复杂度 $O(\log\max(\lvert a\rvert,\lvert b\rvert))$。

### 2.1.2 素数、Euclid 引理与算术基本定理

- **素数（Prime）与合数**：$p>1$ 且仅有正因子 $1,p$ 的整数称为素数；大于 $1$ 的非素数称为合数。

- **Euclid 引理**：若 $p$ 为素数且 $p\mid ab$，则 $p\mid a$ 或 $p\mid b$。

  *证明思路*：若 $p\nmid a$，则 $\gcd(p,a)=1$。由 Bézout 恒等式有 $px+ay=1$，两边乘 $b$ 得 $pbx+aby=b$；$p$ 整除左边两项，故 $p\mid b$。$\square$

- **算术基本定理（Fundamental Theorem of Arithmetic，唯一素因子分解）**：每个整数 $n>1$ 可唯一写成

$$
n=p_1^{e_1}p_2^{e_2}\cdots p_k^{e_k},\qquad p_1<\cdots<p_k\text{ 为素数},\ e_i\ge 1,
$$

  且不计顺序时唯一。

  *证明思路*：

  1. 存在性：对 $n$ 归纳（若 $n$ 非素数，写 $n=ab$ 且 $1<a,b<n$，分别分解）。
  2. 唯一性：若 $p_1^{e_1}\cdots p_k^{e_k}=q_1^{f_1}\cdots q_l^{f_l}$，由 Euclid 引理，$p_1$ 必整除某个 $q_j$，素性给出 $p_1=q_j$；消去 $p_1$ 后重复并归纳。$\square$

- **素数无穷多（Euclid）**：若只有有限个 $p_1,\dots,p_r$，则 $N=p_1\cdots p_r+1$ 的素因子 $q$ 不在列表中，否则 $q\mid 1$，矛盾。

### 2.1.3 同余、剩余类与 Euler 函数

- **同余（Congruence）**：$a\equiv b\pmod n$ 当且仅当 $n\mid a-b$。同余是 $\mathbb{Z}$ 上的等价关系，且与加法、乘法相容。

- **剩余类与简化剩余系**：商集 $\mathbb{Z}_n=\mathbb{Z}/n\mathbb{Z}=\{[a]_n:a\in\mathbb{Z}\}$ 在模 $n$ 加法、乘法下构成交换环；其中可逆元集合

$$
\mathbb{Z}_n^\times=\{[a]_n:\gcd(a,n)=1\}
$$

  构成乘法群，称为模 $n$ 的**单位群**；**简化剩余系**则指恰含每个单位类一个整数代表的集合。

- **Euler 函数（Euler's Totient Function）**：$\varphi(n)=\lvert\{1\le a\le n:\gcd(a,n)=1\}\rvert=\lvert\mathbb{Z}_n^\times\rvert$，约定 $\varphi(1)=1$。

- **性质与公式**：

  1. **积性**：若 $\gcd(m,n)=1$，则 $\varphi(mn)=\varphi(m)\varphi(n)$；
  2. **计算公式**：若 $n=\prod_{i=1}^k p_i^{e_i}$，则

$$
\varphi(n)=n\prod_{i=1}^k\left(1-\frac1{p_i}\right)=\prod_{i=1}^k p_i^{e_i-1}(p_i-1);
$$

  3. **除数和公式**：$\displaystyle\sum_{d\mid n}\varphi(d)=n$。

  *证明思路*：

  1. (1) 由中国剩余定理（§2.1.4），映射 $\mathbb{Z}_{mn}^\times\to\mathbb{Z}_m^\times\times\mathbb{Z}_n^\times$，$[a]_{mn}\mapsto([a]_m,[a]_n)$ 是双射，故个数相乘。
  2. (2) 对素数幂 $p^e$，$1,\dots,p^e$ 中与 $p^e$ 不互素的恰为 $p,2p,\dots,p^{e-1}p$ 共 $p^{e-1}$ 个，故 $\varphi(p^e)=p^e-p^{e-1}$，再由积性即得。
  3. (3) 将 $\{1,\dots,n\}$ 按 $\gcd(a,n)=d$ 分类：满足 $\gcd(a,n)=d$（$d\mid n$）的 $a$ 恰形如 $a=db$，其中 $1\le b\le n/d$ 且 $\gcd(b,n/d)=1$，共 $\varphi(n/d)$ 个；对 $d\mid n$ 求和得 $n=\sum_{d\mid n}\varphi(n/d)=\sum_{d\mid n}\varphi(d)$。$\square$

### 2.1.4 中国剩余定理与 Fermat–Euler 定理

- **中国剩余定理（Chinese Remainder Theorem，CRT）**：设 $n_1,\dots,n_k\in\mathbb{Z}_{>0}$ 两两互素，$n=n_1\cdots n_k$。则映射

$$
\Phi:\mathbb{Z}_n\to\mathbb{Z}_{n_1}\times\cdots\times\mathbb{Z}_{n_k},\qquad [x]_n\mapsto([x]_{n_1},\dots,[x]_{n_k})
$$

  是环同构；等价地，同余方程组 $x\equiv a_i\pmod{n_i}$（$1\le i\le k$）对任意 $a_i$ 有唯一解模 $n$。

  *证明思路*：

  1. $\Phi$ 保持加法、乘法；若 $\Phi([x])=0$，则每个 $n_i\mid x$，由两两互素得 $n\mid x$，故 $\Phi$ 单射；两边均有 $n$ 个元素，故为双射。
  2. 构造性求解：令 $N_i=n/n_i$，取 $t_i$ 使 $t_iN_i\equiv1\pmod{n_i}$，$e_i=t_iN_i$，则 $x\equiv\sum_i a_ie_i\pmod n$。$\square$

- **Fermat 小定理（Fermat's Little Theorem）**：设 $p$ 为素数。对任意整数 $a$ 有 $a^p\equiv a\pmod p$；若 $p\nmid a$，则 $a^{p-1}\equiv1\pmod p$。

- **Euler 定理（Euler's Theorem）**：若 $\gcd(a,n)=1$，则

$$
a^{\varphi(n)}\equiv1\pmod n.
$$

  *证明思路*（群论视角，见 §2.2.3）：设 $G=\mathbb{Z}_n^\times$，则 $\lvert G\rvert=\varphi(n)$。左乘 $x\mapsto ax$ 是 $G$ 上双射，于是 $\prod_{x\in G}x=\prod_{x\in G}ax=a^{\varphi(n)}\prod_{x\in G}x$，消去可逆的 $\prod x$ 得 $a^{\varphi(n)}\equiv1\pmod n$。取 $n=p$ 且 $p\nmid a$ 即得 Fermat 小定理的第二形式。$\square$

### 2.1.5 RSA 公钥密码体制

- **密钥生成**：

  1. 随机选取两个不同的大素数 $p,q$，令 $n=pq$，$\varphi(n)=(p-1)(q-1)$；
  2. 选取 $1<e<\varphi(n)$ 使 $\gcd(e,\varphi(n))=1$；
  3. 计算 $d\equiv e^{-1}\pmod{\varphi(n)}$，即 $ed=1+k\varphi(n)$（$k\in\mathbb{Z}_{\ge0}$）；
  4. 公钥为 $(n,e)$，私钥为 $(n,d)$（实际中另存 $p,q$ 以加速解密）。

- **加解密（RSA 体制）**：明文 $m\in\{0,1,\dots,n-1\}$，加密 $c\equiv m^e\pmod n$；解密 $m'\equiv c^d\pmod n$。

- **正确性验证**：需证 $c^d\equiv m^{ed}\equiv m\pmod n$，即证模 $p$ 与模 $q$ 均成立，再用 CRT。

  1. 若 $\gcd(m,n)=1$：由 Euler 定理 $m^{\varphi(n)}\equiv1\pmod n$，故 $m^{ed}=m^{1+k\varphi(n)}\equiv m\pmod n$。
  2. 若 $\gcd(m,n)\ne1$：因 $n=pq$ 且 $p,q$ 为不同素数，必有 $p\mid m$ 或 $q\mid m$（或两者）。
     - 对 $p$：若 $p\mid m$，则 $m\equiv0\pmod p$，故 $m^{ed}\equiv0\equiv m\pmod p$；若 $p\nmid m$，则由 Fermat 小定理及 $p-1\mid ed-1$，得 $m^{ed}\equiv m\pmod p$。
     - 对 $q$：若 $q\mid m$，则同样 $m^{ed}\equiv0\equiv m\pmod q$；若 $q\nmid m$，则 $ed\equiv1\pmod{(p-1)(q-1)}$ 蕴含 $ed\equiv1\pmod{q-1}$，由 Fermat 小定理 $m^{q-1}\equiv1\pmod q$，故 $m^{ed}=m(m^{q-1})^t\equiv m\pmod q$。
     - 于是 $m^{ed}\equiv m\pmod p$ 且 $\pmod q$，由 $p,q$ 互素及 CRT，得 $m^{ed}\equiv m\pmod n$。

  因此解密总能正确恢复明文。

> **易错**：RSA 正确性~~只需对 $\gcd(m,n)=1$ 验证~~不能只验证互素情形；当 $p\mid m$ 时 $m$ 不可逆，Euler 定理失效，须回到模 $p$、模 $q$ 分别检验，再用 CRT 合并。

### 2.1.6 Stern–Brocot 树

- **中位分数（Mediant）**：两个分数 $\frac ab<\frac cd$（$b,d>0$）的中位分数为

$$
\frac ab\oplus\frac cd:=\frac{a+c}{b+d}.
$$

- **构造**：初始边界为 $\frac01$ 与 $\frac10$（视为 $0$ 与 $+\infty$）。每一步将当前区间的中位分数插入，得到根为 $\frac11$ 的二叉树：节点 $\frac mn$ 的左子节点为它与左边界的中位分数，右子节点为它与右边界的中位分数（等价地，逐层把所有相邻分数之间的中位分数插入）。

- **核心性质**：设 $\frac ab<\frac cd$ 为相邻分数（$b>0,\ d\ge0$），且 $bc-ad=1$。则：

  1. 中位分数严格位于两者之间，且为最简分数：第一式对 $b>0,\ d\ge0$ 成立，

  $$
  \frac{a+c}{b+d}-\frac ab=\frac{bc-ad}{b(b+d)}>0,
  $$

  第二式

  $$
  \frac cd-\frac{a+c}{b+d}=\frac{bc-ad}{d(b+d)}>0
  $$

  需 $d>0$；当 $d=0$（右边界为 $\frac10=+\infty$）时以 $\frac{a+c}{b+d}<+\infty$ 代之。若 $g\mid a+c$ 且 $g\mid b+d$，则 $g\mid b(a+c)-a(b+d)=bc-ad=1$，故 $\lvert g\rvert=1$（取 $g>0$ 即 $g=1$）。

  2. 任何严格介于 $\frac ab,\frac cd$ 之间的最简分数 $\frac pq$（$q>0,\ \gcd(p,q)=1$）均可唯一写成

  $$
  \frac pq=\frac{ka+lc}{kb+ld},\qquad k,l\in\mathbb{Z}_{>0},\ \gcd(k,l)=1,
  $$

  其中 $k=cq-dp$，$l=bp-aq$（解行列式 $\pm1$ 的线性方程组）；特别地 $q=kb+ld\ge b+d$；当 $b,d>0$ 时等号仅在 $(k,l)=(1,1)$ 即 $\frac pq=\frac{a+c}{b+d}$ 时成立，而当 $d=0$ 时 $q=kb$，等号仅在 $k=1$ 时成立。

  3. 树的中序遍历严格递增；每次插入的中位分数与左右相邻分数仍满足行列式 $1$，故归纳可知树上每个分数最简，且任意相邻分数满足 $bc-ad=1$。

- **与 $\mathbb{Q}_{>0}$ 的一一对应**：每个正有理数恰好出现一次。

  *证明思路*：

  1. 对最简分数 $\frac pq>0$（$\gcd(p,q)=1$），从初始区间 $(\frac01,\frac10)$ 出发：目标 $\frac pq$ 若等于当前中位分数即停止；若小于中位分数则进入左子区间，否则进入右子区间。
  2. 设 $\frac pq=\frac{ka+lc}{kb+ld}$（$k,l>0,\ \gcd(k,l)=1$）位于相邻边界 $\frac ab<\frac cd$（$bc-ad=1$）之间，则

  $$
  \frac{a+c}{b+d}-\frac pq=\frac{k-l}{q(b+d)}.
  $$

  3. 若 $\frac pq<\frac{a+c}{b+d}$ 即 $k>l$，在左子区间中 $\frac pq$ 的系数变为 $(k-l,l)$，系数和由 $k+l$ 严格降为 $k$；若 $\frac pq>\frac{a+c}{b+d}$ 即 $k<l$，右子区间中系数变为 $(k,l-k)$，系数和降为 $l$；若 $k=l$，由 $\gcd(k,l)=1$ 得 $k=l=1$，此时 $\frac pq$ 正是中位分数。
  4. 系数和为正整数且严格下降，故有限步内必命中；而每一步的大小比较唯一决定路径，故表达式唯一。$\square$

- **LR 串与区间矩阵**：记

$$
L=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad R=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad \det L=\det R=1,
$$

  故 $L,R\in\mathrm{SL}_2(\mathbb{Z})$。对单词 $w=w_1\cdots w_k\in\{L,R\}^*$，令 $M_w=w_1w_2\cdots w_k$（按字母顺序作矩阵乘积，空词为单位阵）。用矩阵

$$
M=\begin{pmatrix}c&a\\d&b\end{pmatrix}
$$

  表示左边界 $\frac ab$、右边界 $\frac cd$，则 $\det M=bc-ad=1$，初始 $M_\varepsilon=I$。直接计算得

$$
\begin{pmatrix}c&a\\d&b\end{pmatrix}L=\begin{pmatrix}c+a&a\\d+b&b\end{pmatrix},\qquad \begin{pmatrix}c&a\\d&b\end{pmatrix}R=\begin{pmatrix}c&a+c\\d&b+d\end{pmatrix},
$$

  分别对应边界 $(\frac ab,\frac{a+c}{b+d})$ 与 $(\frac{a+c}{b+d},\frac cd)$。因此左移右乘 $L$、右移右乘 $R$，且 $M_w\in\mathrm{SL}_2(\mathbb{Z})$ 恒成立（行列式恒为 $1$）；单词 $w$ 对应的最简分数 $\frac{a+c}{b+d}$ 之分子分母列向量恰为

$$
\binom{a+c}{b+d}=M_w\binom11.
$$

  例如 $LR=\begin{pmatrix}1&1\\1&2\end{pmatrix}$ 给出 $\binom23$ 即 $\frac23$，$RL=\begin{pmatrix}2&1\\1&1\end{pmatrix}$ 给出 $\binom32$ 即 $\frac32$。于是 $w\mapsto M_w\binom11$ 给出 $\{L,R\}^*\leftrightarrow\mathbb{Q}_{>0}$ 的一一对应。

- **查找算法**：给定最简分数 $\frac pq>0$：

  1. 初始化 $M=I$（左边界 $\frac01$，右边界 $\frac10$）；
  2. 设 $M=\begin{pmatrix}c&a\\d&b\end{pmatrix}$，比较 $p(b+d)$ 与 $q(a+c)$：
     - 相等：输出当前 LR 串并结束；
     - $p(b+d)<q(a+c)$：记下 $L$，令 $M\leftarrow ML$；
     - $p(b+d)>q(a+c)$：记下 $R$，令 $M\leftarrow MR$；
  3. 重复直至相等；返回的串即为该分数的唯一 LR 表示。把连续相同字母批量处理（其长度对应连分数的部分商），以游程编码表示只需 $O(\log\max(p,q))$ 次算术运算；若要显式输出整个 LR 串，则另需 $\Theta(\lvert w\rvert)$ 时间（如 $\frac pq=\frac N1$ 时串为 $R^{N-1}$，长度 $N-1$）。

---

## 2.2 群、子群、陪集与商群

| **核心结论** |
| :--- |
| Lagrange 定理 $\lvert G\rvert=[G:H]\lvert H\rvert$ 是有限群计数的主轴；正规子群恰是商群 $G/N$ 良定义的充要条件，它把同态、核与商群纳入统一框架。 |

### 2.2.1 代数结构与群公理

- **代数结构层次**：

| 代数结构 | 公理 |
| --- | --- |
| 半群（Semigroup） | 非空集合 + 封闭二元运算 + 结合律 |
| 幺半群（Monoid） | 半群 + 存在单位元 |
| 群（Group） | 幺半群 + 每个元素有逆元 |
| Abel 群（Abelian Group） | 群 + 乘法交换律 |

- **群公理**：$(G,\cdot)$ 为群，若乘法封闭、满足结合律，存在 $e\in G$ 使 $eg=ge=g$ 对所有 $g$ 成立，且每个 $g$ 有 $g^{-1}\in G$ 使 $g^{-1}g=gg^{-1}=e$。

- **基本事实**：

  - 单位元唯一：若 $e,e'$ 均为单位元，则 $e=ee'=e'$。
  - 逆元唯一：若 $g',g''$ 均为 $g$ 的逆，则 $g'=g'e=g'(gg'')=(g'g)g''=eg''=g''$。
  - 消去律成立：$ab=ac\Rightarrow b=c$；$(ab)^{-1}=b^{-1}a^{-1}$，$(g^{-1})^{-1}=g$。
  - 记号：$\lvert G\rvert$ 记群的阶（元素个数）；$\lvert g\rvert=\mathrm{ord}(g)$ 记元素阶：最小正整数 $n$ 使 $g^n=e$，若不存在则 $\lvert g\rvert=\infty$。

- **经典例子**：

  - $(\mathbb{Z},+)$ 为无限循环群；$(\mathbb{Z}_n,+)$ 为 $n$ 阶循环群，生成元 $[1]_n$。
  - $\mathbb{Z}_n^\times$（乘法）：阶为 $\varphi(n)$ 的 Abel 群。
  - **对称群 $S_n$（Symmetric Group）**：$\{1,\dots,n\}$ 上全部置换，$\lvert S_n\rvert=n!$，$n\ge3$ 时非交换；$n\ge2$ 时 $A_n$（偶置换）为正规子群且 $[S_n:A_n]=2$。
  - **二面体群 $D_n$（Dihedral Group）**：正 $n$ 边形的对称群，$\lvert D_n\rvert=2n$，

  $$
  D_n=\langle r,s\mid r^n=s^2=1,\ srs=r^{-1}\rangle.
  $$

  - **一般线性群 $\mathrm{GL}_n(F)$（General Linear Group）**：域 $F$ 上 $n\times n$ 可逆矩阵在矩阵乘法下的群；若 $\lvert F\rvert=q$，则

  $$
  \lvert\mathrm{GL}_n(\mathbb{F}_q)\rvert=(q^n-1)(q^n-q)\cdots(q^n-q^{n-1}),
  $$

  $\mathrm{SL}_n(F)=\{A:\det A=1\}$ 是其正规子群；$n\ge2$ 时非交换。
  - **自由群 $F(S)$（Free Group）**：字母表 $S$ 及其逆元组成的全部有限约化词（无相邻的 $aa^{-1}$ 或 $a^{-1}a$）在拼接约化下构成的群；满足泛性质：任意映射 $S\to G$ 唯一延拓为同态 $F(S)\to G$。$\lvert S\rvert=1$ 时 $F(S)\cong\mathbb{Z}$，$\lvert S\rvert\ge2$ 时非交换。

### 2.2.2 子群与循环群

- **子群（Subgroup）**：$H\subseteq G$ 称为子群（$H\le G$），若 $H$ 在 $G$ 的乘法下自身为群。等价地：$e\in H$，且 $a,b\in H\Rightarrow ab\in H$，$a\in H\Rightarrow a^{-1}\in H$。

- **判定法则**：非空 $H\subseteq G$ 是子群当且仅当

$$
\forall a,b\in H,\qquad ab^{-1}\in H.
$$

  （若 $G$ 有限，非空且对乘法封闭已足够：对 $a\in H$，$a,a^2,\dots$ 有限必重复，得 $a^m=e$，从而 $a^{-1}=a^{m-1}\in H$。）

  *证明思路*：

  1. 必要性显然。
  2. 充分性：取 $a\in H$ 得 $aa^{-1}=e\in H$；取 $a=e$ 得 $b^{-1}\in H$；再取 $a,b\in H$，得 $a(b^{-1})^{-1}=ab\in H$。$\square$

- **生成子群**：对 $S\subseteq G$，$\langle S\rangle$ 为包含 $S$ 的最小子群，由所有有限乘积 $s_1^{\pm1}\cdots s_k^{\pm1}$（$s_i\in S$）组成。

- **循环群（Cyclic Group）**：存在 $g$ 使 $G=\langle g\rangle=\{g^k:k\in\mathbb{Z}\}$。显然 $\lvert g\rvert=\lvert\langle g\rangle\rvert$。

- **循环群的结构**：

  1. **分类**：若 $\lvert G\rvert=n<\infty$，则 $G\cong\mathbb{Z}_n$；若 $\lvert G\rvert=\infty$，则 $G\cong\mathbb{Z}$。
  2. **子群**：循环群的子群仍循环；若 $\lvert G\rvert=n$，则对每个 $d\mid n$ 恰有一个 $d$ 阶子群 $\langle g^{n/d}\rangle$；子群格与 $n$ 的因子格反同构。
  3. **素数阶群**：若 $\lvert G\rvert=p$ 为素数，则 $G$ 必为循环群（由 §2.2.3 Lagrange 推论：任取 $g\ne e$，$\lvert\langle g\rangle\rvert\mid p$ 且 $>1$，故 $G=\langle g\rangle$）。

  *证明思路*：映射 $k\mapsto g^k$ 是从 $\mathbb{Z}$ 到 $G$ 的满同态，当 $g$ 为有限阶时核为 $n\mathbb{Z}$（$n=\lvert g\rvert$），当 $\lvert g\rvert=\infty$ 时核为 $\{0\}$（即 $n=0$ 的情形），故 $G\cong\mathbb{Z}/n\mathbb{Z}$。若 $H\le G$，原像为 $m\mathbb{Z}$，则 $H=\langle g^m\rangle$ 循环；有限情形 $\langle g^m\rangle$ 的阶为 $n/\gcd(n,m)$，故 $d$ 阶子群唯一为 $\langle g^{n/d}\rangle$。$\square$

### 2.2.3 陪集、指数与 Lagrange 定理

- **陪集（Coset）**：对 $H\le G$，$a\in G$，左陪集 $aH=\{ah:h\in H\}$，右陪集 $Ha=\{ha:h\in H\}$。

- **陪集性质**：$aH=bH\iff a^{-1}b\in H\iff b\in aH$；任意两个左陪集或相等或不相交；$\lvert aH\rvert=\lvert H\rvert$（$h\mapsto ah$ 为双射）。故 $G=\bigsqcup_{i\in I}g_iH$，其中 $[G:H]=\lvert I\rvert$（若 $[G:H]<\infty$ 可写成 $i=1,\dots,r$）。左、右陪集个数相等，记 $[G:H]=r$，称为 $H$ 在 $G$ 中的**指数（Index）**。

- **Lagrange 定理**：若 $G$ 有限，$H\le G$，则

$$
\lvert G\rvert=[G:H]\,\lvert H\rvert,\qquad\text{特别地 } \lvert H\rvert\mid \lvert G\rvert.
$$

  *证明思路*：由陪集分解，每个陪集大小 $\lvert H\rvert$，共 $[G:H]$ 个，计数即得。$\square$

- **推论**：

  1. 对任意 $g\in G$，$\lvert g\rvert=\lvert\langle g\rangle\rvert$ 整除 $\lvert G\rvert$，且 $g^{\lvert G\rvert}=e$；
  2. 素数阶群必为循环群；
  3. 若 $K\le H\le G$，则 $[G:K]=[G:H][H:K]$；
  4. Fermat 小定理与 Euler 定理的群论证明：$\lvert\mathbb{Z}_n^\times\rvert=\varphi(n)$，对 $[a]_n\in\mathbb{Z}_n^\times$，其阶整除 $\varphi(n)$，故 $[a]_n^{\varphi(n)}=[1]_n$，即 $a^{\varphi(n)}\equiv1\pmod n$；取 $n=p$ 得 Fermat 小定理。

### 2.2.4 正规子群、单群与商群

- **正规子群（Normal Subgroup）**：$N\le G$ 称为正规子群（$N\trianglelefteq G$），若对所有 $g\in G$ 有

$$
gNg^{-1}=N\qquad(\text{等价地 } gN=Ng,\ \text{即左陪集等于右陪集}).
$$

- **正规性不传递**：例如在 $D_4=\langle r,s\mid r^4=s^2=1,\ srs=r^{-1}\rangle$ 中，令 $H=\langle s\rangle$，$K=\langle r^2,s\rangle\cong V_4$，则 $H\trianglelefteq K$（$K$ 为 Abel 群）、$K\trianglelefteq D_4$（指数为 $2$），但 $rsr^{-1}=r^2s$，故 $rHr^{-1}=\langle r^2s\rangle\ne H$，$H\not\trianglelefteq D_4$。指数为 $2$ 的子群总是正规的（左、右陪集都只有两个，必相等）。

> **易错**：正规关系~~是等价关系~~不可传递；$H\trianglelefteq K\trianglelefteq G$ 推不出 $H\trianglelefteq G$，上述 $D_4$ 中 $H=\langle s\rangle$ 即反例。注意 $rHr^{-1}=\langle rsr^{-1}\rangle=\langle r^2s\rangle$，并非 $\langle s\rangle$。

- **单群（Simple Group）**：非平凡群 $G$ 若只有正规子群 $\{e\}$ 与 $G$，称为单群。Abel 单群恰为素数阶循环群 $\mathbb{Z}_p$。

- **商群（Quotient Group）**：设 $N\trianglelefteq G$。在左陪集集合 $G/N=\{aN:a\in G\}$ 上定义

$$
(aN)(bN)=(ab)N.
$$

- **良定义性**：若 $aN=a'N$，$bN=b'N$，则 $a'=an_1$，$b'=bn_2$（$n_1,n_2\in N$），于是

$$
a'b'=an_1bn_2=ab\,(b^{-1}n_1b)\,n_2\in abN,
$$

  其中 $b^{-1}n_1b\in N$ 用了正规性。故 $a'b'N=abN$，乘法与代表元选取无关。此时 $G/N$ 为群，单位元 $eN=N$，$(aN)^{-1}=a^{-1}N$，$\lvert G/N\rvert=[G:N]$。

### 2.2.5 中心、中心化子与正规化子

- **中心（Center）**：$Z(G)=\{z\in G:zg=gz,\ \forall g\in G\}$，是 $G$ 的 Abel 正规子群；$G$ 为 Abel 群 $\iff Z(G)=G$。
- **中心化子（Centralizer）**：对 $x\in G$，$C_G(x)=\{g\in G:gx=xg\}$ 是子群（不必正规）；$x\in Z(G)\iff C_G(x)=G$。
- **正规化子（Normalizer）**：对 $H\le G$，$N_G(H)=\{g\in G:gHg^{-1}=H\}$ 是子群，$H\trianglelefteq N_G(H)$；$N_G(H)$ 是 $G$ 中使 $H$ 正规的最大子群，$N_G(H)=G\iff H\trianglelefteq G$。
- **关系**：$Z(G)=\bigcap_{x\in G}C_G(x)\le C_G(x)\le N_G(\langle x\rangle)$；$C_G(H)\le N_G(H)$；$H$ 为 Abel 群时 $H\le C_G(H)$。

> **易错**：切勿混淆中心 $Z(G)$ 与中心化子 $C_G(x)$：$Z(G)$ 是与**所有**元素交换的元素之集（必正规），而 $C_G(x)$ 只要求与**单个** $x$ 交换，且 $Z(G)=\bigcap_{x\in G}C_G(x)$。
>
> **易错**：中心化子 $C_G(x)$ 与正规化子 $N_G(H)$ 是不同对象；总有 $C_G(x)\le N_G(\langle x\rangle)$，但一般 $C_G(x)\ne N_G(\langle x\rangle)$。

---

## 2.3 群同态、同构定理与有限生成 Abel 群

| **核心结论** |
| :--- |
| 群同态的单射性等价于核的平凡性；同构还要求满射，四大同构定理把任意同态与商群化归为 $G/\ker\phi\cong\mathrm{im}\phi$；有限生成 Abel 群则完全由秩与不变因子（或初等因子）分类。 |

### 2.3.1 同态、核、像与自同构

- **群同态（Group Homomorphism）**：$\phi:G\to H$ 满足 $\phi(ab)=\phi(a)\phi(b)$ 对所有 $a,b\in G$。由此得 $\phi(e_G)=e_H$，$\phi(g^{-1})=\phi(g)^{-1}$，$\phi(g^n)=\phi(g)^n$。

- **核与像**：

$$
\ker\phi=\{g\in G:\phi(g)=e_H\}\trianglelefteq G,\qquad \mathrm{im}\phi=\{\phi(g):g\in G\}\le H.
$$

- **基本性质**：$\phi$ 单射 $\iff\ker\phi=\{e\}$；$\phi$ 满射 $\iff\mathrm{im}\phi=H$。双射同态称为同构（Isomorphism），记 $G\cong H$。$G$ 到自身的同态称自同态（集合 $\mathrm{End}(G)$），双射自同态称自同构（Automorphism），$\mathrm{Aut}(G)$ 在复合下构成群。

  *证明思路*：

  1. $\phi(e)=\phi(e)^2$ 消去得 $\phi(e)=e_H$；$\phi(g)\phi(g^{-1})=\phi(e)=e_H$ 得逆元关系。
  2. $\ker\phi$ 为子群：若 $\phi(a)=\phi(b)=e$，则 $\phi(ab^{-1})=e$。正规性：对 $g\in G,n\in\ker\phi$，$\phi(gng^{-1})=\phi(g)e\phi(g)^{-1}=e$。像为子群：$\phi(a)\phi(b)^{-1}=\phi(ab^{-1})$。
  3. 单射刻画：若 $\ker\phi=\{e\}$，$\phi(a)=\phi(b)\Rightarrow\phi(a^{-1}b)=e\Rightarrow a=b$；反之单射且 $\phi(g)=e=\phi(e)$ 得 $g=e$。$\square$

- **内自同构（Inner Automorphism）**：对 $g\in G$，$c_g:G\to G$，$x\mapsto gxg^{-1}$ 是自同构。映射 $\Phi:G\to\mathrm{Aut}(G)$，$g\mapsto c_g$ 是同态（$c_{gh}=c_g\circ c_h$），核为 $Z(G)$，像为内自同构群 $\mathrm{Inn}(G)$。由第一同构定理

$$
\mathrm{Inn}(G)\cong G/Z(G).
$$

  并且 $\mathrm{Inn}(G)\trianglelefteq\mathrm{Aut}(G)$：对 $\sigma\in\mathrm{Aut}(G)$ 有 $\sigma c_g\sigma^{-1}=c_{\sigma(g)}$。商 $\mathrm{Out}(G)=\mathrm{Aut}(G)/\mathrm{Inn}(G)$ 称外自同构群（Outer Automorphism Group）。$G$ 为 Abel 群时 $\mathrm{Inn}(G)=\{1\}$。

### 2.3.2 群的四大同构定理

- **第一同构定理（First Isomorphism Theorem）**：设 $\phi:G\to H$ 为同态，则

$$
G/\ker\phi\cong\mathrm{im}\phi,\qquad g\ker\phi\mapsto\phi(g).
$$

  *证明思路*：

  1. 良定义：$g'\in g\ker\phi\iff g^{-1}g'\in\ker\phi\iff\phi(g')=\phi(g)$；
  2. 同态性由 $\phi$ 的同态性；满射到像显然；
  3. 核为 $\ker\bar\phi=\{g\ker\phi:\phi(g)=e_H\}=\{\ker\phi\}$（单位陪集这单个元素），故单射。$\square$

- **第二同构定理（Second Isomorphism Theorem）**：设 $H\le G$，$N\trianglelefteq G$。则 $HN\le G$，$H\cap N\trianglelefteq H$，且

$$
HN/N\cong H/(H\cap N).
$$

  *证明思路*：

  1. $HN=NH$（因 $N$ 正规）故 $HN$ 为子群。
  2. 考虑同态 $\psi:H\to HN/N$，$h\mapsto hN$：任意 $hnN=hN=\psi(h)$，故满射；核为 $\{h:hN=N\}=H\cap N$；
  3. 对 $\psi$ 用第一同构定理。$\square$

- **第三同构定理（Third Isomorphism Theorem）**：设 $N\trianglelefteq G$，$M\trianglelefteq G$ 且 $N\le M$。则 $M/N\trianglelefteq G/N$，且

$$
(G/N)/(M/N)\cong G/M.
$$

  *证明思路*：定义 $\pi:G/N\to G/M$，$gN\mapsto gM$。

  1. 良定义：若 $gN=g'N$，则 $g^{-1}g'\in N\subseteq M$，故 $gM=g'M$；
  2. $\pi$ 显然为满同态；$\pi(gN)=M\iff g\in M\iff gN\in M/N$，故核为 $M/N$（从而是正规子群）；
  3. 用第一同构定理。$\square$

- **第四同构定理（对应定理，Correspondence Theorem）**：设 $N\trianglelefteq G$，$\pi:G\to G/N$ 为标准商同态。则 $H\mapsto H/N$ 给出子群集合 $\{H:G\ge H\ge N\}$ 到 $\{L:L\le G/N\}$ 的双射，逆映射为 $L\mapsto\pi^{-1}(L)$；并且

  - $\pi^{-1}(\pi(H))=HN$（当 $N\le H$ 时等于 $H$）；
  - $H_1\le H_2\iff H_1/N\le H_2/N$，且 $[G:H]=[G/N:H/N]$；
  - $H\trianglelefteq G\iff H/N\trianglelefteq G/N$。

  *证明思路*：对任意 $L\le G/N$，$\pi^{-1}(L)$ 为 $G$ 的子群且 $\pi(\pi^{-1}(L))=L$（满射）。若 $N\le H$，则 $g\in\pi^{-1}(\pi(H))\iff\exists h\in H,gN=hN\iff g\in HN=H$。指数与正规性由商映射诱导的**陪集集合**之间的映射 $G/H\to(G/N)/(H/N)$，$gH\mapsto(gN)(H/N)$ 为双射、以及 $gHg^{-1}=H\iff(gN)(H/N)(gN)^{-1}=H/N$ 得到。$\square$

> **关键区别**：$HN\le G\iff HN=NH$；第二同构定理中 $N\trianglelefteq G$ 是充分条件（更弱地 $H\le N_G(N)$ 即足够）。第三同构定理要求 $N\trianglelefteq G$ 且 $M\trianglelefteq G$ 并有 $N\le M$，此时才有 $M/N\trianglelefteq G/N$ 与 $(G/N)/(M/N)\cong G/M$，不可只假设 $N\trianglelefteq M$。

### 2.3.3 直积

- **外直积（External Direct Product）**：$G_1\times G_2$ 按分量运算 $(g_1,g_2)(h_1,h_2)=(g_1h_1,g_2h_2)$ 构成群，$\lvert G_1\times G_2\rvert=\lvert G_1\rvert\lvert G_2\rvert$；有限多个同理，且 $G_1\times G_2\cong G_2\times G_1$。

- **内直积判定（Internal Direct Product）**：设 $H,K\le G$。则 $\mu:H\times K\to G$，$(h,k)\mapsto hk$ 为同构（此时称 $G=H\times K$ 为内直积）当且仅当

$$
H\trianglelefteq G,\qquad K\trianglelefteq G,\qquad H\cap K=\{e\},\qquad HK=G.
$$

  *证明思路*：

  1. 若 $\mu$ 为同构：像 $HK=G$；$\ker\mu=\{(h,k):hk=e\}\cong H\cap K=\{e\}$；对 $h\in H$，$g=ab\in HK$，$ghg^{-1}=a(bhb^{-1})a^{-1}\in H$，故 $H\trianglelefteq G$，同理 $K\trianglelefteq G$。
  2. 反之，由 $H,K$ 正规，$hkh^{-1}k^{-1}=(hkh^{-1})k^{-1}\in K$ 且 $=h(kh^{-1}k^{-1})\in H$，故属于 $H\cap K=\{e\}$，即 $hk=kh$；
  3. 于是 $\mu$ 为同态，满射由 $HK=G$，核为 $\{(h,h^{-1}):h\in H\cap K\}=\{(e,e)\}$。$\square$

- **多个因子的推广**：映射 $\mu:H_1\times\cdots\times H_n\to G$，$(h_1,\dots,h_n)\mapsto h_1\cdots h_n$ 为同构，当且仅当各 $H_i\trianglelefteq G$，$G=H_1\cdots H_n$，且 $H_i\cap\big(H_1\cdots\widehat{H_i}\cdots H_n\big)=\{e\}$。

### 2.3.4 有限生成 Abel 群基本定理

- **定理（有限生成 Abel 群基本定理）**：设 $G$ 为有限生成 Abel 群。

  1. **不变因子形式**：存在唯一的 $r\ge0$ 与唯一的整数 $1<n_1\mid n_2\mid\cdots\mid n_k$（$G$ 有限时 $r=0$），使

  $$
  G\cong\mathbb{Z}^r\oplus\mathbb{Z}_{n_1}\oplus\mathbb{Z}_{n_2}\oplus\cdots\oplus\mathbb{Z}_{n_k};
  $$

  $r$ 称为秩（rank），$n_i$ 称为不变因子（invariant factors）；$G$ 有限时 $\lvert G\rvert=n_1\cdots n_k$。

  2. **初等因子形式**：存在唯一（不计顺序）的素数幂 $p_1^{e_1},\dots,p_s^{e_s}$（$e_j\ge1$）及 $r\ge0$，使

  $$
  G\cong\mathbb{Z}^r\oplus\mathbb{Z}_{p_1^{e_1}}\oplus\cdots\oplus\mathbb{Z}_{p_s^{e_s}};
  $$

  这些 $p^e$ 称为初等因子（elementary divisors）。等价地，$G\cong\mathbb{Z}^r\oplus\bigoplus_p G_p$，其中挠子群分解为各素数 $p$ 的主分量 $G_p=\{g\in G:\exists k,\ p^kg=0\}$ 的直和，每个 $G_p$ 是若干循环 $p$-群的直和。

  3. **两种形式的转化**：由 CRT 互相转化：$\mathbb{Z}_m\cong\prod_{p^e\parallel m}\mathbb{Z}_{p^e}$；将初等因子按素数分组、对每个素数把指数按非降序排列并对齐相乘，即得不变因子（$n_k$ 取各素数最高幂之积，$n_{k-1}$ 取次高幂之积，依此类推，不足处补 $1$）。

- **证明思路（Smith 标准形路线）**：

  1. **存在性**：取最小生成元组 $x_1,\dots,x_t$，得满同态 $\mathbb{Z}^t\twoheadrightarrow G$，核 $N\subseteq\mathbb{Z}^t$ 由生成元间的整数关系组成；利用 $\mathbb{Z}$ 上的带余除法（辗转相消）对关系矩阵作行、列初等变换，可化为 Smith 标准形 $\mathrm{diag}(d_1,\dots,d_s,0,\dots,0)$，其中 $d_1\mid\cdots\mid d_s$，于是 $G\cong\mathbb{Z}_{d_1}\oplus\cdots\oplus\mathbb{Z}_{d_s}\oplus\mathbb{Z}^{t-s}$。
  2. **唯一性**：秩 $r$ 由 $G$ 的极大无关生成元个数确定；有限情形主分量 $G_p$ 唯一，令 $a_k=\log_p\lvert\{g\in G_p:p^kg=0\}\rvert$（$a_0=0$），则阶为 $p^k$ 的循环因子的重数为 $2a_k-a_{k-1}-a_{k+1}$，从而唯一确定初等因子。$\square$

- **另证（极小 $\ell_1$-范数消元法）**：对极小生成元数 $t$ 归纳；$\ker(\mathbb{Z}^t\twoheadrightarrow G)=0$ 时 $G\cong\mathbb{Z}^t$。否则：

  1. 在所有 $t$ 元生成组 $(a_1,\dots,a_t)$ 及其非零关系 $(c_1,\dots,c_t)$ 中，取 $\sum_i\lvert c_i\rvert$ 最小者（记最小值为 $d$）；翻转生成元符号（仍为生成组、不改变范数）不妨设各非零 $c_i>0$。
  2. 若关系有两个非零分量，不妨 $0<c_1\le c_j$，作初等变换 $b_1=a_1+\lfloor c_j/c_1\rfloor a_j$，则旧关系在新坐标下为 $(c_1,\dots,c_j\bmod c_1,\dots)$，$\sum\lvert c_i\rvert$ 严格减小，与极小性矛盾；故关系只剩一个分量，不妨 $c_1a_1=0$（$c_1\ne1$，否则 $a_1=0$ 与 $t$ 极小矛盾），且 $a_1$ 的阶恰为 $c_1$。
  3. 若另有关系 $(m,k_2,\dots,k_t)$ 且 $0<m<c_1$（$m\ge c_1$ 时先用 $c_1a_1=0$ 把 $m$ 约化到 $0\le m<c_1$），在坐标 $1$ 与其余非零坐标间反复作辗转相除型生成元初等变换，可将该关系的坐标化为非零坐标的最大公因数 $g=\gcd(m,k_2,\dots,k_t)\le m<c_1$ 的单分量关系；这与范数极小性 $d=c_1$ 矛盾，故 $\langle a_1\rangle\cap\langle a_2,\dots,a_t\rangle=\{0\}$。
  4. 于是 $G=\langle a_1\rangle\oplus\langle a_2,\dots,a_t\rangle$：直接拆出循环直和项 $\langle a_1\rangle\cong\mathbb{Z}_{c_1}$，对 $t-1$ 个生成元的子群归纳即得循环直和分解。

- **同构类计数应用**：设 $n=\prod_{i=1}^t p_i^{e_i}$，则 $n$ 阶 Abel 群的同构类个数为

$$
\prod_{i=1}^t P(e_i),
$$

  其中 $P(e)$ 为 $e$ 的分拆数（把 $e$ 写成非增正整数之和的方案数）。理由：$n$ 阶 Abel 群按主分量分解为各 $p_i$ 群的直积，而 $p^e$ 阶 Abel 群由初等因子唯一决定，即由 $e$ 的分拆 $e=\lambda_1+\cdots+\lambda_s$ 对应 $\mathbb{Z}_{p^{\lambda_1}}\oplus\cdots\oplus\mathbb{Z}_{p^{\lambda_s}}$ 唯一决定。例如 $n=12=2^2\cdot3$ 时 $P(2)P(1)=2\cdot1=2$ 个（$\mathbb{Z}_{12}$ 与 $\mathbb{Z}_2\times\mathbb{Z}_6$）；$n=360=2^3\cdot3^2\cdot5$ 时有 $P(3)P(2)P(1)=3\cdot2\cdot1=6$ 个。

---

## 2.4 群作用、类方程与 Sylow 定理

| **核心结论** |
| :--- |
| 群作用把抽象群实现为集合上的置换，轨道–稳定化子定理与类方程是计数外壳；Cauchy 定理与 Sylow 三大定理给出有限群中 $p$-子群的存在性、包含关系以及 Sylow $p$-子群的共轭性与个数约束，并给出低阶群分类与非单性判定的系统方法。 |

### 2.4.1 群作用

- **定义**：群 $G$ 在集合 $X$ 上的作用（Group Action）为映射 $G\times X\to X$，$(g,x)\mapsto g\cdot x$，满足

$$
e\cdot x=x,\qquad (gh)\cdot x=g\cdot(h\cdot x)\qquad(\forall g,h\in G,\ x\in X).
$$

- **等价刻画**：给定作用可定义 $\rho:G\to\mathrm{Sym}(X)$，$\rho(g)(x)=g\cdot x$；公理保证 $\rho(g)$ 为置换且 $\rho$ 是同态。反之任给同态 $\rho:G\to\mathrm{Sym}(X)$，令 $g\cdot x=\rho(g)(x)$ 即得作用。核 $\ker\rho=\{g:g\cdot x=x,\ \forall x\}$ 称为作用的核；$\ker\rho=\{e\}$ 时称作用忠实（faithful）。

- **典型例子**：

  - **左乘作用（Left Multiplication）**：$G$ 作用在自身 $X=G$ 上，$g\cdot x=gx$；忠实、传递，稳定化子平凡。
  - **共轭作用（Conjugation）**：$G$ 作用在自身 $X=G$ 上，$g\cdot x=gxg^{-1}$；轨道为共轭类，稳定化子为 $C_G(x)$，不动点集为 $Z(G)$。
  - **陪集作用（Coset Action）**：对 $H\le G$，$G$ 作用在左陪集空间 $X=G/H$ 上，$g\cdot(aH)=(ga)H$；传递；$\mathrm{Stab}_G(H)=H$；核为 $\bigcap_{a\in G}aHa^{-1}$。取 $H=\{e\}$ 即左乘（正则）作用。
  - $S_n$ 在 $\{1,\dots,n\}$ 上的自然作用；$D_n$ 在正 $n$ 边形顶点集上的作用。

> **易错**：陪集作用对任意子群 $H\le G$ 都有定义，但只有在 $H\trianglelefteq G$ 时核才等于 $H$、陪集集合 $G/H$ 才是商群；一般核为 $\bigcap_{a\in G}aHa^{-1}$（$H$ 的核，即包含于 $H$ 的最大正规子群）。

### 2.4.2 轨道、稳定化子与轨道–稳定化子定理

- **轨道（Orbit）**：$G\cdot x=\{g\cdot x:g\in G\}$。$x\sim y\iff\exists g\in G,\ y=g\cdot x$ 是等价关系，轨道即其等价类，故 $X$ 是不交轨道之并。若只有一个轨道（即 $X=G\cdot x$ 对某 $x$），称 $G$ 在 $X$ 上传递（transitive）。

- **稳定化子（Stabilizer）**：$G_x=\mathrm{Stab}_G(x)=\{g\in G:g\cdot x=x\}$，是 $G$ 的子群。

- **不动点集（Fixed Points）**：$X^G=\{x\in X:g\cdot x=x,\ \forall g\in G\}=\bigcap_{g\in G}X^g$，其中 $X^g=\{x\in X:g\cdot x=x\}$ 为单个 $g$ 的不动点集；等价地 $x\in X^G\iff G_x=G$。

- **轨道–稳定化子定理（Orbit–Stabilizer Theorem）**：对任意 $x\in X$，

$$
\lvert G\cdot x\rvert=[G:G_x]=\frac{\lvert G\rvert}{\lvert G_x\rvert}\quad(G\text{ 有限时}).
$$

  *证明思路*：映射 $gG_x\mapsto g\cdot x$。

  1. 良定义：$gG_x=g'G_x\iff g^{-1}g'\in G_x\iff (g^{-1}g')\cdot x=x\iff g\cdot x=g'\cdot x$；
  2. 单射由反推，满射显然。故轨道与左陪集一一对应。$\square$

- **推论**：若 $p$-群 $G$ 作用在有限集 $X$ 上，则 $\lvert X\rvert\equiv\lvert X^G\rvert\pmod p$。理由：非不动点轨道大小 $[G:G_x]=p^k>1$ 被 $p$ 整除。特别地，若 $p\nmid\lvert X\rvert$，则 $X^G\ne\varnothing$。

### 2.4.3 共轭类方程与 $p$-群

设 $G$ 为有限群。在共轭作用下，$G$ 分解为共轭类之并；中心元素各自成大小为 $1$ 的共轭类，其余共轭类大小 $[G:C_G(x_i)]>1$。取非中心共轭类代表 $x_1,\dots,x_k$，得：

- **共轭类方程（Class Equation）**：

$$
\lvert G\rvert=\lvert Z(G)\rvert+\sum_{i=1}^k [G:C_G(x_i)],\qquad [G:C_G(x_i)]=\frac{\lvert G\rvert}{\lvert C_G(x_i)\rvert}.
$$

- **定理**：

  1. 若 $\lvert G\rvert=p^n$（$n\ge1$，$p$ 为素数，称 $p$-群），则 $Z(G)\ne\{e\}$，且 $p\mid\lvert Z(G)\rvert$。
  2. 若 $\lvert G\rvert=p^2$，则 $G$ 是 Abel 群。

  *证明思路*：

  1. (1) 对 $p$-群，每个 $[G:C_G(x_i)]$ 是 $p$ 的正幂（$C_G(x_i)\lneq G$ 且指数整除 $\lvert G\rvert$），故 $p$ 整除求和各项；又 $p\mid\lvert G\rvert$，由类方程得 $p\mid\lvert Z(G)\rvert$，故 $\lvert Z(G)\rvert\ge p$。
  2. (2) 若 $G$ 非 Abel，则 $Z(G)\lneq G$；由 (1) 且 $\lvert G\rvert=p^2$ 得 $\lvert Z(G)\rvert=p$，于是 $\lvert G/Z(G)\rvert=p$，为循环群。若 $G/Z(G)=\langle gZ(G)\rangle$，则任意元素形如 $g^iz$（$z\in Z(G)$），任意两元素可交换，故 $G$ 为 Abel 群，矛盾。因此 $Z(G)=G$。其中用到：**若 $G/Z(G)$ 循环，则 $G$ Abel**（同一论证）。$\square$

### 2.4.4 Burnside 引理

- **Burnside 引理（Burnside's Lemma）**：设有限群 $G$ 作用在有限集 $X$ 上，$X^g=\{x\in X:g\cdot x=x\}$，则轨道数

$$
\lvert X/G\rvert=\frac1{\lvert G\rvert}\sum_{g\in G}\lvert X^g\rvert.
$$

  *证明思路*：对集合 $\Omega=\{(g,x):g\cdot x=x\}$ 双重计数：

$$
\sum_{g\in G}\lvert X^g\rvert=\lvert\Omega\rvert=\sum_{x\in X}\lvert\mathrm{Stab}_G(x)\rvert=\sum_{x\in X}\frac{\lvert G\rvert}{\lvert G\cdot x\rvert}=\lvert G\rvert\sum_{\text{轨道 }O}\sum_{x\in O}\frac1{\lvert O\rvert}=\lvert G\rvert\cdot\lvert X/G\rvert.
$$

  这里用到轨道–稳定化子定理。$\square$

- **例（项链计数）**：用 $k$ 种颜色给正 $n$ 边形顶点染色，旋转视为相同，不同染色数为

$$
\frac1n\sum_{d\mid n}\varphi(d)\,k^{n/d}.
$$

  理由：$C_n$ 作用在 $k^n$ 种染色上；旋转 $j$ 步的固定染色在 $\gcd(j,n)$ 个循环节上颜色相同，有 $k^{\gcd(j,n)}$ 种；满足 $\gcd(j,n)=n/d$ 的 $j$ 有 $\varphi(d)$ 个（$d\mid n$），代入 Burnside 引理即得。例如 $n=3,k=2$ 时为 $\frac13(2^3+2\cdot2)=4$。

### 2.4.5 Cauchy 定理与 Sylow 定理

- **Cauchy 定理（Cauchy's Theorem）**：设 $p$ 为素数，$p\mid\lvert G\rvert$，则 $G$ 中存在阶为 $p$ 的元素。

  *证明思路（McKay）*：

  1. 令 $S=\{(g_1,\dots,g_p)\in G^p:g_1g_2\cdots g_p=e\}$。前 $p-1$ 个分量任意，最后一个由 $(g_1\cdots g_{p-1})^{-1}$ 决定，故 $\lvert S\rvert=\lvert G\rvert^{p-1}$ 被 $p$ 整除。
  2. 循环群 $C_p$ 通过循环移位作用在 $S$ 上，每条轨道大小为 $1$ 或 $p$。大小为 $1$ 的轨道对应 $g_1=\cdots=g_p=x$ 且 $x^p=e$，其个数 $N=\#\{x\in G:x^p=e\}$。
  3. 于是 $\lvert S\rvert\equiv N\pmod p$，故 $p\mid N$；又 $x=e$ 总满足，故 $N\ge p$，存在 $x\ne e$ 使 $x^p=e$，其阶整除素数 $p$ 且 $>1$，故为 $p$。$\square$

- **Sylow $p$-子群（Sylow $p$-Subgroup）**：若 $\lvert G\rvert=p^nm$，$p\nmid m$，则 $p$-子群的最大可能阶为 $p^n$，阶为 $p^n$ 的子群称为 Sylow $p$-子群。

- **Sylow 第一定理（存在性）**：设 $\lvert G\rvert=p^nm$，$p\nmid m$，则 $G$ 至少有一个 Sylow $p$-子群；更一般地，对每个 $0\le k\le n$，$G$ 有 $p^k$ 阶子群。

  *证明思路（Wielandt 组合证法）*：

  1. 令 $X$ 为 $G$ 的所有 $p^n$ 元子集之集，$\lvert X\rvert=\binom{p^nm}{p^n}$。$G$ 通过左乘作用在 $X$ 上：$g\cdot A=gA$。
  2. 由

  $$
  \binom{p^nm}{p^n}=m\prod_{j=1}^{p^n-1}\frac{p^nm-j}{p^n-j},
  $$

  且 $1\le j<p^n$ 时 $v_p(p^nm-j)=v_p(p^n-j)=v_p(j)<n$；写 $j=p^vu$（$p\nmid u$，$v<n$），则
  $\frac{p^nm-j}{p^n-j}=\frac{p^{n-v}m-u}{p^{n-v}-u}\equiv1\pmod p$，
  故乘积模 $p$ 等于 $m\not\equiv0$，从而 $\lvert X\rvert\not\equiv0\pmod p$，存在轨道 $G\cdot A$ 的大小不被 $p$ 整除。
  3. 其稳定化子 $G_A$ 在 $A$ 上作用自由（左乘作用在 $G$ 上自由），故 $\lvert G_A\rvert\mid\lvert A\rvert=p^n$；另一方面 $[G:G_A]=\lvert G\cdot A\rvert\not\equiv0\pmod p$ 且 $\lvert G\rvert=p^nm$，故 $p^n\mid\lvert G_A\rvert$。于是 $\lvert G_A\rvert=p^n$，即 Sylow $p$-子群。
  4. 对 $p^k$ 阶子群：对 Sylow $p$-子群 $P$ 的阶归纳，$Z(P)\ne\{e\}$ 给出中心里的 $p$ 阶子群 $\langle z\rangle$，对商群 $P/\langle z\rangle$ 用归纳与对应定理拉回。$\square$

  *另证（类方程归纳法）*：对 $\lvert G\rvert$ 强归纳，证明对每个 $p^k\mid\lvert G\rvert$（$k\ge0$）存在 $p^k$ 阶子群（起点 $\lvert G\rvert=1$ 平凡；共轭类方程见 §2.4.3）。

  1. 情形 $p\nmid\lvert Z(G)\rvert$：由类方程 $\lvert G\rvert=\lvert Z(G)\rvert+\sum_i[G:C_G(x_i)]$ 及 $p\mid\lvert G\rvert$，必有非中心 $x$ 使 $p\nmid[G:C_G(x)]$；因 $C_G(x)\lneq G$ 且 $v_p(\lvert C_G(x)\rvert)=v_p(\lvert G\rvert)\ge k$，对真子群 $C_G(x)$ 用归纳假设即得 $p^k$ 阶子群。
  2. 情形 $p\mid\lvert Z(G)\rvert$：由 Cauchy 定理取中心里的 $p$ 阶子群 $N=\langle z\rangle$；因 $z\in Z(G)$ 故 $N\trianglelefteq G$，且 $\lvert G/N\rvert=\lvert G\rvert/p$。
  3. 对 $G/N$ 用归纳假设，得 $p^{k-1}$ 阶子群 $H/N$；由对应定理 $N\le H\le G$，且 $\lvert H\rvert=p\lvert H/N\rvert=p^k$（$k\ge1$；$k=0$ 取 $\{e\}$）。
  4. 取 $k=n$ 即得 Sylow $p$-子群；故两种情形都完成归纳。$\square$

- **Sylow 第二定理（共轭性）**：设 $\lvert G\rvert=p^nm$，$p\nmid m$。则 $G$ 的任意两个 Sylow $p$-子群共轭；更一般地，若 $P$ 为 Sylow $p$-子群，$Q$ 为任意 $p$-子群，则存在 $g\in G$ 使 $Q\le gPg^{-1}$。

  *证明思路*：

  1. 令 $Q$ 左乘作用在 $G/P$ 上。$\lvert G/P\rvert=m$ 与 $p$ 互素，故存在 $Q$-轨道大小不被 $p$ 整除；
  2. 但 $Q$ 是 $p$-群，轨道大小为 $[Q:Q_{aP}]$，是 $p$ 的幂，故只能为 $1$，即某陪集 $aP$ 被 $Q$ 固定：$QaP=aP\Rightarrow a^{-1}Qa\le P\Rightarrow Q\le aPa^{-1}$。
  3. 取 $Q$ 为 Sylow $p$-子群，由 $\lvert Q\rvert=\lvert P\rvert$ 得 $Q=aPa^{-1}$。$\square$

- **Sylow 第三定理（个数）**：设 $\lvert G\rvert=p^nm$，$p\nmid m$，$n_p$ 为 Sylow $p$-子群个数，$P$ 为任一 Sylow $p$-子群。则

$$
n_p=[G:N_G(P)]\mid m,\qquad n_p\equiv1\pmod p;
$$

  特别地，$n_p=1\iff P\trianglelefteq G$。

  *证明思路*：

  1. 由第二定理，Sylow $p$-子群恰为 $P$ 的共轭，共轭 $gPg^{-1}$ 的个数等于陪集 $gN_G(P)$ 的个数，故 $n_p=[G:N_G(P)]$；由 $P\le N_G(P)$，$[G:N_G(P)]=[G:P]/[N_G(P):P]$ 整除 $[G:P]=m$。
  2. 同余：令 $P$ 通过共轭作用在 $\mathrm{Syl}_p(G)$ 上。不动点是被 $P$ 正规化的 Sylow 子群 $Q$（$P\le N_G(Q)$）；此时 $PQ$ 是 $p$-子群，由 $Q$ 极大得 $PQ=Q$，即 $P\le Q$，又 $\lvert P\rvert=\lvert Q\rvert$，故 $P=Q$。
  3. 不动点只有 $P$ 自身，由 $p$-群作用的轨道大小均为 $p$ 的幂，得 $n_p\equiv1\pmod p$。$\square$

### 2.4.6 Sylow 定理的经典应用

**1. $pq$ 阶群的分类**：设 $p<q$ 为素数，$\lvert G\rvert=pq$。由 Sylow 第三定理，$n_q\mid p$ 且 $n_q\equiv1\pmod q$，因 $p<q$ 得 $n_q=1$，设 $Q\trianglelefteq G$ 为 $q$ 阶正规子群。又 $n_p\mid q$ 且 $n_p\equiv1\pmod p$，故 $n_p\in\{1,q\}$，其中 $n_p=q$ 可能发生当且仅当 $p\mid q-1$。

- 若 $p\nmid q-1$：$n_p=1$，$P\trianglelefteq G$。$P\cap Q=\{e\}$，$\lvert PQ\rvert=pq=\lvert G\rvert$，由内直积判定 $G\cong P\times Q\cong\mathbb{Z}_p\times\mathbb{Z}_q\cong\mathbb{Z}_{pq}$。

- 若 $p\mid q-1$：或者 $n_p=1$，得循环群；或者 $n_p=q$，此时 $G=QP$，$Q\trianglelefteq G$，$Q\cap P=\{e\}$，且 $P$ 通过共轭作用在 $Q$ 上给出同态 $\alpha:P\to\mathrm{Aut}(Q)\cong\mathbb{Z}_{q-1}$。非平凡 $\alpha$（否则 $G\cong P\times Q$ 为循环群）把 $P$ 的生成元送到 $\mathrm{Aut}(Q)$ 的 $p$ 阶元，故得到

$$
G\cong\langle a,b\mid a^q=b^p=1,\ bab^{-1}=a^r\rangle,\qquad r^p\equiv1\pmod q,\ r\not\equiv1\pmod q.
$$

  $C_{q-1}$ 中 $p$ 阶元恰有 $p-1$ 个且互为幂，故非交换情形在同构下唯一。

结论：当 $p\nmid q-1$ 时 $pq$ 阶群只有循环群 $\mathbb{Z}_{pq}$；当 $p\mid q-1$ 时恰有两个同构类：$\mathbb{Z}_{pq}$ 与非交换群。例如 $6=2\cdot3$：$\mathbb{Z}_6$ 与 $S_3\cong D_3$；$15=3\cdot5$：$3\nmid4$，只有 $\mathbb{Z}_{15}$。

**2. 判断给定阶数群非单群的套路**：

- **套路 A（唯一 Sylow 子群）**：对最大素因子 $q$，若 $n_q\mid\lvert G\rvert/q$ 且 $n_q\equiv1\pmod q$ 迫使 $n_q=1$，且该 Sylow $q$-子群为真正规子群（等价地 $\lvert G\rvert$ 另有素因子，保证其阶 $q^n<G$），则 $G$ 非单群。

- **套路 B（元素计数）**：设 $G$ 为合数阶有限单群，则每个 $n_q>1$；当 Sylow $q$-子群阶为素数 $q$（即 $q^2\nmid\lvert G\rvert$）时，不同 Sylow $q$-子群仅交于 $e$，贡献 $n_q(q-1)$ 个 $q$ 阶元；若对各素因子计数总和超过 $\lvert G\rvert-1$，或剩余元素不足以容纳另一族 Sylow 子群，则矛盾。

- **套路 C（正规子群与商群）**：一旦得到真正规子群 $N$（$N\ne\{e\},G$），即非单；若 $G$ 单且 $N\trianglelefteq G$ 非平凡，则 $N=G$，常结合商群阶数导出矛盾。

**3. 低阶群非单性速判**：

| 阶数 | 分解 | 关键约束 | 结论 |
| --- | --- | --- | --- |
| $15$ | $3\cdot5$ | $n_5\mid3,\ n_5\equiv1\pmod5\Rightarrow n_5=1$；$n_3\mid5,\ n_3\equiv1\pmod3\Rightarrow n_3=1$ | $G\cong\mathbb{Z}_{15}$，非单 |
| $30$ | $2\cdot3\cdot5$ | 若单则 $n_5=6,n_3=10$，$6\cdot4+10\cdot2=44>29$ | 矛盾，非单 |
| $56$ | $2^3\cdot7$ | $n_7\in\{1,8\}$；若 $n_7=8$，$8\cdot6=48$ 个 7 阶元，余 $8$ 个元素强制 $n_2=1$ | 非单 |
| $28$ | $2^2\cdot7$ | $n_7\mid4,\ n_7\equiv1\pmod7\Rightarrow n_7=1$ | 非单 |
| $2p$（$p$ 奇素数） | $2\cdot p$ | $n_p\mid2,\ n_p\equiv1\pmod p\Rightarrow n_p=1$ | 非单；$G\cong\mathbb{Z}_{2p}$ 或 $D_p$ |

其中 $30$ 与 $56$ 的细节：$30$ 阶若 $n_5=6,n_3=10$，不同 5 阶子群仅交于 $e$ 给 $24$ 个 5 阶元，不同 3 阶子群给 $20$ 个 3 阶元，总非单位元 $44>29$，矛盾；$56$ 阶若 $n_7=8$，贡献 $48$ 个 7 阶元，剩余 $8$ 个元素含 $e$，而每个 Sylow 2-子群有 $8$ 个元素且全在此剩余集中，故所有 Sylow 2-子群相同，$n_2=1$。

---

## 本章核心定理与公式速查表

| 主题 | 核心结论 / 公式 | 条件 / 备注 |
| --- | --- | --- |
| 带余除法 | $a=qb+r,\ 0\le r<b$ | $b>0$；$q,r$ 唯一 |
| Bézout | $\gcd(a,b)=ax+by$ | $a,b$ 不全为 $0$；由扩展欧几里得算法求解 |
| Euclid 引理 | $p\mid ab\Rightarrow p\mid a$ 或 $p\mid b$ | $p$ 为素数 |
| 算术基本定理 | $n=\prod p_i^{e_i}$ 唯一 | $n>1$ |
| Euler 函数 | $\varphi(n)=n\prod_{p\mid n}(1-\frac1p)$，$\sum_{d\mid n}\varphi(d)=n$ | $\gcd(m,n)=1\Rightarrow\varphi(mn)=\varphi(m)\varphi(n)$ |
| CRT | $\mathbb{Z}_n\cong\prod_i\mathbb{Z}_{n_i}$ | $n_i$ 两两互素，$n=\prod n_i$ |
| Fermat / Euler | $a^{p-1}\equiv1\pmod p$；$a^{\varphi(n)}\equiv1\pmod n$ | $p$ 为素数且 $p\nmid a$；$\gcd(a,n)=1$ |
| RSA | $c\equiv m^e$，$m\equiv c^d\pmod n$，$ed\equiv1\pmod{\varphi(n)}$ | 非互素情形由模 $p$、模 $q$ 分别验证再用 CRT |
| Stern–Brocot | 中位 $\frac{a+c}{b+d}$；相邻分数 $bc-ad=1$；$M_w\in\mathrm{SL}_2(\mathbb{Z})$ | $L=\begin{pmatrix}1&0\\1&1\end{pmatrix}$，$R=\begin{pmatrix}1&1\\0&1\end{pmatrix}$ |
| Lagrange | $\lvert G\rvert=[G:H]\lvert H\rvert$；$\lvert g\rvert\mid\lvert G\rvert$ | $G$ 有限 |
| 循环群 | $G\cong\mathbb{Z}_n$ 或 $\mathbb{Z}$；$d\mid n$ 时唯一 $d$ 阶子群 | 素数阶群必循环 |
| 商群 | $G/N$ 良定义 $\iff N\trianglelefteq G$ | $\lvert G/N\rvert=[G:N]$ |
| 同构定理 | $G/\ker\phi\cong\mathrm{im}\phi$；$HN/N\cong H/(H\cap N)$；$(G/N)/(M/N)\cong G/M$；对应定理 | 详见 §2.3.2 |
| 内自同构 | $\mathrm{Inn}(G)\cong G/Z(G)$ | $\mathrm{Inn}(G)\trianglelefteq\mathrm{Aut}(G)$ |
| 内直积 | $\mu:H\times K\to G,\ (h,k)\mapsto hk$ 为同构 $\iff H,K\trianglelefteq G,\ H\cap K=\{e\},\ HK=G$ | $hk=kh$ 由正规性 + 平凡交推出 |
| 有限生成 Abel 群 | $\mathbb{Z}^r\oplus\mathbb{Z}_{n_1}\oplus\cdots\oplus\mathbb{Z}_{n_k}$，$n_1\mid\cdots\mid n_k$ | 初等因子形式：$\mathbb{Z}^r$ 加各素数幂循环直和 |
| 同构类计数 | $\prod_i P(e_i)$（$n=\prod p_i^{e_i}$） | $n$ 阶有限 Abel 群的同构类个数；$P(e)$ 为分拆数 |
| 轨道–稳定化子 | $\lvert G\cdot x\rvert=[G:G_x]$；$\lvert X\rvert\equiv\lvert X^G\rvert\pmod p$ | 轨道–稳定化子公式适用于任意群作用；同余公式要求 $p$-群作用在有限集 $X$ 上 |
| 类方程 | $\lvert G\rvert=\lvert Z(G)\rvert+\sum[G:C_G(x_i)]$ | 非平凡有限 $p$-群的中心非平凡；$p^2$ 阶群 Abel |
| Burnside | $\lvert X/G\rvert=\frac1{\lvert G\rvert}\sum_g\lvert X^g\rvert$ | 有限群作用在有限集上 |
| Cauchy | $p\mid\lvert G\rvert\Rightarrow\exists$ 阶为 $p$ 的元素 | 循环移位作用证明 |
| Sylow I | $p^n$ 阶子群存在（$\forall p^k\mid\lvert G\rvert$ 有 $p^k$ 阶子群） | $\lvert G\rvert=p^nm,\ p\nmid m$ |
| Sylow II | Sylow $p$-子群两两共轭；任意 $p$-子群含于某 Sylow $p$-子群共轭中 | 陪集作用证明 |
| Sylow III | $n_p=[G:N_G(P)]\mid m$，$n_p\equiv1\pmod p$ | $n_p=1\iff P\trianglelefteq G$ |
| $pq$ 阶群 | $p\nmid q-1$：仅 $\mathbb{Z}_{pq}$；$p\mid q-1$：另加唯一非交换群 | $p<q$ 素数 |
