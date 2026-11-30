# Sixth coordinator review: rational rigidity and actual divisor lists

This checkpoint continues the authorized nine-hour pass. Collatz is open.
The principal reviewed arguments classify rational images of a stationary
law and construct large calibrated factor lists on the same ordinary
integer. Their exact ordinary closing steps remain unsupported. The
[priority audit](PRIORITY_AUDIT.md) also corrects several direct
rediscoveries in this and earlier checkpoints.

## Scope of the review

| Explorer sources | Material reviewed | Status |
|---|---|---|
| A, `f79fdfffa3af227e18c4c9d50777cfa32fc7526b`, `a96af9dbb76eade107400086c7f3da431bdc1e90`, attribution `4d74f2eaee6f5f517a71d635c7f582a3c1fb4b7c` | Stationary solenoid observations, all rational affine overlaps, pathwise escaping record phases | Coordinator reconstructed the proofs; finite affine tables and recoding identities freshly replayed. Stationary decoding and the classical prefix method have explicit predecessors. |
| B, `d02074af70beb027e4487b59af5368c95ae8c75f`, `744f1c9b81c0df289310c869fb5c9ce0022b61c9`, `c9b32a61098cc7f5085a1c48f47bd5a99e873e3d`, `a4a80ee20e96c483af9f5eb9de5a861eff464d8b`, attribution `2d320eaa30c7db8fb0878d17521570d27ed66d91` | Same-product factorization moments, balanced actual cuts, full count paths, and the conditional smooth-divisor cube | Coordinator reconstructed all four layers and checked the source interfaces. Seven finite roots were freshly compiled and independently imported. No complete analytic Lean proof is claimed. |
| C, `e72f1218250639152ceabbb900376929ffce0b25`, correction `ca7f5f29f181e09d00e1a637c0a6e3608b44eefe`, `1a403526f1af9cac7b1fa4fedbb1358548adf1d2` | Actual zero-control charts and repeated directed tripling witnesses on one cut | Coordinator reconstructed both ordinary arguments, including compatibility of the common ternary fibre and the exact mod-nine transition potential. |
| C, `36b32c5d12d13b4656c650702e44a489289acfe0`, `f30fea92f48ea10fe92e3010e8e8af1939963e2f`, attribution `fb9d454d60b2c0184686888c795826644f644fc2` | Algebraic local complexity and finite-window ordinary repetition | A independently reviewed the protected-column argument; B checked the signed finite-descent interface and endpoints. Both discovered direct positive/algebraic predecessors, now prominently credited. The coordinator checked that corrected scope and the finite repeat charging argument. |

These are local development provenance identifiers. Current files and
frozen external links identify the delivered contents; no claim is made
that every local intermediate commit is published as a remote object.

## Every rational stationary overlap is a finite prefix replacement

The fair stationary law lives on `R × Q_3`, with outer branches
`f_alpha(y)=(3^alpha y+alpha)/2`. Its quotient by the diagonal
`Z[1/3]` is the compact solenoid. Earlier exact endpoint decoding gives
a conull carrier whose tripling translates are disjoint. The new issue
in [rational multiplier rigidity](../../research/astra-unbounded-20261130/explorer_a/RATIONAL_MULTIPLIER_RIGIDITY.md)
is an arbitrary odd factor in either numerator or denominator.

For odd integers `p,q`, with `q>0`, lift `p pi(Y)` uniformly through
multiplication by `q`. Its kernel has odd size `q/3^v_3(q)`. Removing
one original outer bit preserves this finite-fibre probability: doubling
acts bijectively on the odd kernel. In reverse time the new bit is
still fresh and fair conditional on the inner state.

The event that a lift lies in some tripling translate of the decoded
carrier is forward invariant. Stationarity makes it invariant modulo
null sets. Restricting to this event therefore preserves the fair
reverse branches; no ergodicity of the finite extension is assumed.
The recoded slope and offset are `r_h=(p/q)3^h` and
`d in q^(-1)Z[1/3]`. Adding a fresh original bit `alpha` and its
recoded bit `beta` yields the exact equations

```
h' = h + beta - alpha
d' = (3^beta d + beta - r_(h') alpha)/2.
```

Binary integrality forces `beta = alpha + d (mod 2)`. When `d` is
even the grade stays put; when it is odd the grade moves one step in
either direction with equal probability. If `m_j` is the stationary
mass of odd offsets at grade `j`, stationarity gives
`2m_j=m_(j-1)+m_(j+1)`. A summable nonnegative harmonic sequence on
the whole integer line vanishes. Thus the offset is always even.
Every finite fresh all-zero string has positive probability and divides
it by another power of two, forcing `d=0`. The fresh odd branch then
forces `r_h=1`.

The coordinator checked both delicate measure steps: the restriction to
the invariant event retains fair reverse transitions, and a putative
common part of two multiplier laws lifts absolutely continuously to the
reference finite-fibre probability. The latter holds because every
compatible fibre point has strictly positive reference weight. It gives
mutual singularity for distinct signed odd multipliers, as well as
almost-sure injectivity for each individual multiplier. Countability
allows one common collection of disjoint carriers.

