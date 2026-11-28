# Checkpoint 14 — ordinary record flux and the critical gain wall

The requested nine-hour pass remains active through 21:31:15 UTC on
28 November 2026. This checkpoint does not claim a complete proof of
Collatz. The coordinator independently reconstructed the six written
arguments below, including their actual source clocks, normalizations,
and limiting orders. Their analytic conclusions are not new Lean
certificates. The sixteen previously displayed locally compiled roots
retain their earlier, narrower scopes.

## Source commits and reviewed scope

| Author commit | Note | Reviewed conclusion |
| --- | --- | --- |
| `68d1ffa50ff13d423403e0b9eb7dfcb39e95148c` | `dynamics/TRANSLATED_MEANDER_HEAT.md` | Removes the power losses from both target-uniform killed inverse estimates |
| `695a2f1978d5b42d6c1948ffa1b093c97622cc91` | `dynamics/GAIN_WALL_PROFILES.md` | Continuous bounded profiles above the critical wall; an actual critical obstruction |
| `8baabbdff2553f5e6b4b169fae14af4792ae7125` | `dynamics/RATIONAL_CRITICAL_GAIN_GAPS.md` | Quantitative gain-range growth at every rational ternary root |
| `40a6007d2259996c1dfca1806c7565ecff55679a` | `arithmetic/RATIONAL_ROOT_TANGENTS.md` | Exact ordinary-root channels and exponent-sampled recurrent signed channels |
| `dda6f25ac069c6b6e344a2c181c0ff441273f9e0` | `wild/EVERY_RECORD_UPPER_FIBRES.md` | Large common-clock fibres at each prescribed high escape record |
| `4f967a4c7a013037d1f56f13b97912e7078519ca` | `wild/RECORD_FLUX_PROFILE.md` | Exact additive ordinary count and gain-flux laws on whole record intervals |

## 1. The target-uniform meander estimate without power losses

Let `M(n,z;y)` be the unweighted gain in the true inverse odd row at
positive target `y`, with endpoint surplus `z=S_n-2n` and every previous
surplus nonnegative. The previous checkpoint gave an arbitrarily small
power loss. The strengthened conclusions are

\[
 \sup_{y,z}M(n,z;y)\ll(1+n)^{-1/2},\qquad
 \sup_y\sum_{z\ge0}M(n,z;y)\ll1.
\]

The key improvement retains an event which was previously discarded
when bounding the trit error. In the translated source interval of
length `W=2^z(4/3)^n`, expose `t` forward odd gaps. After summing the
fine-trit deviations above one coarse class, their coefficient depends
only on that coarse class. The remaining true orbit must still survive
for `k` raw steps, with `k` a small fixed multiple of `n`. Binary CRT
counting inside each coarse ternary progression therefore supplies the
extra factor `(1+z+2t)/sqrt(n)` before the coarse-class sum.

For `z` at most a constant times `sqrt(n)`, choose `t` a small multiple
of `z`. The binary counting error has at most `k+s` digits, whereas
`s<=4t=O(sqrt(n))`; dividing by `W` makes the error exponentially small.
For the discarded prefix tail `s>4t`, genuine survival forces
`s<=z+2t`. Count that prefix jointly with the subsequent meander. Its
binary period uses at most `z+2t+k+2` bits; the factor `2^z` in `W`
cancels the potentially troublesome surplus. The geometric tail and
the same surviving-future factor can both be kept.

The resulting signed forcing of the killed heat equation satisfies,
for every fixed `B`,

\[
 |D(n,z)|\ll_B(1+n)^{-1/2}(1+z)^{-B}.
\]

Bounded `z` follows directly from the original physical ballot estimate.
For `sqrt(n)<z<=C n`, the earlier rapid interior error with a larger
power absorbs the extra `n^{-1/2}`. Beyond a sufficiently large linear
cutoff, the unrestricted geometric tail bounds both the row and its
heat convolution exponentially.

The backward heat walk has increments `2-e`, with `Pr(e)=2^{-e}`, and
is killed below zero. Its column sum is at most
`C(1+w)/sqrt(1+k)`: reverse the paths and use the ordinary fair raw
ballot test for the dual increments `e-2`. Splitting at half-time then
gives the point bound `C(1+w)/(1+k)`. Its Green sum at `w` is at most
`C(1+w)`. Indeed a downward move from `w` occurs with fixed positive
probability; before returning, optional stopping on `[0,w]`, with
geometrically bounded lower overshoot, gives killing probability at
least a constant divided by `w+2`.

