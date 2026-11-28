# Checkpoint fourteen: full real histories and rational companions

This checkpoint is still inside the authorized nine-hour interval, ending
**21:33:06 UTC on 28 November 2026**. All three lanes continue. The active
[assessment](../../research/astra-nine-hour-resolution-20261128/FINAL_ASSESSMENT.md)
sets out the five remaining full-consumer directions and their actual gaps.
No complete Collatz proof or counterexample has been obtained.

## Full histories of the actual real extension

Author sources `be07a33`, `d9f4266426b46fd53fe311522b08a56add900355`
give the microscopic return and full-branch anchor notes. The coordinator
reconstructed their written arguments, including the nonshrinking
nested-cylinder case, the three-cell inverse extension, and both endpoint
orientations in the local square-root law.

For the actual survival event `S_R`, the previous exact cell minorization
gives `sup_j |I_j intersect S_R| <= C R^(-b)`. An interior full transition
extends the entire inverse history across the two neighboring output cells.
Negative forward Schwarzian makes the inverse absolute derivative to power
`-1/2` positive concave. Its distortion on the middle cell is uniformly
bounded. At a switch between opposite extremal anchors, the preceding
inverse is bounded on the far quarter of the first output cell, while the
last inverse has normalized density at most `C/sqrt(s)`.

Consequently infinitely many interior transitions or anchor switches give
infinitely many conditional survival fractions bounded strictly below one.
Lebesgue density excludes this if the cylinders shrink. If they retain
positive length, their intersection itself follows the all-high itinerary,
so the survival fractions again tend to one. Thus almost every eventually
full escaping trajectory eventually follows one ordinary integer anchor
orbit forever.

The discarded collar at an odd integer maps wholly into the right-sided
Lygeros--Rozier interval. The coordinator checked the primary paper's
Lemmas 2.1 and 2.2: `c_n` lies to the right of odd `n` by less than
`3/(pi^2 n)`, and `J_n=[n,n+7/(2 pi^2 n)]` satisfies
`F(J_n) subset J_(T n)` for every positive integer `n`. The remaining
partial collar lies just left of an even integer and maps into
`[T(n)-C/n,T(n)]`. Therefore almost every real escape either shadows one
escaping positive integer forever or revisits this even-critical source
infinitely often. Neither alternative is excluded here.

Primary source: [Lygeros and Rozier, *Dynamique du probleme 3x+1 sur la
droite reelle*, Lemmas 2.1--2.2](https://www.eiris.it/ratio_numeri/ratio_26_2014/RM_26_5.pdf).
These are written outside inputs, not Lean-verified declarations in this pass.

## Every odd denominator in complementary parity

Author source `633b1b6205e07e1df6128bc8f07ef265418c56e1` gives
`arithmetic/ODD_DENOMINATOR_COMPANIONS.md` and its exact checker.
For a positive source `n`, a signed rational `a/b` with positive odd `b`
matching the complementary parity for `t` departures must either have an
ordinary repeat by that date or satisfy

`t <= 60 (1+b+log_2((n+1)(1+|a|)))`.

The coordinator reconstructed the proof. Up to the first repeated
companion numerator, each nonzero signed magnitude appears at most twice.
The product with the ordinary state contracts by at least `5/6` outside
the finite numerator window. The exceptional product is bounded exactly by
`binomial(4b,b)^2 <= 2^(8b)`. If the companion first repeats, the repeated
word gives a rational periodic shadow. Distinctness of the positive
trajectory makes its integral parity-cylinder difference nonzero,
bounding the entire matching clock by the first-repeat clock and
`log_2(n+1)`. Denominators `3^k D` may first be cleared to `D`, giving
cost `O(D+k log(1+D)+k^2+log((n+1)(1+|a|)))`.

Independent replay completed:

```text
11070 simple positive prefixes, 5662 with companion repeats
```

This supplies no small-height rational approximant to an arbitrary
ordinary autoconjugate. The conclusion remains an obstruction for the
required low-height match, not rational-preservation or full convergence.

## Tilted Green functions retain the same ordinary source

Author sources `150c90d0f9bda25c35fe6017276c8f6abd9fb914` and `985f3bb`
give `wild/ORDINARY_TILTED_GREEN_MEASURES.md`. The coordinator reconstructed
the ordinary source enumeration, the increasing precursor-cone limit,
and the conditional moment identity for the right harmonic function.

At tilt `s>1`, the Green sum at a nonperiodic root is bounded by
`y^s sum_(odd x) x^(-s)`. On an escaping component the normalized sums on
one native ray converge to its height Dirichlet series, locally uniformly
also in the complex half-plane `Re(s)>1`. An infinite fixed-height
superlevel contains a subsequence on an actual single escaping ray.

The finite left measure `sum H(x)^(-s) delta_x` and the right function
`h_s(y)=h(y) E_y[(y-R_infinity)^(s-1)]` are genuine eigenobjects for the
same operator. Their rankwise pairing is the old conserved flow tilted
by the moment of one bilateral real mark. The full pairing diverges.
In particular the Haar multiplier below one for `1<s<2` cannot be
substituted for a spectral bound on these singular ordinary objects.

Weaver's [Paper 9, Proposition 11](https://rstation.ai/problems/collatz/papers/9)
already proves the exact critical trace and the quadratic fixed-integer
bound; the source was opened and read by the coordinator. The all-`s`
bound is the same disjoint-source argument. The positive right-function
construction retains the outside simple-path reciprocal-packing inputs
explicitly linked in the note. No new local Lean build is claimed.

## Uniform sparse boundaries on every signed chart grade

Author source `6c5e7a1` strengthens the previous signed chart control:
the boundary-density modulus is now common to all dyadic and ternary
slopes, not only uniform in dyadic slopes at a fixed grade. Counted
merger cylinders act on every odd-denominator rational coset, giving
`delta_m + 2^m/R`, with `delta_m=O(m^(-1/2))`. The coordinator checked
the exact periodicity and counted-coupling interface in
[Paper 124](https://rstation.ai/problems/collatz/papers/124).
This still does not realize the field as one full positive basin.

The default repository checks are structural integrity checks. They are
reported separately from written proof reconstruction, the finite checker
above, solver-only finite search reports, and outsider-reported Lean.
