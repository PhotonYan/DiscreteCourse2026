# 第三部分：环论与域论

## 3.1 环、理想与商环

| **核心结论** |
| :--- |
| 环 $R$ 的理想 $I$ 是使商环 $R/I$ 良定义（加法子群 + 双边吸收）的精确条件；环同态、核、商环与四大同构定理完全平行于群论，而交换幺环中素理想 / 极大理想分别由整环 / 域商刻画。 |

### 3.1.1 环与子环

- **环（Ring）**：非空集合 $R$ 带两个二元运算 $+$（加法）与 $\cdot$（乘法），满足：

  1. $(R,+)$ 为 Abel 群（单位元记 $0$，$a$ 的逆元记 $-a$）；
  2. $(R,\cdot)$ 为半群（乘法封闭且结合）；
  3. 分配律：$a(b+c)=ab+ac$，$(a+b)c=ac+bc$ 对所有 $a,b,c\in R$ 成立。

- **术语**：

  - **交换环（Commutative Ring）**：乘法交换；**幺环（Unital Ring / Ring with Unity）**：存在乘法单位元 $1$（约定 $1\ne0$，零环 $\{0\}$ 单独看待）。
  - **单位（可逆元，Unit）**：$u\in R$ 若存在 $v$ 使 $uv=vu=1$，则称 $u$ 为单位，记 $v=u^{-1}$。全体单位 $R^\times$ 在乘法下构成群。
  - **基本规律**（由分配律推出）：$a\cdot0=0$，$(-a)b=-(ab)$，$a(-b)=-(ab)$，$(na)(mb)=(nm)(ab)$（$n,m\in\mathbb{Z}$）。

    *证明思路*：$a\cdot0=a(0+0)=a\cdot0+a\cdot0$，在 Abel 群中消去即得 $a\cdot0=0$；$ab+a(-b)=a(b-b)=0$ 得 $a(-b)=-ab$。$\square$

- **零因子、整环与域**：

  - **零因子（Zero Divisor）**：若 $a,b\ne0$ 而 $ab=0$，称 $a$ 为零因子（交换环中左右不分）。
  - **整环（Integral Domain，整区）**：无零因子的交换幺环。等价地满足消去律：$a\ne0,\ ab=ac\Rightarrow b=c$（因 $a(b-c)=0$）。
  - **除环（体，Division Ring / Skew Field）**：幺环 $D$ 且 $D^\times=D\setminus\{0\}$（每个非零元可逆，不要求乘法交换；如四元数 $\mathbb{H}$）。
  - **域（Field）**：交换的除环（即交换幺环 $F$ 且 $F^\times=F\setminus\{0\}$）。域必为整环：若 $ab=0$ 且 $a\ne0$，两边乘 $a^{-1}$ 得 $b=0$。

> **易错**：整环（整区，Integral Domain）同时要求**交换、有幺元、无零因子**；非交换无零因子环（如除环 $\mathbb{H}$）不是整环。
>
> **关键区别**：除环不要求乘法交换（如 $\mathbb{H}$）；域是交换的除环。每个域都是整环，但整环未必是域（如 $\mathbb{Z}$）。

- **典型例子**：

| 环 | 交换 | 含 $1$ | 整环 | 域 | 说明 |
| --- | --- | --- | --- | --- | --- |
| $\mathbb{Z}$ | 是 | 是 | 是 | 否 | 经典整环，单位 $\pm1$ |
| $\mathbb{Z}_n$ | 是 | 是 | 仅 $n$ 素 | 仅 $n$ 素 | $n\ge2$；对 $n=ab$（$1<a,b<n$），$[a],[b]\ne[0]$ 且 $[a][b]=[0]$，故 $[a],[b]$ 为零因子 |
| 域 $F$ | 是 | 是 | 是 | 是 | 如 $\mathbb{Q},\mathbb{R},\mathbb{C},\mathbb{F}_p$ |
| $F[x]$（$F$ 域） | 是 | 是 | 是 | 否 | 单位即 $F^\times$ |
| $M_2(\mathbb{R})$ | 否 | 是 | 否 | 否 | 有零因子与非平凡单位 |
| $\mathbb{H}$（四元数） | 否 | 是 | 否 | 否 | 非交换除环，说明交换性在定义中不可省 |

- *注*：**有限整环必为域**。对 $a\ne0$，映射 $x\mapsto ax$ 由消去律为单射，有限集上单射即满射，故存在 $x$ 使 $ax=1$。$\square$ 因此 $\mathbb{Z}_n$ 为整环 $\iff$ $\mathbb{Z}_n$ 为域 $\iff$ $n$ 为素数。

- **子环与直积环**：

  - **子环（Subring）**：子集 $S\subseteq R$ 在 $R$ 的运算下自身为环（按含 $1$ 约定还要求 $1\in S$）。判定：$S\ne\varnothing$，且 $a,b\in S\Rightarrow a-b\in S,\ ab\in S$（含 $1$ 时另加 $1\in S$）。例如 $n\mathbb{Z}$（$n\ge2$）是 $\mathbb{Z}$ 的不含 $1$ 的子环；$\mathbb{Z}[i]=\{a+bi:a,b\in\mathbb{Z}\}\subseteq\mathbb{C}$ 是含 $1$ 的子环。
  - **直积环（Direct Product Ring）**：给定环 $R_1,R_2$，其直积环 $R_1\times R_2$ 按分量定义加法与乘法 $(a_1,a_2)+(b_1,b_2)=(a_1+b_1,a_2+b_2)$、$(a_1,a_2)(b_1,b_2)=(a_1b_1,a_2b_2)$；若均为幺环，单位元为 $(1,1)$，单位群 $(R_1\times R_2)^\times=R_1^\times\times R_2^\times$（非零环的直积必含零因子：取 $0\ne a\in R_1$、$0\ne b\in R_2$，则 $(a,0)(0,b)=(0,0)$）。

### 3.1.2 理想与商环

- **理想（Ideal）**：非空子集 $I\subseteq R$ 若为 $(R,+)$ 的子群且满足 $\forall r\in R,\ a\in I:\ ra\in I$，称为**左理想**；满足 $ar\in I$ 称为**右理想**；同时为左、右理想则称为**（双边）理想**（记 $I\trianglelefteq R$）：

$$
\forall r\in R,\ \forall a\in I:\qquad ra\in I\ \text{且}\ ar\in I.
$$

  交换环中左、右、双边理想一致；等价判定（交换幺环）：$I\ne\varnothing$，$a,b\in I\Rightarrow a-b\in I$，$a\in I,r\in R\Rightarrow ra\in I$。

- **理想的基本性质**：

  - 理想必为子环（未必含 $1$）；**真理想（Proper Ideal）**指 $I\ne R$（幺环中 $I\ne R\iff 1\notin I$：若 $1\in I$ 则 $r=r\cdot1\in I$，$I=R$）。
  - **单环（Simple Ring）**：若非零环 $R$ 仅有平凡双边理想 $\{0\}$ 与 $R$，称为单环（例如任意域 $F$、除环及矩阵环 $M_n(F)$ 均为单环；交换幺环为单环 $\iff$ 域）。
  - **主理想（Principal Ideal）**（以下设 $R$ 为交换幺环）：$(a)=aR=\{ar:r\in R\}$ 是包含 $a$ 的最小理想；一般地，$(a_1,\dots,a_n)=\{\sum_{i=1}^n r_ia_i:r_i\in R\}$。

- **理想的和与积**：

$$
I+J=\{a+b:a\in I,\ b\in J\},\qquad IJ=\Big\{\sum_{k=1}^{m}a_kb_k:a_k\in I,\ b_k\in J\Big\}.
$$

  两者均为理想；$I+J$ 是包含 $I\cup J$ 的最小理想。称 $I,J$ **互素（Coprime）**，若 $I+J=R$。基本恒等式：$IJ\subseteq I\cap J$，$I(J+K)=IJ+IK$；在交换幺环中若 $I+J=R$ 则 $IJ=I\cap J$（一般幺环中 $I+J=R$ 给出 $IJ+JI=I\cap J$）。

  *证明思路*：

  1. $IJ\subseteq I\cap J$：每项 $a_kb_k=a_k\cdot b_k\in I$（$I$ 右吸收）且 $a_kb_k=a_k\cdot b_k\in J$（$J$ 左吸收）。
  2. 交换幺环中若 $I+J=R$，写 $1=i+j$（$i\in I,j\in J$）；对 $x\in I\cap J$，$x=x\cdot1=xi+xj\in IJ$；一般幺环中同理得 $x=xi+xj\in JI+IJ$，故 $I\cap J\subseteq IJ+JI$。$\square$

- **例**：$\mathbb{Z}$ 中 $(a)+(b)=(\gcd(a,b))$，$(a)\cap(b)=(\mathrm{lcm}(a,b))$，$(a)(b)=(ab)$，$(a)+(b)=\mathbb{Z}\iff\gcd(a,b)=1$。

- **商环（Quotient Ring）**：设 $I\trianglelefteq R$，商集 $R/I=\{a+I:a\in R\}$ 上定义

$$
(a+I)+(b+I)=(a+b)+I,\qquad (a+I)(b+I)=(ab)+I.
$$

- **良定义性**：若 $a'=a+i_1$，$b'=b+i_2$（$i_1,i_2\in I$），则

$$
a'b'=ab+a i_2+i_1b+i_1i_2\in ab+I
$$

  （$ai_2\in I$、$i_1b\in I$ 由双边性，$i_1i_2\in I$）。故运算与代表元无关。于是 $R/I$ 为环，加法单位元 $0+I$；若 $R$ 为幺环，则其乘法单位元为 $1_R+I$，且该单位元非零 $\iff I\ne R$，$\lvert R/I\rvert=[R:I]$（加法子群指数），自然映射 $\pi:R\to R/I$ 是满同态且 $\ker\pi=I$。例：$\mathbb{Z}/n\mathbb{Z}=\mathbb{Z}_n$；$F[x]/(f)$（$f$ 不可约时为域，见 §3.1.5）。

### 3.1.3 环同态与环的四大同构定理

- **环同态（Ring Homomorphism）**：$\phi:R\to S$ 满足 $\phi(a+b)=\phi(a)+\phi(b)$ 与 $\phi(ab)=\phi(a)\phi(b)$（幺环同态另要求 $\phi(1_R)=1_S$）。核 $\ker\phi=\{a\in R:\phi(a)=0\}$ 是 $R$ 的理想；像 $\mathrm{im}\phi$ 是 $S$ 的子环；$\phi$ 单射 $\iff\ker\phi=\{0\}$。

  *证明思路*：核为加法子群；对 $r\in R,i\in\ker\phi$，$\phi(ri)=\phi(r)\phi(i)=0$ 且 $\phi(ir)=\phi(i)\phi(r)=0$，故 $ri,ir\in\ker\phi$，即核为双边理想。单射刻画同群：$\phi(a)=\phi(b)\Rightarrow\phi(a-b)=0$。$\square$

- **环的四大同构定理**（与群同构定理一一对应：把“正规子群”换成“理想”、把“商群”换成“商环”）：

