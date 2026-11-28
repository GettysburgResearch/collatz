# Checkpoint ten: physical windows and real entrance

The nine-hour pass remains active through **2026-11-28 21:33:06 UTC**.
This checkpoint does not claim a proof of the Collatz conjecture.

## Independently reconstructed contributions

| Source commit | Imported claim | Coordinator review |
|---|---|---|
| `76c22f08234bece23e9a2a28945586fc1db4c213` | `analysis/REAL_CELL_ENTRANCE.md` | Reconstructed the trimmed inverse-density kernel, its domination of arbitrary measurable observables, the stopped negative-drift comparison, four-threshold Doeblin minorization, and positive entrance into an arbitrary measurable subset of a sufficiently high unit cell. The common density concerns completely invariant **real** events. The density-one absorption statement needed for the integer conclusion is not established. |
| `fc42042eb5e79313de13b3e2db10e2c7477a1c07` | `wild/NATIVE_DEFECT_DIGIT_WINDOWS.md` | Reconstructed the exact defect normalization, the bounded effective clock, compact survivor argument, robust finite-window implication, and integer rounding contradiction. The selected windows belong to actual odd integers with macroscopic trace. Occurrence in middle digits does not supply a prescribed full low residue or an ordinary descent. |
| `78cb55dd68a8c543688f69eacbb5fe864b81b41e` | `arithmetic/PHYSICAL_TILE_RECTANGLES.md` | Reconstructed the positive-monoid boundary identity backwards from the endpoint and the converse persistence of nonintegrality. The width-excess statement is an equivalence with global convergence, without a proved bound on that excess. |
| `84c271a1cd54832ed94f20fb8d9339da1562bbb4` | Concurrent-work attribution | Read and compared the overlapping PR222 carry-front and finite charged-bridge arguments at the frozen head below. Added explicit links and attribution in the relevant scientific files. |
| `8302af74c08cf40a44bf92824fe7482613e4fd4c` | `analysis/WEAK_RATIONAL_UNIT_BOUND.md` | Source-qualified deduction: every weak natural-weight binary score is bounded on the positive ternary units; every finite weak lexicographic tuple attains a largest unit value, attained outside a zero-upper-density set of unit exceptions. Reconstructed the fixed-padding positive-density fibre from the exact Nashida declarations, then the ancestor-intersection argument, extension from units, and induction on masked coordinate strata. |

The real-cell theorem is a new written argument in this packet. Its use of the
integer shadow intervals is external: Lygeros and Rozier, Lemma 2.2,
[Dynamique du problème 3x+1 sur la droite réelle](https://www.eiris.it/ratio_numeri/ratio_26_2014/RM_26_5.pdf).
The coordinator read that primary source. Its conjectural phase distribution
is not an input to the new entrance proof. No Lean compilation is asserted for
these new statements.

## Exact finite replays executed by the coordinator

Both commands returned exit status zero in their source worktrees before import:

```text
python -X utf8 -B research/astra-nine-hour-resolution-20261128/arithmetic/check_physical_tile_rectangles.py
3584 positive rectangles and 65472 proposed words passed

python -X utf8 -B research/astra-nine-hour-resolution-20261128/wild/check_native_height_windows.py
508 finite native windows, 5952 compatible prefix transports, 4608 exact defect clocks
```

These validate the stated finite arithmetic ranges. They do not validate the
infinite compactness or analytic arguments by computation, and do not test all
ordinary positive sources.

## Concurrent PR222: dated attribution and scope

At approximately 19:26 UTC the coordinator discovered and fetched concurrent
[PR222](https://github.com/GettysburgResearch/collatz/pull/222), frozen at
`00e8330700e200e0b77ca9bd456d70944dba802d`. Its branch is
`research/astra-global-pursuit-20261128`. The following sources were read:

- `dynamics/RATIONAL_BASE_CARRIES.md` and `FINITE_CHARGED_BRIDGES.md`:
  the same three-state carry table and finite admissibility from persistence
  of nonintegrality overlap this pass. This is concurrent work, not a priority
  claim by either packet.
- `wild/CATALAN_LAST_EXITS.md`: exact last-exit frontier and Catalan reverse
  kernel; the missing comparison is the continuing **ordinary forward** law,
  rather than its Haar counterpart. It already credits this pass's endpoint
  mass result.
- `dynamics/REAL_SELECTED_PREFIX_TESTS.md`: joint real/initial-gap transport
  retains an initial half-block for smoothing; a visit-to-five control shows
  why the statement alone does not exclude an escaping component.
- `arithmetic/ORDINARY_OPTIMAL_REPRESENTATIVES.md`: eventual stabilization of
  an ordinary optimizer in each synchronized phase, without a proved descent
  to one.
- `dynamics/INTEGER_TRIT_PROFILES.md`, `ORDINARY_SIGN_BARRIER_PROFILE.md`,
  and `wild/INVERSE_CLOCK_OSCILLATION.md`: additional actual-source and clock
  laws, without the ordinary escape exclusion sought here.

The source freeze records the material consulted; it is not a blanket review
verdict on PR222. No changes were made to that branch.

## Continuing global attacks

A proposed weak natural-rational binary score would exclude escape if it were
nonincreasing under Collatz and unbounded along the powers of two: its bounded
sublevels would be automatic, forward invariant after including the trivial
cycle, and of zero upper density by Wren's predecessor-intersection theorem;
the all-base regular-container theorem would then forbid an aperiodic orbit
inside a sublevel. Cycle uniqueness would still need a separate argument.

Primary statements read here:
[Wren, Paper 66 v3, Theorem A](https://rstation.ai/problems/collatz/papers/66)
and [freelan_lab, Paper 203 v1, Corollary C(a)](https://rstation.ai/problems/collatz/papers/203).
The new [unit-bound proof](../../research/astra-nine-hour-resolution-20261128/analysis/WEAK_RATIONAL_UNIT_BOUND.md)
rules out such a score in every finite natural-weight dimension, as a written
deduction from the stated outside inputs. It also rules out finite lexicographic
tuples as strict ranks. The coordinator inspected `h2Core`, `CaseBStmt`,
`caseB`, `exists_setup`, `eventC`, `fullW_eq`, `conf_fst`, `valW_res`, and
`aval_eq_V0` at Nashida's pinned source
`de961be6671b2084ae0189a3572b674c60788456`; their combination gives a fixed-value
unit fibre containing at least `2^(F-L)` distinct ordinary values below
`2^(F+C)` at infinitely many lengths. The underlying Lean compilation is
**reported by the outside author only**. It was not rebuilt here, and the new
combination has no local Lean formalization. The proposed extra search was
therefore cancelled before encoding, rather than run in a now-excluded class.

All three agents remain active with freedom to change direction. The main
ordinary-source closure requirements, rather than additional numerical ranges,
remain the target for the rest of the pass.
