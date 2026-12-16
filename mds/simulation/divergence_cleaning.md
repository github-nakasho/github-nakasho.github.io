---
layout: default
title: 発散クリーニング
parent: 数値計算
math: mathjax3
permalink: /simulation/divergence_cleaning
nav_order: 10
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

# 発散クリーニング

MHD 方程式では、磁場の発散はゼロ $$(\nabla \cdot \mathbf{B} = 0)$$ であると仮定しています。
これはマクスウェル方程式からの要請ですが、数値計算を行っていると、この仮定が数値的に満たされなくなることがあります。
ここでは、磁場の発散の対策として [Dedner et al. (2002)](https://doi.org/10.1006/jcph.2001.6961) で提案された、双曲型の発散クリーニング (hyperbolic divergence cleaning) についてまとめています。

## 原理

理想的な MHD の場合、運動方程式は次のように書かれるのでした。

$$
\frac{\partial}{\partial t} (\rho \mathbf{v}) + \nabla \cdot \left\{ \rho \mathbf{v} \mathbf{v} - \frac{1}{4\pi} \mathbf{B} \mathbf{B} + \left(P + \frac{B^2}{8\pi}\right) \mathbf{I} \right\} 
= \mathbf{F} \tag{1}
$$

$$\{\cdots \}$$ の第二項の部分において

$$
\nabla \cdot (\mathbf{B} \mathbf{B}) 
= (\mathbf{B} \cdot \nabla) \mathbf{B} + (\nabla \cdot \mathbf{B}) \mathbf{B} \tag{2}
$$

のように変形することができます。
(2) 式の第一項は磁気張力を表します。
マクスウェル方程式から、$$\nabla \cdot \mathbf{B} = 0$$ から第二項はゼロとなる必要があります。
しかし、数値計算を進めていくにつれて誤差が降り積り、$$\nabla \cdot \mathbf{B} \neq 0$$ となると、磁場に沿った非物理的な力 $$(\nabla \cdot \mathbf{B}) \mathbf{B}$$ が発生することがわかります。
磁気流体要素が不用意に磁力線方向に加速されてしまうため、負の密度や負の圧力が発生する原因となり、計算が停止する恐れがあります。  
そこで、[Dedner et al. (2002)](https://doi.org/10.1006/jcph.2001.6961) では拘束条件 $$\nabla \cdot \mathbf{B} = 0$$ を、一般化されたラグランジュ未定乗数 $$\psi$$ を用いて時間発展方程式に結合させることを考案しました。
具体的には、誘導方程式と拘束条件を、次のように書き換えます。

$$
\frac{\partial \mathbf{B}}{\partial t} + \nabla \times (\mathbf{v} \times \mathbf{B}) + \nabla \psi 
= \mathbf{0} \tag{3}
$$

$$
\mathcal{D}(\psi) + \nabla \cdot \mathbf{B} 
= 0 \tag{4}
$$

ここで $$\mathcal{D}$$ は、任意の線形微分演算子です。
(3) 式の両辺の発散を取ると、$$\frac{\partial}{\partial t}$$ と $$\nabla$$ が可換であることを用いて

$$
\frac{\partial}{\partial t} (\nabla \cdot \mathbf{B}) + \nabla^2 \psi 
= 0 \tag{5}
$$

を得ます。
この両辺に線形微分演算子 $$\mathcal{D}$$ を作用させれば

$$
\frac{\partial}{\partial t} \mathcal{D} (\nabla \cdot \mathbf{B}) + \nabla^2 \mathcal{D} (\psi) 
= 0 \tag{6}
$$

も得ることができます。
さらに (4) 式の両辺を時間偏微分すれば

$$
\frac{\partial}{\partial t} \mathcal{D} (\psi) 
+ \frac{\partial}{\partial t} (\nabla \cdot \mathbf{B}) 
= 0 \tag{7}
$$

となり、(4) 式の両辺に $$\nabla^2$$ を作用させれば

$$
\nabla^2 \mathcal{D} (\psi) + \nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{8}
$$

となります。
(6), (8) 式より

$$
\frac{\partial}{\partial t} \mathcal{D} (\nabla \cdot \mathbf{B}) - \nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{9}
$$

さらに、(5), (7) 式より

$$
\frac{\partial}{\partial t} \mathcal{D} (\psi) - \nabla^2 \psi 
= 0 \tag{10}
$$

とわかります。
(9), (10) 式を比較すると、$$\psi$$ と $$\nabla \cdot \mathbf{B}$$ は、任意の $$\mathcal{D}$$ に対して、同じ方程式を満たすことがわかります。
よって、$$\psi = a \nabla \cdot \mathbf{B} \ (a: 適当な定数)$$ のように書くことができ、$$\psi$$ を通して $$\nabla \cdot \mathbf{B}$$ をコントロールすることができることがわかります。

### $$\mathcal{D} = 0$$ の場合

以降では、様々な形の $$\mathcal{D}$$ について、個別に見ていきましょう。
(9) 式から、$$\nabla \cdot \mathbf{B}$$ は

$$
\nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{11}
$$

のように、磁場の発散が楕円型の方程式を満たすことがわかります。
これはプロジェクション法と等価なものです。

### $$\mathcal{D} = 1/c_p^2$$ の場合

この場合、(9) 式は

$$
\frac{1}{c_p^2} \frac{\partial}{\partial t} (\nabla \cdot \mathbf{B}) - \nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{12}
$$

のように、放物型の方程式となります。
これは拡散方程式であり、$$\nabla \cdot \mathbf{B}$$ は拡散しつつ、減衰することがわかります。
このとき、$$c_p^2$$ が拡散係数を表します。

### $$\mathcal{D} = \frac{1}{c_h^2} \frac{\partial}{\partial t}$$ の場合

この場合、(9) 式は

$$
\frac{1}{c_h^2} \frac{\partial^2}{\partial t^2} (\nabla \cdot \mathbf{B}) - \nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{13}
$$

のように、双曲型の方程式となります。
これは波動方程式であり、$$\nabla \cdot \mathbf{B}$$ の誤差は、減衰することなく速度 $$c_h$$ で空間を伝播していきます。
ここで、$$c_h$$ が伝播速度となります。

### $$\mathcal{D} = \frac{1}{c_h^2} \frac{\partial}{\partial t} + \frac{1}{c_p^2}$$ の場合

これは上述の 2 つの考えを混合させたものです。
このとき、(9) 式は

$$
\frac{1}{c_h^2} \frac{\partial^2}{\partial t^2} (\nabla \cdot \mathbf{B}) + \frac{1}{c_p^2} \frac{\partial}{\partial t} (\nabla \cdot \mathbf{B}) - \nabla^2 (\nabla \cdot \mathbf{B}) 
= 0 \tag{14}
$$

のようになります。
この場合、$$\nabla \cdot \mathbf{B}$$ は、空間中を伝播しつつ、減衰していくような解となります。
純粋な双曲型 (13) 式の場合、停留点 (流体の速度が $$v = 0$$ となる領域) での $$\nabla \cdot \mathbf{B}$$ 誤差がその領域にとどまり、消えることがありません。
逆に、純粋な放物型 (12) 式の場合、局所的に拡散はしますが、伝播することがないため、やはり $$\nabla \cdot \mathbf{B}$$ 誤差が特定の領域にとどまり続ける可能性があります (下図参照)。

![](/assets/images/simulation/divergence_cleaning_01.png)  
放物型の場合。左図の青点の箇所で $$\nabla \cdot \mathbf{B}$$ 誤差が発生した場合。右図は数ステップ後に $$\nabla \cdot \mathbf{B}$$ 誤差が拡散した場合。
拡散の結果、その中間地点での誤差も大きくなり、計算が破綻する可能性がある。  

### 折衷案の採用

よって、[Dedner et al. (2002)](https://doi.org/10.1006/jcph.2001.6961) では、$$\mathcal{D} = \frac{1}{c_h^2} \frac{\partial}{\partial t} + \frac{1}{c_p^2}$$ を採用することを提案しました。
これを (4) 式に用いると

$$
\frac{\partial \psi}{\partial t} + c_h^2 \nabla \cdot \mathbf{B} 
= - \frac{c_h^2}{c_p^2} \psi \tag{15}
$$

となります。
そして (10) 式に用いれば

$$
\frac{\partial^2 \psi}{\partial t^2} + \frac{c_h^2}{c_p^2} \frac{\partial \psi}{\partial t} - c_h^2 \nabla^2 \psi 
= 0 \tag{16}
$$

のように、$$\psi$$ が電信方程式 (telegrapher's equation) に従うことがわかります。
$$c_h$$ が伝播速度、$$c_p^2$$ が拡散係数を表し、$$c_h^2 / c_p^2$$ は減衰率となります。
この方程式を実装すれば、$$\psi \propto \nabla \cdot \mathbf{B}$$ は、その生成点から等方的に広がりながら減衰していきます。

{% include adsense.html %}

## 数値計算への実装

### 流束計算

簡単のため, $$x$$ 方向の 1 次元のみを考えることにしましょう。
修正された誘導方程式 (3) 式は、保存系では

$$
\frac{\partial \mathbf{B}}{\partial t} + \nabla \cdot (\mathbf{v} \mathbf{B} - \mathbf{B} \mathbf{v} + \psi \mathbf{I}) 
= \mathbf{0} \tag{17}
$$

のように書くことができます。
全ての物理量が $$x, t$$ のみに依存すると考えると、$$B_x$$ 成分のフラックスは $$\psi$$ のみで書かれます。
すなわち、$$B_x$$ の時間発展は

$$
\frac{\partial B_x}{\partial t} + \frac{\partial \psi}{\partial x} 
= 0 \tag{18}
$$

のようになります。
さらに (15) 式から、$$y, z$$ の微分をゼロとして

$$
\frac{\partial \psi}{\partial t} + c_h^2 \frac{\partial B_x}{\partial x} 
= - \frac{c_h^2}{c_p^2} \psi \tag{19}
$$

のように、$$\psi$$ の時間発展を決める方程式を書くことができます。
これら 2 つの方程式には、$$\rho, \mathbf{v}, B_y, B_z, E$$ などのその他の物理量が現れません。
これら 2 式は、$$(B_x, \psi)$$ だけの閉じた方程式であることがわかります。
右辺の源泉項を省略し、さらに $$c_h$$ も空間において一様な値を取るとしましょう。
するとこれらは、次の形にまとめることができます。

$$
\frac{\partial}{\partial t} \left( \begin{array}{c}
B_x \\
\psi
\end{array} \right) + \frac{\partial}{\partial x} \left( \begin{array}{c} 
\psi \\
c_h^2 B_x
\end{array}\right)
= \mathbf{0} \tag{20}
$$

このように書くと、保存変数は $$\mathbf{U}_D = (B_x, \psi)^\top$$ であり、フラックスは $$\mathbf{F}_D = (\psi, c_h^2 B_x)^\top$$ であることがわかります。
ヤコビアンは

$$
A 
= \frac{\partial \mathbf{F}_D}{\partial \mathbf{U}_D} 
= \left( \begin{array}{cc}
0 & 1 \\
c_h^2 & 0 
\end{array} \right) \tag{21}
$$

です。
この行列の固有値を $$\lambda$$ とおくと

$$
\mathrm{det} (A - \lambda I) 
= \mathrm{det} \left( \begin{array}{cc} 
-\lambda & 1 \\
c_h^2 & - \lambda
\end{array} \right) 
= \lambda^2 - c_h^2 
= 0 \ \Longrightarrow \ 
\lambda_\pm 
= \pm c_h \tag{22}
$$

のようになります。
そしてこの行列の左固有ベクトル $$\boldsymbol{\ell} = (\ell_1, \ell_2)$$ は

$$
\boldsymbol{\ell} A 
= (\ell_1, \ell_2) \left( \begin{array}{cc}
0 & 1 \\
c_h^2 & 0 
\end{array} \right) 
= (\ell_2 c_h^2, \ell_1) 
= \lambda_\pm (\ell_1, \ell_2) \tag{23}
$$

として求めることができます。
第 2 成分から $$\ell_1 = \lambda_\pm \ell_2$$ ですが、$$\ell_2 = 1$$ のように規格化すれば、$$\boldsymbol{\ell}_\pm = (\pm c_h, 1)$$ のように求めることができます。
ここで $$\boldsymbol{\ell}_\pm$$ は、固有値 $$\lambda_\pm = \pm c_h$$ に対応する左固有ベクトルです。
これらより、特性変数が

$$
w_+ 
= c_h B_x + \psi, \quad w_- 
= - c_h B_x + \psi \tag{24}
$$

となります。
ここで $$w_\pm$$ はそれぞれ、$$\lambda_\pm$$ に対応する特性変数です。
(24) 式を逆に解くことで

$$
B_x 
= \frac{w_+ - w_-}{2c_h}, \quad \psi 
= \frac{w_+ + w_-}{2} \tag{25}
$$

と計算することができます。
$$w_+$$ は $$\lambda_+ = c_h$$ に対応する特性変数であることから、流束を定義する面を挟んで $$x < 0$$ 側から $$x>0$$ 側に流れる量であることがわかります。
逆に $$w_-$$ は $$\lambda_- = -c_h$$ に対応する特性変数であるため、$$x>0$$ 側から $$x<0$$ 側に流れる量を表します。
[HLLD 法](/simulation/hlld)などのリーマン解法計算に用いられる左側 (L) と右側 (R) の物理量に対応させて書くことで、境界面上 $$(i+1/2)$$ での状態を導くことができます。

$$
B_{x, i+1/2}
= \frac{(\psi_\mathrm{L} + c_h B_{x, \mathrm{L}}) - (\psi_\mathrm{R} + c_h B_{x, \mathrm{R}})}{2 c_h} 
= \frac{1}{2} (B_{x, \mathrm{L}} + B_{x, \mathrm{R}}) - \frac{1}{2c_h} (\psi_\mathrm{R} - \psi_\mathrm{L}) \tag{26}
$$

$$
\psi_{i+1/2}
= \frac{(\psi_\mathrm{L} + c_h B_{x, \mathrm{L}}) + (\psi_\mathrm{R} + c_h B_{x, \mathrm{R}})}{2} 
= \frac{1}{2} (\psi_\mathrm{L} + \psi_\mathrm{R}) - \frac{c_h}{2} (B_{x, \mathrm{R}} - B_{x, \mathrm{L}}) \tag{27}
$$

これらを用いて、フラックスを $$F_{B_x} = \psi_{i+1/2}, F_\psi = c_h^2 B_{x, i+1/2}$$ とすることで、拡張された MHD 方程式の計算を行うことができます。
残りの部分に関しては、[HLLD 法](/simulation/hlld)などの既存の解法をそのまま使うことができます。

### 源泉項の取り扱い

ここまで、(19) 式の源泉項については無視してきましたが、逆に今度は空間微分の方を無視してみましょう。
すると

$$
\frac{\partial \psi}{\partial t} 
= - \frac{c_h^2}{c_p^2} \psi \tag{28}
$$

のようになります。
$$c_h^2 / c_p^2$$ が時間に依存せず一定であるとすると、この解は $$\psi \propto \exp \left\{ - (c_h^2 / c_p^2) t \right\}$$ のように、時間と共に減衰する解となります。
先ほどのフラックスと合わせて、この源泉項による効果の部分を分けて計算する演算子分割法 (operator splitting) により、発散クリーニングを実装します。
既存のコードにほとんど手を入れることなく、実装する簡単さもあり、この手法は現在も多く利用されています。

### $$c_h, c_p$$ の取り扱い

まずは、$$c_h$$ の決め方についてです。
慣習的には、追加の時間ステップ制約が生じないような、最大値を取ります。
CFL 条件による定数を $$C_\mathrm{CFL} \in [0, 1]$$ とすると

$$
c_h 
= \frac{C_\mathrm{CFL} \Delta x_\mathrm{min}}{\Delta t} \tag{29}
$$

のように計算を行います。
$$c_p$$ については、移流と減衰の効果の比を $$c_r = c_p^2 / c_h$$ として、この $$c_r$$ に適当な値を入れることにします。
[Dedner et al. (2002)](https://doi.org/10.1006/jcph.2001.6961) では、$$c_r = 0.18$$ という値が推奨されています。
しかし論文では、計算結果は $$c_r$$ の値には鈍感であるとも主張しています。
(28) 式から $$\psi \propto \exp \left\{ - (c_h^2 / c_p^2) \Delta t \right\}$$ とするとき、$$c_h^2 / c_p^2 = c_h / c_r$$ は時間に対して一定であると仮定しています。
しかし、$$c_r$$ を適当なパラメータとして一定としても、(29) 式のように計算される $$c_h$$ は $$\Delta t$$ に依存しており、時間に対して一定ではありません。
この不整合が、$$\nabla \cdot \mathbf{B}$$ 誤差の蓄積を生み出すとも言われています。

## 発散クリーニングを巡る論争

[Balsara & Kim (2004)](https://doi.org/10.1086/381051) は、この発散クリーニング手法の短所を見つけた初期の論文です。
この論文では超新星駆動の星間物質乱流の磁気流体計算を行い、スカラーとベクトルの発散クリーニングをベースとした 3 種の手法と、[CT 法](/simulation/ct)の計算比較を実施しました。
[CT 法](/simulation/ct)を用いた計算では、磁場のエネルギーは単調に増加します。
しかし、3 つの発散クリーニング手法では、ダイナモ成長期に磁場エネルギーの強い増減の時間変動を生じることを示しました。
この現象は、発散クリーニング手法がポアソン方程式 (楕円型の方程式) に基づくことによる、非局所性によるものであると論じています。  
また、最近では [Tomida et al. (2026)](https://iopscience.iop.org/article/10.3847/1538-4365/ae8785) が [CT 法](/simulation/ct)と発散クリーニング手法の系統的な比較を行いました。
発散クリーニング手法では、強磁場領域で生じた $$\nabla \cdot \mathbf{B}$$ 誤差が等方的に伝播することで、弱磁場領域に非物理的な磁場を生み出してしまうことを指摘しています。
この誤差は解像度を上げても基本的に消すことはできず、その他のパラメータを最適化しても本質的な解決にはならないとしています。  
逆に「発散クリーニングでも十分解ける」とする研究もあります。
例えば、[Pakmor et al. (2026)](https://doi.org/10.48550/arXiv.2607.06660) では、[AREPO](https://arepo-code.org/wp-content/userguide/index.html)・[Athena++](https://www.athena-astro.app/)・[Ramses](https://ramses-organisation.readthedocs.io/en/latest/index.html) で、[CT 法](/simulation/ct)や発散クリーニング手法の比較を行いました。
テスト問題として、弱磁場を伴う亜音速乱流を解いたところ、十分な解像度では全ての手法でダイナモ的な指数的な磁場増幅が見られました。
少しの差は見られるものの、それらは数値拡散の違いで説明できるとしています。
しかし、[Tomida et al. (2026)](https://iopscience.iop.org/article/10.3847/1538-4365/ae8785) で扱った局在化した強磁場と、[Pakmor et al. (2026)](https://doi.org/10.48550/arXiv.2607.06660) の一様な弱磁場からのダイナモでは、状況が大きく異なります。
[Tomida et al. (2026)](https://iopscience.iop.org/article/10.3847/1538-4365/ae8785) で示されたように、磁場強度の強弱の空間的なコントラストが大きい場合には、発散クリーニング手法では計算が破綻すると考えるのが良いでしょう。

{: .note}
大学院生時代、私もこの [Dedner et al. (2002)](https://doi.org/10.1006/jcph.2001.6961) の手法を自分で実装し、計算を行っていたものです。大学院生だった私は、合宿型のとある研究会に参加しました。研究会に参加している先生方と一緒に大浴場にも行き、磁気流体計算のプロの研究者の方々とも何気ない雑談をしていました。するとある研究者の方から、次のような助言をいただきました。  
「[Dedner et al. (2002)]((https://doi.org/10.1006/jcph.2001.6961)) の手法は良くない。例えば超新星残骸のような問題をこの手法で解くと、計算結果は普通に解けているように見える。しかしこの計算された密度場や磁場から超新星残骸のスペクトルを計算すると、観測を全然再現しないスペクトルになる。やはりあの手法は $$\nabla \cdot \mathbf{B}$$ の誤差をある程度は許容してしまうので、シンクロトロン放射などを出す磁場と宇宙線からの電磁波のスペクトルはメチャクチャになってしまうんだ」  
そのお言葉をいただいた私はひどく納得し、それ以来 [CT 法](/simulation/ct)を実装するように努力しました。研究会での何気ない会話が研究を推し進めるという、良い経験をしたのでした (結局、私の研究は上手く行きませんでしたが...)。

## 参考文献

[1] [Dedner et al., 2002, "Hyperbolic Divergence Cleaning for the MHD Equations"](https://doi.org/10.1006/jcph.2001.6961)  
[2] [Balsara & Kim, 2004, "A Comparison between Divergence-Cleaning and Staggered-Mesh Formulations for Numerical Magnetohydrodynamics"](https://doi.org/10.1086/381051)  
[3] [Tomida et al., 2026, "Systematic Comparison between Constrained Transport and Mixed Divergence Cleaning Methods for Astrophysical Magnetohydrodynamic Simulations"](https://doi.org/10.3847/1538-4365/ae8785)  
[4] [Pakmor et al., 2026, "A comparison of numerical schemes for driven subsonic MHD turbulence"](https://doi.org/10.48550/arXiv.2607.06660)  
[5] [松本倫明, 大須賀健, 須佐元, "輻射電磁流体シミュレーションの基礎"](https://link.amazon/B0hJlndHY)  

{% include adsense.html %}