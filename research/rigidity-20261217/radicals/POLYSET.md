# One large set of dates for all tuples and polynomial tests

**Proposed conditional theorem.** Assume the rational-point Vojta
input of [Macro §4](MACRO.md) and use the ordered independence
theorem of [Past](../orbits/PAST.md). We keep the variable-height
setting of Macro. In particular
\(X_t=x_{\lfloor tH\rfloor}\) for \(0\le t\le L\) is a state on a
high shortcut segment, \(h_t=\lim H^{-1}\log_2 X_t>0\), and
\[
       X_t=U_t X_0+b_t=a_{st}X_s+b_{st}
\]
where the multipliers are rational units supported on 2 and 3.
All limits of sequences are along a nonprincipal ultrafilter.
Let k be the small field of normalized height zero, and take F
to contain k and all such units. Use \(\rho\) for normalized
log prime support, \(\lambda_\infty\) for scaled real log and g
for scaled log gcd of reduced numerators.

Take **any** Borel set G whose states are jointly algebraically
independent over F. One may use the large set supplied by Past.
There is a countable \(C\subset G\) such that **every finite tuple**
of distinct dates \(t_1,\ldots,t_m\) in \(G\setminus C\) has the
following property. Put \(x=(X_{t_1},\ldots,X_{t_m})\). For all
nonzero polynomials over k,
\[
 \begin{aligned}
       P(x)&\ne0,\\
       \rho(P(x))&=\lambda_\infty(P(x))
                              &&(P\text{ squarefree}),\\
       g(P(x),Q(x))&=0        &&(P,Q\text{ coprime}).
 \end{aligned}                                                    \tag{1}
\]
Only the countable removal uses the polynomial tests. Thus **all
the measure bounds for G persist**. No countability restriction is
necessary on the polynomial coefficients. A special consequence is
that for any such tuple the primes dividing the product of the
states exactly once have total log weight \(\sum_i h_{t_i}\) on this
scale. Indeed apply (1) to the squarefree monomial
\(\prod_i Y_i\) and bound the loss from exponents at least two by
twice the defect in log radical.

## 1. Covering all witnesses

The argument uses the arbitrary-degree estimate (1) of
[Polys](POLYS.md). Fix the tuple length m, an integer degree bound D,
a rational loss \(\delta>0\), and either the single or pair test.
For each violating tuple \(t\in G^m\) of distinct times choose one
witness or one pair. Take a loss of at least \(\delta\). For a
single witness this means
\(\rho(P(x))\le\lambda_\infty(P(x))-\delta\), since denominators
have log \(o(H)\). For the pair it means \(g(P(x),Q(x))\ge\delta\).
All chosen polynomials are nonconstant, and pair members are
linearly independent. Vanishing is excluded by the independence
assumption itself.

In the space of degree at most D polynomials over the scaled field
\(\mathcal L\), let \(W_t\) be the span of the chosen polynomials
after the invertible substitution
\[
                   Y_i\longmapsto U_{t_i}Y_i+b_{t_i}.
\]
Each variable is transformed by its **own** affine map. We claim
that apart from countably many tuples, the \(W_t\) are each
contained in some member of one countable family of subspaces
avoiding 1.

For completeness, work within a subspace containing 1, of
dimension \(r\ge2\), and choose \(n\ge r\) with
\[
             n\delta>2D(r-1)(m+1)\sup_{u\in[0,L]} h_u .
\]
Near each violating tuple s in that subcollection there cannot be
n arbitrarily close distinct witnessing tuples whose chosen first
rows are in general position in the subspace. In the pair case
allow any nonzero rational combination as first row, with rational
denominators cleared, and use an independent original row as second
one. This preserves coprimality and the gcd lower bound.
If such configurations exist arbitrarily close, transfer them to
the symbolic coordinates at s by
\[
                 Y_i\longmapsto a_{s_i t_i}Y_i+b_{s_i t_i}.
\]
The same invertible map carries all original pullbacks to these
rows and fixes 1. Every r first rows therefore span 1. The heights
of their coefficients and the companion coefficients tend to zero
as \(t\to s\), by Macro (2) in either orientation. The witness
values at the tuple of states at s remain unchanged. The diagonal
selection of Polys §2 now gives one configuration over k at that
tuple, with the same rank and divisibility tests and the required
loss. The coordinates at s are algebraically independent, so
Polys (1) gives a contradiction.

Take a maximal list in this neighborhood with all subsets of at
most r first rows independent. Each unselected \(W_t\) lies in the
span of at most \(r-1\) of them, as otherwise a rational combination
avoids this finite union of proper subspaces. The selected tuples
are singleton exceptions. Second countability applies on every
subcollection of the tuple space. Induction on r therefore proves
the claim, since a subspace of dimension one containing 1 contains
no witnesses.

## 2. Countably many anchors cost countably many dates

