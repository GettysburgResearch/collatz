# Checkpoint 15 — ordinary finite cores, long clocks, and an attained inverse extremum

The nine-hour pass is still active through 21:31:15 UTC on 28 November
2026. No complete Collatz proof is claimed. This review records the
coordinator's independent reconstruction of seven new or extended
written arguments. No new analytic Lean compilation is claimed.

## Reviewed source commits

| Author commit | Source | Scope |
| --- | --- | --- |
| `db81f6bc56774b57323e4ea1f3f3b63f22096f90` | `dynamics/POSITIVE_CRITICAL_WALL.md` | A depth-uniform ordinary first-hit bound at the critical ceiling |
| `743b477bd8b1bb647f61380a6f9f0e82e45ff966` | `dynamics/UNIFORM_SMALL_CORE.md` | A uniform finite-core expansion retaining both native clocks |
| `3e3b73b5870d6524734f9807a3c5babfe65d6dbf` | `dynamics/RATIONAL_CRITICAL_GAIN_GAPS.md` | Bounded rational critical ceilings and the opposite rational path classification |
| Same, with link correction `8413d4e8b473cd5d0b955b19a04bb5287a23c7cc` | `dynamics/POWER_RECORD_SHADOWS.md` | Superlinear least-positive residue bounds at actual raw gain records |
| `455c6d2f4fa998d4c1d684bd8b274469ce4d6af8` | `arithmetic/INFINITE_ANCESTRAL_EXTREMUM.md` | An attained infinite ordinary extremum and its eventual unique forward trunk |
| `881d92bc4c3ea52150e1e61b602906055a3edfa6` | `wild/RECORD_FLUX_PROFILE.md` | Moving barriers and the exact finite-source endpoint |
| Same | `wild/SHORT_CLOCK_UPPER_EXIT_ROWS.md` | An unconditional power-saving common-row bound before a specified two-leg clock |

## 1. The critical wall at an actual ordinary target

For positive odd `y`, retain first-hit inverse words whose outward
prefix gains are all at most one. Their total gain at any one depth is

\[
 \sup_n\sum_s B_{n,s}(y)\ll_K y(1+\log y)^{-K}
 \quad\text{for every fixed }K>0.
\]

The first-hit condition matters at a periodic target. Each retained
path is simple. Uniform reciprocal packing gives a fixed lower bound
for its product correction, so every physical state on the path is at
least `y/C`. The source is unique across all its first-hit depth/clock
labels, and its gain is at most `y/x`.

For sources between `y/C` and `y^(1+1/200)`, split at
`J=floor(log_2(y)/2)` raw moves. There are only `O(2^J)` early arrival
words. Later arrivals must still be above `y/C` at date `J`, forcing
more than `3J/5` actual odd bits. The binary cylinder count has a power
saving; multiplying by `y/x` and summing source octaves preserves it.
This pays for the entire moderate-source population across all rows.

At larger source octaves expose a sufficiently small multiple of
`log x` forward odd gaps. After discarding totals above four times the
depth, every source in this recent block remains much higher than the
target. Its rootward gain is small enough that every recent inverse
continuation respects the critical wall. The genuine future filter
and both row labels can therefore be read from the actual cut state.
The physical extra-trit estimate costs `O_L(y/(log x)^L)` per octave.
Its labels are summed once, using first-hit uniqueness, with no extra
factor for the number of depths or clocks.

In the free geometric-clock recursion, a new gap can cross the gain
ceiling only from a previous gain above `2/3`; those old sources are
at most `3y/2` and were already paid for. A first-hit failure can remove
only the single first complete lap at `y`. Its multiplier is below one.
The complete signed forcing, including the initial unit, is absolutely
summable with the displayed bound. Convolution with probability
kernels proves the depth-uniform assertion and gives a fixed-target
first-hit limiting mass.

Repeated positive cycle laps can amplify the full coefficient by
`1/(1-lambda)`. The estimate does not discard that renewal factor.
Likewise a reversed first-UP record trunk has gains at least one,
which is the opposite wall.

## 2. A finite small core controls every pre-limit macroscopic profile

The same method works for first hits whose entire pre-hit path stays
above any threshold `M>=3`, at every odd target `y>=M`:

\[
 \sup_n\sum_s B^M_{n,s}(y)\ll_K y(1+\log M)^{-K}.
\]