Duhamel's formula now proves the total bound from the summable spatial
forcing and
`sum_{n<N}[(1+n)(N-n)]^{-1/2}=O(1)`. For a single row, the early half
uses the point heat bound, and the late half uses the Green bound with
`(1+n)^{-1/2}=O(N^{-1/2})`. This gives the claimed square-root decay.
All constants are independent of the positive ordinary target.

This is a theorem with a path wall. Removing that wall is not a valid
deduction. In particular the gain-record inverse prefixes of an
escaping orbit live at the different critical slope `log_2(3)`.

## 2. Profiles above the critical slope and the actual transition

Write `gamma=log_2(3)`. The new note considers either
`d_j=ceil(cj)` with `gamma<c<2`, or
`d_j=ceil(gamma*j+b*j^alpha)` with `b>0` and **`0<alpha<1`**.
For the true inverse rows constrained by `S_j>=d_j`, their total gain
converges uniformly and rapidly to a bounded continuous ternary
function `h_d`. It vanishes on nonunits and has a uniform positive
floor on units. The row errors relative to `h_d(y) g_n(s)` are
`O(1/n)` in the supremum norm and `O(1/sqrt(n))` in total variation
over the integer division total.

The two requirements on the wall do distinct jobs. Its excess over
`gamma*j` makes the sum of all permitted real intercepts finite and
gives a stretched-exponentially long source interval. Its slope below
the geometric mean `2` leaves a fixed lower-deviation cost near the
wall. Low-surplus rows can therefore be bounded by a true forward
binary lower-tail test. Higher-surplus rows admit the joint trit
comparison while retaining the full future wall. Above a large linear
clock cutoff, the unrestricted geometric tail is sufficient.

This yields signed heat forcing summable with every required clock and
depth moment, uniformly in the root. Convolution with the exact
negative-binomial kernel gives the continuous limit and both stated
row errors. The Haar mean of the limit is a positive survival
probability. A unit can enter a cylinder where the limit is positive
using one exponent from a fixed finite set: two generates the ternary
unit group. Choosing the exponent above the maximum wall increment
preserves the parent wall when the surviving child path is prefixed.
This proves the uniform unit floor, including finite depths after
adjusting a constant.

At the critical wall `ceil(gamma*j)`, boundedness in the root is false.
The mechanical word `S_j=2+ceil(gamma*j)` has every prefix gain between
`1/8` and `1/4`. At any of its first `m` dates, changing that gap by
two or four can give a legal unit sibling with gain bounded below.
Continue the sibling inside one fixed submean wall. These first
departure cylinders are disjoint, so their contributions give a lower
bound proportional to `m`. For slope `gamma+eta`, the initial buffer
preserves the first `floor(1/eta)` departures, giving a profile maximum
at least a constant times `1/eta`.

The ordinary completions here can depend on the finite depth. They are
not asserted to be minima of positive cycles or a single fixed
escaping positive target.

## 3. The critical compact set has no rational ternary points

The additional rational-root note proves that on every infinite legal
inverse odd word at `y` in `Q intersect Z_3`,

\[
 \frac{\max_{j\le n}A_j}{\min_{j\le n}A_j}
       \gg_{y,w}n^{1/49},\qquad A_j=3^j2^{-S_j},\quad A_0=1.
\]

The elementary input is valid for each fixed odd affine constant `D`
and both signs. A simple orbit segment for the raw map which halves
even integers and sends odd integers to `(3m+D)/2` contains at most
`O_D((1+Y)^{49/50})` states in `[-Y,Y]`. To check it, use
`k=floor(log_2 Y)`. Words with more than `3k/5` odd bits occupy at most
`O(Y^{H_2(3/5)})` possible starting residues. The other words have
endpoints in an interval of radius
`O(Y*3^{3k/5}*2^{-k}+D*(3/2)^k)`. Each of these exponents is strictly
below `49/50`. Distinct dates of a simple segment have distinct
`k`-step images, apart from the last `k` dates, which are harmless.

