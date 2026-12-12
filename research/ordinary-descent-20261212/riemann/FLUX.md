# Recovering the densities of escaping components from positive ternary traces

**Proposed written theorem.** Use [TERNARY_TRACE](TERNARY_TRACE.md),
[RECORD_CONES](RECORD_CONES.md) and [HARMONIC_PROFILE](HARMONIC_PROFILE.md),
including the signed transfer input stated there. The linear statistic
in the profile can be replaced by a family of nonlinear statistics.
Their **successive differences**, without averaging in the precision,
give all the positive atoms of the escape weights. Each difference
in the limit can also be evaluated by subtracting two absolutely
convergent, nonnegative sums at the infinite trace. These sums make
no reference to testing whether a given trajectory escapes.

This concerns the integer diagonal of the trit law. In particular,
the energies below differ from the depth moments integrated against
Haar measure. For related harmonic and survival identities see
[Weaver, paper 176 v1](https://rstation.ai/problems/collatz/papers/176).
The results do not determine whether the positive spectrum is empty.

## 1. Statement

Use the shortcut T, the odd map \(Sx=(3x+1)/2^{g(x)}\),
\(g(x)=v_2(3x+1)\), and \(\nu=\log2-\tfrac12\log3\).
Unless specified otherwise x and y range over **all positive odd
integers**, including multiples of three. Put
\[
 c(x)=\frac{3x}{3x+1},\qquad U_d(x)=\prod_{i<d} c(S^i x),
 \qquad U(x)=\lim_{d\to\infty}U_d(x).
\]
For general positive integers omit the initial even steps when
forming U. For each escaping component C put
\[
                  w_C=\nu\,d(U1_C),\qquad W=\sum_C w_C .
\]
Here d denotes ordinary natural mean over all positive integers.
The record estimate gives \(w_C>0\), and \(0\le W\le\nu\).

Write \(\rho_n(y)\) for the trit density at depth n, H for
its pointwise limit, and
\[
                   F_n(y)=\rho_n(y)/y,\qquad F(y)=H(y)/y.
\]
In particular \(F_0(y)=1/y\). The earlier notes imply
\[
 F_{n+1}(y)=\sum_{Sx=y} c(x)F_n(x),\qquad
 F(y)=\sum_{Sx=y} c(x)F(x),\qquad
                  F_n(y)\ll F(y)\quad(n\ge1).                    \tag{1}
\]
Indeed a gap g in the trit series is legal at y precisely when
\((2^g y-1)/3\) is an integer, in which case it is a positive
odd integer x with \(Sx=y\). The factor \(3\cdot 2^{-g}/y\)
is \(c(x)/x\). The limit recursion follows also by the
pointwise harmonicity in [POSITIVE_LIFT](POSITIVE_LIFT.md),
or by cutting the series at the first gap. For the uniform bound
use (2) of TERNARY_TRACE and \(H\gg 1\) on the units. Both sides
are zero at a multiple of three for \(n\ge1\).

Let \(\Phi:[0,\infty)\to[0,\infty)\) be convex and Lipschitz
with \(\Phi(t)=O(t^p)\) at zero for some \(p>1\). Put
\[
 \begin{split}
 E_n(\Phi)&=\sum_y\Phi(F_n(y)),\\
 B_\Phi(y)&=\Phi(F(y))-\sum_{Sx=y}\Phi(c(x)F(x)),\\
 D_\Phi(x)&=\Phi(F(x))-\Phi(c(x)F(x)).
 \end{split}
\]
All sums in the following identity are finite, and the brackets
defining \(B_\Phi,D_\Phi\) are nonnegative:
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\left(E_{n+1}(\Phi)-E_n(\Phi)\right)
         =\sum_y B_\Phi(y)-\sum_x D_\Phi(x)
         =\sum_{C\ {\rm escaping}}\Phi(w_C).}                     \tag{2}
\]
The profile also gives the exact first-order balance
\[
                      \sum_x (1-c(x))F(x)=\nu-W.                 \tag{3}
\]
In (2) the term at y measures merging of different inverse
branches. The term at x measures the loss at the edge going to
\(Sx\). Every bounded component contributes zero to their
difference, regardless of any long nearly neutral cycle on it.

For any \(p>1\) use \(t^p\) on \([0,1]\) and its linear tangent
on \([1,\infty)\). Then (2) gives \(\sum_C w_C^p\) exactly,
since every \(w_C\le\nu<1\). In particular sublinear growth of
one such energy is equivalent to absence of escaping components.
The linear extension avoids any need to bound the individual
values \(H(y)/y\) on unknown cycles with multipliers close to one.
Another choice is
\[
 \Phi_z(t)=\frac{t^2}{1+zt}\quad(z>0),\qquad
       \sum_C\Phi_z(w_C)=\int_{[0,\nu]}
                   \frac{1}{1+zt}\,d\!\left(\sum_Cw_C^2\delta_{w_C}\right)(t).
                                                                    \tag{4}
\]
Thus the differences recover a Stieltjes transform of a finite
measure, determining all the positive weights including their
multiplicities. Indeed derivatives at zero give the moments of
this compactly supported measure. The power sums with integral
\(p\ge2\) alone already give the same moments.

