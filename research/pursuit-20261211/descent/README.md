# A timed dyadic section for ordinary trajectories

**PROPOSED, kernel checked.** Every positive integer reaches an odd integer
\(y\) satisfying
\[
                 2^k\le y<\frac{65}{64}\,2^k
\]
for some nonnegative integer \(k\), within **739 odd departures**. The clock
counts actual shortcut steps whose inputs are odd. The shortcut map is
\(T(n)=n/2\) for even \(n\), and \((3n+1)/2\) for odd \(n\).

More precisely, either the trajectory reaches such a point after exactly
\(12i\) odd departures for some \(1\le i\le52\), or it reaches 1 within
739 odd departures. Every positive trajectory missing 1 would therefore
have repeated visits at positive gaps of at most 624 odd departures,
including when its values repeat. The first alternative need not be the
first visit.

The relative interval above is fixed. No conclusion about an interval
of fixed *absolute* length is implied. This is a finite quantitative
statement on one ordinary trajectory at a time. Qualitative density of
significands on escaping trajectories is prior work, as noted in
[PR227](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/CYCLIC_CONTINUATION_RECORDS_FORCE_LARGE_BRANCHES_AT_FIXED_ORDINARY_ROOTS.md).
The argument here has no dependence on that result, on an external
convergence range, or on a nonperiodicity hypothesis.

## Proof and replay

[Direct63Band.lean](Direct63Band.lean) defines a finite physical walk
inductively. Each edge applies \(T\), adding the parity of its input to
the clock. The main theorems are `Direct63.section_or_low`,
`Direct63.hit64_detail` and `Direct63.hit64`. From this directory run

```sh
lean Direct63Band.lean
```

The file was checked with Lean 4.36.0 and the standard library. The printed
axiom list for `Direct63.hit64` is `[propext, Quot.sound]`. The finite
test up to 2047 uses kernel reduction.

Here is the general estimate. If every state under consideration is at
least \(B\), then \(q\) odd departures, including all intervening halvings
and ending at an odd number \(y\), give
\[
           3^q n\le 2^a y\le (3+1/B)^q n
\]
for the actual shortcut length \(a\). This follows by multiplying the
odd-step factors \(3+1/x\) after clearing the factors of 2. Take positive
\(D,q,B\) and nonnegative \(p,L\) with
\[
  D(3B+1)^q\le (D+1)2^pB^q,\qquad 2(2^p)^L\le (3^q)^L .
\]
Divide the cleared values by an additional \(2^p\) per block. Each
successive rescaled value increases by a factor at most \(1+1/D\), and
after \(L\) blocks it is at least twice the initial value. At its first
crossing of the power of two strictly above the source, undoing the dyadic
rescaling therefore puts the actual odd endpoint in the required section.
The exponent is nonnegative since the endpoint is a positive integer
and the upper endpoint is strict. The Lean proof transports the power of
two through each actual block using only natural number inequalities.

Take \((D,q,p,L,B)=(64,12,19,52,2048)\). If any state first falls below
2048 during the 624 odd departures, its next 115 **shortcut steps** suffice
to reach 1 by the checked finite test. This gives the stated 739 bound.

**OPEN.** A smaller return for every section point above 1 would suffice
by strong induction. The crossing argument controls the significand and
the odd clock. It does not ensure the next section point is smaller.
