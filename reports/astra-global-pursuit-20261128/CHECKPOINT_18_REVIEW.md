# Checkpoint 18 — positive pulses, physical records, and exact approximation scope

The nine-hour pass is still active through 21:31:15 UTC on 28 November
2026. Four written arguments have been independently reconstructed.
One new exact finite control passed in normal and optimized Python.
Collatz is not proved, and no new analytic Lean compilation is claimed.

## Pointwise positive parity and a source-preserving Mellin identity

[POSITIVE_CUBIC_AND_MELLIN_FLUX](../../research/astra-global-pursuit-20261128/arithmetic/POSITIVE_CUBIC_AND_MELLIN_FLUX.md)
strengthens the earlier averaged parity restriction. The unsigned
combination `U(s)-U(2s)+U(3s)/3` is exactly one third of the positive
sum `sum w_n(1-exp(-sn))^3`. In the normalized stationary recurrence
the remaining term is also nonnegative. Iterating at scales `3^j s`
gives `V(s)>0` for every `s>0` and, with a positive fractional moment,

\[
 V(s)\ge\frac{s\log(1/s)}{2\log3}+cU(s)-O_w(s).
\]

The logarithm comes from one `s/2` contribution at every scale below
one. Each frequency's positive cube at its own scale controls its
contribution to `U(s)`. For a forward-only trajectory the retained
initial source changes the logarithmic coefficient to `2/log3`.
A coefficient-space version applies to increasing bounded tests with
nonnegative translated third differences, including the displayed
quadratic physical cutoff. The positive lower bound has no opposing
ordinary upper at the needed scale.

Centering at `n+1/2` diagonalizes the affine argument `3n+1`.
The ordinary Mellin transforms satisfy the exact identity

\[
 (1-3^{z-1})S(z)-(1+3^{z-1}-2^z)M(z)=B(z),
\]

where `B` is a sum of differences on intervals
`(2x_t+1/2,2x_t+1)` plus the initial interval. These differences
extend holomorphically one unit farther than the positive fractional
moment. No continuation of `M` and `S` individually to the resonance
line is asserted.

At `z=1+2 pi i k/log3`, `B(z)/z` is a Fourier coefficient of an
explicit positive measure obtained by wrapping those ordinary intervals
around the logarithmic circle. Put `a_t=2x_t+1/2`, `b_t=2x_t+1` and
`h_t=a_t/H_t`. The exact native identity `a_(t+1)=r_t b_t` makes
`h_(t+1)=h_t+1/(2H_t)`, with limit two. The initial interval and all
later intervals therefore partition `(0,2)` after their own homogeneous
rescalings. The measure has mass exactly two, including the initial atom.

Its logarithmic density is integrable yet essentially unbounded on
every open interval, and its interval-sum representative is infinite
on a dense countable intersection of open sets. Each late pulse has
height approaching two. Its phase is the irrational rotation
`log H_0-t log2`, plus a term converging to `log2`, so every tail's
pulse interiors have dense union. Finite intersections yield arbitrarily
large local piles; Baire's theorem gives the residual infinite set.
This is compatible with finiteness almost everywhere.

Absolute Fourier summability would give a bounded continuous density,
which is impossible. Thus infinitely many resonance numerators are
nonzero. For a later starting date, the residual mass is `2-h_t`, and
the exact lower

\[
 |B_t(1+i\tau_k)|\ge h_t-|1+i\tau_k|(2-h_t)
\]

forces nonvanishing simultaneously on an expanding band of frequencies.
These are statements about the displayed transform combination. They
do not assign separate poles to the two ordinary Mellin transforms.

Independent finite replays each checked 256 native pulse tilings,
1,536 centered Mellin identities, 768 physical cutoff identities,
and 666 rational cube identities. A broken TeX label for the odd mass
was repaired during integration; the mathematics and checker were unchanged.

## Real marks distinguish physical from homogeneous first crossings

[PHYSICAL_FIRST_UP_RECORD_ROWS](../../research/astra-global-pursuit-20261128/wild/PHYSICAL_FIRST_UP_RECORD_ROWS.md)
keeps the true condition `T^t(v)>=H v` for fixed `H>1`. In a central
all-integer corrected-height cell, the survival mark has limiting
probability law `d nu_C(f)=f d mu_C(f)/b_C`. It is independent of
every fixed recent raw parity test. The weight `f` follows from the
canonical-to-natural likelihood ratio at a fixed root, not from an
unweighted replacement of the two laws. Exhaustion by late fixed
precursor roots gives the full cell law and its nonatomicity.

The fixed-root real mark is uniformly approximable by a finite outward
prefix. Conditional on any such prefix, the remaining high exact row
has the original fixed recent-word probabilities, by the true physical
trit transfer and shifted local kernels. This proves the independence
while retaining the selected complete clock. Dyadic splitting recovers
the full raw fair probability. The unsigned remote-event bound from
Checkpoint17 applies simultaneously to all real intervals.

At successive physical-height records `y_(i-1),y_i`, a common merger
turns the first-crossing condition into the actual source interval
`y_(i-1)<H v<=y_i`. Consequently the leading row count is

