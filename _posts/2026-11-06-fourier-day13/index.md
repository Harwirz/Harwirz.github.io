---
layout: post
title: "傅里叶分析笔记（Tag 13）：位置与频率不能同时任意集中"
date: 2026-11-06 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

学过量子力学都知道海森堡不确定性。不过一般都是用算子理论证明的，今天就用波函数证明。并且解释为什么等号恰由平移、调制和缩放后的高斯取得，从复分析说明两端不可同时紧支撑，建议偷学 Phragmén–Lindelöf 定理。
<!--more-->

![a](cover.jpg "Rivoli战役，波拿巴将军：就是一群猪，也没有奥地利军队那么好抓。")

## 1 “集中”需要一个可计算的定义

设 $0 \neq f \in \mathcal{S}(\mathbb{R})$，记总能量 $E = \|f\|_2^2$。由 Plancherel，$E = \|\widehat{f}\|_2^2$，因而

$$
\frac{|f(x)|^2}{E}\,\mathrm{d}x, \qquad \frac{|\widehat{f}(\xi)|^2}{E}\,\mathrm{d}\xi
$$

都是概率测度。我们只借用概率的均值和方差来定义宽度，不需要把任意数学信号理解成随机对象。

定义位置中心和频率中心

$$
a = \frac{1}{E}\int x|f(x)|^2\,\mathrm{d}x, \qquad b = \frac{1}{E}\int \xi|\widehat{f}(\xi)|^2\,\mathrm{d}\xi,
$$

以及标准差

$$
\sigma_x^2 = \frac{1}{E}\int (x - a)^2|f(x)|^2\,\mathrm{d}x, \qquad \sigma_\xi^2 = \frac{1}{E}\int (\xi - b)^2|\widehat{f}(\xi)|^2\,\mathrm{d}\xi.
$$

Schwartz 条件保证所有积分有限。中心化很重要：将一个很窄的波包平移到很远处，不该让它的宽度突然变大。对任意实数 $c$，展开平方并用 $\int (x - a)|f|^2 = 0$，得到

$$
\frac{1}{E}\int (x - c)^2|f(x)|^2\,\mathrm{d}x = \sigma_x^2 + (a - c)^2.
$$

所以均值正是使二阶偏差最小的中心；频率侧同理。

## 2 核心估计只有两步，但每一步都要合法

**定理 2.1（Heisenberg 不确定性，未中心化形式）.** 对 $f \in \mathcal{S}(\mathbb{R})$，

$$
\|xf\|_2 \|\xi\widehat{f}\|_2 \ge \frac{1}{4\pi}\|f\|_2^2.
$$

**证明.** 因为 $x|f(x)|^2 \to 0$，在 $[-R, R]$ 上对它求导积分，再令 $R \to \infty$，得到

$$
\begin{aligned}
0 &= \int_{\mathbb{R}} (x|f(x)|^2)'\,\mathrm{d}x \\
&= \|f\|_2^2 + 2\operatorname{Re}\int xf'(x)\overline{f(x)}\,\mathrm{d}x.
\end{aligned}
$$

所有项都可积：$f$、$xf$、$f'$ 均快速下降；也可用 Cauchy–Schwarz 验证交叉项可积。因此

$$
\begin{aligned}
\frac{1}{2}\|f\|_2^2 &= -\operatorname{Re}\int f'(x)\overline{xf(x)}\,\mathrm{d}x \\
&\le \left|\int f'(x)\overline{xf(x)}\,\mathrm{d}x\right| \le \|f'\|_2 \|xf\|_2.
\end{aligned}
$$

微分规则与 Plancherel 给出

$$
\|f'\|_2 = \|2\pi i \xi \widehat{f}\|_2 = 2\pi\|\xi\widehat{f}\|_2.
$$

代入并除以 $2\pi$，便得到结论。$\square$

证明中唯一的 $2\pi$ 来自我们的频率约定。若改用角频率 $\omega = 2\pi\xi$，不等式会写成 $\sigma_x \sigma_\omega \ge 1/2$；两个常数表达的是同一事实，不能混用约定后比较。

## 3 先把波包移到原点，再谈最小宽度

**定理 3.1（中心化不等式与全部等号情形）.** 对任意非零 $f \in \mathcal{S}(\mathbb{R})$，

$$
\sigma_x \sigma_\xi \ge \frac{1}{4\pi}.
$$