| 定理 | 结论 | 条件 |
| --- | --- | --- |
| 第一同构定理 | $R/\ker\phi\cong\mathrm{im}\phi$，$a+\ker\phi\mapsto\phi(a)$ | $\phi:R\to S$ 环同态 |
| 第二同构定理 | $(A+B)/B\cong A/(A\cap B)$ | $A\le R$ 子环，$B\trianglelefteq R$ 理想 |
| 第三同构定理 | $(R/I)/(J/I)\cong R/J$ | $I\subseteq J$ 均为 $R$ 的理想 |
| 第四（对应）定理 | 子集对应 $\{H:I\subseteq H\le R\}\leftrightarrow\{L:L\le R/I\}$，$H\mapsto H/I$，逆为 $\pi^{-1}$；$H\trianglelefteq R\iff H/I\trianglelefteq R/I$ | $I\trianglelefteq R$，$\pi:R\to R/I$ |

  *证明思路*：

  1. 第一：$\bar\phi:R/\ker\phi\to\mathrm{im}\phi$，$a+\ker\phi\mapsto\phi(a)$ 良定义（$a'\in a+\ker\phi\iff\phi(a')=\phi(a)$）；$\ker\bar\phi=\{0+\ker\phi\}$，故 $\bar\phi$ 单射。
  2. 第二：$\psi:A\to(A+B)/B$，$a\mapsto a+B$ 是满同态：像为 $(A+B)/B$（因 $a+b+B=a+B$），核 $A\cap B$，用第一定理。
  3. 第三：$\pi':R/I\to R/J$，$a+I\mapsto a+J$ 良定义（$I\subseteq J$）、满、核 $J/I$，用第一定理。
  4. 第四：与群情形逐字相同：$\pi^{-1}(\pi(H))=H+I$（当 $I\subseteq H$ 时为 $H$），理想对应由 $gHg^{-1}=H$ 换为双边吸收律 $rH,Hr\subseteq H\iff(r+I)(H/I),(H/I)(r+I)\subseteq H/I$。$\square$

### 3.1.4 交换幺环上的中国剩余定理

- **定理（CRT）**：设 $R$ 为交换幺环，$I_1,\dots,I_k$ 为两两互素的理想（$I_j+I_l=R$，$j\ne l$）。则

$$
R\Big/\bigcap_{j=1}^k I_j\ \cong\ R/I_1\times\cdots\times R/I_k,\qquad a+\bigcap_j I_j\ \mapsto\ (a+I_1,\dots,a+I_k).
$$

  并且两两互素时 $\bigcap_j I_j=I_1I_2\cdots I_k$，故也可写成 $R/(I_1\cdots I_k)\cong\prod_j R/I_j$。

- **证明思路（$k=2$ 归纳法）**：

  1. 先证 $k=2$。$\phi:R\to R/I\oplus R/J$，$a\mapsto(a+I,a+J)$ 为核 $I\cap J$ 的同态。
  2. 满射：由 $I+J=R$ 取 $e_1\in I,e_2\in J$ 使 $e_1+e_2=1$，则 $e_2\equiv1\pmod I$、$e_1\equiv1\pmod J$；对给定 $(x+I,y+J)$，取 $a=xe_2+ye_1$，则 $a\equiv x\pmod I$，$a\equiv y\pmod J$。用第一同构定理。
  3. 一般 $k$：归纳，关键事实为若 $I_1+I_k=\cdots=I_{k-1}+I_k=R$，则 $(I_1\cdots I_{k-1})+I_k\supseteq\prod_{j=1}^{k-1}(I_j+I_k)=R$，故 $J=I_1\cdots I_{k-1}$ 与 $I_k$ 互素且 $J\cap I_k=JI_k$；把 $k=2$ 用于 $J,I_k$ 并归纳即得。$\square$

- **简注（$k$ 个互素理想的直接幂等元构造）**：无需归纳。对每对 $i\ne j$，由 $I_i+I_j=R$ 取 $u_{ji}\in I_j$、$v_{ji}\in I_i$ 使 $u_{ji}+v_{ji}=1$，令