\[
 (1-p_H)\mathcal N_C(p)\,
 \nu_C\bigl((y_{i-1}/(Hp),y_i/(Hp)]\bigr).
\]

Here `p` is the exact source corrected height, comparable with `y_i/H`.
The additive error is `o(X/sqrt(log X))`. At fixed initial dates the
physical and homogeneous crossing tests agree for large sources,
including equality. Later recent crossings are controlled by negative
drift after retaining the affine-intercept bound; remote crossings use
the same canonical rare-event transfer as the homogeneous argument.

If successive physical record ratios tend to one, the displayed mark
interval shrinks, and nonatomicity makes every row smaller than the
critical scale. Macroscopic record gaps give a positive lower by
selecting an asymptotically central cell around a positive mark support
point. The global finite-ray argument carries over because physical
first-up paths are simple and preserve the same height comparisons.
The physical peak therefore detects precisely escape with infinitely
many macroscopic height-record jumps. If this global peak vanished,
every escaping orbit would have subexponential physical height and
limiting raw odd frequency `log_3 2`. No such vanishing is proved.

## Strong moving-root bias even in a known terminating tree

[PERSISTENT_BIAS_INSIDE_EVERY_TREE](../../research/astra-global-pursuit-20261128/dynamics/PERSISTENT_BIAS_INSIDE_EVERY_TREE.md)
shows that the preceding moving-root difficulty is not particular to
a hypothetical escaping basin. In the precursor tree of every fixed
positive unit, including the known terminating root five, there are
arbitrarily large roots whose true canonical inverse law follows a
long all-one prefix with probability exponentially close to one.

For a bounded finite-word test, the empirical average of its actual
conditional probability agrees with the iid geometric average jointly
with any fixed ternary cylinder. Subtract the conditional expectation
from the observed test and split dates into disjoint blocks to obtain
bounded martingale differences. The existing inverse finite-word law
then identifies the average. At the cylinder `-1 mod3^m`, the signed
all-one loop has gain `(3/2)^m`, while words departing before `theta m`
have only `O((3/2)^(theta m))` total gain by the pinned first-hit bound.
The conditional empirical identity and Markov's inequality select
actual positive roots with the claimed nearly deterministic prefix.

For each fixed `m`, their lower time frequency is a constant times
`2^(-m)`. The inverse growth law gives a corresponding lower number
of distinct ordinary heights below `Y`, after a root- and `m`-dependent
onset. At each selected root its fixed-prefix probability is inherited
by sufficiently deep exact central rows. The endpoints of the forced
strings vary. This does not provide a single bounded forward origin
for all these strings, which is required for an escaping trunk.

## Exact mechanical approximation and a priority correction

[EXACT_MECHANICAL_APPROXIMATION_EXPONENTS](../../research/astra-global-pursuit-20261128/dynamics/EXACT_MECHANICAL_APPROXIMATION_EXPONENTS.md)
identifies the exact ternary irrationality exponent of the previously
specified backward mechanical address as `1+limsup q_(n+1)/q_n`.
The continued-fraction periodic approximants first differ at the
mediant index `q_n+q_(n+1)`, giving exact valuation one less than that
index. The primitive balanced-cycle gcd makes their fractions reduced;
their heights are comparable with `q_n 3^q_n`.

For a rational of height `H` different from all those periodic
approximants, choose the last denominator at most
`log_3 H+C loglog H`. Its next denominator exceeds that cutoff.
The known approximation is then closer than any nonzero cross
determinant of the two rational fractions can allow. This bounds
every other rational's valuation by `2 log_3 H+O(loglog H)`.
The same direct argument works for forward characteristic words at
slopes at most `log_3 2`, with the exact binary prefix length
`q_n+q_(n+1)-2` and reduced heights `2^q_n` up to polynomial factors.

**Priority correction made before this checkpoint:** the forward
exponent equality already follows from De Jesús's Theorems1.2,6.1,7.3.
The coordinator opened the original PDF and checked the printed
upper `max(1+Lambda,1+Lambda/lambda)`, where `lambda>1`; it equals
`1+Lambda`. The unbounded case is already its Liouville theorem.
The note now explicitly credits the entire forward equality. The
retained distinct scope is the backward ternary formula and the
direct classification of exceptionally close rationals outside the
periodic-shadow sequence. No forward transcendence priority is claimed.

Wild independently reconstructed the first mismatches, reduced-height
gcd and determinant cutoff. Its exploratory finite probe is not being
advertised as a new committed checker in this receipt. The outside
preprint's reported Lean development, with Ridout as its stated sole
axiom, was not rebuilt here. None of these mechanical results gives
a mechanical-word assumption for an arbitrary ordinary trajectory.

## Evidence boundary

The [receipt](CHECKPOINT_18_EVIDENCE.json) records author commits,
final source hashes, independent review and the new exact replay.
The sixteen earlier displayed local Lean roots retain their stated
scopes. The remaining minutes continue to target an ordinary upper
contradicting the necessary escape laws, without assuming any such upper.
