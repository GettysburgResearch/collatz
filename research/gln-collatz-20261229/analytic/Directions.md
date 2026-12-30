# Routes investigated without a final descent estimate

**Explore · notes, not additional assumptions.** The common test
map is $T(2u)=u$, $T(2u+1)=3u+2$ on positive integers. These are
obstacles and partial reductions to avoid repeating a search
from scratch. They are not claims ruling out future versions
of the approaches.

## 1. From counts to a whole trajectory

A tempting count phase is the sign $(-1)^{Q_t(x)}$. If
$f_t(u)=\sum_{x\ge1}(-1)^{Q_t(x)}u^x$ then for real $0<u<1$
$$
        f_{t+1}(u)= f_t(u^2)
                  -u^{-1/3}(\Pi_2 f_t)(u^{2/3}),
$$
where $\Pi_2$ keeps exponents $2\bmod3$. The sign is favorable
for some individual x. In an absolute bound the two parts
have the same total majorant as before splitting, so that
recurrence supplies no decay by itself.

A slower test synchronizes failures. For fixed x succeeding,
$Q_{2m+r}(x)-m$ is eventually fixed at each parity $r=0,1$.
For a failure this difference lies between $c m$ and
$m+1$ for all large m with an absolute $c>0$ since every
odd multiplier is at most $(10/3)/2$ on a failure, and
the state is at least one. Thus on every fixed failure
$$
            \sqrt{\log(1+(Q_{2m+r}(x)-m)_+)}
                         =\sqrt{\log m}+o(1).
$$
With weights $x^{-2}$ this immediately detects the total
failure mass as a rotating term in the limit at any fixed
nonzero real frequency. For the shifted signed harmonic
weights of [Zeros](Zeros.md), the uniform trit tail and
the positivity calculation there give the analogous
conclusion. The square-root log makes the test insensitive
to the different slopes of a cycle and a simple unbounded
path. But the required absence of a rotating term is open.

Prescribing the complementary parity sequence on a full
binary tape is legitimate by the parity bijection. Two
positive integer launches with exactly complementary parities
would have $Q_t(x)+Q_t(y)=t$, excluding failure by the
preceding slope argument and eventual half grade on
success. The issue is existence of a **positive ordinary**
second launch. A compatible family of residues is only a
binary integer. Taking longer finite complementary words
allows the realizing positive integers to grow with t.

## 2. Tiny fixed launches in the rational samples

In [Products](Products.md), write $Q=3^d$, $p_s=[2^s b]_Q$.
If $b$ is a fixed small positive unit and $2^s b<Q$,
then $p_s=2^s b$ has a prescribed long binary suffix.
Pairwise comparisons that use fresh low bits cannot
pretend these launches supply them. More generally, any
law concentrated on multiples of a fixed factor of Q
has a full-size nonconstant character at the corresponding
conductor. To extract ordinary starts one wants grid
points with extra divisibility, precisely the regime
that violates the small-bias hypothesis.

Here is a more trajectory-specific version of the problem.
Write $t$ for an ordinary date at which x has had d odd
departures and let $y=T^t x$. The rational starts
$x+2^t j/Q$ share the full t-bit path and have state
$y+j$ after that many steps, for integral j. This suggests
randomizing j to thin a postulated bad path. But their
fractional parts modulo one have residues
$p=[2^t j]_Q$, with character
$e(2^{-t}p/Q)=e(j/Q)$ using the inverse modulo Q.
It is almost constant when j ranges over a short initial
segment compared with Q. A randomization sufficiently
large to resolve that frequency has also moved the
endpoint away from the individual path of interest.

Pointwise agreement of many rational samples with the
full-cycle reference still leaves the same obstruction.
One needs a **lower bound on the reference level**, not
another estimate comparing two samples to each other.
The moving alias sum in [Aliases](Aliases.md) illustrates
the issue. After removing all but the indicated divisible
indices, the surviving progression still contains its
central mode and aliases at the new scale. The argument
would need a fresh estimate there. Bounds for each
individual frequency do not bound the growing sum of
their absolute values at the required rate.

## 3. Marks and the choice of a phase

A counted join allows shifts $x\mapsto3^k x+c$ on
typical launches with loss
$O((1+k+\sqrt{\log(2+|c|)})/\sqrt{\log X})$
on $x\asymp X$ in a range keeping both arms large, by
[Pair (P)][pair]. This is useful for $k=o(\sqrt{\log X})$
and $\log(2+|c|)=o(\log X)$. Replacing a genuinely curved
map on a whole octave by such affine shifts would require
many pieces or larger displacements. The lower-frequency
part of the signal need not detect the admissible small
shifts at all.

