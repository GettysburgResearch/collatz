# Any fixed number of small earlier states and an unrestricted terminal state

**Proposed written theorem.** Assume rational abc, rational-point
Vojta as in [Triples](../offsets/TRIPLES.md), and the effective
subspace input of [UnitClosure](UNITCLOSURE.md). Fix any positive
odd launch X and a positive integer r. Take dates
\(0<n_1<\cdots<n_r<N\) with
\[
                       \max_{i\le r}\log_2 x_{n_i}=o(N).
\]
There is **no restriction** on the growth of \(x_N\), or on the
states between the indicated dates. For any integers \(k\ge2\) and
coefficients with \(k\nmid B_N\),
\[
 \boxed{\displaystyle
  \liminf\frac1N\sum_{q\,\mathrm{prime}:\ k\nmid
             B_N v_q(C_N)+\sum_{i=1}^r B_{n_i}v_q(C_{n_i})}
                    \log_2 q>0 .}                              \tag{1}
\]
The dates, moduli and coefficients may all vary. In fact for fixed X
one may allow the single unrestricted state to occur at **any**
selected date, requiring sublinear log size at all other selected
dates, including N if it is not the exception. Thus a relation with
sublinear support on a fixed number of labels requires at least two
states of exponential size on the scale of the last date, as made
precise at the end of §4.

For varying X with \(\log X=o(N)\), the proof also works on paths
with distinct states if the normalized earlier coordinates are
pairwise multiplicatively independent, or if all the normalized
earlier coordinates tend to 1. See §5 for the latter case.

## 1. Units for the earlier coordinates

Suppose the sum is \(o(N)\) along some sequence, with binary logs.
For fixed X on an eventually periodic path [Private §2](../offsets/PRIVATE.md)
already gives (1). Thus take paths of distinct odd states.
Put
\[
 \gamma=\log 3,\quad H=\gamma N,\quad
   Y_i=\frac{2^{A_{n_i}}x_{n_i}}{3^{n_i}X},\quad
   y=\frac{2^{A_N}x_N}{3^N X},\quad
   \alpha=1/\gamma,\quad d=1-\alpha.
\]
The real coordinates are strictly increasing, above 1 and bounded
by an absolute constant by [Regular §2](../offsets/REGULAR.md).
Also \(Y_i-1,y-1\ge1/(3X)\). Thus all these real numbers and
their differences from 1 have log absolute value \(o(H)\).

Pass to limits, write \(L_i=\lim n_i/N\), and drop earlier dates
with \(L_i=0\), since \(\log C_{n_i}=o(H)\) there. Divide the
remaining coefficients and k by their joint gcd and reduce modulo
a prime p dividing the new modulus, as in [Coefficients §1](COEFFICIENTS.md).
Remove all zero coefficients modulo p. At least one coefficient
survives, and the violating primes still have total log weight
\(o(H)\). If the terminal coefficient vanishes, take the latest
surviving date as the new N. All dates left are comparable on the
new scale, and all earlier state heights are still negligible.
One label alone is impossible by rational abc in
[SmallCluster (2)](SMALLCLUSTER.md). Relabel the earlier indices.

We may take limits along a nonprincipal ultrafilter as in UnitClosure,
with K the field of rational sequences of log height \(o(H)\).
The ordinary orders at two and three give
\[
  v_2(Y_i)/H\to L_i,\qquad -\gamma v_3(Y_i)/H\to L_i ,
\]
using the small earlier states. For the terminal coordinate,
\[
   v_2(y)/H\to\kappa,\qquad
    -\gamma v_3(y)/H\to1,\qquad
       \kappa\ge L_i+\alpha(1-L_i)\quad(1\le i\le r),           \tag{2}
\]
where the inequality follows from \(A_N-A_{n_i}\ge N-n_i\).
In particular \(\kappa\ge\alpha>1/2\).

