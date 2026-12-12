# All ternary affine maps, including irrational slopes

**Proposed written theorem.** Let \(\log_3 2\le p<1\). Take
independent positive gaps with probabilities \(p(1-p)^{g-1}\),
and let \(\sigma\) on \(\mathbb Z_3\) be the law of
\[
                 Z=\sum_{j\ge1}3^{j-1}2^{-g_1-\cdots-g_j}.
\]
For finite binary words w in physical order use the maps \(F_w\)
of [Affine cuts](AFFINE_CUTS.md). Both the even and odd branch
maps count as letters. For finite positive measures write
\(\operatorname{ov}(\mu,\nu)\) for the mass of their greatest
common submeasure, obtained by taking minimum densities relative
to \(\mu+\nu\).

1. For **every** affine map \(G(z)=az+b\) over \(\mathbb Q_3\)
   with \(a\ne0\),
   \[
      \operatorname{ov}(\sigma,G_*\sigma)>0
       \quad\Longleftrightarrow\quad
      G=F_v F_u^{-1}\quad\text{for some binary words }u,v.          \tag{1}
   \]
   In particular both coefficients must be rational. The overlap
   masses and the restrictions on u,v in [Affine cuts](AFFINE_CUTS.md)
   apply unchanged, using [Critical records](CRITICAL_RECORDS.md)
   for equality in the bias condition.
2. For each \(\delta>0\) only **finitely many** affine isometries
   of \(\mathbb Z_3\) have overlap at least \(\delta\).
   In particular the overlap tends to zero uniformly as the maps
   approach the identity through distinct isometries.
3. For a 3-adic analytic map on an open neighborhood of
   \(\mathbb Z_3\), the common part comes entirely from open
   balls on which the map coincides with one of the rational
   affine maps in (1). For example a polynomial of degree at
   least two always gives mutual singularity.

These statements are about common parts of measures. The
exceptional null set may depend on the map. In (1) one cannot
assert a single full-measure set on which every pair of points
satisfies this restriction for all possible maps over
\(\mathbb Q_3\).

The approach here is to prove finiteness *before* rationality.
A small translation inside a long word acquires a random unit
multiplier when pulled back. A uniform estimate for the next
digits on all scales then forces little common mass. A separate
argument at first crossings produces repeated returns to the
finite set of maps. This works at zero drift as well, without
any bound for the time to reach a high multiplier.

## 1. A uniform estimate for the next L digits

For each k let \(Z_k\) denote reduction modulo \(3^k\), and set
\(h_k=H(Z_k)\), in nats. Use the trit depth k throughout,
equivalently the number of gaps. For a prefix w of k reverse
gaps put \(m(w)=\sum g_i\). On that event
\[
             Z=F_w(X)=\beta_w+M_w X,\qquad
             M_w=3^k2^{-m(w)},\qquad X\sim\sigma .                  \tag{2}
\]
Here w in a map subscript means the corresponding physical word,
starting with one and having length \(m(w)\). In particular
\(Z_k\) is determined by w, and X is independent of w.
The gap entropy
\[
                 H_g=-\log p-\frac{1-p}{p}\log(1-p)
\]
is less than \(\log 3\), as is seen at \(p=\log_3 2\) and by
monotonicity. We have \(h_k\le kH_g\). The increments of
\(h_k\) are nondecreasing, since conditioning additionally on
the first gap gives
\[
 H(Z_{k+1}\mid Z_k)\ge H(Z_{k+1}\mid Z_k,g_1)
                      =H(Z_k\mid Z_{k-1}).
\]
The equality uses the unit in (2) after stripping one power of
three. Write \(h_*\le H_g\) for their limit.

For any fixed \(H_g<H<\log3\) and any depth k there is a choice,
for each k-cylinder, of at most \(\exp(HL)\) descendants at
depth \(k+L\), with total retained probability
\[
                          1-o_{L\to\infty}(1)                     \tag{3}
\]
**uniformly in k**. To verify this let U be the first k gaps.
Compare the probability of the realized \(Z_{k+L}\) given U to
that given \(Z_k\). The expected log of their ratio is
\[
                  h_{k+L}-h_k-h_L\le Lh_*-h_L=o(L).
\]
The negative part has expectation at most one since the expected
reciprocal ratio is at most one. Thus the log ratio is at most
\(\epsilon L\) outside probability \(o(1)\), uniformly. Given U
the realized mass is at least the probability of the actual next
L gaps, at least \(\exp(-(H_g+\epsilon)L)\) with probability
\(1-o(1)\) by the law of large numbers. Take \(2\epsilon<H-H_g\)
and keep conditional masses at least \(\exp(-HL)\).

