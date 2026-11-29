---
layout: post
title: "傅里叶分析笔记（Tag 05）：完备性、Parseval 与频谱等距"
date: 2026-10-29 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

从最佳有限近似走到整个 Hilbert 空间。时域频域，有点小差异，能量都一样。六亿  $L^2$ 序列皆频谱，注意“点态”是高度发达的高级收敛，与范数收敛要区分。
<!--more-->

![a](cover.jpg "纳尔逊的舰队过来抄了波拿巴的后路，这导致军团只能吃本地补给了，怎么这舰队就是打英国人不赢呢！")

## 1 把尚未完成的投影论证补齐

Tag 01 证明 $S_N f$ 是 $V_N$ 中最佳逼近。Tag 03 证明三角多项式在 $L^2$ 中稠密。把这两句话接起来，就得到整个 $L^2$ 理论的核心。

**定理 1.1（$L^2$ 收敛与 Parseval）.** 对每个 $f \in L^2(\mathbb{T})$，$S_N f \to f$ 于 $L^2$，且

$$
\|f\|_2^2 = \sum_{n \in \mathbb{Z}} |\widehat{f}(n)|^2. \tag{05.1}
$$

更一般地，对 $f, g \in L^2$，

$$
\langle f, g \rangle = \sum_{n \in \mathbb{Z}} \widehat{f}(n)\overline{\widehat{g}(n)}.
$$

**证明.** 给定 $\varepsilon > 0$，稠密性提供三角多项式 $p \in V_M$，使 $\|f - p\|_2 < \varepsilon$。对 $N \ge M$，最佳逼近性给出 $\|f - S_N f\|_2 \le \|f - p\|_2 < \varepsilon$。投影恒等式

$$
\|f\|_2^2 = \|f - S_N f\|_2^2 + \sum_{|n| \le N} |\widehat{f}(n)|^2
$$

取极限即得 Parseval。对于内积，先在有限和中用正交性，再利用 $S_N f \to f$、$S_N g \to g$：

$$
|\langle S_N f, S_N g \rangle - \langle f, g \rangle| \le \|S_N f - f\|_2 \|S_N g\|_2 + \|f\|_2 \|S_N g - g\|_2 \to 0.
$$

其中 $\|S_N g\|_2 \le \|g\|_2$。右侧频谱级数绝对收敛，因为序列的 Cauchy–Schwarz 不等式给出 $\sum |\widehat{f}(n)\widehat{g}(n)| \le \|f\|_2 \|g\|_2$。$\square$

这证明 $\{e_n\}$ 是正交归一基：不仅彼此正交，它们的有限线性组合还稠密。“频谱能量守恒”是这套几何结构的结果。

## 2 Riesz–Fischer：每个 $\ell^2$ 频谱都有原像

**定理 2.1.** 映射 $\mathcal{F}_{\mathbb{T}} : f \mapsto (\widehat{f}(n))_{n \in \mathbb{Z}}$ 是 $L^2(\mathbb{T})$ 到 $\ell^2(\mathbb{Z})$ 的线性等距满射。

**证明.** 等距性已由 Parseval 得到。给定 $a = (a_n) \in \ell^2$，令 $p_N = \sum_{|n| \le N} a_n e_n$。若 $M > N$，正交关系给出

$$
\|p_M - p_N\|_2^2 = \sum_{N < |n| \le M} |a_n|^2 \longrightarrow 0.
$$

所以 $p_N$ 在 $L^2$ 中为 Cauchy 列，由其**完备性**存在极限 $f$。对固定 $k$，系数泛函连续，因为

$$
|\widehat{f}(k) - \widehat{p_N}(k)| \le \|f - p_N\|_2 \|e_k\|_2 = \|f - p_N\|_2.
$$

当 $N \ge |k|$ 时 $\widehat{p_N}(k) = a_k$，取极限得 $\widehat{f}(k) = a_k$。于是满射。若两函数有相同系数，Parseval 使其差的 $L^2$ 范数为零，故原像唯一。$\square$