Select a basis \(\lambda_1,\ldots,\lambda_s\) over the rationals
from the positive numbers \(L_i\). Use the corresponding rational
units \(2^{A_{n_i}}3^{-n_i}\) outside two and three.
After clearing fractional powers as in UnitClosure, call the units
\(V_1,\ldots,V_s\). Then
\[
              Y_i=c_i V^{a_i},\qquad
              a_i\in\mathbb Z^s,\quad c_i\in K^* .             \tag{3}
\]
Indeed write \(L_i\) as a rational combination of the basis and
use a common denominator D. The ratio of the two unit expressions
has orders \(o(H)\) at two and three and hence height \(o(H)\).
The remaining factor \(x_{n_i}/X\) also has negligible height.
We choose the \(V_j\) positive, so the \(c_i\) are positive.
As in UnitClosure the weight \(\ell(a)=\sum a_j\lambda_j/D\) is
injective on the lattice, and \(\ell(a_i)=L_i\).
In particular V is algebraically independent over K.

If y is transcendental over \(K(V)\), §2 below yields a contradiction.
If it is algebraic over \(K(V)\), apply UnitClosure to y, whose only
possible denominators away from two and three divide X.
By enlarging D and adjusting the coefficients in (3) by elements
of K if necessary, we obtain
\[
       y=P(V),\qquad P\in K[T_1^{\pm1},\ldots,T_s^{\pm1}],
       \qquad \min\ell(P)=\kappa,\quad \max\ell(P)=1.           \tag{4}
\]
Here minima and maxima are taken over exponents with nonzero
coefficients.

## 2. The two uses of Vojta on the torus

We give details for moving coefficients to avoid any need for a
Vojta inequality uniform over varieties. All Laurent polynomials
in a given application use a fixed finite list of coefficients from
K. Use that list as rational parameters, together with any other
specified coefficients of negligible height. Take a generic locus
of the parameter points, and a smooth projective model B of it.
The birational lift has height \(o(H)\) for any fixed polarization
since it is given on an open set by fixed rational functions.
The generic locus of the parameters and V is the full product with
the s-dimensional torus, by algebraic independence. In this
ultrafilter language, genericity means that the equations holding
on a set in the ultrafilter form the defining prime ideal.
Any fixed proper closed exceptional set is avoided on a set in the
ultrafilter, which suffices for each fixed tolerance in Vojta.

Start with \(B\times(\mathbb P^1)^s\) and the boundary of the torus
on the second factor. Given a squarefree nonconstant Laurent
polynomial F over the parameter field, also consider the closure of
its zero set on the generic torus. Take a fixed smooth projective
resolution of these supports. Let \(D_0\) be the reduced inverse
image of the torus boundary and let R be the reduced inverse image
of the additional support, omitting components in \(D_0\).
We use the Vojta inequality twice, on the same space W with
boundaries \(D_0\) and \(D_0+R\). The pullback of the original
product polarization is big and has height \(O(H)\). The lifts
are generic.

On W, \(K_W+D_0\) is the pullback of \(K_B\) plus an effective
divisor A. Indeed pull back a local top form from B wedged with
\(\bigwedge dT_j/T_j\). This produces a log top form with poles
only along \(D_0\). The divisor A contains every exceptional
component with center of codimension at least two meeting the open
product with the torus. Over that product the ordinary Jacobian
vanishes on such a component, by the rank of the restriction of
the map to the component. Since V consists of units outside two
and three, the truncated count at \(D_0\) is bounded outside fixed
omitted places. The first use of Vojta gives
\[
          h_A=o(H),\qquad h_{K_W+D_0}=o(H).                    \tag{5}
\]
We use effectiveness for the lower bound. Any fixed effective
vertical divisor has height \(o(H)\) at the lifts as well, by
dominating it by a multiple of the pullback of a hypersurface of B
containing its image but not the generic point of B.

