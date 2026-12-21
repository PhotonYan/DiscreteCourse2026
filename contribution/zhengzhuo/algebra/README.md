# 说明

这是我学习代数学时所写的笔记，其中包含了一些更“自然”的想法。

其内容（最终）应该会比课上讲的抽象代数内容更丰富一些，供参考。

由于大部分内容写的时候比较急，字比较丑，请见谅。😘

update: 利用AI整理了笔记，省的手写了。

以下内容均为AI生成，我并未仔细检查。

## 讲义目录

[完整讲义（258 页）](代数学I-讲义.pdf) · [复习讲义（38 页）](代数学I-复习讲义.pdf) · [LaTeX 源码](源码/)

| 回 | 主题与源码 | 回目 | 详版 PDF 页 | 复习版 PDF 页 |
|---:|---|---|---:|---:|
| 1 | [群、陪集与同构](源码/chapters/01-群、陪集与同构.tex) | 观对称初识群公理　分陪集再论核与像 | 8–30 | 10–12 |
| 2 | [群作用与 Sylow 定理](源码/chapters/02-群作用与Sylow定理.tex) | 循群作用巧数共轭类　借不动点寻西罗子群 | 31–50 | 13–14 |
| 3 | [群的分解与扩张](源码/chapters/03-群的分解与扩张.tex) | 察合成因子辨可解性　借共轭作用构半直积 | 51–75 | 15–17 |
| 4 | [有限群的复表示](源码/chapters/04-有限群的复表示.tex) | 作群平均巧分复表示　观特征标细辨同构类 | 76–96 | 18–19 |
| 5 | [环、理想与素谱](源码/chapters/05-环、理想与素谱.tex) | 取商环辨理想　观素谱识几何 | 97–118 | 20–21 |
| 6 | [整环与因式分解](源码/chapters/06-整环与因式分解.tex) | 借高斯整数论两平方和　凭高斯引理证唯一分解 | 119–142 | 22–24 |
| 7 | [模与矩阵标准形](源码/chapters/07-模与矩阵标准形.tex) | 选适配基分解商模　凭不变因子辨相似 | 143–160 | 25–26 |
| 8 | [域扩张](源码/chapters/08-域扩张.tex) | 循域塔明尺规之限　取商环添方程之根 | 161–178 | 27–28 |
| 9 | [分裂域与正规扩张](源码/chapters/09-分裂域与正规扩张.tex) | 收众根初建分裂域　察重根再辨完全域 | 179–194 | 29–30 |
| 10 | [可分扩张与有限域](源码/chapters/10-可分扩张与有限域.tex) | 数同态细辨可分域　合双根巧铸本原元 | 195–222 | 31–33 |
| 11 | [Galois 对应](源码/chapters/11-Galois对应.tex) | 映子群对偶中间域　借共轭细辨正规塔 | 223–248 | 34–37 |
| 12 | [合成域与自同构](源码/chapters/12-合成域与自同构.tex) | 凭群积妙算扩张次　循交域稳定自同构 | 249–257 | 38 |
| 附表 | [用十组反例检验定理的条件](源码/反例表.tex) | 全书对照 | 258 | 9 |

## 阅读导航

