# Full radicals for all adaptive squarefree polynomials

**Proposed conditional theorem.** Use the rational-point Vojta inequality of
[Macro §4](MACRO.md), the setting and separation hypothesis of
[Forms §1](../orbits/FORMS.md), and [Tracks](TRACKS.md).
The degree bound D is arbitrary and fixed. Logarithms are binary.

In the conclusion of Forms replace the affine tests by **all** nonconstant
integer polynomials of total degree at most D and coefficient log maximum
at most \(\eta_H H\), with \(\eta_H\to0\). Replace nonproportionality by
coprimality over \(\mathbb Q\), and require squarefreeness over
\(\mathbb Q\) in the radical test. More precisely, at all but at most
\((\sum_j h_j+o(1))H\) dates, simultaneously for all these choices,
\[
 \begin{split}
     P(x_i)&\ne0,\\
     \log\operatorname{rad}(|P(x_i)|)
       &>\log|P(x_i)|-\delta H \qquad(P\text{ squarefree}),\\
     \log\gcd(|P(x_i)|,|Q(x_i)|)
       &<\delta H \qquad(P,Q\text{ coprime}).
 \end{split}
\]
Here \(\delta>0\) is fixed. The coefficients may depend on the date
and all observations. The long-interval and automatic separation
consequences of Forms §§1,5 apply without change.

For example, take any fixed number of shifts separated on the
log-height scale along one flat positive trajectory of much greater
length. This gives near-full radicals of
\(x_{i+d_1}x_{i+d_2}-x_{i+d_3}x_{i+d_4}\)
relative to their actual sizes for almost all i, even with chosen
small integer perturbations of the coefficients
that preserve squarefreeness. In the single-column case this also
tests arbitrarily chosen bounded-degree polynomials, including
\(x_i^d-u_i\) for every fixed \(d\ge1\) and all nonzero integral
\(u_i\) of subpower size.

## 1. Many polynomials at one algebraically independent tuple

Use the scaled field, small field k, height h, real log
\(\lambda_\infty\), prime support \(\rho\) and numerator gcd weight
g as in Forms §2. Let \(y=(y_1,\ldots,y_m)\) be algebraically
independent over k, with affine denominators of log \(o(H)\).
Write \(h_0=h(1:y)\).

Take \(n\ge r\ge2\) nonzero \(P_i\in k[Y_1,\ldots,Y_m]\)
of degree at most D such that **every r span the constant 1**.
We claim
\[
 \begin{split}
   \sum_i(\lambda_\infty(P_i(y))-\rho(P_i(y)))
       &\le 2D(r-1)(m+1) h_0
                             &&(P_i\text{ squarefree}),\\
   \sum_i g(P_i(y),Q_i(y))
       &\le 2D(r-1)(m+1) h_0
                             &&(\gcd(P_i,Q_i)=1).
                                                               \tag{1}
 \end{split}
\]
In the second case \(Q_i\) are also nonzero of degree at most D
over k. The polynomials need not be in general position in the
full coefficient space.

First, at each prime p keep only the \(r-1\) largest positive
orders of the \(P_i(y)\), or all if fewer occur. The other
positive orders together, weighted by \(\log p\) and summed over p,
cost \(o(H)\). Indeed take fixed k-coefficients expressing 1 by
every r of the polynomials. At a sample level with all these
identities valid the r-th largest positive order, if present,
is bounded by the largest denominator order of these coefficients,
by applying the corresponding identity to the first r. The
coefficient list is finite and has scaled height zero. This
argument includes primes of bad reduction.

As in Forms §2 take the locus S over the rationals of all the
coefficients, and a smooth projective resolution W dominating
\(S\times\mathbb P^m\). The sampled rational points are generic
along the ultrafilter. Resolve the rational maps \([P_i:1]\)
and, when present, \([Q_i:1]\). Write \(Z_i\) for the effective
pullback of zero by the first map. In the pair case principalize
the sum of the two zero-divisor ideals for each i, writing
\(\mathcal O(-G_i)\) for the resulting ideal. In the single
case ensure the reduced union B of all \(Z_i\) is simple normal
crossings. These requirements may all be arranged by resolution
and further pullback.