等号成立当且仅当存在 $\alpha > 0$、$a, b \in \mathbb{R}$ 和 $C \in \mathbb{C} \setminus \{0\}$，使

$$
f(x) = C\exp\big(-\pi\alpha(x - a)^2\big)e^{2\pi i b x}.
$$

**证明.** 对给定中心 $a, b$，令

$$
g(x) = e^{-2\pi i b x} f(x + a).
$$

则 $\|g\|_2^2 = E$，其位置中心为零。由平移调制规则，

$$
\widehat{g}(\xi) = e^{2\pi i a(\xi + b)}\widehat{f}(\xi + b),
$$

因此其频率中心也为零，并有

$$
\|xg\|_2 = \sqrt{E}\,\sigma_x, \qquad \|\xi\widehat{g}\|_2 = \sqrt{E}\,\sigma_\xi.
$$

将未中心化定理用于 $g$，再除以 $E > 0$ 即得不等式。

现在追踪等号。对非零 $g$，$\|xg\|_2 > 0$：若它为零，$g$ 只能支撑在单点上，作为 $L^2$ 函数即为零，矛盾。证明中的两次不等式同时取等，要求

$$
g' = c\,xg \quad \text{几乎处处}, \qquad c \text{ 是负实数}.
$$

第一条是复 Hilbert 空间 Cauchy–Schwarz 的等号条件；第二条来自 $\int g'\overline{xg} = -E/2$ 必须为负实数。写 $c = -\lambda$，$\lambda > 0$。由于 $g$ 和 $g'$ 连续，几乎处处的微分关系实际处处成立。解方程

$$
\big(e^{\lambda x^2 / 2} g(x)\big)' = 0
$$

得到 $g(x) = C_0 e^{-\lambda x^2 / 2}$。令 $\alpha = \lambda/(2\pi)$，撤去平移调制，并把常相位吸收进 $C$，便得题述形式。

反过来，这些函数都在 $\mathcal{S}$ 中，中心化后满足 $g' = -2\pi\alpha x g$，使证明中的所有不等式取等。因此它们恰是全部等号函数。$\square$

## 4 直接算一次高斯宽度

对 $g(x) = e^{-\pi\alpha x^2}$，有 $\widehat{g}(\xi) = \alpha^{-1/2} e^{-\pi\xi^2/\alpha}$。由高斯积分的缩放，

$$
J(c) := \int e^{-\pi c x^2}\,\mathrm{d}x = c^{-1/2} \qquad (c > 0).
$$

在任意正参数紧区间内，导数被可积高斯乘多项式控制，因此可对 $c$ 求导，得到

$$
\int x^2 e^{-\pi c x^2}\,\mathrm{d}x = -\frac{1}{\pi}J'(c) = \frac{1}{2\pi} c^{-3/2}.
$$

用于 $|g|^2 = e^{-2\pi\alpha x^2}$，并除以 $\int |g|^2$，得

$$
\sigma_x^2 = \frac{1}{4\pi\alpha}, \qquad \sigma_\xi^2 = \frac{\alpha}{4\pi}, \qquad \sigma_x \sigma_\xi = \frac{1}{4\pi}.
$$

增大 $\alpha$ 会压窄空间宽度，同时按倒数关系扩展频率宽度。这不是某个画图的巧合，而是对任意 Schwartz 函数都成立的不等式的精确等号模型。

不确定性也不等于“位置和频率总有一个不能定义”。二者的分布和方差都可以同时明确定义；受约束的是两种集中程度的乘积。另一个不同问题是“支撑是否同时紧”，它需要下面的复分析论证，不能仅由方差不等式推出。

## 5 复分析延伸：两端不可能同时紧支撑

方差描述主要能量的宽度，紧支撑却要求在某个范围之外严格等于零。后者与全纯函数的刚性有关。

**命题 5.1（紧支撑与整个函数）.** 若 $f \in L^1(\mathbb{R})$，且 $f$ 与 $\widehat{f}$ 都在某个有界区间外几乎处处为零，则 $f = 0$ 几乎处处。因此非零可积函数不可能在时域和频域同时紧支撑。

**证明.** 设 $f = 0$ 几乎处处于 $[-A, A]$ 外，其中 $A > 0$。将实频率换成复变量，定义

$$
\Phi(z) = \int_{-A}^A f(x)e^{-2\pi i x z}\,\mathrm{d}x, \qquad z \in \mathbb{C}.
$$

