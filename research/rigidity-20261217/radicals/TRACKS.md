# Simultaneous columns at unrelated lags

**Proposed theorem.** This note uses only the classical p-adic Subspace
Theorem, §2 of [MACRO](MACRO.md), and elementary algebra. It treats
linear combinations and higher-degree polynomial tests across several
flat segments of the same trajectory, or even segments of different
trajectories. No restriction is placed on the lags between them.
Unlike MACRO, the coefficient field here may include countably many
chosen parameters but does not automatically include all the units.

Use the scaled field \(\mathcal L\), small field k, S, local logs,
and binary scale H of MACRO. Consider m segments of shortcut length
\(\lfloor LH\rfloor\) satisfying uniformly
\[
                  x_{ij}=2^{h_i H+o(H)},\qquad h_i>0.
\]
Write \(X_i(t)=x_{i,\lfloor tH\rfloor}\). Assume
\[
       \lambda_\infty\left(\sum_{i=1}^m q_i X_i(0)\right)>0
              \quad\text{for every nonzero }q\in k^m.               \tag{1}
\]
For example, different positive \(h_i\) suffice. More generally the
states can have the same order, even with differences much smaller
than that order.

**Theorem.** Form the coefficient field
\[
           K_t=k(\mathcal Z,W_j(t),R_l(t):j,l\ge1),
\]
where \(\mathcal Z\subseteq\mathcal L\) is any countable list, the
\(W_j(t)\in\mathcal L^*\) and \(R_l(t)\in\mathcal L\) are any
countable lists with
\[
 h(W_j(t)/W_j(s))\to0,\qquad h(R_l(t)-R_l(s))\to0
                                  \quad\text{as }t\to s .
\]
In particular one may include the common unit \(V_t\) of §1, the
true multipliers \(U_i(t)\), and any countably many powers
\(2^{\lfloor\alpha tH\rfloor},3^{\lfloor\beta tH\rfloor}\).
Then
\[
 \boxed{\quad
   \int_0^L \bigl(m-\operatorname{trdeg}_{K_t}
                    K_t(X_1(t),\ldots,X_m(t))\bigr)\,dt
       \le\sum_{i=1}^m (h_i-\nu_3 X_i(0)).
 \quad}                                                           \tag{2}
\]
The same estimate holds in the abstract setting of §1. A sublist of
tracks satisfying (1) gives the corresponding lower bound for the
rank of the whole column. Section 5 gives a finite consequence at
scales much longer than H.

## 1. Common multiplier

Put \(V_t=3^{\lfloor tH/\gamma\rfloor}2^{-\lfloor tH\rfloor}\).
All its normalized real logs are zero. By (2) of MACRO the true unit
multiplier \(U_i(t)\) of each track satisfies
\(\kappa_i(t)=V_t/U_i(t)\in k^*\). Thus the column
\(Y_i(t)=\kappa_i(t)X_i(t)\) has the same transcendence degree as the
original. For either orientation of \(s,t\), set
\[
 a_{st}=V_t/V_s,\qquad b_{st}=Y(t)-a_{st}Y(s).
\]
We have \(h(a_{st})=|t-s|\), \(h(b_{st,i})\le|t-s|\) and
\(\lambda_\infty(b_{st,i})\le0\). For \(s\le t\) the increments have
\(\nu_2 b_{st,i}\ge-(t-s)\) and \(\nu_3 b_{st,i}\ge0\). All Y and b
are integral away from S up to small denominators and the Y have
\(\nu_2,\nu_3\ge0\). Indeed the normalization factors are in k, so the
forward assertions follow from MACRO and the reverse height bound
follows by multiplying by \(-1/a_{st}\) and interchanging the two
finite places in the denominator bound.

Only these properties, (1), and \(\lambda_\infty Y_i(0)=h_i\) are
needed. In particular one may replace the normalized column by
any fixed k-linear combinations whose initial column satisfies (1).

