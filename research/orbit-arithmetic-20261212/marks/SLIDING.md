# Large radicals of moving affine numerators

**PROPOSED written theorem, conditional on two external preprint
statements.** We use the rational-point case of
[Theorem A of the truncated Vojta paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L282)
on fixed smooth projective varieties, and the
[moving binary forms theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L201)
over number fields of bounded degree. We also use ordinary abc,
the fixed three-point instance. No assertion about the proofs of the
external results is made here. Standard geometric tools used below
include log resolution in characteristic zero, the Weil height
machine, Riemann–Roch and Riemann–Hurwitz for curves.

## 1. The statement

Let \(B\ge 1\) be fixed. Prescribe **any** word \(1\le a_k\le B\)
of length N. The \(a_k\) are integers. For \(0\le i<j\le N\) put
\[
 A_i=\sum_{k<i}a_k,\qquad
 C_{i,j}=\sum_{k=i}^{j-1}3^{j-k-1}2^{A_k-A_i}.
\]
The usual odd Collatz equations \(2^{a_k}x_{k+1}=3x_k+1\) give
\[
               2^{A_j-A_i}x_j=3^{j-i}x_i+C_{i,j}.
\]
The theorem applies also in the absence of a supplied orbit.

Fix any \(\delta>0\), write \(R(n)=\prod_{p\mid n}p\), and use
binary logarithms. Then the size of a list of intervals satisfying
\[
 \begin{split}
   & i_1<i_2<\cdots<i_m,\qquad j_1<j_2<\cdots<j_m,\\
   & \log\big(C_{i_l,j_l}/R(C_{i_l,j_l})\big)\ge\delta N
                         \quad(1\le l\le m)                       \tag{1}
 \end{split}
\]
is bounded by a constant depending only on \(B,\delta\).

In particular at **any common window length**, even if it changes
with N, only boundedly many windows in the whole word can have this
much loss. For windows of length at least \(\sigma N\), \(\sigma>0\)
fixed, one can replace the last test by
\(R(C_{i,j})\le C_{i,j}^{1-\eta}\) for any fixed \(\eta>0\), with
the bound then depending on \(B,\sigma,\eta\). Indeed
\(C_{i,j}\ge 3^{j-i-1}\). In a cyclic word, unroll two copies to
test every rotation of a full period. A fourfold odd cycle would
have bounded exponents since \(2^{a_k}=(3x_k+1)/x_{k+1}\le 13\).

The order of **both** endpoints is important. We make no assertion
here that a nested chain has bounded length.

## 2. Passing to two moving coordinates

Suppose (1) holds with unbounded m on a sequence. Retain a sublist
still of unbounded length with both start and end diameters \(o(N)\).
For example partition each axis into \(\lfloor m^{1/4}\rfloor\)
nearly equal pieces and take the most occupied cell. Take u,v to
be the first start and first end in the retained list.
Since \(\log C_{i,j}\le (B+3)(j-i)\), we have \(v-u\gg_{B,\delta}N\).
Use
\[
     U_i=C_{0,i}/3^i,\qquad
     z=\frac{3^{v-u}}{2^{A_v-A_u}},\qquad
     w=\frac{C_{u,v}}{2^{A_v-A_u}},\qquad
     H=h(z)=\max((v-u)\log 3,A_v-A_u)\asymp N .
\]
Here h is the absolute logarithmic Weil height in binary units.
For each retained pair \((i,j)\) set
\[
   a=(U_i-U_u)3^u/2^{A_u},\qquad b=(U_j-U_v)3^v/2^{A_v},\qquad
   f=w-az+b=3^{v-j}2^{A_i-A_v}C_{i,j}.                             \tag{2}
\]
These local parameters a,b have height \(o(N)\) uniformly by
[Corners, (1)](CORNERS.md). The first pair gives \(a=b=0\).
The a's are distinct and the b's are distinct. For primes outside
2 and 3, \(v_p(f)=v_p(C_{i,j})\). The rational z is a unit
outside 2 and 3, and w is integral there.

