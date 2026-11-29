# Lec 21：信道编码、容量与 Reed–Solomon 码

这一讲进入**信道编码**：在噪声信道上，用编码/解码可靠地传消息。核心是**信道容量**、**逆定理**、**随机编码可达性**，以及一个具体的代数纠错码：**Reed–Solomon 码**。

**来源与编号说明。** 本讲对应 2026 年 11 月 26 日的课堂，依据用户提供的三页手写稿和两段课堂转写整理。上一份笔记是 Lec20（11 月 24 日），所以本次编号为 **Lec21**。手写稿是公式与结构的主要依据，转写补课堂解释。

## 记号速查

- 信道 $P_{Y\mid X}$；消息 $W\in[M]$；码字数 $M$；错误概率 $\varepsilon$。
- 编码器 $e$、解码器 $d$；码率 $R=\frac{\log M}{n}$。
- 容量 $C=\max_{P_X}I(X;Y)$。
- $[n,m,d]_q$：长度 $n$、消息符号数 $m$、最小距离 $d$ 的 $q$ 元码。

## 本讲的几条主线

1. **信道编码模型**：$(M,\varepsilon)$ 码；ML 解码；容量定义。
2. **逆定理**：用 DPI + Fano 证明 $\log M\lesssim nC$；速率不能超过容量。
3. **可达性**：随机编码/随机线性码，码率接近 $C$ 时错误概率指数小。
4. **常见信道**：BEC 容量 $1-\delta$；BSC 容量 $1-h(\delta)$。
5. **Reed–Solomon 码**：多项式求值构造；$d=n-m+1$；Berlekamp–Welch 解码。

## 勘误与提醒

- 手写稿在 BEC/BSC 容量旁有大量代数推导；本笔记只保留结论与直观，推导细节以课堂/讲义为准。
- 逆定理中的 Fano 项 $h(\varepsilon)+\varepsilon\log M$ 不能漏。
- BSC 容量不是 $1-\delta$，而是 $1-h(\delta)$。
- RS 码要求 $n\le q$，因此它适合大字母表；小字母表需要其他码。
- 转写里的 “channel capacity/BEC/BSC/Reed–Solomon/Berlekamp–Welch” 等识别较乱，按上下文校正。

## 分节

1. [信道编码、容量与逆定理](sections/01-channel-capacity.md)
2. [可达性、随机编码与常见信道](sections/02-achievability.md)
3. [Reed–Solomon 码与纠错解码](sections/03-reed-solomon.md)

## 分节补充

- [课堂补充：Hamming 球体积与 Gilbert–Varshamov 界](sections/04-coding-bounds.md)

## 一页式总览

- 容量：$C=\max_{P_X}I(X;Y)$。
- 逆定理：$\log M\le nC+h(\varepsilon)+\varepsilon\log M$。
- BEC：$C=1-\delta$；BSC：$C=1-h(\delta)$。
- 随机编码：$R<C$ 可达，错误概率指数小。
- RS 码：$[n,m,n-m+1]_q$，$n\le q$；MDS。
- RS 解码：$2t\le n-m$ 可纠 $t$ 个错误；Berlekamp–Welch 解线性方程组。