Moderate sources now range from `M` to `M^(1+1/200)`, and their early
weights cost at most `y/M` each. On high source octaves the recent
block automatically stays above `M`. The target may exceed the source
scale, so an early visit to `y` must be removed separately. There are
at most `2^(4t+1)` sources with such a visit in the retained raw budget,
at cost `O(y*2^(4t)/V)` per octave. After fixing the true recent block
and the cut state's first hit, even a candidate containing an earlier
visit is counted at most once per physical source.

The source-trit sum again retains and sums the actual depth and total.
An extra inverse gap crosses the floor only from an old source at most
`(3M+1)/2`, within the moderate budget. The first completed lap is the
other boundary loss. This reconstructs the forcing estimate uniformly
in all three parameters, without imposing any condition after the
specified visit.

For nonperiodic `y`, partition a full inverse word by its first outward
odd site `u<M`. Such a site fixes its entire actual forward segment
to `y`, with clocks `(j(u),b(u))` and gain `a(u)`. The exact row identity
is

\[
 \frac{W_{n,s}(y)}y=
 \frac{B^M_{n,s}(y)}y+
 \sum_{u\in\mathcal T_M(y)}\frac{a(u)}y
        W_{n-j(u),s-b(u)}(u).
\]

The cylinders are disjoint and `a(u)/y<=1/u`. Nonperiodicity excludes
an earlier visit to `y` in any appended continuation. Raw states
between odd sites introduce no independent low-state condition.
Thus the normalized entire clock row is approximated uniformly by
translates of finitely many actual low-root profiles.

The coordinator read concurrent PR221's complete
`HEAVY_ORDINARY_PRECURSOR_ROOTS.md` at
`96b55be5efe90dfdae0892a2e49de6b287ae8b8b`. It already proves a sharper
cardinality description for stationary precursor-density superlevels.
The new assertion concerns all finite depths with both clocks retained.
Neither assertion rules out a finite seed whose actual future escapes.

## 3. Rational ceilings and record shadows

The coordinator also read the complete pinned PR221
`RATIONAL_ENVELOPE_CLASSIFICATION.md`, including its signed first-hit
bound and even-target convention. Those prior inputs imply bounded
critical-ceiling coefficients at **each fixed rational ternary root**,
including the positive dyadic poles of the unrestricted envelope.

Clear the root's binary denominator with finitely many raw inverse
prefixes. At every intermediate raw date the critical ceiling still
holds: inverse even moves lower the gain, and the final odd inverse
has the prescribed endpoint gain. At each clearing leaf the allowable
remaining gain has a fixed upper bound. A positive periodic leaf has
lap multiplier below one, so its laps sum geometrically. A negative
periodic leaf has multiplier above one, so only finitely many laps fit
under the fixed ceiling. All first-hit coefficients are bounded by
the cited signed theorem. Zero has no further odd inverse. Summing
the finite clearing prefixes gives the result.

On a simple signed rational inverse tail, the correction product and
its reciprocal are bounded by signed reciprocal packing. Hence its
real offset sum remains bounded. An infinite rational inverse word
with unbounded offset sum must instead eventually repeat a negative
periodic rational cycle. In particular this applies to a rational
root supporting an entire reversed record word with all gains at
least one. It is a pathwise classification, not a claim that every
rational pole supports the required initial wall.

For an actual positive **raw** gain record, replay a terminal segment
of `t` raw moves and `k` odd departures at the least positive
representative `v` of the target modulo `3^k`. All reversed raw gains
are at least one, so every replayed state lies in `[1,v]`. A repeat
would force a full positive cycle lap from the root, contradicting
that gain condition. The replay is therefore simple, and the signed
interval-image bound proves

\[
 t+1\ll(1+v)^{49/50},\qquad v\gg(t+1)^{50/49}
 \quad\text{for large }t.
\]

No parity restriction on `v` is needed for the raw statement. The
odd-date-only variant needs the stated exception for an even periodic
representative. The elementary linear residue replay in PR221 is
explicitly credited; the exponent uses this pass's signed compression.

## 4. An attained infinite inverse extremum

At a nonperiodic positive unit define `L(y)=inf a_k x_k` over actual
unit inverse words, including the empty one. Uniform simple-path
packing gives `c y<=L(y)<y`. More strongly, for a fixed nonperiodic
root `a`, `L(x)/x` tends uniformly to one among its high ordinary unit
ancestors. A high ancestor cannot have any bounded ancestor: each of
the finitely many bounded starts has only one finite path to `a`.
Packing then makes every inverse correction uniformly small.

