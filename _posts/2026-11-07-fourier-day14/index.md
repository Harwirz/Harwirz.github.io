---
layout: post
title: "傅里叶分析笔记（Tag 14）：从直线进入高维空间"
date: 2026-11-07 19:00:00 +0800
categories: [笔记]
tags: [远征埃及]
math: true
# 以下均为可选字段，不需要时直接删掉这几行即可：
thumbnail: cover.jpg
# thumbnail_alt: "封面图说明"
# permalink: /custom/path/
# published: false
---

今天我们从一线天到3D区，将要严谨地从一维推广 Gaussian、反演和 Plancherel，掌握线性变换与旋转对频谱的作用，完整推出三维径向公式，并理解投影如何读取二维频谱的一条直线，这跟 Radon 变换有点关系。
<!--more-->

![a](doom.jpg "其实也不是一帆风顺，在包围曼图亚时小伙也很惆怅，竟然交换比还不如阿尔文齐这个外行吗！可能人有长短，小伙擅长机动，打呆仗很难化腐朽为神奇，以少胜多。")

## 1 定义没有变，空间的几何变了

对 $x = (x_1, \dots, x_d)$ 与 $\xi = (\xi_1, \dots, \xi_d)$，记 $x \cdot \xi = \sum_j x_j \xi_j$，$|x| = (\sum_j x_j^2)^{1/2}$。定义

$$
\widehat{f}(\xi) = \int_{\mathbb{R}^d} f(x)e^{-2\pi i x \cdot \xi}\,\mathrm{d}x, \qquad \mathrm{d}x = \mathrm{d}x_1 \cdots \mathrm{d}x_d.
$$

逆变换仍使用正号，且没有额外的 $2\pi$ 归一化因子。$d$ 维 Schwartz 空间由所有满足

$$
\sup_{x \in \mathbb{R}^d} |x^\alpha \partial^\beta f(x)| < \infty \qquad \text{对任意多重指标 } \alpha, \beta
$$

的光滑函数组成。多重指标只是把若干非负整数打包：$x^\alpha = x_1^{\alpha_1}\cdots x_d^{\alpha_d}$、$\partial^\beta = \partial_{x_1}^{\beta_1}\cdots \partial_{x_d}^{\beta_d}$。

**命题 1.1（乘积函数与 Gaussian）.** 若 $f(x) = \prod_{j=1}^d f_j(x_j)$，各 $f_j \in L^1(\mathbb{R})$，则

$$
\widehat{f}(\xi) = \prod_{j=1}^d \widehat{f_j}(\xi_j).
$$

特别地，对 $a > 0$，

$$
\widehat{e^{-\pi a|x|^2}}(\xi) = a^{-d/2} e^{-\pi|\xi|^2 / a}. \tag{14.1}
$$

**证明.** 因 $\int_{\mathbb{R}^d} \prod_j |f_j(x_j)|\,\mathrm{d}x = \prod_j \|f_j\|_1 < \infty$，Fubini 可把变换拆成 $d$ 个一维积分。Gaussian 正好是 $d$ 个一维 Gaussian 的乘积，每个贡献因子 $a^{-1/2}$，总因子为 $a^{-d/2}$。$\square$

## 2 反演与 Plancherel 如何真正推广

先说明 Schwartz 空间在变换下保持。对多重指标逐坐标求导和分部积分，得到

$$
\partial_\xi^\alpha \widehat{f} = \widehat{(-2\pi i x)^\alpha f}, \qquad (2\pi i \xi)^\beta \widehat{f} = \widehat{\partial^\beta f}.
$$

右侧的绝对值由相应 Schwartz 函数的 $L^1$ 范数控制。把两式组合，就得到每个多项式权重下的导数有界，因此 $\widehat{f} \in \mathcal{S}(\mathbb{R}^d)$。各次分部积分的边界项消失，是快速衰减的直接结果。

**定理 2.1（多维反演与能量恒等式）.** 若 $f \in \mathcal{S}(\mathbb{R}^d)$，则

$$
f(x) = \int_{\mathbb{R}^d} \widehat{f}(\xi)e^{2\pi i x \cdot \xi}\,\mathrm{d}\xi. \tag{14.2}
$$

若另有 $g \in \mathcal{S}(\mathbb{R}^d)$，则

