# Checkpoint twelve: simultaneous interfaces and ordinary rational companions

The pass remains active through **2026-11-28 21:33:06 UTC**. None of the
statements in this checkpoint supplies a complete Collatz proof. They are
written mathematical deductions with the dependencies and finite checks below.

## Finite-variation interfaces on the full 6-solenoid

Source `48c538e` supplies `wild/ORDINARY_SOLENOID_INTERFACES.md` and its
exact checker. The coordinator reconstructed its classification, including
the following points where the scope matters:

* The variation hypothesis applies to every fixed ternary grade and every
  compact real interval under all sufficiently fine dyadic refinements. It
  is not inferred from sparse boundaries of the original invariant label.
* The resulting functions on dense rational grids have a common piecewise
  constant background. Legal odd predecessors rule out an isolated
  exception at a ternary unit. This is needed at both ends of the crossing
  argument; exceptions at different grades need not have a common bound.
* Only the classical circle version of Furstenberg's theorem is imported.
  The note proves the required tail-density statement on the 6-solenoid
  by its inverse-limit coordinates. If its tail limit were finite, the
  expanding real multipliers `2`, `3/2`, and `4/3` force the three small
  lifted coordinates to vanish, proving that the original point is torsion.
* For nonintegral torsion, the least positive residue in the relevant
  multiplicative coset is prime to six and less than one third of the
  modulus. It therefore gives a genuine odd, ternary-unit crossing of the
  cut. Every genuine jump is consequently at the same ordinary signed
  origin. The remaining possible isolated exception has binary coordinate
  zero and nonunit ternary coordinate.

The global consequence is also reconstructed: if a positive invariant
Boolean label has both colors of positive lower density, the number of its
adjacent boundaries in fixed-length intervals at infinity cannot have one
finite bound independent of the interval length. Under a putative bound,
the classification leaves single boundaries or adjacent doublets. Singles
must eventually be `0` or `-1` modulo every power of six, but their forced
dyadic children retain a fixed finite ternary valuation. This is impossible.
The remaining separated doublets make one color have density zero.

Positive lower density of each occupied ordinary color is an outside
input: [Wren, Paper 10/v3, Theorem 1](https://rstation.ai/problems/collatz/papers/10/v3).
That paper explicitly relies on the averaged joint Syracuse mixing theorem
of Papers 5 and 6. The classification itself does not require that input;
its consequence is stated first under the two positive-density hypotheses.
The coordinator read the primary theorem and its dependency statement, and
also checked the group interpretation against
[Kohl, §2](https://stefan-kohl.github.io/articles/collatzgroups.pdf).

The coordinator independently ran the exact checker:

```text
38182 nonintegral rational residues, 972 exact signed unit-parent checks
```

These are controls for the rational crossing and parent formulas. They do
not prove the infinite classification. Unbounded cluster counts may still
have zero upper Banach density, so the result does not yet contradict the
known sparse-boundary estimates.

## Complementary parity with growing rational denominators

Sources `b0fba5a677562f5cc58021dc1d4db415f8a53610` and
`c8a6903cf6d14cdd6c8029ced866db6a52adf313` supply
`arithmetic/COMPLEMENTARY_RATIONAL_HEIGHT.md` and its checker.
The coordinator reconstructed the denominator-clearing argument, the signed
integer product, and the filtered complementary trajectory at strict records
of the corrected homogeneous height.

For a positive source, membership of its complementary autoconjugate in
`Z[1/3]` is equivalent to reaching the standard cycle. The reduced power of
three in that rational then counts exactly the original even departures
before its first visit to `{1,2}`. A fixed signed rational companion has an
explicit finite deadline for avoiding the standard basin. At an escaping
strict height record, even allowing its denominator exponent to grow as far
as the observed even count forces its real magnitude to grow at least as
`(4/3)^t/(4 H_0)`. The positive companion has the stronger factor `H_t/H_0`.

The proof does not assume that a negative rational remains negative before
its denominator clears. At the record, its integer endpoint is nonpositive
because it lies below a formal endpoint strictly between zero and `3/4`.
The finite checker uses a dominating finite terminal amplitude, not a
simulated escaping orbit. The coordinator independently obtained:

```text
20000 direct pairs, 48144 matched rational prefixes,
3724 signed record bounds, maximum tested length 32
```

[Monks and Yazinski](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf)
are credited for the autoconjugacy and its earlier rational-preservation
connection. Their primary paper was read. The new quantitative statements
do not provide small matching rational approximants for every positive
source. Ordinary congruence representatives can still be exponentially
large, consistent with the lower bounds.

## Singular occupation of the canonical ordinary trace

Sources `3bf4d2c` and `99a41e3` supply
`analysis/SINGULAR_SPATIAL_OCCUPATION.md`. Each escaping component forces a
positive singular part in every finite subsequential limit of the specified
logarithmically normalized spatial trace measure. Thus one finite absolutely
continuous weak limit would exclude all escaping components. The conclusion
allows an arbitrary finite total mass and does not address extra cycles.

The coordinator checked the actual-ray spike count, the deterministic
`3/2` growth upper bound which places a logarithmic number of distinct
ray sites below every spatial cutoff, and the passage through clopen rare
residue sets. The mass baseline and the singular part are separate positive
measure inequalities. The needed outside frequency statement is
[Weaver, Paper 150/v2, Corollary 4](https://rstation.ai/problems/collatz/papers/150).
Its exact hypotheses, finite-conductor measurability, summable Haar tail,
and use of the actual inverse past were read in the primary text.

No finite-limit existence or absolute-continuity upper bound is supplied.
The Mersenne finite-segment control shows that ordinary positive trajectories
with logarithmic normalization can have a stationary singular marked limit
with every gap equal to one. Those are moving finite starts with unit weights,
not the canonical trace. Consequently the missing argument must retain the
specific arithmetic of the canonical weights; deterministic stationarity
alone does not create independent geometric gaps.

## Additional independent review and continuing work

The analytic agent independently reconstructed the coordinator's earlier
`THERMODYNAMIC_OPERATOR_REVIEW.md`: the exact power norms, unbounded range,
critical strong-stability consumer, and missing positive cycle correction all
agree. No outside companion code was executed, and no Lean file was newly
compiled in this checkpoint.

The live effort continues on global interface concentration without a
variation hypothesis, rational reconstruction at the ordinary height records,
and genuinely nonpolyhedral certificates or canonical spatial regularity.
The arguments above are retained because they constrain these full-proof
attempts, not because an equivalent criterion alone completes the task.
