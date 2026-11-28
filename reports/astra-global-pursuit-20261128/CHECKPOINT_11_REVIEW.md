# Checkpoint 11 — conditioned native tests and imbalance frontiers

The nine-hour pursuit remains active. This checkpoint does not prove
universal convergence or exclude all nonstandard cycles. It records
independently reconstructed written deductions, the precise outside
inputs used in them, and an exact finite replay. No new analytic Lean
verification is claimed.

## Sources reviewed

The coordinator read the complete new notes at author commits
`eb29ba52`, `3b62b47e`, and `66557d82`, the frontier follow-up and
formatting repair at `3819f829` and `5e147512`, and the attribution correction
at `fa094c2c`. Exact full author hashes and file hashes are in the
companion evidence receipt. The primary repository input was PR195 at
`3fa7ef4a0011b35447a70f587b400878d5ea8ebe`, specifically
`PHYSICAL_SOURCE.md`, `MARKED_FIBRES.md`, `LOCAL_HEIGHT_LAW.md`, and
`ROOT_CLOCKS.md` in `research/astra-six-hour-20261127/collision/`.
These files explicitly use positive ordinary odd sources and retain
the native division total.

The coordinator also inspected the relevant primary statements in
[Weaver–Wren 48/v2](https://rstation.ai/problems/collatz/papers/48),
[Wren 10/v3](https://rstation.ai/problems/collatz/papers/10/v3),
[Weaver 176/v1](https://rstation.ai/problems/collatz/papers/176/v1),
[Weaver 211/v1](https://rstation.ai/problems/collatz/papers/211/v1), and
[Weaver 12/v1](https://rstation.ai/problems/collatz/papers/12).
Those are written analytic inputs; their outside formal developments
have not been rebuilt here.

## 1. Native prefixes after conditioning on the true cell

For an escaping component write its exact corrected-height cell as
`lambda=(v,l)`, with `P_lambda=P_0 3^v 2^l`, and give each odd
member weight `1/P_lambda`. The new prefix note proves a joint
ternary-residue error, summed over every sufficiently high true cell
and every residue modulo `3^h`, that is smaller than every fixed
inverse power of `log Y` for `h<=c_B log Y`.

The important point in the proof is the order of the operations. An
ordinary source in a physical octave is transported for a short native
odd clock, retaining its actual future integer `u` and total `s`.
The source cell is a function of `(u,s)`. Thus projecting to that cell
commutes with lifting the source-residue marginal uniformly. There is
no assumption that the cell was chosen independently of the prefix.

For a fixed `(u,s)`, source residues enumerate the fine ternary digits
above one coarse residue of the affine-offset law. Their sum of
absolute deviations is exactly the joint fine-scale error in that
coarse class. The sum of the physical weights `3^t/u` over ordinary
representatives in the enclosing image octave is bounded uniformly.
Weaver–Wren's mass norm retains the total `s`, so no factor `3^h`
is incurred by observing all the residues. The discarded large clock
and the endpoint changes cost unsigned ordinary-source mass before
any labels are imposed. Finally, `P>=Y` implies an ordinary physical
lower cutoff by the uniform positive survival product. Summing the
octaves and only then restricting true cells gives the asserted tail.

At a source height `P` in `[X,2X]`, the resulting law of a sufficiently
short linear number of native odd gaps has the form

    word w of total s:  2^(-s) m_(v+k,l-s),

up to a summed absolute error over cells and retained words. This is
not a uniform law over physical targets. The proof controls the
word multiplicity at each target ternary residue: at fixed total,
distinct forward offsets are distinct dyadics and same-residue
offsets have real spacing at least the common slope. Restricting the
offset and slope to a power of `log X` makes the multiplicity loss
polynomial in `log X`, which the growing-precision estimate absorbs.

The coordinator checked the ordinary interfaces separately. The
global congruence gives integral intermediate inversions, all odd,
with the stated exact valuations. On retained words the actual
target is at least a constant times `X^(1/2)`, whereas the intercept
is only a power of `log X`; positivity is therefore automatic.
Discarded-word mass is bounded from one enclosing physical interval,
not by counting an uncontrolled number of true cells.

The prior local row upper bound then gives arbitrary cell-selected
bad-event tests with their actual geometric probability, multiplied
by `O(1/sqrt(log X))`, plus the same summed error. At a central cell
`(-d,l)`, `|l-2d|<=M sqrt(d)`, the denominator has order `d^(-1/2)`.
Dividing the uniform local limit gives total variation convergence
to the first part of the geometric bridge conditioned on total `l`.
The normalizer is positive and is paid explicitly.

## 2. Tests selected by fine real position

The second note retains a regular partition of each physical octave
alongside the true cell. Its observation originates with the arithmetic
lane. The long-clock discard is still global. Boundary replacement
costs the number of bins times the former rounding error, but the
mixing term has no bin-count loss: at fixed total the transformed
bins partition the one enclosing image octave.

Combining the physical-bin label with the exact height approximates
`F=x/P` at polynomial resolution. The identity

    F(U^k x)-F(x) = beta_w/P'

makes the source and future mark bins differ by a bounded number of
indices on the retained words. The optional real displacement of
the source by any amount in `[0,1)` is covered by the same enlargement.
Consequently both the actual cell and its actual fine real location
may choose the bad native-prefix event.

There is a necessary reserve of independent clock: the event sees
at most the first half of the gap block. For each retained total
`s`, the unused half has maximum atom `O(k^(-1/2))`. If each
bin-selected event has geometric probability at most `delta`, its
joint probability with that total is bounded by both `g_k(s)` and
`C delta/sqrt(k)`. Summing this minimum over `k<=s<=4k` gives

    C delta sqrt(1+log(1/delta)).

This includes very small `delta`: when the Gaussian window would
exceed the retained interval, using the entire interval gives an
even smaller bound. The errors were chosen before the bad-event
families and before `delta`, so they remain simultaneous. Across
the central `O(sqrt(log X))` cells the square-root row cost cancels.

### Calibration on an actual terminating tree

PR195's `ROOT_CLOCKS.md` already gives the same local row law at
every fixed positive odd root, including the transient root 5.
For its first-hit tree use the exact height `5*2^s/3^d`. Short retained
prefixes cannot reach 5 prematurely. Its future label can be carried
through the physical comparison, and a legal inverse extension of
a suffix reaching 5 cannot create a second visit to the nonperiodic
root. The two new prefix comparisons therefore also apply there.

That tree has the earlier closed null real carrier. Neither the
selected-prefix comparison nor its coexistence with a null carrier
is by itself an escape contradiction. A consumer must use the
continuing future or establish a selected law across the reference
crossing. This is a concrete positive ordinary calibration.

## 3. Two-sided clock oscillation at each fixed ordinary root

At a fixed positive odd unit `a`, the canonical inverse path assigns
an ordinary legal cylinder the mass `A_w h(X_k)/h(a)`. Wren's
fixed-central-total floor supplies a uniform positive total inverse
gain in either chosen diffusive clock band. Repairing a nonunit
terminal endpoint by increasing its last exponent by two costs at
most a fixed factor and preserves positivity.

A direct use of that floor would lose `1/h(a)`. The proof first
uses the ordinary-depth limit of the unrestricted inverse gain at
this *fixed* root. Since the one-step total gain is at most three
and vanishes at nonunits, a finite seed family with unit endpoints
carries a fixed fraction of `h(a)`. Append the long diffusive band
at these finitely many endpoints, and use the positive floor for
their terminal `h`. The normalizing `h(a)` cancels.

The seed length and its division totals are fixed before the new
block length tends to infinity. This yields a root-independent
positive probability of infinitely many excursions beyond any
fixed multiple of `sqrt(n)`, in either direction. After conditioning
on an arbitrary finite native prefix, the same probability bound
applies at its terminal unit; the finite initial shift is negligible.
Conditional probabilities converge to the event indicator, which
must therefore equal one. A countable intersection gives

    limsup (S_n-2n)/sqrt(n) = +infinity,
    liminf (S_n-2n)/sqrt(n) = -infinity.

This is a fixed-root almost-sure theorem, including periodic roots
for the canonical law. Equivalence with the natural predecessor law
is used only at nonperiodic roots. No uniform finite onset in a
moving root and no exact iterated-logarithm constant is asserted.

## 4. The ordinary last-exit frontier and its finite test

For an escaping component, the integer imbalance `I=k+2g` changes
by plus one on an odd raw departure and minus one on an even one.
It tends to positive infinity along the actual forward spine.
The final visits at level `i` form an antichain `M_i`. Between
successive final visits the actual word is one initial odd step
followed by a Dyck word of length `2h`.

The Dyck affine comparison yields the exact ordinary identity

    V(x) = ceil((3/2)*(3/4)^h*x).

The expression is a consequence of an actual legal word; it is not
a license to choose any `h` at an arbitrary integer. In reverse
order these are precisely first passages one imbalance level down.
The associated positive kernel satisfies `K=O+E K^2`, with the
true inverse-even and inverse-odd branch weights. Its Haar-integrated
coefficients are the Catalan probabilities `C_h/2^(2h+1)`.

The fixed-root oscillation theorem means that no canonical or
natural inverse mass is lost before this first passage. In the
natural law the cylinder weights are ratios of ordinary predecessor
densities, so they give the exact conserved frontier flow. The
ordinary minimum law and finite low-vertex merger imply that its
mass concentrates on the selected forward-spine vertex as `i`
tends to infinity.

Forward growth imposes the Cesaro upper bound
`log(3/2)/log(4/3)` on the excursion count. Already the clipped
Haar observable `min(h,4)` has mean `187/128`, strictly larger.
The comparison is exact because `2^502>3^315`. This bounded
observable is decided by at most seven reverse raw decisions.
The missing comparison is still its expectation under the moving
ordinary density-weighted frontier law. Conservation does not give
that law the Haar coefficients.

The coordinator independently reran `check_catalan_ladder.py` in
normal and optimized Python. Both runs checked 6,918 first-passage
words and 13,836 actual positive odd endpoint realizations, and
returned the same clipped rational mean. This checks the finite
affine, parity, first-passage and Catalan interfaces; it does not
prove the analytic clock or density inputs.

The frontier follow-up also bounds the total reciprocal weight of
its unit vertices by every inverse power of the logarithm of their
minimum possible future physical height. To check the carrier step,
an inverse prefix with final real intercept at most one half has
`A_j<=3 beta_j<=3/2`. Its ordinary intermediate source is therefore
at least one third of the target. Every such carrier into a high
frontier remains above one third of the frontier's physical floor,
including its entire later orbit. The carriers of different frontier
vertices are disjoint. Their uniform `c/r` lower densities, followed
by the ordinary minimum law on finite unions, prove the reciprocal
sum tends to zero. In contrast, the sum of true predecessor densities
is the positive component mass. The coordinator checked
[Wren 7/v3, Theorem 1 and its priority correction](https://rstation.ai/problems/collatz/papers/7)
and the bounded-intercept carrier previously pinned from PR221 at
`41d227c97dc6614f904d20c3b6529dbed57ecf7a`.

The first follow-up accidentally damaged several TeX escapes during
file creation. This was found in review and repaired in the next
author commit before checkpoint publication. The final Markdown was
read directly and scanned for nonprinting control characters.

## 5. Attribution and continuation

The optimizer note now explicitly distinguishes the prior
lexicographic slope-first criterion in Paper167 and its author's
infinite-horizon discussion from this pass's fixed-odd-depth
intercept optimization and eventual ordinary stabilization in every
synchronous phase. The coordinator read both primary sources.

The active targets are the genuinely selected continuation law,
the finite frontier observable along moving ordinary roots, and
global consequences of permanent optimizers. The agents remain
free to replace these routes. The requested interval continues
through 21:31:15 UTC on 28 November 2026.
