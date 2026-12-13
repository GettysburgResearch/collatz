# How fast a small nonlinear equation must change along two paths

**Proposed elementary window bound.** This strengthens the
\(p/\log H\) error in [INTERSECTIONS (1)–(2)](INTERSECTIONS.md)
to \(p(\log H)/H\), where \(H=\log_2 s\). The new step is
a local estimate without a period assumption. Two small equations
of bounded degree at nearby dates must be related by affine
substitution. If the equations are nonlinear then the time
between those dates costs logarithmic coefficient height. We
use an elementary form of the Nullstellensatz in two variables.

Use any two positive odd paths
\[
   2^{a_i}x_{i+1}=3x_i+1,\qquad 2^{b_i}y_{i+1}=3y_i+1 .
\]
Fix nonconstant integral polynomials F and G irreducible over
\(\mathbb Q\), a finite set S of primes containing 2, 3 and
the prime factors of both leading coefficients, and \(\delta>0\).
Let \(U_S\) be the nonzero rational S-units. All logs are binary.

**Window theorem.** For any fixed \(\rho>0\), among \(\lfloor H\rfloor\)
consecutive dates at most \(O_{F,G,S,\delta,\rho}(\log H)\)
satisfy all the following conditions as \(s\to\infty\).

1. \(s\le x_i,y_i<4s\).
2. \(\gcd(|F(x_i)|,|G(y_i)|)\ge s^\delta\) and \(F(x_i)/G(y_i)\notin U_S\).
3. There is no positive rational q outside \(\langle2,3\rangle\)
   with reduced numerator and denominator at most \(s^\rho\)
   satisfying \(|y_i-qx_i|\le s^\rho\).

For \(F=G\) of degree at least two replace condition 3 and the
S-unit restriction by just \(x_i\ne y_i\). No restriction is
placed on the paths between tests.

**Cycle consequence.** In the notation of INTERSECTIONS take
\(y_i=x_{i+h}\). The number of dates with the test in condition 2
alone is
\[
       \ll M+s^{1/3-0.0001}+\frac{p\log H}{H}.                    \tag{1}
\]
In particular this holds for \(\gcd(x_i,x_{i+h})\ge s^\delta\)
at every nonzero shift by taking \(F=G=X,\ S=\{2,3\}\).
For a single nonlinear F at a nonzero shift omit the power
of s in (1) and the S-unit test. Indeed discard \(O(M)\)
marked dates in either column. In the general case impose
condition 3 using [NONCONCENTRATION §1](NONCONCENTRATION.md)
at its fixed \(\rho=\kappa\), losing \(O(M+s^{1/3-0.0001})\)
dates in these two columns. This is the only use of WEDGE
and the classical Subspace Theorem. Apply the window theorem
on a covering of the lap, using \(p\gg H\), for example by
the classical finite Diophantine type bound in INTERSECTIONS §3.

## 1. A height bound for nonlinear returns

For an integral polynomial P write \(l(P)\) for the log of the
maximum of 2 and its absolute coefficients. All constants in
this section may depend on a fixed degree bound D. We use two
elementary height facts.

* Any primitive integral factor of P over \(\mathbb Q\) has
  log size \(O_D(l(P))\). Substitute \(U=z,V=z^{D+1}\)
  to separate all monomials. The resulting integral factor
  has bounded degree, leading coefficient dividing the new
  leading coefficient by Gauss's lemma, and all roots bounded
  by \(1+2^{l(P)}\). Expanding proves the claim.
* Two relatively prime integral equations of log size at most L
  cannot both vanish at \(X,Y\in[s,4s)\) if \(L<c_D H\)
  with \(c_D\) small. A nonzero univariate equation already
  suffices by the root bound. Otherwise the resultant in V
  is nonzero, vanishes at X, and has log size \(O_D(L)\)
  by its determinant. Apply the root bound again.