The Bellman infimum over the first inverse edge is attained, since
its terms at large exponents tend to `y>L(y)`. Recursively select
minimizing parents. Their nonrepeating ordinary values tend to
infinity, and their normalized source values converge to `L(y)`.
Thus one infinite actual inverse ray realizes the maximal intercept.

In an escaping component, normalize by the genuine height `H` and
write `l=L/H`, `F=x/H`. For every fixed `t<1`, all `F<=t` vertices
must visit a bounded unit. Those finitely many units have a common
future merger. Consequently `l` equals the global infimum of `F`
exactly on one whole forward tail. Beyond that merger its native
predecessor is the unique Bellman minimizer. The infimum of all other
sibling `l` values tends to one along the tail. A bi-infinite minimizing
ordinary path has `F` tending to the component infimum at its backward
end and to one at its forward end.

A proposed adaptive conductance proof from this bounded monotone
potential is excluded. For any bounded outward-nondecreasing `u`,
its edge increments telescope summably along the actual natural
inverse-ray measure. If positive conductances satisfy `c(x)<=C d(x)`,
subharmonicity propagates an edge's nonnegative flux to every deeper
level. The level sums tend to zero by the telescope, forcing every
edge increment to vanish. This includes all `c(x)<<1/x` on units by
the known precursor-density floor. The opposite inequality fails on
the exact equality trunk with its strictly larger siblings. Other
nonmonotone constructions are not excluded.

## 5. Moving barriers and the clock upper bound

The record flux theorem now allows any moving `H>1` as long as
`X=P_l/H` tends to infinity. Rescaling the source by `X` makes its
physical window and marked cut independent of `H`. Uniformity of the
pre-minimum exclusion follows by ruling out all late gains at least
one at once. At a fixed prefix length there are only finitely many
different threshold events, so the marked-law approximation is
uniform even across atoms in the fair crossing law `p_H`.

Thus the normalized count by `X` is
`(1-p_H)b_C(1-P_k/P_l)+o(1)`, and the endpoint-weighted gain sum remains
`(1-p_H)b_C log(P_l/P_k)+o(1)`. At fixed finite `X` and `H=P_l/X`, the
count becomes exactly the finite number of component sources with
`(P_k/P_l)X<P(v)<=X`, after all their fixed mergers. The corresponding
gain contribution tends to the sum of `1/P(v)` on that finite set.

For an opposing unconditional estimate, put `X=y/H`,
`delta=log(2/sqrt(3))` and `lambda=log(3/2)`. For any fixed positive
`epsilon`, a first-upward row at one common raw date and odd grade has
at most `C X^(1-c)` sources whenever

\[
 t\le\lambda^{-1}\log y+(\delta^{-1}-\epsilon)\log X.
\]

Every first-upward segment is simple and all its sources lie in
`[cX,X]`. If its entire path stays above `m=X^alpha`, the product
correction localizes the fixed-clock sources in an interval of length
`O(X m^{-eta})`. Otherwise, outside a power-small exceptional
population, the actual source needs nearly
`(1-alpha)log(X)/delta` steps to get below `m`. This uses the printed
power-saving physical approximation in Inselmann's Theorem 2.18.
The coordinator opened the primary version `arXiv:2402.03276v3`, read
the theorem, the definition of star-density and its proof extension;
this remains an external written input, with no Lean replay.

Returning from below `m` to `y` then takes at least
`(log y-alpha log X)/lambda-O(1)` steps by the literal integer
inequality `Tz+1<=(3/2)(z+1)`. Choose small `alpha` and approximation
error to contradict the displayed cutoff. This proves the row bound
uniformly in target, barrier and grade. For fixed `H`, the cutoff's
natural-log coefficient approaches `9.41842245594084`; summing its
logarithmically many possible clock pairs still preserves a power
saving. The near-linear record fibres can use longer clocks. A fixed
low source followed by a continuing escape supplies precisely the
uncontrolled second leg.

## Outside formal scope and verification status

The [fishnet formal-scope note](EXTERNAL_FISHNET_FORMAL_SCOPE.md) records
another outside artifact assessment. That build was not replayed or
used as a convergence input.

This checkpoint introduces no new finite checker or local Lean root.
The machine-readable receipt records exact source hashes and outside
pins. The clean complete checkout receives the standard repository
validators before publication. Those validators check repository
integrity; they do not certify the infinite mathematical arguments.
The team continues toward the full ordinary conclusion through the
requested deadline.
