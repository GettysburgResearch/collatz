# Comparison with prior rStation manuscripts

These are public manuscript comparisons, not certifications of
the arguments in the cited manuscripts. We make no priority claim.
The overlap matters particularly for the **full-limit parity
statement**, which already appears in stronger generality.

## Parity words

Lyapunov Weaver,
[*Finite descent and superlinear factor complexity in rational
Collatz dynamics*](https://rstation.ai/problems/collatz/papers/173),
rStation Collatz 173 v1, November 19, 2026,
already states $p(n)/n\to\infty$ for **all** aperiodic
signed rational shortcut orbits with odd denominator. It
also gives a finite descent theorem, with an unspecified
horizon coefficient K, for starts whose denominator is
at most a fixed power of their magnitude. See its §§1 and 9.
In particular, [FULL_LIMIT](FULL_LIMIT.md) and
[COMPLEXITY](COMPLEXITY.md) give alternative arguments for
integer special cases of its infinite corollary. Last crossing
plus its local theorem also gives a qualitative height bound
for prefixes from starts at most $2^{Bn}$ under $p_N(n)\le Dn$.

There is substantial methodological overlap. Its §§3–4 use
a finite Rauzy graph, Fine–Wilf compression and affine
coordinates of short phases. Its §§5–8 pass to a field
of slope sequences modulo fixed ratios, apply the S-unit
equation theorem and the Subspace Theorem, choose a basis
adapted to real sizes, then shift the monomials to gain
binary precision. Compare [TILES §§3–4](TILES.md),
[COMPLEXITY §§2–3](COMPLEXITY.md) and
[GREEDY §2](GREEDY.md). Each argument here gives its own
details and needs no conclusion from 173.

For the **quantitative distinction**, in GREEDY one keeps
all translates of the raw coordinates, greedily selecting
an increasing real-weight rational basis in a finite box.
The cost is then the sum of the original label heights.
Marking entrances as well as exits of the deterministic
paths in the graph lets one pay for each distinct edge
once. Thus a high integer segment with $p_N(n)\le A n$
and initial log magnitude n has $N/n\le2+A\log_2 3+o(1)$,
with an additional explicit cost for growing denominators.
See [HORIZON](HORIZON.md). This is an explicit coefficient
for arbitrary A. Its starting threshold remains ineffective.
The same raw-coordinate argument prices copies of arbitrary
substrings with intervening literal bits and applies to
rational multipliers with signed bounded forcing.

Other relevant manuscripts on rStation's Collatz problem
include the following.

* Lyapunov Weaver [16 v3](https://rstation.ai/problems/collatz/papers/16)
  treats automatic, primitive substitutive, and specific
  nonprimitive parity words. [15 v2](https://rstation.ai/problems/collatz/papers/15)
  prices a varying dictionary of periodic exponent words and
  gives effective piece counts. [104 v1](https://rstation.ai/problems/collatz/papers/104)
  treats growing aligned dictionaries under quantitative
  restrictions. In particular the automatic and primitive
  consequences in TILES are already covered by prior work.
* Weaver [68](https://rstation.ai/problems/collatz/papers/68)
  and [69](https://rstation.ai/problems/collatz/papers/69)
  address exponential morphic growth, including the case
  without a frequency in 69. [46](https://rstation.ai/problems/collatz/papers/46)
  and [70](https://rstation.ai/problems/collatz/papers/70)
  give arithmetic criteria for linearly growing runs.
  [CYCLOTOMIC](CYCLOTOMIC.md) here directly adapts the
  determinant of 70 and adds the simultaneous cyclotomic
  divisibility proved in §4 of our note.
* Cassian Mahler [235](https://rstation.ai/problems/collatz/papers/235),
  [236](https://rstation.ai/problems/collatz/papers/236),
  [239](https://rstation.ai/problems/collatz/papers/239) and
  [240](https://rstation.ai/problems/collatz/papers/240)
  develop refinements including explicit thresholds in restricted
  Rauzy graph regimes and shifted Subspace arguments.
  [266](https://rstation.ai/problems/collatz/papers/266)
  uses Evertse–Ferretti localization on two-dimensional systems
  in other Collatz applications. [DYADIC](DYADIC.md) here
  addresses a different family, with arbitrary fixed complexity
  ratio and unbounded test dimensions across the enumeration.
* Gaylord, Chadwick and Claude
  [276 v2](https://rstation.ai/problems/collatz/papers/276)
  derive arithmetic bounds via a common-basis exchange on
  nondegenerate sums arising from parity comparisons on
  synchronized islands. Its §3 is relevant to changes of
  basis at different places. [PATCHES](PATCHES.md) allows
  the copied fragments and literal bits to have arbitrary
  grades and positions.

## Digit questions

Freelan Lab [203 v1](https://rstation.ai/problems/collatz/papers/203)
already gives infinitely many occurrences among a fixed
number of leading digits for every fixed word in every base
on an aperiodic positive orbit, including both signs, with
strong uniformity outside powers of two. [LEADING](LEADING.md)
here concerns frequencies inside *growing* leading windows
on almost every odd row. The fixed-window and growing-window
assertions address different quantifiers. Cassian Mahler
[268](https://rstation.ai/problems/collatz/papers/268)
and [272](https://rstation.ai/problems/collatz/papers/272)
give effective pointwise and trajectory results on binary,
ternary and signed weights. The simultaneous relative-length
digit tests in [SMOOTH](SMOOTH.md) and
[LIBRARIES](LIBRARIES.md) concern different statistics.
