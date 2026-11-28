# Checkpoint 6: complete upper exits, uniform integer profiles, and extremal patterns

This checkpoint is part of the active nine-hour pass ending at 21:31:15 UTC
on 28 November 2026. No complete Collatz proof is established. The team is
continuing to attack the estimates identified here rather than ending the
pass at these reductions.

The coordinator independently reconstructed the three agent arguments and
ran their new controls. The adaptive-stopping researcher independently
reviewed the coordinator's mixed Mellin argument. Explicit outside inputs
remain qualified; no new local Lean compilation is claimed.

## Exact source pins

All research paths are under `research/astra-global-pursuit-20261128`.
The reviewed source versions and finite replay hashes are recorded in
[CHECKPOINT_06_EVIDENCE.json](CHECKPOINT_06_EVIDENCE.json).

| Result | Author commit | File | Written review |
|---|---|---|---|
| First upward gain exits, complete ordinary and Haar laws | ee29d0ef434c0683aecafd2a3751b630834b7b53 | wild/UPWARD_GAIN_EXIT.md | VERIFIED with the named pre-minimum and compression inputs |
| Uniform signed integer trit profiles and merger identity | c261035cd8f2334a08c8c972c679de0678d63412 | dynamics/INTEGER_TRIT_PROFILES.md | VERIFIED from the checkpoint-5 profile and its inputs |
| Simultaneous absolute gaps below balanced maxima | 7ae79ba4bb8c23af348a9e892dfa0fd70285aade | arithmetic/BALANCED_EXTREMAL_GAPS.md | VERIFIED with the pinned extrema theorem and Furstenberg input |
| Uniform mixed Mellin drift and critical crossover | 13cd74b4158b11a98ea0969ad91f449a4c3ff31e, with raw-source provenance expanded in this checkpoint | MIXED_STOPPED_MELLIN.md | Independently reconstructed by the adaptive-stopping researcher |

VERIFIED here denotes the written argument at its stated scope, not a
machine-checked infinite theorem or a fresh verification of every external
dependency.

## 1. First forward upper crossings expose the complete heavy-fibre term

For the raw shortcut map write `A_t=3^q_t/2^t`. Fix `H>1` and stop at
its first upward crossing of `H`, with no lower barrier. The exit gain
lies in `[H,3H/2)`. Let `p_H` be the fair-bit probability of any crossing.
Then `2/(3H)<=p_H<=1/H`.

At each positive integer target `m`, let `N_H(m)` count every source
whose actual first upper exit lands there, over all clocks, and let
`G_H(m)` sum those exit gains. The target counts are finite because
every source satisfies `v<=m/H` and has only one first exit.

The reviewed result separates three genuinely different statements:

    natural source density of ever crossing
        = p_H + (1-p_H) d_escape;

    ternary Haar mean of G_H = p_H;

    lim_{Y->infinity} (1/log Y) sum_{m<=Y} G_H(m)/m
        = p_H + (1-p_H) b_escape.

Here `d_escape` is ordinary natural escape density and `b_escape` is
the logarithmic mean of `v/xi(v)` on escaping sources, zero on periodic
sources. These quantities are not interchanged. Their existence and the
simple-orbit corrected height use the stated outside framework.

For the Haar evaluation, a word of length `t`, odd count `q`, and gain
`A` has ternary legality mass `3^-q`. The identity
`A^2 3^-q=3^q/4^t` changes to independent odds of probability `3/4`.
This tilted walk has positive logarithmic drift. The first-forward-exit
words form a prefix-free family, giving exactly

    E_3 N_H = E_(3/4) A_tau^(-2),
    E_3 G_H = E_(3/4) A_tau^(-1) = p_H.

In particular the count mean is of order `H^-2`. The restriction is
first crossing in forward order; a first crossing after reversing the
word is a different stopping family.

The natural-source assertion requires control of every late crossing.
A short native prefix of length proportional to `log X` contracts the
physical state by a power of `X` for almost every source in an octave.
Leen's pre-minimum height estimate, in Weaver 18 equation (C.2), rules out
a later return to `Hv` before the global minimum, outside a vanishing
fraction. After the minimum, finitely many likely periodic tails are
bounded, whereas every escaping tail eventually crosses. Tightness of
the minimum law removes the remaining labels. The primary statement of
(C.2), including its ordered-time maximum and its source-window scope,
was checked during this review.

The escaping mark and the survival weight are independent of every fixed
binary cylinder in their appropriate mean limits. This follows from
counted adjacent fusion and translation of finite residues. It yields
the factor `1-p_H`. At late exits on finitely many escaping minimum
tails, `A_tau/m` tends to `g(v)/v` with `g(v)=v/xi(v)`. The source and
target cutoffs differ by only a fixed multiplicative factor, so their
harmonic sums differ by a bounded amount.

Meanwhile the entire bounded-test distribution of `(N_H,G_H)` on
positive targets equals its ternary Haar distribution. Truncate all
incoming clocks, use ternary periodicity, and then use the prior all-late
target union estimate. With clock cutoff proportional to `log Y`, the
total variation error is `O(Y^-c)` for an absolute `c>0`, uniformly for
`1<H<=Y^.01`. Even a polynomially growing cap sees only the Haar mean.
Thus a nonzero harmonic excess must be carried by polynomially heavy,
sparse ordinary target fibres. A first-moment upper bound that removes
this excess is still being sought.

The finite control checked 55 first-upcrossing words and 2,000 target
multiplicity/gain pairs, with identical normal and optimized outcomes.

## 2. The one-trit maxima have an unconditional limit

Let

    b_m(y)=[W_(m+1)(y)-W_m(y)]/y

