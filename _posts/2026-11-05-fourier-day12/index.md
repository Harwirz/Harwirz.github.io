---
layout: post
title: "傅里叶分析笔记（Tag 12）：过滤一下回到变换前"
date: 2026-11-05 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

平移连续、Young 不等式与近似恒等。本讲证明 Lp 空间的平移连续性与 L1*Lp 卷积估计，建立一般近似恒等定理，并清楚区别范数、逐点和一致收敛。
<!--more-->

![a](cover.jpg "飞夺Arcole大桥！法国革命军气势如虹，是第一次意大利战役的高光。")

## 1 先平移一点点

记 $\tau_y f(x) = f(x - y)$。换元给出 $\|\tau_y f\|_p = \|f\|_p$，其中 $1 \le p \le \infty$。但保持范数不等于平移后接近原函数；后者需要证明。

**命题 1.1（平移在 $L^p$ 中连续）.** 若 $1 \le p < \infty$ 且 $f \in L^p(\mathbb{R})$，则

$$
\|\tau_y f - f\|_p \longrightarrow 0 \qquad (y \to 0).
$$

**证明.** 先设 $h \in C_c(\mathbb{R})$。当 $|y| \le 1$ 时，$h(x - y) - h(x)$ 有共同的有界支撑，并被 $2\|h\|_\infty$ 控制；连续性和支配收敛给出其 $p$ 次方积分趋零。

$C_c$ 在 $L^p$ 中稠密。证明与 Tag 11 一致：截去空间及函数值的尾部，用简单函数逼近，用有限区间逼近各可测集合，再用窄斜坡消除跳跃。对有界支撑的有界函数，坏集合的测度趋零同时控制任意固定有限 $p$ 的误差。

取 $\|f - h\|_p < \varepsilon$。利用平移的等距性，

$$
\|\tau_y f - f\|_p \le 2\varepsilon + \|\tau_y h - h\|_p.
$$

先令 $y \to 0$，再令 $\varepsilon \downarrow 0$，得到结论。$\square$

$p = \infty$ 必须排除。对于 $f = \mathbf{1}_{[0, 1]}$，每个足够小的非零 $y$ 都产生一个正测度区间，使两个函数的差等于 $1$ 或 $-1$，所以 $\|\tau_y f - f\|_\infty = 1$。相反，有界一致连续函数的平移在上确界范数中连续。

## 2 先确保卷积存在，再估计它

**定理 2.1（Young 不等式的 $L^1 * L^p$ 情形）.** 若 $g \in L^1(\mathbb{R})$，$f \in L^p(\mathbb{R})$，$1 \le p \le \infty$，则 $g * f$ 几乎处处绝对收敛，属于 $L^p$，并满足

$$
\|g * f\|_p \le \|g\|_1 \|f\|_p.
$$

**证明.** 若 $\|g\|_1 = 0$，结论显然。否则令 $M = \|g\|_1 > 0$。当 $1 \le p < \infty$，Tonelli 给出

$$
\iint |g(y)|\,|f(x - y)|^p\,\mathrm{d}y\,\mathrm{d}x = M\|f\|_p^p < \infty.
$$

因此对于几乎所有 $x$，内积分有限。在概率测度 $|g(y)|\,\mathrm{d}y/M$ 上应用 Hölder（$p = 1$ 时无需此步），可得卷积的绝对收敛，并由 Jensen 或 Hölder 得到

$$
|g * f(x)|^p \le M^{p - 1}\int |g(y)|\,|f(x - y)|^p\,\mathrm{d}y.
$$

对 $x$ 积分便得 $\|g * f\|_p^p \le M^p \|f\|_p^p$。

当 $p = \infty$，有 $|f(z)| \le \|f\|_\infty$ 对几乎所有 $z$ 成立。对任意固定 $x$，平移后的例外集合仍为零测集，故

$$
\int |g(y)f(x - y)|\,\mathrm{d}y \le M\|f\|_\infty.
$$

选取处处有界的代表可使这一式对每个 $x$ 成立；作为等价类的结论则是所需的本质上确界估计。$\square$

这里的卷积平均并不会放大 $L^p$ 范数，前提是核的 $L^1$ 范数不超过 $1$。若核变号，积分为 $1$ 并不自动意味着 $L^1$ 范数也为 $1$；必须区分质量和绝对质量。另外，这个估计很绕，后面我发现用 Minkowski 不等式的积分形式就能直接估计，我在不等式那一个补充章节中会另外讲讲的。

## 3 近似恒等核的三个条件

**定义 3.1.** 一族 $K_\varepsilon \in L^1(\mathbb{R})$ 称为近似恒等核，如果

$$
\int K_\varepsilon = 1, \qquad \sup_{\varepsilon > 0} \|K_\varepsilon\|_1 = M < \infty,
$$

且对每个 $\delta > 0$，

$$
\int_{|y| \ge \delta} |K_\varepsilon(y)|\,\mathrm{d}y \longrightarrow 0 \qquad (\varepsilon \downarrow 0).
$$

