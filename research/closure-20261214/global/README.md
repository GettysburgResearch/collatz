# What the ordinary parity profile remembers

**Research proposals, December 2026.** Collatz remains open.
These are written derivations with explicit dependencies in each
note. The accompanying checks cover finite identities and bounds.
They do not certify the asymptotic arguments or the cited inputs.

## The main analytic question

Use the real and ternary stationary intercepts $(R,Z)$ formed by
the same fair outer affine bits $x/2,(3x+1)/2$, and
$e(t)=\exp(2\pi i t)$. For each signed integer r prime to six,
use the parity profile of [PR 237, PRIMITIVE][P],
$$
  G_r=\sum_{s\in\mathbb Z}\mathbb E\,
              e(3^s rR/2-\{3^srZ/2\}_3),
   \quad V(t)=\sum_{(r,6)=1}\frac{G_r e(rt)}{2\pi i r},
   \quad W(t)=V(t)+\tfrac12 V(2t).
$$
The braces denote the ternary fractional part. The series for
V is absolutely convergent. The proposed equivalence is
$$
 \boxed{\quad \text{all positive integers reach one}\quad
  \Longleftrightarrow\quad W'(0+)\text{ exists finitely}.\quad}
$$
That derivative would have to be zero. Both one-sided difference
quotients of W are bounded, but its **left** derivative does
not exist. A proof at the right endpoint has to account for
this asymmetry.

* [DERIVATIVE.md](DERIVATIVE.md) gives the criterion above
  and an explicit countably additive formula for each grid
  secant. Every averaged tangent limit has a nonlinear part on
  every positive open interval if a single positive integer
  fails. The proof keeps a boundary contribution that survives
  on invariant labels.
* [LEFT.md](LEFT.md) uses the actual negative cycles to distinguish
  the two sides. Its variance probe at $2^M x-1$ has an explicit
  coefficient bounded below by $1/100$ via integer interval
  arithmetic.
* [DILATION.md](DILATION.md) recovers the full system of
  simultaneous two-sided parity limits, at all integer starts,
  from the positive tangents of V. Dilation on this compact
  space is equicontinuous exactly when all ordinary trajectories
  are bounded. Its proof includes a lower bound for labels in
  arbitrary Banach spaces.
* [FILTERS.md](FILTERS.md) explains why changing the dyadic
  linear combination cannot remove the escape question. A
  finite right derivative for any nonzero summable filter
  forces one common period bound for **all** trajectories
  after their respective initial transients.
* [SYNTHESIS.md](SYNTHESIS.md) identifies the Haar coefficients
  with the full response to a prescribed future parity bit
  and computes $\beta=\sqrt{\mu/\pi}$ in
  [WINDOW](../trits/WINDOW.md), where $\mu=1-\frac12\log_2 3$.
  In [ENTRANCE](../trits/ENTRANCE.md) this gives the coefficient
  $1/4$ with no assumption of a nonconstant invariant label.
* [MAXIMA.md](MAXIMA.md) computes a localized maximal energy.
  For $M_i=3\cdot 2^{i+1}$ put
  $C_i(a)=M_i[2V((a+1/2)/M_i)-V(a/M_i)-V((a+1)/M_i)]$.
  For a uniform integer $2^n\le a<2^{n+1}$ the limit of
  $\sqrt n\,\mathbb E\max_{5n\le i<10n}|C_i(a)|^2$ equals
  $2\beta(1-\sum_C p_C^2/d_C)$ using cyclic component
  densities and shortcut periods. It equals $\beta$ exactly
  in the convergence case. Distance to periodic sequences
  detects escape separately.
* [LATE_MASK.md](LATE_MASK.md) locates and sums all the leading
  individual Fourier terms in the linear [TWO](../trits/TWO.md)
  statistic. Collectively smaller terms remain uncontrolled.
  The moving-frequency estimate and the signed trit response
  are the inputs to the synthesis argument.

## Other routes

**The inverse tree.** [LAYER.md](LAYER.md) counts all failures
using the change of the largest legal inverse grade at a single
prescribed distance from that grade.
[SIX.md](SIX.md) bounds the separation forced at the first
tie between competing odd clocks.
[ATOMS.md](ATOMS.md) classifies possible atoms at the critical
tilt $1/3$ and identifies the remaining question of summability
in a single negative tree. [MASKS.md](MASKS.md) gives pointwise
laws at every trit target for $0<p<1/5$ and a Fourier norm
estimate at $p=1/3$. It leaves that critical atom question open.

**Additive structure.** [ADDITIVE.md](ADDITIVE.md) relates
ordinary inverse origins to the additive energy of the binary
parity law. [PROJECT.md](PROJECT.md) gives a Shannon entropy
result already for two origins. [ARCS.md](ARCS.md),
[JOINT.md](JOINT.md) and [CONVOLVE.md](CONVOLVE.md) address
large coefficients of an individual block, smoothing on the
joint real and ternary space, and uniform trit estimates for
the real conditional problem.

**Earlier notes in this folder.** The finite-time restrictions
are [BANDS.md](BANDS.md), [CUT.md](CUT.md) and
[PLATEAU.md](PLATEAU.md). The delayed-word estimates are
[GAUSSIAN.md](GAUSSIAN.md), [INFORMATION.md](INFORMATION.md)
and [REPEATS.md](REPEATS.md). For concentrated intercepts
and endpoint collisions see [COMPACT.md](COMPACT.md),
[INTERVALS.md](INTERVALS.md) and [SATURATION.md](SATURATION.md).

[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/PRIMITIVE.md