## 2. Nearby algebraic relations force cheap directions

First suppose the anchors are finite lists \(z,W(t),R(t)\).
Fix a degree bound D and let \(I_t^D\) be the k-space of polynomials
in \(y_1,\ldots,y_m\) and variables \(z,w,r\) for the anchors, of
total degree at most D, vanishing at \((Y(t),z,W(t),R(t))\).
Use the same symbol z for its variables. Alongside the homothety
in §1 use the simultaneous substitution
\[
       w_j\mapsto A_j w_j,\quad r_l\mapsto r_l+B_l,\qquad
       A_j=W_j(t)/W_j(s),\quad B_l=R_l(t)-R_l(s),
\]
fixing z. Let
\[
 T_t^D=\{w\in k^m:\ (\sum_i w_i\partial_{y_i}) I_t^D
                                           \subseteq I_t^D\},
 \qquad e_D(t)=m-\dim T_t^D .
\]
We show that \([0,L]\) splits into countably many Borel pieces on
each of which \(e_D\) is constant and every two times \(s<t\) satisfy
\[
 \dim_k\operatorname{span}\{b_{st,1},\ldots,b_{st,m}\}
                 \pmod {\,k+k a_{st}}\ \le\ m-e_D(s).               \tag{3}
\]
Here the dimension is that of the image in the quotient vector space.

The dimension of \(I_t^D\) is Borel. In fact the locus where it is at
least j is closed. Given a converging sequence, change each polynomial
basis to the limiting tuple by these simultaneous changes. Degrees
are preserved and the coefficient heights tend to zero since the
changes have heights tending to zero. Independence of the j rows is
preserved over \(\mathcal L\). At the sample level take j independent
relations with coefficient log heights at most \(H/n\), for n tending
to infinity along the ultrafilter by diagonal selection as in
MACRO §6. Thus there are j independent k-relations at the limit.

Fix s in a stratum of constant dimension. For t in the same stratum
sufficiently near s, simultaneous substitution with
\(y\mapsto a_{st}y+b_{st}\) carries \(I_t^D\) onto \(I_s^D\) after extension of scalars to
\(\mathcal L\). For the inclusion, choose a basis of the k-span of
the evaluated monomials at s from among those monomials. Any nonzero
relation on these basis elements with coefficients in \(\mathcal L\)
has maximum normalized coefficient height bounded below by a positive
constant depending on s and D. Otherwise the same sample-level
diagonal selection gives a nonzero k-relation. The coefficients of
each substituted basis polynomial from \(I_t^D\), after reduction
to those monomials by the fixed k-linear expressions, have heights
tending to zero as \(t\to s\), by §1 and the hypotheses on the anchors. As the evaluation vanishes, all reduced coefficients are
zero for t sufficiently close. This proves inclusion, and the
dimensions give equality.

Cover each stratum by countably many such neighborhoods using second
countability. Within each neighborhood intersected with its stratum
the same equality holds for **any** two times by composition of the
affine substitutions. Translation direction spaces coincide because
the linear part is a scalar. Taking successive set differences gives
the claimed partition, including measurability of \(e_D\).

