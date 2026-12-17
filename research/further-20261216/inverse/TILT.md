# Finite horizons and continuation in the parity bias

**Proposed corollary with the same inputs as
[Thermal](THERMAL.md), and the additional interval certificate
of [Interval](../bands/INTERVAL.md).** This extends the
conditional estimates to varying biases, gives an open
set where the record masses are bounded and identifies
what could obstruct continuation. The argument does not
show by itself that this open set reaches the critical
bias. We use base-two logs.

## 1. Finite horizons

For \(p\in I=[.19,1/3]\) use the per-word weight
\[
  w_p(t,q)=(1-p)^{t-q}(3p)^q=2^{-t J_p(q/t)},\qquad
  J_p(b)=-(1-b)\log(1-p)-b\log(3p).
\]
Take \(w_p(0,0)=1\). As in Thermal put \(\gamma=\log 3\),
\(D_i=i-\gamma q_i\) and require \(D_t>D_i\) at every
\(0\le i<t\) for a record at t. Let
\[
 \begin{split}
 F_{p,t}(y)&=\sum_{T^t X=y,\ \mathrm{record}}w_p(t,q_t(X)),\\
 L_p(g;N)&=\sup_y\sum_{0\le t\le N}
     \sum_{\substack{T^t X=y,\ \mathrm{record}\\|D_t(X)-g|\le1}}
                            w_p(t,q_t(X)).
 \end{split}
\]
The terminals y can be integers or trits as in Thermal.
Use \(L_p(g)=L_p(g;\infty)\).

**Finite horizon estimate.** Suppose \(p_j\in I\) and
\(N_j\to\infty\) are such that
\[
    L_{p_j}(g;N_j)\le C_\epsilon(g+2)^\epsilon
       \qquad(\epsilon>0,\ 0\le g\le N_j,\ g\in\mathbb Z) .      \tag{1}
\]
The constants are common to all j. Then for all A,
\[
    \|F_{p_j,N_j+1}-F_{p_j,N_j}\|_\infty\ll_A(N_j+2)^{-A}.         \tag{2}
\]
In fact the constants depend only on A and the common
bounds in (1), besides the fixed inputs. Otherwise use
a sequence violating that uniformity.

## 2. Changes to the proof of Weighted

In any proposed counterexample to (2), pass to
\(p_j\to p_*\in I\). Use the even integer \(d\ge6\)
from Interval for \(p_*\), so that
\[
        \log M_{d,L}(p_*)=o(L),\qquad
        d H(p_*)>2\gamma p_*(d-1),                               \tag{3}
\]
where M is the dyadic Fourier moment and H is binary
entropy. The same proof works given just (3) for the
limit point. In [Weighted](WEIGHTED.md) use d coordinates
with the first half positive and the second half negative.
The energy statement (1) there at \(p_*\) extends along
sequences with bias tending to \(p_*\), since the weight
ratios at length t are at most \(2^{o(t)}\), uniformly
in the word. The tight carry argument is unchanged with
the new fixed number of coordinates, replacing the error
\(7\delta\) there by \((d+1)\delta\). Indeed both factors
in the weight are at most one per letter.

Here is the change to Weighted §4 at component grade
fraction b. Use
\[
        r=\gamma b,\qquad \rho=J_{p_*}(b)+r
\]
and compare with Bernoulli-\(p_*\) parity strings. The
analogue of Weighted (5) is
\(\sum_i h_i\le d\rho L-L+\log M_{d,L}(p_*)\). The
conditional entropy upper bound is still
\(\sum_{i<d}(h_i-rL)_+\) by Weighted (6). If
\(h_i\ge rL\) for all \(i<d\), subtracting the weight
cost \(dJ_{p_*}(b)L\) gives at most
\(-(1-r)L+\log M_{d,L}(p_*)\) as before. Otherwise
use the individual bound \(h_i\le H(b)L\), by comparison
with Bernoulli-b, to give the same conclusion via
\[
          d J_p(b)-(d-2)(H(b)-r)_+\ge 1-r,
       \qquad p\in I,\quad 0\le b\le1,\quad d\ge6.              \tag{4}
\]
To verify (4), the left side is nondecreasing in d since
\(J_p(b)\ge\max(0,H(b)-r)\). For \(d=6\) the comparison
with \(1-r\) after ignoring the positive part, that is,
using \(6J_p(b)-4(H(b)-r)\), reduces by the two-point
entropy inequality to
\[
               (1-p)^{3/2}+3^{1/4}p^{3/2}\le2^{-1/4}.
\]
Indeed the minimum over b of \(6J_p(b)-4H(b)+5r\)
is minus four times the log of the displayed left side.
By convexity in p check just the endpoints. At .19 use
\(.729+1.317\cdot.083<.84\), and at \(1/3\) use
\(.545+1.317\cdot.193<.84\), with
\(.84<2^{-1/4}\). The other comparison
\(6J_p(b)\ge1-r\) holds by linearity and the endpoint
inequalities at \(b=0,1\).

