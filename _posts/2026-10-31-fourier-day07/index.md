---
layout: post
title: "傅里叶分析笔记（Tag 07）：Abel 求和与圆盘 Poisson 核"
date: 2026-10-31 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

把边界信号送进圆盘，级数立即变得光滑。本讲回答三个问题：为何让第 n 个频率乘上 r 的 |n| 次幂？它怎样同时解释一种求和法和一个调和边值问题？普通、Cesàro、Abel 三种重建方法如何相连？
<!--more-->

![a](cover.jpg "军团在埃及卧沙，第一执政直接回巴黎政变了。执政：苏沃洛夫打通意大利了，看来我必须出山。至于埃及的弟兄，しょうがないわ～")

## 1 指数柔化与核的闭式

对 $0 < r < 1$，定义

$$
A_r f(x) = \sum_{n \in \mathbb{Z}} r^{|n|}\widehat{f}(n)e^{2\pi i n x}.
$$

若 $f \in L^1(\mathbb{T})$，系数有界，因此级数绝对且一致收敛。相应的核为

$$
\begin{aligned}
P_r(x) &= 1 + \sum_{n \ge 1} r^n(e^{2\pi i n x} + e^{-2\pi i n x}) \\
&= 1 + \frac{r e^{2\pi i x}}{1 - r e^{2\pi i x}} + \frac{r e^{-2\pi i x}}{1 - r e^{-2\pi i x}} \\
&= \frac{1 - r^2}{1 - 2r\cos 2\pi x + r^2}.
\end{aligned}
$$

分母为 $|1 - r e^{2\pi i x}|^2 > 0$，所以 $P_r \ge 0$。一致收敛允许逐项积分，故 $\int_{\mathbb{T}} P_r = 1$；同样可逐项交换积分得到 $A_r f = f * P_r$。

## 2 边界回归是又一次近似恒等

分母还可写成 $(1 - r)^2 + 4r\sin^2 \pi x$。固定 $\delta > 0$，当 $r \ge 1/2$、$\delta \le |x| \le 1/2$ 时

$$
0 \le P_r(x) \le \frac{1 - r^2}{2\sin^2 \pi\delta} \to 0.
$$

结合非负性、积分为 $1$，$P_r$ 在 $r \uparrow 1$ 时构成近似恒等。第 3 讲立刻给出

$$
A_r f \to f \quad \begin{cases} \text{一致}, & f \in C(\mathbb{T}), \\ \text{于 } L^p, & f \in L^p(\mathbb{T}),\ 1 \le p < \infty. \end{cases}
$$

若 $f$ 在一点连续但别处仅可积，也有该点回归。证明仍是近远分割：近处用该点连续性；远处不再使用 $\|f\|_\infty$，而用远处 $\sup P_r \to 0$ 乘 $\|f\|_1 + |f(x)|$。在 $r$ 有限时，$A_r f$ 是经过低通滤波的光滑函数，接近边界时才恢复原信号的细节。

## 3 圆盘上的 Dirichlet 问题

为避免角度混乱，令 $\theta = 2\pi x$，把圆盘内点写成 $z = r e^{i\theta}$。设边界数据 $f \in C(\mathbb{T})$，定义

$$
u(r e^{i\theta}) = A_r f(\theta/(2\pi)), \qquad u(0) = \widehat{f}(0).
$$

**定理 3.1.** $u$ 在单位圆盘内调和，在闭圆盘上连续，且边界值为 $f$。这是具有该连续边界值的唯一连续闭圆盘调和解（复值时实部、虚部分别调和）。

**证明.** 对 $n \ge 0$，$r^n e^{i n\theta} = z^n$；对 $n < 0$，$r^{|n|} e^{i n\theta} = \bar{z}^{|n|}$。它们都是调和多项式。在任意紧子圆盘 $r \le \rho < 1$ 内，$k$ 阶笛卡尔导数的级数由常数乘 $\sum_{n \ge k} n!\,\rho^{n-k}/(n - k)!$ 控制，该数列可求和；$n < k$ 的多项式对应导数为零。因此可逐项求二阶导数，得到 $\Delta u = 0$，包括原点处。使用笛卡尔导数也避免了极坐标在原点的坐标奇性。

由一致边界回归 $\sup_x |A_r f(x) - f(x)| \to 0$，以及 $f$ 的一致连续性，当 $r \uparrow 1$ 且角度也趋向某一边界角时，$u$ 趋向对应的 $f$ 值。因此闭圆盘连续。

若 $v$ 是另一解，$w = u - v$ 为零边界调和函数。对实值 $w$，将第 5 节的弱最大值原理（引理 5.2）分别用于 $w$ 与 $-w$，得 $w \le 0$ 和 $w \ge 0$，故 $w \equiv 0$。复值时对实、虚部使用同一论证。$\square$

