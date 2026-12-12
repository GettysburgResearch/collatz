# Formal status and replay

The stationary-law proof in [PEAKS.md](PEAKS.md) is a written argument.
The following deterministic parts have Lean 4 checks. Use a Mathlib
environment for Lean 4.36.0 with the current directory included in
`LEAN_PATH`. From the directory containing these modules run

```bash
lean -DwarningAsError=true -o Reciprocal.olean Reciprocal.lean
lean -DwarningAsError=true -o Peaks.olean Peaks.lean
lean -DwarningAsError=true -o Atom.olean Atom.lean
```

The modules print their axiom checks. The largest set printed is
`propext`, `Classical.choice`, `Quot.sound`.

* **Reciprocal.lean** supplies the reciprocal estimate used in §4,
  with explicit constant 134 and a rational moment in place of the
  large-deviation argument. On the shell \([2^n,2^{n+1})\) count low
  outputs by injectivity and the other outputs by the
  \((26/15)^{j_n}\) moment. The cutoff is \((7/5)^{2n}\).
* **Peaks.lean** proves the probability bounds and likelihood
  calculations from §§2–4. The initial real offset d is \(b-x\).
  Theorem `Peak.persistent` proves the lower bound uniformly for all
  times and every offset in any fixed bounded interval of nonnegative
  offsets. For bounded paths a telescoping reserve pays for all real
  offsets. Theorem `Peak.likelihood_criterion` relates decay to reaching 1.
* **Atom.lean** proves the finite separation argument in §5. The
  expansion estimate uses the number of steps in place of the number
  of odd departures. Theorem `Peak.atom_certificate` selects a single
  time at each sufficiently large scale, proves the uniform positive
  weighted likelihood, exact trit depth for the winning label and
  strict inequalities against every competing label. Terminal and
  initial trit coordinates are finite integer representatives.
  `Peak.lift_exists` checks existence of a terminal representative for
  every starting representative.

The proofs above do not assume the existence of any failing input.
The probability compactness step, the sum over inverse histories and
the limiting probability statements still use the written proof.
The anti-concentration condition in (1) remains an open problem.
