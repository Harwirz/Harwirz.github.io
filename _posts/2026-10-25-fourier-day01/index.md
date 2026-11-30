---
layout: post
title: "傅里叶分析笔记（Tag 01）：从振动模态到正交投影"
date: 2026-10-25 20:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

把函数看成向量，是频谱语言的起点。如果平方可积，那就可以跟老同志希尔伯特学习一个。这个系列不仅为了记录我的傅里叶分析笔记，而且为了分享皇帝的美图。为什么要学傅里叶分析呢，这跟学拿破仑战史的原因一样。
<!--more-->

![a](cover.jpg "傅里叶曾经的征途，与未来的皇帝一起")

## 1 先决定在什么空间里讨论

周期信号，分解得到的周期性子信号，我们总感觉其周期必是父信号的整数倍。说到分解，与其先写一个有待解释的无穷和，不如从平移算子开始。对周期为 $1$ 的函数，令

$$
(\tau_h f)(x) = f(x - h), \qquad e_n(x) = e^{2\pi i n x}, \qquad n \in \mathbb{Z}.
$$

于是 $\tau_h e_n = e^{-2\pi i n h} e_n$：每个指数函数在平移下只改变一个相位因子。它们同时把所有平移“对角化”。频率 $n$ 的单位是每单位长度的周期数；因子 $2\pi$ 来自一周的弧度。

本周在圆周 $\mathbb{T} = \mathbb{R}/\mathbb{Z}$ 上工作，把它表示为 $[-1/2, 1/2)$ 或 $[0, 1)$。积分用总质量为 $1$ 的 Lebesgue 测度。对 $1 \le p < \infty$，

$$
\|f\|_p = \left(\int_0^1 |f(x)|^p \,\mathrm{d}x\right)^{1/p}, \qquad \langle f, g \rangle = \int_0^1 f(x)\overline{g(x)}\,\mathrm{d}x.
$$

内积对第一变量线性。$L^p$ 元素是几乎处处相同的函数的等价类，参考商空间的思想，零测集的改动不改变积分，也不改变频谱。因此，将来讨论 $f(x)$ 的点值时，必须额外指定代表或连续性。这里体现了分析共和国的等价类代议制。

## 2 正交关系直接决定系数

对整数 $n, m$，直接积分得

$$
\langle e_n, e_m \rangle = \int_0^1 e^{2\pi i(n-m)x}\,\mathrm{d}x = \begin{cases} 1, & n = m, \\ 0, & n \neq m. \end{cases}
$$

这叫正交归一关系。若 $f = \sum_{|n| \le N} a_n e_n$ 为有限和，两边与 $e_m$ 作内积，就有 $a_m = \langle f, e_m \rangle$。这启发如下定义。

**定义 2.1.** 对 $f \in L^1(\mathbb{T})$，定义傅里叶系数及对称部分和

$$
\widehat{f}(n) = \int_0^1 f(x)e^{-2\pi i n x}\,\mathrm{d}x, \qquad S_N f(x) = \sum_{|n| \le N} \widehat{f}(n)e^{2\pi i n x}.
$$

此时 $S_N f$ 总有意义，但 $S_N f \to f$ 尚未得到证明。

系数满足 $|\widehat{f}(n)| \le \|f\|_1$；由 $\|f\|_1 \le \|f\|_2$，$L^2$ 函数也有上述系数。若 $f$ 实值，则

$$
\widehat{f}(-n) = \overline{\widehat{f}(n)}.
$$

把正负频率配对，就得到实数形式 $a_0 + \sum_{n \ge 1}(a_n \cos 2\pi n x + b_n \sin 2\pi n x)$，其中 $a_n = 2\operatorname{Re}\widehat{f}(n)$，$b_n = -2\operatorname{Im}\widehat{f}(n)$（$n \ge 1$）。负号由变换中的负指数决定。

## 3 投影定理：每个截断都已是最优的

**定理 3.1（有限维最佳逼近）.** 设 $f \in L^2(\mathbb{T})$，$V_N = \operatorname{span}\{e_n : |n| \le N\}$。则 $S_N f \in V_N$，且对任意 $p \in V_N$，

$$
\|f - p\|_2^2 = \|f - S_N f\|_2^2 + \|S_N f - p\|_2^2. \tag{01.1}
$$