We also use recoverability of **any fixed number** r of gaps
from the full address, almost surely. This follows from Affine
cuts and Critical records. Here is a short independent argument
for just this fact. At a typical k-gap prefix,
\[
            m(w)=k/p+o(k),\qquad C_w=\beta_w/M_w\le e^{o(k)}.
\]
Indeed \(S_i=i\log3-m(w_{1:i})\log2\) has nonnegative drift,
and \(\max_{i\le k}S_i-S_k=o(k)\) by the strong law. Sum the k
terms of the real address before dividing by \(M_w\). Given
\(Z_k\) and the clock, the fractional part of \(C_w\) is fixed
and each possible integer part gives at most one w, by
[the slot test](CriticalRecords.lean). Thus
\(H(g_1,\ldots,g_k\mid Z_k)=o(k)\). To justify the entropy
bound, restrict to \(m\le 2k/p,\ C_w\le e^{\epsilon k}\) and
encode the exceptions by their original probabilities. The
information of a k-gap word is a constant times k plus a
constant times m, with second moment \(O(k^2)\), so the
exceptional entropy is \(o(k)\). Then decrease \(\epsilon\).
Conditioning on the entire Z can only reduce the entropy.
But by the chain rule and (2)
\[
        H(g_1,\ldots,g_k\mid Z)=kH(g_1\mid Z).
\]
This proves recovery and also atomlessness. The probability of
an atom cannot be positive since each infinite gap sequence
has probability zero.

## 2. No persistent common mass near the identity

Consider nonidentity isometries tending to the identity. Write them
\[
    G(z)=z+3^n(Az+B),\qquad A,B\in\mathbb Z_3,\qquad
                 \max(|A|_3,|B|_3)=1,\qquad n\to\infty.            \tag{4}
\]
Take a pair of addresses \(Z,\widetilde Z=G(Z)\) with a joint
subprobability whose two marginals are bounded by \(\sigma\).
We show its mass tends to zero. Lift to gap sequences using
recovery. All exceptional probabilities below can be charged
to the indicated individual marginal.

For fixed r, the first r gaps of both addresses agree outside
mass \(o(1)\) as \(n\to\infty\), uniformly in (4).
Indeed their common first n trits can predict the first r gaps
with error tending to zero, by approximation of a measurable
countable partition by finite cylinder tests.
For the common prefix w the two remaining addresses satisfy
\[
        \widetilde X=X+3^{n-r}2^{m(w)}(A Z+B).                    \tag{5}
\]

Fix a small tolerance. The valuation \(l=v_3(A Z+B)\) exceeds
a sufficiently large constant J with probability below this
tolerance, uniformly in A,B. If A is a nonunit the valuation
is zero. Otherwise use atomlessness on balls of depth J.
Choose L large in (3), then choose \(r>J+L\) large. For
\(l\le J\), both l and the unit
\(u=(A Z+B)/3^l\bmod 3^L\) are determined by the **first
\(J+L\) gaps alone**. Conditional on those gaps, as r increases
\[
                        2^{m(w)}u\bmod3^L
\]
approaches the uniform distribution on the units, uniformly
in u and the initial clock. In fact 2 generates these units
by [unit_grid](../pointwise/Pointwise63Slide.lean), and the
independent remaining gaps mix modulo \(2\cdot3^{L-1}\).
Every residue has positive probability for one gap, so this
follows by subtracting a positive uniform part at each step.
The tail X in the first marginal is independent of all r gaps
under the dominating product law.

Now fix \(n>r\). Outside the earlier exceptions (5) says the
two tails have a common prefix of \(k=n-r+l\) trits, with their
next L digits differing by the above random unit, modulo
\(3^L\). The second tail belongs to the selected descendants
in (3) at that k except for small mass. To see this with k
random, use the second marginal alone, computing l there
from the common first \(J+L\) gaps. The tail after r gaps is
independent of them, and (3) is uniform. In the first marginal,
given the first \(J+L\) gaps and X, the chance to land on any
of these selected descendants after the indicated addition is
at most
\[
                    \frac{\exp(HL)}{2\cdot3^{L-1}}
                      +\text{mixing error}.
\]
No conditioning on successful matching was used to obtain this
upper bound. Taking J, L, r and finally n sufficiently large
makes the common mass arbitrarily small. This proves the
near-identity assertion.

