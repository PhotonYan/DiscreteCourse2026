# Lec 20：二元假设检验与错误指数

这一讲进入**假设检验**：给定两个候选分布 $P,Q$，如何用样本判断数据来自哪一个？核心工具是 **Neyman–Pearson 区域**、**似然比检验（LRT）**、**充分统计量**，以及由 Sanov 大偏差给出的**错误指数**（Stein/Chernoff）。

**来源与编号说明。** 本讲对应 2026 年 11 月 24 日的课堂，依据用户提供的两页手写稿和两段课堂转写整理。上一份笔记是 Lec19（11 月 19 日），所以本次编号为 **Lec20**。手写稿是公式与结构的主要依据，转写补课堂解释。

## 记号速查

- $H=0$：$X\sim P$；$H=1$：$X\sim Q$。
- 检验器输出 $Z\in\{0,1\}$；$\alpha=P(Z=1)$，$\beta=Q(Z=0)$。
- $R(P,Q)$：所有可达坐标 $(a,b)=(P(Z=1),Q(Z=1))$ 组成的 Neyman–Pearson 区域；两类错误为 $\alpha=a$、$\beta=1-b$。
- $Y_i=\log(P(X_i)/Q(X_i))$：逐样本对数似然比。
- $D(P\Vert Q)$：KL 散度；$C(P,Q)$：Chernoff 信息。

## 本讲的几条主线

1. **检验器与两类错误**：$\alpha$ 是把 $P$ 误判为 $Q$，$\beta$ 是把 $Q$ 误判为 $P$；可达点组成 NP 区域。
2. **最优检验**：LRT 比较似然比与阈值；Neyman–Pearson 引理说明它在固定第一类错误下最优。
3. **充分统计量**：似然比 $Y=\log(P(X)/Q(X))$ 已经包含检验所需的全部信息。
4. **错误指数**：用 Sanov/倾斜分布得到 $\alpha_n\approx e^{-nD(R_\tau\Vert P)}$、$\beta_n\approx e^{-nD(R_\tau\Vert Q)}$。
5. **Stein 与 Chernoff**：固定一个错误时最优指数是 $D(P\Vert Q)$；两边同时下降时由 Chernoff 信息给出。

## 勘误与提醒

- 手写稿把两个假设的 $P,Q$ 和检验输出 $Z$ 混在一起写；本笔记统一为 $H=0\Rightarrow P$、$H=1\Rightarrow Q$、$Z=1$ 表示判为 $Q$。
- NP 区域是凸集，边界才是“最优检验”；不要把它当成一条曲线。
- LRT 的方向：$P(X)/Q(X)$ 大时判 $P$（输出 $0$），小时判 $Q$（输出 $1$）。
- Stein 指数方向取决于固定哪个错误；本笔记按“固定第一类错误 $\alpha$”写，指数为 $D(P\Vert Q)$。
- 转写里的 “distinguisher/Neyman–Pearson/LLR/Stein/Chernoff” 等识别较乱，按上下文校正。

## 分节

1. [二元假设检验与 Neyman–Pearson 区域](sections/01-hypothesis-testing.md)
2. [似然比检验与充分统计量](sections/02-lrt-sufficient.md)
3. [错误指数：Sanov、Stein 与 Chernoff](sections/03-error-exponents.md)

## 分节补充

- [课堂补充：充分统计量的核证明与倾斜分布](sections/04-lecture-supplement.md)

## 一页式总览

- 两类错误：$\alpha=P(Z=1)$，$\beta=Q(Z=0)$。
- NP 区域 $R(P,Q)$：凸、中心对称；$P=Q$ 退化为对角线，支撑不交时为整个正方形。
- DPI：$d(\alpha\Vert\beta)\le D(P\Vert Q)$。
- LRT：$\sum_i\log(P(X_i)/Q(X_i))\gtrless n\tau$；Neyman–Pearson 最优。
- 充分统计量：似然比 $Y=\log(P(X)/Q(X))$ 足够。
- 错误指数：$\alpha_n\asymp e^{-nD(R_\tau\Vert P)}$，$\beta_n\asymp e^{-nD(R_\tau\Vert Q)}$。
- Stein：固定一个错误，另一个的指数为 $D(P\Vert Q)$。
- Chernoff：$C(P,Q)=-\log\min_{0\le s\le1}\sum_xP(x)^sQ(x)^{1-s}$。
