---
layout: default
title: 緩和法
parent: 数値計算
math: mathjax3
permalink: /simulation/relaxation
nav_order: 12
---

{: .no_toc }

<details open markdown="block">
  <summary>
    Table of contents
  </summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

{% include adsense.html %} 

# 緩和法

簡単な境界値固有値問題を数値的に解くことを考えましょう。
例えば、線形の微分方程式

$$
\frac{d^2y}{dx^2} + \lambda y 
= 0 \tag{1}
$$

を領域 $$0 \leq x \leq 1$$ において積分するとします。
このとき、境界条件

$$
y(x=0) 
= y(x=1) 
= 0 \tag{2}
$$

を満たすような固有値 $$\lambda$$ を求めましょう。
ここで、$$\lambda \geq 0$$ とします。
微分方程式 (1) を積分する方法はたくさんありますが、ここでは特に緩和法 (relaxation method) を考えていくことにします。
まず、(1) 式を

$$
y_1 
= y, \quad
y_2 
= \frac{dy_1}{dx} \tag{3}
$$

を用いて書き換えましょう。
すると

$$
\frac{dy_2}{dx} 
= - \lambda y_1 \tag{4}
$$

のようになります。
これはさらに

$$
\frac{d\mathbf{y}}{dx} 
= A \mathbf{y}, \quad \mathbf{y} 
= \left( \begin{array}{c}
y_1 \\
y_2 \end{array} \right), \quad A 
= \left( \begin{array}{cc}
0 & 1 \\
-\lambda & 0 \end{array} \right) \tag{5}
$$

のように書くこともできます。
線形微分方程式をこのように書いたとき、係数行列 $$A$$ は一般に $$x$$ と $$\lambda$$ の関数となります。  
(5) 式を差分化するにあたって、積分領域 $$0 \leq x \leq 1$$ を $$N$$ 分割して

$$
x_0 
= 0 < x_1 < x_2 < \cdots < x_{N-2} < x_{N-1} < x_N 
= 1 \tag{6}
$$

などのようにします。
そして 

$$
\mathbf{y}(x_0 = 0) = \mathbf{y}_0, \quad
\mathbf{y}(x_1) = \mathbf{y}_1, \quad
\mathbf{y}(x_2) = \mathbf{y}_2, \cdots
\mathbf{y}(x_{N-2}) = \mathbf{y}_{N-2}, \quad
\mathbf{y}(x_{N-1}) = \mathbf{y}_{N-1}, \quad
\mathbf{y}(x_{N}) = \mathbf{y}_{N} \tag{7}
$$

とします。
微分方程式 (5) の差分化として

$$
\frac{\mathbf{y}_{j+1} - \mathbf{y}_j}{x_{j+1} - x_j} 
= \alpha A_{j+1} \mathbf{y}_{j+1} + (1- \alpha) A_j \mathbf{y}_j 
= \alpha A_{j+1} \mathbf{y}_{j+1} + \beta A_j \mathbf{y}_j \tag{8}
$$

のようにします。
ここで $$\beta = 1 - \alpha, 0 \leq \alpha \leq 1$$ ですが、ここでは簡単のために $$\alpha = 0.5$$ とします。
この差分式から、漸化式

$$
S_j \mathbf{y}_{j+1} + T_j \mathbf{y}_j 
= \mathbf{0} \tag{9}
$$

を得ます。
ここで

$$
S_j 
= I - \Delta x_j \alpha A_{j+1}, \quad 
T_j 
= - I - \Delta x_j \beta A_j \quad (\Delta x_j 
= x_{j+1} - x_j) \tag{10}
$$

です。
途中、$$I$$ は単位行列であり、$$j = 0, 1, \dots, N-2, N-1$$ です。
また、(2) 式の境界条件は

$$
y_{1, 0} = 0, \quad y_{1, N} = 0 \tag{11}
$$

で与えられます。
線型方程式の数値積分を行うにあたって、規格化条件が必要となります。
ここでは、その規格化条件を

$$
y_{2, N} = 1 \tag{12}
$$

で与えることにします。
境界条件 (11) 式は、形式的に

$$
G_0 \mathbf{y}_0 = 0, \quad G_N \mathbf{y}_N = 0, \quad (G_0 = G_N = (1, 0)) \tag{13}
$$

のように書くことができます。
同様に、規格化条件 (12) 式は

