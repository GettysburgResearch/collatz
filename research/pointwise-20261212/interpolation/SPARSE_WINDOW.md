# Polynomial relations between two sparse windows

**PROPOSED structural theorem.** In the frozen-letter families of
[PR 229, Directions](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DIRECTIONS.md),
many products of digit indicators from two windows must be linearly
dependent. The conclusion concerns the digits alone. It gives an
obstruction to having maximal rank even at degrees where the number of
products can be exponentially smaller than the size of a hypothetical
family at the cube-root scale adjusted for the active density.

The [finite Lean proof](SparseWindowDet.lean) checks the interpolation
inequality and numerical comparisons. The application to ranks and
the elimination of the common state below are written mathematics.
There is no assumption on irrationality exponents.

## Statement

Let \(s\to\infty\), \(N=\lfloor\log_3 s\rfloor\), and
\(n=4N\). Use two consecutive windows, left and right, of n
departures each. On these dates a nonempty family has integer states
\(X_j\) in \([-Cs,Cs]\) for a fixed positive C. They are distinct
across the family at the shared date n. Suppose
\[
 2^{b_j}X_{j+1}=3X_j+d_j+w_j,\qquad 0\le j<2n,                    \tag{1}
\]
where the offsets \(d_j\) are common, \(w_j\) is a bit, and the
nonnegative integer windings \(b_j\) sum to \(n\log_2 3+O(1)\)
on each window. In particular the hypothesis holds on a common
rotation calendar. Frozen dates are allowed.

On each window separately, partition the bits into letters, each a
singleton or a triangle with at most three possible bit patterns.
For every unfrozen letter use one binary indicator per allowed pattern
other than a fixed reference pattern. A frozen letter has no indicator.
There are at most two indicators on a letter. Each bit is affine in
these indicators over the integers.

On a window with k indicators set \(d=\lfloor k/128\rfloor\).
Use all products of at most d indicators with at most one factor per
letter. Include the constant one. Write B for their number and use
subscripts L and R for the two windows. Each window may use a
different alphabet. Assume on both sides
\[
                  k\to\infty,\qquad k\le n/3.                      \tag{2}
\]
Take the \(B_L B_R\) products of one listed function on each side,
evaluated on all members of the family. Their rational rank is at most
\[
                   (1-10^{-7})B_L B_R                              \tag{3}
\]
for all sufficiently large s. Products forbidden by the local
alphabets have already been excluded before computing the bound.

For example, let \(k_L/n,k_R/n\to f\in(0,1/3]\). With
\(\gamma=\log_2 3\) and binary entropy \(H_2\),
\[
  \limsup\frac{\log(B_L B_R)}{\log s}
       \le \frac{8 f H_2(1/128)}{\gamma}<\frac f3.                 \tag{4}
\]
Indeed \(B\le\sum_{j\le d}\binom{k}{j}\le 2^{k H_2(1/128)}\)
by the binomial theorem with probabilities \(1/128,127/128\).
The exact comparisons \(H_2(1/128)<33/500\) and
\(\gamma>198/125\) are checked in Lean.

## Interpolation with one state factor

Fix one window and let \(x=X_n\) denote the state at the shared
date. In both applications the far endpoint y satisfies
\[
       y=(P/Q)x+c_0+\sum_j c_j W_j                                 \tag{5}
\]
with fixed rational coefficients, the indicators \(W_j\), and
coprime positive integers P and Q. On the left use (1) backwards to
get \(Q=3^n\). On the right use it forwards to get
\(Q=2^{\sum b_j}\). Both choices give
\(\log_2 Q=4\gamma N+O(1)\). Choose an integer
\(H\ge1\) bounding \(|x|\) with \(\log_2 H=\gamma N+O(1)\).

Append to the B products the functions x times a product of at most
\(d-1\) indicators. Let r be the rank of this enlarged list. Order
the rows \(x^a\prod_{j\in S} W_j\), \(a=0,1\), by increasing
\[
                     2(a+|S|)+a .
\]
Break ties arbitrarily. Retain a row whenever it increases rank, then
select r samples giving a nonzero square minor A. Every monomial of
strictly smaller weight than any retained row is in the span of
earlier rows. This includes monomials using different indicators
from the same letter, since these vanish. Restricting to the chosen
samples preserves the span identities.