$$
\int_{\mathbb{R}^d} f\overline{g}\,\mathrm{d}x = \int_{\mathbb{R}^d} \widehat{f}\,\overline{\widehat{g}}\,\mathrm{d}\xi. \tag{14.3}
$$

故 Fourier 变换唯一延拓为 $L^2(\mathbb{R}^d)$ 上的酉算子。

**证明.** 这里选择 Gaussian 正则化来证明反演，使所有换序条件可见。对 $\varepsilon > 0$，令

$$
I_\varepsilon(x) = \int_{\mathbb{R}^d} \widehat{f}(\xi)e^{-\pi\varepsilon|\xi|^2} e^{2\pi i x \cdot \xi}\,\mathrm{d}\xi.
$$

代入 $\widehat{f}$ 的定义后，绝对值的双重积分由 $\|f\|_1 \int e^{-\pi\varepsilon|\xi|^2}\,\mathrm{d}\xi < \infty$ 控制，故可换序。利用 (14.1) 得到

$$
I_\varepsilon(x) = \int_{\mathbb{R}^d} f(z)G_\varepsilon(x - z)\,\mathrm{d}z, \qquad G_\varepsilon(w) = \varepsilon^{-d/2} e^{-\pi|w|^2/\varepsilon}.
$$

$G_\varepsilon \ge 0$、积分为 $1$。对固定 $\delta > 0$，其 $|w| > \delta$ 部分的积分经 $w = \sqrt{\varepsilon}v$ 代换趋零。因此近处用 $f$ 的一致连续性、远处用有界性，可知 $I_\varepsilon \to f$ 一致。另一方面，$\widehat{f} \in L^1$，在原频率积分中使用控制收敛，得到 (14.2)。

对 $g$ 使用反演，取共轭并与 $f$ 相乘积分。由于 $\|f\|_1 \|\widehat{g}\|_1 < \infty$，再用 Fubini，得到

$$
\begin{aligned}
\int f(x)\overline{g(x)}\,\mathrm{d}x &= \int \overline{\widehat{g}(\xi)}\left(\int f(x)e^{-2\pi i x \cdot \xi}\,\mathrm{d}x\right)\mathrm{d}\xi \\
&= \int \widehat{f}(\xi)\overline{\widehat{g}(\xi)}\,\mathrm{d}\xi.
\end{aligned}
$$

最后，$C_c^\infty(\mathbb{R}^d) \subset \mathcal{S}(\mathbb{R}^d)$ 在 $L^2$ 中稠密：先截断尾部，再用光滑紧支撑核作逼近恒等即可。因此等距性允许按 $L^2$ 极限唯一延拓。其值域闭合，又包含整个 Schwartz 空间，因为反演在该空间成立；值域因而既稠密又闭合，等于全部 $L^2$。$\square$

证明结构与一维相同，但每一处用到的测度、核和权重都已变成高维对象。不能仅写“逐坐标显然成立”而省掉换序与稠密性；上面的论证也说明高维版本没有藏着新的归一化常数。

## 3 线性变换、旋转与径向对称

**命题 3.1（线性变量代换）.** 若 $A$ 为可逆实矩阵，$g(x) = f(Ax)$，则

$$
\widehat{g}(\xi) = |\det A|^{-1}\widehat{f}(A^{-T}\xi). \tag{14.4}
$$

特别地，若 $Q$ 正交，则 $\widehat{f(Q\,\cdot)}(\xi) = \widehat{f}(Q\xi)$。

**证明.** 令 $u = Ax$，则 $\mathrm{d}x = |\det A|^{-1}\,\mathrm{d}u$，且 $x \cdot \xi = (A^{-1}u) \cdot \xi = u \cdot A^{-T}\xi$，代入定义即得。对正交矩阵 $Q$，有 $|\det Q| = 1$、$Q^{-T} = Q$。$\square$

若 $f(x) = F(|x|)$，称它为径向函数。因 $f(Qx) = f(x)$ 对每个正交矩阵都成立，上式说明 $\widehat{f}(Q\xi) = \widehat{f}(\xi)$，所以其变换也径向。这个结论来自旋转不变性，比直接计算角积分更普遍。

