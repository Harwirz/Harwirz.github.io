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

![a](real.jpg "立刻奔赴意大利战局。革命还有一切，并不都像神话中那样浪漫顺遂，就跟学习分析一样的。你看吧，第一执政也会感到疲惫！！！")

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

**引理 5.1（调和函数的平均值性质）.** 设 $\Omega \subset \mathbb{R}^2$ 为开集，$v \in C^2(\Omega)$ 在 $\Omega$ 内调和（即 $\Delta v = \partial_{xx} v + \partial_{yy} v = 0$）。若闭圆盘 $\overline{D}(z_0, R) = \{z \in \mathbb{R}^2 : |z - z_0| \le R\} \subset \Omega$（$R > 0$），则 $v$ 在圆心处的值等于它在圆周与圆盘上的平均值：

$$
v(z_0) = \frac{1}{2\pi}\int_0^{2\pi} v(z_0 + R e^{i\phi})\,\mathrm{d}\phi = \frac{1}{\pi R^2}\iint_{D(z_0, R)} v(x, y)\,\mathrm{d}x\,\mathrm{d}y.
$$

**证明.** 对 $r \in (0, R]$，记 $w(r, \phi) = v(z_0 + r e^{i\phi})$，定义圆周平均函数

$$
\Phi(r) = \frac{1}{2\pi}\int_0^{2\pi} w(r, \phi)\,\mathrm{d}\phi.
$$

因为 $v \in C^2(\Omega)$ 且闭圆盘 $\overline{D}(z_0, R) \subset \Omega$，在 $(0, R] \times [0, 2\pi]$ 上二阶偏导连续有界，可在积分号下对 $r$ 求导。将极坐标下的拉普拉斯方程

$$
\Delta v = \partial_{rr} w + \frac{1}{r}\partial_r w + \frac{1}{r^2}\partial_{\phi\phi} w = \frac{1}{r}\partial_r(r\,\partial_r w) + \frac{1}{r^2}\partial_{\phi\phi} w = 0
$$

两边乘以 $r$ 后关于 $\phi \in [0, 2\pi]$ 积分，得