For each subspace in the countable family choose an
\(\mathcal L\)-linear functional \(\ell\) killing that subspace
with \(\ell(1)=1\). Collect the finitely many moments
\(\ell(Y^\alpha)\), \(|\alpha|\le D\), of every chosen functional,
and \(X_0\), as countable anchors A. For any covered tuple use a
chosen original witness P. Then
\[
       R_t(Z)=
          \ell_Y\!\left(P\left((Z_i+U_{t_i}(Y_i-X_0))_{i=1}^m
                                                       \right)\right)
\]
is over \(F(A)\), with the same top-degree part as P. It vanishes
at \(Z=(X_{t_i})_{i=1}^m\). All covered tuples thus become dependent
over \(F(A)\).

A family algebraically independent over F stays independent over
\(F(A)\) after removing at most countably many members. Indeed extend
it to a transcendence basis of \(\mathcal L/F\), and collect the
finitely many basis elements needed for algebraicity of each anchor.
The uncollected elements remain independent over the field of the
collected elements and the anchors. Remove the corresponding dates,
as well as the coordinates of every singleton exception above.
Taking a countable union over \(m,D,\delta\) and the two test types
proves (1).

## 3. Finite segments, without a prescribed list of shifts

For flat segments \(x_i=2^{hH+o(H)}\), Past supplies
\(|G|\ge L-h\). In general use any guaranteed lower bound \(b\)
for \(|G|\) along the given family of segments and ultrafilters.
Fix \(\epsilon,\delta>0\), a maximum tuple length and degree, and
a sequence \(\eta_H\to0\). There are sets of at least
\((b-o(1))H\) dates on which **every tuple of distinct dates
separated pairwise by at least \(\epsilon H\)** satisfies the
finite tests in Polys with tolerance \(\delta H\) and coefficient
log maximum \(\eta_H H\). The same set works across all those
tuple lengths, tests and shifts.

If this fails by a fixed margin on a subsequence, take an
ultrafilter there. Choose compact \(K\subset G\setminus C\)
of measure within half that margin of b or greater. For some fixed
neighborhood radius \(\tau>0\), all tests hold for all the indicated
tuples of dates normalized into the \(\tau\)-neighborhood of K,
on an ultrafilter-large set. Otherwise by diagonal selection take
violating tuples approaching K and pass to their coordinate limits.
The limiting dates belong to K and remain distinct by separation.
The additional displacements of \(o(H)\) steps induce invertible
affine changes over k by Macro (2). Thus the polynomial tests give
a violation of (1), using the degree and coprimality checks of
Polys §2. A fixed positive-radius neighborhood of K in the interval
is a finite union of intervals up to endpoints, so its sample dates
already contradict the presumed shortfall.

In particular, consider a flat segment of length \(N\gg H\) with
\(N/H\to\infty\). Fix any \(0<\epsilon<A\). There is a common set
of \(N-o(N)\) dates working for all tuples with separations at
least \(\epsilon H\) and diameter at most \(AH\). Indeed use the
preceding statement on disjoint windows of length \(\lfloor LH\rfloor\),
discarding an additional \(O(AH)\) dates at each window boundary.
The bounds hold uniformly on the windows by contradiction on
sequences. Let L tend to infinity after taking the sample limit.

## 4. When some dates are close

The finite statement admits a version with **no separation
condition**. Keep the same two bounds on length and degree and
the same coefficient and loss tolerances. Sort each tuple by date.
For any grouping into consecutive clusters, substitute into each
polynomial the actual affine expressions for the states relative
to the first state in their respective clusters, with a separate
indeterminate for each cluster. Test nonvanishing, squarefreeness
or coprimality of the resulting polynomial or pair over the
rationals, as appropriate. In this paragraph the zero polynomial
fails the squarefreeness test, and we require both pair members
nonzero.

Require the finite conclusion only when the corresponding
algebraic test survives **every** grouping whose clusters have
diameter at most \(\epsilon H\), for any fixed \(\epsilon>0\).
The same size bound then holds. In the compactness proof a limiting
tuple can now have repetitions. Group exactly those dates with
coincident limits. These are admissible clusters eventually along
the ultrafilter, and their affine expressions have coefficients
in k. Apply (1) to the distinct limiting dates after substitution.
Constants resulting from the substitution have scaled height zero
and cause no difficulty.

For example the log gcd conclusion holds for **all distinct pairs
of retained odd states**, regardless of separation within the
segment of length \(\lfloor LH\rfloor\). A later state expressed
as \(aX+b'\) relative to an earlier odd state has \(b'>0\) for
the ordinary positive dynamics, so the two linear polynomials
\(X,aX+b'\) are coprime. This also applies to nonzero fixed
odd signed c in place of 1, since the nonzero terms in the affine
correction then have the same sign. The analogous assertion on
a segment of length \(N/H\to\infty\) retains the diameter condition.
A general polynomial can fail after an identification, for
example the exact one-step affine equation. Thus some qualification
for close dates is necessary.