Suppose \(i<j\), \(t=j-i\), with both dates satisfying
condition 1. Suppose also that the pairs at those dates
satisfy respectively primitive integral equations P and Q
irreducible over \(\mathbb Q\), both nonlinear of degrees
at most D. We claim
\[
       t\ll_D l(P)+l(Q)
     \quad\text{if}\quad t+l(P)+l(Q)<c'_D H                       \tag{2}
\]
for some sufficiently small \(c'_D>0\).

First, at such large points these equations are absolutely
irreducible. If one were reducible over \(\mathbb C\), every
rational zero would lie on all its conjugate components since
the polynomial is irreducible over \(\mathbb Q\). Such a zero
is singular. A nonzero first partial derivative is relatively
prime to the equation over \(\mathbb Q\), contradicting the
second height fact. Here the components can be taken over
\(\overline{\mathbb Q}\), and distinctness follows from
characteristic zero.

Write the transition as
\[
              T(U,V)=\left(B+3^t2^{-a}U,\ E+3^t2^{-b}V\right).
\]
The constants B,E are dyadic, with log heights and clocks
\(O(1+t)\). Indeed \(x_j\ge s\), \(x_i<4s\), and
\(x_{k+1}\le 2x_k\) give
\(2^a=\prod_{i\le k<j}(3+1/x_k)\,x_i/x_j\le 4^{t+1}\),
and similarly for b. The positive intercept numerator is at
most \(2^a4^t\) by summing its t terms, and likewise for the
other column. Thus \(Q\circ T\), cleared of denominators, has
log size \(O_D(t+l(Q))\). The second height fact forces a common
factor with P at the first pair. By irreducibility and invertibility,
\[
                         Q\circ T=\lambda P
                         \quad(\lambda\in\mathbb Q^*).
\]
Let r denote their common total degree. Comparing a nonzero
leading coefficient gives
\[
                       v_3(\lambda)\ge rt-O_D(l(P)).
\]
For the polynomials \(Q_{uv}(B,E)\) defined as the coefficients
of \(Z^uW^v\) in \(Q(B+Z,E+W)\), comparison at lower degrees
therefore gives
\[
            v_3(Q_{uv}(B,E))\ge t-O_D(l(P))\qquad(u+v<r).         \tag{3}
\]

These lower-degree coefficient polynomials have **no common
complex zero**. A common zero would make a translate of Q
homogeneous of degree \(r\ge2\), hence a product of lines.
Moreover their ideal over the integers contains a nonzero
integer of log size \(O_D(l(Q))\). To see the latter assertion,
one of the coefficients of degree \(r-1\) in Z,W is a
nonconstant affine form in B,E by differentiating the top part.
Reduce modulo that form by solving for one variable. The remaining
univariate polynomials have no common zero. The Euclidean
algorithm, iterated over the bounded list, expresses 1 as a
combination with rational polynomial coefficients. All degrees
and the number of rational arithmetic operations are bounded in
terms of D, so the coefficient heights have logarithms
\(O_D(l(Q))\). Lift the identity by adding a multiple of the
affine form, using polynomial division, and clear denominators.
This proves the assertion. Evaluating that identity at our dyadic
B,E and using (3) gives (2).

## 2. Local equations whose heights depend on the gaps

Call the dates passing the window test hits. Use
[INTERSECTIONS §2](INTERSECTIONS.md) with its fixed m, J and D,
and write \(k=(m-1)(J+1)\). We may assume \(k\ge1\).
For each hit i in the window for which the k-th following hit
exists within the window, let \(L_i\) be the gap to it.
Whenever \(L_i\le cH\), with c sufficiently small, there is a
nonzero integral equation of degree at most D at \((x_i,y_i)\)
of log size \(O(1+L_i)\).

For clarity, the interpolation uses only the two paths between
these hits. For any subinterval of length \(t\le cH\) with both
ends in condition 1, the additive intercept in either output
is at most \((3/2)^t-1=o(s)\), by iterating the bound with
division by at least two. Hence \(1/4\le2^a/3^t\le8\) for its
clock a by comparing the input with the output minus this
intercept. The same holds at the J intermediate good endpoints
between selected tests. Thus the disjoint-root calculation
of INTERSECTIONS applies even if the paths leave the range
in between. The interpolation gives coefficients of log size
\(O(1+L_i)\) and divisibility by an lcm of log size at least
\(m\delta H-O(1+L_i)\). Since \(D<m\delta\), choosing c
sufficiently small forces vanishing.

Choose a primitive irreducible integral factor \(P_i\) vanishing
there. Its log size is \(O(L_i)\) by the first height fact.
It cannot be vertical or horizontal by the root bound. If it
is a line \(Y=qX+v\), then \(q>0\), since \(|v|=o(s)\).
The rational heights of q,v are at most \(2^{O(L_i)}\).
If \(F(U),G(qU+v)\) have no common root their resultant after
clearing denominators bounds the tested gcd by \(2^{O(L_i)}\),
a contradiction for small c. Otherwise irreducibility makes
them proportional. In the general case condition 3 requires
\(q\in\langle2,3\rangle\), hence the ratio of the values is
an S-unit by comparing leading coefficients. In the single
nonlinear case the positive affine map permutes at least two
distinct roots, forcing it to be the identity, impossible
since \(x_i\ne y_i\). Thus each \(P_i\) is nonlinear.

## 3. Packing the gaps

Split the window into a bounded number of pieces of length at
most \(cH\), decreasing c once more to meet (2).
The last k hits in each piece may be discarded. For the other
hits their \(L_i\) are at most \(cH\). By (2), for every two
remaining hits of one piece,
\[
                       |i-j|\ll L_i+L_j .
\]
Group the hits in that piece by \(2^b\le L_i<2^{b+1}\).
In any one group the total span is \(O(2^b)\). Each interval
of \(2^b\) consecutive dates contains at most k hits of this
group, since otherwise the first would have \(L_i<2^b\).
There are at most \(O(\log H)\) groups. Summing over all pieces
proves the window bound.