We use a field of sequences to keep the algebraic alternatives fixed.
Concretely pass to a nonprincipal ultrafilter on the sequence of
examples. Equalities, inequalities and asymptotic conditions below
hold along that ultrafilter. This permits the use of a field F of
rational sequences modulo equality on a set in the ultrafilter.
The elements of height \(o(N)\) form a subfield k by the height
inequalities. A rational sequence algebraic over k also has height
\(o(N)\), by the elementary height bound for roots. In particular
z is transcendental over k. We consider whether w is algebraic
over \(k(z)\). Every argument uses only finitely many rational
functions at a time. The parameters in (2) can be taken for every
**fixed** index in the retained list.

Here and below we use the following convention for applying Vojta to
a finitely generated subfield of F over \(\mathbb Q\). Choose a model
of the field using its finite rational generators and take a smooth
projective resolution, arranging that any specified finite list of
functions gives morphisms to the projective line and that the
selected union of zero and polar supports has normal crossings.
The sequence defines rational points on a fixed dense open of this
model. Indeed a finite generating set of the ideal of relations
vanishes on a set in the ultrafilter, and each nonzero element of
the function field is defined and nonzero there after discarding a
set outside the ultrafilter. Thus the points avoid **each fixed**
proper closed subset along the ultrafilter. This applies to the
exceptional set for each fixed tolerance. Their ample height is
\(O(N)\), since the projective coordinates on a common open are
fixed rational functions of generators of height \(O(N)\).
Consequently
\[
                  h_{K_X+D}\ \le\ N^{(1)}(D)+o(N).                 \tag{3}
\]
The error assertion means first fixing an arbitrarily small tolerance
and then taking the limit, since the ample height has a fixed linear
bound. We use the reduced divisor D supported on the zeros and poles
of specified functions. Outside finitely many primes its contact is
tested by reduction of those functions to zero or infinity. This
follows by spreading out the morphisms and the equality of reduced
supports. For an integrality test one may mark just the poles.

## 3. The independent case

Suppose w,z are algebraically independent over k. Take m now to be
a large **fixed** number of retained pairs including the first one.
Index their data by l. Use the field generated by the small parameters
and z,w, and choose a transcendence basis \(t_1,\ldots,t_r\) of
the small parameter field over \(\mathbb Q\), from among its generators.
Take D to mark the zeros and poles of these \(t_i\), z and every
\(f_l\). The small parameters contribute only \(o(N)\) to the
contact count. Thus with \(C_l=C_{i_l,j_l}\)
\[
                  N^{(1)}(D)\le\sum_l \log R(C_l)+o(N).           \tag{4}
\]

For each l the top differential
\[
   d\log t_1\wedge\cdots\wedge d\log t_r\wedge
                          d\log z\wedge d\log f_l
\]
is a global section of \(K_X+D\). In normal crossings coordinates
the logarithmic differential of a function supported on D is a sum
of regular differentials and constant multiples of \(du/u\) for
local boundary coordinates u. The sections are nonzero by independence
in characteristic zero. In the common rational frame ending in
\(d\log z\wedge dw\), their coefficients are \(1/f_l\), since
the small parameter differentials vanish after wedging with the
first r factors. The height of the resulting projective tuple is
at most \(h_{K_X+D}+O(1)\) off the base locus. This follows also
by resolving the base ideal and dropping the effective fixed divisor.

At primes other than 2 and 3 this projective height collects
\(\sum_{p>3}\max_l v_p(C_l)\log p\). At \(2,3,\infty\) take the
first coordinate \(1/w\) as a lower bound for the maximum. By the
product formula its contribution there is \(-\log C_{u,v}\),
since the latter numerator is prime to six. Consequently
\[
           h_{K_X+D}\ge
     \sum_{p>3}\max_l v_p(C_l)\log p-\log C_{u,v}-O(1).            \tag{5}
\]

