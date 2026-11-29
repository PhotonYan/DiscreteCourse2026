# 信道编码、容量与逆定理

信道编码要解决：在有噪声的信道上，怎样把消息编码，使接收方仍能恢复？这一节给出信道模型、容量定义，并用数据处理不等式与 Fano 不等式证明**速率不能超过容量**。

**本节用到的记号：** 信道 $P_{Y\mid X}$；消息 $W\in[M]=\{1,\dots,M\}$；编码器 $X^n=e(W)$；解码器 $\hat W=d(Y^n)$；错误概率 $\varepsilon=P(\hat W\ne W)$；容量 $C=\max_{P_X}I(X;Y)$。

## 信道与编码

信道是一个条件分布

$$
P_{Y\mid X}(y\mid x),
$$

表示发送 $x$ 时收到 $y$ 的概率。无记忆信道下，$n$ 次使用信道的转移概率为

$$
P_{Y^n\mid X^n}(y^n\mid x^n)=\prod_{i=1}^nP_{Y\mid X}(y_i\mid x_i).
$$

一个 **$(M,\varepsilon)$ 码**由以下两部分组成：

- 编码器：把消息 $w\in[M]$ 映射到码字 $x^n(w)\in\mathcal X^n$；
- 解码器：把收到的 $y^n$ 映射回消息 $\hat w\in[M]$。

错误概率定义为

$$
\varepsilon=\Pr[\hat W\ne W],
$$

其中 $W$ 在 $[M]$ 上均匀随机（或按某个先验取）。

**最优解码器.** 给定码本，最大似然（ML）解码器

$$
d(y^n)=\arg\max_{w}P_{Y^n\mid X^n}(y^n\mid x^n(w))
$$

最小化错误概率。

## 信道容量

信道容量定义为

$$
\boxed{
C=\max_{P_X}I(X;Y)
},
$$

其中 $X\sim P_X$，$Y$ 由信道 $P_{Y\mid X}$ 得到。

**直观.** $I(X;Y)$ 是接收到的 $Y$ 携带的关于 $X$ 的信息量；取最大值就是“每次使用信道最多能传多少比特”。

**几个例子.**

- 二元对称信道 $\mathrm{BSC}(\delta)$：
  $$
  C=1-h(\delta),
  $$
  其中 $h$ 是二元熵。
- 二元擦除信道 $\mathrm{BEC}(\delta)$：
  $$
  C=1-\delta.
  $$
- 无噪声信道：$C=\log|\mathcal X|$。

## 逆定理：速率不能超过容量

设存在一个 $(M,\varepsilon)$ 码，则

$$
\boxed{
\log M\le nC+h(\varepsilon)+\varepsilon\log M
}.
$$

等价地，

$$
\log M\le\frac{nC+h(\varepsilon)}{1-\varepsilon}.
$$

特别地，若 $\varepsilon\to0$，则 $\log M\lesssim nC$：码字数不能超过 $2^{nC}$ 量级。

**证明.** 考虑马尔可夫链

$$
W\longrightarrow X^n\longrightarrow Y^n\longrightarrow\hat W.
$$

由数据处理不等式，

$$
I(W;\hat W)\le I(X^n;Y^n)\le nC.
$$

另一方面，由 Fano 不等式，

$$
H(W\mid\hat W)\le h(\varepsilon)+\varepsilon\log(M-1)\le h(\varepsilon)+\varepsilon\log M.
$$

所以

$$
\begin{aligned}
I(W;\hat W)
&=H(W)-H(W\mid\hat W)\\
&\ge\log M-h(\varepsilon)-\varepsilon\log M.
\end{aligned}
$$

与 $I(W;\hat W)\le nC$ 合并：

$$
\log M\le nC+h(\varepsilon)+\varepsilon\log M.
$$

整理即得。

## 逆定理的直观

- $I(X^n;Y^n)$ 最多是 $nC$：$n$ 次信道使用总共只能传 $nC$ 比特信息；
- Fano 项 $h(\varepsilon)+\varepsilon\log M$ 是“解码错误带来的信息损失”；
- 错误概率越小，这个损失越小，速率越接近 $C$。

## 常见错误

- 把容量写成 $I(X;Y)$ 而不取最大值；容量是对输入分布优化后的值。
- 把逆定理写成 $\log M\le nC$ 而忽略 $\varepsilon$ 项；只有 $\varepsilon\to0$ 才能忽略。
- 在 Fano 不等式中漏掉 $\varepsilon\log M$ 项。
- 把“无记忆”条件漏掉；容量公式和逆定理默认信道无记忆/独立使用。
