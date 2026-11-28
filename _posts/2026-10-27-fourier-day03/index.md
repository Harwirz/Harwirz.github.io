---
layout: post
title: "傅里叶分析笔记（Tag 03）：Fejér 平均与近似恒等"
date: 2026-10-27 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false

---

先学会可靠地重建，再追问原部分和。记住三个问题：把前 N + 1 个部分和平均后发生了什么？什么是“近似恒等”？如何同时得到*连续函数*的*一致重建*和 *Lp 函数*的*范数重建*？
<!--more-->

## 1 把坏核平均成好核

定义 Cesàro 平均

$$
\sigma_N f = \frac{1}{N + 1}\sum_{k=0}^N S_k f = f * F_N, \qquad F_N = \frac{1}{N + 1}\sum_{k=0}^N D_k.
$$

交换两个有限求和，每个频率 $n$ 在 $k = |n|, \dots, N$ 中出现，共 $N + 1 - |n|$ 次，因此

$$
F_N(x) = \sum_{|n| \le N}\left(1 - \frac{|n|}{N + 1}\right)e^{2\pi i n x} = \frac{1}{N + 1}\left|\sum_{j=0}^N e^{2\pi i j x}\right|^2. \tag{03.1}
$$

最后一个等号可由展开模平方检查：差值 $j - k = n$ 有 $N + 1 - |n|$ 对。几何级数又给出

$$
F_N(x) = \frac{\sin^2((N + 1)\pi x)}{(N + 1)\sin^2 \pi x}.
$$

在整数点取值 $N + 1$。由平方形式得 $F_N \ge 0$；由常数系数得 $\int_{\mathbb{T}} F_N = 1$。对 $0 < \delta < 1/2$，在 $\delta \le |x| \le 1/2$ 上

$$
F_N(x) \le \frac{1}{(N + 1)\sin^2 \pi\delta}, \qquad \int_{|x| \ge \delta} F_N(x)\,\mathrm{d}x \longrightarrow 0.
$$

也就是说，质量都集中到零点附近。它的绝对质量恒为 $1$，不再像 Dirichlet 核那样增长。

## 2 近似恒等的统一证明

**定义 2.1.** 一族核 $K_j \in L^1(\mathbb{T})$ 若满足

$$
\int K_j = 1, \qquad \sup_j \|K_j\|_1 \le C, \qquad \int_{|y| \ge \delta} |K_j(y)|\,\mathrm{d}y \to 0 \quad (\delta > 0),
$$

称为一族近似恒等。这里 $|y|$ 表示到圆周零点的距离。

**定理 2.2（连续函数的一致逼近）.** 若 $f \in C(\mathbb{T})$，则 $\|f * K_j - f\|_\infty \to 0$。

**证明.** 利用核积分为 $1$，把误差写成

$$
(f * K_j)(x) - f(x) = \int K_j(y)[f(x - y) - f(x)]\,\mathrm{d}y.
$$

紧圆周上 $f$ 一致连续。给定 $\varepsilon > 0$，取 $\delta$ 使 $|y| < \delta$ 时所有 $x$ 上的方括号绝对值小于 $\varepsilon$。分割积分得

$$
\|f * K_j - f\|_\infty \le C\varepsilon + 2\|f\|_\infty \int_{|y| \ge \delta} |K_j(y)|\,\mathrm{d}y.
$$

先让 $j \to \infty$ 消去远处，再让 $\varepsilon \to 0$。$\square$

因此 $\sigma_N f \to f$ 一致。这是完整的重建定理，但重建方法是平均部分和，不是原部分和。即使 $S_N f$ 不收敛，$\sigma_N f$ 仍可能收敛。

## 3 $L^p$ 中的平移连续与重建

**引理 3.1.** 若 $1 \le p < \infty$，$f \in L^p(\mathbb{T})$，则 $\|\tau_h f - f\|_p \to 0$。

**证明.** 先对区间指示函数成立，因为平移前后对称差的测度趋零，$p$ 次方范数正是该测度。对阶梯函数用三角不等式。一般 $f$ 可在 $L^p$ 中用阶梯函数 $s$ 逼近，于是平移不变性给出

$$
\|\tau_h f - f\|_p \le 2\|f - s\|_p + \|\tau_h s - s\|_p.
$$

先选择 $s$，再让 $h \to 0$。这一步不能用 $L^\infty$ 范数取代；跳跃函数的平移在本质上确界范数下不连续。$\square$

**定理 3.2（$L^p$ 近似恒等）.** 上述 $K_j$ 对每个 $1 \le p < \infty$ 都满足 $\|f * K_j - f\|_p \to 0$。

**证明.** 积分版三角不等式（Minkowski；$p = 1$ 可直接由 Tonelli 得到）给出

$$
\|f * K_j - f\|_p \le \int |K_j(y)|\,\|\tau_y f - f\|_p\,\mathrm{d}y.
$$

由平移连续性取 $\delta$ 使近处的范数小于 $\varepsilon$，远处用 $2\|f\|_p$ 估计，得到与上一证明相同的两项。取极限即得结论。积分版不等式也可先对有限加权和使用普通三角不等式，再用简单函数逼近积分。$\square$

## 4 两个后果：稠密性与唯一性

$\sigma_N f$ 是三角多项式。因此，三角多项式在 $C(\mathbb{T})$ 中按一致范数稠密，在每个 $L^p(\mathbb{T})$（$p < \infty$）中按范数稠密。第 5 讲将以 $p = 2$ 的结论补齐正交基的证明。

若 $f \in L^1(\mathbb{T})$ 所有系数都为零，则 $\sigma_N f \equiv 0$，又 $\sigma_N f \to f$ 于 $L^1$，故 $f = 0$ 几乎处处。于是两个 $L^1$ 函数具有同样系数时，它们几乎处处相同。若两者连续，则处处相同：非零连续差在某个小区间模有正下界，不可能几乎处处为零。

> **停下来想一想**
>
> 为什么“连续函数的系数唯一”不意味着“连续函数的普通傅里叶级数一致收敛”？唯一性只排除两个不同函数有相同系数；它没有控制重建算法 $S_N$ 的稳定性。

---

## 主动练习

1. 证明 $F_N$ 的频域权重在 $n = 0$ 为 $1$，在 $|n| = N$ 为 $1/(N + 1)$；解释这为什么是柔和截断。
2. 若 $\sum_n |\widehat{f}(n)| < \infty$ 且 $f \in C(\mathbb{T})$，证明普通傅里叶级数一致收敛到 $f$。
3. 以 $f = \mathbf{1}_{[0, 1/2)}$ 为例，解释 $L^1$ 收敛为什么不能升级为在整个圆周上的一致收敛。

### 参考解答

1. 直接代入式 (03.1)。低频几乎保留，高频逐渐减弱，边缘外变为零；相比直接保留/删除的矩形权重，它没有突然从 $1$ 跳到 $0$。
2. 绝对可和使级数一致收敛到某连续函数 $g$。一致收敛允许逐项积分，由正交性得 $\widehat{g}(n) = \widehat{f}(n)$。刚证明的唯一性给出 $g = f$。
3. 每个 $\sigma_N f$ 连续。如果它们一致收敛，极限应连续；但任何与该阶跃几乎处处相同的函数都不能在跳跃点连续。所以范数 $L^1$ 可以趋零，而最大误差不能趋零。
