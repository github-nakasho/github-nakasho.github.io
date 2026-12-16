---
layout: default
title: シューティング法
parent: 数値計算
math: mathjax3
permalink: /simulation/shooting
nav_order: 11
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

# シューティング (shooting) 法 

線形微分方程式の固有値と固有関数を、ルンゲ・クッタ積分サブルーチンを用いたシューティング法で求めることを考えましょう。

## シューティング法の考え方

シューティング法では、端点から中間点まで数値積分を行います。
一方の端点から中間点まで数値積分した結果と、他方の端点から中間点まで数値積分した結果が一致するように、固有値をパラメータとして更新していくというものです。

![](/assets/images/simulation/shooting_01.png)  
シューティング法の考え方。端点である $$x_1$$ と $$x_2$$ から、中間点である $$x_\mathrm{mid}$$ まで積分を行う。この 2 つの結果が一致するように、固有値などのパラメータを更新する。

## 例題: [ルジャンドル関数](/math/legendre)

線形微分方程式の固有値問題の例題として、[ルジャンドル関数](/math/legendre)を取り上げてみましょう。
[ルジャンドル関数](/math/legendre)の満たす微分方程式は、次のように書かれます。

$$
\frac{d}{dx} \left\{ (1-x^2) \frac{dP(x)}{dx}\right\} + \left( \lambda - \frac{m^2}{1-x^2}\right) P(x) 
= 0 \tag{1}
$$

ここに、$$x = \cos \theta$$ であり、$$m$$ は正の整数、$$\lambda$$ は求めたい固有値です。
この微分方程式の解のうち、$$x = \pm 1$$ で正則であるものを、境界値固有値問題として数値的に求めていきます。  
まず $$x \rightarrow -x$$ のようにしても、(1) 式の形は変わりません。
よって $$P(-x) = \pm P(x)$$ であるような関数を、$$0 \leq x \leq 1$$ の範囲で積分して求めれば十分でしょう。
したがって、この例題の場合、数値計算における固有関数の境界は $$x = 0, 1$$ とにおくことができます。
また固有関数の振幅は不定であるけれども、方程式自体は線形であるため、規格化条件 ($$P=1$$ や $$\frac{dP}{dx}=1$$ など) を $$x=0$$ で与えるものとします。  
(1) 式の第二項では、分母に $$1-x^2$$ が入っています。
よって $$x = 1$$ 近傍での数値的に特異な振る舞いを和らげるために

$$
P(x) 
= (1-x^2)^{m/2} y(x) \tag{2}
$$

として、微分方程式を書き換えることにします。
すると

$$
\frac{dP}{dx} 
= \frac{m}{2} (1-x^2)^{m/2-1} (-2x) y + (1-x^2)^{m/2} y' 
= -mx (1-x^2)^{m/2-1} y + (1-x^2)^{m/2} y' 
$$

