# The real survival marks recover the whole hierarchy of bounded-below ordinary grades

PR193 already computed the unit derivatives and their ranks. PR222 then proved the entire bounded-below grade spectrum well-ordered in the ordinary increasing order, including nonunit sources and the same one-sided predecessor extraction. The hierarchy below independently reconstructs these theorems. [PR193 grade derivatives](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md) · [PR222 ordered grade spectra](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GRADE_ORDERED_REAL_SPECTRA.md).

Suppose \(C\) is an actual escaping component of the positive shortcut map. Use the existing corrected height \(\Xi(x)=x/F(x)\) and any choice of its integer odd grade \(b(x)\), where \(b\) increases by one at an odd departure and stays fixed at an even one. Put
\[
 {\cal K}_j=\{1\}\cup\{F(x):x\in C,\ x\ {\rm odd},\ 3\nmid x,\ b(x)\ge j\},
 \qquad
 {\cal A}_j=\{1\}\cup\{F(x):x\in C,\ b(x)\ge j\}.
\]
A prime on a subset of the real line means its set of accumulation points.

**Ordinary real order theorem.** Both sets are countable, compact, and well-ordered by their ordinary increasing real order. Their exact derivatives are
\[
                         {\cal K}_j'={\cal A}_j'={\cal K}_{j+1}.       \tag{1}
\]
Thus the finite Cantor–Bendixson rank of the mark of an odd ternary unit \(y\) in \({\cal K}_j\) is precisely \(b(y)-j\) when \(b(y)\ge j\). The only point left after all finite derivatives is 1, which disappears in the next derivative. For any such unit, all sufficiently close unit marks in a fixed bounded-below grade range actually come from predecessors of \(y\), including \(y\) itself. This topological statement concerns positive integer sources in a single escaping component, with the whole future used in their marks.

The three ordinary inputs are the exact homogeneous relation \(\Xi(Ux)=3\,2^{-e(x)}\Xi(x)\), the multiplicative mark \(F(x)=\prod_{i\ge0}(1+1/(3U^ix))^{-1}\) on positive odds, and uniform convergence of the high-vertex reciprocal tail on simple odd paths. Here \(U\) is the positive odd Syracuse map with \(e(x)=v_2(3x+1)\). In particular \(c\le F(x)<1\) for an absolute \(c>0\), \(F(2x)=F(x)\), and \(F(Ux)>F(x)\). Write \(\Xi(x)=\alpha\,2^{a(x)}3^{b(x)}\) with a positive common scale \(\alpha\). These are earlier source-qualified written results. [Ordinary homogeneous height and grade](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md) · [Simple-path reciprocal cutoff and earlier closed null mark carrier](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md).

## Every bounded-grade accumulation comes from an actual finite forward vertex

Consider distinct values \(F(x_i)\in{\cal A}_j\) with limit \(s<1\). Remove initial powers of two from the sites; this keeps both mark and grade. Choose \(M\) so large that every simple odd path remaining above \(M\) has product of its correction factors greater than \((1+s)/2\). The same bound holds on an infinite such path by the uniform reciprocal-tail estimate. For all large \(i\) the forward path from \(x_i\) therefore passes through some positive odd \(z\le M\). Pass to a subsequence with the same \(z\). If \(d_i\) is the odd depth from \(x_i\) to \(z\), then \(0\le d_i=b(z)-b(x_i)\le b(z)-j\). Pass again to fixed \(d\); it is positive since the sites have distinct marks.

Read the \(d\) inverse exponents from target \(z\) back to the source. Extract a subsequence on which each is fixed or tends to infinity. Some exponent must tend to infinity, since fixing every exponent fixes the source. Up to the first such exponent the reverse path is fixed. Let \(y\) be its last fixed vertex. This is an odd ternary unit, since it has an odd predecessor. Its grade is at least \(j+1\). The next inverse vertex \((2^{e_i}y-1)/3\) tends to infinity. Every remaining vertex with a bounded number of further inverse steps does too: each positive inverse is at least \((2v-1)/3\) at target \(v\). Thus on the whole subpath from \(x_i\) to \(y\) all the odd departures tend to infinity and their count is fixed and positive. Consequently
\[
          x_i\ \longrightarrow_{\rm orbit}\ y,\qquad
          F(x_i)<F(y),\qquad F(x_i)\longrightarrow F(y)=s.             \tag{2}
\]
The first assertion means actual forward arrival, not numerical convergence of integers. If the original sites were restricted to odd units, the target \(y\) is still a unit.