To see (3), write \(a=a_{st}\), \(b=b_{st}\), \(s\ne t\).
The substitution identifies the two polynomial spaces over
\(\mathcal L\). Apply any k-derivation \(\partial\) of \(\mathcal L\)
to the coefficients of the substituted polynomial for \(P\in I_t^D\),
then substitute the inverse. Since \(I_s^D\) is defined over k, the
following operator preserves \(I_t^D\otimes_k\mathcal L\):
\[
  \mathcal D_\partial=
       \left(\frac{\partial a}a y+\partial b-
                    \frac{\partial a}a b\right)\cdot\nabla_y
      +\sum_j\frac{\partial A_j}{A_j}w_j\partial_{w_j}
      +\sum_l(\partial B_l)\partial_{r_l}.
\]
Here the operator differentiates polynomial variables only. As
\(h(a)>0\), a is transcendental over k. Some such derivation has
\(\partial a=a\), by a transcendence basis and separability. Hence
the k-linear equations for a vector v and scalars \(\alpha_j,\beta_l\)
such that
\[
       (y+v)\cdot\nabla_y+\sum_j\alpha_j w_j\partial_{w_j}
                               +\sum_l\beta_l\partial_{r_l}
\]
preserves \(I_t^D\) are consistent and admit a solution over k.
Take its commutator with \(\mathcal D_\partial\) for any \(\partial\).
All anchor components commute. The result is a pure y-translation
in direction
\[
      \frac{\partial a}a v-\partial b+\frac{\partial a}a b
                =-a\partial((b+v)/a)\in T_t^D\otimes_k\mathcal L.
\]
Consequently every k-linear row annihilating \(T_t^D\) sends
\((b+v)/a\) into k, since the common constants are relatively
algebraic over k and k is relatively algebraically closed.
This proves (3).

Finally \(T_t^D\) decreases with D. Its eventual value is a space
of dimension at most the transcendence degree of \(Y(t)\) over \(K_t\).
Indeed all these directional derivatives preserve the full ideal,
so give derivations of \(K_t(Y(t))\) over \(K_t\). A k-independent
basis of directions stays independent over that field as is seen
on the coordinate functions. Thus the increasing limit of \(e_D(t)\)
bounds the integrand of (2) from above.

## 3. Choosing the unit shifts

The following detail permits the weak hypothesis (1). Let
\(\mathcal F\) be the field over k generated by all \(V_t\) for
\(t\in\mathbb R\), using the same formula at negative t. Its nonzero
elements have real log zero by MACRO §2, including quotients, since
products of the V are in \(k^* V_{\sum t}\).
Consequently the quotient
\[
                \mathcal L/\{f:\lambda_\infty(f)\le0\}
\]
is a vector space over \(\mathcal F\). The classes of \(Y_i(0)\)
are k-linearly independent in it.

There is a finite-dimensional rational subspace
\(W\subset\mathbb R\) such that these classes stay independent over
\(k(V_t:t\in P)\) for **every** rational subspace P with \(P\cap W=0\).
To see this, express the classes in a basis of their \(\mathcal F\)-span.
The finite coefficient matrix uses only finitely many unit times.
Take W to be their rational span. The columns of the matrix are
independent over k. They stay independent over \(k(V_t:t\in P)\),
since any distinct monomials \(V_t\) for t in P are linearly
independent over \(k(V_t:t\in W)\). Indeed clearing a common
denominator gives a sum with distinct times \(t+w\), and MACRO §2
applies. This proves the assertion.

## 4. Counting the price of the directions