这个积分对每个复数都绝对收敛。若紧集 $K \subset \mathbb{C}$ 上 $|\operatorname{Im} z| \le M$，则对每个整数 $n \ge 0$，

$$
|(-2\pi i x)^n f(x)e^{-2\pi i x z}| \le (2\pi A)^n e^{2\pi A M}|f(x)|, \qquad |x| \le A.
$$

右边可积，且不依赖 $z \in K$。将差商写成沿线段的导数积分，再用支配收敛，便能逐次对复参数求导，得到

$$
\Phi^{(n)}(z) = \int_{-A}^A (-2\pi i x)^n f(x)e^{-2\pi i x z}\,\mathrm{d}x.
$$

所以 $\Phi$ 是整个函数，在实轴上等于经典变换 $\widehat{f}$。

再设 $\widehat{f} = 0$ 几乎处处于 $[-B, B]$ 外。由于 $L^1$ 变换连续，它实际在实开区间 $(B, \infty)$ 上处处为零：若某点非零，连续性会给出一个非零值的邻域，与几乎处处为零矛盾。于是整个函数 $\Phi$ 有一段实轴上的零点，零点在复平面内部有聚点。恒等定理给出 $\Phi \equiv 0$，从而 $\widehat{f} \equiv 0$。最后应用第 10 讲已证明的 $L^1$ 唯一性，得到 $f = 0$ 几乎处处。$\square$

本命题不声称紧支撑函数的频谱衰减一定很慢：光滑紧支撑函数可以有任意阶多项式衰减，只是不能在一整段远处频率上精确消失。高斯则在两端都快速下降，却在两端都没有紧支撑。这两个例子把“尾部很小”和“尾部严格为零”区别开来。更细的紧支撑与复平面增长之间的联系属于 Paley–Wiener 理论；这里已经给出了本命题所需的全部证明。

> **停下来想一想：归一化不能凭感觉省略**
>
> 若将 $f$ 换成 $10f$，$\sigma_x$ 和 $\sigma_\xi$ 会怎样？若使用未除以 $E$ 的二阶积分，又会怎样？
>
> **参考解答：** 标准差不变，因为分子和能量分母都乘 $100$。未归一化的二阶积分则各乘 $100$，对应平方根各乘 $10$，其乘积乘 $100$；未中心化不等式右边 $\|f\|_2^2/(4\pi)$ 也同乘 $100$。两种写法都正确，但不能把一种写法的左边和另一种的右边混合。

---

## 主动练习

### 练习 1：加上二次相位会怎样

设 $\alpha > 0$、$\beta \in \mathbb{R}$，令 $f(x) = e^{-\pi\alpha x^2} e^{\pi i \beta x^2}$。不直接计算复高斯变换，求 $\sigma_x \sigma_\xi$，并判断何时取等。

**参考解答：**

$f$ 是偶函数，变换也为偶函数，因此两中心为零。模方与实高斯相同，故 $\sigma_x^2 = 1/(4\pi\alpha)$。又

$$
f'(x) = -2\pi(\alpha - i\beta)xf(x),
$$

由 Plancherel，

$$
\sigma_\xi^2 = \frac{\|f'\|_2^2}{4\pi^2 E} = (\alpha^2 + \beta^2)\sigma_x^2 = \frac{\alpha^2 + \beta^2}{4\pi\alpha}.
$$

所以 $\sigma_x \sigma_\xi = (4\pi)^{-1}\sqrt{1 + \beta^2/\alpha^2}$，仅在 $\beta = 0$ 取等。二次相位没有改变空间幅度，却增大了频率宽度；这说明只看时域幅度无法读出全部频谱信息。

### 练习 2：缩放守恒

设 $s > 0$，$f_s(x) = s^{1/2}f(sx)$。证明其能量不变，且标准差分别为 $\sigma_x / s$ 与 $s\sigma_\xi$。

**参考解答：**

换元 $u = sx$ 给出 $\|f_s\|_2^2 = E$，位置中心为 $a/s$，位置方差为 $\sigma_x^2/s^2$。缩放公式给出 $\widehat{f_s}(\xi) = s^{-1/2}\widehat{f}(\xi/s)$，频率中心为 $sb$，频率方差为 $s^2\sigma_\xi^2$。取正平方根即得结论，宽度乘积因此不变。