This proves the analogue of Weighted (1). The record
tail in Ladders §1 is uniform here using
\[
             w_p(t,q)\le .81^{(1-1/\gamma)t}
                  \quad\text{at every positive-scale record}.    \tag{5}
\]
Hence Weighted (2)–(3) follow with d powers. For Weighted
§§5–6 restrict all complementary gaps, final segments and
the subsegments in the tail argument of §6 to lengths
at most \(N_j\). This is allowed since all decoded words
have total length at most \(N_j\). The scale parameters
in their unit-neighborhood tests are at most \(N_j\).
All the uses of Weighted (8) therefore follow from (1).
The selected segments still have the unrestricted moment
upper bounds just proved. The constants in those estimates
for a fixed positive exponent tolerance are uniform along
our sequence, by uniform weight comparison at all
sufficiently large j. This yields the packet bound
Weighted (9) with exponent d for the needed families.

## 3. Changes to the proof of Thermal

Use \(K_p f(y)=(1-p)f(2y)+3p\,1_{y\equiv2\bmod3}
f((2y-1)/3)\). The reduction (3) of Thermal holds by
(5), choosing the ratio of the early portion to the
total sufficiently small. In §2 of that proof take
Bernoulli-\(p_j\) bits with block clock law \(\pi_j\).
The conditional masks at a fixed clock are unchanged.
Choose block length b to make Thermal (4) hold with
\(d/(2(d-1))\) in place of \(3/5\) and the limiting law
\(\pi_*\), using (3) above. The same choice gives a
strict inequality for all sufficiently large j.

The polynomial bound on \(F_{p_j,t}\) needed for
Thermal (6) holds up to \(N_j\) by summing scales in
(1). It holds through \(N_j+1\) as well since
\[
              \|F_{p,t+1}\|_\infty
                    \le(1+2p)\|F_{p,t}\|_\infty
\]
by the record condition on the suffix. The first-maximum
argument in Thermal §3 uses the tangent at \(p_*\)
for \(\beta=.565\). For the residual h steps the counting
argument there and (5) give exponential decay because
\[
        -\log(.81)(1-1/\gamma)>1-\gamma\beta.
\]
For the remaining prefix use the same extreme-grade
and frequency deviation estimates as in Thermal, from
the tangent at \(p_*\) and nearby tangents in the open
range of [PR 237, Pressure][pressure]. Every fixed
positive tolerance from \(\pi_*\) gives a uniform
exponential saving also with weights at \(p_j\) for
large j, by uniform comparison per letter. Thus (6)
of Thermal holds testing against \(\pi_*\).

All finite-stage divergences in §§4–7 of Thermal use
\(\pi_j\) as reference. In Thermal (9) replace
\(-\lambda\mathbb E e\) by \(\mathbb E\log w_{p_j}(W)\).
The estimates from Gaps, Cuts, Clocks, Jitter and Dual
are uniform along the sequence. In fact the clock
alphabet and its values stay fixed, the one-letter
probabilities have positive lower bounds, there are
two distinct grades, and the positive mean drift has
a positive lower bound. Thus the bounded-increment
exponential estimates, the binomial atom bounds and the
clock regularity tests in those proofs use common
constants. The Diophantine inputs depend only on the
fixed block size and integer bases. In the passage to
stationary limits the clock divergence on each bounded
age slice uses the limiting reference \(\pi_*\), by
continuity on a fixed finite alphabet. The positive
entropy tails are controlled by the same uniform
bounds above. This passage does not replace the product
law of the full finite string by \(\pi_*^n\).

Thermal (10) now has coefficient d and (12) follows
by multiplying by \(d/(d-1)\). Use the recovered
one-letter distribution \(\pi_*\) and powered masks
with exponent \(d/(2(d-1))\) in the final contradiction.
This proves (2).

## 4. From fixed lengths back to scales

For a finite horizon N suppose for constants
\(0<c\le1\le C\) that
\[
      c\le F_{p,t}(y)\le C\qquad
          (0\le t\le N,\ y\in\mathbb Z_3^\times).                \tag{6}
\]
Then, with an absolute implied constant,
\[
                  \sup_{g\ge0}L_p(g;N)\ll C/c .                 \tag{7}
\]
The upper bound on \(F_{p,t}\) holds also for nonunit
terminals since their only inverse paths use all evens.

