# Ordinary tilted Green peaks and the right harmonic function

Let \(U\) denote the positive odd Collatz map. An odd predecessor \(x\) of \(y\) has \(x=(2^e y-1)/3\), with \(e\ge1\) and \(2^ey\equiv1\bmod3\). Write \(\lambda=3/2^e\). For real \(s>1\) define
\[
 K_s g(y)=\sum_{Ux=y}\lambda^s g(x),\qquad
 G_s(y)=\sum_{k\ge0}(K_s^k1)(y).
\]
The same kernel acts on the ternary integers with the identical residue test in each term. Integrating a single branch by the change of variable \(y=(3x+1)/2^e\) gives
\[
 \int K_sg\,d m_3=M(s)\int g\,d m_3,\qquad
 M(s)=\frac{3^{s-1}}{2^s-1}.
\]
Thus \(G_s\) has Haar integral \(1/(1-M(s))\) for \(1<s<2\). At \(s=2\) the mean multiplier is exactly one. The geometric exponent tilt and its critical ternary singular law have been studied previously. [Weaver's ternary Syracuse laws](https://rstation.ai/problems/collatz/papers/9)

## Positive integers and the whole moment family

For a length-\(k\) path of odd steps from \(x\) to \(y\), let \(\Lambda\) be the product of its branch multipliers. The real inverse identity is \(\Lambda x=y-R_w\) with \(R_w\ge0\). At a nonperiodic positive target, a given positive \(x\) has at most one path to the target across all clocks. Consequently
\[
                G_s(y)\le y^s\sum_{x\ {\rm odd}}x^{-s}.
\]
At the critical tilt this is exactly Weaver's Proposition 11, including its identification \(K_2^k1(y)=3^k\sigma(y+3^k\mathbb Z_3)\) with the tilted stationary ternary measure and its constant \(\sum_{x\ {\rm odd}}x^{-2}=\pi^2/8\). The same disjoint-source proof works for every \(s>1\). [Weaver 9, §8.1](https://rstation.ai/problems/collatz/papers/9) At a periodic target the same first-arrival bound applies, and all additional arrivals multiply the term by successive powers of \(\Lambda_{\rm lap}^s\). The positive lap has \(\Lambda_{\rm lap}<1\), so the full series remains finite there as well.

On a putative escaping component \(C\) let \(H\) be its homogeneous height, with \(H(Ux)=\lambda H(x)\), \(H(x)\ge x\), and \(H(y_i)/y_i\to1\) along the native escaping ray. For \(s>1\) the component Dirichlet series \(Z_C(s)=\sum_{x\in C,\ {\rm odd}} H(x)^{-s}\) is positive and finite. There is an exact cumulative identity at every root \(y\in C\),
\[
       \frac{G_s(y)}{H(y)^s}
             =\sum_{\substack{x\in C\\ x\ {\rm odd},\ x\to y}} H(x)^{-s}.
\]
Every source in the component reaches some future point of any fixed ray. The precursor cones increase along that ray, so \(G_s(y_i)/y_i^s\to Z_C(s)>0\). More generally for \(\Re z>1\) the same statements hold for complex powers, and the convergence is locally uniform there by comparison with \(\sum_{n\ge1} n^{-\sigma}\) on compacta with \(\Re z\ge\sigma>1\). Thus one ordinary spike sequence retains the entire Dirichlet transform of the discrete multiset of component heights. There is a uniform rootwise converse for nonperiodic targets: if \(G_s(y)/y^s\ge\eta>0\), choose \(B\) with \(\sum_{x>B}x^{-s}<\eta\). At least one \(x\le B\) reaches \(y\). Every infinite sequence of distinct such targets therefore has a subsequence on one actual escaping forward orbit.

The finite atomic measure
\[
                    \mu_s=\sum_{x\in C,\ {\rm odd}}H(x)^{-s}\delta_x
\]
on \(\mathbb Z_3\) satisfies \(\int K_sg\,d\mu_s=\int g\,d\mu_s\) for bounded \(g\), by ordinary parent enumeration. It has full ternary support since the component contains a positive-density predecessor cone and its odd roots occur in every fixed ternary class by the fixed-total construction. Alternatively apply the residue coverage at one actual component grade. [Rankwise ordinary residue coverage](RANKWISE_MINIMA.md)

## A positive right harmonic function for the very same tilt

Use the written canonical profile \(h\) and its inverse law with transition probability \(\lambda h(x)/h(y)\) at each nonperiodic positive unit \(y\). Multiple-of-three parents have zero probability. For a backward path \(w\) stopped after \(k\) steps let \(R_k^y\) be its increasing inverse correction, with \(R_0^y=0\) and \(\Lambda_k x_k=y-R_k^y\). Its limit \(R_\infty^y\) exists. Uniform reciprocal packing on simple positive paths bounds \((y-R_k^y)/y\) below by an absolute positive constant, since \(y/(\Lambda_k x_k)\) is the product of \(1+1/(3x_j)\) along the forward word. The nonperiodic target makes all paths simple. [Inverse-chain and packing inputs](TWO_ENDED_RANK_FLOW.md) · [Leen's and Valbuena's packing inputs in Weaver 176](https://rstation.ai/problems/collatz/papers/176)

Define at these ordinary roots, and set zero at odd multiples of three,
\[
 h_s(y)=h(y)\,\mathbb E_y (y-R_\infty^y)^{s-1}.
\]
Conditional on the first backward step to \(x\) with multiplier \(\lambda\), the exact decomposition is \(y-R_\infty^y=\lambda(x-R_\infty^x)\). Hence
\[
                     K_s h_s=h_s,\qquad
                     h_s(y)\asymp_s y^{s-1}h(y).
\]
This is an ordinary positive right harmonic function, including at \(s=2\). The construction also gives the complex identity for \(h_z=h\,\mathbb E(y-R_\infty)^{z-1}\) on \(\Re z>1\). At \(s=2\) a finite-stage check is \(K_2(nh(n))(y)=yh(y)-(K_2h)(y)/3\), using \(x=y/\lambda-1/3\).

The coupling of the two measures can be seen without any interchange of infinite-volume limits. At integer grade \(b\) put \(\nu_1(y)=h(y)/H(y)\) and let \(J=\sum_{C_b}\nu_1>0\). This is the conserved flow in the [two-ended rank argument](TWO_ENDED_RANK_FLOW.md). Along a backward sample, \(H(x_k)=H(y)/\Lambda_k\), giving
\[
    \frac{x_k}{H(x_k)}
       =\frac{y-R_k^y}{H(y)}
       \ \longrightarrow\ W=\frac{y-R_\infty^y}{H(y)}.
\]
In the normalized bilateral flow the same limiting negative-end real mark \(W\) is obtained regardless of the grade at which the path is inspected. Consequently the new grade flow obeys
\[
 H(y)^{-s}h_s(y)=\nu_1(y)\,\mathbb E[W^{s-1}\mid Z_b=y],\qquad
 \sum_{C_b}H(y)^{-s}h_s(y)=J\,\mathbb E[W^{s-1}]>0 .
\]
The family of tilts selects the real moments of one existing bilateral mark. Their left-right pairing over the *entire* component diverges, because it adds the same positive mass at each grade. Also \(\mu_s(G_s)=\infty\) already along a native escaping ray by the superlinear peaks. Neither the subcritical Haar mean nor the existence of an ordinary harmonic function supplies a finite spectral contradiction. Whether a nonzero ordinary positive atomic left measure at \(s=2\) can be excluded remains open.

## The single-horizon row retains the whole rank profile

Keep a native odd ray \((y_i)\) indexed by its actual grade \(i\) on \(C\). For each *fixed* grade \(b\in\mathbb Z\) and every complex \(z\) with \(\Re z\ge1\),
\[
 \lim_{i\to\infty}\frac{(K_z^{\,i-b}1)(y_i)}{y_i^z}
       = Z_{C,b}(z),\qquad
 Z_{C,b}(z)=\sum_{x\in C_b} H(x)^{-z}.                                  \tag{2}
\]
This includes the critical edge \(\Re z=1\) because \(m_b=\sum_{C_b}H(x)^{-1}<\infty\). Indeed division by \(H(y_i)^z\) converts the row into the sum over just those grade-\(b\) sources which have joined \(y_i\). These subsets increase to the entire grade. Absolute summability proves the limit, uniformly on compact subsets of the closed half-plane. Replacing \(H(y_i)\) by \(y_i\) costs a factor tending uniformly to one there. The incoming word bijection includes positive odd multiples of three as initial sources.

Equivalently, choose each positive valuation \(e\) independently with probability \((2^s-1)2^{-se}\), for real \(s\ge1\). Condition a length-\((i-b)\) inverse word on its terminal ternary residue matching the actual \(y_i\). On the permitted words its probabilities are proportional to the corresponding branch products \(\Lambda^s\). After identifying each such word by its *ordinary starting source*, the conditional law converges in total variation to \(H(x)^{-s}/Z_{C,b}(s)\) on \(C_b\). This follows from the same increasing subsets by normalizing their sums; it does not assume that a typical independent word survives the conditioning.

In particular the critical row at a *single moving endpoint*, viewed as a function of its horizon shift, has the limit profile \(b\mapsto m_b\). This profile has zero positive-end limit and positive negative-end Cesàro mean by the conserved flow. Consequently at some \(b\)
\[
 \lim_{i\to\infty}
 \frac{\rho_{i-b+1}(y_i)-\rho_{i-b}(y_i)}{y_i}
 =m_{b-1}-m_b\ne0.
\]
Here \(\rho_k=K_1^k 1\) and the numerator is \(K_1^{i-b}u(y_i)\), where \(u(x)=\mathbf1_{x\equiv2\ (3)}-\mathbf1_{x\equiv0\ (3)}\); sum the permitted geometric exponent classes for \(K_1 1\). Thus ruling out a *linear signed horizon difference* on these rows would already exclude escape, even if linear unsigned peaks at moving roots were allowed. The Haar increment bounds alone do not give this normalized ordinary cancellation.
