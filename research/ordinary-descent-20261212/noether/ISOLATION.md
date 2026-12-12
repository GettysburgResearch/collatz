# Isolating one affine branch and the rank of a Collatz coloring

**PROPOSED.** The separation of affine maps is an elementary written
construction. The consequence for colors uses the external directed-pair
theorem cited below. No nonconstant invariant coloring of the positive
shortcut map is known. The construction also applies to a coloring with
finitely many exceptional edges, so the rank conclusion alone cannot
settle convergence.

Use
\[
 T(2x)=x,\qquad T(2x+1)=3x+2
\]
on nonnegative integers. A *branch* in this note means
\[
 L(z)=3^a z+b,\quad a\ge0,\quad 0\le b<3^a,\quad
 a>0\ \Longrightarrow\ 3\nmid b.
\]
Call \(a\) the grade. After fixing a low binary word, use the same
unread positive integer in every branch and advance each by the length
of the word. Every resulting map of that integer is again a branch.

**Theorem 1 (isolation).** Take any finite set of distinct branches
and designate **any one of least grade**. There are integers \(t\ge0\)
and \(0\le r<2^t\) for which the resulting affine maps
\[
             z\longmapsto T^t L(2^t z+r)
\]
for the other branches are all identical, and the designated branch
has strictly smaller terminal grade than every other branch. The
strict inequality is vacuous in a one-element family.

**Theorem 2 (rank).** Let \(f\) be a nonconstant binary coloring of the
positive integers, invariant on every shortcut edge. Alternatively,
allow finitely many defective edges and require both colors to have
positive lower natural density. Then:

* The profiles \(f(L(z))\), over **all** the branches displayed above,
  together with the constant one, are linearly independent over every
  field, even modulo changes on finitely many positive integers.
* In the matrix of a finite family, list rows in nondecreasing grade,
  breaking ties arbitrarily. There are arbitrarily far out square
  upper triangular submatrices with diagonal entries one. For the
  additional constant-one row, place it first.
* More quantitatively, if a nontrivial linear combination of this
  family is evaluated through \(X\), its number \(N(X)\) of nonzero
  values satisfies, for some finite \(B\) depending only on the family,
  \[
        \limsup_{X\to\infty}\frac{(\log X)^B}{X}N(X)=+\infty .
  \]