其他熟悉的规则也保持原样：平移 $f(x - a)$ 产生相位 $e^{-2\pi i a \cdot \xi}$，调制 $e^{2\pi i b \cdot x}f(x)$ 平移频谱为 $\widehat{f}(\xi - b)$，而

$$
\widehat{\Delta f}(\xi) = -4\pi^2|\xi|^2 \widehat{f}(\xi), \qquad \Delta = \sum_{j=1}^d \partial_{x_j}^2.
$$

因此高维热方程仍由乘子 $e^{-4\pi^2 t|\xi|^2}$ 求解，其空间核是 $(4\pi t)^{-d/2}e^{-|x|^2/(4t)}$。

## 4 三维径向公式：把球面角积分算完

**定理 4.1（三维径向变换）.** 设 $f(x) = F(|x|) \in L^1(\mathbb{R}^3)$。对 $\rho = |\xi| > 0$，

$$
\widehat{f}(\xi) = \frac{2}{\rho}\int_0^\infty r F(r)\sin(2\pi r\rho)\,\mathrm{d}r. \tag{14.5}
$$

在 $\rho = 0$ 处，其连续延拓为 $4\pi\int_0^\infty r^2 F(r)\,\mathrm{d}r$。

**证明.** 由旋转不变性，可把 $\xi$ 旋转到 $(0, 0, \rho)$。球坐标中 $x \cdot \xi = r\rho\cos\theta$，体积元为 $r^2\sin\theta\,\mathrm{d}r\,\mathrm{d}\theta\,\mathrm{d}\varphi$。绝对可积性允许先算角积分：

$$
\begin{aligned}
\widehat{f}(\xi) &= \int_0^\infty F(r)r^2\,\mathrm{d}r \int_0^{2\pi}\mathrm{d}\varphi \int_0^\pi e^{-2\pi i r\rho\cos\theta}\sin\theta\,\mathrm{d}\theta \\
&= 2\pi\int_0^\infty F(r)r^2\left(\int_{-1}^1 e^{-2\pi i r\rho s}\,\mathrm{d}s\right)\mathrm{d}r \\
&= 4\pi\int_0^\infty F(r)r^2\frac{\sin(2\pi r\rho)}{2\pi r\rho}\,\mathrm{d}r.
\end{aligned}
$$

这就是 (14.5)。要在 $\rho \to 0$ 时取极限，应使用最后一行，而非单独看外面的 $1/\rho$：因 $|\sin u / u| \le 1$，控制函数为可积的 $4\pi|F(r)|r^2$，控制收敛给出零频率的值。$\square$

三维情形尤其方便，因为球面角积分化为正弦。其他维数会自然出现 Bessel 函数，本讲不增加这层记号；关键原则是先识别对称性，再选择坐标。

**例 4.2（球的变换）.** 取 $f = \mathbf{1}_{\{|x| \le R\}}$，$R > 0$。令 $a = 2\pi\rho$，利用

$$
\int_0^R r\sin(ar)\,\mathrm{d}r = -\frac{R\cos(aR)}{a} + \frac{\sin(aR)}{a^2},
$$

得到

$$
\widehat{f}(\xi) = 4\pi\frac{\sin(aR) - aR\cos(aR)}{a^3}, \qquad \rho > 0.
$$

零频率为球的体积 $4\pi R^3/3$。若用 Taylor 展开核对，分子的线性项相消，首项为 $(aR)^3/3$，恰好抵消分母；这个看似奇异的公式实际上连续。

## 5 二维投影读取一条频率直线

设 $f \in \mathcal{S}(\mathbb{R}^2)$，$\theta$ 为单位向量，$\theta^\perp$ 是与它垂直的单位向量，定义线投影

$$
p_\theta(s) = \int_{\mathbb{R}} f(s\theta + t\theta^\perp)\,\mathrm{d}t.
$$

它把每条垂直于 $\theta$ 的直线上的函数值积分。对 $s$ 作一维 Fourier 变换，由 Fubini 和正交变量代换，

$$
\begin{aligned}
\widehat{p_\theta}(\sigma) &= \iint f(s\theta + t\theta^\perp)e^{-2\pi i s\sigma}\,\mathrm{d}t\,\mathrm{d}s \\
&= \int_{\mathbb{R}^2} f(x)e^{-2\pi i x \cdot (\sigma\theta)}\,\mathrm{d}x = \widehat{f}(\sigma\theta).
\end{aligned}
$$

