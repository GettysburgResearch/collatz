# Fourth checkpoint: physical rows, variance flux, and a trace comparison

**28 November 2026. The pass remains active through 21:33:06 UTC.** No full
Collatz proof is asserted. This report records independent reconstruction of
the current written deductions and a finite exact control. It is not a new
research brief prescribing the agents' next directions.

## Ordinary first-arrival rows

Source commits `f97b8f72add2c955ee90fc2141bca2321ab09e0d`,
`4419ccc0dda025ca641ebc792b14af111d72681f`,
`88e89fb693d52be04f00e576ac0ee3510989de8b`, and
`aa9efe21bf8e563dbba3468a4e4d0cddaf5377db`.

The coordinator reconstructed the physical-scale recurrence in
`arithmetic/STOPPED_ORDINARY_CLOCK_ROWS.md`. Signed extra-trit cancellation
pushes to the complete actual endpoint label, after deleting precisely the
starts that hit a terminal too early. For a uniformly sparse terminal family,
each fixed endpoint and parity word has at most one initial source. The
number of targets within the deterministic reachable range therefore gives
a power-saving deletion uniformly over the family. This includes a moving
singleton at any height and a whole orbit under the cited uniform packing
input.

Differentiating the compact physical weight controls the sum of coordinatewise
suprema over a scale octave. This order of operations is needed for the
individual-row bound. At low scales the binomial atom supplies the original
inverse-square-root logarithmic factor; different accumulated count pairs
query different residual atoms. At high scales the summable trit error
suffices. A fixed nonzero integral clock form has bounded multiplicity within
one physical octave by irrationality of log(3)/log(2). The random scale walk
has finite uniformly bounded expected occupation of each unit log interval.

For `arithmetic/OCTAVE_CLOCK_ROTATION.md`, the actual integer pairs differ
by only finitely many bounded shifts. Counted fusion and the same early-hit
deletion preserve both clock coordinates and the first target. A fixed number
of irrational rotations moves any nonzero integral clock form strictly in
one direction; a threshold cut gives the atom bound. The circle of length q
together with the finite odd-count coordinate is uniquely ergodic, giving
the joint finite-quotient statement without discarding the first-target mark.

**Scope:** absolute comparison and concentration estimates. The residual
physical law still records which ordinary component each small source
actually reaches. No independence of its fate or replacement by a fresh
orbit law is used. The underlying arbitrary-translate signed shortcut law
and single-edge early-arrival count were already in PR215; stopped and
branch-twisted renewal comparisons were in PR215/219. These sources are
explicitly credited. No new Gaussian stopping law is claimed.

## Exact variance flux

Source `4d7623b`, `analysis/BLOCK_VARIANCE_FLUX.md`.

The Boolean identity for V(u)=u(1-u) gives the stated positive squared gap
when the two scaled block means are averaged. The integrated renewal has
the displayed lower and upper boundary signs. At a fixed aspect ratio the
upper boundary tends to the natural mean. At the moving lower boundary,
averaging the fixed-gap fusion estimates over every physical offset bounds
the variance without assuming their independence. W1 controls the eventual
upper moving boundary. Thus the integrated squared gap tends to
`4 delta d(1-d)` on the stated range.

The actual visit-to-five label has one exceptional outgoing edge and a
strictly intermediate density by the named fixed-target results. It obeys
the same high-height estimates. The positive flux is therefore compatible
with these estimates, and a vanishing-flux proof must use additional exact
ordinary information. The trit and renewal inputs are prior work; the
particular integrated identity and moving endpoints are the deduction here.

## Periodic expanding prefixes

Source `d49cdb03996`, `wild/PERIODIC_PREFIX_GAIN_TAX.md`.

The negative rational anchor of an expanding word has denominator prime to
six. Cutting a competing inverse path at the available ternary precision
transfers its legality to this anchor. A first different incoming edge leaves
the anchor's cycle; forward determinism prevents a return in reverse.
Reciprocal packing of the reflected simple path bounds its gain by a constant
over its terminal absolute value. Every bounded terminal state has only one
first-entry history, so the gain at a growing odd-grade cut tends to zero.
The remaining odd steps can each multiply the gain by at most 3/2. This
gives the stated linear odd-step tax and diverging excess.

This argument was reconstructed as a necessary resource bound for a first
improvement. It is not an ordinary covering theorem and does not prove that
an improvement exists. The signed-anchor method and pure-rise precedents
are credited in the note.

## Harmonic finite parts and the failed stronger inequality

Source `764da22`, `analysis/TWISTED_HARMONIC_MARTINGALE.md`.

The finite harmonic formula follows by grouping the odd classes and
cancelling their common divergent term. Averaging a ternary unit over its
three next digits gives a martingale from depth one; its mean is log(3)/4.
The finite harmonic kernel has O(j) total absolute weight. Tao's named
fine-scale mixing estimate and the uniform Lq bounds below two therefore
give summable, arbitrarily rapid polynomial Lp increment bounds after
interpolation. This proves convergence for Haar-almost every multiplier,
not for every ordinary multiplier.

The complementary lower floor uses the nonnegative lower semicontinuous
stationary envelope. Its fixed-conductor lower approximants have integral
approaching one. For positive ordinary multipliers, a divisor subfamily
retains a share of the untwisted escape coefficient; for negative ordinary
multipliers the actual all-odd word gives exponential spikes. Continuity at
each finite conductor then supplies the stated Baire conclusion. These
checks do not identify the value at multiplier one.

Weaver Paper176 already proves the untwisted escape coefficient, the exact
finite-part telescope, and full-depth total variation convergence of the
toll measures. Those were independently reconstructed during this pass and
are retained as **prior inputs**, not new discoveries.

The coordinator tested the possible stronger closing inequality
`I_j >= log(4/3)/2` for every j and obtained an exact counterexample at j=13.
`analysis/check_toll_comparison.py` uses directed fixed-point integer upper
bounds, proves every uint64 operation stays in range, includes the infinite
halving remainder and harmonic tail, and compares the resulting rational
upper bound with three positive terms of the atanh(1/7) series. Its exact
upper bound is about 0.1431871241, below the lower bound 0.1438408599 for
delta. This rejects monotonicity; it does not reject a sublinear finite-part
upper bound. The normal and optimized runs have identical output.

## Priority and verification

The boundary zero-one criterion in checkpoint 3 is already Paper212 and
PR217, including its harmonic and even-edge forms. The mathematical note,
checkpoint review, and README now say so explicitly. W2's translated signed
transport is likewise explicitly related to PR215. The new notes retain
precise source pins and the distinction between deduction and imported input.

No Lean theorem is newly compiled in this checkpoint. Outside Lean claims
remain outsider-reported; the arguments above are written mathematics. The
exact finite control is a rational inequality at one specified depth.
Complete-checkout validation concerns repository structure and frozen
records, not a certification of the infinite analytic statements.
