---
layout: default
title: ハンブリー・ブラウン・トゥイス効果
parent: 宇宙電磁気学
math: mathjax3
permalink: /astroelec/hanbury_brown_twiss_effect
nav_order: 117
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

# ハンブリー・ブラウン・トゥイス (HBT) 効果

ここでは、光源や粒子源から放たれた光・粒子を 2 つの検出器で同時に観測した場合に、それぞれの強度のゆらぎに相関・反相関が現れる現象です。
ここでは、この効果について勉強したことをまとめていきます。
また、この効果を利用した干渉計による恒星の直径測定や、その他の応用についても触れていきます。

## 2 つの光源の場合

次のような状況を考えましょう。

![](/assets/images/astroelec/hanbury_brown_twiss_01.png)  

光源 1 からは振幅 $$a_1$$、波数 $$k_1$$、角周波数 $$\omega_1$$ の電磁波、光源 2 からは振幅 $$a_2$$、波数 $$k_2$$、角周波数 $$\omega_2$$ の電磁波が放射されているとします。

$$
\left\{ \begin{array}{l}
\varphi_1 = a_1 e^{i(k_1 x - \omega_1 t)} \\
\varphi_2 = a_2 e^{i(k_2 x - \omega_2 t)} 
\end{array} \right. \tag{1}
$$

そこから遠く離れた場所に検出器 A, B を設置し、2 つの光源からくる電磁波を観測します。
光源 1 と検出器 A, B との距離をそれぞれ $$L_{1A}, L_{1B}$$、光源 2 と検出器 A, B との距離をそれぞれ $$L_{2A}, L_{2B}$$ とします。
すると、検出器 A が観測する電磁波強度は

$$
\begin{align}
S_A 
&= \vert \varphi_1 + \varphi_2 \vert^2 
= \vert a_1 e^{i(k_1 L_{1A} - \omega_1 t)} + a_2 e^{i(k_2 L_{2A} - \omega_2 t)} \vert^2 \notag \\
&= (a_1 e^{i(k_1 L_{1A} - \omega_1 t)} + a_2 e^{i(k_2 L_{2A} - \omega_2 t)}) (a_1 e^{-i(k_1 L_{1A} - \omega_1 t)} + a_2 e^{-i(k_2 L_{2A} - \omega_2 t)}) \notag \\
&= a_1^2 + a_2^2 + a_1 a_2 e^{i(k_1 L_{1A} - \omega_1 t)}e^{-i(k_2 L_{2A} - \omega_2 t)} + a_1 a_2 e^{-i(k_1 L_{1A} - \omega_1 t)} e^{i(k_2 L_{2A} - \omega_2 t)} \notag \\
&= a_1^2 + a_2^2 + 2 a_1 a_2 \cos (\alpha_A - \Delta \omega t)  \tag{2}
\end{align}
$$

のようになります。
途中、$$\alpha_A = k_1 L_{1A} - k_2 L_{2A}, \Delta \omega = \omega_1 - \omega_2$$ としました。
長時間平均を取ると

$$
\langle S_A \rangle 
= I, \quad (I = a_1^2 + a_2^2) \tag{3}
$$

となります。
同様に、検出器 B が観測する電磁波強度は

$$
S_B 
= I + 2 a_1 a_2 \cos (\alpha_B - \Delta \omega t ) \tag{4}
$$

となります。
こちらも途中、$$\alpha_B = k_1 L_{1B} - k_2 L_{2B}$$ としました。
この長時間平均も、先ほどと同様に

$$
\langle S_B \rangle 
= I \tag{5}
$$

となります。  
次に、二つの検出器で観測された電磁波強度の相関 $$S_A S_B$$ を計算してみましょう。

$$
\begin{align}
S_A S_B 
&= \{ I + a_1 a_2 (e^{i(\alpha_A - \Delta \omega t)} + e^{-i(\alpha_A - \Delta \omega t)})\} \{ I + a_1 a_2 (e^{i(\alpha_B - \Delta \omega t)} + e^{-i(\alpha_B - \Delta \omega t)}) \} \notag \\
&= I^2 + I a_1 a_2 (e^{i(\alpha_B - \Delta \omega t)} + e^{-i(\alpha_B - \Delta \omega t)}) + I a_1 a_2 (e^{i(\alpha_A - \Delta \omega t)} + e^{-i(\alpha_A - \Delta \omega t)}) \notag \\
& \qquad + a_1^2 a_2^2 (e^{i(\alpha_A - \Delta \omega t)} + e^{-i(\alpha_A - \Delta \omega t)}) (e^{i(\alpha_B - \Delta \omega t)} + e^{-i(\alpha_B - \Delta \omega t)}) \notag \\
&= I^2 + I a_1 a_2 (e^{i(\alpha_B - \Delta \omega t)} + e^{-i(\alpha_B - \Delta \omega t)}) + I a_1 a_2 (e^{i(\alpha_A - \Delta \omega t)} + e^{-i(\alpha_A - \Delta \omega t)}) \notag \\
& \qquad + a_1^2 a_2^2 (e^{i(\alpha_A + \alpha_B - 2 \Delta \omega t)} + e^{i(\alpha_A - \alpha_B)} + e^{-i(\alpha_A - \alpha_B)} + e^{-i(\alpha_A + \alpha_B - 2 \Delta \omega t)}) \tag{6}
\end{align}
$$

長時間平均を取ると、$$e^{i\Delta \omega t}$$ などの項は結局ゼロになるので

$$
\begin{align}
\langle S_A S_B \rangle 
&= I^2 + a_1^2 a_2^2 (e^{i(\alpha_A - \alpha_B)} + e^{-i(\alpha_A - \alpha_B)})
= I^2 + 2 a_1^2 a_2^2 \cos(\alpha_A - \alpha_B) \notag \\
&= I^2 + 2 a_1^2 a_2^2 \cos\{k_1(L_{1A} - L_{1B}) - k_2 (L_{2A} - L_{2B})\} \tag{7}
\end{align}
$$

以上より

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \frac{2 a_1^2 a_2^2}{I^2} \cos\{k_1(L_{1A} - L_{1B}) - k_2 (L_{2A} - L_{2B})\} \tag{8}
$$

特に、検出器 A, B が同じ位置にある極限では $$L_{1A} - L_{1B}, L_{2A} - L_{2B} \approx 0$$ のようになるため

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
\approx 1 + \frac{2 a_1^2 a_2^2}{I^2} \tag{9}
$$

となり、相関は最大となります。

## N 個の光源の場合

次に、光源が $$N$$ 個の場合について考えましょう。
ただし、$$N$$ 個の光源はあるコンパクトな領域内にのみ存在するとします。
そしてこれらは一様な構造をしているため、各点から出てくる電磁波は全て同じ振幅 $$a$$ と波数 $$k$$ であるとします。
$$N$$ 個の点それぞれから飛来する電磁波を観測する場合、検出器 A, B が観測する電磁波強度は、(3) 式より

$$
\langle S_A \rangle 
= a_1^2 + a_2^2 + \cdots + a_N^2 
= N a^2 \tag{10}
$$

$$
\langle S_B \rangle 
= N a^2 \tag{11}
$$

です。
同様に (7) 式から、検出器 A, B が観測する電磁波強度の相関は

$$
\begin{align}
\langle S_A S_B \rangle 
&= (a_1^2 + a_2^2 + \cdots + a_N^2)^2 \notag \\
& \qquad + 2 a_1^2 a_2^2 \cos \{k (L_{1A} - L_{1B} - L_{2A} + L_{2B})\} \notag \\
& \qquad + 2 a_1^2 a_2^2 \cos \{k (L_{1A} - L_{1B} - L_{3A} + L_{3B})\} + \cdots \notag \\
& \qquad + 2 a_{N-1}^2 a_N^2 \cos \{k (L_{N-1, A} - L_{N-1, B} - L_{N, A} + L_{N, B})\} \notag \\
&= N^2 a^4 + 2 a^4 \sum_{i<j} \cos \{k (L_{iA} - L_{iB} - L_{jA} + L_{jB})\} \tag{12}
\end{align}
$$

であり、これを規格化すると

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \frac{2}{N^2} \sum_{i<j} \cos \{k (L_{iA} - L_{iB} - L_{jA} + L_{jB})\} \tag{13}
$$

を得ます。
この式において $$N = 2$$ (すなわち $$i=1, j=2$$ のみを考えた場合) としたものと、(8) 式において $$a_1 = a_2 = a, k_1 = k_2 = k$$ としたものは一致することがわかります。
ここで、これらの光源は無限遠に存在し、点 $$i$$ から検出器 A, B までの光路は平行であるとしましょう。
検出器 A から B に向かう基線ベクトルを $$\mathbf{b}$$ ($$b = \vert \mathbf{b} \vert$$ は検出器 A と検出器 B 間の距離) とし、さらに検出器 A, B から光源 $$i$$ のほうを向く単位ベクトルを $$\mathbf{s}_i$$ とします。

![](/assets/images/astroelec/hanbury_brown_twiss_02.png)  

すると光路差は

$$
L_{iA} - L_{iB} 
= \mathbf{s}_i \cdot \mathbf{b}, \quad L_{jA} - L_{jB} 
= \mathbf{s}_j \cdot \mathbf{b} \tag{14}
$$

のように書くことができます。
よって、(13) 式は

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \frac{2}{N^2} \sum_{i<j} \cos \{k (\mathbf{s}_i - \mathbf{s}_j) \cdot \mathbf{b} \} \tag{15}
$$

となります。
光源の中心方向は基線ベクトル $$\mathbf{b}$$ に垂直であるとし、中心方向から測った点 $$i$$ の角度のうち、基線に沿った成分を $$\theta_i$$ とします。
すると $$(\mathbf{s}_i - \mathbf{s}_j) \cdot \mathbf{b} = (\theta_i - \theta_j) b$$ なので

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \frac{2}{N^2} \sum_{i<j} \cos \{k (\theta_i - \theta_j) b \} \tag{16}
$$

のようになります。
後の計算のために、(16) 式の $$\sum_{i<j}$$ を $$\sum_i \sum_j$$ に書き換えることにしましょう。
するとコサインの偶関数性 $$\cos \{k (\theta_i - \theta_j) b \} = \cos \{k (\theta_j - \theta_i) b \}$$ であることと、$$i=j$$ のときは $$\cos 0 = 1$$ となることより

$$
\sum_{i=1}^N \sum_{j = 1}^N \cos \{k (\theta_i - \theta_j) b \} 
= 2 \sum_{i<j} \cos \{k (\theta_i - \theta_j) b \} + N \tag{17}
$$

となります。
よって

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \frac{1}{N^2} \left[ \sum_{i=1}^N \sum_{j = 1}^N \cos \{k (\theta_i - \theta_j) b \} - N \right] \tag{18}
$$

コサインの加法定理より $$\theta_i, \theta_j$$ を分離すると

$$
\begin{align}
\sum_{i=1}^N \sum_{j = 1}^N \cos \{k (\theta_i - \theta_j) b \} 
&= \sum_{i=1}^N \sum_{j = 1}^N (\cos kb \theta_i \cos kb \theta_j + \sin kb \theta_i \sin kb \theta_j) \notag \\
&= \sum_{i=1}^N \cos kb \theta_i \sum_{j = 1}^N \cos kb \theta_j + \sum_{i=1}^N \sin kb \theta_i \sum_{j=1}^N \sin kb \theta_j \notag \\
&= \left( \sum_{i=1}^N \cos kb \theta_i \right)^2 + \left( \sum_{i=1}^N \sin kb \theta_i \right)^2 \tag{19}
\end{align}
$$

のように整理することができます。
以上から

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \left( \frac{1}{N} \sum_{i=1}^N \cos kb \theta_i \right)^2 + \left( \frac{1}{N} \sum_{i=1}^N \sin kb \theta_i \right)^2 - \frac{1}{N} \tag{20}
$$

のようになります。
もし $$N \rightarrow \infty$$ の場合、$$\left( \frac{1}{N} \sum \cos (\cdots) \right)$$ の部分は、全ての光源についての平均値と見ることができます。
よって

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \overline{\cos kb \theta}^2 + \overline{\sin kb \theta}^2 \tag{21}
$$

のように書くことができます。
ここで、長時間平均 $$\langle \cdots \rangle$$ と区別するために、光源の空間的な分布による平均を $$\overline{\cdots}$$ のように表記しました。

{% include adsense.html %} 

## 光源が円盤上に分布している場合

ここまで扱ってきた $$N$$ 個の光源では、その分布の仕方までは特に指定していませんでした。
ここからは簡単のため、これらの光源が円盤上に分布しているとしましょう。
そして検出器 A, B は、円盤の中心方向を向いているものとします。

![](/assets/images/astroelec/hanbury_brown_twiss_03.png)  

この場合、円盤の対称性から $$\overline{\sin kb \theta} = 0$$ となります。
よって

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \overline{\cos kb \theta}^2 \tag{22}
$$

のように、$$\cos k b \theta$$ の平均値部分のみを計算すれば良いことがわかります。
円盤上の平均は、円盤全体で積分し、その面積で割ることで計算できます。
ここで注意したいのは、$$\theta$$ の意味です。
これは、元々は基線ベクトル $$\mathbf{b}$$ から測った角度であるため、この $$\theta$$ を座標とした円盤上で積分を行う必要があります。
具体的には、基線方向を横向きに取り、円盤上の帯領域を考えることで、積分を実行しましょう (下図参照)。

![](/assets/images/astroelec/hanbury_brown_twiss_04.png)  

見かけの半径を $$\rho$$ とすると、コサインの平均値を求めるための積分は

$$
\overline{\cos kb \theta} 
= \frac{1}{\pi \rho^2} \int_{-\rho}^\rho 2 \cos kb \theta \sqrt{\rho^2 - \theta^2} d\theta \tag{23}
$$

さらに積分を実行するために、$$\theta = \rho \sin \phi, X = k b \rho$$ のように置換すると

$$
\overline{\cos kb \theta} 
= \frac{2}{\pi} \int_{-\pi/2}^{\pi/2} \cos (X\sin\phi) \sqrt{1-\sin^2 \phi} \cos \phi d\phi
= \frac{2}{\pi} \int_{-\pi/2}^{\pi/2} \cos^2 \phi \cos (X\sin\phi) d\phi \tag{24}
$$

$$\frac{d}{d\phi} \sin (X \sin \phi) = X \cos\phi \cos(X \sin\phi)$$ であることを用い、部分積分を行うと

$$
\begin{align}
\overline{\cos kb \theta} 
&= \frac{2}{\pi} \int_{-\pi/2}^{\pi/2} \cos^2 \phi \cos (X\sin\phi) d\phi \notag \\
&= \frac{2}{\pi} \left\{ \left[ \frac{1}{X}\cos \phi \sin (X \sin \phi) \right]_{-\pi/2}^{\pi/2} - \frac{1}{X} \int_{-\pi/2}^{\pi/2} (-\sin \phi) \sin(X \sin \phi) d\phi \right\} \notag \\
&= \frac{2}{\pi X} \int_{-\pi/2}^{\pi/2} \sin \phi \sin(X \sin \phi) d\phi \tag{25}
\end{align}
$$

のようになります。
ここで、[ベッセル関数](/math/bessel)の公式から

$$
\overline{\cos k b \theta} 
= \frac{2 J_1 (X)}{X} \tag{26}
$$

と求まります (詳しくは[補遺 A](/astroelec/hanbury_brown_twiss_effect#補遺-a-ベッセル関数-j_1-の変形) をご覧ください)。
最終的に、求めたかった電磁波強度の相関が

$$
\frac{\langle S_A S_B \rangle}{\langle S_A \rangle \langle S_B \rangle} 
= 1 + \left\{ \frac{2J_1 (X)}{X}\right\}^2 \tag{27}
$$

のように求まります。
ここで、$$k = 2\pi / \lambda$$ であることと、円盤の角直径 $$\theta^\ast = 2\rho$$ を用いれば

$$
X 
= k b \rho 
= \frac{\pi b \theta^\ast}{\lambda} \tag{28}
$$

のように書くこともできます。
観測波長 $$\lambda$$ を固定し、様々な基線長 $$b$$ において電磁波強度の相関 $$\langle S_A S_B \rangle / \langle S_A \rangle \langle S_B \rangle$$ を測定します。
すると (27) 式より、$$\langle S_A S_B \rangle / \langle S_A \rangle \langle S_B \rangle - 1$$ の最初のゼロ点は $$X \approx 3.83$$ であるため、この値と (28) 式から $$\theta^\ast$$ を推定することができます。

![](/assets/images/astroelec/hanbury_brown_twiss_05.png)  
$$\{2 J_1(X) / X\}^2$$ のグラフ。  

## 応用: この効果を用いた観測

以下では、HBT 効果を利用した観測・実験について触れていきます。
HBT 効果の利用分野は多岐にわたり、ここに記述されていないものも多数あります。
興味がある方は、[Baym (1998)](https://doi.org/10.48550/arXiv.nucl-th/9804026) や、個別に応用例を調べてみると良いでしょう。

### 恒星の角直径の決定

無限遠方にある恒星を円盤として近似し、角直径を推定したのが、この効果の名前にもなった [Hanbury Brown & Twiss (1956)](https://doi.org/10.1038/1781046a0) です。
干渉計を用い、シリウスの角直径を測定し、その角直径を $$6.8 \times 10^{-3}$$ 秒角としました。
シリウスまでの距離は他の観測から判明しているので、これによりシリウスの大きさを計算することができます。
その後も、この効果を用いた測定は行われ、2026 年 12 月までにおよそ 50 個の恒星の角直径を決定することに成功しています。

### 原子核・素粒子分野

重イオン衝突により生まれたクォーク・グルーオン・プラズマの測定に、HBT 効果が用いられています。
この過程で生成された同種のボゾン (特にパイ中間子など) の相関から、粒子を放出している領域の大きさと寿命が測定できます。
この相関は、素粒子分野では [Goldhaber-Goldhaber-Lee-Pais (GGLP) 効果](https://doi.org/10.1103/PhysRev.120.300)として知られており、これがのちに HBT 効果と同じものと考えられるようになりました。

### 冷却原子

$${}^4 \mathrm{He}^\ast$$ のボゾンではバンチング (相関の増強)、$${}^3 \mathrm{He}^\ast$$ (フェルミオン) ではアンチバンチング (相関の減少) が観測されています ([Jeltes et al. (2007)](https://doi.org/10.1038/nature05513))。
アンチバンチングは量子統計から導かれるもので、古典的な粒子・波動の扱いでは出現しません。
冷却原子におけるこの現象は、HBT 効果の現代的な応用の最たるものと言えるでしょう。

## 補遺 A: ベッセル関数 $$J_1$$ の変形

途中で出てきたベッセル関数の変形を示しましょう。
[ベッセル関数の積分表示](/math/bessel#ベッセル関数の積分表示)より

$$
\begin{align}
J_1 (X) 
&= \frac{1}{\pi} \int_0^\pi \cos(\phi - X \sin\phi) d\phi \notag \\
&= \frac{1}{\pi} \int_0^\pi \cos \phi \cos (X \sin \phi) d\phi + \frac{1}{\pi} \int_0^\pi \sin \phi \sin (X \sin \phi) d\phi \tag{A.1}
\end{align}
$$

第一項は

$$
\frac{1}{\pi} \int_0^\pi \cos \phi \cos (X \sin \phi) d\phi 
= \frac{1}{\pi} \int_0^\pi \frac{d}{d\phi} \left( \frac{\sin (X \sin \phi)}{X} \right) d\phi 
= \frac{1}{\pi} \left[ \frac{\sin (X \sin\phi)}{X}\right]_{0}^{\pi} 
= 0 \tag{A.2}
$$

です。
よって第二項のみを考えればよいでしょう。

$$
\begin{align}
J_1 (X) 
&= \frac{1}{\pi} \int_0^\pi \sin \phi \sin (X \sin\phi) d\phi \notag \\
&= \frac{1}{\pi} \left\{ \int_0^{\pi/2} \sin \phi \sin (X \sin\phi) d\phi + \int_{\pi/2}^{\pi} \sin \phi \sin (X \sin\phi) d\phi \right\} \tag{A.3}
\end{align}
$$

さらに (A.3) 式の第二項において、$$\phi = \phi' + \pi$$ のように積分区間をズラすと

$$
\sin (\phi'+ \pi) \sin (X \sin (\phi'+ \pi)) 
= (-\sin \phi') \sin (-X \sin \phi') 
= \sin \phi' \sin (X \sin \phi') \tag{A.4}
$$

のように、元の被積分関数に一致します。
よって

$$
\begin{align}
J_1 (X) 
&= \frac{1}{\pi} \left\{ \int_0^{\pi/2} \sin \phi \sin (X \sin\phi) d\phi + \int_{-\pi/2}^{0} \sin \phi' \sin (X \sin\phi') d\phi' \right\} \notag \\
&= \frac{1}{\pi} \int_{-\pi/2}^{\pi/2} \sin \phi \sin (X \sin\phi) d\phi \tag{A.5}
\end{align}
$$

のように、(25) 式と同じ形を得ることができました。

## 参考文献

[1] [Hanbury Brown & Twiss, 1956, "A Test of a New Type of Stellar Interferometer on Sirius"](https://doi.org/10.1038/1781046a0)  
[2] [Baym, 1998, "The physics of Hanbury Brown--Twiss intensity interferometry: from stars to nuclear collisions"](https://doi.org/10.48550/arXiv.nucl-th/9804026)  
[3] [Acharyya et al., 2024, "An Angular Diameter Measurement of β UMa via Stellar Intensity Interferometry with the VERITAS Observatory"](https://doi.org/10.3847/1538-4357/ad2b68)  
[4] [Goldhaber et al., 1960, "Influence of Bose-Einstein Statistics on the Antiproton-Proton Annihilation Process"](https://doi.org/10.1103/PhysRev.120.300)  
[5] [Lisa et al., 2005, "Femtoscopy in Relativistic Heavy Ion Collisions: Two Decades of Progress"](https://doi.org/10.1146/annurev.nucl.55.090704.151533)  
[6] [Jeltes et al., 2007, "Comparison of the Hanbury Brown-Twiss effect for bosons and fermions"](https://doi.org/10.1038/nature05513)  
[7] [エミール・ウォルフ, 白井智宏, "光のコヒーレンスと偏光理論"](https://link.amazon/B0cWJ0fZh)  

{% include adsense.html %} 