For a fixed D, choose finitely many intervals \([s,t]\) with disjoint
interiors and endpoints in a common piece of §2 for each interval.
Require all their positive endpoints and a further endpoint
\(L'\le L\) above them to be rationally independent modulo W.
Complete the intervals to a partition of \([0,L']\) by gaps.
For a chosen interval set \(d_{st}=e_D(s)\), and for a gap set
\(d_{st}=0\). Use (3) to take at most \(m-d_{st}\) labels from its
nonzero increments so that all increments are linear combinations
of those labels and \(1,a_{st}\) over k. Each label b satisfies
\(0\le c(b)\le h(b)\le t-s\).

Use the vector identity
\[
              Y(L')/V_{L'}=Y(0)+\sum_{[s,t]} b_{st}/V_t.
\]
As in MACRO §3, take monomial boxes \(\mathcal A_n\subseteq\mathcal C_n\)
in lifts of a group basis of the partition units modulo k, with
cardinality ratio tending to one and the larger box containing the
smaller shifted by every \(1/V_t\) up to k-factors. Form the list
\[
         M Y_i(0),\quad M,\quad M b
               \qquad(M\in\mathcal C_n,\ 1\le i\le m,
                          \ b\text{ any label}).
\]
First select a basis of the terms of the last two kinds. All have
real logs at most zero. By §3 **all** first terms can then be
adjoined independently, since the rational span of the endpoint
times meets W trivially. Replace \(M Y_i(0)\) for
\(M\in\mathcal A_n\) by \(M Y_i(L')/V_{L'}\) at two alone. This
remains a basis since all changes belong to the first selected span.
The three-place estimate gives, after taking \(n\to\infty\),
\[
      m L'\le\sum_i(h_i-\nu_3 Y_i(0))
                  +\sum_{[s,t]}(m-d_{st})(t-s).
\]
Thus \(\sum d_{st}(t-s)\le\sum_i(h_i-\nu_3 Y_i(0))\).

Such sums can approach or exceed the integral of \(e_D\) up to
arbitrarily small error. Retain finitely many pieces of the Borel
partition and pairwise disjoint compact subsets of them in \((0,L)\)
missing arbitrarily little measure. Choose disjoint open neighborhoods
inside \((0,L)\) and subdivide by a sufficiently fine finite grid so
that each occupied cell meets just one compact set. Discard cells
meeting it in a set of measure zero. Within each remaining cell take
endpoints in the set arbitrarily near the two ends of its essential
range, avoiding the countable rational span of W and all previously
chosen times. This captures at least its measure up to the prescribed
error. Finally choose \(L'\) above all of them with the same avoidance.

Let \(D\to\infty\) and then exhaust the countable anchors by finite
lists. The ranks are Borel. Indeed for a finite sublist the relative
rank is the difference of two ranks over k, with and without the
column. Each is Borel by the closed relation test at fixed degree
above on all coordinate sublists. Monotone convergence proves (2).

## 5. Consequences on a much longer time scale

For a fixed degree bound D, take any fixed number of additional rational
anchors of log heights \(O(H)\), possibly chosen anew at every scale.
Call a column exceptional if it satisfies any polynomial relation of
total degree at most D in the column and the anchors, with integer
coefficient log maximum \(\le\eta_H H\), \(\eta_H\to0\), which remains
a nonzero polynomial in the column upon evaluation of the anchors.
Assume the following uniform version of (1) for some fixed \(a>0\),
for all sufficiently large scales:
\[
 \left|\sum_i q_i x_{i0}\right|\ge2^{aH}
      \qquad(0\ne q\in\mathbb Z^m,\ \max_i |q_i|\le2^{aH}).          \tag{4}
\]
Then the number of exceptional columns in the window is at most
\[
                         (\sum_i h_i+o(1))H .
\]
Indeed choose any ultrafilter realizing a putative larger limit.
The compact set of limiting normalized exceptional times along the
ultrafilter is contained in the rank-defect set of (2). At a limit
time the exceptional columns differ from the limiting column by
invertible affine substitutions with multipliers and translations in
k, by §1, and the polynomial remains nonzero. To justify the counting
step, every open neighborhood of that compact set contains all the
normalized exceptional times on an ultrafilter-large set by compactness.
Use finite unions of intervals and outer regularity, or take the empty
case separately. This proves the bound. One can replace (4) by its
equivalent sequential condition that every nonzero integer row of log
size \(o(H)\) has strictly positive lower limiting log size after
evaluation and division by H.

In particular suppose the m tracks stay uniformly flat through
\(N=N_H\) steps with \(N/H\to\infty\). If (4) holds at all window
starts with one fixed a, the proportion of exceptional columns tends
to zero. Partition into windows of length \(\lfloor LH\rfloor\) and
a remainder, apply the window bound uniformly by the same subsequence
argument, then let \(L\to\infty\). The same conclusion holds if the
starts failing (4) are \(o(N)\), by averaging over all shifts of the
partition. No upper bound on N or on the lags between the tracks
is required. Verifying (4) is a separate question in any application.
