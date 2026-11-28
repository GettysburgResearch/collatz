# Checkpoint 7: positive integer fibres, bounded corrections, and complete occupation

The nine-hour pass remains active through **21:31:15 UTC on 28 November
2026**. No complete Collatz proof is established. The three researchers
continue with broad briefs while the coordinator reconstructs and preserves
the completed arguments.

All paths below are relative to `research/astra-global-pursuit-20261128`.
VERIFIED means that the written deduction was independently reconstructed
with its stated outside inputs. It does not mean that an infinite analytic
theorem was compiled in Lean or that every cited formal development was
rebuilt locally.

| Author commit | Reviewed files | Verdict |
|---|---|---|
| 5dec51b55027dd53232eb98ecb04f988170efe7e | wild/UPPER_EXIT_MULTIPLICITY.md | VERIFIED; elementary family and source-qualified sharper exponent |
| 3dc55d7ba14a87e1a960f850973f55bf7fb49619 | dynamics/ORDINARY_INVERSE_SHELLS.md | VERIFIED with the physical passage comparison and inverse-law equivalence |
| ce2ba60ee097f66f4afe07522dd99f0dfe27ef61 | dynamics/FINITE_ATOM_FLOOR.md; attribution addition in dynamics/MIXED_AFFINE_FAMILIES.md | VERIFIED with the uniform atom floor and prior profile theorem |
| fe0b093212215e27dd1c15b552c37ef3b6bfcb7b | arithmetic/UNIFORM_BOUNDED_CORRECTION_EXTREMA.md; arithmetic/EXTREMAL_RESIDUE_DIMENSION.md | VERIFIED; the numerical rate retains its outside policy input |
| 5ca1f432027bc04f7df70d82c169a52daf15cee8 | dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md | VERIFIED with the shell law, physical compression, and scalar limit |
| 5f82ffba6e43be1c2361f32e1ec953099f4a1305 | wild/TRIADIC_ENTRANCE_POTENTIAL.md | VERIFIED exact extended-nonnegative identity and finite-entrance bounds |

Exact source hashes and finite replays are in
[CHECKPOINT_07_EVIDENCE.json](CHECKPOINT_07_EVIDENCE.json).

## 1. The complete upper-exit distribution below its critical moment

For every fixed gain threshold `H>1`, there are arbitrarily large actual
positive targets with polynomially many sources whose **first forward**
upper gain exit is at that target. All sources in each constructed family
have the same raw arrival clock and odd count.

The elementary construction starts with two expanding negative unit
parents at each odd inverse generation. A common raw clock retains an
exponential number of paths. A fixed initial halving segment keeps every
earlier gain below H; repetitions of the actual negative fixed point -1
then make the first crossing occur at the common final clock. Translating
each source by its binary period translates the endpoint from -1 to
`3^q-1`. Every backward division remains integral, and an integral inverse
of a positive endpoint is positive. The resulting ordinary trajectories
therefore retain the exact crossing condition. No negative trajectory is
presented as an ordinary positive counterexample.

The central fixed-total lower estimate improves the exponent to any value
below `log(4/3) log(3/2)/(log 3 log 2)`, approximately 0.153. This sharper
part is source-qualified. The coordinator replayed 366 signed and 366
positive paths in both Python modes.

Source uniqueness also gives `mean(N_H)<=1/H` and `mean(G_H)<=3/2` at
every finite positive target cutoff. Combining these bounds with the
checkpoint-6 power total-variation comparison yields uncapped convergence
of every `p`th gain moment for `0<p<1`, uniformly in the stated growing-H
range. Clipping at a power of the target cutoff controls both tails.
At `p=1`, bounded means do not supply uniform integrability. The new
positive family rules out a subpolynomial pointwise degree bound as a way
to obtain it.

## 2. Typical inverse rays, with the physical initial delay retained

The physical predecessor law at any fixed nonperiodic positive unit gives
an actual infinite inverse ray. Its finite gap words have the independent
geometric frequencies, and its total clock and logarithmic height have
upper fluctuation order `sqrt(k log log k)`. The largest gap through depth
k divided by `log_2 k` tends to one. Equivalence of this law with the
canonical inverse law transfers the almost-sure conclusions. At a periodic
root, the canonical path leaves the cycle in finite time almost surely,
after which the nonperiodic result applies.