For the case where y is transcendental, take F to be the reduced
product of the earlier labels \(1-c_i T^{a_i}\) and adjoin the
independent y-line with boundary \(0,1,\infty\).
The product log canonical height is at least
\[
                        h_R+h(y)-o(H)
\]
by (5). The truncated count away from the omitted places is at
most the truncated count at R, plus \(\log x_N+o(H)\) for the
zero and pole of y, plus the weight of primes meeting \(y=1\)
and not R. The count at R is bounded by \(h_R+O(1)\).
Up to primes of total log weight \(o(H)\) those last primes
divide \(C_N\) and no earlier offset. Indeed the poles or
specialization failures of the coefficients and the primes of X
cost only \(o(H)\), and outside them the supports of the reduced
and original products agree. Thus the log weight of primes in
\(C_N\) not dividing earlier offsets is at least
\[
                h(y)-\log x_N-o(H)=\kappa H-o(H).
\]
Among them those with order at least two have truncated weight
at most \(\log x_N+o(H)=(1-\kappa)H+o(H)\) by (2) of SmallCluster.
This leaves positive linear weight in private primes, a contradiction.

## 3. Separating Laurent factors in the algebraic case

Assume (4). In the Laurent polynomial ring over K take F to be a
squarefree product of representatives of all nonunit irreducible
factors of
\[
                 (1-P(T))\prod_i(1-c_iT^{a_i}).                 \tag{6}
\]
Use the parameters in §2 including all these coefficients and those
in the factorization. Squarefreeness over K implies squarefreeness
over the field generated by the finite parameter list.
We claim that, up to primes of total log weight \(o(H)\),
every prime outside two and three occurring in the evaluation of F
occurs with order one, with higher positive orders costing \(o(H)\)
even when weighted by multiplicity.

Here are details of the height comparison proving the claim.
On W the divisor of the rational function F is a sum of its strict
zero divisors over the generic torus with coefficient one, and
terms supported on \(D_0\), exceptional divisors over the open
product, or vertical divisors. The same description holds for R.
At finite primes other than two and three, components supported
on \(D_0\) contribute \(O(1)\) in total, by comparison with the
pullback of the torus boundary. The contributions from exceptional
and vertical components are \(o(H)\) in total by (5), effectiveness,
and the vertical comparison in §2. It follows that
\[
    \sum_{q\ne2,3} (v_q(F(V)))_+\log q \le h_R+o(H).
\]
Indeed local heights of a principal divisor are minus the log
absolute values of its defining function up to bounded model
constants, and local heights of fixed effective divisors are
bounded below up to summable constants. For a lower estimate on
the left one may use any individual irreducible factor as well.

The second use of Vojta, now with \(D_0+R\), gives
\[
          h_R\le \sum_{q\ne2,3:\,v_q(F(V))>0}\log q+o(H).
\]
Away from the fixed bad primes and primes of bad coefficients,
reduction on the torus commutes with taking the support of the
zero divisor, by spreading out the fixed models. Vertical
exceptional sets on the base meet the reductions at primes of
total log weight \(o(H)\). Together these inequalities prove the
claim.

Each nonunit irreducible factor J of (6) has positive weight width
\(w_J=\max\ell(J)-\min\ell(J)>0\).
At two and three the unique extreme monomials determine its
limiting orders by injectivity of \(\ell\). At infinity
\(\log|J(V)|=o(H)\). In fact every factor has this upper bound,
as the unit coordinates of V have real log absolute values \(o(H)\).
The full product (6) has real log absolute value \(o(H)\) by §1,
which gives the lower bounds too. By the product formula
\[
                 \sum_{q\ne2,3}v_q(J(V))\log q=w_J H+o(H).
\]
Negative orders have negligible total absolute log weight by
integrality of V away from two and three and the small coefficients.
The same holds for the other factors. Thus each J has a positive
linear weight of primes occurring once and in no other factor.
For example, at primes of nonintegral coefficients, positive
orders on a single factor exceeding the order on F are bounded
in total by the negative orders of the other factors. The estimate
for excess orders on F then allows discarding those bad primes too.