For a general rational affine map `r y+d`, clear its binary valuation
with input and output prefix lengths `k,l`. Every pair of prefix cells
then reduces to the binary-unit case. A pair overlaps exactly when its
remaining map is the identity. If there are `M` matches, their common
mass is `M 2^(-max(k,l))`; the absolutely continuous part has constant
density `2^(l-k)` on the matched output cells. This is a full rational
classification, including negative slopes, rather than a mere absence
of some small translations.

The ordinary consequence is weaker than this stationary classification.
On two specified typical incoming rays, a nonresonant rational ratio of
their real residuals forces their aligned grade difference to leave
every fixed band in time density. A positive-density tied subsequence
would yield an empirical common submeasure of the forbidden stationary
images. This does not prohibit zero-density ties or supply a pointwise
forward merger. The earlier literal fixed-root decoder handles the
resonant scaling under its stated absolute-continuity assumptions.

The companion [record-phase note](../../research/astra-unbounded-20261130/explorer_a/ESCAPING_FORWARD_RECORD_PHASES.md)
uses a single incoming residual at a bounded-ratio lacunary sequence of
actual forward height records. Its weighted Weyl argument transfers the
Lebesgue square-mean estimate through PR222's critical Hausdorff gauge
by a covering calculation. The earlier lawwise record Haar limit is
credited. Incoming stationary singularity and forward weak Haar
averages are compatible; the note explicitly does not infer a
contradiction from their different directions.

## Calibrated factorizations belong to the same ordinary product

The first factorization note starts with two short prime bands and
counts their divisibility incidences on ordinary `N`. Disjoint pairs
give the exact rectangle
`N=r s_1 u_1 s_2 u_2`. The four factor/cofactor marks form a cycle of
products in those independent arithmetic variables. The cited signed
rectangle estimates can be peeled successively, because the remaining
weights separate in the two currently free coordinates. Repeated prime
indices cost inverse harmonic-band mass. Freezing fixed-ratio cells and
discarding their small boundary shells controls the true condition
`X<N<=2X`; it is not replaced by four unrelated sampled integers.

Balanced prime anchors then put both factors at fixed powers of `X`.
A short switch factor changes the physical product crossing by
`o(sqrt(log X))` in the first clock formulation. Compact meshes of the
actual product's tight target values permit selection from its own
empirical factor list. This uses no independence between a selected
factor's mark and the product's own mark.

The full-path extension needs more than convergence of endpoint clocks.
The [dated Mellin note](../../research/astra-unbounded-20261130/explorer_b/TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md)
attaches a slowly changing weight to each raw date. Its edge equation
passes to the next dated array, and freezing the weight over a short
prefix costs a summable error. The coordinator read the frozen PR215
joint endpoint/count trit estimate and the PR219 moving-band proof to
check the interfaces. These remain proposed/source-qualified written
inputs, not locally formalized analytic theorems.

The renewal argument uses negative drift of an auxiliary fair size
walk and bounded strip occupation. Its accumulated date-freezing cost
vanishes. The terminal short-orbit boundary supplies the Gaussian
characteristic. Nontrivial fixed residues are removed through the
irrational branch rotation; this fixed-residue argument does not imply
a uniform local limit on a growing modulus. For path tightness, the
proof separately controls ordinary preminimum paths and transfers
tightness to product rectangles by a positive shift, bounded ordinary
domination, and counted fusion. Thus the assertion is not obtained
from finite-dimensional characteristics alone.

These arguments give factor count paths approximating both actual
segments of the same product path, with endpoint duration control and
fixed residue prescriptions. A vanishing normalized count-path error
does not imply a small edit distance, exact clock equality, or a small
physical affine offset. The remaining unrounded offset can have the
order of the factor itself.

## Conditioning on the smooth part produces many genuine choices

The [divisor-cube note](../../research/astra-unbounded-20261130/explorer_b/MANY_SMOOTH_DIVISOR_SWITCHES.md)
sets `L=ln X`, `z=exp(L/(ln L)^2)`, reserves a switch-prime band of
harmonic mass asymptotic to `sqrt(ln L)`, and conditions on the complete
prime-power part `M` formed from the other odd primes below `z`.
Its remaining cofactor avoids exactly those primes. Usually
`ln M<=L/ln L` and `omega(M)=(1+o(1))ln L`, so its radical has
`L^(ln 2+o(1))` divisors.

For each fixed admissible `M` and each radical divisor `d`, the factor
rows are `p=u d s`, `q=N/(u d s)`. Conditional on that same `M`, the
previous four-edge argument has a prime long variable on one side and
a sifted long variable on the other. The fundamental sieve lemma is
used with enough interval length after every binary modulus and
smoothing step. The density factor `rho` is retained explicitly.
The inverse transform of the normalized smoothed long Dirichlet
polynomial is uniformly bounded by a short-interval sifted count;
Plancherel supplies its square norm without a new pair-sieve claim.