For an individual first-hit correction, [Curvature](Curvature.md)
reduces a phase to an ordinary sum on an endpoint interval.
If the phase is affine in U then after fixing that endpoint
it is another additive character. The uniform oscillation
bound (K5) is false for such a phase at the opposite
frequency. Merely exceptional-set results would also need
careful comparison with [PR 237, Convolution (1)][convolution].
There the large Fourier values already have a power bound
in the inverse threshold, in Lebesgue measure for the
indicated measures. In particular an inverse-log threshold
already gives a polynomial in log bound on the exceptional
length.

In [Harmonics](Harmonics.md) every derivative in the
**frequency** variable is small pointwise far out. This
does not differentiate in the twist a. A sum theorem at
one fixed a cannot be applied on the diagonal $a=n\gamma$.
One can expose this obstruction directly in the physical
clock coordinate. At octave m take
$x(v)=\lfloor2^{m+v}\rfloor$, $0\le v<1$. On a hit let
$q(v)$ be the first-hit odd count. The image of dv
restricted to hits, under $v\mapsto v+\gamma q(v)$
modulo one, has density
$$
          D_m(u)=\sum_q {\bf1}_{q(\{u-\gamma q\})=q}
$$
with a missing hit counting zero. Integrating the square
counts all pairs whose two grades differ by their
rotation displacement. A central count window of width
$O(\sqrt m)$ does not justify the second moment of the
untruncated sum. See [PR 230, Maxwell][maxwell] for the
existing law at a typical residual, [PR 239, Resonance][resonance]
for the distinction in second moments and [PR 237, Moments (5)][moments]
for stronger control on strict pieces before summing.
The new calculation [Flat](Flat.md) concerns the nominal
profile of an invariant mark, which is a different measure.

## 4. The part of the obstruction invisible to local comparisons

For an ordinary invariant Boolean F the nominal leading
constant in (F6) is explicit and positive except for
the factor $p(1-p)$. Its derivation uses local differences
at fixed affine charts, up to the final matching of
Fourier samples in Nominal §5. There is a concrete
reason such arguments alone cannot set the variance to
zero. The mark of visiting 5 obeys the entire calculation
on high octaves and has strictly positive variance, using
the two disjoint positive-density targets 5 and 85.
It violates invariance only at 5. A proof that used
only the high-octave inputs and excluded all such variation
would exclude this example. Some identity sensitive
to the **absence of even one defect at the bottom** is
needed for that route.

One exact propagation on denominator grids makes the
possibility and the limitation more specific. For a
globally invariant F extend by reducing powers of three
in the denominator via the ordinary shortcut. For
$D=3^d$ write
$$
 A_d(s)=\frac2D\sum_{m>0\ {\rm odd}}F(m/D)f(m/D-s),
 \quad J_d(s)=\frac1D\sum_{m>0}F(m/D)f(m/D-s).
$$
For $s>0$ these absolutely convergent sums satisfy
$$
             A_{d+1}(s)=A_d(3s)-2\Delta J_d(3s),
                         \qquad \Delta U(t)=U(t)-U(t/2).
$$
Indeed the odd predecessor of $m/D$ is
$(2m-D)/(3D)$, with nonpositive sites contributing
zero by the support of f. The real affine equation in
Flat §2 and the even step give the displayed formula.
It gives
$$
       A_0(s)-A_d(s/3^d)
             =2\Delta_s\sum_{j=0}^{d-1}J_j(s/3^j).
$$
Sending d to infinity at fixed s is not the needed
uniform estimate on octave sums of this primitive.
For fixed d it is also possible to use nominal labels
applying the displayed number of odd steps before
testing. On the integer grid itself a fixed finite
number of extra steps cannot expose a low defect from
arbitrarily high starts with a bounded raw clock.
The difference between consistent grids and nominal
ones becomes essential when d grows.

## 5. What to check before extending

* To use the projection [Sparse (F1)](Sparse.md) on
  transported inputs, check the **marginal** low-bit
  error multiplied by the polynomial supremum.
  A small squared error on a uniform tape need not be
  small on a thin sample.
* In [Growth checks §3](GrowthChecks.md) the factor
  $\chi^l$ at a nonfinal auxiliary stage end is essential
  to pay for the number of candidate integer offsets.
  Dropping it before the union leaves a growing bound.
* For a proposed transfer above the reciprocal parameter
  scale in [Crossover](Crossover.md), the abstract laws
  there allow genuinely different limits. An improvement
  for ordinary escape would need an extra property of
  the law selected by the actual trajectory.
* For a profile upper bound from [Flat](Flat.md),
  it suffices to save any fixed power of the log-frequency
  cutoff M against the $\sqrt M$ growth, or even to
  obtain little-oh along one subsequence. Smoothness
  below one full square-integrable derivative is
  compatible with the proposed exact growth.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[convolution]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/CONVOLUTION.md
[maxwell]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[resonance]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/phase/RESONANCE.md
[moments]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MOMENTS.md
