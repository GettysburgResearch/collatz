# The full Haar endpoint of the critical Gibbs laws

Suppose an ordinary positive nonperiodic escaping component exists. For each \(p>1\), choose **any** of its [unrestricted critical thermal measures](CRITICAL_THERMAL_DIAGONAL.md), with defect \(d\), full profinite source \(z\), and abscissa \(s=\psi(p)\). Different choices of subsequence and admissible critical slowly varying weight are allowed for different \(p\). As \(p\downarrow1\),
\[
    (d,z)\ \Longrightarrow\ (\infty,\ m_{\widehat{\mathbb Z}}),\qquad
    \Pr_p\{d\le B\}\ll_B p-1\quad (B<\infty).                       \tag{1}
\]
The notation on the right of the weak convergence denotes a point mass at infinite defect and full profinite Haar probability. The other thermal coordinates have a unique joint limit too: \(q/n\to0\) in this order of limits and \(qL\) tends to a unit-rate gamma variable of shape \(\psi(1+)>0\), independent of \(z\). This follows from the critical product representation, continuity of gamma laws, and the [two-sided bound on the endpoint abscissa](THERMAL_PRESSURE_AND_SPINE_SPEED.md). The value of \(\psi(1+)\) is not determined.

The inputs are the fixed-total, bounded-real-intercept row floors at an actual ternary unit and the critical native equations. The elementary Haar uniqueness argument below uses the stronger all-odd-conductor row floor for arbitrary finite nonnegative measures, even when they charge individual exceptional targets. We use the earlier analytic floor as a written source and do not claim to have formally certified it here. [PR215, fixed-total atom floor (4)–(5) and the all-odd-conductor weighted floor following (5)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

**Priority.** PR193 already proves first-power Haar uniqueness on the odd binary and ternary space by successive subtraction of a uniform Haar minorant, including the stronger constant-mass entrance-family statement. PR215 already extends that uniqueness to every auxiliary conductor and the entire profinite completion of odd ordinary sources, with applications to remote past grades and fixed-target depth measures. The short all-odd-place proof below directly uses PR215’s global routing floor and its binary reconstruction recovers that existing uniqueness at the endpoint. The new change of ensemble is the unrestricted critical temperature family as its source exponent tends to one, for which the finite real-defect sector must first be eliminated by (4). The independent gamma coordinate and the quantitative physical tail statements refer to that thermal family. [PR193, original first-power Haar uniqueness](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-diagonal-20261127/escape/FIRST_POWER_HAAR.md) · [PR215, full-conductor antecedent and original grade law](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/PROFINITE_ANCESTORS.md)

## Uniform physical tails from each bounded-defect target set

Write \(\nu=\nu_p\). We work uniformly for \(1<p\le2\), \(s=\psi(p)\le S\) for an absolute upper bound \(S\) coming from reciprocal packing. The same proof works for any finite measure satisfying the same branch equations with \(0\le s\le S\). On an accelerated word of \(r\) odd departures with total division \(v\), put \(A=3^r/2^v\) and let \(b\) be its forward real intercept. The true finite-defect source measure transported from an eligible target with defect \(t\) has multiplier and source defect
\[
                A^p\left(\frac t{t+b}\right)^s,\qquad
                d_x=(t+b)/A .                                      \tag{2}
\]
This follows by composing the native shortcut equations. Inverses have the specified binary source word, the ternary divisibilities from ordinary affine inversion, and no restrictions on the places above three. On the support of \(\nu\), every fixed finite forward iterate of a finite defect remains at least one. Indeed each native branch has a strictly positive transport factor on its eligible finite-defect set, and a countable intersection imposes this constraint for all times.

Given finite \(B\ge1\), some mass comparable to \(\nu(d\le B)\), with constants depending on \(B\), lies on odd ternary units with defect \(t\le 2B\). From a point with \(d\le B\), halving stays even for at most \(\lfloor\log_2 B\rfloor\) successive steps because the defect is halved too. If the ensuing odd point is a multiple of three, its odd shortcut is a ternary unit of defect at most \(3B/2\). Halve again until an odd unit is reached, after at most \(\lfloor\log_2(3B/2)\rfloor\) more even departures. There are finitely many such words, uniformly in the starting point. The forward mass lower from each injective word follows from the inverse rule, whose factor is at most its slope to power \(p\). Summation over the finite set of words proves the comparison. This also covers measures giving zero mass to \(d\le B\).

Now let \(R\) be large and \(N=\log_2R/(2-\log_23)\). Take all accelerated depths \(r\) (numbers of odd steps) satisfying \(|r-N|\le c\sqrt N\), and at each depth take \(v=\lfloor\log_2 R+r\log_23\rfloor\). For a sufficiently small constant \(c\) these are central rows, \(|v-2r|\le\sqrt r\), with \(R/2< A^{-1}\le R\). There are \(\gg\sqrt N\) depths. For every odd ternary-unit target there are \(\gg A^{-1}/\sqrt r\) compatible prefix words at each such row with \(0\le b\le F\) for an absolute \(F\). This is the cited floor at modulus one. A profinite target is covered too: eligibility of any word at the fixed row depends only on a finite ternary residue, and every such residue has ordinary positive odd-unit representatives. The bound on \(b\) is a property of the word itself. At fixed depth all its source cylinders are disjoint. Therefore each depth contributes at least \(c_S R^{1-p}/\sqrt N\) times the target mass in (2), all on odd sources with
\[
                  R/2\le d_x\le(2B+F)R .                            \tag{3}
\]

The total overlap across different depths is bounded independently of \(R\). For a fixed source its binary tape determines its odd targets, one for each eligible depth. Put \(A_i=3^i/2^{v_i}\) along this tape. Iterating \(d_i=1/3+(2^{e_{i+1}}/3)d_{i+1}\) gives
\[
       d_x\ge\sum_{i\in I}\frac1{3A_i}
\]
for any finite selection of actual odd dates \(I\) on its forward trajectory. One can charge the first raw odd toll at the final selected date directly. This also holds for a profinite source with finite defect by imposing the finite forward native equations; it uses only nonnegativity of the remaining defect. Every eligible target date from our rows has \(A_r^{-1}>R/2\). Thus at most \(6(2B+F)\) such dates can be charged to a source in (3). Comparing the sum of the transported measures to this bounded multiplicity proves
\[
   \nu\{R/2\le d\le(2B+F)R\}
        \gg_{B,S} R^{1-p}\nu\{d\le B\}.                              \tag{4}
\]
This lower bound covers every sufficiently large \(R\), including fixed \(p>1\). Take \(R_j=R_0K^j\) with fixed \(K>2(2B+F)\), so the shells are disjoint. The geometric sum is of order \((p-1)^{-1}\) uniformly as \(p\downarrow1\). This proves the quantitative part of (1). It also proves at fixed \(p\) that any charged finite-defect sector has divergent moment of order \(p-1\) on its finite part. The relation \(d_i=1/3+2^{e_{i+1}}d_{i+1}/3\) and its finite remainder formula are prior identities. [PR223, additive defect (3)–(4)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md)

## Uniqueness at first power on all odd profinite places

Let \(G=\prod_{\ell\ge3}\mathbb Z_\ell\) over odd primes, and write \(m_G\) for Haar probability. On \(G\) consider
\[
 (K_1 h)(y)=\sum_{e\ge1:\ 2^e y=1\bmod3}
                 \frac3{2^e}h((2^e y-1)/3).
\]
**Every finite nonnegative measure \(\lambda\) with \(K_1^*\lambda=\lambda\) is a multiple of \(m_G\).** Indeed \(K_1 1(y)\) equals zero, one, and two respectively at ternary classes zero, one, and two. Thus at least half the mass of any such measure is on ternary units. For each odd modulus \(M\), let \(r\) exceed a sufficiently large absolute multiple of \(1+\log M\). At fixed \(r\) the PR215 weighted row floor gives for every ternary unit \(y\) and every residue \(u\bmod M\)
\[
             K_1^r {\bf1}_{u\bmod M}(y)\ge c/M .                    \tag{5}
\]
Indeed each of the \(\gg\sqrt r\) central totals \(v\) has \(\gg 2^v/(3^r M\sqrt r)\) eligible words, each of weight \(3^r/2^v\). The statement depends on a finite odd-conductor target residue, so the published ordinary-target count applies on \(G\), including at nonordinary points. This floor and not its deduction from row counts is already explicit in PR215 after (5).

By invariance \(\lambda(u\bmod M)\ge c\|\lambda\|/(2M)\). The finite unions of common-conductor cylinders, and then regularity, imply \(\lambda\ge c'\|\lambda\|m_G\), with one absolute \(c'>0\) decreased below one if necessary. Haar itself satisfies the eigenmeasure equation: each legal inverse has domain of measure \(1/3\) and maps its normalized input Haar to the whole group Haar, giving total factor \(\sum_{e\ge1}2^{-e}=1\). The residual \(\lambda-c'\|\lambda\|m_G\) is therefore another nonnegative eigenmeasure. Repeating removes a geometric fraction of its total mass each time. This proves uniqueness. A pointwise conditional distribution at every exceptional root is not needed for this argument.

## Reconstruction of every binary cylinder and the diagonal limit

Take any weak limit as \(p\downarrow1\). Estimate (4) forces \(d=\infty\) almost surely, so the finite-branch formula passes on clopen cylinders to the pure raw inverse weights \(1/2\) and \(3/2\). The exponents \(s\) stay bounded. The raw probability of an even source is \(1/2\), and successive even inversions give probability \(2^{-j}\) of divisibility by \(2^j\). In particular the binary point zero has zero mass. Its finite forward preimages also have zero mass by the native formula, so every odd source reaches another odd source at a finite time almost surely. Condition on the odd half and project onto \(G\). Decompose its sources by their next odd target and exact division \(e\). Each odd branch has unrestricted odd binary target, legal odd-coordinate condition \(2^e y=1\bmod3\), and weight \(3/2^e\). Countable additivity yields the equation \(K_1^*\lambda=\lambda\) for this normalized marginal. It is \(m_G\) by the preceding uniqueness result. The even towers of exact heights \(j\ge0\) reconstruct the unconditional odd-coordinate marginal: multiplication by \(2^j\) preserves \(m_G\), and the tower masses sum to one.

Finally prescribe any length-\(k\) raw parity word with \(i\) ones. Its slope is \(3^i/2^k\), and its inverse image of a source class \(u\bmod M\) is a target coset in \(G\) of Haar measure \(1/(3^i M)\). Explicitly the forward image of \(u+MG\) in \(G\) under the word is an affine translate of \(3^i M G\); target binary bits are free. Native transport thus gives joint mass \(2^{-k}/M\). The parity words run through the binary residue cylinders bijectively. This proves full profinite Haar and therefore the asserted weak convergence along every selection of critical measures. The independent gamma coordinate in the critical mixture theorem gives the stated further limit.

At each fixed \(p>1\) the [binary survival support theorem](../explorer_a/BINARY_SUPPORT_OF_CRITICAL_THERMAL_LAWS.md) gives a Haar-null binary carrier. Such measures can approach full Haar weakly as \(p\downarrow1\). Formula (1) identifies that endpoint, while the convergence and the conductor-by-conductor uniqueness proof give no fair-parity estimate through arbitrary physical time at any fixed \(p>1\). Full ordinary Collatz remains open.

Five finite rational ledger and cylinder identities compile locally with Lean 4.36.0 and Std. The analytic row floor, the measure iteration, and the limiting conclusions above are written proofs. [Finite kernel](FirstPowerEndpoint.lean) · [Local axiom receipt](../../../reports/astra-open-horizon-20261129/explorer_c/first-power-endpoint-lean.txt)

## An ordinary signed control attains the physical rate and the finite-window transition

Let \(D_-\) be the full component of \(-1\) under the shortcut on **ordinary negative integers**. At \(a\in D_-\) put \(d=|a|\), and for \(p=1+\epsilon>1\) give it mass \(|a|^{-p}/Z_-(p)\), where \(Z_-(p)=\sum_{a\in D_-}|a|^{-p}\). These are exact finite-defect native measures with \(s=p\): on a branch of slope \(A\) and intercept \(b\), the source modulus is \((|y|+b)/A\), so (2) is the exact ratio of the two point masses. The whole negative component contains every legal inverse source. Formula (4) and its disjoint-shell sum therefore apply, with the mass at \(d\le1\) exactly \(1/Z_-(p)\). Since \(Z_-(p)\le\sum_{n\ge1}n^{-1-\epsilon}\ll1/\epsilon\), we obtain
\[
    Z_-(1+\epsilon)\asymp1/\epsilon,\qquad
    \Pr_{-}\{d=1\}\asymp\epsilon.                                  \tag{6}
\]
In particular the linear finite-defect bound in (1) is sharp for the native equations on an actual signed integer component. This control uses the genuine signed cycle and its complete ancestor set. It is not asserted to be a true critical temperature limit from an escaping positive component.

Its behavior at increasing finite conductors can be located from both directions. For any integer \(M\ge2\), let \(\lambda_{\epsilon,M}\) be the signed source reduced modulo \(M\), and \(u_M\) the uniform law on that quotient. Then
\[
   \|\lambda_{\epsilon,M}-u_M\|_{\rm TV}
      \ll\sqrt{\epsilon\log(2+M)}
      \quad (0<\epsilon\le1,\ \epsilon\log(2+M)\le1),                 \tag{7}
\]
whereas the distance tends to one on every sequence with \(\epsilon\downarrow0\) and \(\epsilon\log M\to\infty\).

For (7), write \(A(n)={\bf1}_{-n\in D_-}\) for \(n>0\). On each dyadic octave \(N\le n<2N\), the fraction with \(A(n+j)\ne A(n)\) is \(O(\min(1,\sqrt{\log(2+M)/\log(2N)}))\), uniformly for \(0\le j<M\). Use the established growing-gap binary absorption estimate with signed starts \(-n,-n-j\). Its proof counts failure of equality of the two affine-word expressions, a property of the residue modulo the word length's power of two. This transfers directly from any sufficiently high positive representatives of the same residues to the negative starts with the same additive shift. A successful affine identity gives a genuine merger for the signed map. No statement about ordinary positive components meeting negative components is needed. [PR146, growing additive gaps, bound (1) and its symbolic proof](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

For the unnormalized weight \(A(n)n^{-1-\epsilon}\), translation by \(j\) changes the smooth factor and its positive boundary by total \(O(1+\log(2+M))\). This follows by telescoping the decreasing weights, using \(\sum_{n\le M}n^{-1-\epsilon}\ll1+\log M\). The component indicator contributes at most
\[
 C\sqrt{\log(2+M)}\sum_{k\ge0}\frac{2^{-k\epsilon}}{\sqrt{1+k}}
       \ll\sqrt{\log(2+M)/\epsilon}.
\]
Divide by (6), project to the finite quotient, and average all its translates, whose average is exactly uniform. This proves (7). For the opposite regime, (6) and the elementary Dirichlet tail give \(\Pr_-(|a|>\sqrt M)\ll M^{-\epsilon/2}\). The remaining negative integers fall into at most \(\sqrt M\) residues, of total Haar mass at most \(M^{-1/2}\). Thus their total variation distance tends to one as claimed. In particular near-Haar behavior through \(h=o(1/\epsilon)\) binary bits coexists here with eventual all-odd parities at every fixed \(p>1\).