Conversely, at each odd ternary unit \(y\) there are arbitrarily large \(e\) with \(2^ey\equiv1\pmod3\) but \(2^ey\not\equiv1\pmod9\). The order of 2 modulo 9 is 6. The resulting odd unit predecessors \(x_e=(2^ey-1)/3\) satisfy
\[
                    F(x_e)=F(y)(1-1/(2^ey))\ \uparrow F(y).
\]
Their grade is \(b(y)-1\). The mark 1 is also an accumulation point in every grade cutoff: on a native forward odd ray the grade tends to positive infinity and its distinct marks increase to 1. This proves closedness and (1).

No strictly decreasing sequence can lie in either set. It would have a limit strictly below 1, and (2) would extract a subsequence *below* its own lower limit. In a subset of the real line, absence of an infinite strictly decreasing sequence is equivalent to being well-ordered by \(<\). On odd units the mark is injective: equality entails \(x/y=2^{a(x)-a(y)}3^{b(x)-b(y)}\); comparing the 2- and 3-adic valuations gives equality of the two coordinates, hence \(x=y\). This proves the rank claim, the intersection of the derivatives, and the last assertion by contradiction: a sequence of nonpredecessors approaching \(F(y)\) would have the fixed vertex in (2) equal to \(y\). A unit at the cutoff is isolated even from all other unit marks at that cutoff and above. Nonunit starting sites can occasionally share a mark; no injectivity assertion is needed for the well-order of \({\cal A}_j\).

## Physical one-sided tests

1. Let \(x_i\in C\) and \(t_i\in\mathbb Z\). Suppose the dyadically rescaled actual values \(x_i/2^{t_i}\) strictly decrease to a positive number. Then **every bounded interval of absolute odd grades is visited only finitely often**. On any fixed grade \(b\) in the interval the values \(\Xi(x_i)/2^{t_i}=\alpha3^b2^{a(x_i)-t_i}\) belong to a finite set, since \(F(x_i)\in[c,1]\) and the rescaled ordinary values lie in a compact positive interval. A constant subsequence would give a strictly decreasing sequence in \({\cal A}_b\), which is impossible.

   In particular, suppose one orientation of a persistent positive boundary has all its upper endpoints in this *same* escaping component. At successive finite left-child returns the odd upper endpoints satisfy \(B_{i+1}=2^{K_i}B_i-1\), where \(K_i\ge2\). With \(S_i=\sum_{l<i}K_l\), the values \(B_i/2^{S_i}\) strictly decrease and stay at least \(B_0-\sum_{l\ge1}4^{-l}>0\). An infinite sequence of these corners must escape every finite grade band. This does not fix the direction of its grades.

2. A nondiscrete fixed-grade cluster of physical dyadic mantissas has restricted arithmetic. Suppose \(x_i\) are odd, have the same grade \(b\), and \(x_i/2^{t_i}\) tends to \(\theta>0\) through distinct values. On a subsequence fix the normalized height \(P=\Xi(x_i)/2^{t_i}=\alpha2^a3^b\) as above. If \(\theta/P=1\), then \(\theta=P\). Otherwise (2) supplies an actual odd unit \(y\) at grade \(b+r\), \(r\ge1\), and
\[
                    \theta=P F(y)=2^{a-a(y)}\frac{y}{3^r}.            \tag{3}
\]
In particular \(\theta\) is rational with \(v_3(\theta)=-r\). The actual number of remaining odd steps from each site in that subsequence to \(y\) is exactly \(-v_3(\theta)\). All sufficiently large sites in the selected subsequence lie strictly below \(\theta\) after their dyadic rescaling. Formula (3) is a positive-source statement even though \(\theta\) may have a ternary denominator.