$$
e_j=\prod_{i\ne j}v_{ji}\qquad(1\le j\le k).
$$

  则对 $i\ne j$，$e_j$ 含因子 $v_{ji}\in I_i$ 故 $e_j\in I_i$ 即 $e_j\equiv0\pmod{I_i}$；而对指标 $i=j$，乘积中每个因子 $v_{ji'}$（$i'\ne j$）满足 $v_{ji'}=1-u_{ji'}\equiv1\pmod{I_j}$，故 $e_j\equiv1\pmod{I_j}$。合即 $e_j\equiv\delta_{ji}\pmod{I_i}$（$e_j$ 是模 $\bigcap_i I_i$ 的正交幂等元组）。于是对任意 $(x_1+I_1,\dots,x_k+I_k)$，取 $a=\sum_j x_je_j$ 即有 $a\equiv x_i\pmod{I_i}$，映射满射；其核显然为 $\bigcap_i I_i$，由第一同构定理即得结论。

*注*：取 $R=\mathbb{Z}$，$I_j=(n_j)$，$n_j$ 两两互素，即得 §2.1.4 的整数 CRT；取 $R=F[x]$，$I_j=(f_j)$，$f_j$ 两两互素，得多项式 CRT：$F[x]/(f_1\cdots f_k)\cong\prod F[x]/(f_j)$（部分分式分解的代数依据）。

### 3.1.5 素理想与极大理想

- **素理想（Prime Ideal）**：设 $R$ 为交换环，真理想 $P\lneq R$ 若 $ab\in P\Rightarrow a\in P$ 或 $b\in P$ 称为素理想（一般环中定义：双边理想 $P$ 若 $AB\subseteq P\Rightarrow A\subseteq P$ 或 $B\subseteq P$ 对任意双边理想 $A,B$ 成立）。
- **极大理想（Maximal Ideal）**：真理想 $M\lneq R$，若不存在理想 $I$ 使 $M\subsetneq I\subsetneq R$。

- **定理**：设 $R$ 为交换幺环，$I$ 为真理想，则

  1. $I$ 为素理想 $\iff R/I$ 为整环；
  2. $I$ 为极大理想 $\iff R/I$ 为域；
  3. 极大理想必为素理想；
  4. 每个真理想都包含于某个极大理想（利用 Zorn 引理；有限环时直接由基数取极大者）。

  *证明思路*：

  1. (1) 商环为交换幺环且非零。若 $I$ 素而 $(a+I)(b+I)=0$，即 $ab\in I$，则 $a\in I$ 或 $b\in I$，即 $a+I=0$ 或 $b+I=0$，故无零因子。反之若 $R/I$ 整环且 $ab\in I$，则 $(a+I)(b+I)=0\Rightarrow a+I=0$ 或 $b+I=0$。
  2. (2) 设 $I$ 极大，$a+I\ne0$（即 $a\notin I$）。理想 $I+(a)\supsetneq I$，由极大性 $I+(a)=R$，写 $1=i+ax$，即 $(a+I)(x+I)=1+I$，故任意非零元可逆。反之若 $R/I$ 为域，反设存在 $I\subsetneq J\subsetneq R$，取 $a\in J\setminus I$；$a+I$ 在 $R/I$ 中可逆，存在 $x$ 使 $ax+I=1+I$，于是 $1\in(a)+I\subseteq J$，$J=R$，故 $I$ 极大。
  3. (3) 域是整环，由 (1)(2) 即得。$\square$

- **简注（极大理想的第四同构定理刻画）**：结合环第四同构定理与「交换幺环 $S$ 为域 $\iff S$ 无非平凡理想」亦一步可得 (2)：$R/I$ 的理想与 $R$ 中包含 $I$ 的理想一一对应（保真包含关系），故 $R/I$ 无非平凡理想 $\iff$ 不存在 $I\subsetneq J\subsetneq R$ $\iff I$ 极大。（交换幺环 $S\ne0$ 无非平凡理想时，对 $0\ne a\in S$ 有理想 $(a)\ne(0)$ 故 $(a)=S\ni1$，即 $a$ 可逆，故 $S$ 为域。）

- **例**：

  - $R=\mathbb{Z}$：对 $n\ne0$，$(n)$ 素 $\iff$ $(n)$ 极大 $\iff\lvert n\rvert$ 为素数；$(0)$ 是素理想但非极大（$\mathbb{Z}$ 是整环而非域）。$\mathbb{Z}/(p)=\mathbb{F}_p$。
  - $R=\mathbb{F}_p[x]$：非零理想 $(f)$ 素 $\iff$ 极大 $\iff f$ 不可约；$(0)$ 素非极大。例如 $(x^2+1)$ 在 $\mathbb{R}[x]$ 中极大，$\mathbb{R}[x]/(x^2+1)\cong\mathbb{C}$。
  - $R=\mathbb{Z}[x]$：$(x)$ 素（$\mathbb{Z}[x]/(x)\cong\mathbb{Z}$ 整环）但非极大；$(2,x)$ 极大（$\mathbb{Z}[x]/(2,x)\cong\mathbb{F}_2$）；$(2)$ 素但非极大。

- **主理想整环情形（预告 §3.2.3）**：若 $R$ 为 PID，则每个非零素理想都是极大理想。

  *证明思路*：设 $P=(p)\ne(0)$ 为素理想，$(p)\subseteq(a)\subsetneq R$。则 $p=ar$，由素性 $a\in P$ 或 $r\in P$。若 $r\in P$，则 $r=ps$，$p=aps$，消去 $p$ 得 $as=1$，$(a)=R$，矛盾；故 $a\in P$，$(a)\subseteq(p)$，于是 $(a)=(p)$ 极大。$\square$

### 3.1.6 分式域与特征

- **分式域（Field of Fractions）**：设 $R$ 为整环。在 $R\times(R\setminus\{0\})$ 上定义

$$
(a,b)\sim(c,d)\iff ad=bc,
$$

  这是等价关系（传递性用 $R$ 无零因子）。记等价类为 $\frac ab$，在商集 $F=\{\frac ab:a,b\in R,\ b\ne0\}$ 上定义

$$
\frac ab+\frac cd=\frac{ad+bc}{bd},\qquad \frac ab\cdot\frac cd=\frac{ac}{bd}.
$$

  则 $F$ 为域（对 $a\ne0$ 乘法逆元 $\big(\frac ab\big)^{-1}=\frac ba$，加法逆元 $-\frac ab=\frac{-a}{b}$），$\iota:R\to F$，$a\mapsto\frac a1$ 为单射环同态，$F=\mathrm{Frac}(R)$ 称为 $R$ 的分式域（商域）。

- **泛性质（Universal Property）**：对任意域 $K$ 及单射环同态 $\psi:R\hookrightarrow K$，存在唯一环同态 $\tilde\psi:F\to K$ 使 $\tilde\psi\circ\iota=\psi$；具体地 $\tilde\psi\big(\frac ab\big)=\psi(a)\psi(b)^{-1}$。即 $F$ 是“包含 $R$ 的最小域”，在同构意义下唯一。

  *证明思路*：

  1. 验证 $\sim$ 为等价关系、加法乘法良定义（若 $\frac ab=\frac{a'}{b'}$、$\frac cd=\frac{c'}{d'}$，交叉相乘直接验证 $\frac{ad+bc}{bd}=\frac{a'd'+b'c'}{b'd'}$ 等）。
  2. $\tilde\psi$ 良定义：$ad=bc\Rightarrow\psi(a)\psi(d)=\psi(b)\psi(c)\Rightarrow\psi(a)\psi(b)^{-1}=\psi(c)\psi(d)^{-1}$。
  3. 唯一性：$\tilde\psi(\frac ab)\psi(b)=\tilde\psi(\frac a1)=\psi(a)$ 强制其取值。$\square$

- *例*：$\mathrm{Frac}(\mathbb{Z})=\mathbb{Q}$；$\mathrm{Frac}(F[x])=F(x)$（有理函数域）；$\mathrm{Frac}(\mathbb{Z}[i])=\mathbb{Q}(i)$；$\mathrm{Frac}(\mathbb{Z}[\sqrt{-5}])=\mathbb{Q}(\sqrt{-5})$。

- **特征（Characteristic）**：幺环 $R$ 有唯一**幺环同态** $\iota:\mathbb{Z}\to R$，$n\mapsto n\cdot1_R=\underbrace{1+\cdots+1}_{n}$（负整数按加法逆元定义）。$\mathrm{char}\,R$ 定义为最小正整数 $n$ 使 $n\cdot1_R=0$；若不存在则 $\mathrm{char}\,R=0$。等价地 $\ker\iota=(\mathrm{char}\,R)\mathbb{Z}$，且 $\iota$ 的像同构于 $\mathbb{Z}$（特征 $0$）或 $\mathbb{Z}_n$（特征 $n$）。

- **定理**：整环（从而域）的特征必为 $0$ 或素数 $p$。

  *证明思路*：设 $\mathrm{char}\,R=n>0$ 且 $n=ab$，$1<a,b<n$。则 $(a\cdot1_R)(b\cdot1_R)=ab\cdot1_R=n\cdot1_R=0$；无零因子，故 $a\cdot1_R=0$ 或 $b\cdot1_R=0$，与 $n$ 最小矛盾。$\square$

- *例*：$\mathbb{Q},\mathbb{R},\mathbb{C}$ 特征 $0$；$\mathbb{Z}_n$、$\mathbb{F}_p$ 特征 $n$、$p$。整环特征为 $p$ 时（“新生之梦”，Freshman's Dream）

$$
(a+b)^p=a^p+b^p
$$

  （二项式展开中 $\binom pk$ 被 $p$ 整除，$1\le k\le p-1$），故 $x\mapsto x^p$ 为自同态，见 §3.4.1。

---

## 3.2 特殊整环：ED、PID 与 UFD

以下默认 $R$ 为整环（交换、含 $1$、无零因子）。

| **核心结论** |
| :--- |
| ED $\subsetneq$ PID $\subsetneq$ UFD $\subsetneq$ 整环 $\subsetneq$ 交换幺环；每层包含均严格，反例依次是 $\mathbb{Z}[\frac{1+\sqrt{-19}}2]$、$\mathbb{Z}[x]$、$\mathbb{Z}[\sqrt{-5}]$ 与 $\mathbb{Z}_6$。在 UFD 中不可约元与素元一致。 |

### 3.2.1 单位、整除、相伴、不可约元与素元

- **单位群（Unit Group）**：$R^\times=\{u\in R:\exists v,\ uv=1\}$。
- **整除（Divisibility）**：$a\mid b$（$a,b\in R$）$\iff\exists c\in R,\ b=ac$。
- **相伴（Associates）**：$a\sim b\iff a\mid b$ 且 $b\mid a\iff\exists u\in R^\times,\ b=ua$。
- **不可约元（Irreducible Element）**：非零非单位 $p$，若 $p=ab$ 则 $a\in R^\times$ 或 $b\in R^\times$（不能分解为两个非单位之积）。
- **素元（Prime Element）**：非零非单位 $p$，若 $p\mid ab$ 则 $p\mid a$ 或 $p\mid b$。

- **命题**：

  1. $p$ 为素元 $\iff$ 主理想 $(p)$ 为非零素理想。
  2. 素元必不可约。
  3. 整环中不可约元未必是素元（见下例）。

  *证明思路*：

  1. (1) $p\mid ab\iff ab\in(p)$，$p\mid a\iff a\in(p)$，对照素理想定义即得。
  2. (2) 设 $p=ab$，$p$ 素。则 $p\mid ab$，不妨 $p\mid a$，写 $a=pc$；于是 $p=p\cdot cb$，消去 $p$ 得 $cb=1$，$b\in R^\times$，故 $p$ 不可约。$\square$

- **关键反例：$R=\mathbb{Z}[\sqrt{-5}]=\{a+b\sqrt{-5}:a,b\in\mathbb{Z}\}$**。定义范数 $N(a+b\sqrt{-5})=a^2+5b^2$，满足 $N(xy)=N(x)N(y)$。由此 $N(x)=1\iff x\in R^\times$，且 $R$ 无零因子（$N(x)=0\Rightarrow x=0$）。在 $R$ 中

$$
6=2\cdot3=(1+\sqrt{-5})(1-\sqrt{-5}),\qquad 9=3\cdot3=(2+\sqrt{-5})(2-\sqrt{-5}).
$$

  - $2$ 不可约：若 $2=xy$ 且 $x,y$ 非单位，则 $N(x)N(y)=4$ 且 $N(x),N(y)>1$，只能 $N(x)=N(y)=2$；但 $a^2+5b^2=2$ 无整数解。同理 $N(x)=3$ 无解，故 $3$ 也不可约；$1\pm\sqrt{-5}$ 与 $2\pm\sqrt{-5}$ 的范数分别为 $6$ 与 $9$，若可约则出现范数 $2$ 或 $3$ 的非平凡因子，也不可能，故亦不可约。

  - $2$ 不是素元：$2\mid(1+\sqrt{-5})(1-\sqrt{-5})$，但 $\frac{1\pm\sqrt{-5}}{2}\notin R$，即 $2\nmid 1\pm\sqrt{-5}$。同理 $3$ 不是素元：$3\mid(2+\sqrt{-5})(2-\sqrt{-5})=9$，但 $\frac{2\pm\sqrt{-5}}{3}\notin R$。

  于是 $6$ 与 $9$ 各有两种互不相伴的不可约分解，$\mathbb{Z}[\sqrt{-5}]$ 不是唯一分解整环。

> **关键区别**：在一般整环中「不可约」与「素」不等价；在 UFD（从而 PID、ED、域）中两者一致。$\mathbb{Z}[\sqrt{-5}]$ 中的 $2,3$（乃至 $2\pm\sqrt{-5}$）都是「不可约非素」的典型。

### 3.2.2 唯一分解整环（UFD）

- **定义**：整环 $R$ 称为唯一分解整环（Unique Factorization Domain，UFD），若每个非零非单位元 $a$ 可写成有限个不可约元之积 $a=p_1p_2\cdots p_n$（分解存在性），且分解在顺序与相伴意义下唯一：若 $p_1\cdots p_n=q_1\cdots q_m$，则 $n=m$，且适当重排后 $p_i\sim q_i$。

- **因子链条件（ACCP，Ascending Chain Condition on Principal Ideals）**：$R$ 中不存在严格上升的主理想链 $(a_1)\subsetneq(a_2)\subsetneq\cdots$。

- **定理（UFD 的充要条件）**：整环 $R$ 为 UFD $\iff$

  1. 每个非零非单位元可表示为有限个不可约元之积（分解存在性；ACCP 可推出分解存在）；
  2. 每个不可约元都是素元。

> **关键区别**：UFD 的等价刻画有两套常见写法：「分解存在 + 不可约皆素元」与「因子链条件 ACCP + 不可约皆素元」，二者等价：一方面，ACCP 推出分解存在——若某非零非单位元 $a$ 不能有限分解，则 $a$ 可约，$a=a_1b_1$（$a_1,b_1$ 非单位），至少一个非平凡因子（记 $a_2$）也不能分解（否则 $a$ 可分解），且 $(a)\subsetneq(a_2)$（否则 $a_1=au$ 导致 $b_1u=1$，$b_1$ 为单位，矛盾）；反复即得严格主理想升链，与 ACCP 矛盾。另一方面，UFD 推出 ACCP：在唯一分解成立后，沿严格主理想升链 $(a_1)\subsetneq(a_2)\subsetneq\cdots$ 有 $a_n=a_{n+1}b_n$（$b_n$ 非单位），不可约因式个数 $L(a_n)=L(a_{n+1})+L(b_n)\ge L(a_{n+1})+1$ 严格递减，故链必有限步稳定。

*证明思路*：

- ($\Rightarrow$) 设 $p$ 不可约且 $p\mid ab$，$ab=pc$，$a,b\ne0$（若 $a=0$ 或 $b=0$ 则结论显然）。把 $a,b,c$ 写成单位乘有限个（可空）不可约元之积；由分解唯一性，$p$ 必与 $ab$ 的分解中某个不可约因子相伴，故 $p\mid a$ 或 $p\mid b$。
- ($\Leftarrow$) 设 $p_1\cdots p_n=q_1\cdots q_m$。若 $n=1$ 或 $m=1$，由不可约性（非单位且不可约）必有 $n=m=1$ 且 $p_1\sim q_1$。下设 $n,m\ge2$，对 $n$ 归纳。$p_1\mid q_1\cdots q_m$，由素性存在 $j$ 使 $p_1\mid q_j$；重排 $j=1$，写 $q_1=p_1u$。因 $q_1$ 不可约且 $p_1$ 非单位，$u$ 必为单位，故 $q_1\sim p_1$；消去 $p_1$ 得 $p_2\cdots p_n=(uq_2)q_3\cdots q_m$，且 $uq_2$ 不可约，用归纳假设完成。$\square$

- **Gauss 引理（Gauss's Lemma）**：设 $R$ 为 UFD。称 $f\in R[x]$ 非零多项式为**本原多项式（Primitive Polynomial）**，若其系数没有非单位的公因子（系数的最大公因子为 $R$ 中单位）。则本原多项式之积仍本原。

  *证明思路*：设 $f,g$ 本原而 $fg$ 不本原。UFD 中不可约元皆素，取素元 $p$ 整除 $fg$ 的所有系数。在整环 $(R/(p))[x]$ 中看：$\bar f\bar g=\overline{fg}=0$，而整环上多项式环仍是整环，故 $\bar f=0$ 或 $\bar g=0$，即 $p$ 整除 $f$ 或 $g$ 的全部系数，与本原性矛盾。$\square$

- **定理**：若 $R$ 为 UFD，则 $R[x]$ 为 UFD。

  *证明思路*：记 $c(f)$ 为 $f$ 的容度（系数的一个最大公因子，UFD 中相伴意义下唯一），写 $f=c(f)f_0$，$f_0$ 本原。设 $F=\mathrm{Frac}(R)$。

  1. 由 $F[x]$ 为 PID 从而 UFD（§3.2.3），写 $f_0=c\prod_i g_i$，其中 $c\in F^\times$，$g_i$ 为首一不可约多项式；把每个 $g_i$ 乘以适当常数化为 $R[x]$ 中的本原多项式，由 Gauss 引理（本原多项式之积仍本原），余下的标量属于 $R^\times$，于是 $f_0$（进而 $f$）在 $R[x]$ 中有不可约分解。
  2. 验证不可约元是素元：$R[x]$ 的不可约元有两类——$R$ 中不可约元（视为常数）与本原且在 $F[x]$ 中不可约的多项式。前者由 $R[x]/(p)\cong(R/(p))[x]$ 为整环知为素元；后者由 $F[x]$ 中素性 + Gauss 引理：若 $f\mid gh$ 于 $R[x]$，则于 $F[x]$ 中 $f\mid gh$，故 $f\mid g$ 或 $f\mid h$ 于 $F[x]$，借容度归类即得 $f\mid g$ 或 $f\mid h$ 于 $R[x]$。
  3. 由充要条件，$R[x]$ 为 UFD。$\square$

- **推论**：$\mathbb{Z}[x_1,\dots,x_n]$（由 $\mathbb{Z}$ 逐次添变元）是 UFD（却非 PID，见下）。

### 3.2.3 主理想整环（PID）

- **定义**：整环 $R$ 称为主理想整环（Principal Ideal Domain，PID），若 $R$ 的每个理想都是主理想。

- **例**：$\mathbb{Z}$（理想 $(n)$，$n\ge0$ 为生成元）；任意域 $F$（理想仅 $(0),F=(1)$）；$F[x]$（理想 $(0)$ 或由其中次数最低的首一多项式生成，用带余除法）；$\mathbb{Z}[i]$（ED，见 §3.2.4）。

- **定理**：

  1. PID 中每个非零素理想都是极大理想（证明见 §3.1.5）。
  2. PID 都是 UFD：$\mathrm{PID}\subsetneq\mathrm{UFD}$。

  *证明思路（非循环，直接验证 UFD 充要条件）*：

  1. **不可约元是素元**：设 $p$ 不可约，$p\mid ab$ 且 $p\nmid a$。由 PID 性质可写 $(a)+(p)=(d)$，于是 $d\mid p$ 且 $d\mid a$；写 $p=dc$，由 $p$ 不可约知或者 $c\in R^\times$（导致 $p\sim d\mid a$，与 $p\nmid a$ 矛盾），或者 $d\in R^\times$，故 $(a)+(p)=(d)=R$；写 $1=px+ay$，乘 $b$ 得 $b=pbx+aby$，由 $p\mid ab$ 得 $p\mid b$。
  2. **分解存在（ACCP）**：PID 中不存在严格上升理想链 $I_1\subsetneq I_2\subsetneq\cdots$，因 $I=\bigcup_n I_n$ 是理想，设 $I=(d)$，则 $d\in I_N$，故 $I_N=I$，链在 $N$ 处稳定。若某非零非单位 $a$ 不能写成不可约元之积，则 $a$ 可约，$a=a_1b_1$ 且 $a_1,b_1$ 非单位，其中至少一个（记 $a_2$）也不能分解；归纳得链 $(a)\subsetneq(a_2)\subsetneq(a_3)\subsetneq\cdots$（严格性：$a_{n+1}\mid a_n$ 且不相伴），矛盾。
  3. 由充要条件 $R$ 为 UFD。$\square$

- **经典反例：$\mathbb{Z}[x]$ 是 UFD 但不是 PID**。考虑理想 $I=(2,x)=\{2f+xg:f,g\in\mathbb{Z}[x]\}$。映射 $\mathbb{Z}[x]\to\mathbb{F}_2$，$f\mapsto f(0)\bmod2$ 是满同态，核恰为 $(2,x)$，故 $(2,x)$ 极大且为真理想。若 $(2,x)=(h)$ 为主理想，则 $h\mid2$，故 $h\in\{\pm1,\pm2\}$（$\mathbb{Z}[x]^\times=\{\pm1\}$）；又 $h\mid x$ 排除 $h=\pm2$（$x=\pm2g$ 左端系数为 $1$ 右端各项系数为偶数，矛盾），故 $h=\pm1$，$(h)=\mathbb{Z}[x]$ 与 $(2,x)$ 为真理想矛盾。因此 $(2,x)$ 非主理想，$\mathbb{Z}[x]$ 不是 PID。$\square$

- *注*：$\mathbb{Z}[\sqrt{-5}]$ 不是 UFD（§3.2.1），故也不是 PID。

### 3.2.4 欧几里得整环（ED）

- **定义**：整环 $R$ 称为欧几里得整环（Euclidean Domain，ED），若存在函数（欧氏范数）$\delta:R\setminus\{0\}\to\mathbb{Z}_{\ge0}$，使对任意 $a,b\in R$，$b\ne0$，存在 $q,r\in R$ 满足

$$
a=qb+r,\qquad r=0\ \text{或}\ \delta(r)<\delta(b).
$$

  （有的定义还附带单调性 $\delta(a)\le\delta(ab)$，本处的带余除法公理已足够推出主理想性。）

- **定理**：ED 必为 PID（$\mathrm{ED}\subseteq\mathrm{PID}$）。

  *证明思路*：设 $I\ne(0)$ 为理想，取 $0\ne b\in I$ 使 $\delta(b)$ 最小。对任意 $a\in I$ 作带余除法 $a=qb+r$，$r=0$ 或 $\delta(r)<\delta(b)$。因 $r=a-qb\in I$，由 $b$ 的最小性不能有 $0\ne r$ 且 $\delta(r)<\delta(b)$，故 $r=0$，$a=qb\in(b)$，于是 $I=(b)$。$\square$

- **经典例子**：

  1. **$\mathbb{Z}$**：$\delta(n)=\lvert n\rvert$，带余除法（§2.1.1）。
  2. **域 $F$ 上多项式环 $F[x]$**：$\delta(f)=\deg f$。多项式带余除法：对 $b\ne0$，存在唯一 $q,r\in F[x]$ 使 $a=qb+r$，$r=0$ 或 $\deg r<\deg b$。*证明思路*：对 $\deg a$ 归纳：若 $\deg a\ge\deg b=m$，设首项 $a_nx^n$、$b_mx^m$，则 $a_1=a-\frac{a_n}{b_m}x^{n-m}b$ 次数低于 $a$，归纳得 $a_1=q_1b+r$，于是 $a=(q_1+\frac{a_n}{b_m}x^{n-m})b+r$。唯一性由次数比较即得。$\square$ 由此 $F[x]$ 为 ED；而任意域 $F$ 本身也是 ED（$\delta\equiv0$，$a=qb$ 取 $q=ab^{-1},r=0$）。
  3. **Gaussian 整数 $\mathbb{Z}[i]$**：$\delta(z)=N(z)=\lvert z\rvert^2=a^2+b^2$（$z=a+bi$）。带余除法：对 $a,b\in\mathbb{Z}[i]$，$b\ne0$，在 $\mathbb{Q}(i)$ 中写 $\frac ab=x+yi$（$x,y\in\mathbb{Q}$），取 $m,n\in\mathbb{Z}$ 使 $\lvert x-m\rvert\le\frac12$、$\lvert y-n\rvert\le\frac12$，令 $q=m+ni$，$r=a-qb$。则

  $$
  N(r)=N(b)\Big((x-m)^2+(y-n)^2\Big)\le N(b)\cdot\Big(\frac14+\frac14\Big)=\frac{N(b)}2<N(b),
  $$

  故 $\mathbb{Z}[i]$ 为 ED，从而为 PID、UFD。其单位为 $\mathbb{Z}[i]^\times=\{\pm1,\pm i\}$（$N(z)=1$ 的整数解）。

- **经典反例简介：$\mathbb{Z}\big[\tfrac{1+\sqrt{-19}}2\big]$ 是 PID 但不是 ED**。

  令 $\omega=\frac{1+\sqrt{-19}}2$，则 $\omega^2-\omega+5=0$，$R=\mathbb{Z}[\omega]=\{a+b\omega:a,b\in\mathbb{Z}\}$ 是整环（$\mathbb{Q}(\sqrt{-19})$ 的整数环）。可以证明 $R$ 的每个理想都是主理想（即 $R$ 是 PID），但不存在任何函数 $\delta:R\setminus\{0\}\to\mathbb{Z}_{\ge0}$ 使带余除法成立（即 $R$ 不是 ED）（单位为 $R^\times=\{\pm1\}$），是 $\mathrm{ED}\subsetneq\mathrm{PID}$ 的经典反例。

### 3.2.5 层级总表

$$
\text{域}\ \subsetneq\ \text{ED}\ \subsetneq\ \text{PID}\ \subsetneq\ \text{UFD}\ \subsetneq\ \text{整环}\ \subsetneq\ \text{交换幺环}
$$

| 层级 | 为何包含于右层（证明要点） | 严格性反例（属于右、不属于左） |
| --- | --- | --- |
| 域 $\subsetneq$ ED | 域中 $a=qb$（$q=ab^{-1}$），$\delta\equiv0$ | $\mathbb{Z}$ 是 ED 非域 |
| ED $\subsetneq$ PID | 取 $\delta$ 最小元生成理想（§3.2.4） | $\mathbb{Z}\big[\frac{1+\sqrt{-19}}2\big]$ 是 PID 非 ED |
| PID $\subsetneq$ UFD | 不可约即素 + 理想升链条件（§3.2.3） | $\mathbb{Z}[x]$ 是 UFD 非 PID |
| UFD $\subsetneq$ 整环 | UFD 按定义是整环；不可约=素 | $\mathbb{Z}[\sqrt{-5}]$ 是整环非 UFD |
| 整环 $\subsetneq$ 交换幺环 | 整环按定义是交换幺环（无零因子） | $\mathbb{Z}_6$ 是交换幺环有零因子 |

*要点*：ED $\Rightarrow$ PID $\Rightarrow$ UFD $\Rightarrow$ 整环；UFD（从而 PID、ED、域）中不可约元与素元一致；PID 中非零素理想即极大理想；ED 是“能做带余除法”的整环。

---

## 3.3 域扩张与分裂域

| **核心结论** |
| :--- |
| 域扩张的次数满足 Tower Law $[K:F]=[K:E][E:F]$；单代数扩张 $F(\alpha)\cong F[x]/(m_{\alpha,F})$ 由极小多项式完全决定；尺规作图只能产生 $2$ 的幂次扩张，从而三等分 $60^\circ$ 角与倍立方不可能；分裂域存在、有限且在 $F$-同构下唯一。 |

### 3.3.1 子域、素域与扩张次数

- **子域（Subfield）**：域 $F$ 的非空子集 $K$ 在 $F$ 的运算下为域（含 $0,1$，对加减乘及非零元取逆封闭）。此时称 $F$ 为 $K$ 的**扩域（Extension Field）**，记 $F/K$。
- **素域（Prime Field）**：域 $K$ 的全部子域之交，即 $K$ 的最小子域。结论：$\mathrm{char}\,K=0$ 时素域 $\cong\mathbb{Q}$；$\mathrm{char}\,K=p$ 时素域 $\cong\mathbb{F}_p=\mathbb{Z}_p$。

  *证明思路*：同态 $\iota:\mathbb{Z}\to K$，$n\mapsto n\cdot1$，核为 $(\mathrm{char}\,K)$。特征 $0$ 时 $\iota$ 单射，由分式域的泛性质（§3.1.6）延拓为 $\mathbb{Q}\to K$，像为子域且被任何子域包含；特征 $p$ 时像为 $\mathbb{F}_p$。$\square$

- **扩张次数（Degree）**：把 $F$ 看作 $K$ 上的向量空间（加法群 + 数乘 $K\times F\to F$），记

$$
[F:K]=\dim_K F\in\mathbb{Z}_{\ge1}\cup\{\infty\}.
$$

  $[F:K]=1\iff F=K$。例：$[\mathbb{C}:\mathbb{R}]=2$；$[\mathbb{Q}(\sqrt{d}):\mathbb{Q}]=2$（$d$ 为非平方有理数）；$[\mathbb{R}:\mathbb{Q}]=\infty$。

### 3.3.2 代数元、极小多项式与单代数扩张

设 $E/F$ 为域扩张。

- **代数元与超越元（Algebraic / Transcendental Element）**：$\alpha\in E$ 称为 $F$ 上代数元，若存在非零 $f\in F[x]$ 使 $f(\alpha)=0$；否则称超越元。

- **极小多项式（Minimal Polynomial）**：考虑赋值同态 $\mathrm{ev}_\alpha:F[x]\to E$，$f\mapsto f(\alpha)$。若 $\alpha$ 代数，则 $\ker(\mathrm{ev}_\alpha)\ne(0)$ 为 $F[x]$ 的非零理想；由 $F[x]$ 为 PID，存在唯一首一多项式 $m_{\alpha,F}(x)$ 使 $\ker(\mathrm{ev}_\alpha)=(m_{\alpha,F})$，称为 $\alpha$ 在 $F$ 上的极小多项式。它是 $F$ 上首一不可约多项式，且对 $f\in F[x]$：$f(\alpha)=0\iff m_{\alpha,F}\mid f$。

  *证明思路*：若 $m=gh$ 于 $F[x]$ 且 $\deg g,\deg h>0$，则 $g(\alpha)h(\alpha)=0$，$E$ 为域，不妨 $g(\alpha)=0$，与 $m$ 次数最小矛盾。$\square$

- **单代数扩张的结构定理**：设 $\alpha\in E$ 在 $F$ 上代数，$m=m_{\alpha,F}$，$n=\deg m$。则

$$
F(\alpha)=F[\alpha]=\mathrm{im}(\mathrm{ev}_\alpha)\cong F[x]/(m),\qquad [F(\alpha):F]=n,
$$

  且 $\{1,\alpha,\dots,\alpha^{n-1}\}$ 是 $F(\alpha)/F$ 的一组基，即每个元素唯一写成 $c_0+c_1\alpha+\cdots+c_{n-1}\alpha^{n-1}$（$c_i\in F$）。

  *证明思路*：由第一同构定理 $F[x]/(m)\cong\mathrm{im}(\mathrm{ev}_\alpha)$。$m$ 不可约故 $(m)$ 极大（§3.1.5），$F[x]/(m)$ 为域，于是像是 $E$ 中同时包含 $F$ 与 $\alpha$ 的子域；它被 $F(\alpha)$ 包含，又包含 $F(\alpha)$（任何含 $F,\alpha$ 的子域含 $\alpha$ 的所有 $F$-系数多项式），故相等。$F[x]/(m)$ 中每个陪集唯一由次数 $<n$ 的剩余代表，故 $[F(\alpha):F]=n$。$\square$

- **例**：$m_{\sqrt2,\mathbb{Q}}=x^2-2$，$\mathbb{Q}(\sqrt2)=\{a+b\sqrt2\}$；$m_{\sqrt[3]2,\mathbb{Q}}=x^3-2$，$\mathbb{Q}(\sqrt[3]2)=\{a+b\sqrt[3]2+c\sqrt[3]4\}$；$m_{i,\mathbb{R}}=x^2+1$，$\mathbb{C}\cong\mathbb{R}[x]/(x^2+1)$；$\pi,e$ 是 $\mathbb{Q}$ 上超越元。

- **超越情形简述**：若 $\alpha$ 在 $F$ 上超越，则 $F[\alpha]\cong F[x]$，$F(\alpha)=\mathrm{Frac}(F[\alpha])\cong F(x)$（有理函数域），扩张无限。

### 3.3.3 扩张次数乘法公式（Tower Law）

- **定理（Tower Law）**：设 $F\subseteq E\subseteq K$ 为域扩张，则

$$
[K:F]=[K:E]\,[E:F]
$$

  （有限情形按整数乘积理解；任一因子无限则两边一致为 $\infty$）。

  *证明思路*：

  1. 设 $[E:F]=m<\infty$，$\{e_1,\dots,e_m\}$ 为 $E/F$ 的基；$[K:E]=n<\infty$，$\{k_1,\dots,k_n\}$ 为 $K/E$ 的基。断言 $\{e_ik_j\}$（$mn$ 个）为 $K/F$ 的基。
  2. 张成：$x\in K$ 写 $x=\sum_j c_jk_j$（$c_j\in E$），每个 $c_j=\sum_i b_{ij}e_i$（$b_{ij}\in F$），代入即得。
  3. 无关：若 $\sum_{i,j}b_{ij}e_ik_j=0$，则对每个 $j$，$\sum_i b_{ij}e_i=0$（$k_j$ 的 $E$-无关性），再对每个 $i$ 得 $b_{ij}=0$（$e_i$ 的 $F$-无关性）。故 $[K:F]=mn$。
  4. 无限情形：若 $[K:F]<\infty$，则 $E$ 是 $K$ 的 $F$-子空间，故 $[E:F]\le[K:F]$；又 $K$ 的 $F$-基张成 $K$ 作为 $E$-向量空间，故 $[K:E]\le[K:F]$。因此两者都有一个无限时 $[K:F]=\infty$，等式两边一致。$\square$

- **推论**：设 $F\subseteq E\subseteq K$，$[K:F]<\infty$，则

  1. $[E:F]\mid[K:F]$ 且 $[K:E]\mid[K:F]$；
  2. $K$ 中每个元素在 $F$ 上代数，且对 $\alpha\in K$，$[F(\alpha):F]=\deg m_{\alpha,F}\mid[K:F]$；
  3. $K/F$ 有限 $\iff$ $K/E$ 与 $E/F$ 都有限。

### 3.3.4 经典应用：尺规作图

- **可作图数（Constructible Numbers）**：从平面上给定的单位线段（两点 $(0,0),(1,0)$）出发，仅用无刻度直尺（过两点作直线）与圆规（给定圆心与圆上一点作圆），有限步内作出的点之坐标（把平面与 $\mathbb{C}$ 认同：点 $(x,y)\leftrightarrow x+yi$）所成的集合。

- **定理（可作图数的次数条件）**：设 $\alpha\in\mathbb{R}$ 可尺规作图，则

  1. $\alpha$ 在 $\mathbb{Q}$ 上代数；
  2. $[\mathbb{Q}(\alpha):\mathbb{Q}]=2^k$ 对某个整数 $k\ge0$ 成立。

  更强的结论：$\alpha$ 落在某个塔 $\mathbb{Q}=F_0\subseteq F_1\subseteq\cdots\subseteq F_m$ 中，其中 $[F_j:F_{j-1}]=2$（$F_j=F_{j-1}(\sqrt{d_j})$）。

  *证明思路*：

  1. 归纳于作图步数。设某步之前已作出的点之坐标生成子域 $F\supseteq\mathbb{Q}$（基域取 $\mathbb{Q}$，所有系数在 $F$ 中）。
  2. 新点坐标由直线与直线、直线与圆、圆与圆交点给出：直线方程是一次（系数在 $F$），直线与圆联立消元得一元二次方程（系数在 $F$），两圆相减得直线再归约到前述情形；因此新坐标属于 $F$ 或 $F(\sqrt d)$（$d\in F$），扩张次数为 $1$ 或 $2$。
  3. 每一步把次数乘以 $1$ 或 $2$，经 $m$ 步得总次数 $[F_m:\mathbb{Q}]=2^r$（$0\le r\le m$）；由 Tower Law $\mathbb{Q}\subseteq\mathbb{Q}(\alpha)\subseteq F_m$，故 $[\mathbb{Q}(\alpha):\mathbb{Q}]\mid[F_m:\mathbb{Q}]$，只能等于 $2^k$。$\square$

- **不可能性结论**：

  1. **三等分任意角不可能**。三等分 $60^\circ$ 角等价于作出长度 $x=2\cos20^\circ$（单位圆上 $20^\circ$ 对应点的横坐标之两倍）。由 $\cos3\theta=4\cos^3\theta-3\cos\theta$ 及 $\cos60^\circ=\frac12$，$x=2\cos20^\circ$ 满足

  $$
  x^3-3x-1=0.
  $$

  若此多项式在 $\mathbb{Q}$ 上可约，则有一次有理根 $\pm1$；但 $1-3-1=-3\ne0$，$-1+3-1=1\ne0$，故不可约，$[\mathbb{Q}(x):\mathbb{Q}]=3$ 不是 $2$ 的幂，矛盾。

  2. **倍立方不可能**。体积为 $2$ 的正方体棱长 $x=\sqrt[3]{2}$ 满足 $x^3-2=0$；$x^3-2$ 无有理根（有理根只能是 $\pm1,\pm2$，逐一代入均非零），故不可约，$[\mathbb{Q}(\sqrt[3]2):\mathbb{Q}]=3$，不是 $2$ 的幂，不可作。

  3. **化圆为方不可能**（附）。面积为 $\pi$ 的正方形边长为 $\sqrt\pi$；$\pi$ 是超越数（Lindemann 1882），$\sqrt\pi$ 也是超越数（否则平方得 $\pi$ 为代数数），故 $\sqrt\pi$ 不是代数数，不可作。

- *注*：并非所有角都不能三等分（如直角可三等分）；“不可能”指不存在对任意给定角通用的作图法。

### 3.3.5 多项式分裂与分裂域

设 $F$ 为域，$f\in F[x]$。

- **分裂（Split）**：称 $f$ 在扩域 $E\supseteq F$ 上分裂，若在 $E[x]$ 中 $f$ 分解为一次因式之积：

$$
f(x)=c(x-\alpha_1)\cdots(x-\alpha_n),\qquad c\in F^\times,\ \alpha_i\in E.
$$

- **分裂域（Splitting Field）**：扩域 $E$ 称为 $f$ 在 $F$ 上的分裂域，若 $f$ 在 $E$ 上分裂，且 $E=F(\alpha_1,\dots,\alpha_n)$（由 $f$ 的全部根在 $F$ 上生成，即 $E$ 是包含 $f$ 全部根的最小域）。

- **存在性定理**：对任意 $f\in F[x]$（$\deg f\ge1$），$f$ 在 $F$ 上的分裂域存在，且是 $F$ 的有限扩张。

  *证明思路*：对 $\deg f$ 归纳。若 $f$ 的所有不可约因式均为一次，取 $E=F$。否则取 $f$ 的一个次数 $>1$ 的不可约因式 $p$，令 $F_1=F[x]/(p)$；$F_1$ 为域且 $F\hookrightarrow F_1$，$\alpha=x+(p)$ 满足 $p(\alpha)=0$，故 $f=(x-\alpha)g$ 于 $F_1[x]$，$\deg g=\deg f-1$。由归纳假设 $g$ 在 $F_1$ 上的分裂域 $E\supseteq F_1$ 存在；则 $f$ 在 $E$ 上分裂，且 $E$ 由 $F_1$ 与 $g$ 的根生成，再添 $p$ 的其余根/取由 $f$ 全部根生成子域即得（有限步、每次次数有限）。$\square$

- **唯一性定理（同构意义下）**：设 $\varphi:F\xrightarrow{\sim} F'$ 为域同构，$f\in F[x]$，记 $f'=\varphi(f)\in F'[x]$（对系数逐项作用）。设 $E,E'$ 分别为 $f,f'$ 在 $F,F'$ 上的分裂域，则 $\varphi$ 可延拓为域同构 $\tilde\varphi:E\xrightarrow{\sim} E'$，即 $\tilde\varphi\rvert_F=\varphi$。特别地取 $F=F'$，$\varphi=\mathrm{id}$：$f$ 的分裂域在 $F$-同构意义下唯一，记作 $\mathrm{Split}_F(f)$。

  *证明思路*：对 $[E:F]$ 归纳。

  1. 若 $[E:F]=1$，则 $E=F,E'=F'$，直接取 $\tilde\varphi=\varphi$。
  2. 若 $[E:F]>1$，则 $f$ 必有次数 $>1$ 的不可约因式 $p$，设 $\alpha\in E$ 为 $p$ 的根，$\alpha'\in E'$ 为 $p'=\varphi(p)$ 的根（$p'$ 不可约，其分裂域中存在根）。由 $F(\alpha)\cong F[x]/(p)$、$F'(\alpha')\cong F'[x]/(p')$，$\varphi$ 延拓为同构 $\psi:F(\alpha)\to F'(\alpha')$，$\alpha\mapsto\alpha'$。
  3. 把 $E$ 看作 $f_1=f/(x-\alpha)\in F(\alpha)[x]$ 在 $F(\alpha)$ 上的分裂域，$E'$ 看作 $f_1'=\psi(f_1)$ 在 $F'(\alpha')$ 上的分裂域；因 $[F(\alpha):F]=\deg p>1$，故 $[E:F(\alpha)]<[E:F]$，由归纳假设 $\psi$ 延拓为 $E\cong E'$。$\square$