$$
\frac{\mathrm{d}}{\mathrm{d}r}\big(r\Phi'(r)\big) = \frac{1}{2\pi}\int_0^{2\pi} \partial_r(r\,\partial_r w)\,\mathrm{d}\phi = -\frac{1}{2\pi r}\int_0^{2\pi} \partial_{\phi\phi} w(r, \phi)\,\mathrm{d}\phi = -\frac{1}{2\pi r}\Big[\partial_\phi w(r, \phi)\Big]_0^{2\pi} = 0,
$$

其中最后一个等号来自 $\partial_\phi w$ 关于 $\phi$ 以 $2\pi$ 为周期。因此存在常数 $C$ 使 $r\Phi'(r) \equiv C$ 对所有 $r \in (0, R]$ 成立。

另一方面，在紧圆盘 $\overline{D}(z_0, R)$ 上 $|\nabla v| \le M$，故 $|\partial_r w(r, \phi)| = |\nabla v(z_0 + r e^{i\phi}) \cdot (\cos\phi, \sin\phi)| \le M$，从而 $|\Phi'(r)| \le M$ 一致有界。令 $r \downarrow 0$ 即得 $|C| = \lim_{r \downarrow 0} |r\Phi'(r)| = 0$，于是 $\Phi'(r) \equiv 0$，$\Phi(r)$ 在 $(0, R]$ 上恒为常数。再由 $v$ 在 $z_0$ 处的连续性，$\lim_{r \downarrow 0} \Phi(r) = v(z_0)$，故对所有 $r \in (0, R]$ 均有 $\Phi(r) = v(z_0)$。

取 $r = R$ 即得圆周平均值公式。将 $2\pi r\Phi(r) = 2\pi r v(z_0)$ 对 $r \in [0, R]$ 积分，立刻得到圆盘面积平均值公式：

$$
\iint_{D(z_0, R)} v(x, y)\,\mathrm{d}x\,\mathrm{d}y = \int_0^R \left(\int_0^{2\pi} v(z_0 + r e^{i\phi})\,\mathrm{d}\phi\right) r\,\mathrm{d}r = \int_0^R 2\pi r v(z_0)\,\mathrm{d}r = \pi R^2 v(z_0).
$$

$\square$

**引理 5.2（调和函数的最大值原理）.** 设 $\Omega \subset \mathbb{R}^2$ 为连通开集，$v \in C^2(\Omega)$ 为实值调和函数。

1. **强最大值原理**：若 $v$ 在某个内点 $z_0 \in \Omega$ 达到全局最大值 $M = \sup_\Omega v$，则 $v \equiv M$ 在整个 $\Omega$ 上恒为常数。
2. **弱最大值原理**：进一步设 $\Omega$ 有界且 $v \in C(\overline{\Omega})$，则 $v$ 在闭区域 $\overline{\Omega}$ 上的最大值必在边界 $\partial\Omega$ 上取得：

   $$
   \max_{z \in \overline{\Omega}} v(z) = \max_{z \in \partial\Omega} v(z).
   $$

   将结论用于 $-v$，同样得到最小值也在边界 $\partial\Omega$ 上取得。

**证明.** (1) 记 $E = \{z \in \Omega : v(z) = M\}$。依假设 $z_0 \in E$，故 $E$ 非空。由于 $v$ 在 $\Omega$ 上连续，单点集 $\{M\}$ 为闭集，所以 $E = v^{-1}(\{M\})$ 在 $\Omega$ 中相对闭。

下证 $E$ 是开集。任取 $z_1 \in E$，因 $\Omega$ 开，存在 $R > 0$ 使闭圆盘 $\overline{D}(z_1, R) \subset \Omega$。在 $D(z_1, R)$ 上恒有 $M - v(z) \ge 0$；由引理 5.1 的圆盘面积平均值公式，

$$
\frac{1}{\pi R^2}\iint_{D(z_1, R)} \big(M - v(x, y)\big)\,\mathrm{d}x\,\mathrm{d}y = M - v(z_1) = 0.
$$

因为被积函数 $M - v$ 在 $D(z_1, R)$ 上连续且非负，积分为零迫使 $M - v \equiv 0$ 在 $D(z_1, R)$ 上处处成立（若在某点严格为正，由连续性必在其某个小邻域内有正下界，从而积分严格为正，矛盾）。因此 $D(z_1, R) \subset E$，$E$ 为开集。由 $\Omega$ 的连通性，非空且既开又相对闭的 $E$ 只能等于 $\Omega$，即 $v \equiv M$。

(2) 若 $\Omega$ 有界且 $v \in C(\overline{\Omega})$，由紧性 $v$ 在 $\overline{\Omega}$ 上必于某点 $z_* \in \overline{\Omega}$ 取到最大值 $M$。若 $z_* \in \partial\Omega$，结论已成立；若 $z_* \in \Omega$，由 (1) 知 $v \equiv M$ 于 $\Omega$，再由 $v$ 在 $\overline{\Omega}$ 上的连续性得 $v \equiv M$ 于 $\overline{\Omega}$，边界 $\partial\Omega$ 上同样取到最大值 $M$。$\square$

---

## 主动练习

1. 对 $f(x) = \cos 4\pi x$ 求调和延拓，并用笛卡尔坐标 $z = X + iY$ 写成多项式。
2. 证明 $P_r * P_s = P_{rs}$，并解释两次向内平滑为何等于一次更强的平滑。
3. 不计算级数，说明第 4 讲方波的 Abel 平均为何永远位于 $[-1, 1]$，并求在跳跃点 $0$ 处的值。

### 参考解答

1. 它是频率 $\pm 2$，故 $u = r^2\cos 2\theta = \operatorname{Re} z^2 = X^2 - Y^2$。二阶偏导分别为 $2$ 与 $-2$，相加为 $0$。
2. 卷积定理给出 $\widehat{P_r * P_s}(n) = r^{|n|}s^{|n|} = (rs)^{|n|}$，和 $P_{rs}$ 相同。二者连续，系数唯一性使它们处处相等。每次操作对频率乘一个衰减因子，相乘后衰减更强。
3. 非负、总质量 $1$ 的核保持值域。方波奇对称，而 $P_r$ 偶对称，所以在 $0$ 处卷积为 $0$。这里既无超出平台的过冲，也不会强行保留任意指定的单点边界值。
