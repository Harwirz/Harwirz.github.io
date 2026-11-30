---
layout: post
title: "傅里叶分析笔记（Tag 14.5）：关于一些不等式的历史论证"
date: 2026-11-07 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

关于 Tag 03 和 Tag 12 以来的不等式的历史论述，总体上是三分清晰，七分模糊。今天我必须“补课”，把跨越式发展中缺的营养给我补上。
<!--more-->

![a](real.jpg "更喜圣伯讷山千里雪，军团过后尽开颜。然而石头不会突然刻上执政的名字，现实的浪漫就在于其稀疏性，如果有人能持续提供这种能量，那么他就成为众人的领袖。")

## 1 Young 不等式

**定理 1.（Young不等式）.** 给出两个正数 $a,b\gt 0$ 以及 $p,q\gt 1$ 的调和均值是一，有

$$
ab\leq \frac{a^p}{p}+\frac{b^q}{q}
$$ 

当且仅当两个数相等时取等号。

**证明.** 利用 $e^t$ 的严格凸性质，有 $exp(\alpha t_1 + \beta t_2) \leq \alpha exp(t_1) + \beta exp(t_2)$ 。然后令 $\alpha = \frac{1}{p}, \beta = \frac{1}{q}, t_1=p lna, t_2=q lnb$ 。带入后不难看出想要的结果，证毕。 $\square$

## 2 Hölder 不等式

**定理 2.（Hölder不等式）.** 测度空间 $(X,\mathcal{M},\mu)$ 中，对 $1\leq p,q \leq \infty$ 且调和均值为一，有

$$
\int_{X} |fg|d\mu \leq (\int_{X} |f|^p d\mu)^{1/p}\cdot(\int_{X} |g|^q d\mu)^{1/q} \iff \|fg\|_1 \leq \|f\|_p\cdot\|g\|_q
$$

当且仅当 $\frac{f}{\|f\|_p} = \frac{g}{\|g\|_q} (a.e.)$ 时取等号。

**证明.** 思路是用 Young 不等式进行证明，我们先取出 $a_x = \frac{f}{\|f\|_p}, b_x = \frac{g}{\|g\|_q}$，带入得到

$$
\frac{|f(x)g(x)|}{\|f\|_p\|g\|_q} \leq \frac{|f(x)|^p}{p\|f(x)\|_p^p} + \frac{|g(x)|}{q\|g\|_q^q}
$$

对每一个 $x \in X$ 都成立，直接全域积分，右边变成一，再把分母乘到右边就可以。对于序列求合的情况，我们可以当作是在离散测度（类似一系列 Dirac 函数的采样）上进行积分，级数求和的情况就被直接包含在之前的测度证明上了，证毕。 $\square$

## 3 Minkowski 不等式

**定理 3.（Minkowski不等式）.** 测度空间 $(X,\mathcal{M},\mu)$ 中， $f,g \in L^p(X,\mu)$，其中 $1\leq p\leq\infty$。则有三角不等式 $\|f+g\|_p \leq \|f\|$，取等条件分三类：最基本的三角不等式只用几乎处处等号，无穷范数需要在一个正测度上同时同向取到最值，其他情况则是几乎处处线性相关。

**证明.** 利用最基本的三角不等式可得 $|f+g|^p \leq |f||f+g|^{p-1} + |g||f+g|^{p-1}$。 一的情况显然，无穷的情况则是同理可证（先各自消掉无界的零测集，然后每一点作基本的三角不等式）。

现在只需证明 $1\lt p\lt \infty$，可以取 $q=\frac{p}{p-1}$ 作为调和共轭。对l两边分别进行积分，再对右边使用 Hölder 不等式有

$$
\int_{X} |f||f+g|^{p-1}d\mu \leq \|f\|_p\cdot\|f+g\|_p^{\frac{p}{q}} = \|f\|_p\cdot\|f+g\|_p^{p-1}
$$

另一个同理可得 $\int_{X} |g||f+g|^{p-1}d\mu \leq \|g\|_p\cdot\|f+g\|_p^{p-1}$ 加起来提取公因式，跟左边 $\|f+g\|_p^p$ 相消就能得到想要的形式，证毕。 $\square$

同理可以通过调整测度，得到离散序列的形式。更重要的是，这为 $L^p$ 空间提供了三角不等式，在泛函分析中，这提供了基本的度量，然后为 Banach 空间的引入给出了基础，这个不等式可以说得上：越了解，越拥护。

## 4* Minkowski 不等式积分形式

**定理 4.（Minkowski不等式积分版）.** 设 $(X, \mathcal{M}, \mu)$ 和 $(Y, \mathcal{N}, \nu)$ 是两个 $\sigma$-有限测度空间（保证乘积测度 $\mu \otimes \nu$ 唯一且可使用 Tonelli/Fubini 定理），设 $1 \le p \lt \infty$。
对可测的非负函数 $f: X \times Y \to [0, \infty]$ 是关于乘积 $\sigma$-代数 $\mathcal{M} \otimes \mathcal{N}$ 有

$$
\left\Vert{} \int_Y f(\cdot, y) \, d\nu(y) \right\Vert{}_{L^p(X)} \le \int_Y \Vert{} f(\cdot, y) \Vert{}_{L^p(X)} \, d\nu(y)
$$

**证明.** 这个证明就没那么简单了，想写得清晰严谨，那长度就收不住了。但是总的来讲还是很直观，我至少有两种证明方法。

**方法一.用交换积分次序 + Hölder 不等式** 定义非负 $\mathcal{M}$-可测函数：

$$
F(x) := \int_Y f(x, y) \, d\nu(y)
$$

