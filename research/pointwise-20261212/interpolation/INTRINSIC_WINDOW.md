# Rank loss relative to the individual window ranks

**PROPOSED strengthening of [Sparse Window](SPARSE_WINDOW.md).** Use its
notation. Write \(R_L,R_R\) for the actual ranks of the two digit lists
on the family. If the number of members tends to infinity, then under
the same assumptions the products of the two lists have rank at most
\[
                         (1-1/5000000)R_L R_R.                     \tag{1}
\]
This still detects a loss if the two lists already satisfy many
separate identities. A second result below handles the multiplier
given by an arbitrary intervening gap in a sparser regime.

The determinant inequality used here is the checked lemma
`Collatz.SparseWindow.digit_bound`. The [second Lean file](IntrinsicWindow.lean)
checks the finite scalar inequalities and numerical comparisons.
The rank arguments are on paper.

## Multiplication by an endpoint state

Use one window of length \(n=4N\), with k indicators and
\(d=\lfloor k/128\rfloor\) as before. Let \(V_j\) be the rational
space of functions on the family spanned by digit products of degree
at most j. Put \(R=\dim V_d\), \(S=\dim V_{d-1}\). The following
estimate uses a more general setup that allows several endpoint
states. Fix a positive integer J. Suppose there are integer functions
\(x_i,y_i\) on the family, \(1\le i\le J\), each satisfying
\[
 y_i=(P_i/Q_i)x_i+c_{i0}+\sum_{j=1}^k c_{ij}W_j,\qquad |x_i|\le H.
\]
Here the \(W_j\) are the **same** k binary functions in each
presentation. They can include auxiliary bits. The positive integers
\(P_i,Q_i\) are coprime, the c coefficients are rational, and
\[
 \log_2 H=\gamma N+O(1),\quad
 \log_2 Q_i=4\gamma N+O(1),\quad k\to\infty,\quad Jk\le 4N/3.
\]
Let
\[
 U=\{F\in V_{d-1}: x_i F\in V_d\text{ for every }i\}.
\]
Then for all sufficiently large N,
\[
                              \dim U\ge R/2000.                     \tag{2}
\]

First, \(S\ge R/129\) for large k. To see this, greedily select
independent digit monomials in increasing degree with a lexicographic
tie break on indicator vectors. The selected supports are closed under
taking subsets. Indeed if deleting a variable from a selected product
gave a linear combination of earlier products, multiply back by the
deleted variable. Idempotence reduces repeated factors. An equal-degree
term without a repeated factor preserves the lexicographic comparison.
This contradicts selection. Thus the d immediate predecessors of each
of the \(R-S\) selected degree-d supports occur among the S earlier
supports. Each can have at most \(k-d+1\) degree-d extensions.
It follows that \(d(R-S)\le (k-d+1)S\), as needed.

For one i put
\[
 E_i=\dim(V_d+x_iV_{d-1})-R,\quad
 h=\min_i\log_2(Q_i/H),\quad t=\tfrac12\log_2(2R).
\]
Select a greedy minor as in Sparse Window. It has size \(R+E_i\).
If P selected rows contain the state, then \(P\ge E_i\).
Among the remaining \(R+E_i-P\) rows at most S have degree below d.
The number m of selected digit factors therefore satisfies
\[
          m\ge d(R+E_i-P-S),\qquad hP+m\le (R+E_i)t.
\]
The second inequality is (6) of Sparse Window. Using \(h\ge d\)
gives
\[
                 (h-t)E_i\le(t-d)R+dS.                            \tag{3}
\]
Sum over i. With \(E=\sum_i E_i\), \(t'=Jt\), \(d'=Jd\), reducing
the left coefficient to \(h-t'\) gives
\[
                  (h-t')E\le(t'-d')R+d'S.                         \tag{4}
\]
Since \(R\le\sum_{j\le d}\binom{k}{j}\), the entropy estimate in
Sparse Window gives \(t\le 33k/1000+1/2\). Also
\(h=3\gamma N+O(1)\). Hence \(t'+d'\le h\), \(t'<h\), and
\[
 \limsup\frac{130t'-128d'}h
 \le\frac{(4/3)(130\cdot33/1000-1)}{3(198/125)}
 =\frac{52640}{57024}<\frac{93}{100}.
\]
It follows from (4) and \(129S\ge R\) that
\[
 129(h-t')(S-E)\ge(h-130t'+128d')R\ge 7hR/100.
\]
In particular \(S-E\ge R/2000\). Each map
\(F\mapsto x_i F\bmod V_d\) on \(V_{d-1}\) has rank \(E_i\).
Their common kernel has dimension at least \(S-E\), proving (2).

## Two adjacent windows

Apply (2) with \(J=1\) separately to the left and right windows,
with common state x at their junction. Now use the bilinear argument
from Sparse Window on bases of the two **evaluated** digit spaces.
In their tensor product the independent pairs of bases of
\(U_L,U_R\) give the relations
\[
                        (xF)\otimes G-F\otimes(xG).
\]
The dimension of their span is at least
\(\dim U_L\dim U_R-\min(\dim U_L,\dim U_R)\), by evaluating on
independent members and bounding the dimension supported on the
diagonal. Their products on the family vanish.

Both R values tend to infinity. In fact each window's indicator word
determines x, since two identical words force the difference of
the shared states to be divisible by Q, which exceeds \(2H\).
Distinct states give distinct words. Projecting the word vectors on
a maximal linearly independent selection of indicator columns
preserves distinctness, so the number of words is at most \(2^R\)
when \(d\ge1\). Thus the loss relative to \(R_LR_R\) is at least
\(1/2000^2-o(1)\), proving (1).

## One omitted interval

Allow an arbitrary gap between the two windows of length \(4N\).
Use the **combined** indicator pool of the two outer windows,
with \(k\le 2N/3\), \(k\to\infty\), and total degree
\(d=\lfloor k/128\rfloor\). The gap bits are excluded from the
pool. Write \(x_1,x_2\) for the states at the near ends of the
two windows, so the gap runs from \(x_1\) to \(x_2\).
If it satisfies the common recurrence of Sparse Window, its carry
after removing the common translation is an affine function
\[
                            Z=a x_1+b x_2+c.
\]
In fact a and b may use the powers of three and two given by the
whole gap. Use (2) with \(J=2\) by iterating outwards from the two
near ends. This gives
\[
              \dim(V_d+Z V_{d-1})\le R+S-R/2000.                  \tag{5}
\]
Indeed the map \(F\mapsto ZF\bmod V_d\) on \(V_{d-1}\)
kills U. For a one-date gap, Z can be taken to be the omitted bit.
This bound also applies when the outer indicators themselves obey
arbitrary additional restrictions.

The above bounds concern polynomial ranks. They leave open how to
deduce a sufficiently strong reduction in the number of trajectory
words. To replay the scalar inequalities use Lean 4.36.0 and matching
Mathlib with `lean IntrinsicWindow.lean`. The first two reported
axiom sets are `[propext, Classical.choice, Quot.sound]`, and the
last is `[propext]`.