3. Fix \(B\ge1\), and let \(m_h>0\) be integer magnitudes whose genuine signed shortcut from \(-m_h\) reaches \(-1\) in \(\tau(m_h)\le h\). Suppose \(m_h/2^h\to0\). Along the indices where \(x_h=2^hB-m_h\) is in \(C\), its grade leaves every bounded interval as \(h\to\infty\). Remove initial powers of two if necessary, decreasing the rescaling exponent by the same amount. If the rescaled values repeat on a subsequence this cannot obstruct a proof, since all are strictly below \(B\) and their limit is \(B\); one can pass to distinct values. In a contrary fixed grade band, (3) rules out \(\theta/P<1\) since \(v_3(B)\ge0\). The only alternative is the exact equality \(\Xi(x_h)=2^h B\) on a subsequence. Then the ordinary additive defect is \(\Xi(x_h)-x_h=m_h\). Its negative shadow follows the same affine maps as \(-m_h\) through the signed arrival, since the two initial sources agree modulo \(2^h\). Indeed on each parity \(T_e(v)=\lambda_ev+e/2\), and \(T_e(x)-\Xi(T_e x)=T_e(x-\Xi(x))\). The defect would equal 1 at that positive date. On a genuine escaping odd site \(x\), it is strictly greater than 1: the standard series \(\Xi(x)-x=\sum_{j\ge0}2^{e_1+\cdots+e_j}/3^{j+1}\) is at least 1, with equality only for an infinite all-odd path, impossible for a positive integer. Even sites have a dyadic multiple of this defect. This proves the claim. [Ordinary defect series](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md).

   For \(m_h=1\), the \(h\) genuine odd departures from \(2^hB-1\) end at \(3^hB-1\), so
\[
            |b(3^hB-1)-h|\ \longrightarrow\infty
             \quad\text{on the indices }3^hB-1\in C.                 \tag{4}
\]
This excludes recurrence of the adjusted *grade alone*. Earlier positive tower results proved finiteness of individual adjusted synchronous classes on \(3^hB\). The signed-offset tower and integer-defect exclusion in (4) retain information absent from that class test. [Earlier positive tripling towers](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/TRIPLING_TOWER_MERGERS.md).

## A statement for all positive sources without an escape assumption

For any \(M,D<\infty\), consider odd sources reaching some positive state at most \(M\) with at most \(D\) odd departures. The set of their dyadically rescaled ordinary values in any compact subinterval of \((0,\infty)\) has no infinite strictly decreasing sequence. Thus along strict positive upper dyadic approximants to any real \(\theta>0\), the number of odd departures needed to hit any fixed bounded target set tends to infinity, assigning infinity when there is no hit.

Remove trailing halvings from the target if necessary by continuing to its odd part, and fix one target \(y\) and count \(d\le D\) on a subsequence. If \(t\) is the raw arrival time for \(x\), its finite mark is \(P=3^d x/(2^t y)=\prod(1+1/(3v))^{-1}\) over the \(d\) departures. This belongs to \([(3/4)^D,1]\), also when the path repeats. On a compact dyadic rescaling \(x/2^S\), one may fix \(t-S\) by this formula. Thus strict descent of those rescaled values would give strict descent of their finite marks. Inverse extraction from the fixed \(y\) through at most \(D\) odd steps proves this impossible as in (2): some inverse exponent tends to infinity and every variable tail mark lies strictly below its limit. If \(d=0\), only a fixed rescaled value is possible. Initial even factors may be removed without changing the conclusion. The direction is sharp: \(x_j=(4^j-1)/3\) for \(j\ge1\) hits 1 in one odd departure, and \(x_j/4^j\) strictly increases to \(1/3\).

The earlier compact null carrier permits arbitrary horizon and grade, and can have noncountable real support. Equation (1) is the sharper positive order topology that appears after a lower bound on the *actual absolute grade*. A bounded relative difference of odd counts between two moving trajectories does not itself provide that bound. Neither the order theorem nor the physical tests show that a nonconvergent component must contain a prohibited sequence. [Unconditional application to sampled tripling versus a true positive inverse tower](ANCHORED_TRIPLING_CLOCK_SEPARATION.md).
