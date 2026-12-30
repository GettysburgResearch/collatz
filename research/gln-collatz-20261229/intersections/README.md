# Arithmetic intersections, gap alphabets and height restrictions

**Exploration, 29 December 2026.** No resolution of Collatz is claimed. The counting arguments below are proposed written proofs, with external dependencies identified individually. Their finite checks do not validate the asymptotic arguments. No announced theorem of constantterm/gln is assumed.

[SourceMap](SourceMap.md) is the reading guide to the pinned Lean sources. It distinguishes three constructions involving shtukas, tracks local independence and global rank through the Bézout argument, and lists several analogies that fail without additional hypotheses. The closest uses in the present work are tracking which independent conditions survive on a restricted lattice, and obtaining lower information bounds after conditioning on other measurements.

## Main quantitative results

Use $2^{g_i}x_{i+1}=3x_i+1$ on positive odd integers. A subpower strip has all states in $[M,M^{1+o(1)}]$ with $M\to\infty$. An exponent $a$ for $k$ distinct successive states means $\limsup \log k/\log M\le a$, unless a stricter version is specified in the note. The ordinary shortcut is $T(2x)=x$, $T(2x+1)=3x+2$.

| Note | Scope and conclusion |
|---|---|
| [TwoGaps](TwoGaps.md) | In a subpower strip, exponent below $0.495$ if at most $1/10000+o(1)$ of the odd gaps are outside any chosen pair. Below $0.485$ for a vanishing fraction. The pair may also switch between $\{1,2\}$ and $\{1,3\}$ on a sublinear number of runs. |
| [Lattice](Lattice.md) | Elementary parity bound on arbitrary convex lattice sections. With the separated-date estimate, any one affine congruence of effective modulus at least $M^{1/2-o(1)}$ holds on fewer than $M^{0.475}$ dates in the subpower strip at a permitted lag. Same exponent for prescribed exact algebraic curves of bounded degree, with $1/3+o(1)$ for curves without a linear factor. |
| [Determinants](Determinants.md) | A real lattice reduction at $m$ separated dates. A determinant of $m$ independent rows costs one full state exponent in real size. Its maximum atom after addition of many copies attains the matching upper bound up to arbitrarily small losses. |
| [Calendar](Calendar.md) | For fixed-ratio runs satisfying the stated frequency hypotheses, exponent $0.498$ at ratio $45/8$ and $0.4998$ at $141/25$. |
| [Excursions](Excursions.md) | For odd states at least $M$ with no maximum-height assumption, exponent $0.499999$ if at most $69/10^6+o(1)$ are above $(45/8)M$, or at most $67/10^7+o(1)$ above $(141/25)M$. |
| [Pressure](Pressure.md) | Exponent $0.906$ for long balanced families of starts in any translated interval. |
| [Coherent](Coherent.md) | In an arbitrary interval of length $m$, at most $O(m^{0.805})$ odd units win on all subpaths of length at most 13 through the stated test horizon. This concerns the coherent alternative in [Peak](../winners/Peak.md). |

The threshold of $1/2$ is relevant to primitive cycles only **with** the irrationality exponent input for $\log_2 3$ discussed in [PR 264, Cubes §5](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md). It has not been independently verified here. The arithmetic counts using the finite-place Subspace Theorem do not use that additional input. No argument forces a hypothetical cycle or escape to meet one of the restricted hypotheses.

## Information and rank results

* [SmallDoubling](SmallDoubling.md) gives a finite entropy inequality under parity bias and examples attaining the small-doubling threshold on one interval. They are sets of launches with prescribed finite behavior.
* [Products](Products.md) and [OddProducts](OddProducts.md) give conditional entropy bounds on low binary digits after multiplication, including conditioning on the date, cumulative clock and real log of a product. The odd-state version specifies its extra hypotheses.
* [TritSupply](TritSupply.md) proves a stationary bounded-variation identity for successive ternary entropy increments and gives a simultaneous two-prime result. [IndependentRows](IndependentRows.md) gives a differential rank argument conditioning additionally on lower exact moments.
* [Reflections](Reflections.md) gives a finite crossed-product decoder at both primes for every fixed reflected clock. [AnyModulus](AnyModulus.md) gives an elementary estimate for common factors of the endpoint moduli. The separated common-modulus version is strengthened in [Lattice §3](Lattice.md).
* [EscapePotentials](EscapePotentials.md) gives the obstruction to one negative-center test and a proposed continuation criterion. [Further attempts](Further.md) records additional approaches and where they lost the necessary estimates.

## Replay

From this directory the fast checks, using the included integer tables, are

```sh
set -e
for test in small_doubling products_checks determinant_checks lattice_checks \
    verify_pressure verify_calendar verify_excursions verify_two_gaps verify_greedy verify_controls
do
    python3 -B "$test.py"
done
```

The table-generation commands are in [Pressure §2](Pressure.md), [Calendar §4](Calendar.md), [TwoGaps §5](TwoGaps.md), and [Coherent §3](Coherent.md). Use assertions, Python 3.10+, C++17 with unsigned 128-bit support, and GMP for Pressure. Excursions reuses the calendar table. The numerical bounds use rational outward intervals from [verify_pressure.py](verify_pressure.py). The small examples in [products_checks.py](products_checks.py) include floating-point entropy diagnostics. [determinant_checks.py](determinant_checks.py) and [lattice_checks.py](lattice_checks.py) are exact finite tests of selected algebraic steps.