Clear the fixed odd denominator of the rational root. After clearing
its binary denominator and, if necessary, one further inverse step,
the inverse odd sites become signed odd integers for this map. An
infinite backward orbit either remains on a cycle or eventually
becomes simple. The cyclic gain range grows exponentially, since a
lap has multiplier `3^q/2^s` different from one. In the simple case,
the exact intercept identity bounds all the first `n` odd sites by
`C_y(n+1)R_n`, where `R_n` is their gain range. Interval sparsity gives
`n<=C(nR_n)^{49/50}`, hence the exponent `1/49`.

The set supporting a forever bounded two-sided gain word is compact:
the gain bounds make the gap alphabet finite, and legality is closed
on each finite cylinder. The estimate excludes every rational root
from this set. The infinite mechanical word above specifies one fixed
irrational unit `Y_*`. At that same address, for all small `eta`,
`h_{gamma+eta}(Y_*)>=c/eta`; its critical depth-`m` mass is at least
`c m`. Finite positive ordinary completions coexist with this rational
exclusion. Their targets vary with depth.

## 4. Which dilated signed offsets retain the ordinary root?

For a positive invariant binary coloring `f`, let `s_n(k)=f(3^k n)`.
If a fixed nonzero signed integer `b` is eventually periodic with
positive odd fraction `alpha`, then on each fixed exponent progression
and in every long block of `K` terms,

`f(2^m n+b)=s_n(floor(alpha*m))`

apart from `O(K/sqrt(log K))` exceptions. Any fixed shift on the right
has the same property. The first `m` actual parities are those of `b`,
so the true endpoint is exactly `3^{Q_m(b)}n+T^m b`. Splitting by the
signed period reduces the comparison to one fixed affine pair. Powers
of a fixed `3^P` sample a fixed positive-density portion of the binary
residues; the scalar counted-fusion estimate therefore gives the
claimed progression count. This is the stated outside scalar theorem,
not a new formalization of it.

For a reduced ternary rational offset `p/3^j`, with `3` dividing
neither `p` nor `n`, there is exactly one allowed exponent class modulo
`2*3^{j-1}`. Follow the signed rational through its `j` odd departures
to its first integer value `b`, at raw date `t`. For every sufficiently
large allowed exponent, the actual positive lift obeys

\[
 T^t((2^m n+p)/3^j)=2^{m-t}n+b.
\]

If `b=0`, its color is exactly `f(n)`. Otherwise the preceding
exponent-sampled conclusion applies if this signed integer is known
to be eventually periodic. Replacing `n` by `3n` in the same primitive
coset would destroy the initial integrality condition.

There are exactly two reduced offsets in `(-1,0)` of denominator
`3^j` which return to zero:
`-1+2^j/3^j` and `-1+2^{j-1}/3^j`. The reverse intercept sum shows
that any delayed odd departure before the last already makes the
magnitude at least one. At the last departure at most one delay is
possible. This proves both necessity and sufficiency.

The finite checker independently enumerated **6,560 primitive offsets**
and checked **1,920 actual positive lifts**. The coordinator replayed it
normally and under `python -O`; both exited zero with identical output.

Logarithmic averaging identifies all the recurrent nonzero channels
with the common average of `s_n`, but it does not identify that average
with the exceptional zero-channel value `f(n)`. Similarly a discrepancy
between `f(n)` and `f(3n)` forces an unlike center at one of two actual
dyadic towers with any fixed verified right-hand offset block. Its
large power of two is compatible with the previous interface
congruences. The visit-to-five observable continues to calibrate the
high-scale comparisons. No low-root invariance has been manufactured.

## 5. Selecting every high escape record

Fix one escaping ordinary root `r` and an arbitrary open threshold
interval `I` inside `(1,infinity)`. At every sufficiently high strict
gain record `y` on that root's future, an open subinterval of `I`
supports at least `c y/sqrt(log y)` sources with a common raw arrival
date and odd count, all making their first upper crossing at `y`.

Use the fixed-root ordinary marked law of `F(v)=v/xi(v)`. A narrow
positive-mass interval of this mark places the desired threshold
`xi(y)/xi(v)` inside a compact part of `I` on a suitable fixed-ratio
physical source window. A fixed initial dyadic buffer preserves `F`
and makes the pre-minimum upper-crossing exception arbitrarily small:
the required gain before that buffer is multiplied by its power of
two. The finite low-minimum paths to `r` have bounded physical heights
and therefore cannot cross the fixed barrier from these large sources.

