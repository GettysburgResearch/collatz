# Recovering an ordinary escaping component from its real survival values

**Source-qualified written theorem, conditional on the existence of an escaping component.** Let \(U(x)=(3x+1)/2^{e(x)}\) be the odd positive map, and use only odd sites prime to three. Fix a single escaping component \(C\). Its corrected height and survival value are
\[
 \xi(x)=x\prod_{i\ge0}\left(1+\frac1{3U^ix}\right),\qquad
 f(x)=\frac{x}{\xi(x)}.
\]
Choose any integer-valued odd date \(J\) on \(C\) with \(J(Ux)=J(x)+1\). Such a date is unique up to a common translation. To define it, assign consecutive dates on one forward spine, then subtract the number of odd steps to the first meeting with the spine. There are no forward repetitions. The simple-orbit reciprocal estimate ensures that the product converges, and that the sum of reciprocals on any distinct-state segment lying above \(M\) is at most \(T(M)\to0\). These are the only analytic inputs to the reconstruction. [Weaver 176/v1, §1, including its source attribution to Valbuena](https://rstation.ai/problems/collatz/papers/176/v1) · [Earlier ordinary conformal formulation](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/arithmetic/ORDINARY_CONFORMAL_PRESSURE.md)

Put \(S_j=\{f(x):x\in C,\ J(x)=j,\ \gcd(x,6)=1\}\) and \(X_j=\overline{S_j}\) in the ordinary real topology. Write \(K'\) for the set of accumulation points of \(K\).

1. \(X_j=\{1\}\sqcup\bigsqcup_{k\ge j}S_k\). Each is a countable compact set with \(X_j'=X_{j+1}\). Its successive finite derived sets are \(X_{j+r}\), their intersection is \(\{1\}\), and the next derivative is empty. A site of date \(j+r\) occurs at exactly the finite Cantor–Bendixson rank \(r\).
2. The unlabelled real set \(X_j\) determines all of the ordinary unit sites with date at least \(j\), their relative dates, and their native edges. For any point \(F=f(y)\) of positive finite rank, all sufficiently close points one rank below it are exactly the values of its ordinary unit children. Their relative real gaps give
   \[
                 \frac{F}{F-f(x)}=2^e y=3x+1.                         \tag{1}
   \]
   Taking the odd part of any sufficiently late gap reciprocal recovers the site \(y\). Arbitrarily late gap reciprocals exist.
3. Knowing one recovered site \(y\) recovers the other sites, including the bottom isolated rank, directly from scalar ratios. For \(u\in\mathbb Q_{>0}\) set \(u_{(6)}=u2^{-v_2(u)}3^{-v_3(u)}\). Then
   \[
                        x=y\,(f(x)/f(y))_{(6)}.                        \tag{2}
   \]
   Thus even the prime-to-six part of each unbounded ordinary site is determined by this one real compact spectrum. Once an actual site is known, its entire ordinary component is specified as the unit sites with an intersecting forward orbit. The recovery is a statement about the exact set, without an effective procedure from noisy finite samples.

## Exact derivatives and local gaps

On one component there are \(H>0\) and integral dyadic exponents \(b(x)\) such that \(\xi(x)=H3^{J(x)}2^{b(x)}\). Indeed \(\xi(Ux)=3\xi(x)/2^{e(x)}\), and two sites have a common forward future. Consequently \(f(x)/f(y)=(x/y)3^{J(y)-J(x)}2^{b(y)-b(x)}\). Ordinary unit valuations give both (2) and \(v_3(f(x)/f(y))=J(y)-J(x)\). In particular all survival values of distinct unit sites of \(C\) are distinct.

Every grade contains a unit. From any unit target \(y\), inverse exponents in two classes modulo six give a positive unit \(x=(2^e y-1)/3\): the test is \(2^e y\equiv 4,7\pmod 9\), and two generates the units modulo nine. Every forward image is another positive unit. The threshold \(M_j=\min\{x\in C:\gcd(x,6)=1,\ J(x)\ge j\}\) tends to infinity, since a bounded interval contains only finitely many ordinary sites. The full future of any such \(x\) stays in that same tail. Hence
\[
           0<-\log f(x)\le T(M_j-1)/3\qquad(J(x)\ge j),               \tag{3}
\]
with the tail estimate applied past its onset. In particular the high-date survival values tend uniformly to one. All finite sites satisfy \(f(x)<1\).

If \(Ux=y\), then \(f(x)=f(y)3x/(3x+1)\). From a fixed \(y\), take arbitrarily large eligible exponents. Its distinct unit children have survival values tending to \(f(y)\) from below. This gives \(S_{j+1}\subset S_j'\), and its closure is contained in the same closed derived set. Conversely every sequence of distinct sites \(x_i\) at grade \(j\) tends to infinity in ordinary size. The displayed edge identity gives \(|f(x_i)-f(Ux_i)|\le 1/(3x_i+1)\to0\). Thus every accumulation point of \(S_j\) lies in \(X_{j+1}\). Taking a closure does not change the derived set, proving \(X_j'=X_{j+1}\).

These compact sets are nested. By (3) their intersection over all later dates is \(\{1\}\), including one because the forward spine tends to it in the survival coordinate. For any other point of \(X_j\), choose its last surviving finite derivative. It is isolated in that derivative and hence belongs to the dense generating level \(S_k\) there. Conversely each element of \(S_k\) is absent from \(X_{k+1}\), by this same decomposition and injectivity. This proves the rank and countability assertions.

For the local statement, \(F=f(y)\in S_k\) is isolated in \(X_k\). If arbitrarily close distinct points \(f(x_i)\) in \(S_{k-1}\) had native parents different from \(y\), the parents' values would converge to \(F\) by the edge estimate. They belong to \(X_k\), so eventually equal its isolated point \(F\). Injectivity would give \(U(x_i)=y\), a contradiction. The true children give precisely the tail in (1), using the two residue classes of \(e\) above. The unique odd part of \(2^ey\) is \(y\). The finite derivative rank and all the scalar ratios used in this argument are determined by \(X_j\) itself.

## Products of high-date spectra have higher derivative rank

There is an exact obstruction even before sampling incoming sources. Choose any fixed lower dates \(j_1,\ldots,j_m\) in possibly different escaping components. Write \(P_m=X_{j_1}\cdots X_{j_m}\) for their pointwise product in the positive reals. Its derivative of order \(\omega m\) contains one. Here a limit-order derivative means the intersection of all preceding derivatives.

For positive compact sets \(A,B\), multiplication by a fixed member of \(B\) is a homeomorphism onto its image, so
\[
                       A^{(r)}B\subset (AB)^{(r)}
\]
for each finite \(r\), by monotonicity of derived sets. If \(A=X_j\), its limit derivative contains one, hence \(B\subset(AB)^{(\omega)}\). Iterating this inclusion for the remaining factors proves the assertion, with the empty product equal to \(\{1\}\).

In particular no finite union of fixed positive multiples of high-date spectra can contain even \(P_2\). Each such union has its \(\omega\)-derivative contained in the finite set of multipliers and empty next derivative. Finite unions commute with the derived-set operator; at the limit stage use nestedness and the finite number of sets. By comparison \(P_2^{(\omega)}\) contains the infinite second spectrum. The same exclusion already holds for the products of the two individual source levels \(S_{j_1}S_{j_2}\), because these are dense in \(P_2\) and the proposed finite union is closed. The argument also gives a relative neighborhood of actual source pairs missing a proposed finite union. Variable shifts or dates tending to minus infinity are not covered.

## Diffuse native samples escape every fixed high-date spectrum

Fix \(j\) and any finite list of real shifts \(a_i\). The set \(K=\bigcup_i(a_i+\log X_j)\) is compact and countable, since the survival product has an absolute positive lower bound on every simple orbit. If real observables \(W_N\) converge weakly to a nonatomic law, then
\[
       \lim_{h\downarrow0}\limsup_N\Pr\{\operatorname{dist}(W_N,K)\le h\}=0.
\]
Indeed each closed \(h\)-neighborhood satisfies the weak upper bound, and their intersection is \(K\). This allows predicted sites of unbounded ordinary height and arbitrarily high date, with only the fixed lower date bound. Tight shifts in a fixed countable discrete family can be handled by finite truncation.

For an application to genuine ordinary starts, condition the independent-factor sampling theorem on a fixed positive-mass triple of minima lying in \(C\). With its sampling of \(p,q,pq\), take \(W=\log f(pq)-\log f(p)-\log f(q)\). On a fixed minimum \(m\), the first-minimum log correction differs from \(\log f(n)\) by a fixed sign and translation, since the remaining survival from \(m\) is fixed. The three terminal marks have independent limits. Two factor correction laws already convolve to an absolutely continuous law, so the limit of \(W\) is absolutely continuous as well. Thus a representation by even approximate shifted real marks of actual sites bounded below in date has asymptotically vanishing probability in the displayed sense. Incoming sites whose dates tend to minus infinity evade this conclusion. [Product terminal law](PRODUCT_TERMINAL_CLOCK_SPECTRUM.md) · [Two-law convolution](https://github.com/GettysburgResearch/collatz/blob/390f7b647dac6aec7a7c0469762a40e598f7e139/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)

## Mixed-coordinate control

The [proper nonperiodic mixed component](NONPERIODIC_DENSITY_AND_SIBLINGS.md) shares the derivative recursion and rank profile. Its affine height is \(h_M(v)=a_vM+b_v\), and its corrected height has the form \(a_v H\), by the homogeneous edge law. Equality of two mixed survival values gives \(b_v/a_v=b_w/a_w\). The affine maps to the two vertices are therefore proportional by \(a_v/a_w\), including when evaluated in the two local fields. Both vertices are binary and ternary units, so that rational factor, a power of two times a power of three, is one. The sites have equal grade, scale and affine map. Following each to a common endpoint, the common binary starting value determines the same successive odd exponents, so the vertices agree. Proper real heights make any sequence of distinct sites tend to infinity. Uniform convergence to one at high grades follows from the established exponentially growing lower bound on the scale of every nonnegative layer and \(h_M(v)\gg a_v\). Sum the resulting geometric reciprocal bound along the full future, which visits each layer at most once. These facts prove the previous derivative argument in the mixed model too.

Its gap reciprocals are \(2^e h_M(y)\), however. Choosing the permitted transcendental real seed makes all of these irrational, and ratios of distinct unit survival values irrational as well: a rational ratio would make the two affine functions \(M+b_v/a_v\) and \(M+b_w/a_w\) proportional at a transcendental argument, forcing slope one and equal site. The arithmetic reconstruction (1)–(2) therefore distinguishes the genuine ordinary diagonal from this control. It does not rule out a component satisfying the genuine arithmetic calibrations.

## Formal scope

The [Lean source](SurvivalSpectrum.lean) checks five finite arithmetic statements locally in Lean 4.36.0 with Std, including uniqueness of the two extracted unit coordinates and of the odd label in (1). The topology, reciprocal packing, limiting distributions, and existence of any escaping ordinary component are outside these Lean roots. [Local compilation receipt](../../../reports/astra-open-horizon-20261129/explorer_a/survival-spectrum-lean.txt)
