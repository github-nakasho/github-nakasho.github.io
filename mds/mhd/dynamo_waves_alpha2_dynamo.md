---
layout: default
title: ダイナモ波と α² ダイナモ 
parent: ダイナモ
grand_parent: 宇宙磁気流体力学
math: mathjax3
permalink: /mhd/dynamo_waves_alpha2_dynamo
nav_order: 3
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

# ダイナモ波と $$\alpha^2$$ ダイナモ

ここでは、$$\alpha \Omega$$ ダイナモにより起こる波動現象について見てみましょう。
また比較のために、$$\alpha^2$$ ダイナモについても触れます。

## ダイナモ波

### 分散関係式

[$$\alpha$$ 効果を含めた磁場の時間発展方程式 (ダイナモ方程式)](/mhd/mean_field_electrodynamics#平均場電気力学) は、次のようにまとめられるのでした。

$$
\frac{\partial B_\varphi}{\partial t} 
= R (\mathbf{B}_p \cdot \nabla) \frac{v_\varphi}{R} - R (\mathbf{v}_p \cdot \nabla) \frac{B_\varphi}{R} + \eta \left( \nabla^2 - \frac{1}{R^2} \right) B_\varphi \tag{1}
$$

$$
\frac{\partial A_\varphi}{\partial t} 
= - \frac{\mathbf{v}_p \cdot \nabla}{R} (R A_\varphi) + \eta \left( \nabla^2 - \frac{1}{R^2} \right) A_\varphi + \alpha B_\varphi \tag{2}
$$

これらを用い、生成される磁場の振る舞いを調べることができます。
簡単のために、ここでは式の線形近似を考えることにしましょう。
また局所的な振る舞いのみに注目することにします。
すなわち、下図のように座標系として局所的なデカルト座標を取り、曲率の効果を無視することにします ($$R \rightarrow \infty$$ とすれば良いでしょう)。

![](/assets/images/mhd/dynamo_waves_alpha2_dynamo_01.png)  
局所的なデカルト座標の取り方。
太陽と銀河円盤の場合を示している。  

さらにポロイダル運動を無視 ($$v_x = v_z = 0$$) し、ガスの運動はトロイダル方向 $$v_y$$ のみとします。
そしてこの $$v_y$$ は $$z$$ のみの関数であると仮定します。
そして磁場は、局所的には $$y$$ に依存せず

$$
\mathbf{B} (x, z)
= \left( \frac{\partial A_z}{\partial y} - \frac{\partial A_y}{\partial z}, \frac{\partial A_x}{\partial z} - \frac{\partial A_z}{\partial x}, \frac{\partial A_y}{\partial x} - \frac{\partial A_x}{\partial y} \right) 
= \left( - \frac{\partial A_y}{\partial z}, B_y, \frac{\partial A_y}{\partial x} \right) \tag{3}
$$

のように書けるとすると、(1) 式は

$$
\frac{\partial B_y}{\partial t} 
= B_z \frac{d v_y}{d z} + \eta \nabla^2 B_y \ \Longrightarrow \ 
\left( \frac{\partial}{\partial t} - \eta \nabla^2 \right) B_y 
= \frac{dv_y}{dz} \frac{\partial A_y}{\partial x} \tag{4}
$$

のようになります。
同様に (2) 式は

$$
\frac{\partial A_y}{\partial t} 
= \eta \nabla^2 A_y + \alpha B_y \ \Longrightarrow \ 
\left( \frac{\partial}{\partial t} - \eta \nabla^2 \right) A_y 
= \alpha B_y \tag{5}
$$

となります。
$$\frac{dv_y}{dz}$$ が定数のとき、これらの式は線形となり、解くことができます。
その場合の解を

$$
A_y 
= \tilde{A} \exp \{-i\omega t + i (k_x x + k_z z)\}, \quad 
B_y 
= \tilde{B} \exp \{-i\omega t + i (k_x x + k_z z)\} \tag{6}
$$

の形で探すことにしましょう。
ここで $$\tilde{A}, \tilde{B}$$ はそれぞれ、$$A_y, B_y$$ の振幅であり、定数とします。
すると演算子は、$$\frac{\partial}{\partial t} \rightarrow -i\omega, \frac{\partial}{\partial x} \rightarrow ik_x, \nabla^2 \rightarrow -k^2 \ (k^2 = k_x^2 + k_z^2)$$ に置き換わります。
すると (4), (5) 式は

$$
(-i\omega + \eta k^2) \tilde{B} 
= ik_x \frac{dv_y}{dz} \tilde{A}, \quad
(-i\omega + \eta k^2) \tilde{A} 
= \alpha \tilde{B} \tag{7}
$$

(7) 式の辺々を掛け合わせ、両辺を $$\tilde{A} \tilde{B}$$ で割ることで

$$
(-i\omega + \eta k^2)^2 
= -(\omega + i \eta k^2)^2 
= i\alpha k_x \frac{dv_y}{dz} 
= 2 i \eta^2 k^4 N_\mathrm{D}, \quad \left( N_\mathrm{D} \equiv \frac{\alpha k_x}{2\eta^2 k^4} \frac{dv_y}{dz} \right) \tag{8}
$$

となります。
ここで $$N_\mathrm{D}$$ は、ダイナモ数と呼ばれるもので、$$\alpha$$ 効果による磁場増幅と磁気拡散との効果の比を表しています。
この式を解くと

$$
\omega 
= - i \eta k^2 \pm \sqrt{-2i \eta^2 k^4 N_\mathrm{D}} \tag{9}
$$

となります。
$$N_\mathrm{D}$$ の符号で、場合分けを行いましょう。  

(i). $$N_\mathrm{D} > 0$$ のとき  

$$(1 - i)^2 = -2i$$ より

$$
\omega 
= -i\eta k^2 \pm (1-i) \eta k^2 \sqrt{\vert N_\mathrm{D} \vert} \tag{10}
$$

のようになります。
$$\pm$$ において、プラス符号は虚部が $$-\eta k^2 (1 + \sqrt{\vert N_\mathrm{D} \vert})< 0$$  のように常に負となります。
これは減衰する解であるため、ここではマイナス符号についてのみ考えることにしましょう。

$$
\omega 
= \eta k^2 \left\{ - \sqrt{\vert N_\mathrm{D} \vert} + i \left( \sqrt{\vert N_\mathrm{D} \vert} -1 \right) \right\} \tag{11}
$$

のようになります。  

(ii). $$N_\mathrm{D} < 0$$ のとき  

平方根の中身は $$2i \eta^2 k^4 \vert N_\mathrm{D} \vert$$ となります。
そして $$(1 + i)^2 = 2i$$ より

$$
\omega 
= -i \eta k^2 \pm (1 + i) \eta k^2 \sqrt{\vert N_\mathrm{D} \vert} \tag{12}
$$

となります。
このとき、マイナス符号は減衰する解を表すため、プラス符号のみ考えることにすると

$$
\omega 
= \eta k^2 \left\{ + \sqrt{\vert N_\mathrm{D} \vert} + i \left( \sqrt{\vert N_\mathrm{D} \vert} -1 \right) \right\} \tag{13}
$$

のようになります。
(11), (13) 式をまとめて

$$
\omega 
= \eta k^2 \left\{ \mp \sqrt{\vert N_\mathrm{D} \vert} + i \left( \sqrt{\vert N_\mathrm{D} \vert} -1\right)\right\} \tag{14}
$$

ここで新たに現れた $$\mp$$ は、$$N_\mathrm{D} > 0$$ のときマイナス、$$N_\mathrm{D} < 0$$ のときプラスです。
$$\vert N_\mathrm{D} \vert = 1$$ のとき、虚部がゼロとなり、一定振幅で伝播する振動解となります。
もし $$\alpha = 0$$ の場合 ($$\alpha$$ 効果が効かない極限)、$$N_\mathrm{D} = 0$$ となります。
このとき、(14) 式から $$\omega$$ の虚部が負であるため、波動が減衰します。
$$\alpha$$ 効果による磁場の増幅・維持がない場合、この波動は磁気拡散により霧散していくことを示しています。
このように、ダイナモ機構を通じて磁場中を伝わる波を、ダイナモ波と呼びます。

### 成長条件・振動数と伝播方向・周期

(14) 式を見れば分かるように、$$\omega$$ には虚部が存在します。
すなわち、ダイナモ波はある条件を満たすとき、その振幅を大きく成長させることができます。
成長率は

$$
\gamma 
= \mathrm{Im} (\omega) 
= \eta k^2 (\sqrt{\vert N_\mathrm{D}\vert} - 1) \tag{15}
$$

です。
これが ゼロ より大きければ、時間とともに振幅が増大していくため、$$\vert N_\mathrm{D} \vert > 1$$ のとき磁場は増幅します。
また、ダイナモ波の振動数は

$$
\mathrm{Re}(\omega) 
= \mp \eta k^2 \sqrt{\vert N_\mathrm{D} \vert}
= \mp \sqrt{\frac{1}{2} \left\vert \alpha k_x \frac{dv_y}{dz}\right\vert} \tag{16}
$$

となります。  
$$x$$ 方向に伝播するダイナモ波について考えましょう。
位相速度は

$$
v_\mathrm{ph} 
= \frac{\mathrm{Re}(\omega)}{k_x} 
= \mp \frac{\eta k^2 \sqrt{\vert N_\mathrm{D} \vert}}{k_x} \tag{17}
$$

のようになります。
$$N_\mathrm{D}$$ の符号により、伝播方向が変化することがわかります。
$$k_x > 0$$ の場合を考えましょう。
すると

* $$N_\mathrm{D} > 0$$ ならば $$v_\mathrm{ph} < 0$$ となり、ダイナモ波は $$x < 0$$ 方向に進行する
* $$N_\mathrm{D} < 0$$ ならば $$v_\mathrm{ph} > 0$$ となり、ダイナモ波は $$x > 0$$ 方向に進行する

またダイナモ波の周期は

$$
P 
= \frac{2\pi}{\vert \mathrm{Re} (\omega) \vert} 
= \frac{2\pi}{\eta k^2 \sqrt{\vert N_\mathrm{D} \vert}} \tag{18}
$$

のように書かれます。

{% include adsense.html %}

### 太陽への適用

太陽面上に現れる黒点数は、約 11 年周期で増減を繰り返していることが判明しています。
黒点の出現緯度は、11 年周期の中で変わっていくことも知られています。
11 年周期の初期はやや高緯度に出現し、時間が経つに従って赤道に移動していきます。
横軸に時間、縦軸に黒点の出現緯度をとると、蝶々のような形を描くことから、これを蝶形図 (butterfly diagram) と呼びます。

![](/assets/images/mhd/dynamo_waves_alpha2_dynamo_02.png)  
蝶形図。色は各緯度帯の面積のうち、黒点に覆われている面積の割合を対数で表したもの。データは [Upton 氏と Hathaway 氏が更新している Web サイト](https://solarcyclescience.com/index.html) のものを用いた。  

黒点部分は、太陽内部に根元を持つ磁力線の束が表面に現れた切り口であることは、ゼーマン効果による吸収線分離の観測からわかっています。
それによると、黒点の磁極は周期性を持ち、その周期は黒点周期の 2 倍であることも判明しています。
黒点の緯度分布の時間変化からわかるように、期待されるのは赤道に向かって伝わる波動です。
北半球では $$x > 0$$ 方向に伝わる波動であるため、$$N_\mathrm{D} < 0$$ すなわち $$\alpha \frac{dv_y}{dz} < 0$$ でなければなりません。
[$$\alpha$$ 効果の説明から、北半球では $$\alpha > 0$$](/mhd/mean_field_electrodynamics) であるため、$$\frac{dv_y}{dz} < 0$$、すなわち $$\frac{d\Omega}{dr} <0$$ が期待されます (ここで $$r$$ は、太陽中心を原点とした時の 3 次元曲座標の動径方向座標)。
南半球では逆に、黒点は $$x < 0$$ 方向に移動しているため、$$N_\mathrm{D} > 0$$ すなわち $$\alpha \frac{dv_y}{dz} > 0$$ と考えられます。
[南半球では $$\alpha < 0$$](/mhd/mean_field_electrodynamics) であるため、やはり $$\frac{dv_y}{dz} < 0$$、すなわち $$\frac{d\Omega}{dr} <0$$ が期待されます。  
[Yoshimura (1975)](https://ui.adsabs.harvard.edu/abs/1975ApJS...29..467Y) では、ダイナモ方程式を数値計算で大局的に解き、蝶形図の再現に成功しました。
ダイナモ波の伝播方向と $$\alpha \frac{dv_y}{dz}$$ の関係は、パーカー-吉村の符号規則 (Parker-Yoshimura rule) と呼ばれています。  
先ほどの議論から、一定振幅をとる振動解は $$\vert N_\mathrm{D} \vert = 1$$ のときに発生するのでした。
このときのダイナモ波の周期は、(18) 式より

$$
P 
= \frac{2\pi}{\eta k^2} 
\simeq 8 \left( \frac{\eta}{3 \times 10^{12} \mathrm{cm^2 /s}} \right)^{-1} \left( \frac{k}{2\pi / R_\odot} \right)^{-2} \ [\mathrm{yr}] \tag{19}
$$

となり、太陽黒点の磁場反転周期 (黒点周期の 2 倍、すなわち約 22 年) とほぼ同じオーダーを得ることができます。  
先ほどの議論から $$\frac{d\Omega}{dr} < 0$$、すなわち太陽内部から外側に行くほど、自転が遅くなることが予想されました。
[Thompson et al. (2003)](https://doi.org/10.1146/annurev.astro.41.011802.094848) では、日震学から太陽内部の角速度分布を調査しました。
すると太陽黒点が出現する赤道付近では、むしろ表面付近ほど高速に自転を行なっていることが示されたのです。

![](/assets/images/mhd/dynamo_waves_alpha2_dynamo_03.png)  
太陽内部の角速度分布。黒線は角速度の等高線を表す。白破線は対流層の底 $$r \sim 0.7 R_\odot$$ を示している。
白破線より内側は放射層となっており、対流層と放射層の境界面に自転の様子が変化する薄い層 (速度勾配層、タコクライン) が存在する。
可視化にあたって、データは R. Howe (2023), Mean solar rotation profile from GONG splittings 1995–2009, Zenodo, [doi:10.5281/zenodo.8171573](https://doi.org/10.5281/zenodo.8171573) (CC BY 4.0) を用いた。
解析は Howe et al. (2005, ApJ 634, 1405)。  

観測された差動回転では、極域へと向かうダイナモ波が実現することになります。
この問題は、子午面環流による磁場の輸送を取り入れた磁束輸送ダイナモなど、単純な $$\alpha \Omega$$ ダイナモによる描像を拡張する以降の研究へとつながっていきました。

### 銀河円盤への適用

銀河円盤の場合には、銀河回転のシアによる $$\Omega$$ 効果が大きく働きます。
またコリオリ力による磁力線のねじれも働くことから、$$\alpha$$ 効果も働くために、$$\alpha \Omega$$ ダイナモ、そしてダイナモ波が発生することが予想されます。
ただし、太陽と銀河円盤では、差動回転によるシアの向きが異なります。
銀河の回転速度は主に半径 $$R$$ (局所デカルト座標の $$x$$) に依存するため、(4) 式の $$\Omega$$ 効果による源泉項 $$\frac{dv_y}{dz} \frac{\partial A_y}{\partial x}$$ は $$- R\frac{d\Omega}{dR} \frac{\partial A_y}{\partial z}$$ となります。
すると (8) 式も $$k_x \rightarrow k_z$$ のように置き換わり、ダイナモ波は円盤に垂直な $$z$$ 方向に伝播することになります。
一般に、ダイナモ波は等回転面に沿って伝わることが知られています。
そのため、銀河では等回転面が円柱面となることから、鉛直方向に伝わっていきます。  
ダイナモ方程式でなく、MHD 基礎方程式を解くことで、銀河磁場を再現する研究が多く行われてきました。
[Nishikori et al. (2006)](https://iopscience.iop.org/article/10.1086/500525) では、銀河円盤の上半分のみを数値計算で解いた研究です。

![](/assets/images/mhd/dynamo_waves_alpha2_dynamo_04.png)  
[Nishikori et al. (2006)](https://iopscience.iop.org/article/10.1086/500525) より。平均的な方位角方向の磁場成分が、時間経過と高さにより反転する様子を示したもの。  

この論文によると、[磁気回転不安定性 (MRI)](/mhd/mri) により円盤内で磁場が増幅され、それが[パーカー不安定性](/mhd/parker)によりハロー方向に浮上することを示しました。
磁束がハローに逃走することで、磁場の方向が準周期的に反転することも示されています。
この準周期的な反転は、ダイナモ波の伝播と考えることができます。
[太陽への適用](/mhd/dynamo_waves_alpha2_dynamo#太陽への適用)のときと同様、銀河円盤内で磁場が成長しきった場合を考えると、(18) 式で $$\vert N_\mathrm{D} \vert = 1$$ として、その周期は $$P = \frac{2\pi}{\eta k^2}$$ となります。
そして、磁気拡散係数 $$\eta$$ として、[平均場電気力学の $$\beta$$ (20) 式](/mhd/mean_field_electrodynamics#平均場電気力学) を用いることにすると

$$
\eta 
\approx \frac{1}{3} \tau v_t^2 
\approx \frac{1}{3} \ell v_t \tag{20}
$$

のように書くことができます。
ここで $$\ell \sim 0.1 \mathrm{kpc}$$ は銀河円盤内の乱流のコヒーレント長、$$v_t \sim 10 \mathrm{km/s}$$ は乱流の典型的な速度です。  
次の図のように、銀河円盤内での $$\Omega$$ 効果により方位角磁場が強められ、赤道面でその強度が最大になっているとしましょう。
円盤のスケールハイトを $$h$$ とすると、大雑把に考えて、円盤表面 $$z = \pm h$$ の位置で方位角磁場がゼロになっていると考えられます。
そのさらにハロー上空方向には、円盤内とは反対向きの方位角磁場が伝播していると考えると、その波長は $$\lambda = 4h$$ です。

![](/assets/images/mhd/dynamo_waves_alpha2_dynamo_05.png)  
銀河円盤で起こるダイナモ波の波長の、大雑把な見積もり。  

すると波数は $$k = \frac{\pi}{2h}$$ のようになります。
典型的な銀河円盤のスケールは意図として $$h \sim 0.5 \mathrm{kpc}$$ を用いることにすると、銀河円盤で起こるダイナモ波の周期は

$$
P 
= \frac{2\pi}{\frac{1}{3} \ell v_t \left( \frac{\pi}{2h}\right)^2} 
\sim \frac{24}{\pi} \frac{h^2}{\ell v_t} 
\sim 2 \ [\mathrm{Gyr}] \tag{21}
$$

と求まります。
[Nishikori et al. (2006)](https://iopscience.iop.org/article/10.1086/500525) で報告された方位角磁場の反転は 1 Gyr (周期としては 2 Gyr) なので、ほぼ一致しています。
銀河面での対称性を課すことなく、銀河円盤全体を計算した [Machida et al. (2013)](https://iopscience.iop.org/article/10.1088/0004-637X/764/1/81) でも、同様の準周期的な反転が見られています。
さらに、数値計算で示されたような円盤の方位角磁場の周期的な反転の様子は、1 次元の誘導方程式モデルに帰着できることも示されています ([Gressel (2010)](https://doi.org/10.1111/j.1365-2966.2010.16440.x))。

{% include adsense.html %}

## $$\alpha^2$$ ダイナモ

$$\alpha \Omega$$ ダイナモでは、トロイダル磁場は $$\Omega$$ 効果によって作られ、ポロイダル磁場は $$\alpha$$ 効果によりもたらされるのでした。
ここでは差動回転による $$\Omega$$ 効果はあまり効かず、トロイダル磁場も $$\alpha$$ 効果により生み出される、$$\alpha^2$$ ダイナモについて考察していきましょう。  
ダイナモ波と同じ問題設定を用いることにし、局所的なデカルト座標で考えることにします。
すなわち、$$y$$ を方位角方向とします。
さらに、物理量が $$x, z, t$$ にのみ依存するとしましょう。
ただしダイナモ波のときとの違いは、平均的な流れ (差動回転の効果) が弱く、$$\langle \mathbf{v} \rangle \sim \mathbf{0}$$ のような状況を考えていることです。
このとき、誘導方程式は次の形で与えられます。

$$
\frac{\partial \mathbf{B}}{\partial t} 
= \nabla \times (\alpha \mathbf{B}) + \eta \nabla^2 \mathbf{B} 
= \alpha \nabla \times \mathbf{B} + \eta \nabla^2 \mathbf{B} \tag{22}
$$

途中、$$\alpha$$ は空間に対して一様な値を持つとしました。
ダイナモ波のときと同様に、磁場は (3) 式のように与えられるとすると、(22) 式の $$x$$ 成分は

$$
\frac{\partial}{\partial t} \left( - \frac{\partial A_y}{\partial z}\right) 
= \alpha \left( \frac{\partial }{\partial y} \frac{\partial A_y}{\partial x} - \frac{\partial B_y}{\partial z} \right) + \eta \nabla^2 \left( - \frac{\partial A_y}{\partial z}\right) 
\underbrace{=}_{\frac{\partial}{\partial y} = 0} - \alpha \frac{\partial B_y}{\partial z} - \eta \nabla^2 \frac{\partial A_y}{\partial z} \tag{23}
$$

のようになります。
両辺を $$z$$ で積分しましょう。
このとき、積分定数はゲージ変換からゼロに取ることで

$$
\frac{\partial A_y}{\partial t} 
= \alpha B_y + \eta \nabla^2 A_y \tag{24}
$$

のようになります。
これはダイナモ波のときの式 (5) と同じであり、$$\alpha$$ 効果によりトロイダル磁場からポロイダル磁場が生成されることを表しています。
$$y$$ 成分についても、式変形を行いましょう。

$$
\frac{\partial B_y}{\partial t} 
= \alpha \left\{ \frac{\partial}{\partial z} \left( - \frac{\partial A_y}{\partial z} \right) - \frac{\partial}{\partial x} \left( \frac{\partial A_y}{\partial x} \right) \right\} + \eta \nabla^2 B_y 
= - \alpha \nabla^2 A_y + \eta \nabla^2 B_y \tag{25}
$$

$$\alpha \Omega$$ ダイナモと違い、ポロイダル磁場を表す $$A_y$$ からトロイダル磁場 $$B_y$$ が生み出されていることがわかります。  
ダイナモ波のときと同様に、(6) 式のような形を仮定しましょう。
すると、(24), (25) 式より

$$
-i\omega \tilde{A} 
= \alpha \tilde{B} -\eta k^2 \tilde{A} \ \Longrightarrow \ 
(-i\omega + \eta k^2) \tilde{A} 
= \alpha \tilde{B} \tag{26}
$$

$$
-i\omega \tilde{B} 
= \alpha k^2 \tilde{A} - \eta k^2 \tilde{B} \ \Longrightarrow \ 
(-i\omega + \eta k^2) \tilde{B} 
= \alpha k^2 \tilde{A} \tag{27}
$$

辺々を掛け合わせる、両辺を $$\tilde{A} \tilde{B}$$ で割ることで

$$
(-i\omega + \eta k^2)^2 
= \alpha^2 k^2 \ \Longrightarrow \ 
\omega 
= i (\pm \alpha k - \eta k^2) \tag{28}
$$

を得ます。
このことから $$\omega$$ は純虚数であり、振動が伝搬するのでなく、その場で磁場が指数関数的に成長・減衰する解のみであることがわかります。
$$e^{-i\omega t}$$ の形を仮定していることから、成長するのは $$\pm \alpha = \vert \alpha \vert$$ となるとき、すなわち $$\alpha > 0$$ ならプラス、$$\alpha < 0$$ ならマイナスのときです。
その成長率は

$$
\gamma 
= \vert \alpha \vert k - \eta k^2 \tag{29}
$$

となることがわかります。
(29) 式より、$$\gamma > 0$$ となるのは $$k < \frac{\vert \alpha \vert}{\eta}$$ の小さな波数 (大きなスケール) のときのみです。
そして成長率は、$$k = \frac{\vert \alpha \vert}{2\eta}$$ のとき $$\gamma_\mathrm{max} = \frac{\alpha^2}{4\eta}$$ の最大値を取ります。
成長率は波数の大きさ $$\vert k\vert$$ のみで決まり、$$\mathbf{k} = (k_x, 0, k_z)$$ の向きには依存しません。  
固有ベクトルを求めてみましょう。
(26), (28) 式より

$$
\tilde{B}
= \frac{-i\omega + \eta k^2}{\alpha} \tilde{A} 
= \mathrm{sgn} (\alpha) k \tilde{A} \tag{30}
$$

であることから

$$
A_y 
= \tilde{A} e^{\gamma t} e^{i\mathbf{k} \cdot \mathbf{x}} \tag{31}
$$

$$
B_y 
= \mathrm{sgn} (\alpha) k \tilde{A} e^{\gamma t} e^{i\mathbf{k} \cdot \mathbf{x}} \tag{32}
$$

$$
B_x 
= - \frac{\partial A_y}{\partial z} 
= - ik_z \tilde{A} e^{\gamma t} e^{i\mathbf{k} \cdot \mathbf{x}} \tag{33}
$$

$$
B_z 
= \frac{\partial A_y}{\partial x} 
= i k_x \tilde{A} e^{\gamma t} e^{i\mathbf{k} \cdot \mathbf{x}} \tag{34}
$$

のように求まります。
以上から、ポロイダル磁場成分は $$(B_x, B_z) \propto (k_z, -k_x)$$ であり、波数ベクトルに常に垂直であることがわかります。
またトロイダル成分とポロイダル成分の振幅はどちらも $$k\tilde{A}$$ です。
しかし、実部を考えると $$B_y \propto \cos(\mathbf{k} \cdot \mathbf{x})$$ に対して、$$B_x, B_z \propto \sin (\mathbf{k}\cdot \mathbf{x})$$ のように、位相が $$\pi/2$$ だけズレています。
これは波数ベクトル $$\mathbf{k}$$ の方向に進むと、磁場ベクトルが $$\mathbf{k}$$ に垂直な面内で回転するような、らせん状の磁場になります。

### $$\alpha^2$$ ダイナモの応用例

$$\alpha^2$$ ダイナモは、次のような場面で重要とされています。

* 地球などの惑星ダイナモ: 地球の外核は、太陽などのような強い差動回転が見られないことから、トロイダル磁場も $$\alpha$$ 効果で生み出されていると期待されています。
* 低質量星: $$0.35 M_\odot$$ 以下の低質量星では、恒星内部全体が対流していると考えられています。よって $$\alpha^2$$ ダイナモが、低質量星の磁場増幅・維持の有力な候補となっています。

## 参考文献

[1] [Rincon, 2019, "Dynamo theories"](https://doi.org/10.1017/S0022377819000539)  
[2] [Brandenburg & Ntormousi, 2023, "Galactic Dynamos"](https://doi.org/10.1146/annurev-astro-071221-052807)  
[3] [Yoshimura, 1975, "A model of the solar cycle driven by the dynamo action of the global convection in the solar convection zone"](https://doi.org/10.1086/190355)  
[4] [Gressel, 2010, "A mean-field approach to the propagation of field patterns in stratified magneto rotational turbulence"](https://doi.org/10.1111/j.1365-2966.2010.16440.x)  
[5] [Nishikori et al., 2006, "Global Three-dimensional Magentohydrodynamic Simulations of Galactic Gaseous Disks. I. Amplification of Mean Magnetic Fields in an Axisymmetric Gravitational Potential"](https://doi.org/10.1086/500525)  
[6] [Machida et al., 2013, "Dynamo Activities Driven by Magnetorotational Instability and the Parker Instability in Galactic Gaseous Disks"](https://doi.org/10.1088/0004-637X/764/1/81)  
[7] [Priest, "Solar Magnetohydrodynamics"](https://link.amazon/B00sd4tXP)  
[8] [Priest, "Magnetohydrodynamics of the Sun"](https://link.amazon/B02l5xA77)  
[9] [桜井隆, 小島正宜, 小杉健郎, 柴田一成, "太陽"](https://link.amazon/B06J1skYa)  
[10] [柴田一成, 横山央明, 工藤哲洋, "宇宙電磁流体力学の基礎"](https://link.amazon/B00e7dDcc)  
[11] [柴田一成, 福江純, 松元亮治, 嶺重慎, "活動する宇宙 -天体活動現象の物理-"](https://link.amazon/B03DN6O3N)  
[12] [堀田英之, "太陽ダイナモ問題解決に向けて"](http://astro-wakate.org/ss2020/wp-content/uploads/2020/09/%E5%A4%8F%E3%81%AE%E5%AD%A6%E6%A0%A12020_%E5%A0%80%E7%94%B0.pdf)  
[13] [今田晋亮, "太陽物理学入門"](https://jspc.sakura.ne.jp/sun_tour/sun_tour2014/list/Imada.pdf)  
[14] [竹広真一, "天体ダイナモ理論の数理 -なぜ星や惑星は固有の磁場を持っているのか-"](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/kokai-koza/H27-takehiro.pdf)  
[15] [太陽の科学館, "11 年周期"](https://solarphys.com/knowledge/cycle/)  
[16] [Solar Cycle Science](https://solarcyclescience.com/index.html)  

{% include adsense.html %}