Consequently the weighted sum of orders of every J in (6) vanishes
modulo p on a set in the ultrafilter. Otherwise its single occurrences
would all violate the relation up to the negligible errors just
described. There are finitely many J, so choose one prime p and
nonzero coefficient list satisfying all these algebraic congruences.
The factor orders are the fixed multiplicities in the Laurent ring,
even if the original integer data varied.

## 4. The positive Taylor coefficients

First assume that the earlier binomials \(1-c_iT^{a_i}\) are
pairwise coprime over the algebraic closure. This holds for fixed
X. Indeed a common component would require the two exponent
vectors to be positive rational multiples of one another, and
their values \(Y_i,Y_j\) to satisfy a fixed equality
\(Y_i^u=Y_j^v\) with \(u,v\) positive integers. To see this,
write a primitive lattice vector in the direction of one exponent
as the first member of a lattice basis. Its binomial splits into
linear factors in the first monomial variable, so any binomial
divisible by one such factor must be in that variable alone.
For fixed X all the sampled \(Y_i\) tend to one common constant
greater than 1 by Regular §2. Thus \(u=v\), contrary to strict
increase. The same coprimality holds by hypothesis in the
multiplicatively independent varying case.

Each earlier binomial is squarefree. By §3 each of its irreducible
factors has order in \(1-P\) congruent to the same nonzero residue
\(e_i=-B_{n_i}/B_N\) modulo p. All remaining orders are divisible by
p. Normalize every Laurent factor by shifting its least-weight
exponent to zero and making its constant coefficient 1. Products
respect this normalization since the least term is unique. Thus
\[
                 1-P=G^p\prod_i(1-c_iT^{a_i})^{e_i},
        \qquad 1\le e_i<p,\quad \min\ell(G)=0,\quad G(0)_{\ell}=1.
                                                                  \tag{7}
\]
Here \(G(0)_{\ell}\) means the coefficient of the least-weight
monomial, since some individual exponents may be negative.
Let \(g=\max\ell(G)\). The unique greatest terms give
\[
                       pg+\sum_i e_i L_i=1 .
\]
The formal expansion of G in weights below \(\kappa\) is exactly
that of
\[
                         \prod_i(1-c_iT^{a_i})^{-e_i/p}.         \tag{8}
\]
Indeed \(1-P\) has constant term 1 and all other terms have weight
at least \(\kappa\). The expansion of a pth root with constant term
1 is unique. Equivalently work in the semigroup generated by the
finitely many positive-weight nonconstant exponents appearing here,
where every bounded weight interval contains finitely many terms.

For each h, (8) has strictly positive coefficient at every
positive multiple of \(a_h\). This uses positivity of the \(c_i\)
and the binomial series with strictly positive rational coefficients.
Choose h with smallest \(L_h\). If there are at least two earlier
labels, then
\[
                   g+L_h\le1/2<\kappa.
\]
If there is just one and \(L_h<1\), then
\[
          g+L_h\le (1+L_h)/2<L_h+\alpha(1-L_h)\le\kappa.
\]
In either case the first multiple of \(a_h\) of weight greater
than g has weight below \(\kappa\), a contradiction. For one label
with \(L_h=1\), (7) gives \(g=0,e_h=1\), so \(y=Y_h\), again
impossible. This proves (1) for fixed launches and for the stated
independence hypothesis.

### One unrestricted state before the last date

For fixed X suppose instead that at most one selected date has
an unrestricted state and that the others have log size \(o(N)\).
The reductions of §1 still apply. If the unrestricted date is
removed or is last on the remaining list, the proof already given
suffices. Otherwise call its coordinate y and let its date ratio be
\(L\in(0,1]\), using the new last date to set the scale. All other
surviving coordinates, including the last, have the binomial form
(3). The limiting two-order of y is now
\(\kappa\ge\alpha L>L/2\), and its three-weight and height weight
are L. In the transcendental case the argument in §2 gives a private
weight at least \(2\kappa-L>0\) on this unrestricted label.
In the algebraic case the greatest weight in (4) is L. The
coprimality argument of §4 still applies, so (7) gives
\[
                        L=pg+\sum_i e_i L_i .
\]
The binomial from the last date has weight 1. Thus equality is
possible only with \(L=1\), just one binomial of exponent one,
and \(G=1\). This again forces equality of two distinct coordinates.