Consequently, at **each** binary depth \(k\), the row rank of
\((f(2^k z+p))_{0\le p<2^k,\ z\ge1}\) over every field is exactly
the number of different affine maps \(T^k(2^k z+p)\), if the coloring
is exactly invariant. This equality holds on every sufficiently late
column tail for eventual invariance. The rank is at least
\(F_{k+1}\) by the Fibonacci construction in
[Paper 225](https://rstation.ai/problems/collatz/papers/225/v1).
For ternary sections the combined collection consisting of \(f(z)\)
and all \(f(3^a z+b)\) with \(1\le a\le d\) and
\(0<b<3^a,\ 3\nmid b\) has rank exactly \(3^d\).
In particular there is no nonzero finite-field linear relation among
these sections of the ordinary generating series, even up to a
polynomial error. A collection of distinct binary rows alone does not
give this rank conclusion.

## 1. Keeping one branch behind during a collision

To read one bit \(e\in\{0,1\}\), substitute \(2z+e\) everywhere and
apply \(T\). An arm of grade \(a\) and intercept \(b\) reads parity
\(p=(3^ae+b)\bmod 2\) and becomes
\[
        a'=a+p,\qquad 2b'=3^p(3^ae+b)+p.                 \tag{1}
\]
This proves the branch condition by induction, including the unit
condition on \(b'\) when \(a'>0\). The two choices of the fresh bit
give complementary parity vectors. Equal branches remain equal.

Let \(A\) be the designated arm. We first show that if there are
at least two other arms, some finite word merges two others while
leaving \(A\) strictly below all of them. This suffices by induction
after identifying equal arms. The same argument's initial separation
step suffices when there is just one other arm.

### Initial separation

Choose a large \(K\), and for \(K\) steps choose the bit making \(A\)
even. It stays at its original grade. Each other arm \(L\) starts
in the form \(3^g A+x\) with \(g\ge0\) and **nonzero integer** \(x\).
Indeed, if \(g>0\), the higher intercept is a unit modulo three,
whereas the lower intercept multiplied by \(3^g\) is not. At the
same grade use distinctness.

After one such step the new relative offset is exactly \(T(x)\)
with the same shortcut formulas on signed integers; its parity bit
is the one read by \(L\). Thus after \(K\) steps the grade difference
is \(g+Q_K(x)\), where \(Q_K\) is the number of odd departures. The
signed calculation is only for the offsets. Every original evaluation
on a positive completion stays positive. A nonzero signed integer never
maps to zero, and
\[
   1\le |T^K x|\le |x|\,4^{Q_K(x)}2^{-K}.
\]
The second bound uses \(|3u+1|\le4|u|\) at nonzero integer \(u\).
Thus **all** the other grade differences now lie in
\[
                [K/2-C,\ K+C]                           \tag{2}
\]
for a constant \(C\) depending only on the original finite family.
If any two others have merged, this step is already complete.

### Steering two other grades to equality

Here is the needed three-arm calculation. Write the grades as
\(a,a+g,a+g+h\) for \(A,B,C'\), with \(g>0,h>0\), respectively.
We can reduce \(h\) by one, keeping \(g\) at least its initial value
at the end and spending at most **two odd departures of \(A\)**.
The number of even departures of \(A\) is immaterial.

Write
\[
 B=3^g A+x,\qquad C'=3^{g+h} A+y,\qquad
 D=y-x,\qquad \lambda=v_2(3^h-1).
\]
Use \(v_2(0)=+\infty\). When \(D\) is odd, the parities differ.
Choose \(B\) odd and \(C'\) even. This reduces \(h\) by one and
does not decrease \(g\). Until then the two parities agree. With
common parity \(p\) and \(A\)-parity \(q\) the difference updates by
\[
              2D'=3^p D-q3^{g+p-q}(3^h-1).                    \tag{3}
\]
Indeed the new lower gap is \(g'=g+p-q\), and subtracting
\(3^{g'}(3^q A+q)\) from \(3^p B+p\) gives
\(2x'=3^p x+p-q3^{g'}\); the analogous formula for \(y'\)
has exponent \(g'+h\). The current positive gap makes \(g'\)
nonnegative, and \(3^{g'}\) is odd.
An even departure of \(A\) therefore reduces every finite positive
valuation by one. An odd departure when \(v_2(D)>\lambda\) gives
\(v_2(D')=\lambda-1\), also for \(D=0\).

If \(v_2(D)\le\lambda\), use only even departures of \(A\) until
the mixed step. Otherwise, if choosing \(A\) odd also makes \(B\)
odd, do this once. It leaves \(g\) unchanged. In the remaining case,
choose \(A\) even first. Then \(B\) is odd and \(g\) gains one.
If the valuation is still greater than \(\lambda\), use a single
odd departure of \(A\) now, costing at most that gain. In all cases
finish with even departures of \(A\) until the mixed step, then
take it. This proves the calculation. In particular the intermediate
values of \(g\) never fall below the starting value.

Iteration to a tie spends at most \(2h\) odd departures of \(A\)
and preserves its separation from the chosen pair. To protect every
other arm too, use the following choice. If there are only two others,
use those two. Otherwise sort the others by grade and let \(u,v,w\)
be the first three grade differences from \(A\). If \(v-u\le K/3\),
use the first two. Every unchosen grade difference remains at least
\[
              w-2(v-u)\ \ge\ u-(v-u)\ \ge K/6-C.
\]
If \(v-u>K/3\), use the second and third. Then
\(w-v\le K/6+2C\) by (2), so every unchosen difference remains
at least \(K/6-5C\). Tied input grades need no steps. Thus, unless
a collision has already given the desired reduction, we have a pair
at a tie and all the other arms are still above \(A\) by
\(K/6-O(1)\).

### Controlling a large offset without spending the separation

Let \(m\) be the original number of arms. For each of the at most
\(P=2^{m-1}\) unordered pairs of complementary parity vectors, choose
the two alternatives alternately on successive occurrences of that
pair. This rule can be followed for any length. On any interval of
\(s\) steps each arm has between \((s-P)/2\) and \((s+P)/2\) odd
departures. Indeed each complementary pair contributes discrepancy
at most one on the interval. In particular every grade difference
changes by at most \(P\) from its value at the start of this rule.

For the tied pair, write their values at the start of this rule as
\(X\) and \(X+c\). After \(s\) steps, with the affine substitution
into \(X\) understood, their values have the form
\[
  3^{q_1}2^{-s}X+E_1,\qquad
  3^{q_2}2^{-s}(X+c)+E_2 .
\]
Here \(q_i\) are the respective odd counts. Every added \(1/2\) term
whose following suffix has length \(j\) contributes at most
\(3^{P/2}(\sqrt3/2)^j/2\), by the interval bound. Hence
\[
  |E_i|\le \frac{3^{P/2}}{2(1-\sqrt3/2)},\quad
  3^{q_2}2^{-s}|c|\le3^{P/2}(\sqrt3/2)^s |c|.
\]
Choose \(s\) large enough to make the last bound at most one.
Writing the higher grade arm as \(3^{h'}\) times the lower plus an
integer offset, we now have \(0\le h'\le P\) and the offset is
bounded in terms of \(m\) alone. Indeed the coefficient of \(X\)
cancels and we multiply at most one error by \(3^P\).
This argument needs no bound on the previous offset, and no random
independence assumption.

### Finishing a bounded pair

For completeness any two arms \(X,3^h X+c\) can be merged by a finite
word depending on \((h,c)\) only, counted in departure parities of
one of the arms. At \(h>0\), if \(c=0\), make both odd to create
\((1-3^h)/2\ne0\). Halve a nonzero even offset by making both even.
When it is odd, make the lower grade arm odd and the other even.
The new gap is \(h-1\) and the offset is \((c-3^{h-1})/2\).

At a tie write the two arms as \(X,X+d\), \(d\ge0\), interchanging
if needed. Halve a positive even \(d\) by taking both even. For odd
\(d\ge3\) take the first arm odd if \(d\equiv1\bmod4\), even
otherwise. At gap one the offset is respectively \((1-3d)/2\) or
\((3d+1)/2\), both odd. The next mixed step returns to a tie at an
absolute offset at most \((3d+1)/4<d\). At \(d=1\) take
\(X\equiv4\bmod 8\); the two arms fuse in three steps with one odd
departure each. Any prescribed residue for \(X\) is available by its
odd slope. These pair moves are also given in
[Paper 212](https://rstation.ai/problems/collatz/papers/212)
and [PR225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION.md).

For the finitely many possible normalized states left by balancing,
take the maximum of these finite lengths, say \(M(m)\).
Choose \(K\) at the outset so large that \(K/6-5C>P+M(m)\).
The final word loses at most \(M(m)\) in any protected grade
difference. This proves the desired reduction and hence Theorem 1.

## 2. From isolated slopes to full rank

Every branch occurs at some binary depth. For \(a>0\), take \(e>0\)
with \(2^e b\equiv-1\bmod3^a\). This is possible because 2 generates
the units modulo every power of three. For example
\(v_3(4^{3^j}-1)=j+1\) by factoring a difference of cubes, and
2 already has order two modulo three. Put \(t=a+e\) and
\[
   r=2^a(2^e b+1)/3^a-1.
\]
Then \(0\le r<2^t\). Starting at \(2^t z+r\), the first \(a\)
steps are odd, ending at \(2^e(3^a z+b)\), and the next \(e\) are
even. The grade-zero branch is just \(z\). To realize finitely many
branches at the same depth, pad on the low end with initial even
steps. This elementary lift is also used in
[PR228](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/escape/DIRECTED_MISMATCH_ON_EVERY_MIXED_CLASS.md).

The external input is the directed separation theorem of
[Lean Assurance Lab, Paper 225, v1](https://rstation.ai/problems/collatz/papers/225/v1),
including its positive fixed-target predecessor density input in the
case of exact invariance. For any two different common-depth affine
branches and either ordered pair of distinct labels, its number of
witnessing positive high parts satisfies the displayed limsup bound
with a finite pair-dependent exponent. We use the theorem for the
positive sign. It does not assume Collatz convergence.

In any finite family, isolate its least-grade member by Theorem 1.
Apply directed separation to the two resulting branches to realize
a one at the chosen member and zero at **every** remaining member
simultaneously, or the reverse assignment. For one member alone,
compare its branch with any different branch. The fixed substitution
\(z\mapsto2^t z+r\) preserves the limsup lower bound, up to a
constant. A finite number of defective edges causes no problem as
all sites on the selected finite paths tend to infinity with \(z\).
For an all-zero column first merge the entire family by successive
ordinary pair fusions and then choose zero on the common branch.

Apply the construction to each suffix of the ordered rows. It gives
the asserted unit upper triangular matrices, with columns chosen
successively as far out as desired. For a linear combination take
the suffix starting at its first nonzero coefficient. On the
corresponding witnessing set its value is exactly this coefficient.
Taking the maximum of the finitely many exponents proves the quantitative
claim. Reduction modulo any prime leaves the diagonal entries intact.

## 3. Scope for a proof of convergence

The linear representations in
[the moving-interval rank argument](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-diagonal-frontier-20261127/linear/linear_basin.md)
and the automatic tests in
[the automatic-observer argument](https://github.com/GettysburgResearch/collatz/blob/dd7de7fdbd68a71d1ee8cfd82a7b4a25ed3ddfc6/research/profinite-orbit-averages/AUTOMATIC_OBSERVERS.md)
provide background on finite-dimensional assumptions. Here the
independence is exact on each full tail of columns, with no uniform
upper bound on the position of a witness. On a finite prefix one
cannot infer the same rank just from the infinite result.

The actual indicator of ever visiting 5 illustrates the limitation.
It has only the exceptional edge out of 5. The ancestors of 5 and of
85 have opposite labels and positive lower densities by the same
predecessor theorem, since \(85\to128\to64\to\cdots\to1\)
does not visit 5. Thus all these large-rank conclusions already hold
for an ordinary observable with one defect. To settle the conjecture
by this route one still needs an identity or a rank upper bound that
uses **all** edges, including the small ones.

## 4. Independence over the rational function field

In fact let \(F_{a,b}(x)=\sum_{z\ge1} f(3^a z+b)x^z\), with
\((a,b)\) ranging over the branches as defined at the start.
Over **any** field \(k\), the collection
\[
                    1,\quad F_{a,b}(x)
\]
is linearly independent over \(k(x)\).

To see why shifts are allowed, first enlarge the branch definition by
allowing any signed integer intercept, retaining the unit condition at
positive grade. Evaluate colors only at sufficiently large positive high
parts. Formula (1), the unit condition, and the proof of Theorem 1 all
survive unchanged. We must still verify pair separation for these rows.

For two distinct enlarged branches, take the smaller grade as designated,
and apply the initial separation with \(K\) so large that the grade gap
after it exceeds two and \(K\) exceeds both initial absolute intercepts.
Then append the two low-first digits \(1,0\) to this word. The grade gap
stays positive. Both resulting branches are canonical, in the sense
of the original definition. Indeed, write \(u=3^a\). If before a
step
\[
                    -(n+2)u < b < (n+4)u ,
\]
then after it
\(-(n+1)u'<b'<(n+3)u'\) by (1), using \(p\le u'\).
Thus after the first \(K\) bits, \(-u<b<3u\). The digit one gives
\(0\le b'<2u'\), since \(b+u\le4u-1\) and \(p<3^p\).
The final digit zero gives \(0\le b''<u''\) in the same way.
The two canonical branches have ordinary directed witnesses by
Section 2, so the original enlarged pair has them on this fixed
cylinder. This also preserves the quantitative limsup bound. The
triangular argument now applies to the entire enlarged family.

Clear denominators in any proposed rational-function relation.
For sufficiently large \(z\), the coefficient of \(x^z\) in
\(x^j F_{a,b}(x)\) is
\[
                  f(3^a z + b - j3^a).
\]
The triples \((a,b,j)\) give pairwise different enlarged branches,
since the original \(b\) is the canonical representative modulo
\(3^a\). A nonzero coefficient on any such triple would contradict
the enlarged rank theorem on a tail. This kills every polynomial
multiplier of a row; the remaining polynomial must also vanish.
The argument rules out linear identities with translations, including
ones in positive characteristic. It does not rule out identities with
the substitution \(x\mapsto x^2\) or \(x\mapsto x^3\).

## 5. Formal scope and exact replay

[IsoBasic.lean](IsoBasic.lean), [IsoSteer.lean](IsoSteer.lean),
[IsoBalance.lean](IsoBalance.lean), [IsoPair.lean](IsoPair.lean) and
[IsoIsolation.lean](IsoIsolation.lean) check Theorem 1, also for the
enlarged integer intercepts. In particular `Iso.isolate_values`
spells out the actual affine maps after the common binary prefix.
[IsoRank.lean](IsoRank.lean) and [IsoShift.lean](IsoShift.lean)
check the witness columns and the finite coefficient test on every
tail, with eventual invariance and **canonical directed pair separation
as explicit hypotheses**. The external analytic pair theorem,
the quantitative limsup estimates and the last generating-series
translation are written arguments. No formalization of these three
parts is claimed here.

The formal proof uses the following variants of the elementary
arguments. In (3) a nonzero difference needs only repeated even
departures of \(A\), since \(v_2\) then decreases. Reserve the single
odd reset for \(D=0\), gaining one first if needed. In the balancing
proof the implementation alternates for each *oriented* zero-bit
pattern, so takes \(P=2^m\). Here is the integer argument used for
that proof. At time \(n\) set \(H\) to the maximum grade of the
initially tied pair, \(H_0\) to its initial grade,
\(r=P+2H_0+n-2H\), and
\[
                 v=3^{H-a_1}b_1-3^{H-a_2}b_2 .
\]
The discrepancy bounds imply \(0\le r\le2P\) and
\(0\le H-a_i\le P\). With \(s=H'-H\) we get
\(r'+2s=r+1\) and \(2v'=3^s v+\delta\), where
\(|\delta|\le3^P\). The integer energy \(E=3^r v^2\) satisfies
\[
                  24 E'\le21E+42\cdot3^{4P}
\]
by \(6(x+y)^2\le7x^2+42y^2\). It strictly decreases until it is
at most \(14\cdot3^{4P}\), which bounds the absolute integer offset.

With Lean and Mathlib v4.36.0 on the search path, run
`python -B replay.py` from this directory. The script builds only in
a temporary directory, with warnings as errors, and inspects the
printed axiom lists. It also runs [check_isolation.py](check_isolation.py),
whose finite tests include 428 complete isolation words and the actual
visit-to-5 coloring on columns \(6\le z\le1200\) at depths 4, 6, 8
and 10. The ranks over \(\mathbf F_2\) are 12, 38, 127 and 438,
respectively, matching the numbers of distinct branches. These
computations illustrate the results and play no part in the proofs.
