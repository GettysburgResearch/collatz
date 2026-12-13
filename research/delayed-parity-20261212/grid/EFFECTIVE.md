# Quantitative clocks and effective thresholds

**PROPOSED written results.** Use \(T(2u)=u,\ T(2u+1)=3u+2\)
and binary Haar input x. Put \(D_j=Q_j(x+h)-Q_j(x)\) for the
difference in odd counts through j dates, \(M_j\) the indicator
of a parity disagreement at date j, and \(T_j=1_{\{D_j=0\}}\)
in this note. The shift h is fixed before sampling x. All results
average over x. No conclusion is drawn for a prescribed ordinary
input.

* **G16** gives a quantitative, unconditional form of the clock
  estimate from PR 232. It also bounds the empirical joint law
  of growing words at dates of unequal counts.
* **G17**, conditional on the effective tangent input of
  [TANGENT](../cycles/TANGENT.md), gives algorithms for the
  constants in [G1](DEFECT_CAPACITY.md), the two moment estimates
  in [G3](RELEASE.md), and the limiting **minima** in
  [G12](CROSSOVER.md). In particular it gives a computable
  last exceptional scale at any fixed positive tolerance
  uniformly on compact subintervals of the crossover.
  There is no practical size claim.

For G17 we assume the short logarithmic tangent assertion and
related conventions specified in TANGENT, from the unverified
[December 11 OpenAI preprint at the pinned source](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5316-L5339).
The only resulting arithmetic theorem needed is TANGENT (1) for
rational forms at infinity, two and three. The analytic inputs
and geometric arguments are as in the named local notes with
their pins. We give details on uniformity, on the nonconstructive
compactness in a geometric input and on avoiding an ineffective
martingale limit.

## 1. A rate for the disagreement clock

**G16.** For \(N\ge16\) put
\[
       R_N=\sqrt{\frac{\log\log N}{\log N}}
\]
with natural logs. Uniformly in h,
\[
    \mathbb E\max_{n\le N}\left|\sum_{j<n}(2M_j-1+T_j)\right|
                         \ll N R_N .                              \tag{1}
\]
More generally let I be a deterministic interval of m consecutive
dates in \([0,N)\) with \(m\ge\sqrt N\). Take
\(J=\{j\in I:D_j\ne0\}\) and \(b=|J|/m\).
For \(d\ge1\) let \(P_d\) be the sum over J of point masses at
the actual pairs of length-d parity words starting at j, divided
by m. Let \(U_d\) be the uniform law on all \(4^d\) pairs. Then
\[
         \mathbb E\|P_d-bU_d\|_{\rm TV}\ll\sqrt d\,R_N             \tag{2}
\]
with the half-\(\ell^1\) convention. In particular the error
tends to zero even for \(d=o(\log N/\log\log N)\).
The constants in this section are effective. Both statements
allow \(h\in\mathbb Z_2\).

We quantify the argument of PR 232, fa63693e44312363bec66d8d3acb71dd55c68248,
`research/pointwise-20261212/capacity/SPECTRUM.md` §2.
Given the prefix of j digits, the two current states have a
conditional Haar line law of slope \(3^{D_j}\), since the two
fresh tails have slopes \(3^{Q_j}\) in the common remaining
digits. The indicator \(M_j\) is predictable, and \(D_{j+1}-D_j\)
is zero or a fresh fair sign accordingly. The expected number
of mixed departures from ties in I is at most \(\sqrt m\):
it is the expected increase in \(|D|\), bounded by the expected
absolute change of D by the triangle inequality and then by
the square root of its increment variance. Thus J has expected
boundary count \(O(1+\sqrt m)\).