- **例**：$x^2-2$ 在 $\mathbb{Q}$ 上的分裂域为 $\mathbb{Q}(\sqrt2)$；$x^3-2$ 在 $\mathbb{Q}$ 上的分裂域为 $\mathbb{Q}(\sqrt[3]2,\omega)$，其中 $\omega=e^{2\pi i/3}$ 满足 $\omega^2+\omega+1=0$，次数为 $[E:\mathbb{Q}]=3\cdot2=6$（先添 $\sqrt[3]2$ 得 3 次，再添 $\omega$）；$x^2+1$ 在 $\mathbb{R}$ 上的分裂域为 $\mathbb{C}$；$x^{q}-x$ 在 $\mathbb{F}_p$ 上的分裂域给出有限域 $\mathbb{F}_q$（§3.4.2；其中 $q=p^n$，$p$ 为素数，$n\ge1$）。

---

## 3.4 有限域及其多项式因式分解

| **核心结论** |
| :--- |
| 任意有限域恰有 $p^n$ 个元素，其乘法群 $\mathbb{F}_q^\times$ 为 $q-1$ 阶循环群，子域格由整除关系 $m\mid n$ 完全刻画；不可约多项式的计数满足 $\sum_{d\mid n}dN_q(d)=q^n$，而因式分解可按无平方分解 $\to$ DDF $\to$ EDF 三步在多项式时间（随机）内完成。 |