可按下表选择一份笔记，也可在[知识点索引](#知识点索引)中按主题查找。页码均为 **PDF 文件从 1 开始的实际页序**（包含空白页），不是讲义页码。链接打开 GitHub 中对应的 PDF，打开后按标注页码定位。

## 按日期的文件索引

| 日期／文件 | PDF 页数 | 内容简介 |
| --- | --- | --- |
| [2026.9.7.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) | 6（内容 p. 1–5） | 群的定义与基本性质；二面体群、对称群、生成元与关系；群同构、子群、循环群、元素的阶及四元数群。 |
| [2026.9.10.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) | 7（内容 p. 1–6） | 陪集、指数与 Lagrange 定理；正规子群、商群、同态与核；子群乘积；第一同构定理及证明。 |
| [2026.9.17.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) | 8（内容 p. 1–7） | 第二至第四同构定理、商群泛性质；单群及有限单群分类概览；合成列与 Jordan–Hölder 定理及证明。 |
| [2026.9.21.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) | 4（内容 p. 1–3） | 可解群；置换符号与交错群；A_n（n≥5）单群性的证明；有限生成阿贝尔群分类定理的陈述。 |
| [2026.9.24.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) | 5（内容 p. 1–4） | 中国剩余定理与阿贝尔群分类的素数幂形式；直积；群作用、Cayley 定理、自同构群；半直积及例子。 |
| [2026.10.8.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) | 6（内容 p. 1–5） | 稳定子、轨道与共轭类；中心化子、中心、正规化子；轨道与陪集的对应、类方程、p-群中心；内外自同构、特征子群。 |
| [2026.10.15.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) | 5（内容 p. 1–4） | Sylow 三定理及证明；Sylow 子群的正规化子、正规子群与商群中的 Sylow 子群；pq 阶群分类、132 阶与 105 阶群例题；交换子与导子群。 |
| [2026.10.19.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) | 6（内容 p. 1–5） | 阿贝尔化及其泛性质、二面体群的导子群；导列与可解性；中心列、幂零群及有限幂零群的等价刻画。 |
| [2026.10.22.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) | 6（内容 p. 1–5） | 有限群的复线性表示、正则表示、子表示与直和；平均化方法、Maschke 定理、Schur 引理及分解唯一性；张量积、对偶与特征标。 |
| [2026.10.29.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) | 6（内容 p. 1–5） | 特征标与类函数、Schur 正交关系；表示的重数、同构与不可约性判别；正则表示分解、维数平方和公式；不可约特征标构成类函数空间的标准正交基，及不可约表示维数整除群阶。 |
| [2026.11.5.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) | 7（内容 p. 1–6） | 环、除环、域与典型例子；环同态、零因子、单位与整环；有限整环为域、分式域；理想、商环、同构定理与理想对应；生成理想、理想的和交积及商环中的关系。 |
| [2026.11.12.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) | 6（内容 p. 1–5） | 交换环的中国剩余定理；Zorn 引理与极大理想的存在性；极大理想、素理想的商环刻画；素理想回避引理与逆像；素谱及 Zariski 拓扑。 |
| [2026.11.16.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) | 6（内容 p. 1–5） | 主理想整环（PID）、二次整数环与范数；欧几里得整环及 ED⇒PID；素元、不可约元与相伴；唯一分解整环（UFD）、最大公因子及 PID⇒UFD；整闭整环及 UFD⇒整闭。 |
| [2026.11.19.pdf](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) | 5（内容 p. 1–4） | 高斯素元的分类与费马两平方和定理；Gauss 引理与多项式环的唯一分解；不可约性判别与多项式商环。 |

## 知识点索引

仅索引上述十四份笔记中实际出现的内容；“陈述”“概览”“练习”用于区分其展开程度。2026.10.19 接续交换子与导子群，展开可解群与幂零群；2026.10.22 和 2026.10.29 讨论有限群的有限维复表示与特征标；2026.11.5 开始环、理想与商环；2026.11.12 接续中国剩余定理、极大理想与素理想，并介绍素谱及 Zariski 拓扑。2026.11.16 展开主理想整环、欧几里得整环、唯一分解整环与整闭整环，并讨论它们之间的蕴含关系。2026.11.19 将唯一分解用于高斯整数，并证明整环 R 为 UFD 当且仅当 R[x] 为 UFD。

主题导航：[群论基础与典型群](#群论基础与典型群) · [子群、陪集与正规子群](#子群陪集与正规子群) · [群同态、商群与同构定理](#群同态商群与同构定理) · [单群、合成列、可解群与阿贝尔群分类](#单群合成列可解群与阿贝尔群分类) · [直积、群作用与半直积](#直积群作用与半直积) · [Sylow 定理及应用](#sylow-定理及应用) · [交换子、导子群与阿贝尔化](#交换子导子群与阿贝尔化) · [导列、可解群与幂零群](#导列可解群与幂零群) · [有限群的线性表示](#有限群的线性表示) · [特征标与表示的分解](#特征标与表示的分解) · [环、整环与分式域](#环整环与分式域) · [理想、商环与同构定理](#理想商环与同构定理) · [中国剩余定理、极大理想与素理想](#中国剩余定理极大理想与素理想) · [素谱与 Zariski 拓扑](#素谱与-zariski-拓扑) · [主理想整环、唯一分解与整闭性](#主理想整环唯一分解与整闭性) · [高斯整数与多项式的唯一分解](#高斯整数与多项式的唯一分解)

### 群论基础与典型群

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 群、阿贝尔群、半群与幺半群；单位元和逆元的唯一性、消去律 | [2026.9.7.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 二面体群 D_{2n}：几何对称、生成元与关系 | [2026.9.7.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 生成元、字、关系与群的表示 | [2026.9.7.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 对称群 S_n、循环表示、不交循环分解；生成 S_n 的换位集合（练习） | [2026.9.7.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 群同构及例子：指数映射、单位根；六阶群分类的陈述 | [2026.9.7.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 循环群、有限与无限循环群；元素的阶；四元数群 Q_8 | [2026.9.7.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| Lagrange 定理及证明；元素阶整除群阶、Euler 定理、素数阶群为循环群 | [2026.9.10.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 置换符号同态、奇偶性与交错群 A_n | [2026.9.21.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) |

### 子群、陪集与正规子群

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 子群定义与判别条件；生成子群 | [2026.9.7.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 子群格示例：Z/12Z 与 D_6 | [2026.9.7.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 左右陪集、陪集相等或不交及证明；陪集分解、指数 | [2026.9.10.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 共轭元素、共轭子群；正规子群及左右陪集刻画；二面体群例子 | [2026.9.10.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 子群乘积 HK 的大小公式及证明 | [2026.9.10.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| HK 未必为子群的 D_6 例子；HK=KH 时为子群；正规子群乘积 | [2026.9.10.pdf，p. 5–6](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 中心化子 C_G(S)、中心 Z(G)、正规化子 N_G(H)；正规性的正规化子刻画 | [2026.10.8.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| 特征子群定义 | [2026.10.8.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| 特征子群的性质：特征蕴含正规、唯一同阶子群、传递性；D_8 中的反例 | [2026.10.8.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |

### 群同态、商群与同构定理

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 商群运算的良定义、单位元与逆元 | [2026.9.10.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 群同态定义与性质；自然投影；像为子群、核为正规子群及证明 | [2026.9.10.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 同态单射当且仅当核平凡及证明 | [2026.9.10.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 用生成元与关系构造同态；求所有 D_{2n}→C^× 的同态 | [2026.9.10.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 第一同构定理及证明 | [2026.9.10.pdf，p. 6](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.10.pdf) |
| 第二同构定理及证明；只需 H 正规化 K 的推广；证明商群同构的方法 | [2026.9.17.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| 第三同构定理及证明 | [2026.9.17.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| 第四（子群格／对应）同构定理（证明留作练习） | [2026.9.17.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| 商群泛性质：同态经 G/N 分解的条件与交换图；Z/nZ→C^× 的例子 | [2026.9.17.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |

### 单群、合成列、可解群与阿贝尔群分类

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 单群定义与例子；Hölder 纲领、有限单群分类及 Feit–Thompson 定理概览 | [2026.9.17.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| 合成列、合成因子；D_8 的两条合成列 | [2026.9.17.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| Jordan–Hölder 定理及证明：存在性、链的加细、因子的对应 | [2026.9.17.pdf，p. 4–7](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.17.pdf) |
| 可解群定义、合成因子刻画、正规子群与商群的可解性；上三角矩阵群例子 | [2026.9.21.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) |
| A_n（n≥5）为非阿贝尔单群的证明：3-循环生成、共轭、从非平凡正规子群取出 3-循环 | [2026.9.21.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) |
| A_3、A_4 的例子；六十阶单群同构于 A_5（仅陈述） | [2026.9.21.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) |
| 有限生成阿贝尔群分类：不变因子形式（陈述，未给完整证明） | [2026.9.21.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.21.pdf) |
| 中国剩余定理的互素情形及证明；有限生成阿贝尔群分类的素数幂形式 | [2026.9.24.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |

### 直积、群作用与半直积

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 直积定义 | [2026.9.7.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.7.pdf) |
| 直积的嵌入、投影、商群与泛性质；无限直积和直和的提及 | [2026.9.24.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 识别内直积的条件与证明 | [2026.9.24.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 左群作用定义与例子：S_n、D_{2n}、限制作用、左右平移 | [2026.9.24.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 共轭作用、右群作用；群作用与 G→Sym(X) 同态的等价性 | [2026.9.24.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 忠实作用、平凡作用；Cayley 定理及证明；Aut(G) | [2026.9.24.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 保持群结构的作用 G→Aut(X)；半直积定义、嵌入与投影 | [2026.9.24.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 识别内半直积的条件及证明；Z/4Z 的反例、二面体群的半直积表示 | [2026.9.24.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.9.24.pdf) |
| 稳定子与轨道；轨道相等或不交；稳定子的共轭关系 | [2026.10.8.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| 共轭类及例子：GL_n(C) 的 Jordan 形、S_n 的循环类型 | [2026.10.8.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| G-等变映射、传递作用；轨道—稳定子的陪集对应及证明 | [2026.10.8.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| 轨道分解为陪集空间；共轭类大小、类方程及证明 | [2026.10.8.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| p-群定义；非平凡有限 p-群中心非平凡及证明 | [2026.10.8.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| 内自同构群 Inn(G) 的定义与正规性证明；外自同构群 Out(G) | [2026.10.8.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |
| S_n 的自同构现象；用 PGL_2(F_5) 构造 S_6 外自同构的笔记 | [2026.10.8.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.8.pdf) |

### Sylow 定理及应用

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| p-群、Sylow p-子群、Syl_p(G) 与数量 n_p 的定义；Sylow 三定理的陈述 | [2026.10.15.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 第一 Sylow 定理的证明：按群阶归纳，对中心的 p-部分取商，或用类方程转向中心化子 | [2026.10.15.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 各阶 p^k 子群存在（0≤k≤r）的加强结论（旁注陈述，未给证明） | [2026.10.15.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 第二 Sylow 定理的证明：p-子群作用于陪集集 G/P，寻找单点轨道；包含性与共轭性 | [2026.10.15.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| Sylow p-子群唯一当且仅当正规 | [2026.10.15.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| Sylow 子群 P 的正规化子：P 是 N_G(P) 中唯一的 Sylow p-子群；N_G(N_G(P))=N_G(P) 及证明 | [2026.10.15.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 第三 Sylow 定理的证明：n_p=[G:N_G(P)]、整除条件与 n_p≡1 (mod p) | [2026.10.15.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| pq 阶群分类（p<q 为素数）：正规 Sylow q-子群与半直积；不同非平凡作用所得半直积的同构（练习） | [2026.10.15.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 不存在 132 阶单群：结合 Sylow 子群数量与元素计数的证明 | [2026.10.15.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 正规子群与商群中的 Sylow 子群：H∩N 与 π(H) 的结论及证明 | [2026.10.15.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 105 阶群若有正规 Sylow 3-子群，则为循环群：共轭作用、中心及正规化子的应用 | [2026.10.15.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |

### 交换子、导子群与阿贝尔化

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 交换子 [x,y]=x⁻¹y⁻¹xy 的定义、与交换性的关系及共轭公式 | [2026.10.15.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 交换子群／导子群 G′=[G,G] 的定义；由交换子生成的子群与单个交换子的区别；G′ 正规、G/G′ 阿贝尔 | [2026.10.15.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.15.pdf) |
| 阿贝尔化 G/G′ 的泛性质：到阿贝尔群的同态唯一经 G/G′ 分解；Hom 集之间的对应 | [2026.10.19.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 二面体群的导子群与阿贝尔化：按 n 的奇偶性讨论 D_{2n}′ 及 D_{2n}/D_{2n}′ | [2026.10.19.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |

### 导列、可解群与幂零群

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 导列定义；可解当且仅当导列有限步到达平凡群的证明；可解长度与上三角矩阵群例子 | [2026.10.19.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 导列各项为特征子群；可解群对子群、商群及扩张的封闭性；Feit–Thompson 定理（陈述） | [2026.10.19.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 中心列与幂零群定义；幂零群蕴含可解群 | [2026.10.19.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 下中心列与上中心列；幂零性的两种等价判据及证明 | [2026.10.19.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 幂零类；单位上三角矩阵群的例子及可解但非幂零的上三角矩阵群例子 | [2026.10.19.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 有限 p-群为幂零群；非平凡正规子群与中心相交非平凡；真子群严格包含于其正规化子，及指数 p 子群正规 | [2026.10.19.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |
| 有限幂零群的等价刻画及证明：正规化子条件、所有 Sylow 子群正规、各 Sylow 子群的直积 | [2026.10.19.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.19.pdf) |

### 有限群的线性表示

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 复线性表示的定义：G→GL(V) 与保持线性结构的群作用；一维表示与阿贝尔化 | [2026.10.22.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| 正则表示 C[G]；由 G-集合构造的置换表示 C[X] | [2026.10.22.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| 表示的同态与同构、子表示、平凡表示、同态的核与表示的直和 | [2026.10.22.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| 平均化方法与不变补空间；Maschke 定理的证明；不可约表示及完全可约性 | [2026.10.22.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| Schur 引理及证明；不可约直和分解的唯一性（同构及排列意义下） | [2026.10.22.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| 张量积表示与对偶表示的定义；对偶表示作用公式 | [2026.10.22.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |

### 特征标与表示的分解

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 特征标的定义；单位元处的值、共轭不变性及对偶特征标与复共轭的关系 | [2026.10.22.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.22.pdf) |
| 特征标基本性质的续证；类函数；直和与张量积的特征标公式 | [2026.10.29.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |
| 类函数空间上的 Hermitian 内积；Schur 正交关系及平均化证明 | [2026.10.29.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |
| 用特征标内积计算不可约表示的重数；同特征标当且仅当表示同构；不可约性判别 | [2026.10.29.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |
| 正则表示的特征标与分解：不可约表示的重数等于维数；群阶等于不可约表示维数的平方和 | [2026.10.29.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |
| 不可约特征标构成类函数空间的标准正交基及证明；不可约表示同构类数等于共轭类数 | [2026.10.29.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |
| 不可约表示维数整除群阶的证明：共轭类和、代数整数及 Cayley–Hamilton 定理 | [2026.10.29.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.10.29.pdf) |

### 环、整环与分式域

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 含幺环、除环与域的定义；整数环、模 n 剩余类环、Z[1/N]、多项式环与矩阵环 | [2026.11.5.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| Hamilton 四元数：共轭、范数与逆元；非交换除环的例子 | [2026.11.5.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 群环 R[G] 的定义与乘法；无限循环群的群环与 Laurent 多项式环 | [2026.11.5.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 环同态与同构（保持单位元）；自然投影与多项式求值同态 | [2026.11.5.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 左右零因子、单位与单位群、整环及消去律；Z/nZ 中的单位与零因子；整环上的多项式环 | [2026.11.5.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 有限整环为域的证明：非零元素的乘法映射单射，有限性推出满射 | [2026.11.5.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 分式域 Frac(R) 的构造；Frac(Z)=Q 与有理函数域 F(x) | [2026.11.5.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |

### 理想、商环与同构定理

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 左理想、右理想与双边理想；吸收性；理想与含幺子环的区别 | [2026.11.5.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 商环 R/I 的构造、加法与乘法、良定义及自然投影的核 | [2026.11.5.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 第一同构定理：核为双边理想、像为子环及 R/ker φ≅im φ；理想的逆像 | [2026.11.5.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 第三同构定理；理想对应定理：包含 I 的左／右／双边理想与 R/I 中相应理想的对应（陈述） | [2026.11.5.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 交换环中的生成理想；整数环中的 (4,6)=(2) 与自然投影的核 (n) | [2026.11.5.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 求值同态的核 (x−a) 及 R[x]/(x−a)≅R | [2026.11.5.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 群环的增广映射与增广理想；直积环中的理想例子 | [2026.11.5.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 理想的和、交与积；积由有限和构成；生成元公式及 IJ⊆I∩J⊆I+J | [2026.11.5.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 第二同构定理：(S+I)/I≅S/(S∩I)（陈述） | [2026.11.5.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |
| 将商环理解为施加关系；F[x,y]/(x−y², y−x³) 中的计算例子 | [2026.11.5.pdf，p. 5–6](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.5.pdf) |

### 中国剩余定理、极大理想与素理想

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 互素（共极大）理想的定义：I+J=R；整数环中的 Bézout 等式例子 | [2026.11.12.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 交换环的中国剩余定理及证明：自然映射的核、两两互素时的满射性、理想的交等于积及商环直积分解 | [2026.11.12.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 偏序、链与极大元；Zorn 引理及其与选择公理的等价性（陈述） | [2026.11.12.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 极大双边理想的定义；每个真双边理想包含于某个极大理想的 Zorn 引理证明 | [2026.11.12.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 交换环中极大理想的商环刻画：R/m 为域及证明；非交换情形的矩阵环反例 | [2026.11.12.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 极大理想的例子：Z 中的 (p)、Z[x] 中的 (p) 与 (p,x)、R[x] 中的 (x²+1)、复群环的增广理想 | [2026.11.12.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 素理想的定义及整数环例子；R/p 为整环的等价刻画及证明；极大理想必为素理想 | [2026.11.12.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 素理想回避引理及归纳证明：理想包含于有限个素理想的并，则包含于其中一个 | [2026.11.12.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 素理想包含有限个理想的交，则包含其中一个理想及证明 | [2026.11.12.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 交换环同态下素理想的逆像仍为素理想：通过商环嵌入证明 | [2026.11.12.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |

### 素谱与 Zariski 拓扑

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 素谱 Spec(R)；闭集 V(I) 与开集 D(I) 的定义 | [2026.11.12.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| Zariski 拓扑的闭集公理及证明：V(0)、V(R)、任意交对应理想之和、有限并对应理想之交 | [2026.11.12.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |
| 环同态 R→S 通过素理想逆像诱导连续映射 Spec(S)→Spec(R)（陈述） | [2026.11.12.pdf，p. 5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.12.pdf) |

### 主理想整环、唯一分解与整闭性

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 主理想整环（PID）的定义与例子；Z[√−5] 中非主理想 (2,1+√−5) 的例子 | [2026.11.16.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| PID 中每个非零素理想都是极大理想及证明 | [2026.11.16.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 二次整数环的介绍；共轭与范数、范数的乘法性；单位当且仅当范数为 ±1 及证明；Pell 方程的提及 | [2026.11.16.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 欧几里得整环的定义与带余除法；域、整数环、多项式环、高斯整数环及 Eisenstein 整数环的例子 | [2026.11.16.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 欧几里得整环必为 PID 的证明：取非零理想中范数最小的元素，利用带余除法 | [2026.11.16.pdf，p. 2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 整除、素元、不可约元与相伴的定义；整环中素元必不可约、PID 中两者等价及证明 | [2026.11.16.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| Z[√−5] 中 3 不可约但不为素元；6 的两种分解与唯一分解失败的例子 | [2026.11.16.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 唯一分解整环（UFD）的定义；分解在相伴与排列意义下唯一；UFD 中素元与不可约元等价及证明 | [2026.11.16.pdf，p. 3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| UFD 中最大公因子的定义与存在性：对不可约因子的指数取最小值；最小公倍数与 GCD 整环的提及 | [2026.11.16.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| PID⇒UFD 的证明：利用递增主理想链证明分解存在，利用素元性质证明唯一性 | [2026.11.16.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| ED⇒PID⇒UFD 的关系及逆命题的反例；UFD 上多项式环仍为 UFD（仅陈述） | [2026.11.16.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| 整闭整环的定义：分式域中满足首一多项式的元素；Z[√−3] 不是整闭整环的例子 | [2026.11.16.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |
| UFD 为整闭整环的证明：将分式约至互素并由首一方程推出分母为单位；各类整环关系总结 | [2026.11.16.pdf，p. 4–5](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.16.pdf) |

### 高斯整数与多项式的唯一分解

| 知识点／证明／例题 | 文件与页码 |
| --- | --- |
| 高斯整数的范数与单位；由素理想与整数环的交证明高斯素元的范数为 p 或 p² | [2026.11.19.pdf，p. 1](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| 费马两平方和定理与高斯素元分类；按 2、4k+1 型及 4k+3 型素数讨论分解 | [2026.11.19.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| 引用有限域乘法群的循环性，在 p≡1 (mod 4) 时构造 −1 的模 p 平方根 | [2026.11.19.pdf，p. 1–2](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| Gauss 引理：将分式域上的正次数因子分解移回 R[x]；本原多项式乘积仍本原 | [2026.11.19.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| R[x] 的不可约元分类；利用本原部分与分式域上的分解证明 R 为 UFD 当且仅当 R[x] 为 UFD | [2026.11.19.pdf，p. 2–3](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| 域上二、三次多项式的无根判别；UFD 上的有理根判别及证明 | [2026.11.19.pdf，p. 3–4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| Eisenstein 判别法及证明；平移变量证明素数阶分圆多项式不可约 | [2026.11.19.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
| 域上非常数多项式不可约的商域判别；用中国剩余定理按不可约因子的幂分解商环 | [2026.11.19.pdf，p. 4](https://github.com/PhotonYan/DiscreteCourse2026/blob/main/contribution/zhengzhuo/algebra/2026.11.19.pdf) |
