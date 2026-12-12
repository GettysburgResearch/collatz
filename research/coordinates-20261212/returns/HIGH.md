# Every extra copy of the reduced clock costs a separate high visit

**PROPOSED, elementary.** Use the odd cycle and clock notation in
[the cut argument](SHEETS.md), with \(s=\min_i x_i\). No bound on
the largest excursion is imposed. For a primitive positive integer
cycle,
\[
   \boxed{\#\{i<p:x_i\ge9s+2\}\ \ge\ \gcd(A,p)-1.}                    \tag{1}
\]
In addition there are at least \(g-1\) distinct y on the cycle, each
with a partner x on the **same cycle at a nonzero lag divisible by P**,
such that
\[
    y=2^d x+v,\qquad d\ge3,\quad v>0\text{ odd},\quad 3v+1<2^d.       \tag{2}
\]
An individual x may have several different partners y. The y in (2)
are each strictly above \(8s\) but need not themselves reach \(9s+2\).

## Distinct high inputs from distinct cuts

Every rank cut j of [the sheets](SHEETS.md) gives a row r with
\(h\le j<l\) and \(N(z_{r,h})>N(z_{r,l})\). Use the input of
rank **j+1**, even if \(l>j+1\). Because the corrections are
positive, we have
\[
    3z_{r,h}<3z_{r,j+1}\le3z_{r,l}<N(z_{r,l})<N(z_{r,h}).
\]
Divide by the dyadic factor on \(z_{r,j+1}\), so the first two
labels become \(2^d x\) and y respectively. Thus
\[
                       0<3(y-2^d x)<2^d .
\]
If \(d\le0\), division by \(2^d\) would give three times a positive
integer less than one. So \(d\ge1\), and \(v=y-2^d x\) is positive
and odd. Since \(3v+1\le2^d\), equality would give
\(N(z_{r,j+1})=N(z_{r,h})\), contrary to distinct images. This
proves (2), including \(d\ge3\). Both states are in temporal class r
modulo P. The selected y are different because they occupy different
ranks in the sorted rows, and each state appears in just one slot
of the entire array.

Equivalently the rescaled jump interval of the label of rank j+1
lies strictly inside the jump interval of the lower input. In the
argument above only integrality and distinct images are needed.

## Moving the bound from eight to nine

Let W be the set of all y admitting (2), with or without the lag
restriction. Define a map on W, where f is one odd step.
\[
  F(y)=\begin{cases}
     f^2(y),& y<16s,\\
     f(y), & 16s\le y\le18s,\\
     y,&y>18s .
  \end{cases}                                                        \tag{3}
\]
This is an injection into the cycle values at least \(9s+2\).

* In the first range only \(d=3,v=1\) is possible. The steps are
  \(8x+1\to6x+1\to9x+2\) since x is odd. Here \(s\le x\le 2s-1\),
  so the output is at most \(18s-7\), and is 2 modulo 3.
* In the second range \(d=3,v=1\) gives \(6x+1\), between \(12s\)
  and \(14s\), congruent to 1 modulo 3. For \(d=4\), the only v
  are 1 and 3. The first gives \(f(16x+1)=12x+1\) in the same
  range, with the same congruence. The second gives
  \(f(16x+3)=24x+5\), strictly between \(18s\) and \(32s\).
  The last value is 5 modulo 8. It cannot be in W because below
  \(32s\) the only possible residues in (2) are 1 and 3 modulo 8.
* The last range is kept unchanged. Its outputs belong to W.

The three ranges therefore have pairwise disjoint images. Each
map within a range is injective because f permutes the primitive
cycle. Combining (3) with the first part proves (1).

## What changes

The [earlier inversion count](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/RESIDUE_FIBER_INVERSIONS.md)
gives at least \(g-1\) pairs and gives coprimality when \(X<9s+2\).
The [earlier unrestricted excursion estimate](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/FROBENIUS_BAND_EXITS.md)
charges up to a logarithm of the width to each high state, giving
\(g\ll(k+1)^2\) when k visits are above a fixed threshold below
\(4s\). Equation (1) gives \(g\le k+1\), also for a threshold
of \(9s+1\). The argument uses one full ordinary integer cycle.
It is silent when \(g=1\), and it permits many visits above the
threshold.

## Kernel scope

[HighVisits.lean](HighVisits.lean) proves (1) from a single supplied
simple closed list of odd states. Its two clock totals factor as
\(gP\) and \(gB\), so it works for every positive common divisor g,
in particular the greatest one. The supplied s can be any positive
lower bound for that list. In the formalization the labels are all
multiplied by \(2^{gB}\) to remove dyadic denominators. The theorem
uses indexed visits. Simplicity, which it assumes in the form of
pairwise distinct cycle states, makes their values distinct.
The rank crossing and the arithmetic transport to \(9s+2\) are
included. The logarithmic inequality in SHEETS is a written argument.

Run `lean -DwarningAsError=true HighVisits.lean` with Lean 4.36.0 and
the imported Mathlib modules. The printed dependencies of
`ReturnSheets.OddLap.high_visits` are `propext`, `Classical.choice`
and `Quot.sound`.

## Independent finite controls

Run `python -B test_high.py`. For each odd s from 1 through 399,
the test drops the cycle requirement and checks the lower output
bound and disjointness **between** the three regions for all eligible
odd y below \(40s\). It encountered 20,100, 10,175 and 130,325 inputs
respectively. Injectivity within a region in (3) relies on being
on a single cycle, so this control does not assert it on the larger set.

Separately, with division exponents at odd steps,
each between 1 and 4, the test constructs one representative of each
positive rational primitive necklace of lengths 2 through 8 with
\(g>1\). For all 4,849 words, 12,533 rows and 14,928 cuts it verifies
the existence of a crossing and the product inequality from SHEETS,
using the largest **unreduced numerator** in its gap term. This tests
the row arithmetic only. The high-visit theorem is for integer cycles.