对一个边界模态 $e_n$，解就是 $r^{|n|} e_n$。高频随向内移动衰减得更快，这解释了调和延拓的平滑作用。卷积与偏微分方程其实在描述同一个频率乘子。

## 4 Abel 求和与普通求和的关系

在固定 $x$，记 $S_N = S_N f(x)$。绝对收敛与 $|S_N| \le (2N + 1)\|f\|_1$ 允许重新排列求和，得到

$$
A_r f(x) = (1 - r)\sum_{N=0}^\infty r^N S_N. \tag{07.1}
$$

因为频率 $n$ 在所有 $N \ge |n|$ 中出现，它的权重为 $(1 - r)\sum_{N \ge |n|} r^N = r^{|n|}$。

如果 $S_N \to L$，给定 $\varepsilon > 0$，取 $M$ 使 $N \ge M$ 时 $|S_N - L| < \varepsilon$。式 (07.1) 的误差在尾部不超过 $\varepsilon(1 - r)\sum_{N \ge M} r^N \le \varepsilon$，有限头部则因前因子 $1 - r$ 趋零。因此 $A_r f(x) \to L$。普通收敛必蕴含 Abel 收敛，但反向不能由此论证；求和法可以为原本不收敛的级数赋予稳定极限。

## 5* 调和函数的性质补充

之前第 3 节证明 Dirichlet 问题唯一性时缺的课，现在得补上。这两个性质长的不得了，只能说不得不学调和分析了。

**定理 5.1.** 平均值性质： $(0\lt r\leq R)$ 圆周 $\partial Br: A(r)=\frac{1}{2\pi}\int_0^{2\pi}u(r,\theta)d\theta$。

**证明.**

$$
A'(r)=\frac{1}{2\pi}\int_0^{2\pi} \frac{\partial u}{\partial r}d\theta
=\frac{1}{2\pi r}\int_0^{2\pi} \nabla u\cdot \hat{n} ds \xlongequal[\hat{n}\text{是径向单位向量}]{Gauss} \frac{1}{2\pi r}\int_0^{2\pi} \Delta u dxdy = 0
$$

故， $lim_{r\to 0}A(r) = Const = \frac{1}{2\pi}\int_0^{2\pi} u(0)d\theta = u(0)$ 。由此证毕。$\square$

**定理 5.2.** 最大值定理： 最值在区域 $\Omega$ 的边界 $\partial \Omega$上取到

**证明.** 反证法，先假设在内部 $x_0$ 取到最(大)值M，则 $A=\{ x\in \Omega | u(x) = M\}$，由于函数连续，该集合是相对闭集。利用平均值定理，任意内部点可以找到一个半径 $r$ 的小圆盘不超出区域 

$$
M = u(x_0) = \frac{1}{2\pi r}\int_0^{2\pi} u(x)dx \leq max\{u(x) | \text{小圆盘上所有点}\}
$$

所以圆盘上所有点都一定取到 $M$ 的定值， 故最大值集合也是相对开集，如果不是空集，那就是整个区域都取 $M$ ，由此强最大值证毕。如果函数连续地发展到边界上， $\bar{\Omega}$ 是紧集，由连续可知能取到最大值。结合强最大值，显然所有最值都在边界上取到。对于极小值，只需要取负号然后运用最大值定理即可。$\square$

---

## 主动练习

1. 对 $f(x) = \cos 4\pi x$ 求调和延拓，并用笛卡尔坐标 $z = X + iY$ 写成多项式。
2. 证明 $P_r * P_s = P_{rs}$，并解释两次向内平滑为何等于一次更强的平滑。
3. 不计算级数，说明第 4 讲方波的 Abel 平均为何永远位于 $[-1, 1]$，并求在跳跃点 $0$ 处的值。

### 参考解答

1. 它是频率 $\pm 2$，故 $u = r^2\cos 2\theta = \operatorname{Re} z^2 = X^2 - Y^2$。二阶偏导分别为 $2$ 与 $-2$，相加为 $0$。
2. 卷积定理给出 $\widehat{P_r * P_s}(n) = r^{|n|}s^{|n|} = (rs)^{|n|}$，和 $P_{rs}$ 相同。二者连续，系数唯一性使它们处处相等。每次操作对频率乘一个衰减因子，相乘后衰减更强。
3. 非负、总质量 $1$ 的核保持值域。方波奇对称，而 $P_r$ 偶对称，所以在 $0$ 处卷积为 $0$。这里既无超出平台的过冲，也不会强行保留任意指定的单点边界值。
