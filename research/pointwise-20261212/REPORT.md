# What this branch establishes and what remains open

**OPEN.** For positive integers use $T(x)=(3^{x\bmod 2}x+(x\bmod2))/2$.
A counterexample would either enter a positive cycle other than
$1\leftrightarrow2$, or visit every state at most once and tend to
infinity. This packet treats those two possibilities separately.
Both possibilities remain open.

## A test for both kinds of failure

[Polynomial tests and additive patterns](grid/COMPONENT_SUMS.md)
gives the following proposed implication. Fix any positive integer
that never reaches one. Call two starting values equivalent if their
forward orbits meet. Then **every sufficiently large integer** is
a sum of three distinct members of that one equivalence class.
More precisely, if its density is d, the number of ordered triples
with sum N is $d^3N^2/2+o(N^2)$, with $d>0$.

The proposed proof establishes cancellation against all polynomial
phases of each fixed degree for a centered invariant function.
It uses the density of record cones in PR 231 and the new Fourier
estimates for preimages. No forbidden triple pattern is known here.
Agreement between the outcomes of nearby starts constrains only
a small part of the count.

[The return series](periods/RETURN_SERIES.md) gives a second test
using finite comparisons. At time n it checks for a first repeat
by then and for a return between times n and $2n$. Its scaled
limit at frequency one is the exact Dirichlet series of failures.
At other frequencies it detects additional cycles. The proposed
joint limit at the typical descent scale equals $1-d_1/2$, where
$d_1$ is the density of the usual basin. Its value would have to
be $1/2$ for Collatz. The lower bound alone is automatic.

## Start with a fixed input

Allow unrestricted choices of $F_0(y)=y/2$ or
$F_1(y)=(3y+1)/2$, starting from one fixed integer x.
Count all distinct values in $[1,4)$ of exact denominator $2^k$
that can be reached by any finite sequence of choices. Call this
count $N_k(x)$, and put $d_k=N_k(x)/2^k$.
It is a normalized count, so the interval length matters.

The first choice that disagrees with the actual parity produces a
half-integer. The denominator then doubles forever. Thus all counted
words consist of a genuine orbit prefix followed by exactly k steps
starting with a disagreement. This is why the count tests an
individual orbit even though the choices are unrestricted.

| Ordinary T-orbit of x | Proposed behavior | Where to check |
|---|---|---|
| Bounded, including any other cycle | $\sqrt{k}\,d_k\to c>0$, with the same c for all such x | [Upper bound](grid/DYNAMICS_REACH.md) and [common output sets](grid/DYADIC_CORES.md) |
| Escapes | For every $\epsilon>0$, $d_k\gg_\epsilon k^{-1/4-\epsilon}$ for every sufficiently large k | [Every scale](grid/DYADIC_DENSITY.md) |
| Escapes | $d_k\gg_\epsilon K^{-\epsilon}$ throughout a block of order $\sqrt{K\log K}$ consecutive k in every late $[K/2,K]$ | [Whole windows](grid/DYNAMICS_WINDOWS.md) |

These are written arguments. For a shorter route to a weaker
separation see [the first estimate](grid/DYNAMICS_REACH.md) and
[the power improvement](grid/BRIDGES.md). The strongest version uses
[arithmetic packing](capacity/TILE_BUDGET.md),
[conditional estimates](grid/HORIZONTAL_TESTS.md) and
[the coupled diffusion](grid/SILENT_INTERVALS.md). Review in
particular the localization of exceptional intervals and the
passage from exact ties to absorption in the limit.

**What would suffice for escape.** Even $d_k=O_x(k^{-1/3})$
on an unbounded subsequence for each fixed x would suffice under
the every-scale estimate. No such upper bound is established.
[Typical moving starts](grid/SEGMENT_GRID.md) can give positive
coverage using only the first $\lceil\sqrt{k}\rceil$ true states.
An argument that treats the state at the crossing as an arbitrary
integer in the same range loses essential information.
[An angular Fourier estimate](grid/SPECTRAL_GRID.md) gives a
positive fraction on any true segment of at least
$\exp(k^{2/3}(\log k)^{1/3})$ dates confined to
$\log_2 v=(1-\tfrac12\log_2 3)k+O(\sqrt k)$.

[The four-term estimate](grid/FIBRE_SUMS.md) concerns preimages
of one specified positive integer $Y\ge3$ prime to three. It
proposes that every integer is a difference $a-b+c-d$ with
$a,b,c,d$ all reaching Y at one common time and with one common
odd count. This would apply inside any escaping component too.
Four different incoming paths need not control one forward path.

## Why a positive solution of the operator equation is insufficient

The [weighted operator argument](grid/TILT.md) proposes a sharp
threshold. For example, at exponent 3/2 there is a strictly positive
density fixed by the adjoint action in every strong $L^p$ below
4 simultaneously. At 4 only the zero density is fixed in the strong space.
The example has [two-sided tails](grid/DYNAMICS_WEAK.md) of
order $z^{-4}$, attaining weak $L^4$. Purely
atomic fixed measures also exist through almost every 3-adic point.
[The boundary representation](grid/DYNAMICS_BOUNDARY.md)
classifies the weak endpoint solutions and gives two-sided
tail estimates for every nonzero one.
[The full eigenvalue range](grid/POSITIVE_SPECTRUM.md) gives
a second endpoint for sufficiently large tilts. At the smallest
positive eigenvalue with a positive integrable density, even a
bounded positive density exists. The construction uses a
[finite estimate](grid/CriticalSum.lean) uniform in the stopping
horizon. Exclusion below this endpoint uses PR 231.