### 3.4.1 有限域的基本结构

- **定理（基数）**：设 $F$ 为有限域，则 $\lvert F\rvert=p^n$，其中 $p=\mathrm{char}\,F$ 为素数，$n=[F:\mathbb{F}_p]\ge1$。

  *证明思路*：素域 $\mathbb{F}_p\subseteq F$（§3.3.1）；$F$ 为 $\mathbb{F}_p$ 上的有限维向量空间，设维数 $n$，则 $F\cong\mathbb{F}_p^n$，故 $\lvert F\rvert=p^n$。$\square$

- **Fermat 小定理（有限域形式）**：设 $\lvert F\rvert=q$。则对一切 $x\in F$

$$
x^q=x,\qquad\text{即 } x^q-x=0;\qquad\text{对 } x\ne0\text{ 有 } x^{q-1}=1.
$$

  因此多项式恒等式

$$
x^q-x=\prod_{a\in F}(x-a)
$$

  成立（两边均首一、次数 $q$，且右边每个根 $a$ 都满足 $a^q=a$）。

  *证明思路*：$F^\times=F\setminus\{0\}$ 为 $q-1$ 阶 Abel 群，由 Lagrange 定理（§2.2.3）$x^{q-1}=1$ 对 $x\ne0$ 成立；乘以 $x$ 并对 $x=0$ 单独验证即得 $x^q=x$。$\square$