$$
F_N \mathbf{y}_N = 1, \quad (F_N = (0, 1)) \tag{14}
$$

と書けます。
今の問題の場合、(9), (13) 式を行列を使って形式的に表すと、次のようになります。

$$
\left( \begin{array}{ccccccc}
G_0 & & & & & & \\
T_0 & S_0 & & & & & \\
 & T_1& S_1& & & & \\
 & & & \ddots & & & \\
 & & & & T_{N-2}& S_{N-2}& \\
 & & & & & T_{N-1}& S_{N-1}\\
 & & & & & & G_{N}
\end{array} \right) \left( \begin{array}{c} 
\mathbf{y}_0 \\
\mathbf{y}_1 \\
\mathbf{y}_2 \\
\ldots \\
\mathbf{y}_{N-2} \\
\mathbf{y}_{N-1} \\
\mathbf{y}_{N} 
\end{array} \right) 
\equiv W(\lambda) \mathbf{Y} 
= \left( \begin{array}{c} 
0 \\
\mathbf{0} \\
\mathbf{0} \\
\ldots \\
\mathbf{0} \\
\mathbf{0} \\
0 
\end{array} \right) \tag{15}
$$

良く知られているように、線型方程式 (15) は $$\mathrm{det} W(\lambda) = 0$$ でない限り $$\mathbf{Y} = \mathbf{0}$$ 以外の解を持ち得ません。
$$\mathbf{Y} = \mathbf{0}$$ 以外の意味のある解は、$$\mathrm{det} W(\lambda) = 0$$ であるような特別な $$\lambda$$ の値のときのみ可能です。
このことから、固有値 $$\lambda$$ を決定することができます。
そして、それぞれの固有値 $$\lambda$$ について (15) 式を解き、規格化条件 (12) 式のもとで固有関数 $$\mathbf{Y} (\lambda)$$ を求めることができます。  
通常、行列 $$W(\lambda)$$ の次元が大きい場合、代数方程式 $$\mathrm{det} W(\lambda) = 0$$ を解くのは困難です。
ここでは、漸化式 (9) を用いて固有値問題 $$\mathrm{det} W(\lambda) = 0$$ を解き、固有関数 $$\mathbf{Y} (\lambda)$$ を求めてみましょう。  
$$\lambda$$ をパラメータと考えると、漸化式 (9)、$$x = 0$$ での境界条件 (11) 式、$$x=1$$ での規格化条件 (12) 式をまとめて、行列で形式的に表すことにしましょう。

$$
\left( \begin{array}{ccccccc}
G_0 & & & & & & \\
T_0 & S_0 & & & & & \\
 & T_1& S_1& & & & \\
 & & & \ddots & & & \\
 & & & & T_{N-2}& S_{N-2}& \\
 & & & & & T_{N-1}& S_{N-1}\\
 & & & & & & F_{N}
\end{array} \right) \left( \begin{array}{c} 
\mathbf{y}_0 \\
\mathbf{y}_1 \\
\mathbf{y}_2 \\
\ldots \\
\mathbf{y}_{N-2} \\
\mathbf{y}_{N-1} \\
\mathbf{y}_{N} 
\end{array} \right) 
= C \mathbf{Y} 
= \left( \begin{array}{c} 
0 \\
\mathbf{0} \\
\mathbf{0} \\
\ldots \\
\mathbf{0} \\
\mathbf{0} \\
1 
\end{array} \right) 
= \mathbf{D} \tag{16}
$$

$$\mathbf{Y} = C^{-1} \mathbf{D}$$ のように、逆行列 $$C^{-1}$$ を計算できれば直接 $$\mathbf{Y}$$ を求めることができます。
しかし、次元が大きい場合には困難であることから、ここでは漸化式を用いて上の連立方程式を解くことを考えましょう。
そのために、さらに行列 $$P_j, Q_j, R_j$$ を次のように定義します。
まず、$$j = 0$$ のとき

$$
Q_0 
= \left( \begin{array}{c} 
G_0 \\
T_0^U
\end{array} \right), \quad R_0 
= \left( \begin{array}{c} 
\mathbf{0} \\
S_0^U
\end{array} \right), \mathbf{0} 
= (0, 0) \tag{17}
$$

のように定義します。
ここで、$$T_0^U, S_0^U$$ はそれぞれ、行列 $$T_0, S_0$$ の上半分です。
$$j = 1, 2, \dots, N-1$$ については