We also need to control excess multiplicities shared by two entries.
For \(l\ne n\) put
\(g=f_l-f_n=(a_n-a_l)z+(b_l-b_n)\). Both coefficients are nonzero
and of height \(o(N)\). Divide by the constant coefficient and
write the other summand as a reduced rational \(P/Q\).
Then
\[
       \log\max(|P|,|Q|)=H+o(N),\qquad
       \log R(|PQ|)=o(N).
\]
The second statement uses the support of z. The ordinary abc
inequality for \(P,Q,P+Q\), in the appropriate order with signs,
gives
\(\log R(|P+Q|)\ge H-o(N)\), since \(P/Q\ne-1\).
Also \(\log |P+Q|\le H+o(N)\). Multiplication by a rational of
height \(o(N)\) adds at most \(o(N)\) to the sum of excess positive
valuations. As \(\min(v_p f_l,v_p f_n)\le v_p(g)\) for \(p>3\),
\[
       \sum_{p>3}\big(\min(v_p C_l,v_p C_n)-1\big)_+\log p=o(N).
\]
There are only boundedly many pairs. To see how to use this,
replace the right side of (4) by the sharper
\(\log R(\prod_l C_l)+o(N)\), which follows from the same contact
test. For each p the sum of the excesses beyond the largest is
bounded by the sum of the pairwise minimum excesses. Combine
(3) and (5) to obtain
\[
                 \sum_l\log(C_l/R(C_l))\le \log C_{u,v}+o(N).
\]
This contradicts (1) for \(m>(B+3)/\delta\).

## 4. Dependence forces a power parametrization

Suppose w is algebraic over \(k(z)\). Take a finitely generated
subfield \(k_0\) of k over \(\mathbb Q\) containing the coefficients
of one nonzero relation. Use a smooth projective model X of
\(k_0(z,w)\), with a morphism to a projective model of \(k_0\).
Use D marking the zeros and poles of z and the poles of w, with
normal crossings after resolution. The count in (3) is \(O(1)\)
because of integrality and the unit property. The heights on the
base are \(o(N)\) for ample bundles by the choice of generators.

On a geometric generic fibre curve, the degree of \(K_X+D\) cannot
be positive. Indeed a high fixed multiple of that bundle minus
\(z^*\mathcal O(1)\) would then have a nonzero section on the
generic fibre by Riemann–Roch. One may work on the smooth generic
fibre over \(k_0\), since any geometric components are conjugate,
and the relative and absolute canonical bundles agree there up
to a constant line. A rational extension of this section to X has
poles only on vertical divisors. A sufficiently large effective
divisor from the base removes them. To see this choose a hypersurface
of a projective embedding of the base through the proper closed
images of the pole divisors, and take a high multiple of its pullback.
The ensuing height inequality on the open where the section does
not vanish gives
\[
                 H\le m_0 h_{K_X+D}+o(N)
\]
for a fixed positive \(m_0\), contradicting (3). If the base is a
point no vertical correction is needed.

The zeros and poles of z already mark two or more points on each
component. Thus the degree must be zero, the genus is zero and
there are exactly two marked points. Over a finite extension of
the parameter field, use a coordinate t with these points at zero
and infinity. Then \(z=t^d\) for a fixed \(d\ge1\), absorbing a
constant into t. This also follows from the two totally ramified
points in Riemann–Hurwitz. The function w is Laurent polynomial
in t, since no other poles are allowed.

For precision about specialization, we may embed the algebraic
extensions in the ultraproduct of the algebraic closures of the
rationals, choosing the component compatible with z,w. Each fixed
algebraic coefficient then specializes to algebraic numbers of
bounded degree and height \(o(N)\) by its fixed degree equations
over the small field. Every t belongs to the fixed number field
generated by \(2^{1/d},3^{1/d}\) and the d-th roots of unity.
At primes over 2, the normalized valuation of t is
\(-(A_v-A_u)/d\), and at primes over 3 it is \((v-u)/d\).
Both magnitudes are of order N. The corresponding valuations
of w are \(-(A_v-A_u)\) and 0. Each nonzero coefficient has
valuation \(o(N)\) there, since the degrees are bounded.
The highest Laurent term thus dominates at 2 and the lowest at 3.
We conclude
\[
             w=F(t)=\sum_{\nu=0}^d c_\nu t^\nu,\qquad c_0c_d\ne0.
                                                                    \tag{6}
\]
In particular the expression (2) at the real place gives
\(\log C_l\le H+o(N)\) for every fixed l. Indeed
\(|F(t)-a_l t^d+b_l|\le 2^{o(N)}\max(1,|z|)\), and the shift
exponents in (2) differ from the central ones by \(o(N)\).

