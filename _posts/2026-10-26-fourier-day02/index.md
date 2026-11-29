---
layout: post
title: "傅里叶分析笔记（Tag 02）：卷积、Dirichlet 核与振荡"
date: 2026-10-26 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

需要回忆之前的技能:部分和与卷积的转换，趋于零与收敛的差别。有些时候快不是一个好。
<!--more-->

![a](cover.jpg "金字塔战役，皇帝炒作曰：老金字塔都在看着你们，不要作了费拉")

## 1 圆周卷积及其存在性

对 $f, g \in L^1(\mathbb{T})$，定义

$$
(f * g)(x) = \int_0^1 f(x - y)g(y)\,\mathrm{d}y.
$$

因为

$$
\int_0^1 \int_0^1 |f(x - y)g(y)|\,\mathrm{d}y\,\mathrm{d}x = \|f\|_1 \|g\|_1 < \infty,
$$

Tonelli 定理说明内积分对几乎所有 $x$ 存在，且 $\|f * g\|_1 \le \|f\|_1 \|g\|_1$。这也给出了使用 Fubini 交换积分的充分理由。变量替换 $u = x - y$ 说明卷积可交换；再次应用 Fubini 则得到结合律。

**命题 1.1（卷积定理）.** $\widehat{f * g}(n) = \widehat{f}(n)\widehat{g}(n)$。

**证明.** 绝对可积性已在上面核对，因此

$$
\begin{aligned}
\widehat{f * g}(n) &= \int_0^1 g(y)\int_0^1 f(x - y)e^{-2\pi i n x}\,\mathrm{d}x\,\mathrm{d}y \\
&= \int_0^1 g(y)e^{-2\pi i n y}\,\mathrm{d}y \int_0^1 f(u)e^{-2\pi i n u}\,\mathrm{d}u.
\end{aligned}
$$

第二行使用了周期性，把任意长度为 $1$ 的积分区间移回 $[0, 1]$。这就是所求乘积。$\square$

卷积可以理解成：把 $f$ 的各个平移按 $g$ 加权叠加。当 $g \ge 0$ 且积分为 $1$ 时才是平均。若 $g$ 有负值，“加权叠加”会包含抵消与放大。

## 2 Dirichlet 核的精确公式

定义 $D_N(x) = \sum_{n=-N}^N e^{2\pi i n x}$。当 $x \notin \mathbb{Z}$，用有限几何级数得

$$
\begin{aligned}
D_N(x) &= e^{-2\pi i N x}\frac{1 - e^{2\pi i(2N+1)x}}{1 - e^{2\pi i x}} \\
&= \frac{\sin((2N+1)\pi x)}{\sin \pi x}.
\end{aligned}
$$

在整数点取连续延拓值 $2N + 1$。直接代入有限和并交换有限求和与积分，得到

$$
S_N f = f * D_N. \tag{02.1}
$$

$D_N$ 实值、偶对称、积分为 $1$，但不是非负核。其中心峰逐渐变窄，旁瓣却正负交错。仅看中心峰会误判其稳定性。

**命题 2.1（核的绝对质量增长）.** 存在常数 $c, C > 0$，使 $N \ge 2$ 时

$$
c \log(N + 1) \le \|D_N\|_1 \le C \log(N + 1).
$$

**证明.** 令 $M = 2N + 1$。在 $0 < x \le 1/2$ 上，$\sin \pi x \ge 2x$，同时有限和给出 $|D_N| \le M$。因此

$$
\|D_N\|_1 \le 2\int_0^{1/2} \min(M, 1/(2x))\,\mathrm{d}x = (1 + \log M).
$$

反向用 $\sin \pi x \le \pi x$，变量替换 $u = Mx$ 得

$$
\|D_N\|_1 \ge \frac{2}{\pi}\int_0^{M/2} \frac{|\sin \pi u|}{u}\,\mathrm{d}u.
$$

对整数 $k \ge 1$，在 $[k + 1/6, k + 5/6]$ 上 $|\sin \pi u| \ge 1/2$。取所有包含在 $[0, M/2]$ 中的这类区间，积分至少为常数乘 $\sum_{k=1}^{\lfloor M/2 \rfloor - 1}(k + 1)^{-1}$，其增长为 $\log M$。调整有限个小 $N$ 的常数即得结论。$\square$

于是粗略估计 $\|S_N f\|_\infty \le \|D_N\|_1 \|f\|_\infty$ 的常数会增长。这个事实本身还没有构造发散的连续函数，但已经表明收敛不是那么简单的了。

## 3 Riemann–Lebesgue 引理：单个系数趋零

**定理 3.1.** 若 $f \in L^1(\mathbb{T})$，则 $\widehat{f}(n) \to 0$，$|n| \to \infty$。

**证明.** 先对区间指示函数 $\mathbf{1}_{[a, b]}$ 计算，$n \neq 0$ 时

$$
\int_a^b e^{-2\pi i n x}\,\mathrm{d}x = \frac{e^{-2\pi i n b} - e^{-2\pi i n a}}{-2\pi i n} \longrightarrow 0.
$$

有限线性组合也成立。给定 $\varepsilon > 0$，取阶梯函数 $s$ 满足 $\|f - s\|_1 < \varepsilon$。这种逼近来自 Lebesgue 测度的正则性：先用简单函数逼近，再把其可测集用有限个区间在测度意义下逼近，具体可见Stein那本蓝宝书。于是

$$
|\widehat{f}(n)| \le \|f - s\|_1 + |\widehat{s}(n)|.
$$

先令 $|n| \to \infty$，再令 $\varepsilon \to 0$，结论成立。$\square$

同一证明适用于实区间上的 $L^1$ 函数与连续频率 $\lambda \to \infty$。

请留意它只说明级数的一般项有机会趋零。数列 $a_n \to 0$ 不蕴含 $\sum a_n$ 收敛；傅里叶系数的结构虽更特殊，也不能省去收敛论证。另一方面，若已经知道 $\sum_n |\widehat{f}(n)| < \infty$，则 Weierstrass 判别法给出一致收敛，但此时还要证明所得和确实等于 $f$。

> **停下来想一想**
>
> $\int D_N = 1$ 与 $\|D_N\|_1 \to \infty$ 是否矛盾？把 $D_N$ 的正部、负部分别积分：总质量等于二者的差，绝对质量等于二者的和。

---

## 主动练习

1. 计算 $D_1(x)$，找出它取负值的区间。
2. 设 $p$ 的频率仅含 $|n| \le M$，证明 $S_N p = p$（$N \ge M$）。
3. 若 $f$ 周期、连续且分段 $C^1$，并且导数可积，用分部积分证明 $|\widehat{f}(n)| \le \|f'\|_1 / (2\pi |n|)$。指出接缝处连续为何必要。

### 参考解答

1. $D_1 = 1 + 2\cos 2\pi x$，在 $x \in (1/3, 2/3)$ 模 $1$ 时为负。
2. 正交关系使 $\widehat{p}(n)$ 恰为原来的有限系数；截断 $N \ge M$ 不删除任何非零系数。也可以用卷积对每个 $e_n$ 的作用验证。
3. 在各光滑段分部积分。内部端点因 $f$ 连续而相消，周期接缝也相消，从而 $\widehat{f'}(n) = 2\pi i n \widehat{f}(n)$。再用 $|\widehat{f'}(n)| \le \|f'\|_1$。如果接缝有跳跃，会留下边界项，不能丢掉；第 1 讲锯齿正是这个情形。