- **定理（乘法群循环）**：有限域的乘法群 $F^\times$ 是 $q-1$ 阶循环群。

  *证明思路*：记 $n=q-1$，$m_d=\#\{x\in F^\times:\lvert x\rvert=d\}$（$d\mid n$），则 $n=\sum_{d\mid n}m_d$。设 $\varphi$ 为 Euler 函数。

  1. 断言 $m_d\le\varphi(d)$：若 $m_d=0$ 显然；否则取 $d$ 阶元 $a$，则 $\langle a\rangle$ 的 $d$ 个元素都是 $x^d-1$ 的根，而域中 $x^d-1$ 至多 $d$ 个根，故 $x^d-1$ 的根集恰为 $\langle a\rangle$，从而一切 $d$ 阶元均在 $\langle a\rangle$ 中，$m_d=\varphi(d)$。
  2. 于是 $n=\sum_{d\mid n}m_d\le\sum_{d\mid n}\varphi(d)=n$（§2.1.3），等号迫使 $m_n=\varphi(n)\ge1$，即存在 $n$ 阶元，$F^\times$ 循环。$\square$

- *推论*：存在**本原元（Primitive Element）** $\gamma$（$F^\times$ 的生成元），$F^\times=\langle\gamma\rangle$，$F=\mathbb{F}_p(\gamma)$。

- **Frobenius 自同态**：设 $q=p^n$，$F=\mathbb{F}_q$。定义 $\sigma:F\to F$，$\sigma(x)=x^p$。则

  1. $\sigma$ 是环同态：$(x+y)^p=x^p+y^p$（特征 $p$，§3.1.6），$(xy)^p=x^py^p$，$\sigma(1)=1$；
  2. $\sigma$ 是双射（$x^p=0\Rightarrow x=0$，单射；有限集上单射即满射），故为自同构，称为 Frobenius 自同构；
  3. 不动点集 $\{x\in F:x^p=x\}=\mathbb{F}_p$；一般地 $\sigma^d(x)=x^{p^d}$，不动点集大小为 $p^{\gcd(d,n)}$；
  4. $\sigma$ 的阶恰为 $n$：$\sigma^n(x)=x^{p^n}=x$；若 $\sigma^d=\mathrm{id}$（$d\ge1$），则 $x^{p^d}-x$ 有 $q=p^n$ 个根，故 $p^d\ge p^n$，$d\ge n$。

### 3.4.2 有限域的存在性与唯一性

- **定理**：对任意素数 $p$ 与整数 $n\ge1$，令 $q=p^n$。则存在恰有 $q$ 个元素的域 $\mathbb{F}_q$；任意两个 $q$ 元域同构；$\mathbb{F}_q$ 恰为多项式 $x^{p^n}-x\in\mathbb{F}_p[x]$ 在 $\mathbb{F}_p$ 上的分裂域。

  *证明思路*：

  1. **存在性**：取 $E=\mathrm{Split}_{\mathbb{F}_p}(x^{p^n}-x)$（存在性见 §3.3.5）。令 $F=\{a\in E:a^{p^n}=a\}$。映射 $x\mapsto x^{p^n}$ 是 $E$ 的自同构（Frobenius 的 $n$ 次复合），其不动点集 $F$ 是子域：$a,b\in F\Rightarrow(a-b)^{p^n}=a^{p^n}-b^{p^n}=a-b$，$(ab^{-1})^{p^n}=ab^{-1}$（$b\ne0$）。$x^{p^n}-x$ 无重根（形式导数 $(x^{p^n}-x)'=p^nx^{p^n-1}-1=-1$ 恒非零，故它与自身导数互素），故 $F$ 恰含 $p^n$ 个元素，即 $F\cong\mathbb{F}_q$ 且是 $x^q-x$ 的分裂域。
  2. **唯一性**：若 $K$ 为 $q$ 元域，素域 $\mathbb{F}_p\subseteq K$，由 Fermat 小定理每个 $a\in K$ 满足 $a^{p^n}=a$，且 $K$ 的 $q$ 个元素给出了 $x^q-x$ 的全部根，$K$ 由根生成，故 $K$ 是 $x^q-x$ 的分裂域；由分裂域的同构唯一性（§3.3.5），$K\cong F$。$\square$

### 3.4.3 有限域的子域结构

- **定理**：设 $q=p^n$，则存在 $\mathbb{F}_{p^m}\hookrightarrow\mathbb{F}_{p^n}$ 的域嵌入 $\iff m\mid n$。当 $m\mid n$ 时子域唯一，且

$$
\mathbb{F}_{p^m}=\{x\in\mathbb{F}_{p^n}:x^{p^m}=x\},
$$

  它是 Frobenius 自同构 $\sigma$ 的 $\sigma^m$ 不动点域。

  *证明思路*：

  1. ($\Rightarrow$) 若 $K\subseteq\mathbb{F}_{p^n}$ 为子域且 $\lvert K\rvert=p^m$，由 Tower Law $n=[\mathbb{F}_{p^n}:\mathbb{F}_p]=[\mathbb{F}_{p^n}:K]\cdot m$，故 $m\mid n$。
  2. ($\Leftarrow$) 设 $m\mid n$，$d=m$，$F=\{x\in\mathbb{F}_{p^n}:x^{p^m}=x\}$ 是子域；$x^{p^m}-x$ 与 $x^{p^n}-x$ 的最大公因式为 $x^{p^{\gcd(m,n)}}-x=x^{p^m}-x$（用辗转相除/余式公式），故 $F$ 恰含 $p^{\gcd(m,n)}=p^m$ 个元素（$\mathbb{F}_{p^n}$ 是 $x^{p^n}-x$ 的分裂域，公共根即 $x^{p^m}-x$ 的全部 $p^m$ 个根），且这些根全在 $\mathbb{F}_{p^n}$ 中。
  3. 唯一性：任何 $p^m$ 元子域的每个元素都满足 $x^{p^m}=x$，故被 $F$ 包含；两者元素数相同，相等。$\square$

