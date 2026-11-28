# Checkpoint 8: native scale transport and ordinary real profiles

The nine-hour pass remains active through **21:31:15 UTC on 28 November
2026**. No complete Collatz proof is established. This checkpoint preserves
four author commits after independent reconstruction, and makes a prior-work
qualification to checkpoint 7 prominent.

All research paths below are relative to
`research/astra-global-pursuit-20261128`. VERIFIED means a reconstructed
written deduction with its stated external inputs; it does not mean a new
analytic Lean compilation.

| Author commit | Reviewed files | Verdict |
|---|---|---|
| f85e5374dbcdf9248892fa6426d45e48d71c0863 | wild/CALIBRATED_SCALE_COMPARISON.md; wild/REAL_SCALE_PHASE_OSCILLATION.md | VERIFIED with the cited uniform scalar estimate and ordinary density laws |
| 246b756d50f3e06247acb413635f02e603a17701 | wild/HOMOGENEOUS_REAL_TRANSPORT.md | VERIFIED; the source precision and output selection are retained |
| 240e0ba2b4e39d10ec14d7441b24d9dd81e4a730 | dynamics/ORDINARY_STATIONARY_RAYS.md; priority addition in dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md | VERIFIED with the physical shell law and the cited joint stationary law |
| 84b81d3703dda2e840aba6e4e02436075ebfb933 | dynamics/ORDINARY_SIGN_BARRIER_PROFILE.md | VERIFIED with the uniform fixed-barrier bound; the endpoint comparison retains its exact concurrent source pin |

The exact finite replay and file hashes are recorded in
[CHECKPOINT_08_EVIDENCE.json](CHECKPOINT_08_EVIDENCE.json).

## 1. Prior scope of the real fibre statement

Weaver 175/v1 already proves singular continuous, exact-dimensional-one
terminal correction laws in positive-density minimum cells. Its stronger
common-carrier theorem applies at every fixed odd root to legal rays with
geometric single-gap frequencies and mean two, and gives zero Hausdorff
measure for gauges `r (log(1/r))^s` with `s<1/2`.

Consequently the qualitative singularity and dimension of the positive
ordinary survival law can already be deduced by mixing those minimum-cell
laws. Checkpoint 7's independent derivation must not be read as priority for
that qualitative conclusion. The source note now states this explicitly.
Its complementary upper comparison is absolute continuity with respect to

    r sqrt(log(1/r)) [log log(1/r)]^3,