On the generic fiber over S write R for the effective relative
canonical divisor of the birational morphism to \(\mathbb P^m\),
given by its Jacobian, and take its horizontal closure on W.
As in Forms, classes agreeing on the generic fiber have equal
scaled height since all base heights are zero. Thus
\[
          h_R=h_{K_W}+(m+1)h_0,\qquad 0\le h_R\le(m+1)h_0 .
                                                               \tag{2}
\]
The upper bound follows from Vojta with empty boundary. In the
single case Vojta with boundary B also gives
\[
                       h_B-N^{(1)}(B)\le -h_{K_W}.               \tag{3}
\]
Here all quantities are normalized by H and passed to the
ultralimit. The ample height error disappears since the maps to
the resolution are fixed rational maps on a dense open, so that
the unscaled ample height is \(O(H)\). The rational samples have
zero discriminant term.

On the part of the generic fiber over affine space,
\[
          Z_i\le B+2D R\quad\text{in the single case},\qquad
          G_i\le 2D R\quad\text{in the pair case}.                 \tag{4}
\]
To verify the multiplicities, let E be a prime divisor there with
Jacobian order j. For \(j=0\) its center is a divisor and the
morphism is an isomorphism at the generic point of the center.
Indeed any divisor contracted to codimension at least two has
positive Jacobian order, by the rank of the differential along
it in characteristic zero. Thus squarefreeness or coprimality
gives (4) at E. For \(j>0\) each partial derivative in the original
affine coordinates is a rational vector field with pole order at E
at most j by the inverse Jacobian formula. Applying such a derivative
lowers an order by at most \(j+1\). Some sequence of at most D
derivatives of \(P_i\) gives a nonzero constant. It follows that
the order of \(P_i\) is at most \(D(j+1)\le 2Dj\). This bounds both
\(Z_i\) and \(G_i\). Squarefreeness and coprimality are preserved by
extension of the characteristic-zero coefficient field.

For clarity, (4) gives the corresponding inequalities for **finite**
local heights with total error \(o(H)\), before normalization.
To see this, add on the right a sufficiently large fixed multiple
of the pullback of the hyperplane at infinity and of a pulled-back
hypersurface from S. These effective divisors clear every missing
component, including vertical ones, by (4) and normality. The first
has total finite local height \(o(H)\) by the affine denominator
assumption. The second has total height \(o(H)\) by the height of
the base. Use nonnegative local heights of effective divisors up to
summable bounded errors, as usual for fixed models. In particular
the normalized finite sum of the local heights of R is at most
\(h_R\). The constants in this paragraph may depend on n.

At finite p the local height of \(Z_i\) is
\(\max(0,v_p P_i(y))\log p\) up to those bounded errors. The
local height of \(G_i\) is the lesser of the corresponding two
quantities, by principalization. In the single case the left
side of (1) is at most the normalized sum of
\((\lambda_{Z_i,p}-\log p)_+\), using the product formula, where
\(\lambda_{Z_i,p}\) denotes the ordinary local height.
The finite sum of \((\lambda_{B,p}-\log p)_+\) after scaling is at
most \(h_B-N^{(1)}(B)\). Indeed truncation at one subtracts this
excess, and the archimedean local height is bounded below. At
each prime at most \(r-1\) terms need be retained, as shown above.
Consequently (4) bounds the single-case sum by
\[
   (r-1)\big(h_B-N^{(1)}(B)+2D h_R\big)
    \le (r-1)\big((m+1)h_0+(2D-1)h_R\big).
\]
For the pairs the same retention gives at most \(2D(r-1)h_R\).
Equation (2) proves (1). This argument uses no simultaneous
normal-crossing assumption on the original affine polynomials.

## 2. Reduction to countably many coefficient subspaces

Use the normalized column of Tracks, so
\(Y(t)=V_tY(0)+b_t=a_{st}Y(s)+b_{st}\).
As in Forms §3 take the compact set T of accumulation times of
exceptional indices along the ultrafilter. An additional shift by
\(o(H)\) is a diagonal invertible affine change over k. Thus each
time in T at which \(Y(t)\) is algebraically independent over k
has a single or a pair of polynomials over k violating the
corresponding estimate with normalized loss at least \(\delta\).
Zero values themselves require algebraic dependence.