## 5. Bad windows force tangencies

Discard at most two fixed indices where the leading or constant
coefficient of \(G_l(T)=F(T)-a_lT^d+b_l\) vanishes. If \(G_l\)
is squarefree, apply the moving binary form inequality to the
homogenization of \(G_l\) multiplied by \(XY\), at \((t:1)\).
The degree is \(d+2\). Its coefficients have height \(o(N)\).
The field needed for this application has bounded degree and
normalized log discriminant \(o(N)\). Indeed t is in a fixed field
and we adjoin finitely many coefficients of bounded degree and
height \(o(N)\). One may choose an integral primitive generator of
height \(o(N)\) by clearing denominators and taking a bounded
integer linear combination separating all the embeddings. The
discriminant of its minimal polynomial bounds the field discriminant
and has log size \(o(N)\).

Outside 2 and 3 the specialized t is a unit. Coefficient denominators
contribute \(o(N)\) to the normalized count. At every other prime
where contact occurs (2) forces divisibility of \(C_l\). Thus
\[
     \log R(C_l)\ge d\, h(t)-o(N)=H-o(N).
\]
Here one lets the fixed tolerance in the inequality tend to zero
after taking the ultralimit. This contradicts (1) and (6). All
remaining fixed indices must give a nonzero multiple root r of
\(G_l\), hence
\[
 a_l=c_d+\sum_{0<\nu<d}\frac{\nu}{d}c_\nu r^{\nu-d},\qquad
 b_l=-c_0-\sum_{0<\nu<d}\frac{d-\nu}{d}c_\nu r^\nu .               \tag{7}
\]
If there are no internal terms, (7) already contradicts distinctness.

Otherwise let u',v' be the smallest and largest internal exponents
with nonzero coefficients. Write \(\alpha=d-u',\ \beta=v'\).
After multiplying the first equation by \(r^\alpha\), its polynomial
has degree at most \(\alpha\), with a nonzero constant and leading
coefficient \(a_l-c_d\). The second equation has degree \(\beta\),
nonzero leading coefficient and constant \(b_l+c_0\).
Take their resultant in r, treating the two parameters a,b as
variables. Its bidegree is at most \((\beta,\alpha)\) and its
coefficient at \(a^\beta b^\alpha\) is nonzero. In the Sylvester
determinant selecting all those parameter terms is exactly the
determinant for \(r^\alpha\) and the constant 1 with prescribed
degree bounds \(\alpha,\beta\), which is a signed permutation
determinant. The resultant vanishes at every pair in (7).

Choose finitely many retained indices exceeding the uniform bound
of [Corners](CORNERS.md) for this rectangle, allowing for the two
discarded indices. On a set in the ultrafilter the resultant
specializes to a polynomial with nonzero upper corner and vanishes
on all these pairs. Equation (2) makes the two coordinates separate
invertible affine images of the \(U_i,U_j\) in Corners. Both indices
increase. This contradiction finishes the proof.

## Scope

For a primitive period with total exponent A and length p the
full-length window at i has \(C_{i,i+p}=(2^A-3^p)x_i\).
Large radical for these products is compatible with the presence
of a cycle. Neither that identity nor the theorem supplies a
repeated prime factor of macroscopic size. The proof of (1) is
written, including its use of algebraic geometry. The principal
points for independent review are the specialization in §4 and
the exclusion of tangencies in §5.