Let \(R=\sum a\) and \(m=\sum |S|\) over retained rows.
Replacing x by y throughout gives another integer matrix. By (5)
its determinant is \((P/Q)^R\det A\). Indeed every extra term in
a row with \(a=1\) has no x and at most one additional indicator.
Repeated factors reduce by idempotence. The resulting triangular
change has diagonal \((P/Q)^a\). Consequently \(Q^R\mid\det A\).
Centering every indicator by subtracting \(1/2\) is a second
triangular change, with diagonal one. The centered entries in one row
have magnitude at most \(H^a 2^{-|S|}\). Hadamard's inequality gives
\[
           Q^{2R}\le (\det A)^2\le r^r(H^R/2^m)^2.                  \tag{6}
\]
The outer inequality is the conclusion of
`Collatz.SparseWindow.digit_bound`. The formal proof takes the
nonzero minor, greedy span condition and endpoint identity as inputs.
It constructs both changes of basis and proves the Hadamard bound by
orthogonalizing the rows over the rationals.

## Rank calculation

Let \(A_i\) count products of degree exactly i on this window and put
\(B'=\sum_{i<d}A_i\). Double-counting extensions by one indicator gives
\[
       (k-2i+2)A_{i-1}\le iA_i\le(k-i+1)A_{i-1}\qquad(1\le i\le d).
\]
Since \(d/k\to1/128\), the successive ratios \(A_{i-1}/A_i\)
are uniformly less than \(1/100\) for large k. In particular
\(\sum_{i\le d}(d-i) A_i=O(B)\). Also
\(B'/B\ge d/(k+1)\), by the upper extension bound at \(i=d\)
and \(B'\ge A_{d-1}\). Therefore
\[
        R\ge r-B,\qquad m+R\ge dr-O(B).
\]
The second inequality follows by summing the total degree shortfall
over the entire list, including the rows with a state factor.
Taking binary logarithms in (6) yields
\[
 (\log_2 Q-\log_2 H-1)(r-B)
        \le r(\tfrac12\log_2 r-d)+O(B).                            \tag{7}
\]
Use \(r\le 2B\), (2), (4)'s single-window binomial estimate, and
\(\log_2 Q-\log_2 H-1=3\gamma N+O(1)\). The ratio of
\(\frac12\log_2 r-d\) to the latter positive quantity has limsup
at most
\[
            \frac{(4/3)(33/1000-1/128)}{3(198/125)}
                  =\frac{403}{57024}.
\]
Thus \(\limsup r/B\le57024/56621\). The enlarged list loses
at least \(B/1500\) dimensions for large s, since
\[
       1+1/128-57024/56621>1/1500.                                 \tag{8}
\]

## Removing the common state

If the rank of the B digit rows alone on either side is at most
\((1-1/6000)B\), multiplication by each listed row on the other
side already proves (3). Otherwise consider the space U on each side
of functions F on the family, spanned in degrees at most \(d-1\),
for which xF is in the span of all B digit rows. To count U, map
the formal \(B'\) coefficients to x times their evaluation, modulo
the span of the B rows. Its kernel has dimension
\[
                B' -r+\operatorname{rank}(\text{digit rows}).
\]
When passing to evaluated F, the dimension loss is at most the rank
deficiency of the B rows. Thus the evaluated U has dimension at
least \(B+B'-r-2(B-\operatorname{rank}(\text{digit rows}))\).
By (8) the cutoff above therefore gives
\(\dim U\ge B/3000\) on both windows.

Take bases of the two spaces. For each basis element F on the left
and G on the right choose formal representatives for
\(F,xF,G,xG\) among the corresponding B rows. Form the formal
bilinear product difference
\[
                    (xF)\otimes G-F\otimes(xG).
\]
It vanishes when evaluated at the same member on both sides.
Evaluating instead at independent members i and j gives
\((x_i-x_j)F(i)G(j)\). The arrays \(F(i)G(j)\) are independent
by independence of the two bases. Multiplication by
\(x_i-x_j\) kills only arrays supported on the diagonal, since
the shared states are distinct. The dimension of the diagonal arrays
in this span is at most \(\min(\dim U_L,\dim U_R)\). Indeed the
nonzero columns of any one diagonal array are independent coordinate
vectors in \(U_L\), and every coordinate appearing anywhere in the
diagonal subspace gives such a vector. The same applies to rows.
Hence there are at least
\[
        \dim U_L\dim U_R-\min(\dim U_L,\dim U_R)
            \ge (1/3000^2-o(1))B_LB_R
\]
independent relations. This proves (3).

## Scope and replay

The theorem supplies a necessary algebraic constraint on the words of
a sufficiently sparse common family. The extra frozen sites in the
repeated-difference step of PR 229 are one source of sparse masks.
The theorem does not assert that both windows satisfy (2) in every
such family. Even when (2) holds, an upper bound on polynomial rank
alone gives no improvement at present to the known period bound.
The unresolved step is to exclude or exploit the relations in (3).

Use Lean 4.36.0 and the matching Mathlib, then run
`lean SparseWindowDet.lean` with Mathlib on the search path.
The axiom report for `digit_bound` is
`[propext, Classical.choice, Quot.sound]`, and for `constants` it is
`[propext]`.