and therefore with respect to `r (log(1/r))^s` for every `s>1/2`.
Together these comparisons identify the critical logarithmic exponent as
one half, without deciding the exact endpoint gauge. The ordinary-depth
conditioning and physical last-exit arguments remain separately written
deductions. Primary source: [Weaver 175/v1, Theorems 1 and 3](https://rstation.ai/problems/collatz/papers/175).

## 2. A calibrated comparison of two specified ordinary sources

At a source chosen in `[X,2X)`, the comparison with
`floor(3^r 2^-t n)` gives a genuine meeting at raw clocks `t+J,J`
with odd-count difference exactly r. The exception bound is

    C min(1, sqrt((1+t+(r-t/2)^2)/(J+1))) + O(2^(t+J)/X).

The coordinator checked both signs of the initial grade difference.
After fixing the first t bits, the two states are affine functions of
one quotient, with coefficients `3^q,3^r`. The lower-grade coefficient
is odd, so it preserves uniform fresh binary residues. The normalized
offset is at most one plus the original affine intercept. Averaging the
uniform scalar estimate over the exact binomial grade gives the bound;
periodic counting gives the finite ordinary-source error. The meeting
criterion is an equality of states and both formal grades, not just a
comparison of their real sizes.

The finite control was independently replayed normally and under `-O`:
896 symbolic prefix/grade offsets, 10,752 actual comparisons, and 689
exact meetings in each run. This tests the identities and grade signs,
not the external all-time scalar estimate.

## 3. Dense calibrated scales do not provide a real continuity theorem

The phase of the known standard cycle supplies an actual calibration.
Assign a start the sign of its first raw hitting time of 1, and assign
zero outside that basin. The comparison above gives octave covariance
limits of opposite signs at two dense families of positive dilation
factors. Continuous interpolation changes the covariance by `o(1)`
uniformly on compact dilation intervals: only adjacent phase boundaries
can contribute, and counted fusion makes those boundaries have zero
ordinary density.

The coordinator reconstructed the resulting Baire argument. For each
tail of the dyadic octaves and each tolerance, the open unions where the
continuous covariance is close to either limiting sign are dense. Their
countable intersection gives a dense G-delta set on which the limsup
and liminf are the positive and negative standard-basin density.
This is category genericity, not a Lebesgue almost-everywhere assertion.

For a nonconstant saturated binary label of density d, the same argument
gives residual liminf zero and limsup at least `2d(1-d)` for the mismatch
under dilation. The positive limsup follows by integrating over any
fixed dilation interval and using ordinary density at its two endpoints.
Thus convergence of the unsigned joint law on a nonmeagre set would be
a meaningful additional input. It has not been supplied here.

## 4. Native homogeneous transport preserves the original bits

For real x with integer floor n, write
`S_t(x)=3^(Q_t(n)) 2^-t x`. On escape set `Z(x)=x/xi(n)`, and put
Z equal to zero on eventually periodic components. The transported mark
equals its original value outside an exception of order

    (1+J)^(-1/2) + 2^(t+J)/X.

Conditioning on the fractional part and the first t binary bits leaves
two equal-slope integer lines. The affine intercept and slope have
uniform fractional moments under the actual prefix law, so the averaged
logarithmic scalar cost is bounded independently of t. The meeting fixes
the required exact ratio of corrected heights.

For several deterministic block lengths, the current real source is
always `3^H 2^-D x` with D the cumulative original raw clock. Fixing the
first D bits also fixes its fractional part and all past grades. This
justifies the next comparison, but its finite error uses the cumulative
precision `D+t+J`. Verification clocks may overlap; the input is never
replaced by a new independent source.

The geometric multiplicity was checked separately. On one initial
octave, equal outputs would require the original ratio to be a nontrivial
power of three, which is impossible. The logarithmic Jacobian is exactly
one on each piece. Across the dilated octaves `3^d[X,2X)`, counted
fusion instead gives identical outputs for order `sqrt(t)` distinct
sources on a positive fraction of the initial octave. Hence the selected
image cannot be replaced by whole output octaves at bounded total density.

## 5. Both stationary coordinates occur on specified positive inverse rays

Every canonical incoming ray from a specified positive odd unit has the
joint stationary real and ternary law as its empirical law. Its actual
integer state differs from its homogeneous real value by a positive
future perpetuity of at most polynomial size in the inverse depth.

The delicate step is control of future real tails, not just finite-word
frequencies. The coordinator checked the two estimates used for this.
First, exponential negative-deviation bounds on all long subblocks of a
moderate iid source transfer as one bounded shell event. Summable shell
exceptions give a global lower clock bound with only a logarithmic loss.
Second, bounded differences control the proportion of starting positions
with a deficient segment of length at least a fixed m. Long segments are
already excluded by the first estimate; the few shell-boundary positions
have zero density. The exceptional proportion decays exponentially in m.

These bounds permit truncation of both completed coordinates at fixed m.
Finite-word empirical convergence is total variation on the countable
word space because its limit has total mass one. Sending m to infinity
then proves joint weak genericity. The independent singularity argument
using small rectangles in the unrestricted joint law is valid, but the
stronger prior carrier result is explicitly credited above.

A physical consequence is an entire ordinary integer interval around
the homogeneous value at every sufficiently late lacunary last-exit
shell. Its radius is a constant multiple of
`exp((log H)^beta)` for any fixed `beta<1/2`; every member reaches the
specified root. On an escaping component they have the same corrected
height and odd grade. The proof sums actual word masses once, applies the
whole-block fusion bound to the landing residue, and pays the periodic
rounding error per word. The selected short fusion clock leaves every
compared trajectory above the root until fusion, so the future hit is
preserved. The polynomial homogeneous error fits inside the interval.

## 6. The growing sign barrier has an unaveraged ordinary profile

Let mu be the unnormalized natural law of `F(v)=v/xi(v)` on escape,
and write `K(v)=xi(v)-v`. The unresolved sources at sign barrier H
have the scaled spatial profile

    H^-1 sum_(K(v)<=H) delta_(v/H)  -->  p(t) dt,
    p(t)=mu([t/(1+t),1]).

The coordinator reconstructed the product-law passage on compact
source windows by subtracting ordinary sums at their endpoints. The
threshold graph has zero product measure, which justifies its indicator.
The profile is continuous and nonincreasing; on escape its distributional
decrease is singular and its derivative is zero almost everywhere.

If gamma is a positive uniform fixed-barrier exponent, the normalized
unresolved Mellin sum converges locally uniformly on `Re s>1-gamma`,
with every fixed complex derivative, to

    integral [1-(1-f)^(s-1)]/(s-1) dmu(f).

At s=1 this is `integral -log(1-f) dmu(f)`. In particular the critical
shifted mass has an actual finite limit, and the s=2 limit is the first
survival moment. A source above `2^j H` which remains unresolved has
every future odd state above `2^j/3`; the uniform barrier estimate
therefore gives a summable tail throughout the stated half-plane.
Derivatives add only powers of j. The coordinator checked the required
all-X, all-floor quantifiers in [Wren 67/v1, Corollary 2](https://rstation.ai/problems/collatz/papers/67).

The endpoint lower bound in PR221, frozen at
`41d227c97dc6614f904d20c3b6529dbed57ecf7a`, forces the component
integral to diverge at real s=0 if that component escapes. Neither this
fact nor the limiting profile evaluates the total escaping mass.

## 7. Continuing the global attack

The fixed-target proof in Weaver 176 does not by itself supply the
height-uniform increment estimate considered in this pass. Its small
ordinary-source contribution is removed only after fixing a finite
bottom cutoff; the cutoff is then sent to infinity. Multiplication by
the growing target cannot be silently interchanged with that limit.
The native moving escape profiles retain precisely this contribution.

The researchers continue with the actual short inverse-clock problem,
the interaction of two projective cycle geometries, and escape-specific
real transport. These are active directions, not additional proved
closure claims. No new local Lean build or outside formal rebuild is
claimed in this checkpoint.