这也是实际“设计频谱”问题的基础：如果指定的幅度平方可和，那么总能找到一个有限能量的周期信号。不过它未必连续，更未必能通过逐点求和直接定义。

注意，我们在实分析里把 $L^p$ 空间的完备性叫作 Riesz–Fischer 定理，这里很显然就是一个简单推论，所以名字都是一样的。

## 3 一个精确的能量计算

对第 1 讲锯齿 $f(x) = x - 1/2$，现在可以把 Bessel 上界升级成等号：

$$
\frac{1}{12} = \|f\|_2^2 = \sum_{n \neq 0} \frac{1}{4\pi^2 n^2} = \frac{1}{2\pi^2}\sum_{n=1}^\infty \frac{1}{n^2}.
$$

从而 $\sum_{n \ge 1} n^{-2} = \pi^2/6$。此外，截断误差完全由尾频谱决定：

$$
\|f - S_N f\|_2^2 = \frac{1}{2\pi^2}\sum_{n > N} \frac{1}{n^2}.
$$

由积分比较 $1/(N + 1) \le \sum_{n > N} n^{-2} \le 1/N$，可见均方根误差为 $N^{-1/2}$ 的量级。跳跃附近最大过冲不消失，却不妨碍总均方误差趋零。

## 4 从均方到几乎处处：只可先取子列

若 $u_j \to u$ 于 $L^2$，可以选取子列 $u_{j_k}$ 使 $\|u_{j_k} - u\|_2^2 \le 2^{-3k}$。Chebyshev 不等式给出

$$
\left|\left\{x : |u_{j_k}(x) - u(x)| > 2^{-k}\right\}\right| \le 2^{-k}.
$$

这些测度可求和，所以除去一个零测集，每点至多落入有限多个坏集。具体说，$\left|\bigcup_{k \ge K} E_k\right| \le \sum_{k \ge K} 2^{-k} \to 0$，故落入无穷多个 $E_k$ 的点集测度为零。这就证明子列几乎处处收敛。这其实复习了一遍 Stein 蓝宝书上的 $L^p$ 完备性证明，真是一句顶一万句。

没有任何一步证明整个原列几乎处处收敛。一般 $L^2$ 函数的 Fourier 部分和几乎处处收敛属于深刻的 Carleson 理论；本课不以一句“由均方收敛可得”取代它。

> **停下来想一想**
>
> “平方可和的系数”和“绝对可和的系数”各保证什么？前者保证一个 $L^2$ 原像和均方重建；后者还给出连续代表及一致收敛。请举出平方可和但不绝对可和的数列。

---

## 主动练习

1. 设 $a_n = (1 + |n|)^{-1}$。证明它是某个 $L^2$ 函数的频谱。能否由该定理直接保证函数连续？
2. 令 $P_A f = \sum_{n \in A} \widehat{f}(n)e_n$，其中 $A \subset \mathbb{Z}$ 任意，和按 $L^2$ 理解。证明 $P_A$ 为正交投影，且算子范数不超过 $1$。
3. 求 $f(x) = x - 1/2$ 的最佳常数近似和最佳 $V_1$ 近似，给出各自的误差平方。

### 参考解答

1. $\sum_n |a_n|^2 < \infty$，用 Riesz–Fischer 得存在性；$\sum_n |a_n|$ 发散，因此绝对收敛判据不适用。存在性定理本身没有给出连续性结论，不能把“判据不适用”说成“已经证明不连续”。
2. 在 $\ell^2$ 上把 $A$ 外的坐标置零，是幂等、自伴且压缩范数的坐标投影。通过等距满射移回 $L^2$ 即得。或直接用 Parseval 验证 $P_A^2 = P_A$ 及 $f - P_A f$ 与其值域正交。
3. 最佳常数为 $0$，误差平方 $1/12$。最佳 $V_1$ 近似为 $-\sin 2\pi x / \pi$，保留的能量为 $1/(2\pi^2)$，误差平方 $1/12 - 1/(2\pi^2)$。