The coordinator checked the physical passage telescope directly against
Wren 7/v3, Proposition 6. A shell after the last exit below H corresponds
to a forward segment between two first landings. Its bad-event indicator
is a single bounded landing test. Comparing geometrically increasing
source scales sums the uniform errors; conditioning on the actual root
costs its predecessor density. There are only finitely many possible
depths of ancestors at most the shell cutoff, so this use of the inverse
cylinder law is legitimate even though those depths are not uniformly
bounded in the root.

At a moderate smooth source, the native binary prefix is coupled to
geometric gaps. Exponential maximal inequalities control every subblock,
including the data-selected crossing segment. Summable shell exceptions
and geometric summation give the pathwise conclusions without independence
between shells. Prior single-gap frequency and weaker clock estimates in
Weaver 175 are credited.

For moving roots on an escaping forward ray, this controls shells above
the root. It supplies no bound on an initial reverse excursion down that
ray to a small ancestor. That distinction remains explicit.

## 3. A finite statistic detects both types of failure

Write `u_m(y)=W_m(y)/y` for the finite geometric Syracuse atom. The
uniform positive unit-atom floor is denoted by alpha. For every actual
odd edge, the siblings with exponents larger by positive even integers
contribute at least `5/63` of the edge's unnormalized geometric weight.
This gives the exact affine inequality

    u_(m+r)(U^r x) >= f_r(x) u_m(x) + a [1-f_r(x)],
    a=5 alpha/21.

On a positive cycle the survival product tends to zero. Every cyclic
phase therefore satisfies `L(y)/y>=a`, with the same constant regardless
of its height or period. Alpha is not assigned an effective numerical
value here.

Maximize `u_m(y)` over odd `y<=2^m` whose first m odd steps do not hit 1.
This finite rational statistic tends to zero under full Collatz
convergence. Any nonstandard cycle gives lower limit at least a; any
escaping component gives lower limit at least its canonical row mass.
The proof uses the prior uniform profile and target localization to remove
the finitely many ordinary rays from small origins. Its decay is not
proved.

The note also fixes the physical normalization of the escape mass:
canonical row mass is `log(4/3)/2` times the ordinary logarithmic mean of
the survival weight on that component. The identity follows from the
unique visit to a nonperiodic target in the discounted stopping-location
formula. A finite minimum cutoff justifies passage to the entire component
and then to all components.

## 4. Uniform absolute extremal loss on bounded-correction rays

Suppose an escaping odd ray has absolute corrected-height errors at most
B. Their exact recurrence gives a native clock bound with slope strictly
below `log_2 3`. A legal inverse block with uniformly bounded mean cost
can be padded at its last outward gap to a prescribed linear clock,
within three units, while keeping every endpoint a ternary unit.
Choosing the block slope above both `log_2 3` and the worst-root inverse
cost makes its entire real intercept uniformly bounded.

The coordinator checked the block-end parity and modulo-nine tests, the
choice of the greatest feasible block index even when the native clock
increments vary, and the final even lift. The constructed ordinary source
meets the native dyadic lift with **both** clocks equal. Its exact loss
then gives `D(2^j A_g)<=C 2^(delta j)`, uniformly over every native grade g.
The elementary inverse-child argument supplies a version with any block
slope above four. Paper 229's worst-root theorem, read in its primary
version, supplies the stronger numerical exponent below 0.349 in the
tame case. Its reported policy certificate was not rebuilt locally.

The necessary finite larger-mate exclusions have a closed 2-adic survivor
set. Its Hausdorff dimension is at least 0.949955 and its upper box
dimension is at most 0.965385. The upper bound counts exact endpoint/grade
labels of binary residues. For the lower bound, a parity word with finite
real correction below two cannot have a larger balanced translate: that
translate would have real correction below one despite infinitely many
odd symbols. Biased Bernoulli words and a fixed initial odd run supply the
dimension. The proof does not identify the real and 2-adic evaluations.