## 2. Total loss

Let \(J_n=\sum_y(F_n(y)-1/y)\), summed in increasing y.
This converges at every finite n by periodicity and the mean one
of the trit density on odd integers. By HARMONIC_PROFILE (1)
with \(\phi=1\), letting the upper bound tend to infinity after
using uniformity there,
\[
                             J_n/n\longrightarrow W .
\]
For a fixed n put \(D_n=\sum_x(1-c(x))F_n(x)\), finite by the
bound \(\rho_n\le3^n\). We claim
\[
                        J_{n+1}-J_n=\nu-D_n .                    \tag{5}
\]
By (1) it suffices to take the limit of
\[
       \sum_x F_n(x)\big(1_{Sx\le X}-1_{x\le X}\big).
\]
In the class \(g(x)=g\), of density \(2^{-g-1}\) among all positive
integers, the first cutoff becomes \(x\le(2^g X-1)/3\).
At any fixed g, periodicity in the coprime trit coordinate gives
the limit \(2^{-g-1}(g\log2-\log3)\). To justify summation in g,
the positive part for \(g\ge2\) is bounded by
\(C_n[(1+g)2^{-g}+1/X]\) by summation on that one progression.
For \(g\ge2\) its smallest positive member is at least
\((2^g-1)/3\), from \(2^g\mid3x+1\). Thus for \(2^g>X\)
the same summation uses \(O_n(2^{-g})\) in place of \(O_n(1/X)\).
These bounds are summable uniformly in \(X\ge1\).
The resulting sum of the limits is \(\nu\), proving (5).

It follows by averaging that \(D_n\) has Cesàro limit \(\nu-W\).
Fatou applied to the nonnegative terms of those averages gives
\(\sum_x (1-c(x))F(x)\le\nu-W\). The domination in (1)
then gives ordinary convergence by dominated convergence, proving
(3). In particular \(\sum_x D_\Phi(x)<\infty\) by the Lipschitz
bound.

## 3. Where \(F(y)\) can stay large

Call y periodic only if \(S^k y=y\) at some positive k. The
following statements concern the **nonperiodic** integers, which
also include all the paths leading strictly into a cycle.

* On the odd trajectory from any odd x in an escaping component C,
  \[
                        F(S^t x)\longrightarrow w_C .             \tag{6}
  \]
* On the nonperiodic integers every positive cluster value as
  \(y\to\infty\) is a \(w_C\). More precisely, for each
  \(\epsilon>0\), all but finitely many nonperiodic y with
  \(F(y)>\epsilon\) belong to a finite union of forward escaping
  trajectories.
* For any nonperiodic y,
  \[
                  \sup_{S^d x=y} F(x)\longrightarrow0
                           \qquad(d\to\infty),                    \tag{7}
  \]
  using zero on an empty set.

Here are the details. With \(L_i=\sum_{j<i}g(S^j x)\) let
\[
 E_d^*=\{x:22L_i-35i\le0\ (1\le i\le d)\},\qquad
 E^*=\bigcap_d E_d^*.
\]
In the record notation \(E^*\) consists of the odd terminal roots.
Use \(\Lambda\) for the bounded trit mass of the strict kernel.
The limit form of the cut decomposition in TERNARY_TRACE (5),
as in HARMONIC_PROFILE (3), is
\[
              F(y)=\sum_{d\ge0}
              \sum_{\substack{S^d x=y\\x\in E_d^*}}
                           \frac{U_d(x)\Lambda(x)}x .            \tag{8}
\]
The same x cannot occur twice when y is nonperiodic.

Fix a small \(\kappa\in(0,1/8)\).
The set of x admitting a summand at
\(d\ge\kappa\log_2 x\), over all y together, has finite reciprocal
sum. In fact take \(m=\lfloor\kappa\log_2 X\rfloor\) in each
octave \(X\le x<2X\). The first m shortcut bits must have at
least \(22m/35\) ones since \(L_d\ge d\ge m\) and the maximum
between consecutive odd sites occurs at an endpoint. The parity
bijection and binomial upper tail bound the number in the octave
by \(O(X^{1-c_0})\) for some \(c_0>0\).

The other summands together contribute \(o(1)\) as \(y\to\infty\).
Indeed their shortcut duration l satisfies
\(l=L_d\le35d/22<2\kappa\log_2 x\).
Now \(x\le2^l y\), so \(l\le3\kappa\log_2 y\).
For any such duration at most \(2^l\) integers can map to y,
and each has \(x\ge2^{-l}y\) since \(Tz\le2z\).
The total is \(O(y^{6\kappa-1})\).