At a nonzero gap d' the mean wait including the next disagreement
is at most \(2+v_2(3^{|d'|}-1)\le4+\log_2 N\) on I.
Indeed r matches require equality modulo \(2^r\) by the parity
bijection, with conditional probability at most
\(\min(1,2^{v_2(3^{|d'|}-1)-r})\). The valuation bound follows
by repeated squaring. In disagreement time the gaps follow a
simple symmetric walk. Truncate at the end of I and append
fresh signs as necessary. The decision to use each actual sign
is made before that sign is revealed. For any direction
\(3^{D_j}\bmod 2^l\) specified at the start of a remaining
interval in I, the conditional expected number of remaining
dates in J with that direction is bounded by
\[
                C(1+\log N)(m2^{-l}+\sqrt m).                     \tag{3}
\]
Indeed the order of three modulo \(2^l\) is at least \(2^{l-2}\).
At step i of the sign walk, the probability of any prescribed
residue class of gaps modulo P is \(O(1/P+1/\sqrt{i+1})\).
Use the two monotone halves of the binomial probabilities and
the maximal atom bound, allowing the parity restriction in the
step size. Sum for \(0\le i\le m\), using the preceding waiting
bound at nonzero visits. The zero visits cost nothing here.

Put \(K=\lfloor(\log_2 m)/4\rfloor\), taking m large enough
that \(K\ge1\). First replace the observations in \(P_K\)
by their respective conditional laws given their starting
prefixes, obtaining P. In residue coordinates each is uniform
on a line over \(\mathbb Z/2^K\), and the parity map just
permutes each marginal alphabet. For two lines of slopes A,B
their inner product times \(4^K\) is at most
\(1+\sum_{l=1}^K2^l1_{\{A\equiv B\bmod2^l\}}\) by solving
the intersection congruence. Apply (3) with the earlier date
fixed, including the diagonal. This gives
\[
      \mathbb E\,4^K\sum P^2
        \ll 1+(1+\log N)(K+2^K/\sqrt m).
\]
The centered word indicators at two dates at distance at least K
have zero expected inner product by conditioning at the later
date. Their Euclidean norms are bounded by two. Therefore
\(\mathbb E\,4^K\sum(P_K-P)^2\le8K4^K/m\), and
\[
                 \mathbb E\,4^K\sum P_K^2\ll(1+\log N)^2.
\]
Use natural logarithms for relative entropy. With the zero-mass
case contributing zero,
\[
   \mathbb E\,[b\,{\rm KL}(P_K/b\,\|\,U_K)]
     \le \log(1+\mathbb E\,4^K\sum P_K^2)+2/e
     \ll\log\log N .
\]
This follows by the order-two entropy bound, Jensen and
\(-b\log b\le1/e\).

For \(d\le K\) split the K letters into \(\lfloor K/d\rfloor\)
disjoint d-blocks and a remainder. The relative entropies of
the normalized block marginals sum to at most the full relative
entropy by subadditivity. Pinsker and Cauchy–Schwarz bound the
average of the expected total variation errors for the unnormalized
blocks by \(O(\sqrt{d\log\log N/K})\). Moving a block marginal
back to the first one translates J by at most K, costing expected
total variation \(O(K/\sqrt m)\) by the boundary count. This
proves (2). For larger d the trivial bound suffices.

At \(d=1\) the proportion of disagreements within J, normalized
by m, thus differs from \(b/2\) by \(O(R_N)\) in expected absolute
value. Add the \(O(\sqrt m)\) tied disagreements in expectation
to get the same rate for the clock sum divided by m. Split
\([0,N)\) into \(\lceil\log N\rceil\) intervals of almost equal
length. Sum the expected absolute errors and bound a final
incomplete interval by twice its length. This gives (1), with
small N absorbed by effective absolute constants.

## 2. Effective arithmetic and horizontal slices

The rest of the note assumes the tangent input. Here is the
precise scope of **G17**.

* The absolute comparison constants in DEFECT_CAPACITY G1 can
  be obtained by an algorithm from the cited proofs.
* Given rational \(\epsilon>0\), one can compute integers
  \(k_0,C\) so that for \(k\ge k_0,\ \sqrt a\ge Ck\)
  the two ratios in RELEASE (1) are within \(\epsilon\) of one
  for every odd positive g.
* Given rational \(\epsilon>0,\ 0<c_0<c_1\), one can compute
  \(k_0\) so that for \(k\ge k_0,\ c_0\le k/\sqrt a\le c_1\),
  the two minima in CROSSOVER (1) are each within \(\epsilon\)
  of the respective right side there **at \(c=k/\sqrt a\)**.

No effective bound for the proof-search cost in the external
preprint is needed beyond the claimed computability.

### Separated valuations

Use PR 230 at f5fd2bf15543c05146dcfd4d0561eea82cfcb07b
under `research/ordinary-rigidity-20261212/`, especially
`altitude/QUADRATIC.md` and `iris/SLICES.md`.
For QUADRATIC §2 (5) there are at most \(1+3/\rho\) tiles and
finitely many systems of bases on the differences. The normalized
integral vector has sup norm at most \(2\cdot 3^{2T}\).
The product of absolute values in a violation is bounded by
\(2^n3^{-T}\) with n the number of tiles. For effectively large
T use TANGENT (1) with exponent \(1/4\). Each computed proper
subspace gives a nonzero rational relation \(\sum_i c_i Z_i=0\)
as in QUADRATIC. Compute the spread of the binary valuations
of the nonzero \(c_i\). As soon as \(\gamma\rho T\) exceeds
this spread, a unique term of least valuation rules out the
relation. Taking the finite maximum gives an effective threshold.

Likewise RELEASE §1 uses finitely many systems for any specified
rational separation and fixed integer block length factor.
The displayed integral height and exponential saving there give
a positive rational exponent for TANGENT (1). The archimedean
ratios \(2^{3M}3^{-4M}\) exclude each returned rational
relation effectively by comparing its first nonzero coefficient
with the sum of all later absolute values times this ratio.
Thus the threshold at fixed block length is computable.
For a target exceptional proportion first choose the block
length factor large enough using the explicit neighborhood cover
at the end of that section, then the required lower bounds on
M and \(N/M\).

### Two finite searches replacing geometric compactness

We explain why the constants in SLICES (1) and the strengthened
horizontal estimate of PR 232 TOWERS (5) can now be obtained.
Only \(\alpha=3/4\) is needed. In SLICES §§2–4 the positive
gap on most lines was proved by compactness. We search **directly
for finite subdivision rules** whose existence is proved there.

All the following finite tests use linear inequalities over
the ordered field generated by \(\mu=1-\gamma/2\), or equivalently
real quantifier elimination over this field. Signs are decidable:
\(\gamma=\log_2 3\) is irrational by unique factorization and
transcendental by Gelfond–Schneider, and numerical approximations
with certified error suffice for a nonzero polynomial. In each
test quantify over the real rectangle and tile parameters.
Triangle and rectangle intersections, admissibility, disjointness
in \(u>0\), and the separated-sublist packing condition
SLICES (2) are all first-order conditions for bounded lists.
In particular (2) may quantify over the box and its scale with
each subset of the finite list tested separately.

Here is a convenient cardinal bound. For a box of sides at most
\(2R\) near an admissible rectangle and \(0<L\le R\), at most
\(10^4(R/L)^2\) tiles of side at least L meet the part of that
box in the rectangle, provided the rectangle's left edge is
at least \(2R\). Shrink each tile about a point of intersection
to side \(L/4\). These copies have area \(L^2/32\), are disjoint
and lie in \(u>0\) in the enlarged box of sides at most \(4R\).
The shear from v to w preserves area. The same count works for
the whole rectangle at \(R=T\).

First make the exceptional-band bound in SLICES §4 effective.
Normalize the local R there to 1, in the strip of width 1 and
within distance 1 in w of the chosen line. For a trial integer
\(K\ge10\) retain the tiles of side at least \(2^{-K}\)
meeting this part of the parent. Impose disjointness, the
parent geometry and SLICES (2) for this local box at scale 1,
with \(A=100\), separation \(2^{-K}/2\), and sides between
\(2^{-K}\) and 1. Test whether for every such list some
\(10\le l\le K\) satisfies
\[
                   2^{-l} n_l<10^{-5},
\]
where \(n_l\) counts retained tiles of side at least \(2^{-l}\)
meeting the strip in the parent within w-distance \(2^{-l}\)
of the line. This is a finite test using the preceding bound.
It succeeds for some K by the proof of (4) in SLICES §4.
Indeed tiles of side above one are bounded in count. For the
others bin h with width \(2^{-K}/2\). The sum of maximal
sides per bin is bounded by 200 from even and odd bins. In a bin
and a dyadic side range \([s,2s]\), any contributing tile meets
within \(O(s)\) of the bin at the indicated w. Disjointness
bounds their number absolutely by the same shrinking argument.
Sum the side ranges geometrically within each bin. This proves
\(\sum_l 2^{-l} n_l=O(1)\) uniformly in the abstract tests.

For the resulting K the actual local scale threshold \(R_0\)
is computable by QUADRATIC (5), as in SLICES §2. The elementary
strip and protected-edge argument of SLICES §4 now applies.
The bound on lines with one tile covering more than
\((1-e)T\) in SLICES §1 has an effective constant, for example
\(10^8 e\) for the exceptional fraction at \(e\le1/20\)
by the preceding count with \(L=T/2\), the tent slopes and
height \(T/32\). Thus the excess g of **total** levels over
the first requested level k has
\[
             \Pr(g>j)\le \min(1,C_* 2^{-j}),\qquad
                            C_*=10^8\,2^{K+6}.                   \tag{4}
\]
Here g is zero without additional refinements. Indeed apply the
strip argument with \(e=2^{-k-j+3+K}\) when \(j\ge K\) and
\(e\le1/20\). If \(eT/8<R_0\), the width by level \(k+j\)
is already below the termination threshold, which one can take
at least \(R_0\). The other finitely many j are absorbed by
\(C_*\). These probabilities use the whole parent as in SLICES.

Now fix a small rational \(\delta<(1-\alpha)/4\).
For the main rule search jointly over \(k_0,k_1\) with
\(1\le k_0\le k_1\), \(c'=2^{-l}\) with \(l\ge0\) integral and rational
\(0<\rho<1\). Normalize the parent width to one, retain sides
at least \(L=2^{-k_1}\), and impose the abstract SLICES §2
assumptions including (2) down to this L with \(A=100\).
Require that for every admissible such parent some
\(k\in[k_0,k_1]\) has at least \(c'2^k\) normal dyadic children
in all but a fraction \(\delta\) of its w bands. Count only
boxes avoiding tiles of side at least \(2^{-k}\).
By the cardinal bound this test is finite. Also require
\[
          (1-\delta-\alpha) k_0+\log_2 c'
                     -\alpha \sum_{j\ge0}\min(1,C_*2^{-j})\ge1 .  \tag{5}
\]
The search terminates by the abstract gap in SLICES §§2–3
and the grid excess argument in §4. They give a fixed \(c'>0\)
and \(\rho>0\) allowing arbitrarily large \(k_0\) with a
corresponding \(k_1\). Reducing \(\rho\) only strengthens
the packing hypothesis. The actual scale threshold again
follows effectively from QUADRATIC (5), using the smallest
tested separation on the fixed ratio range of box scales.
Restoring omitted small tiles leaves every tested child normal
for the full list as well.

By (4)–(5) the surplus \(\log_2 H-\alpha(k+g)\) of SLICES §5
has conditional expectation at least one and an effective
exponential moment bound, where H is the child count, one on
refined exceptional bands. Taylor's estimate there gives a
computable positive \(\lambda\) for the supermartingale.
For example bound the second-order remainder by summing
\(O((k_1+j+1)^2 2^{(k_1+j+1)/2})\) against (4) for
\(\lambda\le1/2\), then take \(\lambda\) small compared to
the reciprocal of the sum. Choose the stopping cutoff to
make the lost mass as small as desired. The disjoint first
crossings cost at most \(3\cdot2^{k_1}\) children, enlarging
short test intervals to the chosen scale threshold costs an
effective factor, and movement to a changed bit has a fixed
bounded cost by SLICES §6. This gives both the SLICES constants
and those of TOWERS (5) by its conditional-mass argument.

### Consequences at finite horizons and below crossover

In DEFECT_CAPACITY this was the only ineffective input. To spell
out the remaining choices, the wait and survival estimates in
§§2–3 use binomial bounds with computable constants by Stirling's
inequalities and geometric tails on dyadic ranges. The stopped
intercept sums in §4 have ratio
\((1+\sqrt3)/(2\sqrt2)<1\) times polynomial weights. Thus one
can compute the cutoff beyond which the stated drift of the
comparison function holds. Below that cutoff the fusion paths
there give probability at least \(2^{-b}\) for the indicated
finite b. Taking the constant in the comparison function large
enough for this finite range is effective. The carry-free
costs in §5 use these same bounds and Hoeffding. The rectangle
and bit moves in §6 have specified linear scales and bounded
roundings. In §7 one can first bound the odd proportion by
\(1/2+1/100\) for sufficiently large indices, giving an explicit
ratio less than one in the intercept sum, then take the fixed
lag large enough and sum the two geometric series. In §8 take
the interior cutoff larger than the resulting support bounds,
then use the displayed \(2^{-cB}\) estimate. Bounded indices
or horizons are absorbed by \(H_n\ge1\) when the set is nonempty
and the diameter bound in §1. This gives the asserted algorithms
for the constants in G1. The same effective probability estimates
give the TOWERS local cost (2)–(3) by integration of its kernel.

For RELEASE (2) choose the discarded end fraction and slice
loss small in terms of the desired tolerance, then the rectangle
factor \(\theta\) small relative to these and the computed
local cost. The binomial tails, stack crossing errors and
intercept bounds in RELEASE §3 are effective. The only
qualitative arithmetic step in the non-normal band count is
RELEASE §1, now effective for the finite list of rounded
positions. This computes lower bounds on \(M,N/M\) for any
desired error in (2). Use its binomial transfer in RELEASE §4,
choosing the window by Hoeffding and the maximal atom by Stirling,
to make \(\mathbb E\sum_{j<k}T_j\le\eta k\) in the released
experiment for any prescribed \(\eta>0\). All the preceding
parameters may be chosen rational by strict slack.

Then (1) shows
\(\mathbb E|\sum_{j<k} M_j-k/2|\ll(\eta+R_k)k\).
Realize the gap as a simple walk at clock \(\sum M_j\), with
the independent signs for matching dates supplied in advance,
as in RELEASE §4. This clock is a bounded stopping time.
The expected absolute difference from the walk at
\(\lfloor k/2\rfloor\) is at most the square root of the
expected time difference, by the stopped second moment formula
between the minimum and maximum times. Ordinary simple walk
absolute moments are effective by the central binomial formula.
This proves the second assertion of G17.

## 3. Finite cumulative budgets

We next make CROSSOVER (4) effective to fixed **additive**
precision. Fix rational \(R>1,\ 0<\zeta<1\) and take actual
positive triangles with \(|Q_i|\le R,\ p_i-r_i\ge\zeta\),
using the data of CROSSOVER §1. For any rational \(\delta>0\)
we can compute \(k_0(R,\zeta,\delta)\) so that for every
\(k\ge k_0\), every g and every \(0\le t\le1\),
\[
              \sum_i(\min(p_i,t)-r_i)_+\le t+\delta .             \tag{6}
\]
Indeed for \(k\ge100/\zeta\) the count is at most
\(D=\lceil10^4(R+1)/\zeta^2\rceil\) by the disjoint shrunken
interiors in CROSSOVER §1. Raise each \(r_i\) by
\(\xi=\min(\zeta/4,\delta/(4D))\) for the active-set argument,
losing at most \(\delta/4\) in (6).
For \(P_i=\min(p_i,t)\) use only the indices with
\(P_i>r_i+\xi\). Whenever two indices are simultaneously
active after this trimming, their \(Q_i\)'s are separated by
at least \(\xi/(2\gamma)\) at effectively large k.
Indeed at such a common time both original intervals have
length greater than \(\xi/\gamma\), with left endpoints
differing by \(|Q_i-Q_j|\). If closer, moving the time down
by \(4/k\) still gives an overlap with all slacks above
\(3/k\) for sufficiently large k, violating disjointness.

For each possible list size use the rational vector
\(Y_i=3^{q_*-q_i}u_i\) of CROSSOVER §2 and recurse on rational
subspaces W, starting with the whole space. A vanishing
coordinate on W rules out that space. For each dependent
subset of the coordinate forms on W compute one fixed rational
relation. The preceding separation excludes that subset
from simultaneous activity for effectively large k, by the
spread of ternary orders of the relation coefficients. Thus
the trimmed active sets are independent on W.

Consider now any of the finitely many chart and basis choices
on W in the proof of CROSSOVER (5). The same products as there
give, off a computable finite list of proper subspaces of W,
\[
 \max_{L\ {\rm basis}}\sum_{i\in L}P_i-\max_i P_i
                   \le\min_{L\ {\rm basis}}\sum_{i\in L}r_i
                         +\delta/2 .                              \tag{7}
\]
Indeed a violation saves \(2^{-\delta k/2}\) at the three
places, with exact finite \(\alpha_i=r_i-\gamma Q_i\) and
\(\beta_i=\gamma Q_i\) in that argument. The chart vector after
clearing by \(3^{\max q_i-q_*}\) has sup norm at most
\(2^{(1+4R)k}\). Apply TANGENT (1) with exponent
\(\delta/(4+16R)\), pulling the exceptional spaces back by
the chart. In dimension one use the product formula on fixed
rational multiples as there. Continue on the proper subspaces,
strictly decreasing dimension. Take the largest of the computable
thresholds over the finite tree. Enlarging \(r_i\) on the right
of (7) is harmless. The same greedy integral argument as for
CROSSOVER (4) gives (6), uniformly over t without discretizing t.

## 4. Finite heat inequalities

In the released experiment, condition on b and write
\(X_j=D_j/\sqrt k,\ f_{k,b}(t)=\mathbb E_b|X_{\lfloor kt\rfloor}|\).
We use \(o_{\rm eff}(1)\) for an error with a computable
threshold at any positive tolerance, uniform in b and the fresh
shift. Write \(j_b(s)=\Pr_b(D_{\lfloor ks\rfloor}=0)\).
The following estimates avoid any modulus for a functional
central limit theorem. For \(\lambda>0\) fixed and a set A of
dates that is a union of at most H integer intervals, fixed given
b, one has for \(n\le k\)
\[
 \begin{split}
 f_{k,b}(n/k)&\ge
   \frac1{2\sqrt\pi k}\sum_{\substack{j<n\\j\in A}}
    \left(\frac1{\sqrt{\lambda+j/k}}
                -\frac{\Pr_b(D_j=0)}{\sqrt\lambda}\right)
    -O(\sqrt\lambda)-o_{\rm eff}(1),                              \tag{8}\\
 f_{k,b}(t)&=\sqrt{t/\pi}
      -\frac1{2\sqrt\pi}\int_0^t\frac{j_b(s)}{\sqrt{t-s}}\,ds
      +o_{\rm eff}(1),                                             \tag{9}\\
 2\mathbb E_b X_k^2&=\frac2{\sqrt\pi}
                \int_0^1\frac{f_{k,b}(t)}{\sqrt{1-t}}\,dt
                        +o_{\rm eff}(1).                           \tag{10}
 \end{split}
\]
The error in (8) may depend on \(\lambda,H\), and (9)
is uniform on \([0,1]\).

Here are details. For a smooth test \(F(s,x)\) and a time
step \(1/k\), conditional Taylor expansion gives
\[
 \mathbb E_b(\Delta F\mid\mathcal F_j)
    =k^{-1}(F_s+\tfrac12 M_j F_{xx})(j/k,X_j)+O_F(k^{-2}),
\]
using the symmetric sign when \(M_j=1\). We use bounded
derivatives of positive orders through four. For sums of these
expectations over A, one may replace \(M_j\) by
\((1-T_j)/2\) at effective total cost
\[
        O_F\big(\sqrt\theta+(H+1/\theta)R_k+1/k\big)
                \quad(1/k\le\theta\le1).                         \tag{11}
\]
Indeed cut A into pieces of length at most
\(\lfloor\theta k\rfloor\) and freeze \(F_{xx}\) at each left
endpoint. The expected spatial change is \(O(\sqrt\theta)\)
by the increment variance, and the frozen terms cost (1)
on each piece. Take \(\theta\) small, then k large.

Use the Gaussian smoothing \(G_\lambda\) of CROSSOVER §4.
All derivative bounds used with parameters in
\([\lambda,1+\lambda]\) are computable from the Gaussian.
For any \(j\le k\) apply (11) backwards on \([0,j/k]\)
to \(F(s,x)=G''_{\lambda+j/k-s}(x)\).
The heat equation leaves just
\(-T_l G^{(4)}_{\lambda+(j-l)/k}(0)/(4k)\) at date l in
the main sum. This term is nonnegative. Hence
\[
       \mathbb E_b G''_\lambda(X_j)
              \ge G''_{\lambda+j/k}(0)-o_{\rm eff}(1).
\]
Forwards, the conditional drift of \(G_\lambda(X_j)\)
is nonnegative by convexity. Keep the dates of A before n,
use (11) and the last inequality, subtract the tied contribution
\(G''_\lambda(0)\Pr_b(D_j=0)/(4k)\) per kept date, and use
\(\|G_\lambda-|\cdot|\|_\infty\le\sqrt{\lambda/\pi}\).
This proves (8).

Backwards with \(F(s,x)=G_{\lambda+n/k-s}(x)\) the main
sum instead gives the smoothed negative kernel in (9) at
\(t=n/k\). For fixed \(\lambda\) the Riemann replacement
against the step function \(j_b\) costs
\(O(1/(k\lambda^{3/2}))\). Deleting \(\lambda\) costs
\(O(\sqrt\lambda)\) by integration, since \(0\le j_b\le1\).
Moving t to the nearest earlier date costs \(O(k^{-1/2})\)
by the same kernel estimate. First choose \(\lambda\) small,
then apply (11) at that fixed \(\lambda\). This gives (9).
Integrating (9) with the Abel kernel as in CROSSOVER (9)
and using (1) proves (10).

## 5. Effective convergence of the minima

Let \(c=k/\sqrt a\in[c_0,c_1]\) and keep the binomial variable
\(z=(b-b_*)/k\) and the normal \(Z\) of CROSSOVER with this c.
The distribution functions differ by \(O_{c_0,c_1}(1/k)\)
by Berry–Esseen and the bounded centering shift. Constants here
and below are effective under the stated assumption.

Fix \(R>1\) and a small \(\eta>0\). Use the board argument
of CROSSOVER §3 with slice loss \(\delta>0\) and
\(T=\lfloor\theta k\rfloor\), for \(\theta\) small relative
to \(\eta\). Use the actual finite triangles with
\[
           |Q_i|\le R+5,\qquad p_i-r_i\ge\kappa\theta/2
\]
in place of the limiting triangles. Here \(\kappa\) is the
absolute saving in the rounded non-normal contact argument.
Write \(\mathcal T_*\) for their union and \(\mathcal B\) for
the union of closed tubes of radius \(C\theta\) around their
closures, using a sufficiently large absolute C. One can take
rational \(\kappa,C\) effectively by the barycenter construction
in RELEASE §2. In that construction the shrunk side is \(T/2\),
the three barycenter slacks are \(T/6\) before bounded rounding
and the date and grade changes are \(O(T)\).

For each b take A in (8) to consist of the dates j with
\((z,j/k)\notin\mathcal B\). Its interval count is at most
one plus the effective count D of §3 here, by convexity.
The normal-band estimates give
\[
 \frac1k\sum_{j<k}
        \Pr(D_j=0,\ (z,j/k)\notin\mathcal B)
 \ll_{c_0,c_1} \Pr(|z|>R)+\eta+O_R(\delta)
                   +O_\delta(\sqrt\theta)+o_{\rm eff}(1).         \tag{12}
\]
Here and below probabilities involving z average over b.
There is no passage to a limiting list in (12). Every
non-normal contact in the retained window gives an actual
triangle of the displayed size and a contact within the tube
as in CROSSOVER §3, taking \(k^{-1/3}\) negligible relative to
\(\theta\). The remaining costs and all thresholds are effective
by §2 above.

Average (8) over b. The sum of the positive terms through
\(n=\lfloor kt\rfloor\) can be replaced by
\[
    \frac1{2\sqrt\pi}\int_0^t
          \frac{\Pr((Z,s)\notin\mathcal B)}{\sqrt s}\,ds           \tag{13}
\]
at cost \(O(\sqrt\lambda)+o_{\rm eff}(1)\) for fixed
\(\lambda,D\). Indeed the sections in z are unions of at most
D intervals, so the normal replacement costs \(O(D/(k\sqrt\lambda))\).
For each Z the time sections have the same interval bound,
so the Riemann replacement with the smoothed weight costs
\(O((D+1)/(k\sqrt\lambda)+1/(k\lambda^{3/2}))\).
Removing the smoothing costs \(O(\sqrt\lambda)\).
By (6) with tolerance one, the sum of triangle heights is
at most two. Thus the area of \(\mathcal B\setminus\mathcal T_*\)
is \(O(\theta)\) by the perimeter bound in CROSSOVER §3.
Replacing \(\mathcal B\) in (13) by \(\mathcal T_*\) therefore
costs \(O_{c_1}(\sqrt\theta)\) by discarding \(s<\theta\)
and using the bounded Gaussian density on the rest.

Take \(\lambda\) small first. Then take R large by the binomial
tail bound, \(\eta,\delta\) small, and \(\theta\) sufficiently
small to make (12) divided by \(\sqrt\lambda\) as small as needed
for large k. Now (8), (10) and (13) prove lower bounds for
the two ratios of the form
\[
             1-\int_0^1 w(s)\Pr((Z,s)\in\mathcal T_*)\,ds
                          -\epsilon'                               \tag{14}
\]
for any desired rational \(\epsilon'>0\), with a computable
threshold. All choices before this last threshold fix D as well.

For either weight bound the loss integral by the sum over
triangles. Arrange their durations consecutively in order of
increasing \(p_i\). By (6) with small tolerance \(\nu>0\)
every new start is at most \(r_i+\nu\).
Clip the schedule at time one, extending w by zero to the right.
Compared with the original integral, moving a start earlier
only increases its contribution. Moving it later by at most
\(\nu\) can lose at most
\(\int_0^\nu w(s)\,ds=O(\sqrt\nu)\), by monotonicity and
translation of the weight, with the spatial apex held fixed.
Thus the integral in (14) is at most
\[
                  \max_Q F_w(Q)+O(D\sqrt\nu)
\]
by CROSSOVER (11). Choose \(\nu\) sufficiently small after
fixing D. This proves the required lower estimates.

For the upper estimates use a full triangle with
\(q=b_*+\lfloor kQ\rfloor,\ g3^q\equiv1\bmod2^k\).
It suffices to use \(|Q|\le1\) by CROSSOVER (12).
For every fresh deterministic shift, (9) gives the uniform
upper bound \(f_{k,b}(s)\le\sqrt{s/\pi}+o_{\rm eff}(1)\).
The first-tie argument of CROSSOVER §4 thus gives, for fixed
\(\xi>0\) and every \(0\le t\le1\),
\[
             f_{k,b}(t)\le
        \sqrt{\min(t,\tau(z)+\xi)/\pi}+o_{\rm eff}(1).
\]
Here \(\tau\) uses Q. The precision is exactly sufficient even
at \(t=1\), and the rounding error \(1/k\) in the center is
absorbed by the fixed \(\xi\) margins. The failed grade tests
cost at most a constant times \(k e^{-2 k^{1/3}}\), and the
stopped intercept and remaining drift bounds were effective
in §2. Averaging and replacing z by Z costs \(O(1/k)\), for
example by integrating the probabilities of the interval
sections of \(\{\tau(z)<s\}\). Taking \(\xi\) small costs
\(O(\sqrt\xi)\). Thus (10) and the matching upper calculation
in CROSSOVER §4 give the desired estimates for both ratios
at any chosen center, uniformly on the indicated range.
Choose their respective maximizers to finish G17.
The maxima themselves are computable by compact interval
search since the integral is uniformly Lipschitz in Q for
bounded c and the endpoint singularity is integrable.