第一步，拆分 $p$ 次幂：把 $F(x)^p$ 拆成 $F(x)^{p-1} \cdot F(x)$，并展开其中一个 $F(x)$

$$
\Vert{}F\Vert{}_{L^p(X)}^p = \int_X F(x)^p \, d\mu(x) = \int_X F(x)^{p-1} \left( \int_Y f(x, y) \, d\nu(y) \right) d\mu(x)
$$

第二步，被积函数 $F(x)^{p-1} f(x, y) \ge 0$ 且关于 $\mathcal{M} \otimes \mathcal{N}$ 可测，由 Tonelli 直接交换积分次序（这部分在 Stein 的蓝宝书上讨论深刻）

$$
\Vert{}F\Vert{}_{L^p(X)}^p = \int_Y \left( \int_X F(x)^{p-1} f(x, y) \, d\mu(x) \right) d\nu(y)
$$

第三步，对固定 $y$，以指数 $(q, p)$ 对 $X$ 上的积分使用 Hölder 不等式

$$
\int_X F(x)^{p-1} f(x, y) \, d\mu(x) \le \left( \int_X F(x)^{(p-1)q} \, d\mu(x) \right)^{1/q} \left( \int_X f(x, y)^p \, d\mu(x) \right)^{1/p}
$$

由于 $(p-1)q = p$ 且 $p/q = p-1$，第一项恰好等于 $\Vert{}F\Vert{}_{L^p(X)}^{p-1}$，其与 $y$ 无关，可以直接提出积分，有：

$$
\Vert{}F\Vert{}_{L^p(X)}^p \le \Vert{}F\Vert{}_{L^p(X)}^{p-1} \int_Y \Vert{}f(\cdot, y)\Vert{}_{L^p(X)} \, d\nu(y)
$$

考虑到公因式有界（如果是 0 其实也一定成立），使用消去律可以得到结果。 $\square$

补充：现在只是非负实数的情况，而复数情况也很简单：若 $f: X \times Y \to \mathbb{C}$ 是 $\mathcal{M} \otimes \mathcal{N}$-可测的，且右端 $\int_Y \Vert{}f(\cdot, y)\Vert{}_{L^p(X)} \, d\nu(y) \lt \infty$，将非负情形应用于 $\vert{}f\vert{}$ 可知 $\int_Y \vert{}f(x, y)\vert{} \, d\nu(y)$ 对 $\mu$-几乎处处的 $x$ 有限（即 $y \mapsto f(x, y) \in L^1(Y)$ 对 $\mu$-a.e. $x$ 成立），进而由 $\left\vert{}\int_Y f \, d\nu\right\vert{} \le \int_Y \vert{}f\vert{} \, d\nu$ 直接得到复值版本。

**方法二.有限和与 Step Function 逼近** 这个方法直观得多，就是想到 Lebesgue 积分可以写成有限和，而有限和可以直接使用一般情况下的 Minkowski 不等式，这就解决了。具体地，对 $L^p(X)$ 上的有限个非负可测函数 $g_1, \dots, g_m$，有

$$
\left\Vert{} \sum_{j=1}^m g_j \right\Vert{}_{L^p(X)} \le \sum_{j=1}^m \Vert{}g_j\Vert{}_{L^p(X)}
$$

现在考虑 $X \times Y$ 上的阶梯函数（更一般地，$y$-方向取有限个值的函数）

$$
s(x, y) = \sum_{j=1}^m g_j(x) \mathbf{1}_{B_j}(y)
$$

其中 $B_1, \dots, B_m \in \mathcal{N}$ 两两不相交且测度有限，$g_j \ge 0$ 是 $\mathcal{M}$-可测函数。

先对左边作 $y$ 积分得 $\int_Y s(x, y) \, d\nu(y) = \sum_{j=1}^m \nu(B_j) g_j(x)$，再取 $L^p(X)$ 范数：

$$
\left\Vert{} \int_Y s(\cdot, y) \, d\nu(y) \right\Vert{}_{L^p(X)} = \left\Vert{} \sum_{j=1}^m \nu(B_j) g_j \right\Vert{}_{L^p(X)}
$$

再作右边，因 $B_j$ 两两不相交，当 $y \in B_j$ 时 $\Vert{}s(\cdot, y)\Vert{}_{L^p(X)} = \Vert{}g_j\Vert{}_{L^p(X)}$（在 $\bigcup B_j$ 外为 $0$），再对 $y$ 积分

$$
\int_Y \Vert{}s(\cdot, y)\Vert{}_{L^p(X)} \, d\nu(y) = \sum_{j=1}^m \nu(B_j) \Vert{}g_j\Vert{}_{L^p(X)}
$$

紧接着反复使用一般的 Minkowski 不等式

$$
\left\Vert{} \sum_{j=1}^m \nu(B_j) g_j \right\Vert{}_{L^p(X)} \le \sum_{j=1}^m \Vert{}\nu(B_j) g_j\Vert{}_{L^p(X)} = \sum_{j=1}^m \nu(B_j) \Vert{}g_j\Vert{}_{L^p(X)}
$$

接下来需要一点矩形 Step Function 逼近加上控制收敛的分析，这部分很直观，但是写出来太长了，可以参考 Stein 实分析中的这部分，蓝宝书依旧一句顶一万句。我就权当证毕了。 $\square$

这个定理在之前用来证明卷积的 Young 不等式时可以绕过一大堆复杂的估计，一步到位，真的很舒服。

---

今天没有练习了，不是很想抄题。放点美图吧。

![b](bishojo.jpg "阿良々木さん程位に数学上手な")