If infinitely many distinct isometries have overlap at least
\(\delta\), pass to a convergent subsequence using compactness
of their coefficients. Write \(f_i\le1\) for densities of
the common parts with respect to \(\sigma\). Among any large
enough number far out in the subsequence there are two distinct
indices with \(\int f_i f_j\,d\sigma\ge\delta^2/2\), by expanding
the squared sum. The measure with density \(f_i f_j\) is common
to their two images. Applying the inverse of the first map
contradicts what we just proved. This gives the finiteness in
statement 2.

## 3. A finite list at the first of two high crossings

We first allow G to be any isometry of \(\mathbb Z_3\), including
a nonlinear one. Suppose there is positive common mass. Again
couple \(Z,\widetilde Z=G(Z)\) with both marginals bounded by
\(\sigma\), and write \(\delta>0\) for the mass of this coupling.

For one address, read individual reverse bits and denote their
successive multipliers by \(M_0=1,M_1,\ldots\). For \(L>1\)
stop at the first \(\tau\) with \(M_\tau\ge L\). This happens
almost surely. The log walk has positive drift, or at the
endpoint it is a centered walk of positive variance with bounded
steps as in [Critical records §4](CRITICAL_RECORDS.md).
The last bit is a one, so this is also a stopping rule on the
successive gaps. We have \(M_\tau\le 3L/2\) and
\[
    \mathbb E\sum_{t<\tau} M_t\le \frac{3L/2}{p-1/2}.              \tag{6}
\]
Indeed conditional expected growth in one step is
\((p-1/2)M_t\). Telescope the stopped process to a fixed date
and use monotone convergence. The real offset \(\beta\) in
(2) through any gap at or before this crossing is bounded by
half of the sum on the left. By taking \(K\) large in terms of
\(\delta,p\), discard mass at most \(\delta/8\) so that for
both arms all these offsets are at most KL.

Stop the **pair** at the first gap index j at which either
arm crosses L. Use both orders in the following count, replacing
G by its inverse for the second order. Call a crossing arm u
and its partner v. Then
\[
       M_u\in[L,3L/2],\qquad M_v\le3L/2,\qquad
                 d=m(v)-m(u)\ge0.
\]
Indeed negative d would at least double \(M_u\).
Given u we know the class of v modulo \(3^j\), since the
isometry maps one cylinder onto the other. At each d there
are at most \(1+K2^d\) choices of v. Its real correction is
at most \(KL/M_v\le K2^d\), and we again use the slot test.
The probability of each v under its own product law relative
to u is \((1-p)^d\), since the gap counts are equal.

The u cylinders from single-arm first crossings have total
probability one, including when we bound the paired event by
forgetting that v had not crossed earlier. Consequently the total
cost of \(d>D_0\) is at most
\[
                 2\sum_{d>D_0}(1+K2^d)(1-p)^d .
\]
Fix \(D_0\) so this is at most \(\delta/8\), possible since
\(2(1-p)<1\). For each u only a bounded number of v remain.

For a pair of compatible prefixes the map on remaining addresses
is an isometry
\[
                         G_{uv}=F_v^{-1}G F_u .                  \tag{7}
\]
If its overlap with \(\sigma\) is less than \(\epsilon\),
the common mass of the pair is at most
\(\epsilon\Pr(u)\), since both marginal bounds on the tails
are at most \(\Pr(u)\sigma\). Choose \(\epsilon>0\) so small
that summing these errors costs at most \(\delta/8\). All
constants are independent of L. Reversing the orientation
in (7) inverts the map and preserves its overlap. Thus for
each L there is mass at least \(\delta/2\) with the following
properties, using the original arm order:
\[
     |m(v)-m(u)|\le D_0,\qquad
                  \operatorname{ov}(\sigma,(G_{uv})_*\sigma)
                         \ge\epsilon .                            \tag{8}
\]

## 4. Exact returns force rationality

