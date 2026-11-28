# Polynomial selectors: scalar retirement and a vector experiment

**Status: retired; no complete certificate was obtained.** This experiment
replaced the earlier natural matrices by genuinely nonlinear scalar digit
maps. The subsequent [normal-lift argument](../analysis/UNIVARIATE_POLYNOMIAL_SELECTORS.md)
excludes this entire scalar family, using the explicitly cited outside
normality theorem. The bounded SAT results below are not the reason for
retirement. Multivariate maps are outside that argument.

## The sufficient full-proof certificate

Read a mixed binary/ternary word from its leading one. Maintain the exact
prefix residue r modulo three and a nonnegative integer score x, initially
a fixed x0. Appending s replaces x by P[s,r](x), a polynomial with
nonnegative integer coefficients, and updates the residue by the ordinary
digit map. The five residue maps are the ones in
[the canonical selector](../termination/CANONICAL_SELECTOR.md).

For each of the six administrative carry rules require coefficientwise
dominance of the two composed polynomials at every entering residue. The
final residues agree. For each of the three left-boundary rules require
the scalar comparison at the actual initial score and residue one.
Nonnegative coefficients make every surrounding suffix monotone, so these
comparisons remain valid inside a longer word.

For each residue require P[a,r](x)>=x and P[b,r](x)>=P[g,r](x),
coefficientwise. Require a constant gap of at least one on either the
even boundary at entering residue one, or the odd boundary at entering
residue two. These are precisely even ordinary sources congruent to two
modulo three and odd ordinary sources congruent to two modulo three,
respectively. Each such marked type recurs infinitely often on an infinite
nonterminal positive orbit; the residue proof is in
[the selector scalarization](../analysis/RATIONAL_SELECTOR_SCALARIZATION.md).
Consequently the canonical binary score would never increase and would
decrease infinitely often in the nonnegative integers. This would prove
that every positive source reaches one, including exclusion of additional
positive cycles. Administrative normalization is finite as in the earlier
canonical proof.

The [independent checker](check_polynomial_selector.py) composes and compares
all polynomials with arbitrary-precision integers. It imports no SAT
encoder. An explicitly omitted ordinary boundary marks a proper-system
control; the default checker refuses such an artifact.

## Exact search record

The [driver](search_polynomial_selector.py) uses only the natural arithmetic
encoder from Yolcu, Aaronson and Heule's repository at
`8a4dfda60f97a6d33ff0a24fdfa7a172d4bec340`. The stable CaDiCaL executable
has SHA-256
`fc50b94cbef7550ba5b8e4b3b21724ad10a34834da51f65195225d6f946b92da`,
built from commit `f13d74439a5b5c963ac5b02d05ce93a8098018b8`.
Every run set and recorded `PYTHONHASHSEED=0`. A proposed SAT model is
checked against every emitted DIMACS clause, then decoded and independently
recomposed. Intermediate arithmetic bounds are part of the finite search
scope. Regenerable CNFs were deleted after recording their hashes.

| Run | Degree and coefficient bound | Intermediate bound | Result |
|---|---|---:|---|
| Even residue selector | degree <=2, coefficients <=2; a nonlinear binary coefficient required | 24 | Solver-reported bounded UNSAT |
| Odd residue selector | degree <=2, coefficients <=3; a nonlinear binary coefficient required | 64 | Solver-reported bounded UNSAT |
| Even selector with the odd boundary omitted | degree <=2, coefficients <=4; affine digits allowed | 32 | Exact checked control, all accepted degrees <=1 |

The two UNSAT responses were not independently certified. They establish
no all-bound statement and are not used as mathematical proof dependencies.
The complete parameters, CNF and solver-output hashes, and control
polynomials are retained in
[the checkpoint receipt](../../../reports/astra-nine-hour-resolution-20261128/POLYNOMIAL_SEARCH_CHECKPOINT_08.json).

The coordinator separately replayed the accepted control. The checker
rejected it without the explicit control allowance and rejected a changed
coefficient. The omitted odd boundary is essential: this control is not
even a partial proof of full-system termination. No Lean compilation is
claimed for this experiment or for the scalar normal-lift exclusion.

Primary implementation source: [Yolcu, Aaronson and Heule](https://arxiv.org/abs/2105.14697v3)
and [their repository](https://github.com/emreyolcu/rewriting-collatz).

## Two interacting coordinates

The [vector checker](check_vector_polynomial.py) and
[search driver](search_vector_polynomial.py) retain the three-state arithmetic
core but replace the scalar score by a pair of natural numbers. Each digit
has two polynomials in the two coordinates. All six monomials of total degree
at most two are present in the finite search. Carry rules and ordinary
boundaries are compared coefficientwise in both coordinates. The recurrent
marked boundary requires a constant gap in the first coordinate. The head
rules are evaluated only at the actual initial vector, here `(0,0)`.
Monotonicity makes administrative comparisons valid in context, and the sum
of the two canonical binary coordinates would be a natural-number rank
with infinitely many strict decreases on any nonterminal orbit. Thus an
accepted full-system certificate would settle both escape and cycles.

One complete bounded run, with coefficients at most 2 and intermediate
arithmetic bound 16, reported UNSAT. It used 157,968 Boolean variables and
2,187,301 clauses; the solver and upstream pins are the same as above.
This response has no independent UNSAT proof and does not exclude the
unbounded vector architecture. The scalar exclusion does not automatically
extend to interacting coordinates, whose degree growth can include resets
or dormant coordinates. No parameter ladder was run.

The separate proper-system checker control omits the odd boundary. It
embeds the earlier affine scalar control in the first coordinate and uses
`y -> y+y^2` for binary digits in the second. That second coordinate starts
at zero and remains dormant. This control exercises exact nonlinear
composition; it is not a discovered global rank or a useful nonlinear
termination result. The default checker rejects the omission, and a changed
coefficient is rejected. Twenty-four random symbolic compositions were
also compared with an independent SymPy expansion. Complete control data,
parameters and hashes are retained in the
[ninth-checkpoint receipt](../../../reports/astra-nine-hour-resolution-20261128/VECTOR_POLYNOMIAL_CHECKPOINT_09.json).

No accepted full-system vector certificate and no new Lean compilation are
claimed.