- *例*：$\mathbb{F}_{p^6}$ 的子域恰为 $\mathbb{F}_p,\mathbb{F}_{p^2},\mathbb{F}_{p^3},\mathbb{F}_{p^6}$；$\mathbb{F}_{p^2}\not\subseteq\mathbb{F}_{p^3}$。

### 3.4.4 不可约多项式判别与乘积公式

- **定理（乘积公式）**：设 $q$ 为素数幂，$n\ge1$。则

$$
x^{q^n}-x=\prod_{d\mid n}\ \prod_{\substack{f\in\mathbb{F}_q[x]\ \text{首一不可约}\\ \deg f=d}} f(x).
$$

  即：$\mathbb{F}_q[x]$ 中首一不可约多项式 $f$ 整除 $x^{q^n}-x$ $\iff$ $\deg f\mid n$；且每个因式恰出现一次。

  *证明思路（子域格 + 乘积分解路线）*：

  1. 设 $E=\mathbb{F}_{q^n}$，其全部元素恰为 $x^{q^n}-x$ 的根，且无重根，故 $x^{q^n}-x$ 的不可约因式互异。
  2. 设 $f\in\mathbb{F}_q[x]$ 首一不可约，$\deg f=d$，$\alpha$ 为 $f$ 的根。则 $\mathbb{F}_q(\alpha)\cong\mathbb{F}_q[x]/(f)$ 有 $q^d$ 个元素，即 $\mathbb{F}_{q^d}$。
  3. 由子域定理（§3.4.3）的子域格：$\alpha\in\mathbb{F}_{q^n}\iff\mathbb{F}_{q^d}\subseteq\mathbb{F}_{q^n}\iff d\mid n$。又 $\alpha\in\mathbb{F}_{q^n}\iff f\mid x^{q^n}-x$（$f$ 首一不可约，其根 $\alpha$ 是 $x^{q^n}-x$ 的根）。故 $f\mid x^{q^n}-x\iff\deg f\mid n$。按次数 $d\mid n$ 分组相乘即得。$\square$

- **推论（存在性与计数）**：记 $N_q(d)=\#\{f\in\mathbb{F}_q[x]\text{ 首一不可约},\ \deg f=d\}$。

  1. 对一切 $d\ge1$，$N_q(d)\ge1$：取 $\mathbb{F}_{q^d}^\times$ 的生成元 $\gamma$，则 $\mathbb{F}_q(\gamma)=\mathbb{F}_{q^d}$，其 $\mathbb{F}_q$ 上极小多项式次数为 $d$；亦可用下方比较次数的计数论证（见另证）。
  2. 比较乘积公式两边的次数：

  $$
  \sum_{d\mid n}d\,N_q(d)=q^n.
  $$

  3. 由 Möbius 反演得计数公式

  $$
  N_q(d)=\frac1d\sum_{e\mid d}\mu(e)\,q^{d/e},
  $$

  其中 $\mu$ 为 Möbius 函数（$\mu(1)=1$，$\mu(m)=0$ 若有平方因子；对两两互异的素数 $p_1,\dots,p_r$，$\mu(p_1\cdots p_r)=(-1)^r$）。例如 $N_q(1)=q$（全部首一一次多项式 $x-a$，$a\in\mathbb{F}_q$），$N_q(2)=\frac{q^2-q}2$，$N_2(3)=\frac{2^3-2}{3}=2$（$x^3+x+1$ 与 $x^3+x^2+1$）。

- **另证（不依赖 Möbius 反演）**：

  1. 由指数辗转相除直接证 $\gcd(x^{q^a}-x,x^{q^b}-x)=x^{q^{\gcd(a,b)}}-x$：若 $a>b$，则 $x^{q^a}-x=((x^{q^b})^{q^{a-b}}-x^{q^{a-b}})+(x^{q^{a-b}}-x)$，首项被 $x^{q^b}-x$ 整除，故 $\gcd(x^{q^a}-x,x^{q^b}-x)=\gcd(x^{q^{a-b}}-x,x^{q^b}-x)$，对指数作欧几里得算法即得。
  2. 设 $d\ge2$ 且 $N_q(d)=0$：则 $x^{q^d}-x$ 的根全部来自次数为 $d$ 的真因子 $d'\mid d$、$d'<d$ 的不可约因式，故 $\sum_{d'<d,d'\mid d}d'N_q(d')\le q^{\lfloor d/2\rfloor+1}-q<q^d$（每个真因子 $d'\le\lfloor d/2\rfloor$，故左边 $\le\sum_{d'\mid d,\,d'<d}q^{d'}\le\sum_{j=1}^{\lfloor d/2\rfloor}q^j=\frac{q^{\lfloor d/2\rfloor+1}-q}{q-1}\le q^{\lfloor d/2\rfloor+1}-q$）。
  3. 但 $x^{q^d}-x$ 有 $q^d$ 个根，矛盾，故 $N_q(d)\ge1$（$d=1$ 时 $N_q(1)=q\ge1$ 平凡）。

### 3.4.5 有限域上多项式的因式分解（Cantor–Zassenhaus 三步法）

问题：给定首一 $f\in\mathbb{F}_q[x]$（$q=p^m$，$n=\deg f\ge1$），求 $f$ 的首一不可约分解。算法分三步：**无平方因子分解 $\to$ 同次因式分解（DDF）$\to$ 等次因式分解（EDF）**。

#### 第一步：无平方因子分解（Square-Free Factorization）

- **原理**：形式导数 $f'=\sum_{i\ge1} i\,a_ix^{i-1}$（系数 $i\,a_i$ 按模 $p$ 理解）。若不可约 $h$ 在 $f$ 中的重数为 $e_h$，则当 $p\nmid e_h$ 时 $h$ 在 $\gcd(f,f')$ 中的重数为 $e_h-1$；当 $p\mid e_h$ 时 $(h^{e_h})'=0$，故 $h$ 在 $\gcd(f,f')$ 中的重数仍为 $e_h$。

- **$f'=0$ 的情形**：此时 $f$ 只含下标被 $p$ 整除的项，故 $f(x)=g(x^p)$。又 $\mathbb{F}_q$ 中每个元素有唯一 $p$ 次方根（$a\mapsto a^{p^{m-1}}$ 为其逆），故 $f(x)=h(x)^p$，$h$ 的系数为 $g$ 的系数的 $p$ 次方根；递归分解 $h$，各因式重数乘 $p$。

- **算法**：令 $c=\gcd(f,f')$，$w=f/c$，$i=1$；当 $w\ne1$ 时重复：

$$
y=\gcd(w,c),\qquad z=w/y,\qquad w\leftarrow y,\qquad c\leftarrow c/y,\qquad i\leftarrow i+1.
$$

  其中每轮输出的 $z$ 为全部重数恰为 $i$（且 $p\nmid i$）的因式之积。循环结束后 $c$ 若非 $1$，则 $c$ 是 $p$ 次方（其导数为 $0$），取 $p$ 次方根后递归作无平方因子分解，所得各重数乘以 $p$。

- **解释**：$f=\prod_h h^{e_h}$ 时 $c=\prod_{p\nmid e_h} h^{e_h-1}\cdot\prod_{p\mid e_h} h^{e_h}$，$w=\prod_{p\nmid e_h}h$；第 $i$ 轮剥出 $e_h=i$ 的因式；重数被 $p$ 整除的因式整体留在 $c$ 中，化为 $p$ 次方根递归。输出 $f=\prod_i f_i^{\,i}$，$f_i$ 两两互素且无平方因子。

#### 第二步：同次因式分解 DDF（Distinct-Degree Factorization）

输入无平方因子 $f$。输出 $f=f_1f_2\cdots f_s$，其中 $f_d$ 为 $f$ 的全部 $d$ 次首一不可约因式之积（$f_d=1$ 表示无 $d$ 次因式）。

- **算法**：

```
f_rem ← f,  x_pow ← x mod f,  d ← 1
while 2d ≤ deg f_rem:
    x_pow ← x_pow^q mod f_rem      (即得 x^(q^d) mod f_rem)
    g ← gcd(f_rem, x_pow − x)
    if g ≠ 1: 输出 (g, d);  f_rem ← f_rem / g;  x_pow ← x_pow mod f_rem
    d ← d + 1
if f_rem ≠ 1: 输出 (f_rem, deg f_rem)
```

- **原理**：由乘积公式（§3.4.4），不可约因式 $h$ 满足 $h\mid x^{q^d}-x\iff\deg h\mid d$。因 $f_{\mathrm{rem}}$ 无平方因子且次数 $<d$ 的因式已被剥去，$\gcd(f_{\mathrm{rem}},x^{q^d}-x)$ 恰为 $f_{\mathrm{rem}}$ 中全部 $d$ 次因式之积。循环终止时 $f_{\mathrm{rem}}=1$ 或剩余部分所有因式次数 $\ge d$ 且 $2d>\deg f_{\mathrm{rem}}$，故余下至多一个因式，$f_{\mathrm{rem}}$ 不可约（$f_{\mathrm{rem}}=1$ 时不再输出）。每轮把上一轮的余式 $x^{q^{d-1}}\bmod f_{\mathrm{rem}}$ 取 $q$ 次方（反复平方，$O(\log q)$ 次模乘）即得 $x^{q^d}\bmod f_{\mathrm{rem}}$。

#### 第三步：等次因式分解 EDF（Equal-Degree Factorization）

输入：$f$ 为 $r$ 个互异首一 $d$ 次不可约因式之积（DDF 的一个输出）。目标：拆成单个不可约因式。**终止条件**：若 $r=1$（等价地 $\deg f=d$），输出 $f$ 并返回；仅当 $r\ge2$ 时作随机拆分。按特征分两种情形。

- **奇数特征（$p$ 奇，故 $q^d$ 奇）**：随机取 $a\in\mathbb{F}_q[x]$，$\deg a<\deg f$（或 $a$ 为 $f$ 模下的随机元素）。

  1. 若 $g=\gcd(a,f)$ 非平凡（$1\ne g\ne f$），用 $g$ 与 $f/g$ 递归拆分（这一支处理 $a$ 与某因式不互素的偶然情形）；
  2. 计算 $b\leftarrow a^{(q^d-1)/2}\bmod f$，$g=\gcd(b-1,f)$；若 $1\ne g\ne f$，则拆分为 $g$ 与 $f/g$ 并递归；否则重取随机 $a$。

- **原理**：对每个 $d$ 次不可约因式 $h\mid f$，$\mathbb{F}_q[x]/(h)\cong\mathbb{F}_{q^d}$ 为 $q^d$ 元域，其乘法群阶 $q^d-1$ 为偶数。对 $a\not\equiv0\pmod h$，由 $a^{q^d-1}=1$ 得 $a^{(q^d-1)/2}\equiv\pm1\pmod h$：$+1$ 当且仅当 $a\bmod h$ 是 $\mathbb{F}_{q^d}$ 中的平方元；故 $h\mid g\iff a^{(q^d-1)/2}\equiv1\pmod h$。对均匀取样的剩余类，在条件 $\gcd(a,f)=1$ 下，各因式上的符号相互独立且等概率，故成功概率为 $1-2^{1-r}$。计入预先的 $\gcd(a,f)$ 拆分分支后，精确成功概率为 $1-Q^{-r}-2\big(\frac{Q-1}{2Q}\big)^r$，其中 $Q=q^d$。最坏情形成功拆分的递归深度为 $r-1$（随机化 Las Vegas 算法）。

- **顺注（$\pm$ 取法的等价性）**：$\gcd(f,a^{(q^d-1)/2}-1)$ 与 $\gcd(f,a^{(q^d-1)/2}+1)$ 完全等价，分别筛出“二次剩余”与“二次非剩余”因式。理由：在 $f$ 平方自由且 $\gcd(a,f)=1$ 时，每个不可约因式 $h\mid f$ 上 $a^{(q^d-1)/2}\equiv\pm1$，故 $f\mid\big(a^{(q^d-1)/2}-1\big)\big(a^{(q^d-1)/2}+1\big)$；因 $p$ 奇，两因子之差为 $2$（可逆），故互素，每个 $h$ 恰整除其一，于是若 $g_-=\gcd(f,a^{(q^d-1)/2}-1)$ 非平凡，则 $g_+=f/g_-$ 也是非平凡的互补拆分（取 $+1$ 只是把“$+1$”组与“$-1$”组互换），成功概率与递归结构完全相同。

- **偶数特征（$p=2$，$q=2^m$）**：此时 $q^d-1$ 为奇数，$\mathbb{F}_{q^d}^\times$ 无指数 $2$ 子群，平方判别退化。改用**迹多项式**：$\mathbb{F}_q=\mathbb{F}_{2^m}$ 上的迹

$$
T(c)=\sum_{j=0}^{m-1}c^{2^j}\in\mathbb{F}_2\qquad(c\in\mathbb{F}_q),
$$

  以及 $d$ 次因式对应域 $\mathbb{F}_{q^d}\cong\mathbb{F}_{2^{md}}$ 上的绝对迹

$$
\mathrm{Tr}(a)=\sum_{j=0}^{md-1}a^{2^j}=T\!\left(\sum_{i=0}^{d-1}a^{q^i}\right)\in\mathbb{F}_2\qquad(a\in\mathbb{F}_{q^d}).
$$

- **算法**：随机取 $a\in\mathbb{F}_q[x]$，$\deg a<\deg f$；计算 $T_a(x)=\mathrm{Tr}(a)\bmod f$（即 $\sum_{j=0}^{md-1}a^{2^j}\bmod f$，用反复平方累加）；令 $g=\gcd(T_a,f)$；若 $1\ne g\ne f$ 则以 $g,f/g$ 递归，否则重取 $a$。

- **原理**：$\mathrm{Tr}:\mathbb{F}_{q^d}\to\mathbb{F}_2$ 是非零 $\mathbb{F}_2$-线性映射：迹多项式非零且次数 $2^{md-1}<2^{md}$，故不可能在整个域上恒为零；两个纤维因而大小相等。于是对随机 $a$，$\mathrm{Tr}(a\bmod h)\in\{0,1\}$ 各占一半且对各因式 $h$ 独立（$r\ge2$）；而 $h\mid g\iff\mathrm{Tr}(a)\bmod h=0$。故 $g$ 给出的拆分概率恰为 $1-2^{1-r}\ge\frac12$，递归完成。这里 $d=1$ 时 $\mathrm{Tr}$ 就是 $T$ 本身。

- **三步总览**：

| 步骤 | 输入 | 核心工具 | 输出 |
| --- | --- | --- | --- |
| 无平方因子分解 | 首一非零 $f\in\mathbb{F}_q[x]$ | 形式导数 $f'$，$\gcd(f,f')$；$f'=0$ 时取 $p$ 次方根 | $f=\prod_i f_i^{\,i}$，$f_i$ 无平方且两两互素 |
| DDF | 无平方 $f$ | $\gcd(f_{\mathrm{rem}},x^{q^d}-x)$（$f_{\mathrm{rem}}$ 无平方且次数 $<d$ 的因式已除尽；不可约 $h$ 满足 $h\mid x^{q^d}-x\iff\deg h\mid d$） | $\{(f_d,d):f_d\ne1\}$，$f=\prod_d f_d$，$f_d$ 为全部 $d$ 次因式之积 |
| EDF | $r$ 个互异 $d$ 次不可约因式之积 | 奇 $p$：$\gcd(a^{(q^d-1)/2}-1,f)$；$p=2$：迹多项式 $\mathrm{Tr}(a)=\sum_{j=0}^{md-1}a^{2^j}$ | 单个首一不可约因式 |