$$
P_j 
= \left( \begin{array}{c} 
T_{j-1}^L \\
\mathbf{0}
\end{array} \right), \quad 
Q_j 
= \left( \begin{array}{c} 
S_{j-1}^L \\
T_j^U
\end{array} \right), \quad 
R_j 
= \left( \begin{array}{c} 
\mathbf{0} \\
S_j^U
\end{array} \right) \tag{18}
$$

のように定義します。
ここで $$T_{j-1}^L, S_{j-1}^L$$ はそれぞれ、行列 $$T_{j-1}, S_{j-1}$$ の下半分を表します。
同様に、$$j=N$$ のときは

$$
P_N 
= \left( \begin{array}{c} 
T_{N-1}^L \\
\mathbf{0}
\end{array} \right), \quad 
Q_N 
= \left( \begin{array}{c} 
S_{N-1}^L \\
F_N
\end{array} \right) \tag{19}
$$

のように定義します。
すると、(16) 式は

$$
\left( \begin{array}{ccccccc}
Q_0 & R_0 & & & & & \\ 
P_1 & Q_1 & R_1 & & & & \\ 
 & P_2 & Q_2 & R_2 & & & \\ 
 &  & \ddots & \ddots & \ddots & & \\ 
 &  &  & P_{N-2} & Q_{N-2} & R_{N-2} & \\ 
 &  &  &  & P_{N-1} & Q_{N-1} & R_{N-1} \\ 
 &  &  &  &  & P_{N} & Q_{N}
\end{array} \right) \left( \begin{array}{c} 
\mathbf{y}_0 \\
\mathbf{y}_1 \\
\mathbf{y}_2 \\
\ldots \\
\mathbf{y}_{N-2} \\
\mathbf{y}_{N-1} \\
\mathbf{y}_N 
\end{array} \right) 
= \left( \begin{array}{c} 
\mathbf{d}_0 \\
\mathbf{d}_1 \\
\mathbf{d}_2 \\
\ldots \\
\mathbf{d}_{N-2} \\
\mathbf{d}_{N-1} \\
\mathbf{d}_N 
\end{array} \right) \tag{20}
$$

のように書くことができます。
ここで

$$
\mathbf{d}_j 
= \left( \begin{array}{c} 
0 \\
0
\end{array} \right) \quad (0 \leq j \leq N-1), \quad \mathbf{d}_N
= \left( \begin{array}{c} 
0 \\
1
\end{array} \right) \tag{21}
$$

です。
係数行列積は三重対角行列なので、漸化式を用いて容易に解くことが可能です。
(20) 式をあらためて漸化式で表すと、$$j=0$$ のとき

$$
Q_0 \mathbf{y}_0 + R_0 \mathbf{y}_1 
= \mathbf{d}_0 \tag{22}
$$

であり、$$j = 1, 2, \dots, N-1$$ では

$$
P_j \mathbf{y}_{j-1} + Q_j \mathbf{y}_j + R_j \mathbf{y}_{j+1} 
= \mathbf{d}_j \tag{23}
$$

のようになり、最後に $$j = N$$ では

$$
P_N \mathbf{y}_{N-1} + Q_N \mathbf{y}_N 
= \mathbf{d}_N \tag{24}
$$

となります。
(22) 式から $$\mathbf{y}_0$$ を消去し、(23) 式の $$j=1$$ の場合に代入しましょう。

$$
\begin{aligned}
&P_1 \mathbf{y}_0 + Q_1 \mathbf{y}_1 + R_1 \mathbf{y}_{2} 
= P_1 (Q_0^{-1} \mathbf{d}_0 - Q_0^{-1} R_0 \mathbf{y}_1) + Q_1 \mathbf{y}_1 + R_1 \mathbf{y}_{2} 
= \mathbf{d}_1 \notag \\
&\Longrightarrow \ 
(Q_1 - P_1 Q_0^{-1} R_0) \mathbf{y}_1 + R_1 \mathbf{y}_2 
= \mathbf{d}_1 - P_1 Q_0^{-1} \mathbf{d}_0 
\end{aligned}
$$

ここで

$$
\tilde{Q}_1 
\equiv Q_1 - P_1 Q_0^{-1} R_0, \quad \tilde{\mathbf{d}}_1 
\equiv \mathbf{d}_1 - P_1 Q_0^{-1} \mathbf{d}_0 \tag{25}
$$