After reaching `r`, the strict record property makes `y` the first
crossing of the exact selected threshold. The already reviewed
fixed-root strip theorem leaves only `O(sqrt(log y))` true first-hit
clock pairs carrying a positive fraction of the source interval.
One pair has the asserted multiplicity. Within this pair `xi(v)`, the
threshold, the full raw date, and the odd grade are all identical.
There are only finitely many prior gains for these finitely many
sources; a nonempty left-hand threshold interval preserves their
first crossings.

For any fixed threshold `H`, the same lower bound holds at every high
record whose previous logarithmic gap is bounded below. For an
arbitrary specified infinite record subsequence, Baire's theorem
also supplies a dense `G_delta` set of fixed thresholds with infinitely
many multiplicities exceeding
`y/(omega(y)*sqrt(log y))`, for any `omega(y)` tending to infinity.
The open intervals in the targetwise theorem prove density of each
tail union. This is a category statement, not a full-measure claim.

## 6. Exact local record flux, including many tiny gaps

Let `C` be one escaping component, `P(v)=xi(v)`, and let `mu_C` be the
unnormalized natural law of `F(v)=v/P(v)` over all positive inputs in
`C`. Write `b_C=integral f dmu_C(f)>0`. For its successive raw strict
records write `P_i=P(y_i)`. Fix `H>1` and a finite bound `D`. Uniformly
over `k<l`, with `k` tending to infinity and
`log(P_l/P_k)<=D`,

\[
 \frac{1}{P_l}\sum_{i=k+1}^l N_H(y_i)
 =\frac{(1-p_H)b_C}{H}(1-P_k/P_l)+o(1),
\]
\[
 \sum_{i=k+1}^l\frac{G_H(y_i)}{y_i}
 =(1-p_H)b_C\log(P_l/P_k)+o(1).
\]

The first sum has the common denominator `P_l`. The second weights
each endpoint by its own physical height `y_i`. The errors are
additive, not relative to an individual shrinking record gap.

Every source in either count lies in a single fixed-ratio interval
comparable to `P_l`: the crossing gain is in `[H,3H/2)`, and the mark
`F` has a positive lower bound. Excluding global minima above a fixed
cutoff costs a vanishing fraction. The remaining finitely many minima
in `C` merge into the chosen spine at fixed sites, before all the
records under consideration. Excluding late pre-minimum crossings
reduces the entire block, with a single error independent of the
number of records, to sources satisfying

`P_k < H P(v) <= P_l`

and avoiding the barrier in a fixed initial raw prefix.

The component mark is independent of each fixed binary residue under
natural sampling. Counted fusion identifies both the component and
the corrected amplitude of adjacent large starts outside a
density-zero set; their `F` values then differ by `O(1/v)`. Translation
of residue classes proves equal marked means. Including the spatial
coordinate `s=v/P_l` gives the product law
`(1-p_{H,J}) ds dmu_C(f)` for a fixed prefix cutoff `J`.

For `lambda=P_k/P_l`, the source condition is precisely
`lambda*f/H < s <= f/H`. Its boundary has zero product measure even
if `mu_C` has atoms, because the spatial coordinate is Lebesgue.
Compactness of `lambda` in `[exp(-D),1]` gives the stated uniformity.
Integrating `1` gives `(1-lambda)b_C/H`; integrating `f/s` gives
`b_C log(1/lambda)`. The factors `P_i/y_i` tend uniformly to one on
the record tail. Finally remove the finite minimum and prefix
cutoffs. This proves both formulas without summing separate errors
over possibly many small gaps.

These formulas evaluate a component-selected ordinary first moment.
They do not provide an upper bound on that moment. The surviving
coefficient presumes an actual escaping component; bounded tests at
unselected ternary targets cannot be substituted for its selected
record sequence.

## Validation and continuation

The machine-readable receipt hashes the six written sources and the
exact finite checker. The repository default validators are run on
the complete clean checkpoint before publication. No outside Lean
build is newly replayed here, and no analytic theorem above is labeled
as locally compiled Lean. Work continues on the ordinary global
consumer, including escape and nonstandard positive cycles, through
the requested deadline.