Uniformity in both fixed `M` and `d` is the crucial point. Average the
failure indicator over divisors *inside each conditioned stratum*,
then integrate over the actual law of `M`. Markov's inequality makes
almost every divisor good on the same anchored integer. Weighting the
unconditioned integers by their divisor counts would not justify this
step. All common density normalizations and fixed-ratio cell boundary
errors survive this conditioning in the written proof.

There are consequently more than `sqrt(L)` calibrated rows. For fixed
factor minima and bounded normalized duration errors, the exact joint
clock defects satisfy `|J|=O(sqrt(L))` and `|alpha I-J|=O(1)`, where
`alpha=log_2 3`. Only `O(sqrt(L))` integer pairs occur in that strip.
Pigeonholing gives `L^(ln 2-1/2-o(1))` repeats of one exact pair.
Prescribing a much smoother `M` can supply superpolynomially many
rows with all four individual clocks fixed. The ordinary product's
own minimum law still transfers in these prescribed thin strata by
a switch-incidence weighting and its square-mean concentration.

This does not select the pair with zero defect. The obstruction is
already visible in the exact Fourier identity

```
exp(2 pi i j alpha (k(N)-k(p)-k(q)))
  = exp(2 pi i j (S(N)-S(p)-S(q))),       N=pq,
S(x)=log_2(x)+alpha k(x)-t(x).
```

Nonzero resonant frequencies can therefore retain the terminal
corrections in an attempted local limit. Neither numerous divisors nor
a fixed-modulus Gaussian limit removes this arithmetic restriction.
Exact alignment with two standard factors would have an ordinary
convergence consequence under the stated external gain bound, but the
required alignment is not established.

## Actual interface controls and corrected complexity claims

For a recurrent rational control next to a zero control, C independently
reindexes the actual candidate and reference dates until their odd
increments agree. Their positive terminal states are an affine pair on
a geometric powers-of-three progression. Finite binary coset counting
then transfers the scalar merger tail to every long interval of
exponent dates. Zero-reaching controls instead retain the exact ordinary
color of a ternary multiple of the supplied integer. The common
subsequence theorem only combines charts compatible with the same
chosen ternary accumulation point; the corrected text excludes
incompatible integrality progressions.

At a nondyadic persistent cut, division by three either transports the
unlike bracket or gives a true directed tripling failure. On the
eventual paired-bit language, the explicit potential
`P=(6,10,8,0,4,2,3,7,5)` gives `9H>=2Z-10`, where `Z` counts the
`10` pairs and `H` the odd ternary-unit witnesses on that very path.
The coordinator recomputed all 18 finite slacks. These constraints do
not exclude aperiodic interfaces or the zero-control exception.

The algebraic protected-column complexity proof and the positive
finite-window repetition theorem were exact reconstructions of earlier
repository results. A's review found the original algebraic argument;
B checked C's signed extension against Weaver 173's finite-descent
interface. They are published with prominent priority corrections.
No linear complexity upper bound for arbitrary ordinary parity tapes
has been supplied, and an actual repeat alone need not identify the
standard cycle.

## Fresh finite checks and formal boundary

The [coordinator execution receipt](COORDINATOR_CHECKPOINT_06_REPLAY.json)
records all source hashes, exact outputs, fresh compilation, and
independent import. Normal and optimized Python outputs agree.

| Replay | Exact finite coverage |
|---|---|
| Stationary affine tables | 1,023 prefix maps and binary residues; 3,150 affine tables; 1,300 first-precision matches; refinement identities |
| Rational recoding | 23 odd kernels; 74,060 parity and affine transitions, including signed slopes |
| Same-integer divisor incidence | 60,000 ordinary inputs; 6,793 physical first landings; 428 disjoint and 10,459 shared ordered incidences; exact moment totals |
| Dated path identities | 8,192 first-edge identities; 1,524 counted pairs merged before first minima; largest checked merger date 94 |
| Mod-nine address potential | All 18 transitions and both displayed slack rows |

Under official Lean 4.36.0, with warnings treated as errors, the four
`DivisorCofactor` roots and three `ScheduledPath` roots compiled from
fresh copies and were imported in separate audit files. Their printed
axioms use only subsets of `propext`, `Classical.choice`, and
`Quot.sound`. They prove finite factor identities, the first-halving
window, integer exclusion after a supplied gain inequality, weighted
count cancellation, and list concatenation. They do not prove the
sieve theorem, Mellin transfer, stationary disintegration, Brownian
limit, or the external gain inequality.

The cumulative finite standard-axiom count is 42. The earlier complete
signed-corner cover still uses its disclosed native evaluation axiom.
External-only formal claims and external numerical records retain
their original qualifications. Repository integrity checks likewise
do not establish any infinite mathematical claim.
