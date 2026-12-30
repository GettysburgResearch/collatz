# Independent review and further work

**Open.** No proof or counterexample to ordinary Collatz is
claimed here. The new arguments are **PROPOSED**. A source-qualified
result depends on the cited estimates, with their own dependencies.
The four review files below have separate, narrow verdicts.
Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ and count odd
departures, with a shortened odd update costing one shortcut.
The ordinary cycle is $1,2$. A letter C followed by digits in
this directory names a formula here only.

## Start here

* **Binary normality.** [Normal, C109–115](Normal.md)
  proves that almost every sample of an ergodic T-invariant
  binary law with positive entropy is normal in base two.
  In fact its spatial digit patterns and parity patterns at
  the same positions have product frequencies.
  [Moving, C116–120](Moving.md) gives a finite-trajectory
  version under an ergodic limit, with a possible entropy
  loss. Neither result rules out any ordinary trajectory
  by itself.
* **Explicit arithmetic.** [Gap, C78–80](Gap.md) proves
  $U=\prod_{v\ {\rm odd}}3v/(3v+1)>.750988448$ through
  every simple path avoiding 1, including through first arrival
  at 1 from above. Thus the log correction is below $.2864$,
  strictly below $\log(4/3)$. This supplies the separation
  used in PR 237 Ceiling with a slightly narrower gap and
  with its own finite checks in place of the external delay
  assumption. The check over all units below
  $3645\cdot2^{35}$ is the most expensive part.
* **Detecting cycles and escape separately.**
  [Central, C81–86](Central.md) counts odd $x$ in
  $((4/3)^n,2(4/3)^n]$ for which the $2n$-step grade is n
  and the endpoint is odd. The count divided by
  $\binom{2n}n/(2\cdot3^n)$ tends to zero if there are no
  nonstandard cycles, to a finite positive number if the
  number of such cycles is positive and finite, and to
  infinity if there are infinitely many.
  The central band by itself does not detect escapes.
  The companion harmonic statistic in §5 does. Its needed
  lower bound remains open. These results are source-qualified.
* **Multiplicity and sparse perturbations.**
  [Tilt, C94–98](Tilt.md) bounds every fixed moment of
  the number of arrivals at one ordinary peak, summed over
  targets and including all dates through one binary length.
  It uses an elementary biased two-arm argument. In
  [Edits, C99](Edits.md) this removes the logarithmic loss
  on a sharp range. For $O(Y^{1-\delta})$ possible edits
  through Y, the unbounded-time count through X of encounters
  before going below M, including failure to land, is
  $O(X M^{-\min(.09109,\delta/(2-\delta))})$.
  The unbounded-time argument uses PR 266 Beyond and Sixteen,
  and the fixed-cone estimate through PR 246 Floor.
* **The origin of a macroscopic signal.**
  [Flattening, C101–102](Flattening.md) proves that every
  nontrivial normalized Fourier coefficient of the exterior
  array tends to zero, uniformly, for any ergodic binary
  law of positive entropy. [Circle, C103–108](Circle.md)
  identifies a simultaneous doubling and tripling invariant
  factor at individual levels. Its atom at zero includes
  all the cycle mass. We do not know that an actual escaping
  law must have positive entropy.

## Further routes

| Goal | Files and scope |
|---|---|
| Control a moving binary cutoff | [Motion, C1–5](Motion.md) gives an exact loss formula and strengthens the lower constants. No matching signed upper is proved. |
| Test first arrivals with both clocks fixed | [Clock, C6–13](Clock.md) gives a local limit law in the quotient by a full cycle and keeps growing launch moduli. |
| Invert all exterior stages at one level | [Inverse, C14–18](Inverse.md) reduces the leading quadratic exponent to $1/4$. [Tail, C19–23](Tail.md) uses entropy to keep the observable above $2^{-.16l^2}$ at positive density of levels. |
| Keep one more trit condition | [Trim, C24–29](Trim.md) reduces an exponential set of words to logarithmic size. A single positive contribution forces growing squared Fourier mass. |
| Recover signed invariant inputs | [Stability, C30–37](Stability.md), [Folding, C38–47](Folding.md) and [Stages, C48–50](Stages.md) give finite-precision bounds through any fixed number of stages. Folding includes a periodic obstruction to fixed additive precision overhead. |
| Replay intermediate correction thresholds | [Packing, C51–56](Packing.md) gives a drifting one-variable comparison. [Threshold, C57–59](Threshold.md) yields $U>.52$ and [Third, C60–64](Third.md) yields $U>.6676$, enough for the central one-octave criterion. [Adaptive, C75–77](Adaptive.md) uses six trits for the stronger high estimate needed by Gap. |
| Bound the nonstandard spectrum | [Slopes, C65–69](Slopes.md) uses summable log periods and integer determinants. Gap improves its budget to $.060426$. |
| Read the real stationary density on a dyadic grid | [Dyadic, C70–74](Dyadic.md) gives a simultaneous estimate on a single Haar tape. |
| Compare all heights and component masses | [Landing, C87–89](Landing.md) gives a first-landing upper in terms of relative size and a pointwise lower on each unit. [Components, C90–93](Components.md) gives empirical domination, tails and finite entropy. |
| Mark distinct high entries | [Excursions, C100](Excursions.md) gives independence in total variation between component and the entire collection of entering words for a small power range. |
| Other ideas and pitfalls | [Routes](Routes.md) keeps the all-numerator refinement, finite probes, a sign counterexample, equal-output differencing, integer controllability and the limits of periodic filters. |

## Narrow reviews

Each note states the full PR head, paths and exact scope.
They do not certify the new claims above or later versions
of a reviewed file.

* [REVIEW](REVIEW.md) covers Binary, Path, Persistent and Split.
* [QuarterReview](QuarterReview.md) covers the quarters experiment.
* [BandReview](BandReview.md) covers Band and Angular.
* [HalvingReview](HalvingReview.md) covers Halving, Discrepancy
  and Annulus.

## Replays

From this directory, Python 3.10+ with assertions enabled,
using only the standard library, runs the bounded checks.

```sh
set -e
for file in check_*.py
do
  python3 -B "$file"
done
python3 -B probe.py
```

The last file is optional empirical work for Routes.
The fifteen `check_*.py` programs include integer and
rational certificates, tests of identities on bounded
data and finite examples. [FoldingTable.txt](FoldingTable.txt)
is input to `check_folding.py`. None of the scripts verifies
an asymptotic inference.

For the separate finite floors and Gap use a GCC-compatible
compiler with unsigned 128-bit arithmetic and OpenMP.

```sh
c++ -std=c++17 -O3 ../counts/floor.cpp -o /tmp/critique-floor
/tmp/critique-floor
c++ -std=c++17 -O3 half.cpp -o /tmp/critique-half
/tmp/critique-half
c++ -std=c++17 -O3 adaptive.cpp -o /tmp/critique-adaptive
/tmp/critique-adaptive
c++ -std=c++17 -O3 -fopenmp descent.cpp -o /tmp/critique-descent
OMP_NUM_THREADS=4 /tmp/critique-descent
```

The first replay is for the earlier motion and packing
applications. Gap directly uses the last three runs and
`check_gap.py`. Compare the **reported bounds** to
[Third §2](Third.md), [Adaptive §§3–4](Adaptive.md) and
[Gap §4](Gap.md). In particular the halving run must
establish at most 31 blocks. The last run checked
376,958,290,115 remaining launches by blocks after
the residue deletions. Its scope is a finite interval.
The all-height statement requires the separate analytic
and integer arguments in those notes.