First count just unit origins X. For each record
into y of length \(t\le N-3\) and \(|D_t-g|\le1\),
prepend three even steps, then any record of length
\(N-t-3\) into \(8X\). The result is a record since
each part is a record of positive scale or empty.
The total extension weight relative to the original
weight is at least \((1-p)^3 c\) by (6).
Each full word can arise at most three times. Indeed
if two eligible lengths obey \(t'\ge t+3\), the
extra \(t'-t\) steps of the longer suffix consist of a
suffix of the prepended record followed by three evens.
Their total scale is at least three, contradicting
membership of both scales in the same interval of
width two. At a given length the decomposition is
unique. Thus the total original weight is at most
\(3C/((1-p)^3 c)\), plus at most \(3C\) for lengths
near N. This argument works for any real g, including
negative ones.

For a nonunit origin, the all-even words have bounded
total weight. For each other word remove all r initial
evens and the following odd step. What remains is a
record whose origin is a unit, and the center for its
scale test is shifted by \(-r+\gamma-1\). Its removed
prefix contributes the factor \((1-p)^r 3p\), with
at most one reconstruction given r. Sum the unit-origin
bound over r with these factors to prove (7).

## 5. The open set

Let \(U\) be the set of p in I for which
\(L_p(g)\ll_{p,\epsilon}(g+2)^\epsilon\) for every
\(\epsilon>0\). Then the following are equivalent.

* \(p\in U\).
* \(\sup_g L_p(g)<\infty\).
* There are \(0<c\le1\le C\) such that (6) holds at p
  for all horizons.

Indeed (7) gives the second assertion from the third.
The second implies the first. For a fixed p in U, (2)
gives uniform convergence to a continuous limit having
positive Haar integral by the positive drift argument
of Thermal. For all sufficiently large t we thus have
a common positive lower bound on a fixed trit cylinder.
From any unit use a single inverse gap of length
\(h\ge2\) taking that unit into this cylinder. The
lengths are bounded in terms of its modulus by the
primitive root argument of Thermal. This gap gives a
record of positive scale \(h-\gamma\), so preceding it
in forward order by an arbitrary record into the
cylinder gives the required bound for all large t on
all units. The finitely many smaller t use all-even
words. The uniform upper bound follows from convergence.

Moreover U is relatively open in I. To see this, fix
\(p_*\in U\) and bounds c,C as above. For every p close
enough to \(p_*\), the bounds \(c/2,2C\) hold throughout
any given finite range of t. This follows by continuity
of the finitely many polynomials for the cylinder values.
If there were no common neighborhood on which these
weaker bounds hold at every t, take \(p_j\to p_*\)
and first failures at \(N_j+1\), with \(N_j\to\infty\).
Through \(N_j\), (7) supplies a uniform bound in (1)
for **every** horizon up to \(N_j\). By (2), all
increments ending by \(N_j+1\) are bounded uniformly
by \(C'(t+2)^{-2}\) for the increment beginning at t,
with \(C'\) independent of j. Choose a fixed starting
date so late that the tail sum is below \(c/4\).
At that date, for large j, continuity gives
\(3c/4\le F_{p_j,t}\le C+c/4\) on all units.
Telescoping contradicts the first failure. This proves
openness with locally uniform bounds.

In particular if a sequence in U tends to a point of
I outside U, the ratios \(C/c\) in (6) cannot remain
bounded on any subsequence. Otherwise (6) passes to
the limit at every finite horizon and yields membership
by (7). Openness alone leaves this possibility unresolved.

[pressure]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md

## 6. A starting interval

For \(.19\le p<1/5\), take the continuous trit density
\(D_p\) of [PR 243, Masks §3][masks]. Its first-gap
identity gives \(K_p D_p=D_p\) by separating the first
bit. The function vanishes on nonunits, and is bounded
above and away from zero on units. Thus
\(K_p^t1(y)\gg_p1\) at units y, and the total weight
at time t on unit origins is \(O_p(1)\) at every y.
As in §4 remove the initial evens and first odd in
forward order to sum over nonunit origins too. This
gives \(K_p^t1(y)\ll_p1\), in particular the upper
bound in (6).

For the lower bound start from a unit and make R inverse
even steps, for a fixed large integer R. The new terminal
remains a unit. On the subsequent inverse path consider
the first time s when its scale drops to \(-R\) or
lower. One has \(s\ge R/(\gamma-1)\). Every nonempty
forward prefix of this s-step portion has negative
scale, by the first-crossing property. For each grade
the inverse affine formula of Weighted §3 therefore
confines the starting integer to an interval of length
at most s. This bound works on trits by choosing an
integer representative for the terminal of that portion.
Thus there are \(O((1+s)^2)\) such words and each has
weight at most \(.81^s\). All further continuations
of any fixed remaining length have uniformly bounded
total weight by the preceding paragraph. The sum of
these losses for \(s\ge R/(\gamma-1)\) tends to zero
as R increases, uniformly in the horizon. Take R large
enough that the loss is less than half the positive lower
bound for \(K_p^t1\) on units. Restoring the factor
\((1-p)^R\) gives the record lower bound for horizons
at least R. Use all-even words for smaller horizons.
Hence \([.19,1/5)\subset U\). With the additional inputs
of [Trit Gain](TRIT_GAIN.md) the same argument gives
\([.19,1/5+\epsilon)\subset U\) for some \(\epsilon>0\),
decreasing it to make \(3p\le.81\).

[masks]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