核可以变号或取复值；第三条要求绝对质量集中到原点。

若 $K \in L^1$ 且 $\int K = 1$，则 $K_\varepsilon(y) = \varepsilon^{-1} K(y/\varepsilon)$ 是标准例子。换元给出其绝对质量恒为 $\|K\|_1$，尾部积分等于 $\int_{|u| \ge \delta/\varepsilon} |K(u)|\,\mathrm{d}u \to 0$。高斯 $G_t$ 对应空间尺度 $\varepsilon = \sqrt{t}$；矩形平均核 $\mathbf{1}_{[-\varepsilon, \varepsilon]}/(2\varepsilon)$ 也是例子。

**定理 3.2（近似恒等的范数回归）.** 设 $K_\varepsilon$ 为上述核族。若 $1 \le p < \infty$ 且 $f \in L^p$，则

$$
\|K_\varepsilon * f - f\|_p \longrightarrow 0.
$$

若 $f$ 有界且一致连续，则也有 $\|K_\varepsilon * f - f\|_\infty \to 0$。

**证明.** 由质量为 $1$，误差可写成

$$
K_\varepsilon * f(x) - f(x) = \int K_\varepsilon(y)[f(x - y) - f(x)]\,\mathrm{d}y.
$$

对有限 $p$，按 Young 证明中的同一 Hölder 估计并用 Tonelli，

$$
\|K_\varepsilon * f - f\|_p^p \le M^{p - 1}\int |K_\varepsilon(y)|\,\|\tau_y f - f\|_p^p\,\mathrm{d}y.
$$

给定 $\eta > 0$，由平移连续性取 $\delta > 0$，使 $|y| < \delta$ 时 $\|\tau_y f - f\|_p^p < \eta$；近处积分不超过 $M\eta$。远处则用 $\|\tau_y f - f\|_p \le 2\|f\|_p$，所得上界为

$$
(2\|f\|_p)^p \int_{|y| \ge \delta} |K_\varepsilon(y)|\,\mathrm{d}y \longrightarrow 0.
$$

先令 $\varepsilon \downarrow 0$ 再令 $\eta \downarrow 0$ 即可。

对于有界一致连续的 $f$，直接估计

$$
\|K_\varepsilon * f - f\|_\infty \le \int |K_\varepsilon(y)|\,\|\tau_y f - f\|_\infty\,\mathrm{d}y,
$$

再作相同的近远分割。此处平移误差在近处一致小，而远处由 $2\|f\|_\infty$ 控制。$\square$

## 4 范数结论不应被偷偷换成点态结论

对有界函数，若它在某个 $x$ 连续，上述近远分割还能证明 $K_\varepsilon * f(x) \to f(x)$：近处用该点连续性，远处用全局有界性。对可能无界的 $L^p$ 函数，仅凭今天的核族条件不能直接复用这个远处估计；高斯在 Tag 10 的额外点态衰减则允许更精细的估计。任意 $L^p$ 函数的几乎处处平均回归，将在将来的某天经由微分定理讨论。

三个简单例子可帮助识别逻辑边界：

1. $f_n = \mathbf{1}_{[n, n+1]}$ 在每个固定点趋零，但所有有限 $p$ 下 $\|f_n\|_p = 1$。质量只是向远处逃走。
2. 将 $[0, 1)$ 在第 $m$ 轮分成 $2^m$ 个半开区间，依次列出各区间的示性函数，再进入下一轮。该序列的 $L^p$ 范数是 $2^{-m/p} \to 0$；但每个 $x \in [0, 1)$ 在每轮有一次值为 $1$、其余多数次为 $0$，所以逐点不收敛。
3. 固定有限 $p$，$f_n = n^{-1/p}\mathbf{1}_{[0, n]}$ 一致趋零，但 $\|f_n\|_p = 1$。在无限测度空间，一致误差小并不控制误差占据的区域有多大。

范数收敛确实允许抽出几乎处处收敛的子列；它不保证整个序列逐点收敛。这与前两讲在反演和延拓证明中提取子列的做法完全一致。

## 5 从核的形状选择适合的逼近

近似恒等定理故意没有指定核必须是高斯。它只要求归一化、绝对质量有界及尾部集中，因此矩形核、光滑紧支撑核和许多变号核都在同一框架中。不同形状解决不同的附加需求：矩形核给出最直观的局部平均，高斯核具有显式变换和半群性质，光滑紧支撑核则能在平滑的同时限制依赖的空间范围。今天的范数回归由共同条件保证，额外功能来自各自的具体结构。

例如，取 $\rho \in C_c^\infty(\mathbb{R})$，满足 $\rho \ge 0$、$\operatorname{supp} \rho \subset [-1, 1]$、$\int \rho = 1$，并令 $\rho_\varepsilon(y) = \varepsilon^{-1}\rho(y/\varepsilon)$。这样的函数可以由

$$
\rho(x) = c\begin{cases} \exp\big(-1/(1 - x^2)\big), & |x| < 1, \\ 0, & |x| \ge 1 \end{cases}
$$