---

## 本章核心定理与公式速查表

| 主题 | 核心结论 / 公式 | 条件 / 备注 |
| --- | --- | --- |
| 环公理 | $(R,+)$ Abel 群，$(R,\cdot)$ 半群，分配律 | 整环 = 无零因子交换幺环；有限整环必为域 |
| 理想与商环 | $R/I$ 良定义，$\lvert R/I\rvert=[R:I]$ | $I$ 为双边理想；$\mathbb{Z}/n\mathbb{Z}=\mathbb{Z}_n$ |
| 环同构定理 | $R/\ker\phi\cong\mathrm{im}\phi$；$(A+B)/B\cong A/(A\cap B)$；$(R/I)/(J/I)\cong R/J$；对应定理 | 与群同构定理平行 |
| 环的 CRT | $R/\bigcap_k I_k\cong\prod_k R/I_k$，且 $\bigcap I_k=\prod I_k$ | 两两互素 $I_j+I_l=R$，交换幺环 |
| 素/极大理想 | 交换幺环中：$R/P$ 整环 $\iff P$ 素；$R/M$ 域 $\iff M$ 极大；极大 $\Rightarrow$ 素 | PID 中非零素理想即极大 |
| 分式域 | $\mathrm{Frac}(R)$，泛性质 $\tilde\psi(\frac ab)=\psi(a)\psi(b)^{-1}$ | $R$ 整环；$\mathrm{Frac}(\mathbb{Z})=\mathbb{Q}$ |
| 特征 | $\mathrm{char}\,R=0$ 或素数 $p$（整环）；交换环中 $\mathrm{char}\,R=p$（$p$ 素数）时 $(a+b)^p=a^p+b^p$ | 素域为 $\mathbb{Q}$ 或 $\mathbb{F}_p$ |
| 不可约 vs 素 | 素元必不可约；整环中不可约未必素 | 反例：$\mathbb{Z}[\sqrt{-5}]$ 中 $2,3$，$6=2\cdot3=(1+\sqrt{-5})(1-\sqrt{-5})$，$9=3\cdot3=(2+\sqrt{-5})(2-\sqrt{-5})$ |
| UFD | 分解存在（或 ACCP）+ 不可约皆素元；Gauss 引理；$R$ UFD $\Rightarrow R[x]$ UFD | $\mathbb{Z}[x]$ 是 UFD |
| PID | 每个理想为主；非零素理想极大；$\mathrm{PID}\subsetneq\mathrm{UFD}$ | 反例 $\mathbb{Z}[x]$（$(2,x)$ 非主） |
| ED | 带余除法：$b\ne0,\ a=qb+r,\ r=0$ 或 $\delta(r)<\delta(b)$；ED $\Rightarrow$ PID | 例 $\mathbb{Z},F[x],\mathbb{Z}[i]$；反例 $\mathbb{Z}[\frac{1+\sqrt{-19}}2]$ |
| 层级 | 域 $\subsetneq$ ED $\subsetneq$ PID $\subsetneq$ UFD $\subsetneq$ 整环 $\subsetneq$ 交换幺环 | 每层严格性均有反例 |
| 单代数扩张 | $F(\alpha)\cong F[x]/(m_{\alpha,F})$，$[F(\alpha):F]=\deg m_{\alpha,F}$ | $m$ 首一不可约；基 $\{1,\alpha,\dots,\alpha^{n-1}\}$ |
| Tower Law | $[K:F]=[K:E][E:F]$ | 推论：$\alpha\in K$ 且 $[K:\mathbb{Q}]<\infty$ 时 $[\mathbb{Q}(\alpha):\mathbb{Q}]\mid[K:\mathbb{Q}]$ |
| 尺规作图 | 可作图数 $\Rightarrow[\mathbb{Q}(\alpha):\mathbb{Q}]=2^k$ | $x^3-3x-1$（三等分 $60^\circ$）、$x^3-2$（倍立方）不可约，不可作 |
| 分裂域 | 存在且有限；同构 $\varphi:F\to F'$ 延拓为 $E\cong E'$ | 故 $\mathrm{Split}_F(f)$ 在 $F$-同构下唯一 |
| 有限域基数 | $\lvert F\rvert=p^n$；$x^q-x=\prod_{a\in F}(x-a)$；$x^{q-1}=1$（$x\ne0$） | 素域 $\mathbb{F}_p$ 上向量空间；亦记 $\mathrm{GF}(p^n)$ |
| $\mathbb{F}_q^\times$ | $q-1$ 阶循环群；本原元 $\gamma$ | 存在性唯一性：$x^{p^n}-x$ 的分裂域 |
| Frobenius | $\sigma(x)=x^p$ 自同构，阶 $n$，不动点 $\mathbb{F}_p$ | $\sigma^d$ 不动点 $\mathbb{F}_{p^{\gcd(d,n)}}$ |
| 子域 | $\mathbb{F}_{p^m}\subseteq\mathbb{F}_{p^n}\iff m\mid n$，子域唯一 $=\{x:x^{p^m}=x\}$ | Tower Law 必要性 |
| 乘积公式 | $x^{q^n}-x=\prod_{d\mid n}\prod f$（内积取遍 $\mathbb{F}_q[x]$ 中次数 $d$ 的首一不可约 $f$）；不可约 $f$ 满足 $f\mid x^{q^n}-x\iff\deg f\mid n$ | $\sum_{d\mid n}dN_q(d)=q^n$，$N_q(d)=\frac1d\sum_{e\mid d}\mu(e)q^{d/e}$ |
| 无平方分解 | $c=\gcd(f,f')$；$f'=0\Rightarrow f=h^p$ 取 $p$ 次方根 | 重数乘以 $p$ |
| DDF | $g=\gcd(f_{\mathrm{rem}},x^{q^d}-x)$ 分出全部 $d$ 次因式 | $h\mid x^{q^d}-x\iff\deg h\mid d$ |
| EDF（奇 $p$） | $g=\gcd(a^{(q^d-1)/2}-1,f)$（$r\ge2$，$a$ 在 $(\mathbb{F}_q[x]/(f))^\times$ 中均匀取样，或含 $\gcd(a,f)$ 分支） | 平方元判别；成功概率 $\ge\frac12$ |
| EDF（$p=2$） | $T(a)=\sum_{j=0}^{m-1}a^{2^j}$；$\mathrm{Tr}(a)=\sum_{j=0}^{md-1}a^{2^j}$；$g=\gcd(\mathrm{Tr}(a),f)$ | 迹映射 $\mathbb{F}_{2^{md}}\to\mathbb{F}_2$ |
