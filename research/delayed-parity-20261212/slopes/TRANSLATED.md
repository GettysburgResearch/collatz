# Detecting a fixed low input by the common first landing of two high inputs

**PROPOSED written theorem with named sources.** All starts are
ordinary positive integers. Use \(T(2x)=x,\ T(2x+1)=3x+2\) and write
\(Q_h(x)\) for the number of odd inputs in its first h steps. Put
\[
              \gamma=\log_2 3,\qquad \mu=1-\tfrac12\gamma .
\]
Take \(m\to\infty\) integral and \(0\le h=o(m)\) integral. Draw one
integer z on \([2^m,2^{m+1})\) with probabilities proportional to
\(1/z\). Consider the two high starts
\[
           X=2^h z+x,\qquad Y=2^h z+y,\qquad
                    \log(2+x+y)=o(\sqrt m).                          \tag{1}
\]
The offsets may vary with m under this condition. Define
\[
        \Delta=Q_h(x)-Q_h(y),\qquad
        E_\alpha=\operatorname{erfc}
                \left(\sqrt{\frac{\mu}{1-\alpha}}\,
                              \frac{|\Delta|}{\sqrt m}\right)
                              \quad(0\le\alpha<1).
\]

* **One fixed target.** Let \(d_5\) be the ordinary density ever
  visiting 5, so \(0<d_5<1\). Check both trajectories through
  \(\lfloor(1/\mu+\epsilon)m\rfloor\) steps for any fixed
  \(\epsilon>0\). The probability that exactly one trajectory has
  visited 5 is
  \[
                         2d_5(1-d_5)(1-E_0)+o(1).                  \tag{2}
  \]
* **A common first landing.** Take any integer \(H_m\to\infty\)
  with \(\log_2 H_m/m\to\alpha\in[0,1)\).
  On each trajectory record its first state at most \(H_m\)
  through \(\lfloor((1-\alpha)/\mu+\epsilon)m\rfloor\) steps.
  Count a match only if both visits occur and the **states** agree.
  Times need not agree. Then
  \[
                       \Pr(\text{match})=E_\alpha+o(1).            \tag{3}
  \]

In particular, let y be 1, keep x fixed and take \(h=\lfloor
m^{2/3}\rfloor,\ H_m=m\). A single random high part gives a match
with probability tending to one if x reaches 1 and to zero if x
never does. No effective onset in m is asserted. A late terminating
orbit can look just like a failure on an initial range of tests.
The constants in (2) and (3) do not require the existence of a second
component.