[The pointwise formula](grid/DYNAMICS_TRACE.md) defines one
such family on every positive dyadic. At real $1<s<2$ it gives
$\limsup_{y\to\infty} h_s(y)/y^{2-s}=M^{2-s}$ along ordinary
integers, where $M=\sup_{x\ge1}U(x)/x$ and $U(x)$ multiplies
$3v/(3v+1)$ over all odd departures v from x. Proving that this
upper envelope vanishes would rule out escape.

[Approach from above](grid/DYADIC_LIFT.md) constructs a different
family of finite positive eigenmeasures at eigenvalue
$e^\epsilon$ for small $\epsilon>0$. They are concentrated on
positive dyadic rationals and give positive mass to **every**
positive integer. Multiplying by $\epsilon$ makes all the mass
outside the positive odd integers vanish in the limit. The
remaining mass stays bounded away from zero exactly if an ordinary
orbit escapes. Each fixed contributing ray has zero scaled limit.
The unanswered question is whether one can pass this vanishing
through the infinite sum over rays.

## How often can an iterate have extra fixed points?

[Cycle lengths](periods/CYCLE_LENGTHS.md) proposes that for every
N, fewer than $N/20\,000\,000$ of the integers $1\le n\le N$
can satisfy $T^n(x)=x$ for some positive $x>2$. This counts
**iteration numbers**. The bound uses the external verification
through $2^{71}-1$ and the joint charge computation below.
The argument groups cycles by their reduced ratio of odd steps to
total steps. One divisibility test covers each group. The sum of
the reciprocals of these reduced denominators is below the stated
fraction.

A separate estimate bounds the number of distinct least periods at
most P by $O(P^{0.49168})$. This uses the proposed occupation bound
and an external lower bound for linear forms in two logarithms.
The [Lean proof](periods/CycleLengths.lean) covers the finite
packing alternative and numerical inequalities. The conclusions
about cycles use written arguments. A single very long cycle
is consistent with both estimates.

## Results with a finite check

* [Biased inputs](grid/DYNAMICS_SLOPE.md) gives exponential
  concentration for the odd count after an affine change of a
  random input with independent parity bits of bias $3/4$.
  [DynamicsSlope.lean](grid/DynamicsSlope.lean) checks all 256
  drift inequalities. A particular input might be exceptional.
* [Products](products/PRODUCTS.md) gives an explicit lower bound
  on every allowed nonzero integer linear combination of normalized
  logarithms. [OrbitProducts.gap](products/OrbitProducts.lean)
  starts from the actual shortcut equations and verifies the
  inequality in Lean. Dates must have different positive cumulative
  odd counts and the coefficient budget depends on the floor.
* [Marked minima](marked/README.md) gives a Lean-checked,
  translated-interval count for a forward set on which T is injective.
  Each marked start must stay above itself until the specified visit.
* [Odd values counted once](charge/DELAY_CHARGES.md) proposes
  $\sum_{x>1,\ x\ {\rm odd}}1/x<0.741$ on any one trajectory,
  counting each value once. This uses a published finite delay
  calculation as a premise, plus separate local integer and rational
  computations. The corresponding joint logarithmic correction
  bound of $0.012724$ for additional cycles and one escaping ray
  per component uses a separate verification through $2^{71}-1$.
* [Fourfold runs](distances/CUT.md) gives at most two folded
  terminal labels per interval of length $2^{24}$ after at least
  5000 odd steps confined to $[S,4S)$ for sufficiently large S.
  The finite word test was run separately from Lean. Longer-run
  improvements have additional Diophantine hypotheses.

## Further restrictions on a hypothetical counterexample

| Result | Scope and limitations |
|---|---|
| [Interval occupation](occupation/DYNAMICS_TWOBLOCK.md) | Proposed $O(m^{0.9366})$ visits in any interval of m consecutive positive integers on a simple path, or by the union of all positive cycles. The Subspace Theorem makes the argument ineffective. |
| [Multiplicative rank](products/RANK.md) | Proposed $\gg_{\delta,\epsilon}(\log N)^2/\log\log N$ for the rank of a group whose $N^{1/2-\epsilon}$ cosets cover at least $\delta N$ odd states among N distinct consecutive states. This applies also to a complete cycle. The proof uses external sparsification. |
| [Digit fluctuations](rotation/DIGITS.md) and [simple paths](rotation/SIMPLE.md) | A proposed Brownian law for leading binary digits after choosing a row uniformly. It does not randomize the parity of a specified state. |
| [First disagreement](periods/RADIX.md) | After a short periodic pattern containing N odd steps breaks, its departure state requires $\gg(\log N)^2$ short periodic pieces in the low N base-six digits. An exactly periodic orbit need never break. |
| [Erasing parity intervals](sums/ERASURE_LOSS.md) | Under confinement to a fixed height ratio, at the critical observation length, the proposed average conditional entropy per erased bit goes to zero with the erased fraction. This is compatible with deterministic sequences. |

**What remains for cycles.** The gap
$p\log 2-m\log 3$ for a cycle of shortcut period p with m
odd departures must equal the sum of the actual logarithmic
corrections. The small upper bound on the sum allows small positive
gaps. The separation and rank bounds do not force a conflicting
lower bound.

## Recovery and verification

[The packet index](README.md#recovery) identifies seven proposed
proofs and the [marked-interval files](marked/README.md) found
outside the inspected PR 231 checkout, plus two further written
drafts from the work on PR 230. The written drafts are preserved for
review. Their claims play no role in the Lean product inequality.

[Replay instructions](README.md#checking-the-lean-portion) give
the Lean and Mathlib versions. The replay works in fresh temporary
import roots, builds every Lean file in this packet and checks
the printed axiom lists of selected results. It does not certify
Markdown proofs, imported papers, external computations or the
conjecture. Repository validation checks the checkout independently.
