# Finite atomic height laws on entire nonordinary escaping components

An earlier construction already proved almost-sure all-power summability on the complete mixed component through the same fixed binary source −1, before the more general PR224 construction. Its frontier analysis also identified the signed incoming basin and the factor indexed by the number of even steps. The calculation below carries this description through all grades to give the exact expected partition sum and its threshold. [Prior mixed eigenstates](https://github.com/GettysburgResearch/collatz/blob/3eb251fae9082fef33c047079a511d1c3f4c5969/research/unconventional-20261126/operator/MIXED_EIGENSTATES.md) · [Prior signed frontier and positive real realization](https://github.com/GettysburgResearch/collatz/blob/3eb251fae9082fef33c047079a511d1c3f4c5969/research/unconventional-20261126/operator/POSITIVE_REALIZATION.md).

**Written theorem.** Uncountably many single nonperiodic components of the full profinite shortcut map carry, simultaneously for every real \(p>1\), a finite atomic measure with the exact homogeneous branch weights of a hypothetical escaping ordinary component. Their height is proper, their forward spine grows like \((3/2)^i\), and every binary itinerary is eventually all odd. None of their atoms is a diagonal signed integer. The construction and summability are elementary. Only the final Haar endpoint and its counting consequence import earlier research.

Write \(\widehat{\mathbf Z}=\mathbf Z_2\times G\), where \(G=\prod_{\ell\ {\rm odd\ prime}}\mathbf Z_\ell\). The binary coordinate chooses \(T_0z=z/2\) or \(T_1z=(3z+1)/2\). An even inverse is always legal. An odd inverse is legal precisely when the ternary target is 2 modulo 3. Every letter of an inverse word specifies the parity of the reconstructed source. Put \(\lambda_0=1/2,\lambda_1=3/2\). On a branch \(e\) the mass at \(x\) must equal \(\lambda_e^p\) times the mass at \(Tx\).

## One ray and its signed grades

Take \(c\in G\) with ternary coordinate a unit. Its coordinates at primes greater than three are arbitrary. Start at \(z_0=(-1,-1+c)\). Its forward points are
\[
 z_i=(-1,-1+(3/2)^i c),\qquad i\ge0.
\]
Their ternary coordinates distinguish them. Every member of the connected component has a path to this ray. If its path to \(z_i\) has raw length \(t\) and odd count \(q\), put
\[
 b=i-q,\qquad k=t-q,\qquad H(z)=(3/2)^b2^k.
\]
Two descriptions agree after extending the earlier one by all-odd steps. Nonperiodicity guarantees equality of the extended path lengths. Thus \(b,k,H\) are well-defined and \(H(Tz)=\lambda_e H(z)\). The integer \(k\ge0\) counts all future even steps of the binary itinerary. From a negative grade the first entry into grade zero ends with an odd branch. Further even branches at grade zero are possible.

Apply the same inverse word to the rational endpoint \(-1\), obtaining the negative rational \(-m\), \(m\ge1\), with denominator a power of three. Its image in \(\mathbf Z_2\) is the binary coordinate of \(z\). The odd-coordinate vector, in the local fields, equals
\[
                     -m+H(z)c.                                      \tag{1}
\]
The inequality \(m\ge1\) holds under both inverse maps on magnitudes, \(m\mapsto2m\) and \(m\mapsto(2m+1)/3\). If \(b\ge0\) then \(Hc\) is ternary integral and (1) forces \(m\) to be an integer. If \(b<0\), (1) forces the exact ternary denominator of \(m\) to be \(3^{-b}\). Neither case permits a diagonal signed integer. In the first case (1) at three differs from the binary rational \(-m\) by a nonzero term. In the second case \(-m\) is not an integer.

Let \(D\) be the positive magnitudes \(m\) whose ordinary signed shortcut trajectory from \(-m\) reaches \(-1\). Let \(k(m)\) be its number of even branches before this first visit. Then
\[
 \{z:b(z)\ge0\}\longleftrightarrow \{(b,m): b\ge0,\ m\in D\},
 \qquad H=(3/2)^b2^{k(m)}.                                           \tag{2}
\]
Indeed the signed path with \(q\) odd steps to \(-1\) lifts with its same binary itinerary to \(z_{b+q}\) by (1). All intermediate odd coordinates are integral at three because their intermediate grades are nonnegative. Conversely the binary projection on the left follows its signed integer itinerary to \(-1\). The pair determines the whole profinite point by (1). Before this visit an odd signed departure changes its magnitude \(u\) to \((3u-1)/2\ge u\); an even departure halves it. Hence \(1\le m\le2^{k(m)}\).

## The partition sum, including every negative grade

Give \(c_3\) normalized Haar measure on \(\mathbf Z_3^\times\). Put
\[
 A_p=\sum_{m\in D}2^{-p k(m)},\quad
 B_p=\sum_{\substack{m\in D\\m\not\equiv1\ (3)}}2^{-p k(m)},\quad
 R_p=(1+3^{p-1})2^{-p}.
\]
For \(p>1\), \(0<B_p\le A_p\le\zeta(p)\), with \(m=2\) contributing to \(B_p\). For \(Z_c(p)=\sum_zH(z)^{-p}\) over the full component, one has the extended nonnegative identity
\[
 \mathbf E Z_c(p)
 =\frac{A_p}{1-(2/3)^p}
 +\frac32 B_p\,3^{p-1}2^{-p}\sum_{t\ge1}R_p^{\,t-1}.                 \tag{3}
\]
The first term is (2). For the second, take the grade-zero point indexed by \(m\). Its ternary target is \(y=-m+2^{k(m)}c_3\). A length-\(t\) first-entry word with \(q\) odd letters ends in an odd letter. Conversely any legal word ending in an odd letter first reaches grade zero at its endpoint when read from its inverse source of grade \(-q\). If its chronological affine numerator is \(C_w\), legality of the whole inverse means \(2^ty-C_w=0\bmod 3^q\). Peel the last letter to verify this inductively: an odd letter requires \(2y-1=0\bmod3\) and consumes one ternary digit; an even letter consumes none. All odd places other than three are unrestricted. The equation selects one class of \(c_3\bmod 3^q\). Its reduction modulo three is \((m+2)2^{-k(m)}\), because the final letter is odd. Its probability in the unit group is zero for \(m=1\bmod3\) and \(3^{1-q}/2\) otherwise. Each eligible inverse has weight
\[
                     2^{-p k(m)}(3^q/2^t)^p.
\]
Each negative-grade point has exactly one first entrance into grade zero, and its binary trajectory specifies the word. Summing the other \(t-1\) free letters and using Tonelli proves (3).

Strict concavity of \(u^{p-1}\) for \(1<p<2\), applied to \(u=1,3\) at their mean 2, gives \(R_p<1\). Strict convexity gives \(R_p>1\) for \(p>2\), and \(R_2=1\). Thus (3) is finite throughout \(1<p<2\) and infinite for \(p\ge2\). For almost every fixed \(c_3\), \(Z_c(s)\) is finite simultaneously for a sequence \(s\downarrow1\). Finiteness at any one \(s\) gives a positive lower bound for \(H\) and finite sublevel sets, and implies \(Z_c(p)<\infty\) for every \(p>s\). Consequently **almost every fixed component has every real moment \(p>1\)**, even where its average over components diverges. Each component is countable, so the full-measure parameter set supplies uncountably many different components.

Normalization gives the claimed atomic probability. The pointwise mass ratio, countability, and inclusion of every legal predecessor prove its branch identities for all Borel sets. The height tends to infinity on every forward trajectory. Every binary trajectory in its support eventually has odd frequency one.

## The first-power endpoint

The prior first-power theorem identifies full profinite Haar as the unique probability satisfying the two raw branch identities at \(p=1\). Its all-conductor routing input is an external written theorem. Compactness gives a weakly convergent subsequence of the above probabilities along any sequence \(p\downarrow1\). The branch domains and image congruences are clopen and their inverse maps continuous, so every such limit satisfies the first-power identities. Thus the whole family tends weakly to Haar. In particular \(Z_c(1)=\infty\) for each of these almost-sure components: otherwise normalization at \(p=1\) would contradict the quoted uniqueness. The height counting function has abscissa exactly one, equivalently \(\limsup_{X\to\infty}\log\#\{z:H(z)\le X\}/\log X=1\), by dyadic summation. [PR215, earlier full-conductor Haar theorem](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/PROFINITE_ANCESTORS.md) · [PR224, raw reconstruction](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/FIRST_POWER_THERMAL_HAAR_ENDPOINT.md).

PR223 already supplied homogeneous atomic laws on a hypothetical escaping ordinary component. PR224 supplied continuous Riesz controls, finite-defect signed models and finite terminating positive shadows. Its independent [mixed-adic construction](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/MIXED_ADIC_COMPONENTS.md) already gave full atomic components with arbitrary block languages, including the all-ones binary fiber, and [proved linear counting](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/HAAR_INVERSE_COUNTING.md) in the latter example. The advance here is the signed-integer indexing with exact denominators and the complete annealed/quenched partition formula, including its ordinary-parameter specialization in the companion note. Equations (1)–(3) give whole single-component, countable, nonperiodic controls with explicitly integrated partition sums and no ordinary point. They may be related by disintegration to an earlier continuous measure. Proper height, countable support, all exponents, genuinely distinct profinite forward states and a full-Haar endpoint therefore allow models off the ordinary positive diagonal. Their eventually periodic binary tails remain distinguishable from a positive escaping integer. [PR223, ordinary eigenmeasures](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md) · [PR224, Riesz controls](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md).

**Finite verification.** The Python replay checks all eligible unit classes, signed denominators and affine ratios in 1,905 root-word rows. Lean 4.36.0 with Std compiled the cleared final-odd ledger, the two inverse affine differences and both general finite word-sum statements. None of these checks formalizes Haar averaging or the infinite partition sum. [Python replay](check_mixed_components.py) · [Finite counts](../../../reports/astra-unbounded-20261130/explorer_c/mixed-component-check.json) · [Lean file](MixedComponent.lean) · [Axiom printout](../../../reports/astra-unbounded-20261130/explorer_c/mixed-component-lean.txt).