Take G affine. At every L in a sequence increasing to infinity,
(8) puts the normalized map in a **fixed finite set** by §2.
A positive mass of samples satisfies (8) infinitely often,
by the upper limit of the event masses. Fix such a pair of
sequences on which no tail of the first is a rational address.
This is possible by atomlessness. Pass to infinitely many
increasing gap indices at which exactly the same map J occurs
in (7). The indices go to infinity, as finite words have finite
multipliers.

Between the first occurrence and each later one, write u',v'
for the two added blocks in physical order. Then
\[
                            J F_{u'}=F_{v'}J .
\]
The slopes of the word maps coincide, since J is affine. Both
have the same positive odd count and length, so their common
slope differs from one. Their fixed points are rational trits:
\[
             \xi_{u'}=\frac{B_{u'}}{2^{|u'|}-3^{\#1(u')}},
          \qquad F_{u'}(z)=\frac{3^{\#1(u')}z+B_{u'}}{2^{|u'|}} .
\]
J sends \(\xi_{u'}\) to \(\xi_{v'}\). There are at least two
distinct input fixed points. Otherwise the common point would
lie in every nested ternary cylinder of these input blocks
and equal the first tail after the first occurrence. This was
excluded by choice of sample. An affine map taking two distinct
rationals to rationals has rational coefficients. Undo (7) to
obtain rational coefficients for G.

For a general affine map on \(\mathbb Q_3\) with nonzero slope,
strip fixed numbers of gaps on the two sides making the residual
slope a unit. Specifically take the output count equal to the
input count plus \(v_3(a)\), both nonnegative. Decompose into
the countably many prefix pairs. If there is positive common
mass, some such pair has positive common mass, and the residual
unit-slope map takes \(\mathbb Z_3\) onto itself because the two
balls meet. The isometry result now gives rationality. For
rational G, apply [Affine cuts §5](AFFINE_CUTS.md) and
[Critical records §1](CRITICAL_RECORDS.md) to obtain (1).
Conversely a replacement in (1) always has a common part by
(2) or by sampling the prescribed finite reverse bits.

## 5. Analytic changes of coordinates

First suppose G is an analytic isometry of the trit integers.
At a positive mass of points of an overlap we can again take
infinitely many pairs satisfying (8). Pass to a subsequence
with constant \(d=m(v)-m(u)\). The normalized maps in (7)
converge along a further subsequence uniformly to an affine
isometry of slope \(2^d G'(Z)\). Indeed the constant terms
belong to the compact trit ball, and the linear approximation
on the shrinking input ball has error \(o(3^{-j})\) in
3-adic norm, divided in (7) by a factor of norm \(3^{-j}\).
The derivative has norm one. Overlap is upper semicontinuous
under uniform convergence here. One can take a weak limit of
common submeasures of mass \(\epsilon\), which is dominated by
both limiting probabilities. Thus this affine isometry has
positive overlap and by §4 is rational. In particular \(G'(Z)\)
is rational at a positive mass of points.

On any ball where G is given by a convergent power series and
is nowhere locally affine, this is impossible. For each fixed
rational value, the zeros of the derivative minus that value
are isolated, by expansion at a zero. The union over rationals
is countable. For a general analytic map, points with zero
derivative outside locally constant pieces are likewise
countable, and locally constant pieces only give atoms.
At any remaining point, the derivative has a constant nonzero
norm on a small ball on which G scales all distances by this
factor. This follows by letting the first-order term dominate
the higher-order differences on a sufficiently small ball.
Restrict to such balls, and take arbitrarily long fixed gap
prefixes on the input and output with depths differing by the
valuation of this derivative. As in §4, each compatible pair
gives an analytic isometry on normalization. These countably
many restrictions cover the possible common mass. On affine
pieces use (1). This proves statement 3.

## Checks and scope

[AffineReturns.lean](AffineReturns.lean) checks the cleared slot
bound, nonvanishing denominator, two-return elimination over an
abstract commutative ring, and the trit congruence in the single
fixed-point alternative. It imports
[CriticalRecords.lean](CriticalRecords.lean). The entropy,
stopping, mixing and analytic arguments are written proofs.
In particular this theorem is for biased **independent** reverse
bits. The next use is to distinguish the clocks of specific
positive odd inputs in a varying mixture.
