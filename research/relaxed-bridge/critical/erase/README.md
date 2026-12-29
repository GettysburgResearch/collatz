# Ordinary Collatz tests and their limitations

**Explore · PROPOSED.** No proof of convergence for all positive
integers is claimed. Throughout, a shortcut sends $2x$ to $x$
and $2x+1$ to $3x+2$. The papers identify their inputs and
link to pinned sources. Results relying on prior proposed work
inherit its review obligations.

## Testing exceptionally late launches

* [Centering](Centering.md) compares the [parity sum](../Parity.md),
  the cumulative probability of exceeding five shortcuts per
  input bit and a centered mean of capped first visits. It
  obtains a common second term for a family of smooth caps.
  The proof uses [Spikes](Spikes.md) and the strict record
  estimates of PR 251.
* [Spikes](Spikes.md) uses PR 251 Flux and Octaves and the
  ordinary Gaussian law in Routes. A late window on an octave
  tests individual time bounds and moment convergence along
  hits. [Excess](Excess.md) isolates the entire possible
  excess in [Exceptional](../Exceptional.md) as a finite
  union of late intervals, using [Envelope](../Envelope.md).
  Its deterministic approximation takes subexponential time.
* [Branching](Branching.md) estimates the incoming mass of
  strict records by a randomized algorithm with polynomial
  bit cost, including uniform control at very large endpoints.
  It uses the bounds of PR 251 Flux. Centering also gives a
  deterministic subexponential approximation to its mean.

## Structured positive starts

* [Routes](Routes.md) detects three distinct linear first-visit
  times with positive mass on the same progression via signed
  auxiliary cycles. It uses the separated path, arrival and
  angular estimates specified there.
* [Copies](Copies.md) adds Ties from PR 250. On starts
  $(2^m+1)Z$ it tests for **any** failure by a window of
  successful visits in successive limits. [Heights](Heights.md)
  uses this and [Mean](../Mean.md) to separate cycles and
  escapes. The missing step is to show zero late mass.
* [Prefixes](Prefixes.md) and [PrefixClocks](PrefixClocks.md)
  give empirical laws along the nested binary prefixes of
  almost every real, using PR 248 Renewal and Angular, and
  Routes for the clock law. They allow exceptional reals.

## Prescribing residues and ordinary meeting times

* [Linear](Linear.md) gives ordinary first visits at every
  sufficiently large prescribed date in each class modulo
  $M$, with a threshold and odd count $O(\log(2M))$ for
  positive odd targets prime to three. It uses the elementary
  [NearLinear](NearLinear.md) construction and a lower bound
  from Baker's theorem. The earlier route through
  [Oversampling](Oversampling.md) and [Placement](Placement.md)
  uses the [Blocks](../../exceptions/Blocks.md) estimates.
  These theorems select a launch in a class.
* [Signed](Signed.md) and [Tables](Tables.md) give elementary
  obstructions to universal descent by finite families of
  affine tuples, even with arbitrary inverse search. They
  build on [Kraft](../../eliminate/Kraft.md) and
  [AllClocks](../../eliminate/AllClocks.md). Descent restricted
  to actual failures is still open.

## Finite checks

From this directory run Python with assertions enabled.

| Command | Scope |
|---|---|
| `python3 -B check_near.py` | Fixed blocks and ternary arithmetic |
| `python3 -B check_linear.py` | Variable block lengths and frequency paths |
| `python3 -B check_routes.py` | Signed cycles and positive launches |
| `python3 -B check_spikes.py` | Last strict records, late visits and repeated blocks |
| `python3 -B check_excess.py` | Exact overlap of early and late intervals |
| `python3 -B check_branching.py` | Strict inverse trees and direct grade intervals |

The checks are arithmetic examples. None verifies an asymptotic
estimate by finite computation.
