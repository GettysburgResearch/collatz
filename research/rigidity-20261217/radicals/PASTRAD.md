# Full radicals over the field of the entire earlier trajectory

**Proposed conditional theorem.** Use the high segments, scaled field
\(\mathcal L\), small field k, and ordered independence conclusion
of [Past](../orbits/PAST.md). Assume the rational-point Vojta
inequality of [Macro §4](MACRO.md). This extension uses only the
**separable-parameter** choice of F in Past. Thus F may contain
any fixed countable anchors and all exact rational S-units for
every fixed finite set S. More generally take F generated over k
by such anchors and by a family of nonzero rational sequences with
separable image modulo \(k^*\) in the metric \(h(u/v)\).
Include the powers of 2 and 3 in this choice.

Put
\[
            K_t=F(X_s:0\le s<t).
\]
Use the Borel set G of Past, so \(X_t\) is transcendental over
\(K_t\) for every \(t\in G\). We can discard **only countably many**
dates from G and obtain the following simultaneous conclusions at
every remaining t.

* Every squarefree univariate polynomial \(P\in K_t[Y]\setminus\{0\}\)
  has full log radical at \(X_t\) after making its coefficients
  primitive.
* Every coprime pair of nonzero polynomials in \(K_t[Y]\) has
  normalized log gcd zero there after making each primitive.

In particular all the weighted measure bounds of Past remain valid.
In these two assertions coefficients can involve **arbitrary earlier
states**, including dependent states and dates outside G. A coefficient
is given by a fixed rational expression over k in finitely many of
the permitted generators, as usual for a generated field. There is
no uniform bound on the degrees of those expressions needed in the
conclusions.

For example, at every such t and all \(s<t\), \(X_t-X_s\) has full
log radical relative to its size, and
\[
       g(X_t-X_s,\ X_t-X_u)=0\qquad(s,u<t,\ X_s\ne X_u).
\]
Here g is the log gcd divided by H in the ultralimit. Also
\(g(X_t,X_s)=0\) for every \(s<t\): apply the pair assertion to
\(Y,Y-X_s\). No good-set restriction is needed at either earlier
date. More generally one may use any nonzero integral sequence of
\(K_t\) in place of \(X_s\) in this gcd argument.

## 1. Primitive evaluation

For each sample clear denominators of the rational coefficient
list and divide by its integer gcd. The resulting primitive
integer polynomial \(P^\circ\) is unique up to sign. For a nonzero
P and an integral y with \(P(y)\ne0\), put
\[
       m_p(P,y)=v_p(P(y))-\min_j v_p(c_j),\qquad
                       P(Y)=\sum_{j=0}^D c_jY^j .
\]
Then \(m_p(P,y)=v_p(P^\circ(y))\ge0\), with \(v_p(0)=+\infty\).
Each quantity uses rational samples. All prime sums below have
binary log weights. The loss
\[
       \mathcal D(P,y)=
         \lim \frac1H\sum_p (m_p(P,y)-1)_+\,\log p                \tag{1}
\]
is exactly the difference between scaled log size and scaled log
radical of the primitive evaluation. It is finite since clearing
a fixed number of coefficients of height \(O(H)\) has log cost
\(O(H)\). Multiplication of P by any scalar in \(\mathcal L^*\)
does not change it. For pairs replace \((m_p-1)_+\) by the minimum
of their two \(m_p\)'s to obtain the normalized primitive gcd.

Only the single assertion needs proof. The orders \(m_p\) are
additive on products by Gauss's lemma. For coprime nonconstant
P and Q take their squarefree kernels over \(K_t\), say R and S.
Then \(RS\) is squarefree and for each sample in an ultrafilter-large
set \(P\mid R^{\deg P}\), \(Q\mid S^{\deg Q}\). These divisibilities
over the rational numbers follow by specialization of the polynomial
identities. Thus
\[
 \min(m_p(P,y),m_p(Q,y))\le
  \max(\deg P,\deg Q)\,(m_p(RS,y)-1)_+ .
\]
A nonzero constant has primitive order zero.

