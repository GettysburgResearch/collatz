# Checkpoint thirteen: binary occupation and a full signed chart control

The nine-hour effort is still active through **21:33:06 UTC**. This
checkpoint adds an elementary binary consumer and a control that retains all
the local affine identities. Neither supplies the missing positive-integer
argument.

## Binary singular occupation, without a ternary independence hypothesis

Author source `f5f707df8f8be6199802e478d9d09603cbce2ada` extends
`analysis/SINGULAR_SPATIAL_OCCUPATION.md`. The coordinator reconstructed the
binary and simultaneous two-coordinate statements.

Let `alpha=log_2(3)`. For each fixed `alpha < beta < 2`, the odd binary
inputs whose next `m` accelerated gaps have total at most `beta m` form a
clopen set of exponentially small binary Haar mass. This follows directly
from the geometric gap law on odd binary Haar inputs and an exponential
moment, with no ternary source theorem. On one actual escaping orbit, the
cumulative gap total is at most `alpha N + O(1)`. Sliding blocks therefore
visit this set with lower frequency at least `(beta-alpha)/(beta-1)`.

The same spatial prefix count used in checkpoint twelve then puts a
positive amount of canonical trace mass on a fixed binary Haar-null set in
every finite spatial weak limit. Taking a countable sequence `beta` increasing
to two gives coefficient

`delta * (2-log_2(3)) / log(3/2)`

times the sum of the chosen components' positive first-hit charges. Thus a
single finite spatial weak limit with an absolutely continuous **binary
marginal** excludes every escaping component. It does not require binary and
ternary independence, an optimal total-mass coefficient, or the outside
inverse-cost theorem. It still requires existence and regularity of that
limit, and it does not exclude additional cycles.

For the joint conclusion, the note keeps a two-sided empirical gap history.
Its fixed coordinate marginals are tight by the ordinary cumulative bound.
Every subsequential gap law is stationary with mean at most `alpha`.
Ergodic components with conditional mean below `beta` have mass at least
`(beta-alpha)/(beta-1)`. On these same components, both future and past block
costs eventually lie below `beta m`. The future gives a rare binary test;
the actual legal past gives a rare ternary test. Finite cost bounds give a
finite family of clopen word conditions, so both incidences survive taking
the time limit. Positivity transfers the resulting site law to any spatial
limit through the logarithmic prefix count.

This is an intersection assertion obtained at the same position by the
two-sided ergodic theorem. It does not infer a positive intersection merely
from two positive marginal masses. The ternary rarity part retains the
Paper 150 input recorded in checkpoint twelve.

## A nontorsion model with all native edges and sparse infinite variation

Author source `f7662be41ece11a1a28258ecedafc7d7402f5ae1` supplies
`wild/SIGNED_RATIONAL_CHART_CONTROL.md` and its checker. The coordinator
reconstructed the entire model and uniform sparsity argument.

Set the binary center equal to an ordinary integer `c`, and choose a
different ternary center. Every admissible affine chart has the signed
rational coordinate `X=ac+b` in `Z[1/3]`. Its reduced denominator clears
after finitely many native odd moves. Give it the color of the signed
half-line containing its eventual integer. This obeys every literal
dyadic and odd edge across all charts. At all sufficiently high ternary
grades it is an exact signed step at every dyadic resolution.

For the explicit centers `c=0`, `z_3=1`, grade `-2` has opposite-color
punctures at `-64^j`, for all integral `j`, and correctly colored points
between them. The accumulating sequence is `-64^(-j)` as `j` increases.
Thus its refined variation on a fixed compact interval is unbounded.
At each fixed ternary grade, however, the boundary count in **every**
interval of `R` sites is bounded by a fixed power of `1+log(2+R)`, uniformly
over the dyadic slope.

The latter assertion follows from an exact positive sum expansion for each
negative numerator that later crosses to the positive half-line. It is a
sum of at most `h` powers of two with coefficients in one finite set,
where `3^h` is the fixed denominator. Reduction modulo a power of two
larger than the numerator interval bounds the possible sites by
`O_h((1+log(2+R))^h)`.

The coordinator independently replayed:

```text
12606 invariant edges, 651 crossing expansions,
120 rational puncture/control lifts passed
```

The real series `A(x)=sum_j 2^(i_j)/3^j`, over the odd shortcut dates,
also gives an exact affine-chart first integral. Its two recurrences and
the equivalence with the signed rational coloring were checked. This is
an extended-real construction; divergence is allowed. A signed periodic
negative orbit can lie exactly on the zero boundary of `X+A(X)`.

This model is **not** asserted to arise as a limit of one complete
positive-integer basin. It shows that local native identities, a signed
step on arbitrarily many upper grades, and zero upper Banach boundary
density do not by themselves provide that missing global realization
condition. The agents continue to investigate the positive-source
condition rather than declaring this control to be a resolution.

## Concurrent work and outside source intake

PR222 was refreshed at the immutable head
`3d327cef2f84ea9096a6cab89ba223956fab8a9b`, published 20:25 UTC. The
coordinator read its checkpoint 13 and 14 reviews and the actual
`RATIONAL_CRITICAL_GAIN_GAPS.md`, `EVERY_RECORD_UPPER_FIBRES.md`, and
`RATIONAL_ROOT_TANGENTS.md` sources. The relevant statements were shared
with the research lanes. Their origin remains PR222; none is presented as
a theorem discovered in this branch.

The [late source screen](LATE_SOURCE_SCREEN.md) distinguishes newly read
primary statements from metadata-only claims. No outside full resolution
was adopted, and no new Lean compilation is claimed here. The default
repository validation remains a structural gate separate from the written
mathematical reconstruction and finite formula checks.