Thus a residue-count argument using all finite exclusions cannot provide
the substantially smaller exponent needed by the current covering estimate.
An argument using actual ordinary membership or additional overlap geometry
would require more information. This dimensional statement is not a claim
that positive ordinary maxima exist at that dimension.

The exact control passed 192 genuine balanced clock comparisons, with
three finite terminal losses in each. It does not instantiate an escaping
source or the asymptotic inverse policy.

## 5. Every specified positive real fibre has exact dimension one

The canonical real fibre at every fixed positive odd unit gives zero mass
to each Borel set of Hausdorff dimension below one. More precisely it is
absolutely continuous with respect to the Hausdorff gauge

    r sqrt(log(1/r)) [log log(1/r)]^3.

This statement permits singularity with respect to length. It is a
specified ordinary-root assertion, not an almost-everywhere ternary
assertion.

The proof transfers an entire finite union of small landing intervals at
once, paying the passage-comparison error once for that union. A native
word maps a relative endpoint interval to a source interval of the same
order; its exact progression modulus accounts for rounding. Distinct-orbit
reciprocal tails approximate the infinite real intercept at a last-exit
shell. Grouping a Hausdorff cover by dyadic size handles all unknown clocks
and exponent totals simultaneously.

For the sharper gauge, the shell law restricts the clock to a window of
width `sqrt(log H) log log H`, and a summable overshoot estimate restricts
the exponent totals further. The moderate-source word sum is bounded by
the expected visits of a positive-drift geometric walk to a logarithmic
band. Its expected occupation of any unit interval is uniformly bounded:
a fixed upward jump followed by no return has uniformly positive
probability. These two refinements give the displayed covering cost.

The coordinator also checked ordinary-depth conditional convergence.
Fixed inverse prefixes converge in total variation using the fixed-target
scalar limit; their canonical probabilities sum to one. On a fixed
nonperiodic inverse cone, all sufficiently deep states exceed any chosen
finite height, uniformly over the legal paths. This gives a uniform real
remainder. The independent stationary continuation has a multiplier
tending uniformly to zero. Periodic roots follow by leaving the cycle
and retaining finitely many prefixes of arbitrarily large canonical mass.

As a physical consequence, the ordinary natural limiting law of the
survival weight consists of an atom at zero for eventually periodic
sources and an exact-dimensional-one positive part if escape exists.
Increasing precursor sets on each actual escaping ray and the tight
minimum law justify the component exhaustion. The mass of that positive
part is not evaluated.

## 6. A local transfer construction resolves into actual integer occupation

The separated real/ternary anchor construction is decoded exactly. Every
triadic rational enters the integers after the number of odd steps equal
to its reduced denominator exponent. With real anchor i, ternary anchor
-1, and exponents `1<alpha<s`, the total entrance injection is finite.
Parameters can be chosen to give any prescribed finite power moment.

Each weighted centre word, evaluated at a positive integer, cancels to
the original local weight of one legally decoded triadic source. Grouping
by its first integer entrance gives the full potential as entrance-weighted
ordinary visit counts. At nonperiodic targets it is finite, and deleting
entrances above M costs `O(M^-b)` uniformly in the target. At cycle
vertices it is infinite. On an escaping forward ray it approaches the
strictly positive injection of the entire component.

Consequently scalar contraction of the branch coefficients does not give
a summable global integer trace or decay of this potential along positive
integers. The exact occupation identity retains the missing information.
The coordinator replayed 876 alias constructions and 3,577 legal-word and
local-factor identities in normal and optimized Python.

## Evidence and continuation

All six new control processes exited zero with matching normal/optimized
counts. The new analytic claims are written deductions with explicit
outside inputs. **No new Lean compilation is claimed in this checkpoint.**
The thirteen displayed roots compiled earlier remain the complete local
formal receipt for this pass.

Concurrent PR221 was inspected at
`41d227c97dc6614f904d20c3b6529dbed57ecf7a`. Its new critical lower bounds
for escape endpoint mass and minimum-height tails are compatible with the
results here and have been passed to the team for possible further use.
They are not incorporated as unqualified hypotheses in this checkpoint.
The team continues toward a global argument for the remainder of the
requested interval.