のように定義することで

$$
\tilde{Q}_1 \mathbf{y}_1 + R_1 \mathbf{y}_2 
= \tilde{\mathbf{d}}_1 \tag{26}
$$

となります。
同じ操作を $$2 \leq j \leq N-1$$ について繰り返せば

$$
\tilde{Q}_j \mathbf{y}_j + R_j \mathbf{y}_{j+1} 
= \tilde{\mathbf{d}}_j \tag{27}
$$

のようになります。
ここで

$$
\tilde{Q}_j 
\equiv Q_j - P_j \tilde{Q}_{j-1}^{-1} R_{j-1}, \quad \tilde{\mathbf{d}}_j 
= \mathbf{d}_j - P_j \tilde{Q}_{j-1}^{-1} \tilde{\mathbf{d}}_{j-1} \tag{28}
$$

です。
特に $$j = N-1$$ のときは

$$
\tilde{Q}_{N-1} \mathbf{y}_{N-1} + R_{N-1} \mathbf{y}_{N} 
= \tilde{\mathbf{d}}_{N-1} \tag{29}
$$

となります。
また $$j =N$$ の場合には

$$
P_N \mathbf{y}_{N-1} + Q_N \mathbf{y}_N 
= \mathbf{d}_N 
= \left( \begin{array}{c} 
0 \\
1
\end{array} \right) \tag{30}
$$

です。
(29) 式より

$$
\mathbf{y}_{N-1} 
= \tilde{Q}_{N-1}^{-1} \tilde{\mathbf{d}}_{N-1} - \tilde{Q}_{N-1}^{-1} R_{N-1} \mathbf{y}_N
$$

これを (30) 式に代入すれば

$$
\begin{aligned}
& P_N \tilde{Q}_{N-1}^{-1} \tilde{\mathbf{d}}_{N-1} - P_N \tilde{Q}_{N-1}^{-1} R_{N-1} \mathbf{y}_N + Q_N \mathbf{y}_N 
= \mathbf{d}_N \notag \\
& \Longrightarrow \ (Q_N - P_N \tilde{Q}_{N-1}^{-1} R_{N-1}) \mathbf{y}_N 
= \mathbf{d}_N - P_N \tilde{Q}_{N-1}^{-1} \tilde{\mathbf{d}}_{N-1} 
\end{aligned}
$$

となります。
(28) 式の定義を用いれば

$$
\tilde{Q}_{N} \mathbf{y}_N 
= \tilde{\mathbf{d}}_N \ \Longrightarrow \ 
\mathbf{y}_N 
= \tilde{Q}_{N}^{-1} \tilde{\mathbf{d}}_N \tag{31}
$$

のようになります。
$$0 \leq j \leq N-1$$ については、漸化式 (27) から

$$
\mathbf{y}_j 
= - \tilde{Q}_{j}^{-1} R_j \mathbf{y}_{j+1} + \tilde{Q}_{j}^{-1} \tilde{\mathbf{d}}_j \tag{32}
$$

を用いて求めることができます。
ここで、規格化条件より $$\mathbf{d}_N \neq \mathbf{0}$$ であるから $$\tilde{\mathbf{d}}_N \neq \mathbf{0}$$ となります。
よって、一般に $$\mathbf{y}_j \neq \mathbf{0}$$ となる解が数値的に求められます。
(32) 式を計算するには、行列 $$\tilde{Q}_{j}^{-1}, \tilde{Q}_{j}^{-1} R_j$$ を、$$j = 0, 1, \dots, N$$ について計算すれば良いことがわかります。
さて、このようにして計算された $$\mathbf{y}_j$$ はパラメータ $$\lambda$$ の関数であり、任意の $$\lambda$$ について求めることができます。
しかしながら、(16) 式を作るときに、$$j = N$$ での境界条件 $$y_{1, N} = 0$$ を用いていないため、このようにして求められた $$\mathbf{y}_N$$ がこの境界条件を見たいしているとは限りません。
したがって、固有値 $$\lambda$$ は $$j = N$$ での境界条件

$$
D(\lambda) 
\equiv y_{1, N} (\lambda) 
= 0 \tag{33}
$$

を満たす $$\lambda$$ として求めることができます。
そしてこのときの $$\mathbf{y}_j$$ が、固有関数となります。
これは、ニュートン法などにより求めることができます。

{% include adsense.html %}