[PR234, LATE_HAMMING](https://github.com/GettysburgResearch/collatz/blob/735ff55eb09eb7c639e3feb8bd4cb018b23073d4/research/integer-fibres-20261212/translates/LATE_HAMMING.md)
studies the related test on the first fresh parity bits after
a much longer delay. Here the delay can be sublinear in the number
of available high bits. The tests continue to an actual small
integer or first entry into a prescribed floor.

## 1. Moving the starts to one ordinary octave

We first prove the reduction for one offset x, writing
\(q=Q_h(x),\ c=T^h x\). The first h steps from X peel the low part
exactly, leaving
\[
                   3^q z+c,\qquad 0<c\le 3^q x.                    \tag{4}
\]
The bound follows from \(Tu\le3u\) at odd u and halving otherwise.
Set
\[
 p=\lfloor\gamma q/\mu\rfloor,\quad r=\lfloor p/2\rfloor,\quad
 k=q+r,\qquad \lambda_q=3^k2^{-p}.
\]
Thus \(k=q/\mu+O(1)\) and \(0<c_0\le\lambda_q\le C_0\) with
absolute constants since \(\gamma q-\mu p=O(1)\).
Our comparison point is
\[
                         W_q=\lfloor\lambda_q z\rfloor .
\]

For **each fixed** \(0<\beta<1\), except on a probability tending
to zero, X and \(W_q\) have a common state before either trajectory
reaches \(2^{\beta m}\) or below. The dates of this common state
differ by \(h+p=o(m)\). To prove this, run (4) for p further steps,
where \(p=o(m)\). The parity bits are fair under uniform binary
sampling because the multiplier \(3^q\) is odd and \(p<m\)
eventually. The actual logarithmic sampling is dominated by a
constant times this uniform law. Thus
\[
        l=Q_p(3^q z+c)-r=o_{\Pr}(\sqrt m).
\]
The resulting state is
\[
               3^l\lambda_q z+3^l\lambda_q c/3^q+R ,
\]
where the nonnegative real carry R is tight by the fair-tape
square-root moment estimate in [PAIR_KERNEL §1](PAIR_KERNEL.md#1-recovering-the-last-digits-before-a-long-wait).

Choose deterministic integers \(J\to\infty\), \(J=o(\sqrt m)\),
large enough that \(\log(2+x)\le J\) and that \(|l|\le J,\ R\le e^J\)
except with probability tending to zero. Put
\(b=\lfloor3^{-J}\lambda_q z\rfloor\).
Both the displayed state and \(W_q\) belong to the single family
\[
                 3^e b+a,\qquad 0\le e\le 2J,\qquad
                  a\in\mathbb Z,\quad |a|\le\exp(CJ).             \tag{5}
\]
This includes negative l by the downward shift J. The law of b
is dominated by a constant times uniform on an interval of size
\(\asymp3^{-J}2^m\), by bounded multiplicity after rescaling.
The entire family in (5) joins by \(\lfloor(1-\beta)m/3\rfloor\)
more steps with failure probability \(O_\beta(J/\sqrt m)+o(1)\),
by [PR222, MIXED_AFFINE_FAMILIES (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
Indeed the grade spread and log total weight at center zero are
\(O(J)\), and complete binary periods leave negligible relative
error. We test the entire family without conditioning on l or R.
Every input in that family exceeds \(2^{m-o(m)}\), and ordinary
halving bounds suffice to keep all of them above the comparison
floor during the test. The original prefix does also. This proves
the claim.

## 2. Fixed marks and the critical scaling

For a fixed binary mark f with ordinary mean d, invariant above
a fixed threshold, (5) gives agreement between \(f(X)\) and
\(f(W_q)\) with probability \(1-o(1)\). Apply this separately to
both arms. For the second arm write \(q'=Q_h(y)\) and use \(k',p'\)
for its corresponding integers. Pass to subsequences on which
\(|\Delta|/\sqrt m\) has a limit in \([0,\infty]\).

When that limit is infinite, \(|k-k'|/\sqrt m\to\infty\).
[CURVES §6](CURVES.md#6-an-extension-for-widely-separated-smooth-slopes)
gives independent limiting marks on the two comparison points, since
the heights of their rational slopes are \(\exp(o(m))\). The
logarithmic weight follows by applying the same assertion on fixed
subintervals and approximating the weight by step functions.

For a finite limit, couple z to a continuous uniform phase \(v\in[0,1)\)
by \(z=\lfloor2^{m+v}\rfloor\), at total variation cost \(o(1)\).
The two comparison points have the same marks, up to \(o(1)\)
probability, as the ideal pair
\[
                \lfloor 2^{m+\{v+\gamma k\}}\rfloor,\qquad
                \lfloor 2^{m+\{v+\gamma k'\}}\rfloor .             \tag{6}
\]
Indeed the changes are bounded integer roundings and bounded dyadic
rescalings as in [Applications §2](APPLICATIONS.md#2-the-jump-at-smooth-ratios).
The same replacement preserves first entries below \(2^{\beta m}\)
for any fixed \(\beta<1\), except on a probability tending to zero.
After a bounded number of halving steps on the exact dyadic multiple,
the remaining bounded rounding comparison follows from the same
mixed-family joining test with a bounded family, on the scale
\(\asymp2^m\). More explicitly, compare the larger input with the
exact multiple of the smaller, which differs by a bounded integer.
The smaller has bounded mass per integer \(O(2^{-m})\), and the
larger family has a bounded set of possible offsets from that
multiple. A fixed even factor in the anchor costs at most a fixed
factor in the Haar failure bound. This is a common-state comparison
above the floor, and its date shift is bounded.

Rotate the uniform phase in (6) to put the smaller k at zero.
The two indices now differ by \(|k-k'|=|\Delta|/\mu+O(1)\).
[PR230, ARCSINE (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md)
gives the limiting covariance
\(d(1-d)\operatorname{erfc}(\mu^{3/2}|k-k'|/\sqrt m)+o(1)\).
Thus in both cases
\[
 \Pr(f(X)=f(Y)=1)=d^2+d(1-d)E_0+o(1),\qquad
 \Pr(f(X)\ne f(Y))=2d(1-d)(1-E_0)+o(1).                            \tag{7}
\]
The identity also holds for the entire varying sequence by the
subsequence criterion.

For \(f=1_{\{\text{ever visits }5\}}\) the variance is positive
by Applications §2. We next justify the finite reading time in (2).

## 3. A small fixed first-entry law

Write \(A_H(n)\) for the first state at most H, including time zero,
using \(\infty\) for no entry. Each of its \(H+1\) indicators is
invariant above H and has ordinary density by
[PR232, COMPONENT_SUMS §5](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/COMPONENT_SUMS.md).
Denote their masses by \(p_{H,j}\). We need
\[
                 \max_{j\in[1,H]\cup\{\infty\}}p_{H,j}
                                  \ll H^{-c}                         \tag{8}
\]
for some \(c>0\). We give the argument to avoid any assumption
on the masses of **unrestricted** ancestors of a growing target.

Take ordinary uniform integers \(n\le B\). Use the strict records
of \(22t-35Q_t(n)\) from [PR231, RECORD_CONES (3)–(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
For \(Y>H\) let \(m_Y=\lfloor(\log_2Y)/2\rfloor\).
Except for a fraction \(O(H^{-c})\) of the original starts, every
strict record at such a Y has its next strict record within
\(m_Y\) steps. Indeed, otherwise \(Q_{m_Y}(Y)\ge22m_Y/35\),
sparse by the binomial estimate in each octave. The uniform
upper bound \(O(B/Y)\) for the number of starts with record Y
sums this error, exactly as in [Applications §4](APPLICATIONS.md#4-allowing-small-defects-on-all-high-edges).
The same argument proves eventual entry on the remaining starts.

For \(n>H\) take the last record before first entry, say at Y.
On the good event its distance to entry is at most \(m_Y\).
For a prescribed entry j, the number of possible Y in the octave
\([2^a,2^{a+1})\) is at most \(\sum_{l\le a/2}2^l\), since each
integer has at most two parents for T. Thus the ordinary fraction
of such starts is
\[
         O\left(\sum_{a\ge\lfloor\log_2 H\rfloor} 2^{-a/2}\right)
                                                        =O(H^{-1/2}).
\]
Including the bad fraction and sending B to infinity gives (8).

We also use the following consequence of the timed law in PR231 (3).
For a population on an interval of comparable height \(2^m\) with
mass \(O(2^{-m})\) at each integer, the probability of missing a
diverging floor through \((1/\mu+\epsilon)m\) steps tends to zero.
The same is true for a finite visit to 5 occurring later than this
deadline. To see both facts, take M large but fixed and apply the
preceding good-record estimate with H replaced by M. The first
record at most M then exists. Otherwise every record has a finite
successor and the scores are unbounded, impossible for a failure
by PR231. For a start above M, its preceding record is at \(Y>M\),
so this first low record exceeds or equals \(\sqrt M\) by the halving
bound and the bound on \(m_Y\). For sufficiently large M we can
apply the timed strict-record law to all these finitely many values
between \(\sqrt M\) and M. For each fixed such value its record
date exceeds \((1/\mu+\epsilon/2)m\) on only \(o(2^m)\) starts:
use the stated Gaussian limit at a fixed upper quantile and then
send that quantile to infinity. A visit to 5 after this record, if
it occurs, has at most a fixed further delay by the finite number of
possible low values. Send m and then M to infinity. All these
fraction estimates transfer by domination.

Apply this to \(W_q\) and use §1 to transfer first entries and visits
to 5 with date shift \(o(m)\). This proves (2) and shows that when
\(\alpha=0\) the deadline in (3) loses only \(o(1)\) probability.

## 4. Common first entries on growing floors

First suppose \(0<\alpha<1\). We give the upper bound on an actual
match directly. Use the comparison points \(W_q,W_{q'}\) of §1,
which have the same first-entry states as the original starts with
probability \(1-o(1)\). Their first-entry dates \(t,t'\), divided
by m, both converge in probability to \(s=(1-\alpha)/\mu\).
Indeed by the single-arm marginal tightness and residual estimate
of [PR230, JOINT (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
through a fixed slightly later time strictly below \(1/\mu\),
the log heights up to that time are \(m-\mu t+O_{\Pr}(\sqrt m)\)
uniformly. Those estimates transfer by bounded marginal domination.
This proves that the reading deadline is sufficient.

If \(|\Delta|/\sqrt m\to\infty\), equality of the two states would
force equality of the two effective grades \(k+Q_t(W_q)\) and
\(k'+Q_{t'}(W_{q'})\) and of the two total times \(p+t,p'+t'\),
except with probability \(o(1)\). Indeed each state is within a
polynomial in m of \(3^{k+Q_t}2^{-(p+t)}z\) or the primed
counterpart. The initial rounding at \(W_q\) has exponentially small
coefficient at this date. At first entry the states are at least
\(H_m/2\), while both exponent differences are \(o_{\Pr}(m)\).
A ratio of such powers of 2 and 3 different from one is separated
from one by at least \(2^{-o(m)}\) on typical events, by clearing
denominators. The relative errors are at most
\(2^{-\alpha m+o(m)}\). Equality of powers therefore follows, and
then equality of the two integer exponents separately. But equality
of the times and grades implies
\[
                    k-k'-(p-p')/2=O_{\Pr}(\sqrt m)
\]
on a match, using tightness of both centered grades. The left side
is \(\Delta+O(1)\), so the match probability tends to zero.

For bounded \(|\Delta|/\sqrt m\) pass to a subsequence on which
it converges to a. Use (6) with its smaller grade rotated to zero.
We use [PR230, COALESCENCE §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md).
Its aligned absolute times at the two starts are
\(j_i=\lfloor v+\gamma k_i\rfloor\), with
\(k_1=0,\ k_2=|k-k'|\) here. The centered absolute grades, divided
by \(\sqrt m\) with time scaled by m, converge up to any strictly
precritical time to coalescing Brownian motions of variance rate
\(1/4\) starting at 0 and a, since \(\mu k_2/\sqrt m\to a\).
At a match the same relative-error argument applied to COALESCENCE
(3) gives equality of the absolute grades and dates. Both dates
divided by m converge to s. Thus the limiting upper probability
of a match is at most the probability of equality of the Brownian
coordinates at s, by tightness and the closed diagonal. That
probability is \(\operatorname{erfc}(a/\sqrt s)\), by reflection
for a difference motion of variance rate \(1/2\).

For the lower bound, fix \(\alpha<\beta<1\). At the earlier crossing
of the linear level \(2^{\lfloor\beta m\rfloor}\) use the same-bin
argument of COALESCENCE §2. Its normalized joint grade limit is the
coalescing system observed at time \((1-\beta)/\mu\), up to a common
rescaling. A pair already equal in that limit belongs to the same bin
on any fixed finite mesh containing its value in the tested window,
except for null endpoints. On such a bin the common family test
actually joins the arms. To keep every visited value above \(H_m\),
shorten the final joining test there from \(\lfloor\beta m/3\rfloor\)
to \(\lfloor(\beta-\alpha)m/3\rfloor\) steps. The starting anchor
has size \(2^{\beta m-O(\sqrt m)}\) on the bounded grade window.
The preparatory \(O(\sqrt m)\) steps and all joining steps remain
above \(H_m\) by halving. The mixed-family error becomes
\(O(\eta/\sqrt{\beta-\alpha})+o(1)\) for mesh width \(\eta\).
As in that proof it is charged with the conditional bin probabilities.
The source states before the earlier crossing remain high by the
uniform residual bound. The argument of COALESCENCE §2, displayed
there for small positive floor exponents, works for each fixed
\(\beta\in(0,1)\). Its path time is strictly precritical, the cell
length is \(2^{(1-\beta)m-\sqrt m}\) and the anchor is on a positive
exponential scale. No uniformity at either endpoint is needed.

Send the mesh width to zero and the grade window to infinity.
The resulting lower bound on the probability of a common trajectory
above the requested floor is
\(\operatorname{erfc}(a\sqrt{\mu/(1-\beta)})\).
After the meeting the first entries agree whenever finite. Let
\(\beta\downarrow\alpha\) to obtain the lower bound in (3).
This lower-bound argument applies also at \(\alpha=0\) using
the timed estimate of §3.

It remains to prove the upper bound at \(\alpha=0\).
A common first entry at \(H_m\) implies identical \(A_H\)
for every fixed \(H\le H_m\), including equality of any subsequent
misses. By (7) summed over the finitely many indicator functions,
\[
    \Pr(A_H(X)=A_H(Y))=
          E_0+(1-E_0)\sum_j p_{H,j}^2+o_H(1).
\]
The sum of squares is at most the maximum mass, which tends to zero
by (8). Take m to infinity before H. Together with the preceding
lower bounds and the trivial lower bound when the scaled gap
diverges, this proves (3).

## 5. The unresolved test

If x reaches 1 then \(Q_h(x)-Q_h(1)=O_x(1)\) for all h.
If x never does, all states are at least three and an odd step
multiplies the height by at most \((10/3)/2\). Consequently
\[
           Q_h(x)\ge \frac{h-\log_2 x}{\log_2(10/3)},
                  \qquad \frac1{\log_2(10/3)}>\frac12 .
\]
Use (3) with the concrete choices following it. For each fixed x,
reaching 1 is equivalent to a **positive limsup** of the match
probability. Proving this last bound independently, for every
ordinary x, remains open. The formulas explain exactly why lengthening
the common high input too much would erase the distinction:
if \(h=o(\sqrt m)\), (3) gives a match probability tending to one
for all offsets in (1), even under the hypothesis of a failure.