构造，常数 $c > 0$ 使积分为 $1$。指数在边界比任何幂都快地趋零，因此每阶导数也趋零，延拓后确实光滑。

若 $f \in L^p$，$p < \infty$，则 $f * \rho_\varepsilon \to f$ 于 $L^p$。对固定正 $\varepsilon$，求导可以放到核上：

$$
\frac{\mathrm{d}^k}{\mathrm{d}x^k}(f * \rho_\varepsilon) = f * \rho_\varepsilon^{(k)}.
$$

为什么局部求导合法？在 $x$ 的一个紧邻域内，积分只涉及 $y$ 的某个固定紧区间；$L^p$ 函数在有限测度区间上由 Hölder 属于 $L^1$。核导数有界，差商因而受到局部可积函数控制，可以使用支配收敛。于是我们同时得到光滑性和范数逼近。这是用光滑函数逼近粗糙函数的一般机制。

若 $f$ 在有界区间外为零，卷积的支撑只会向两侧扩展 $\varepsilon$，所以输出还在 $C_c^\infty$ 中。先截断一般 $L^p$ 函数再用此核，就能重新证明 $C_c^\infty$ 在有限 $p$ 空间中的稠密性。注意逻辑顺序：今天的平移连续先用 $C_c$ 稠密证明，之后才得到光滑逼近，因此没有拿待证明的结论反过来证明自己。

一个变号例子是 $K_\varepsilon = 2\rho_\varepsilon - \rho_{2\varepsilon}$。它的积分为 $1$，绝对质量不超过 $3$，支撑在 $[-2\varepsilon, 2\varepsilon]$，所以仍然给出 $L^p$ 回归。尽管如此，输出不必介于输入的最大值和最小值之间，因为负权会造成过冲。这说明近似恒等与正权平均不是同一个概念。

## 6 极限顺序是证明的一部分

主证明里有两个尺度：$\delta$ 决定函数在多小的平移下足够接近自身，$\varepsilon$ 决定核是否已把质量集中到这个尺度内。正确顺序是先按目标误差选择 $\delta$，再让 $\varepsilon$ 足够小。若把 $\delta$ 随意设成 $\varepsilon$，尾部条件只保证固定 $\delta$ 的极限，并不能立即推出所需结论。

同样，逼近可以对每个固定 $f$ 成立，而不存在对所有单位范数函数统一的小误差。以矩形核为例，频率越来越高的振荡会在同一窗口内互相抵消；核再窄，也总有比它变化更快的函数。平移连续中的“小到什么程度”通常依赖 $f$，所以定理应读成强收敛，而不是毫无附加条件的统一算子误差估计。后面热半群的低频例子将再次显示这种区别。

> **停下来想一想：为什么绝对值不可省**
>
> 若只知道 $\int K_\varepsilon = 1$ 且 $\int_{|y| \ge \delta} K_\varepsilon(y)\,\mathrm{d}y \to 0$，证明中的哪一步可能失效？
>
> **参考解答：** 正负或复相位抵消可以使有符号尾部很小，但误差的绝对值需要由 $|K_\varepsilon|$ 控制。有符号质量并不能控制对任意函数加权后的尾部；同样，若总绝对质量无界，近处虽然平移误差小，也可能被大幅放大。因此两个绝对值条件都有实际作用。

---

## 主动练习

### 练习 1：跳跃为什么妨碍一致收敛

令 $f = \mathbf{1}_{[0, 1]}$，$A_\varepsilon f(x) = (2\varepsilon)^{-1}\int_{x - \varepsilon}^{x + \varepsilon} f(y)\,\mathrm{d}y$。证明对每个有限 $p$，$A_\varepsilon f \to f$ 于 $L^p$，却不在 $L^\infty$ 中收敛。

**参考解答：**

有限 $p$ 结论由矩形近似恒等定理直接得到。当 $0 < \varepsilon < 1/2$ 且 $0 < x < \varepsilon$，有 $A_\varepsilon f(x) = (x + \varepsilon)/(2\varepsilon)$，故与 $f(x) = 1$ 的差为 $(\varepsilon - x)/(2\varepsilon)$。该差在正测度的小区间上任意接近 $1/2$，所以本质上确界误差至少 $1/2$，不能趋零。单独在端点选择别的函数值不会改变这个结论。

### 练习 2：卷积的误差传播

若 $f_n \to f$ 于 $L^2$，$g_n \to g$ 于 $L^1$，证明 $g_n * f_n \to g * f$ 于 $L^2$。需要额外假定 $\sup_n \|g_n\|_1 < \infty$ 吗？

**参考解答：**

分解差为 $g_n * (f_n - f) + (g_n - g) * f$。Young 不等式给出

$$
\|g_n * f_n - g * f\|_2 \le \|g_n\|_1 \|f_n - f\|_2 + \|g_n - g\|_1 \|f\|_2 \to 0.
$$

无需额外假定：$L^1$ 收敛本身蕴含范数序列有界，因为 $\|g_n\|_1 \le \|g\|_1 + \|g_n - g\|_1$。