特别地，$S_N f$ 是唯一最佳均方近似，且

$$
\sum_{|n| \le N} |\widehat{f}(n)|^2 \le \|f\|_2^2. \tag{01.2}
$$

**证明.** 若 $|m| \le N$，正交关系给出

$$
\langle f - S_N f, e_m \rangle = \widehat{f}(m) - \widehat{f}(m) = 0.
$$

所以 $f - S_N f$ 与 $V_N$ 的每个元素正交。分解 $f - p = (f - S_N f) + (S_N f - p)$，展开范数平方，交叉项为零，即得式 (01.1)。最小值在 $p = S_N f$ 达到；若另一 $p$ 也达到，则第二项为零，所以两者作为 $L^2$ 元素相同。再取 $p = 0$，用有限和的正交性得

$$
\|f\|_2^2 = \|f - S_N f\|_2^2 + \sum_{|n| \le N} |\widehat{f}(n)|^2,
$$

从而得到 Bessel 不等式。令 $N \to \infty$，还得 $\sum_{n \in \mathbb{Z}} |\widehat{f}(n)|^2 \le \|f\|_2^2$，但等号要等待完备性的证明。$\square$

这里最容易犯的逻辑错误是：“每次投影都最优，所以误差趋于零。”如果所有 $V_N$ 的并没有填满整个空间，误差就可能永远停在一个正数。第 3 讲的 Fejér 定理将建立稠密性，第 5 讲才据此得到 Parseval 等式。

> **停下来想一想**
>
> 设一个向量与所有 $e_n$ 正交。仅用今天的有限维计算，能否断言这个向量为零？答案是不能；这恰好是完备性问题。将“正交归一”和“正交归一基”区别开来。

## 4 一个“意味深远”的例子

取锯齿函数 $f(x) = x - 1/2$，$0 < x < 1$，按周期延拓。它在圆周接缝处有跳跃。显然 $\widehat{f}(0) = 0$。对 $n \neq 0$，分部积分：

$$
\begin{aligned}
\widehat{f}(n) &= \left[\frac{(x - 1/2)e^{-2\pi i n x}}{-2\pi i n}\right]_0^1 + \frac{1}{2\pi i n}\int_0^1 e^{-2\pi i n x}\,\mathrm{d}x \\
&= -\frac{1}{2\pi i n}.
\end{aligned}
$$

所以有限部分和为

$$
S_N f(x) = -\sum_{n=1}^N \frac{\sin 2\pi n x}{\pi n}.
$$

这是一个确切的有限式。至于无穷和在内部是否等于 $x - 1/2$、在接缝等于什么，将由第 4 讲回答。频谱大小为 $1/(2\pi |n|)$，已经暗示跳跃阻碍系数快速衰减。

---

## 主动练习

1. 取 $f(x) = 2 + 3\cos 2\pi x - 4\sin 4\pi x$，求所有非零系数及 $\|f\|_2^2$。
2. 设 $T_h f(x) = f(x - h)$。从积分定义证明 $\widehat{T_h f}(n) = e^{-2\pi i n h}\widehat{f}(n)$，并解释平移为何不改变各频率的能量。
3. 用今天的锯齿系数与 Bessel 不等式给出 $\sum_{n=1}^\infty n^{-2}$ 的一个上界。为什么今天还不能把它写成等号？

### 参考解答

1. $\widehat{f}(0) = 2$，$\widehat{f}(\pm 1) = 3/2$，$\widehat{f}(2) = 2i$，$\widehat{f}(-2) = -2i$。有限正交和给出 $\|f\|_2^2 = 4 + 9/2 + 8 = 33/2$。
2. 令 $u = x - h$，则指数提出 $e^{-2\pi i n h}$；剩下的是周期函数在一个整周期的积分，所以等于 $\widehat{f}(n)$。该相位因子模为 $1$，故系数模平方不变。
3. $\|f\|_2^2 = \int_0^1 (x - 1/2)^2\,\mathrm{d}x = 1/12$。Bessel 给出 $\frac{1}{2\pi^2}\sum_{n \ge 1} n^{-2} \le 1/12$，即总和不超过 $\pi^2/6$。尚未证明投影误差趋零，所以无法据此排除严格小于。