## 2. A geometric estimate at a single latest state

Fix earlier parameters \(z=(z_1,\ldots,z_a)\) in \(\mathcal L\),
with no independence requirement, and an integral y transcendental
over \(k(z)\). Let \(P_i\in k(z)[Y]\), \(1\le i\le n\), be
nonzero and squarefree of degrees at most D, where \(D\ge1\).
Assume for every set J of r indices, \(1\le r\le n\), that the
k-span of \(\{P_i:i\in J\}\) contains **all their ordinary
derivatives in Y**. Then
\[
         \sum_i\mathcal D(P_i,y)
             \le 4D(r-1)\big(h(y)+\sum_j h(z_j)\big).              \tag{2}
\]
In particular there is no factor depending on n or on the number
or heights of the small parameters. The final sum only involves
the fixed earlier tuple at which the estimate is applied.

### Keeping the largest orders

For any J as above, every \(P_i^{(l)}\), \(i\in J,\ 0\le l\le D\),
is a k-linear combination of these r polynomials. Fix all those
combinations. At a prime p with at least r positive primitive
orders, take J indexing the r largest, and put
\[
             c_*=\min_{i\in J,j} v_p(c_{ij}),\qquad
             u=\min_{i\in J} m_p(P_i,y) .
\]
Then all derivative values in that group have order at least
\(c_*+u-d_p\), where \(d_p\) is the maximum nonnegative
denominator order among the chosen combination coefficients.
Taylor's formula about the integral y expresses every coefficient
\(c_{ij}\) using these values with denominator dividing \(D!\).
Hence \(u\le d_p+v_p(D!)\). The weighted sum of this upper bound
over p is \(o(H)\). Since n is fixed, we need keep only the
largest \(r-1\) primitive orders at each prime in (1). This
argument covers all primes, even those at which the coefficient
lists have large common factors or denominators.

### A model with a bounded Jacobian cost