We record the algebraic tests used here and below. Coprimality
of two nonzero polynomials of exact degrees d and e is the
absence of a nontrivial relation \(AP+BQ=0\) with
\(\deg A<e\), \(\deg B<d\), by unique factorization. This is a
finite matrix rank test. Squarefreeness of a nonconstant P in
characteristic zero is equivalent to coprimality with some rational
linear combination of its partial derivatives. One can use a fixed
finite grid of coefficients \(0,\ldots,D\), because the at most D
distinct factors each exclude a proper linear subspace when P is
squarefree. Thus the tests transfer both ways by sample-level
diagonal selection, and remain valid under invertible affine
substitution and coefficient field extension.

Use the vector space of polynomials of degree at most D over
\(\mathcal L\). At each retained time pull the one or two
witnesses back by \(Y\mapsto V_tY+b_t\) and denote their span
by \(W_t\). We claim that, apart from countably many times,
these \(W_t\) are each contained in some member of one countable
family of subspaces **not containing 1**.

Here are the changes to the dimension induction of Forms §3.
Work separately by witness kind. Inside a fixed subspace of
dimension r containing 1, take
\(n\ge r\) with \(n\delta>2D(r-1)(m+1)\max_j h_j\).
A subspace of dimension one contains no such witnesses. For
\(r\ge2\) no arbitrarily small neighborhood of a retained time s
can furnish n times in that subcollection with chosen rows in
general position in the subspace. In the pair case choose any
nonzero rational combination as the first row and an independent
original row as the second, clearing the rational combination
denominators. This preserves coprimality and can only increase
the gcd lower bound on the integral samples.

Indeed, take such configurations in neighborhoods shrinking to s
and transfer them to the variables at s by \(Y\mapsto a_{st}Y+b_{st}\).
Ranks and containment of 1 are preserved. The scaled coefficient
heights tend to zero by Tracks §1. As in Forms §3, sample-level
diagonal selection gives one configuration over k at \(Y(s)\)
with the same ranks, every r first rows spanning 1, and the
required losses. This uses only finitely many nonzero minors,
the algebraic tests above and losses at least \(\delta-1/j\) at
threshold j. The subspace itself need not survive the selection.
Equation (1) at \(y=Y(s)\) contradicts the choice of n.

In a sufficiently small neighborhood within the subcollection
take a maximal list of fewer than n such rows with every subset
of size at most r independent. Each unselected \(W_t\) lies in
the span of at most \(r-1\) of them, since otherwise a rational
combination avoids this finite union of proper subspaces.
Selected times can be put among singleton exceptions. Second
countability and induction on r prove the claim.

## 3. A moment functional for the remaining subspaces

For each member U of that countable family choose an
\(\mathcal L\)-linear functional \(\ell\) on the degree-D polynomial
space killing U with \(\ell(1)=1\). Include all its finitely many
moments \(\ell(Y^\alpha)\), \(|\alpha|\le D\), and the coordinates
of \(Y(0)\) among countable fixed anchors. At any covered time t
choose a pulled-back nonconstant polynomial in U from an original
\(P_t\) over k. The polynomial in new variables Z
\[
       F_t(Z)=\ell_Y\big(P_t(Z+V_t(Y-Y(0)))\big)
\]
has coefficients in the field of these anchors and \(V_t\) over k.
Its top-degree part is exactly that of \(P_t\) because \(\ell(1)=1\).
Yet \(F_t(Y(t))=0\) by the pullback condition. Thus each such time
has rank deficit at least one over this field. The same is true
at the initially discarded dependent times.

The integral inequality of Tracks now gives
\(|T|\le\sum_j(h_j-\nu_3 X_j(0))\), since countably many singletons
cost zero. The finite conclusion follows by compact outer
approximation as in Forms §4. In particular the exceptional bound
does not increase with D when D is fixed before the limits.
No argument forcing a violation of these tests on a hypothetical
escape or nontrivial cycle is implied.