Thus on nonperiodic targets the long summands are dominated by
one summable sequence indexed by x. For fixed x outside \(E^*\)
they vanish as \(y\to\infty\), since there are only finitely many
permitted d. A bounded trajectory also supplies only finitely many
targets. On taking y along an escaping trajectory in C, every x
in \(C\cap E^*\) eventually supplies its one summand with
\(d\to\infty\). Other components contribute nothing. Dominated
convergence gives the limit
\(\sum_{x\in C\cap E^*}U(x)\Lambda(x)/x=w_C\) by
RECORD_CONES (19). This proves (6). Truncating the summable
sequence to finitely many x proves the second assertion and hence
the cluster value claim. Finally only finitely many members of
any one forward trajectory can have a fixed nonperiodic y in
their future. Each such member has only one possible depth d.
This proves (7).

## 4. Balance on each component

For nonnegative \(v_i\), with \(\sum_i v_i<\infty\), put
\[
                   K_\Phi(v)=\Phi(\sum_i v_i)-\sum_i\Phi(v_i).
\]
This is nonnegative and nondecreasing in each input by convexity
and \(\Phi(0)=0\). The finite properties pass to summable families
by continuity. Hence \(B_\Phi\) in (2) is nonnegative by (1).

First take a nonperiodic y. The sets of sources \(S^d x=y\)
are disjoint in d. By (1), iteration and the uniform boundedness
of the reciprocal sum on simple shortcut segments from
RECORD_CONES §1,
\[
            F(y)=\sum_{S^d x=y}U_d(x)F(x),\qquad
                         \sum_{S^d x=y}F(x)\ll F(y).              \tag{9}
\]
Indeed \(U_d(x)\) is bounded below by an absolute positive
constant on these segments, which cannot repeat any state before
reaching y. Thus all sums at bounded depth are finite.
Telescope the definition of \(B_\Phi\) through depths \(0\le d<n\).
Writing \(x\leadsto y\) for reaching y at some nonnegative date,
the result as \(n\to\infty\) is
\[
 \sum_{x\leadsto y} B_\Phi(x)=\Phi(F(y))+
                     \sum_{x\leadsto y,\ x\ne y}D_\Phi(x).        \tag{10}
\]
In fact the omitted boundary at depth n in the finite identity
is \(-\sum_{S^n x=y}\Phi(c(x)F(x))\), tending to zero by (7),
(9) and \(\Phi(t)=o(t)\) at zero.

In an escaping C exhaust the component by the increasing sets
of sources reaching \(y=S^t x_0\) for one representative \(x_0\).
The excluded term at y in (10) tends to zero by summability of
\(D_\Phi\). Equation (6) proves that on C the sum of \(B_\Phi\)
is finite and exceeds the sum of \(D_\Phi\) by \(\Phi(w_C)\).

In a bounded component let P be the odd cycle. Each source
outside P reaches a unique \(y\notin P\) with \(Sy\in P\).
Apply (10) to those y and add. The sum of \(\Phi(F(y))\)
over these y is finite, since the sum of \(c(y)F(y)\)
is bounded by \(\sum_{v\in P}F(v)\) and \(c(y)\ge3/4\).
Subtracting the sum of \(D_\Phi\) off the cycle leaves exactly
\(\sum_{y\notin P,\ Sy\in P}\Phi(c(y)F(y))\).
On P itself the difference of the sums is the negative of this
quantity by the definition of \(B_\Phi\). This gives zero for
each bounded component. Summing over components proves
finiteness and the right equality in (2), using
\(\sum_C w_C\le\nu\).

## 5. The limit of first differences

Since \(\rho_n\le3^n\), every \(E_n(\Phi)\) is finite.
With \(v_{n,x}=c(x)F_n(x)\), subtract successive energies using
(1) to get exactly
\[
 E_{n+1}(\Phi)-E_n(\Phi)=
 \sum_y K_\Phi((v_{n,x})_{Sx=y})-
 \sum_x\big(\Phi(F_n(x))-\Phi(v_{n,x})\big).
\]
Let \(C_0\) be the uniform domination constant in (1).
The first summands for \(n\ge1\) are dominated by
\(B_\Psi(y)\) with \(\Psi(t)=\Phi(C_0 t)\), by monotonicity of
\(K_\Phi\). This majorant was just proved summable. Convergence
in each row follows also from (1) and the Lipschitz bound. For
the second sum the summable majorant is a constant times
\((1-c(x))F(x)\) by (3). This proves the left equality in (2).

## What would suffice

For example at \(p=2\), with the stated linear extension, the
single inequality \(\sum_y B_\Phi(y)\le\sum_x D_\Phi(x)\) would
exclude escape. Each sum is absolutely convergent. Reordering
their defining terms **after separating the differences**
would require extra justification, because individual
\(\Phi(F(y))\) need not be summable. In fact a single escape
would force nonsummability by (6). A proof of the inequality
independent of this interchange is missing. Nor would the
inequality exclude additional positive cycles.