Choose among z a transcendence basis \(z'\) over k. Include in a
finite list \(\beta\subset k\) all the needed small coefficients,
including those witnessing algebraicity of z over \(k(z')\).
Put \(B_0=\mathbb Q(\beta,z)\). Choose a transcendence basis
\(\theta\) of \(\mathbb Q(\beta)/\mathbb Q\). Then
\(\theta,z',y\) are a transcendence basis of \(B_0(y)\) over the
rationals, and \(B_0\) is finite algebraic over
\(\mathbb Q(\theta,z')\). No genericity of z on a full affine
space is presumed.

Take a smooth projective model W of \(B_0(y)\) with a generically
finite morphism \(\pi\) to a product of projective lines given by
\(\theta,z',y\). Resolve on W all maps to \(\mathbb P^D\) given
by the coefficient vectors, padded by zeros. Denote by \(Z_i\)
the pullback under the i-th map together with y of the incidence
divisor
\[
      \sum_{j=0}^D C_j U^j V^{D-j}=0
                           \quad\text{on }\mathbb P^D\times\mathbb P^1 ,
             \qquad [U:V]=[y:1].
\]
Require the reduced union B of the \(Z_i\) to be simple normal
crossings, by further resolution. None is the whole space, since
\(P_i(y)\ne0\). The sequence of rational points is generic on W
along the ultrafilter by the function-field construction. Its
ample height is \(O(H)\), by fixed rational formulas on a dense
open. The constants here may depend on the entire finite
configuration.

Let R be the effective Jacobian divisor of \(\pi\), which is
generically separable in characteristic zero. Write \(h_D\) for
the scaled height of a divisor D in this paragraph and below.
By the canonical class identity and Vojta with empty boundary,
\[
   0\le h_R=h_{K_W}+2\big(h(y)+\sum_{z_j\in z'}h(z_j)\big)
            \le 2\big(h(y)+\sum_{z_j\in z'}h(z_j)\big)=:C_0 .
                                                                    \tag{3}
\]
All \(\theta\)-heights vanish after scaling. With boundary B,
Vojta also gives \(h_B-N^{(1)}(B)\le -h_{K_W}\), with the
truncated count scaled by H. Both uses send the Vojta tolerance
to zero for this fixed model.

### Controlling the excess divisor

We claim, away from the inverse image of \(y=\infty\), that
\[
                              Z_i\le B+2D R .                      \tag{4}
\]
Let E be a prime divisor there and j its Jacobian order. In
the discrete valuation at E the coefficient vector is made
primitive by dividing by a coefficient of least order. Write P
for this rescaled polynomial. Its value has order equal to the
coefficient of E in \(Z_i\). The derivation \(\partial_y\) over
\(B_0\) is a rational vector field on W with poles of order at
most j at E, by the inverse Jacobian formula on the target
chart. It kills the scalar used for rescaling as well as all the
coefficients. One application lowers an order by at most \(j+1\).
If \(j>0\), Taylor expansion about y, with y regular at E, yields
\[
                \operatorname{ord}_E P(y)\le D(j+1)\le2Dj .
\]
Indeed if the first bound failed, every derivative through order
D would have strictly positive order, contrary to primitivity.

For \(j=0\), E dominates a target divisor. Otherwise the differential
on E has rank at most \(\dim W-2\), making the full Jacobian vanish
along E. If the divisor dominates the base of \(\theta,z'\),
the valuation on \(\mathbb Q(\theta,z')\), hence also on \(B_0\),
is trivial. Both P and its derivative cannot vanish in the
residue field by squarefreeness over \(B_0\). Since the derivative
lowers order by at most one, the order is at most one.
If the target divisor is vertical over that base, it is the
product of a base divisor and the y-line. The residue of y is
transcendental over the residue field of \(\mathbb Q(\theta,z')\),
hence also over that of the finite extension \(B_0\). A primitive
P thus gives a nonzero residue. These are all the cases of (4).

### Local heights and summation

At finite p the local height of \(Z_i\) equals
\(m_p(P_i,y)\log p\) up to fixed summable bounded errors. Indeed
the max-norm incidence formula is
\[
  \big(v_p(P_i(y))-\min_j v_p(c_{ij})-D\min(v_p y,0)\big)\log p ,
\]
and \(y\) is integral. This is the reason to work with the
projective coefficient map. In particular varying coefficient
denominators do not require omitting any primes.

To extend (4) globally add to its right a sufficiently large
multiple of the pullback of \(y=\infty\), whose finite local
heights sum to \(O(1)\) by integrality. Use local heights of
effective divisors bounded below up to summable bounded errors.
For each of the at most \(r-1\) retained indices at p the local
excess is bounded by
\[
       (\lambda_{B,p}-\log p)_+ + 2D\lambda_{R,p}
\]
up to the indicated errors, with ordinary unscaled local heights.
After scaling, the sum of the first terms over p is at most
\(h_B-N^{(1)}(B)\), and the sum of the second terms at most
\(2D h_R\). Thus by (3) the total in (2) is at most
\[
        (r-1)(-h_{K_W}+2D h_R)
            =(r-1)(C_0+(2D-1)h_R)\le 2D(r-1)C_0 .
\]
This proves (2).

## 3. Translating the last variable only

Parameterize a putative failure of the single assertion at a
good date t by
\[
            (s_1,\ldots,s_a,\ u_1,\ldots,u_b,\ t),\qquad s_i<t,
\]
where the u are the chosen multiplicative parameters of F,
taken one representative per class modulo \(k^*\). Include a
fixed finite sublist w of countable anchors as well. After clearing
rational-function denominators the witnessing polynomial is
\[
               P(X_{s_1},\ldots,X_{s_a},u_1,\ldots,u_b,w,Y)
\]
for a polynomial P over k. This clearing has no effect on
primitive evaluation, and the specialized polynomial in the last
variable is squarefree and nonconstant. Fix the tuple lengths,
anchor sublist, a total degree bound D, a rational lower bound
\(\delta>0\) for the loss (1), and a bound on the heights of
the u. Countably many choices suffice. Choose one witness per
violating parameter tuple. The parameter space is second countable
by the metric hypothesis on F.

Use the finite-dimensional space over \(\mathcal L\) of polynomials
of degree at most D in **all** displayed arguments. Pull each row
back by changing every state variable, including the last, by its
own affine map \(Z_i\mapsto U_{s_i} Z_i+b_{s_i}\), with the
corresponding map for t in the last variable. Change each unit
variable by multiplication by the corresponding u, and leave the
anchor variables fixed. These maps are invertible.

We shall cover the pulled rows by **countably many subspaces V
such that the row in V has at least one last-variable derivative
outside V**, including derivatives of any positive order.
Here is the dimension induction. Start with the whole space. In
any current V, keep the rows with that escape property. The
remaining rows lie in
\[
             V_*=\{P\in V:\partial_Y^jP\in V,\ 0\le j\le D\},
\]
where Y now denotes the last symbolic variable. This is the
largest last-derivative-stable subspace of V. If its dimension
decreases, recur there. Otherwise V itself is stable.

In a stable V of dimension r, no sufficiently small neighborhood
of a violating parameter tuple in the subcollection can supply
n rows in general position in V, for n sufficiently large
depending on the fixed bounds. Indeed use
\[
 n\ge r,\qquad n\delta>
  4D(r-1)\big((a+1)\sup_{[0,L]} h_t+\sum_j h(w_j)
                                            +\sup\sum_i h(u_i)\big).
\]
Here \(h_t\) denotes the scaled log size of the state, and the
last supremum is taken under the fixed parameter bounds. Suppose
instead there were configurations of n such rows arbitrarily
close to one reference tuple. Transfer them to its coordinates.
Each state variable is changed by the nearby affine substitution
and each multiplicative parameter by the ratio to its reference
value. The heights of all these changes tend to zero by Macro (2)
and the metric on the parameters. Because the same invertible map
takes every pullback to its transferred row, every r transferred
rows span all their last derivatives. Last-variable derivatives
commute with this change up to scalar factors.

Diagonal selection now gives n polynomials over k at the
reference tuple preserving all the following properties.

* Every r rows span all their own last derivatives over k.
* After evaluating every argument except the last at its reference
  value, each polynomial is nonconstant and squarefree in the last
  variable.
* The loss of each at the reference latest state is at least
  \(\delta\).

For detail, the span and independence conditions are finite rank
tests by minors. The specialized degree and coprimality with the
first derivative are also finite tests, for example by the
univariate resultant. They hold at the transferred tuple since
the specializing values are the actual earlier arguments of each
witness and the final coordinate change is invertible. For the
loss, the values at the latest state are unchanged. Substituting
\(Y\mapsto aY+b\) changes the total weighted absolute variation
of the coefficient minima by \(O_D(h_{\mathbb Q}(a)+h_{\mathbb Q}(b)+1)\)
in ordinary log heights. Indeed at each prime the decrease in the
minimum is at most D times the maximum denominator order of
\(a,b,1\), and for the reverse bound use the inverse substitution.
The scaled variation thus tends to zero, and the positive-part
operation in (1) is 1-Lipschitz. At threshold j select a nearby
configuration with scaled coefficient heights below \(1/(2j)\)
and losses above \(\delta-1/(2j)\). On an ultrafilter-large set
of samples all the rank tests hold with coefficient log heights
at most \(H/j\) and losses at least \((\delta-1/j)H\). At sample
index l use the largest such j up to l. This j tends to infinity
along the ultrafilter, proving the asserted selection.

After specializing the earlier arguments the derivative containments
still hold, since they use k-linear combinations. The latest state
is transcendental over k and all those reference arguments by
Past. Apply (2) to contradict the choice of n.

Thus each stable V has a countable cover of its parameter
subcollection by neighborhoods admitting no such n rows. Within
each take a maximal list of fewer than n rows with every subset
of size at most r independent. Each unselected row lies in a
proper subspace spanned by at most \(r-1\) of the list. The
selected tuples can be treated as countably many singleton
exceptions. Second countability and induction on dimension
finish the cover with those exceptions. No measurability of
the witness choices is required.

## 4. Turning a derivative outside V into an equation

Choose a finite basis of the annihilator of each V in the
countable cover. Collect all moments of these functionals on
monomials of degree at most D and \(X_0\) among countable anchors
A. For a covered pulled row R at t take a functional \(\ell\)
from the corresponding basis killing R and not killing one of
its last-variable derivatives. The polynomial in a fresh variable Z
\[
        \ell\!\left(R\left(\ldots,Y+
                             (Z-X_t)/U_t\right)\right)             \tag{5}
\]
vanishes at \(Z=X_t\), and is nonzero by the derivative test
and Taylor expansion. Although (5) is written using \(X_t\),
its coefficients involve **no** \(X_t\). In the last argument
of the original P the substituted expression is
\[
             U_tY+b_t+Z-X_t=U_t(Y-X_0)+Z.
\]
Each earlier pullback uses only \(U_{s_i}\), \(X_{s_i}\) and
\(X_0\). All the symbolic variables, including those for the
anchors and parameters, are eliminated by the chosen functional.
Consequently (5) is over \(K_t(A)\).

Only countably many t in G can be algebraic over \(K_t(A)\).
Indeed fix a finite sublist \(A'\). The nonnegative integer
\(\operatorname{trdeg}_{K_t} K_t(A')\) is nonincreasing with t.
If \(X_t\) is transcendental over \(K_t\) and algebraic over
\(K_t(A')\), it drops by at least one at every strictly later
time compared to its value at t, since \(X_t\) is then in the
later base field. There are at most \(|A'|\) such dates. Take
the countable union over finite sublists, over the witness bounds
of §3, and over the singleton exceptions. This proves the theorem.

The primitive convention is necessary for a general coefficient
field, since an arbitrary scalar multiplier can contribute repeated
primes. This argument does not assert radical estimates for the
earlier states themselves without their own good-date hypothesis.

## 5. A simultaneous finite test

Fix \(\epsilon,\delta>0\), bounds on the number of arguments and
total degree, any fixed finite list of rational anchors of log
height \(O(H)\), and \(\eta_H\to0\). At date i choose freely any
earlier dates \(j\le i-\epsilon H\) and form polynomials over
the rationals in the last variable Y by specializing **all** other
arguments to the chosen earlier states and anchors. Start with
integer polynomials with the prescribed bounds and coefficient log
maximum at most \(\eta_H H\). One may include boundedly many
additional rational S-units of log height \(O(H)\) for a fixed
finite set S, chosen anew for every test. No separation is needed
among the earlier dates.

Require each specialized polynomial that is used to be nonzero.
Evaluate its primitive part at \(x_i\). Test for nonvanishing,
for loss below \(\delta H\) if the specialization is squarefree,
and for log gcd below \(\delta H\) in every pair coprime after
specialization. In the flat case \(x_i=2^{h_*H+o(H)}\), at most
\((h_*+o(1))H\) dates fail **any** test. This is one bound over
all the choices, including the earlier dates. For variable heights
the compact set of limiting failed times has w-weight at most
\[
        \int_0^L w(t)\,dt-L+f(0)-\nu_3 X_0
\]
in the notation of Past.

Indeed take any point of that compact set and select failure
witnesses converging to it along the ultrafilter as in Past §5.
The tuple lengths and degree patterns can be fixed along the
ultrafilter. Pass to the limits of all earlier dates, which stay
strictly earlier than the last. Differences of \(o(H)\) steps
give affine substitutions of height \(o(H)\), individually for
all the dates. The resulting polynomial in the last state is
therefore over its earlier field. Nonvanishing as a polynomial,
squarefreeness and coprimality after specialization transfer by
the finite degree and resultant tests. The change of final
variable costs \(o(H)\) in primitive orders by §3, also for
their pairwise minima. Thus every limiting failed time is outside
the retained set. Apply Past and compact outer approximation as
there. For a much longer flat segment, almost every last date
passes all the tests with any fixed lookback \(AH\), by taking
windows of length \(LH\), discarding the initial \(AH+1\) dates
of each, and letting L increase after the sample limit.