Equivalently, on any sequence violating (1) for fixed X, the
second largest of the selected state log sizes divided by N has
positive lower limit. Otherwise pass to a subsequence where it
tends to zero, keeping the position of the largest one fixed.

## 5. When X varies and all earlier normalized coordinates tend to one

We now allow common components among the earlier binomials, with
\(Y_i\to1\) for every i. This includes sequences on which the
minimum state through the earlier dates tends to infinity, by the
uniform reciprocal bound of Regular §2.

If \(\kappa=1\), (4) makes P a single monomial.
A primitive root argument gives a component of \(1-P\) belonging
to no earlier binomial. Indeed write the exponent of P as
\(a w\) with w primitive and a positive integer. Over the algebraic
closure, write \(P=(c T^w)^a\) using the positive real root c of
the coefficient. At a primitive ath root of unity in the coordinate
\(cT^w\), only binomials in that same direction can vanish
identically on the component. Each has exponent \(b w\),
\(0<b\le a\), by the weight bound. Positivity of its coefficient
then forces the same scaling c and \(a\mid b\), so it would
coincide with \(1-P\), contrary to the increasing values.
This contradicts §3. Hence assume \(\kappa<1\), so
\(L_{\max}:=\max L_i<1\) by (2).

Choose p and the nonzero coefficients from §3. For each earlier
label take \(1\le e_i<p\) congruent to \(-B_{n_i}/B_N\).
By the order calculation there are normalized Laurent polynomials
D and G over K with
\[
      1-P=D G^p,\qquad
      \prod_i(1-c_iT^{a_i})^{e_i}=D H_0^p .                    \tag{9}
\]
Here D keeps at each irreducible factor of the right product the
unique order in \(\{0,\ldots,p-1\}\) congruent to its original
order. In particular its coefficients are determined by that
product. All factors are normalized as in §4. Put
\(\rho=\max\ell(D)\), \(g=\max\ell(G)=(1-\rho)/p\).
The polynomial D is nonconstant by the primitive root argument
just used, applied to a largest earlier binomial rather than
\(1-P\). Indeed no other earlier binomial can contain its primitive
component, and the corresponding exponent \(e_i\) is nonzero
modulo p.

Rescale the variables by \(T_j\mapsto V_j T_j\) at the observed
points. We explain why the rescaled D has a coefficientwise
limit \(D_0\) with integer coefficients and the same greatest
weight \(\rho\). In a given primitive direction w with
\(\ell(w)>0\), each binomial has the form
\(1-(cT^w)^a\), choosing the positive root c at each index.
Group together those with the same c in the sequence field.
There are finitely many comparisons, so they agree with the
specializations on a set in the ultrafilter. Within each group
the order of the product at a root of unity depends only on its
order as a root of unity. Hence D is a product of cyclotomic
polynomials in \(cT^w\), normalized to constant term 1, with
nonnegative integer exponents. Different groups have disjoint
geometric factors by positivity and the lattice-basis observation
in §4. The rescaled \(c V^w\) tends to 1 by the hypothesis
\(Y_i\to1\). Each cyclotomic polynomial thus tends to the same
polynomial in \(T^w\). This proves the assertion, including
preservation of the extreme terms.
The same argument gives a polynomial \(H_{00}\) with integer
coefficients as the corresponding limit of \(H_0\). Thus
\[
                  D_0 H_{00}^p=\prod_i(1-T^{a_i})^{e_i}.        \tag{10}
\]

The series \(D^{-1/p}\) has no terms with weights strictly between
g and \(\kappa\), by (9) and the same formal expansion as in §4.
The rescaling preserves those zeros, which persist in the formal
series \(D_0^{-1/p}\), by finite coefficient calculations. We show
this is impossible.