这就是投影切片关系。注意空间中做的是沿直线积分，频域中得到的是沿直线限制；并非空间中截取一条线就得到频谱同一条线。该公式解释了为什么多个方向的投影能够逐步获取二维频谱信息。

## 6 主动推导与练习

### 球坐标中的测度不能省略

径向函数只依赖一个变量，但其积分并不是简单的 $\int_0^\infty F(r)\,\mathrm{d}r$。在三维中，半径 $r$ 附近的薄壳体积约为 $4\pi r^2\,\mathrm{d}r$，所以

$$
\|f\|_{L^1(\mathbb{R}^3)} = 4\pi\int_0^\infty |F(r)|r^2\,\mathrm{d}r, \qquad \|f\|_{L^2(\mathbb{R}^3)}^2 = 4\pi\int_0^\infty |F(r)|^2 r^2\,\mathrm{d}r.
$$

忽略权重 $r^2$，就会把一个三维问题错误地当作一维问题。径向 Fourier 变换虽然最终只剩一个径向积分，其核也必须同时补偿球面上的角向平均。正弦因子和外面的 $2/\rho$ 正是在完成这种补偿，并非把一维公式里的变量改名就能猜出来。

这也解释了零频率核对的价值：任何 $L^1$ 函数都满足 $\widehat{f}(0) = \int f$。因此径向公式在零点必须返回带球面面积因子的总质量；若结果缺少 $4\pi$，大多是球坐标测度或角积分中漏了一步。再用 Gaussian 的自对偶性核对一次，可以同时检查空间与频率两个尺度。

### 投影关系并不是完整重建公式

一个方向的投影只给出二维频谱的一条直线，而直线在二维平面中只有零面积。一般的二维函数不能由单一方向的投影唯一确定。例如取任意 $g \in \mathcal{S}(\mathbb{R}^2)$，沿竖直方向投影 $\partial_{x_2} g$，结果恒为零，因为沿整条竖直线的导数积分只留下两端极限，而两端都为零。因此不同图像可以具有完全相同的某个方向投影。

若能获得所有方向的投影，切片公式会读取所有通过原点的频率直线，才有进一步讨论反演的可能。但反演还需要测度权重、数据一致性和稳定性分析，本讲没有将这些步骤省略后冒称已完成重建。这里真正建立的是一个精确的操作对应：空间线积分，经一维变换，成为二维变换的直线限制。能把这一句话中的每个变量写清楚，就已经掌握了高维 Fourier 几何的一个重要入口。

### 练习 1：椭圆 Gaussian

计算 $f(x_1, x_2) = e^{-\pi(4x_1^2 + 9x_2^2)}$ 的变换，并解释频谱的两个尺度。

**参考解答：**

取 $A = \operatorname{diag}(2, 3)$，$f(x) = e^{-\pi|Ax|^2}$，由 (14.4)，

$$
\widehat{f}(\xi_1, \xi_2) = \frac{1}{6}e^{-\pi(\xi_1^2/4 + \xi_2^2/9)}.
$$

空间中 $x_2$ 方向更窄，频域中 $\xi_2$ 方向更宽。前面的 $1/6$ 是面积缩放，不能以“Gaussian 仍是 Gaussian”为由漏掉。

### 练习 2：三维公式的常数检验

将 $F(r) = e^{-\pi r^2}$ 代入三维径向公式，用一维 Gaussian 变换的导数证明结果为 $e^{-\pi\rho^2}$。

**参考解答：**

一维恒等式 $\int_{\mathbb{R}} e^{-\pi r^2} e^{-2\pi i r\rho}\,\mathrm{d}r = e^{-\pi\rho^2}$ 对 $\rho$ 求导，利用奇偶性得到

$$
-4\pi\int_0^\infty r e^{-\pi r^2}\sin(2\pi r\rho)\,\mathrm{d}r = -2\pi\rho e^{-\pi\rho^2}.
$$

所以该正弦积分等于 $(\rho/2)e^{-\pi\rho^2}$，乘上径向公式的 $2/\rho$ 即得结果。$\rho = 0$ 时由连续性成立。