on positive odd integers, with value zero when `y` returns to itself
within `m+1` odd steps. In each escaping component choose its least odd
source, its actual forward ray `y_k`, and its ordinary grade masses
`P_j`. Put `a_j=P_(j-1)-P_j`.

Place the translated profile `a_(k-m)` at each ray site `y_k`, and put
zero elsewhere. The difference between this countable collection of
profiles and `b_m` tends to zero in supremum norm over **all** positive
odd integers. The assertion remains true when `b_m` is cut off at
`y<=2^m` while the profile is left on the whole half-line.

For any fixed finite set of ordinary origins, checkpoint 5 gives the
uniform statement on their escaping rays. Their bounded components
contain finitely many sites. Outside all rays from origins through `R`,
the first-landing localization bounds each normalized atom by
`O_A((log R)^-A)`, under the exact same period censor. Components with
minimum above `R` have profiles bounded by this quantity as well.
Taking the conductor limit and then `R` to infinity proves the global
statement without assuming finitely many components.

It follows that the finite statistic `E_m` from checkpoint 5 has a limit,
not merely the previous two alternatives for its lower limit:

    lim E_m = sup({0} union {a_j^C: C escaping, j integer}).

The limit is positive if any escape exists. Its value is not evaluated.
The current analytic target remains decay of these positive ordinary
increments.

The note also identifies an exact merger law. The canonical mass in a
grade is diffuse in the far past and concentrated on the forward ray in
the far future. Deterministic forward transport increases every integer
power collision probability from zero to one. For two histories, the
sum of products of masses of distinct parents that first merge at each
grade equals `D_C^2/2`. The identity is a nonnegative telescoping sum;
it is not an additional moment bound that excludes the component.

## 3. Whole finite patterns of absolute extremal loss are forced by escape

For an escaping component, define `M(A)` as the largest ordinary source
of corrected height `A`, and `D(A)=A-M(A)`. The height fibre is a finite
balanced class. Given any finite set of nonnegative-power multipliers
`F subset {2^u 3^v}`, any `B`, and arbitrarily late cutoffs, the note
finds an amplitude `A` on a dyadic lift of one fixed actual forward ray
such that `D(mA)>B` simultaneously for every `m in F`.

This is stronger than the existence of one unbounded absolute deficit.
One can keep the lift exponent at least the native raw clock minus any
prescribed slowly diverging function of odd grade.

The argument first uses the pinned power-sparsity of global balanced
maxima to choose simultaneous finite intervals containing no maxima.
Every nonmaximum has a finite larger-mate certificate. A common binary
period lifts all these certificates to periodic ordinary intervals.
An amplitude in a corresponding open real arc then has all the required
losses.

The corrected amplitudes on the permitted native lifts form a set closed
under multiplication by two and three. For an irrational amplitude,
Furstenberg's Theorem IV.1 supplies density modulo the chosen dyadic
period. The coordinator inspected the original theorem in the primary
paper's university-hosted copy. The rational case is handled separately
by the exact order of an even power of three modulo growing powers of
two and the Chinese remainder theorem. No equidistribution rate or
effective first visiting exponent is asserted.

An unconditional bounded-loss site in every copy of one fixed finite
multiplicative pattern would therefore exclude escape. That converse
estimate is not obtained here. The result does not address nonstandard
positive cycles. Normal and optimized controls each checked 231
translated larger-mate comparisons and 40 rational residue meshes.

## 4. One mixed Mellin formula retains every stopping defect

The coordinator introduced the kernel

    M_u(S,Z)=S^(u-1)(S+Z)^(-u),  0<=u<=1,

where `S=V/2^t` uses the least positive binary representative and
`Z=R/3^q` uses the affine real intercept. At the endpoints in `u`, this
is the source-gap reciprocal and the pure ternary reciprocal.

A fresh binary lift gives an exact conditional drift with one positive
immigration term, one nonnegative odd-departure occupation term, and
one even correction. The immigration differs from `1/(1+S)` by at most
`Z`; the even correction is at most `3^(-q-1)`. Their expected sums
over all raw time are at most `1/2` and `1`. A bounded Poisson
coboundary therefore gives an absolute error at most five, uniformly
over the full parameter interval and every bounded stopping time.

For an integrable unbounded stop, the formula retains an explicitly
nonnegative unresolved terminal defect. At the signed barrier `H`, it
is exactly

    sum_{v escaping, xi(v)-v<=H} v^(u-1) xi(v)^(-u).

The resolved moment has the uniform crossover

    E M_u - E M_1
       = H^(-u) sum_{v<=H, v eventually periodic} v^(u-1) + O(1).

The proof bounds the whole small-source comparison uniformly as `u`
approaches zero, and uses the prior overshoot estimate for all sources
above `H`. With `u=theta/log H`, the difference divided by `log H`
converges to `d_per(1-exp(-theta))/theta`, interpreted continuously at
zero. Thus the critical parameter layer retains the actual periodic
mass. It is not legitimate to discard it using a fixed-parameter limit.

The adaptive-stopping researcher recomputed the conditional parity
identity, total error constants, optional-defect limit, and crossover.
The root note now includes the raw-to-odd source provenance explicitly.
Exact normal and optimized replays checked 6,141 conditional identities,
4,094 independently evolved ordinary endpoints, and 22 moment formulas.

## Evidence boundaries and continuation

Outside analytic inputs are cited at their points of use. The new
arguments and finite replays do not establish either missing density
evaluation or the positive-increment decay. The previous thirteen local
Lean roots remain the complete local formal receipt for this pass.
The active attacks continue through the requested interval, with freedom
to change direction or combine agents when a stronger route appears.