Use \(1-Z^a=\prod_{b\mid a}\Phi_b(Z)\), with
\(\Phi_1=1-Z\) here. By multiplicative inversion on divisors,
each normalized cyclotomic polynomial in \(Z\) is a product of
integer powers, possibly negative, of \(1-Z^j\) for j dividing
its index. Therefore
\[
       D_0=\prod_{v}(1-T^v)^{k_v}
\]
for finitely many integer \(k_v\), all with
\(0<\ell(v)\le L_{\max}\). Suppose first that every
\(k_v\) is divisible by p. Then \(D_0=R^p\) for a normalized
Laurent polynomial R, by unique factorization, and
\(\max\ell(R)=\rho/p\).
Let Z be the truncation of \(D_0^{-1/p}\) through weight g.
Its product with R agrees with 1 in weights below \(\kappa\)
and has greatest weight at most
\(g+\rho/p=1/p<\kappa\). This forces \(ZR=1\),
impossible since \(\rho>0\).

Otherwise let \(v_0\) have smallest weight \(b=\ell(v_0)\)
among the exponents whose \(k_v\) is nonzero modulo p.
Then \(\rho\ge b\). To see this, work just in the primitive
direction of \(v_0\), where the corresponding cyclotomic factors
of \(D_0\) form a polynomial in one variable z.

For a polynomial R with constant term 1 written as
\(R=\prod_j(1-z^j)^{k_j}\), the normalized cyclotomic factor
orders are \(h_d=\sum_{j:\,d\mid j} k_j\ge0\).
Replace each \(h_d\) by the least nonnegative residue modulo p.
This decreases the degree and does not change the \(k_j\)
modulo p, by inversion on divisors.
Take u maximal such that every j with \(p\nmid k_j\) is
divisible by \(p^u\). For \(p\nmid d\) the reduced orders
at \(d,pd,\ldots,p^u d\) coincide, directly by the sum defining
\(h_d\). The product of the corresponding cyclotomic polynomials
is \(\Phi_d(z^{p^u})\). For \(l>u\) the factor
\(\Phi_{p^l d}(z)\) is \(\Phi_{p^{l-u}d}(z^{p^u})\).
Hence the resulting polynomial belongs to \(\mathbb Z[z^{p^u}]\). In the new variable
\(w=z^{p^u}\), write its binomial exponents as \(l_j\);
they are congruent to \(k_{jp^u}\) modulo p. Let j be the first
index with \(p\nmid j l_j\). In characteristic p, lower factors
contribute only powers of \(w^p\), so the coefficient at
\(w^j\) is \(-l_j\ne0\). This bounds the degree in z from
below by \(jp^u\), at least the smallest index with
\(p\nmid k_j\) in the original expression. This proves
\(\rho\ge b\) after multiplying by the weight of the primitive
direction.

Finally take least nonnegative residues \(r_v=k_v\bmod p\).
Then
\[
            D_0^{-1/p}=J\prod_{v:r_v>0}(1-T^v)^{-r_v/p}
\]
with J an integral formal series of constant term 1, by expanding
integer powers of the binomials. The coefficient at \(T^{n v_0}\)
is nonzero for every positive integer n. Indeed the contribution
from the \(v_0\) factor alone is
\[
          \frac{r_{v_0}(r_{v_0}+p)\cdots(r_{v_0}+(n-1)p)}
                       {p^n n!},
\]
of p-adic valuation \(-n-v_p(n!)\). Every other contribution
uses strictly fewer than n total binomial choices counted with
multiplicity, by the strictly larger weight of every other active
factor. Using k choices gives valuation at least
\(-k-v_p(k!)\) by integrality of the multinomial coefficients.
Thus the displayed term cannot cancel. But
\[
          g+b\le(1-b)/p+b\le(1+b)/2
                    < b+\alpha(1-b)\le\kappa .
\]
The least multiple of b greater than g contradicts the asserted
gap. This completes the proof of the varying-launch case in §5.