$$
\begin{aligned}
\frac{d}{dx} \left\{ (1-x^2) \frac{dP}{dx} \right\} 
&= \frac{d}{dx} \left\{ - mx(1-x^2)^{m/2} y + (1-x^2)^{m/2+1} y' \right\} \notag \\
&= -m(1-x^2)^{m/2}y - mx \frac{m}{2} (1-x^2)^{m/2-1} (-2x) - mx (1-x^2)^{m/2} y' \notag \\
& \qquad + \left( \frac{m}{2} + 1\right) (1-x^2)^{m/2} (-2x) y' + (1-x^2)^{m/2+1} y''
\end{aligned}
$$

より

$$
(1-x^2) \frac{d^2 y}{dx^2} - 2(1+m) x \frac{dy}{dx} + \{\lambda - m (m+1)\} y 
= 0 \tag{3}
$$

となります。
したがって、$$y_1 = y, y_2 = \frac{dy_1}{dx}$$ とすれば、この 2 階の微分方程式は

$$
\frac{dy_1}{dx} 
= y_2, \quad \frac{dy_2}{dx} 
= - \frac{\lambda - m (m+1)}{1-x^2} y_1 + \frac{2(m+1)}{1-x^2} x y_2 \tag{4}
$$

のような、連立の線形微分方程式となります。
これらはまた

$$
\frac{d}{dx} \left( \begin{array}{c} 
y_1 \\
y_2
\end{array}\right) 
= \left( \begin{array}{cc} 
0 & 1 \\
- \frac{\lambda - m(m+1)}{1-x^2} & \frac{2(m+1)}{1-x^2} x 
\end{array} \right) \left( \begin{array}{c}
y_1 \\
y_2 
\end{array} \right) \ \Longrightarrow \ \frac{d \mathbf{y}}{dt} = A(x) \mathbf{y} \tag{5}
$$

のように、ベクトル $$\mathbf{y} = (y_1, y_2)$$ と係数行列 $$A(x)$$ を用いて書くこともできます。

## 両端からの積分

これをまず、ルンゲ・クッタ法を用いて $$x = 0$$ から数値積分することを考えましょう。
$$P(-x) = P(x)$$ のような偶パリティのとき、$$x = 0$$ で

$$
y_2 
= \frac{dy_1}{dx} 
= 0 \tag{6}
$$

であり、$$P(-x) = - P(x)$$ のような奇パリティのときには

$$
y_1 
= P(0)
= 0 \tag{7}
$$

となります。
よって $$x = 0$$ における規格化条件および境界条件として

* 偶パリティのとき: $$y_1 = 1, y_2 = 0$$
* 奇パリティのとき: $$y_1 = 0, y_2 = 1$$

を用いれば良いとわかります。
これら $$x=0$$ での条件を積分の初期値として考えましょう。
また固有値 $$\lambda$$ をパラメータと扱い、適当な数値を与えることで、微分方程式 (4) を $$x =0$$ から数値的に積分することができます。  
次に、$$x = 1$$ から数値的に積分することを考えます。
ただし、ここでも微分方程式には $$1/(1-x^2)$$ がかかっており、$$x = 1$$ から数値的に積分を実行するのは困難です。
そこで $$\epsilon$$ を小さな正の値として、$$x = 1-\epsilon$$ から数値積分を実行するようにしましょう。
$$z = 1-x$$ として、$$z = 0$$ の近傍での正則な解を

$$
y 
= y_1 
= a_0 + a_1 z + a_2 z^2 + \cdots 
= \sum_{i=0}^\infty a_i z^i \tag{8}
$$

のように展開することにします。
このとき

$$
\frac{d}{dx} 
= - \frac{d}{dz}, \quad \frac{d^2}{dx^2} 
= \frac{d^2}{dz^2}, \quad 1-x^2 
= 1 - (1-z)^2 
= z (2 - z)
$$

より、(3) 式から

$$
\begin{aligned}
& z (2-z) \frac{d^2}{dz^2} \sum_{i=0}^\infty a_i z^i + 2 (1 + m) (1-z) \frac{d}{dz} \sum_{i=0}^\infty a_i z^i + \{\lambda - m (m+1) \} \sum_{i=0}^\infty a_i z^i 
= 0 \notag \\
\Longrightarrow & z (2-z) \sum_{i=2}^\infty i (i-1) a_i z^{i-2} + 2 (1 + m) (1-z) \sum_{i=1}^\infty i a_i z^{i-1} + \{\lambda - m (m+1) \} \sum_{i=0}^\infty a_i z^i 
= 0 \notag \\
\Longrightarrow & \sum_{i=2}^\infty i (i-1) a_i (2 z^{i-1} - z^i) + 2 (1 + m) \sum_{i=1}^\infty i a_i (z^{i-1} - z^i) + \{\lambda - m (m+1) \} \sum_{i=0}^\infty a_i z^i 
= 0
\end{aligned}
$$

のようになります。
$$z^n$$ の項の係数について考えましょう。
$$z^i$$ の項からは $$i = n$$ が、そして $$z^{i-1}$$ の項からは $$i = n+1$$ が寄与することに注意すると

$$
\begin{aligned}
&2 (n+1) n a_{n+1} - n (n-1) a_n + 2 (1+m) (n+1) a_{n+1} - 2(1 + m) n a_n +  \{\lambda - m (m+1) \} a_n \notag \\
&= 2 (n+1) (n + m + 1) a_{n+1} + [\{\lambda - m (m+1) \} - n (n-1) - 2 (1 + m) n] a_n 
= 0
\end{aligned}
$$

$$a_n$$ の係数の角括弧部分は

$$
\begin{aligned}
[\cdots ] 
&= \lambda - m (m+1) - n (n-1) - 2 (1 + m) n 
= \lambda - n^2 - 2mn - m^2 - n - m \notag \\
&= \lambda - (n + m) (n + m + 1) 
\end{aligned}
$$

のように整理されます。
以上より

$$
a_{n+1} 
= - \frac{\lambda - (n+m) (n+m+1)}{2 (n + 1) (n+m+1)} a_n \tag{9}
$$

のように、一般項の漸化式が得られます。
特に $$n = 0$$ では

$$
a_1 
= \frac{\lambda - m (m+1)}{2 (m+1)} a_0 \tag{10}
$$

そして、$$n = 1$$ のときは

$$
a_2 
= - \frac{\lambda - (m + 1) (m + 2)}{4 (m + 2)} a_1 \tag{11}
$$

が成り立ちます。  
$$a_0$$ ($$z = 0$$ での振幅) と固有値 $$\lambda$$ とを任意のパラメータと考え、適当な数値を与えれば、$$x = 1 - \epsilon$$ における $$y_1, y_2$$ の値が得られるため、微分方程式 (4) を $$1 - \epsilon$$ から数値的に積分することができます。
$$a_0, \lambda$$ を任意のパラメータとして、$$x = 0$$ と $$x = 1 - \epsilon$$ から積分を行い、ある適当な中間点まで (4) 式を数値的に積分したときの解を、それぞれ $$\mathbf{y}^0 (\lambda, a_0) = (y_1^0 (\lambda, a_0), y_2^0 (\lambda, a_0)), \mathbf{y}^{1-\epsilon} (\lambda, a_0) = (y_1^{1-\epsilon} (\lambda, a_0), y_2^{1-\epsilon} (\lambda, a_0))$$ のように書くことにしましょう。
すると、求める固有値と固有関数は

$$
\mathbf{y}^0 (\lambda, a_0) 
= \mathbf{y}^{1-\epsilon} (\lambda, a_0) \ \Longrightarrow \ 
\mathbf{D} (\lambda, a_0) 
\equiv \mathbf{y}^0 (\lambda, a_0) - \mathbf{y}^{1-\epsilon} (\lambda, a_0) 
=0 \tag{12}
$$

を満たす $$(\lambda, a_0)$$ を決めることで、求めることができます。
このパラメータの組み $$(\lambda, a_0)$$ は、例えばニュートン法などを用いて求めることができます。
推測値と真の値とをそれぞれ $$(\tilde{\lambda}, \tilde{a}_0), (\lambda, a_0)$$ のように書き、さらに真の値からの推測値のズレを $$(\delta\lambda, \delta a_0)$$ とすると

$$
\begin{align}
0 
&= \mathbf{D} (\lambda, a_0) 
= \mathbf{D} (\tilde{\lambda} + \delta \lambda, \tilde{a}_0 + \delta a_0) 
\simeq \mathbf{D} (\tilde{\lambda}, \tilde{a}_0) + \frac{\partial \mathbf{D}}{\partial \lambda} \delta \lambda + \frac{\partial \mathbf{D}}{\partial a_0} \delta a_0 \notag \\
&= \mathbf{D} (\tilde{\lambda}, \tilde{a}_0) + B \left( \begin{array}{c} 
\delta \lambda \\
\delta a_0
\end{array} \right) \tag{13}
\end{align}
$$

のようになります。
ここで $$B$$ は $$\frac{\partial \mathbf{D}}{\partial \lambda}, \frac{\partial \mathbf{D}}{\partial a_0}$$ から計算される行列です。
例えば $$\lambda = \lambda_0 \pm \delta$$ ($$\delta$$ は適当に与えられた小さな値) として $$\mathbf{D} (\lambda_0 \pm \delta, a_0)$$ を計算し

$$
\frac{\partial \mathbf{D}}{\partial \lambda} 
\approx \frac{\mathbf{D} (\lambda_0 + \delta, a_0) - \mathbf{D} (\lambda_0 - \delta, a_0)}{2\delta} \tag{14}
$$

のように数値微分を用いて計算します。
このようにして計算された行列 $$B$$ と (13) 式から

$$
\left( \begin{array}{c}
\delta \lambda \\
\delta a_0 
\end{array} \right) 
= - B^{-1} \mathbf{D} (\tilde{\lambda}, \tilde{a}_0) \tag{15}
$$

のようにして、$$(\delta \lambda, \delta a_0)$$ を計算します。
そして新しい推測値を $$(\tilde{\lambda}, \tilde{a}_0) + (\delta \lambda, \delta a_0) \rightarrow (\tilde{\lambda}, \tilde{a}_0)$$ のように更新し、上述の手順を繰り返すことで、$$\vert \mathbf{D} (\tilde{\lambda}, \tilde{a}_0) \vert$$ が十分小さくなるのような $$(\tilde{\lambda}, \tilde{a}_0)$$ を、真の値 $$(\lambda, a_0)$$ として求めます。

{% include adsense.html %}