# Bounded memory at arbitrary drift for one approximate clock

**Proposed written theorem.** A fixed number of large integer labels
can generate a growing alphabet of short linear combinations. Even
with sublinear errors in the block clocks, there is a uniform bound
on the suffix needed to determine an integer state. No hypothesis
restricts the ratio of the two clock rates.

Two approaches are given. The first allows explicit memory and end
margins but uses the rational Subspace Theorem. The second avoids that
theorem in several cases, including the ratio of the all-odd
multipliers. Its key step uses multipliers polynomial in the large
labels themselves. A local field calculation shows why the possible
rational ratios of the rates play a different role in this proof.

Compare the fixed-dictionary result for arbitrary comparable lengths
in [Tiles](https://github.com/GettysburgResearch/collatz/blob/9649e4d5/research/delayed-parity-20261212/escape/TILES.md).
That result already uses shifts of one high-precision relation.
Here a single approximate clock allows a degree count, small moving
coefficients and a localization at the first surviving term as in
[Elimination](../curves/ELIMINATION.md). See [Future](FUTURE.md)
for effective thresholds near criticality, including growing numbers
of large labels.

## 1. Statement

Consider any sequence with integral \(L\to\infty\). Fix positive
integers \(s,Z\). Let \(q\ge0\) be integral with
\[
        q(\log_2 3)/L\to\gamma<\infty,\qquad \eta=\max(1,\gamma).
\]
For each member of the sequence suppose integers \(y_i>0\),
\(0\le i\le m\), satisfy
\[
         2^{\ell_i}y_{i+1}=3^{q_i}(y_i+b\cdot a_i),
                    \qquad 0\le i<m .                             \tag{1}
\]
Here \(b\in\mathbb Z^s,\ a_i\in\mathbb Z^s\), and
\[
\begin{split}
 y_0,\ \|b\|_\infty &\le 2^{ZL},\qquad
            \log_2(1+\max_i\|a_i\|_\infty)=o(L),\\
 \ell_i,q_i&\ge0,\quad k_i\ge1,\qquad
  \max_i\max(|\ell_i-k_iL|,|q_i-k_iq|)=o(L)
\end{split}
\]
with integral clocks. There is no upper bound on \(k_i\).
Call \((k_i,\ell_i,q_i,a_i)\) a letter. Let r count the different
letters in the given path.

Put
\[
        A=(s+1)\lfloor Z/\eta\rfloor,\qquad B=(s+1)Z .
\]

* For all sufficiently large members of the sequence, **equal
  suffixes of A letters force equal states** among the indices
  \(A<i\le m-B\). The rule can depend on the given path.
  In particular pairwise distinct boundary states force
  \[
                        m\le A+B+r^A .                             \tag{2}
  \]
  The full assertion uses the Subspace Theorem. The threshold for L
  is ineffective.
* For \(\gamma\le1\) or \(1/\gamma\) irrational, the same conclusion
  with an unspecified constant end margin in place of B has a proof
  without the Subspace Theorem. The memory A is unchanged.
  With exact clocks and a bounded alphabet there is also a proof
  without the Subspace Theorem for the remaining slopes, using
  [Regularity](../curves/REGULAR.md).

For example take r fixed binary words of length L, each with the
same number q of ones. The shortcut Collatz equation has
\(2^L x_{i+1}=3^q x_i+C_i,\ 0\le C_i<3^L\).
Take \(y_i=3^q x_i,\ b\) the list of corrections, and the \(a_i\)
individual coordinate vectors. For \(x_0\le 2^L\), take \(s=r,\ Z=3\).
Without any restriction on the common q, (2) gives eventually
\[
                         m\le 6(r+1)+r^{3(r+1)}
\]
if the boundary states are distinct. This uniform version follows
by passing to a convergent subsequence of grades if it were to fail.
In the range \(\gamma>3/2\) the bound improves to
\(4(r+1)+r^{r+1}\). The same setup permits counts within \(o(L)\)
of q by using \(M=3^{\max q_i}\), states \(Mx_i\), and corrections
\(M C_i/3^{q_i}\). The actual number of different correction labels
must still be bounded here, or the more general small linear
combination hypothesis in (1) must be checked.

## 2. The scale field and a degree bound

Work on a putative countersequence, passing to a nonprincipal
ultrafilter. A statement about individual elements of the sequence
will be used on a set in this ultrafilter. Write \(\Omega\) for
the field of rational sequences of height \(O(L)\), with equality
along the ultrafilter. Use base-two logarithmic height
\[
           h(a/b)=\log_2\max(|a|,b)
\]
in lowest terms with \(b>0\), and \(h(0)=0\).
Let K be its subfield of sequences of height \(o(L)\).
The assertions about growth and the limits below are along this
ultrafilter. The elementary bounds on heights of a sum, product
and inverse show that these are fields. On \(\Omega^*\) use
\[
             w_2(u)=\lim v_2(u)/L,\qquad
             w_\infty(u)=-\lim\log_2|u|/L .
\]
Both are additive valuations trivial on \(K^*\). In particular
the usual triangle inequality loses at most \(1/L\) before taking
the second limit. Give zero valuation \(+\infty\) in both cases.
The element \(T=2^L/3^q\) has normalized height \(\eta\) and
\(w_2(T)=1,\ w_\infty(T)=\gamma-1\).
It is transcendental over K, since a nonzero polynomial over K
has a unique least binary order among its nonzero terms at T.
Identify \(K(X)\) with \(K(T)\) by this evaluation.

Let \(b_0=y_0,\ b_1,\ldots,b_s\) be the integer labels. Choose
\(e_1,\ldots,e_d\) among them forming a \(K(T)\)-basis of their
span. We will use the following degree estimate. There are
\(D,\mu_{jl}\in K[X]\), with \(D\ne0\), such that
\[
           D(T)b_j=\sum_{l=1}^d \mu_{jl}(T)e_l,\qquad
           \deg D,\deg\mu_{jl}\le d\lfloor Z/\eta\rfloor .          \tag{3}
\]

To prove it let \(D_p\) be the K-dimension of the span of
\(T^i b_j,\ 0\le i<p,\ 0\le j\le s\). Consider the polynomial
relations among the labels over \(K[X]\). Choose a basis for their
module with independent leading coefficient rows. This is possible
by starting with finite generators over the polynomial PID and
cancelling dependent leading rows using monomial multiples of the
others, deleting zero rows. The sum of one plus degree over the
remaining rows decreases at each step. The resulting rows are
independent by their leading vectors. There are \(s+1-d\) of
them. If their degrees sum to c, then \(D_p=dp+c\) for large p.
Indeed the degree of a polynomial combination of these rows is
the maximum of the degrees of its individual terms.

For \(a=\lfloor Z/\eta\rfloor\) we have
\[
                            2D_p\le D_{2p+a}.
\]
In fact a nonzero element in the intersection of the first p
positions and their translate by \(T^{p+a}\) would give
\(T^{p+a}=U/V\) with U and V in the first span. Clearing the same
denominator \(3^{q(p-1)}\) and the finitely many K-denominators
in both gives
\[
                (p+a)\eta\le (p-1)\eta+Z ,
\]
which is false. The height bound uses that all \(b_j\) are
**integers**. Substitution of \(D_p=dp+c\) gives \(c\le da\).
Solve the relation system for the complementary labels by Cramer's
rule. The matrix on those columns is invertible since the chosen
labels are a basis. Every determinant used has degree at most c.
This proves (3), including the case of no relations with \(D=1\).

## 3. A valuation estimate using fixed rational forms

For polynomials \(R_l\in K[X]\) with some nonzero constant
coefficient, the independent labels in (3) satisfy
\[
                  w_2\left(\sum_l e_l R_l(T)\right)\le d Z .       \tag{4}
\]

Here are details reducing the moving coefficients to the ordinary
[rational Subspace Theorem, §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Suppose the value on the left is \(\lambda>d Z\). Write
\(p=\max\deg R_l\), and permute so \(R_1(0)\ne0\).
Let \(C_j\) be the rational span of monomials of degree at most j
in the finitely many coefficients of all \(R_l\), as elements of K.
The dimensions \(c_j\) grow at most polynomially and are positive,
so one can fix j with
\(\lambda c_j>d Z c_{j+1}\). Take bases for these two nested
spaces. For a fixed large integer M use the vector of coordinates
\[
          u\,T^i e_l,\qquad
          u\text{ in the basis of }C_{j+1},\
          0\le i<M+p,\quad 1\le l\le d .
\]
All coordinates are rationally independent as sequences, by the
choice of the \(e_l\) and transcendence of T.

At the real and ternary places use the coordinate forms.
At two replace \(M c_j\) coordinate forms from the \(l=1\) group
by the fixed rational forms representing
\[
             v\,T^i\sum_l e_l R_l(T),\qquad
             v\text{ in the basis of }C_j,\quad 0\le i<M .
\]
The replacements are independent with the remaining forms. In
each diagonal block at i, multiplication by \(R_1(0)\) gives an
injective map \(C_j\to C_{j+1}\). Choose a nonsingular minor to
select the columns to replace. Terms of larger X-degree use only
later blocks, so the full minor is triangular by blocks.

Each replacement changes the normalized binary order from
\(i+w_2(e_1)\) to \(i+\lambda\). The gain is
\(\lambda-w_2(e_1)\). To account for this subtraction,
bound the original three-place cost of every \(l=1\) coordinate by
\(Z-w_2(e_1)\), and those for other labels by Z. Equivalently, cancel
the original binary factor **before** charging the replacement.
The normalized base-two log of the product of absolute values is
therefore at most
\[
            (M+p)c_{j+1}dZ-Mc_j\lambda <0
\]
for large M. Here T is an S-unit for \(S=\{2,3,\infty\}\), and all
the u have negligible height.

Clear the denominators of the fixed basis elements u at cost
\(o(L)\) in the log product, and the powers of three at zero
three-place cost. The integer vector has height bounded by
\(2^{O(L)}\). Primitive reduction cannot increase the product.
The exponential saving now puts the vectors in finitely many
proper rational subspaces by the cited theorem. Take M large
enough that the dimension is at least three. Membership in one
of the finitely many subspaces along the ultrafilter contradicts
the established independence. This proves (4).

## 4. Locating the first surviving term

All the coefficients of (3) are represented by sequences of
rationals of sublinear height. The identities are exact on a set
in the ultrafilter. Work with these representatives. Set
\[
 t_i=\sum_{j<i} k_j,\qquad
 \delta_i=\prod_{j<i} 2^{\ell_j-k_jL}3^{k_j q-q_j},\qquad
 U_{il}(X)=\sum_{j=1}^s (a_i)_j \mu_{jl}(X).
\]
Write a polynomial of possibly unbounded degree in each member
of the sequence,
\[
            F_l(X)=\mu_{0l}(X)+
                  \sum_{i<m}\delta_i X^{t_i}U_{il}(X).             \tag{5}
\]
Its coefficients may have very large denominators. The exact
identity from (1)–(3) is
\[
                  \sum_l e_l F_l(T)=D(T)\delta_m T^{t_m}y_m.      \tag{6}
\]
The same formula holds at every earlier boundary on truncating
the input sum in (5) there.

Suppose that the first nonzero vector coefficient in (5) occurs
at degree t with \(t<t_m-B\). If this happens along the
ultrafilter let p be the largest index with \(t_p\le t\).
Divide by \(\delta_p X^t\) and take the next \(B+1\) coefficients.
These give polynomials \(R_l(X)\) over K with some \(R_l(0)\ne0\).
Indeed an input contributing at \(t+u\) has
\(t+u-A\le t_i\le t+u\), so \(|i-p|\le A+u+1\).
The ratio \(\delta_i/\delta_p\) therefore has sublinear height
for each fixed u. This also applies to the initial term if it
contributes, by viewing it as a term at \(t_0=0\).

We have
\[
                 w_2\left(\sum_l e_l R_l(T)\right)\ge B+1 .        \tag{7}
\]
For clarity, the valuation estimate here is on the actual rational
sums before taking limits. There is an \(\epsilon_L\to0\) which
bounds the normalized clock errors, the normalized logarithmic
heights of coefficients in (3), and the normalized logarithms
of the letter entries. Every discarded term of degree \(t+u\),
\(u\ge B+1\), after dividing by \(\delta_p T^t\), has
normalized binary order at least
\[
                  u-(A+u+2)\epsilon_L .
\]
The same estimate holds on the right of (6) with \(u=t_m-t\)
by integrality of \(y_m\). The bound is increasing in u for
large L. Arbitrarily many discarded terms still obey its minimum.
There are no lower terms in (5). This proves (7), contradicting
(4) since \(B\ge dZ\).

Consequently all vector coefficients in degrees below \(t_m-B\)
vanish. For \(t_i>A,\ t_i\le t_m-B\), the input prefix through
\(j<i\) in (5) has no terms below \(t_i\). At these boundaries,
writing \(U_{jl,v}=[X^v]U_{jl}\), one obtains
\[
 D(T)y_i =
  \sum_{l=1}^d e_l
  \sum_{\substack{j<i\\t_i-t_j\le A}}
     \frac{\delta_j}{\delta_i}
        \sum_{v=t_i-t_j}^A U_{jl,v} T^{v-(t_i-t_j)} .            \tag{8}
\]
There is no initial polynomial term because \(t_i>A\).
All relative clocks and coefficients used on the right are
determined by at most the last A letters, and \(D(T)\ne0\).
This proves the common suffix rule. In particular it applies at
all \(A<i\le m-B\) even when some individual \(k_i\) are large.
If the rule failed on any countersequence, choosing the ultrafilter
there would give the contradiction just proved. Counting those
indices gives (2).

## 5. A multiplier argument without the Subspace Theorem

For the weaker assertion in §1 it suffices to exclude a first
nonzero coefficient in (5) with \(t_m-t\to\infty\).
Indeed, if no constant end margin works, take a subsequence of
failures with equal suffixes and distinct states at two indices
whose remaining numbers of blocks both tend to infinity.
Formula (8) would force equality unless such a first nonzero
coefficient exists.

At such a coefficient, perform the normalization in §4 and take
**every fixed degree** in turn. This gives
\(R_1,\ldots,R_d\in K[[X]]\), some \(R_l(0)\ne0\), with
\[
                w_2\left(\sum_l e_l R_{l,<n}(T)\right)\ge n
                          \qquad(n\ge1),                          \tag{9}
\]
using truncations below n. This is the proof of (7) at each fixed
precision. The Laurent series field \(K((X))\) contains \(K(T)\)
via \(T\mapsto X\). Put \(F=K(T,e_1,\ldots,e_d)\).

We first prove a sufficient condition for the impossibility of
(9). Suppose
\[
                 F\otimes_{K(T)} H\text{ is a domain}              \tag{10}
\]
for some subfield H of \(K((X))\) containing \(K(X)\) and all
the \(R_l\). Then \(\sum e_l\otimes R_l\ne0\) by independence over
\(K(T)\), and multiplication by it is injective.

Let \(V_j\) be the \(K(T)\)-span of all monomials in the \(e_l\)
of degree at most j, including one. Write \(d_j=\dim V_j\).
Since \(1\le d_j\le\binom{j+d}{d}\), for any fixed
\(0<c<1/\eta\) we can choose j with
\[
                          d_j>(1-c)d_{j+1}.
\]
Choose monomial bases for these two spaces.
Multiplication by each \(e_l\) gives a matrix over \(K(T)\)
from \(V_j\) into \(V_{j+1}\). Clear all these denominators by
the same nonzero polynomial, giving matrices \(M_l(X)\) over
\(K[X]\). The series matrix
\[
                         G(X)=\sum_l R_l(X) M_l(X)
\]
has full column rank over \(K((X))\), by (10) and a nonzero
maximal minor already over H.

For large n put \(h=\lfloor cn\rfloor\). Seek a polynomial column
Q with \(d_j\) entries of degree below n, killing the coefficients
of \(GQ\) at degrees \(h,\ldots,n-1\). The solution dimension over
K is at least \(nd_j-(n-h)d_{j+1}\), unbounded with n.
Solutions with \(GQ\equiv0\bmod X^n\) have bounded dimension.
In fact choose a nonzero maximal minor of order of vanishing a
at zero. Its adjugate identity gives \(X^{n-a}\mid Q\)
for these solutions when \(n>a\). Hence we can take
\[
             GQ\equiv P\pmod {X^n},\qquad
                    0\ne P,\quad\deg P<h .                       \tag{11}
\]

With \(v_i\) the chosen monomial basis of \(V_{j+1}\), the value
\(Y=\sum_i v_i P_i(T)\) is nonzero by independence. But
\(w_2(Y)\ge n\). Indeed replace \(R_l\) by its truncation below n,
use the matrix identities for multiplication and (9), and note
that the multiplier Q, the common denominator polynomial and
the monomial basis have nonnegative binary order at T. Terms
of degree at least n discarded in (11) have order at least n.
Clearing \(3^{q(h-1)}\) and the K-denominators, the ordinary
integer size bound gives
\[
                         n\le (j+1)Z+(h-1)\eta.
\]
This contradicts \(c\eta<1\) for large n. This proves the
sufficient condition. It is essential that Q has one polynomial
entry for **each** monomial basis element. Killing the band with
a single scalar multiplier would require a much smaller drift.

## 6. Why the domain condition holds at many rates

We give the field argument since it also distinguishes the two
growth rates in this question. A standard elementary fact used
below is that for fields \(E\subset J\) of characteristic zero with
E relatively algebraically closed in J, the algebra
\(J\otimes_E H'\) is a domain for every field extension \(H'/E\).
Indeed every irreducible polynomial over E stays irreducible over J,
since the coefficients of any monic factor would be algebraic
over E. By the primitive element theorem this proves the assertion
for finite extensions and hence for the algebraic closure of E.
Zero divisors over \(H'\) would be witnessed in a finite span of
elements of J, giving polynomial equations over E, including
nonvanishing of a coordinate in each vector. By the weak
Nullstellensatz those equations would have a solution over the
algebraic closure, which is impossible.

Let E be the relative algebraic closure of \(K(T)\) in F.
This is a finite extension of degree e since F is finitely
generated. For example a transcendence basis of F over \(K(T)\)
is still independent over E, so any finite subextension has
degree bounded by the degree of F over the rational function
field in this basis. We will show that
\[
                         E\otimes_{K(T)} K((X))
                        \text{ is a field} .                      \tag{12}
\]
This suffices for (10) with \(H=K((X))\) by applying the preceding
fact over E to F.

Use the valuation \(w_2\) and, when \(\gamma>1\), also
\(w_\infty\). Denote their positive weights on T by
\(\lambda_2=1\) and, when used, \(\lambda_\infty=\gamma-1\).
Their sum is \(\eta\). For each such valuation v complete E
with respect to it. The completion receives an embedding of
\(K((X))\) by sending X to T, since constants from K have
trivial valuation. Therefore it receives a homomorphism from
the finite algebra in (12). Its image is a finite-dimensional
domain over \(K((X))\), hence a field. Group the valuations by
equality of the kernels. If a group I has image dimension f,
then
\[
                     f\ \ge\ \frac{e}{\eta}
                              \sum_{v\in I}\lambda_v .            \tag{13}
\]

To prove (13), take any basis \(\beta_1,\ldots,\beta_e\) of E
over \(K(T)\), and express its images in a fixed \(K((X))\)-basis
of that quotient field. The finitely many Laurent coordinates
have orders at least \(-a\) for some nonnegative integer a.
For large m take any positive integer u with
\(f(u+a)<em\). Solve over K for polynomials \(P_i\) of degrees
below m, not all zero, such that all the Laurent coordinates of
\(\sum P_i(X)\beta_i\) vanish below degree u. There are at most
\(f(u+a)\) conditions. The actual value
\(z=\sum P_i(T)\beta_i\) in E is nonzero, and for each
\(v\in I\),
\[
                            w_v(z)\ge u\lambda_v-O(1),
\]
by the valuations of the chosen quotient basis elements in that
completion. All constants are independent of m.

Clear the fixed rational-sequence denominators of the \(\beta_i\)
at normalized log cost \(O(1)\), those of the K-coefficients at
cost zero, and the powers of three by \(3^{q(m-1)}\).
The binary order of the resulting nonzero integer is at least
\(u\lambda_2-O(1)\) in normalized units if \(2\in I\), and at
least zero otherwise. If \(\infty\in I\), its normalized log size
is at most \((m-1)\gamma-u\lambda_\infty+O(1)\). Otherwise use
the usual upper bound \((m-1)\eta+O(1)\).
Thus
\[
                   u\sum_{v\in I}\lambda_v\le m\eta+O(1).
\]
Let \(u/m\to e/f\), proving (13).

Distinct kernels are comaximal, so the sum of the image
dimensions is at most e. For \(\gamma\le1\) there is just one
valuation and it gives the full dimension e. For \(\gamma>1\),
different kernels would force equality throughout (13), hence
\(1/\gamma=f_2/e\), impossible when \(1/\gamma\) is irrational.
In both claimed cases the full dimension goes to a field, proving
(12). This argument makes no assertion about splitting at the
remaining rational ratios.

## 7. Exact clocks and finite alphabets

When the clocks are exact, all the \(\delta_i\) in (5) are one.
If the number of letters is bounded, after passing to the
ultrafilter each shifted local sequence in §5 comes from finitely
many possible label entries, now elements of K. More explicitly,
in the interval beginning A positions before the first nonzero
degree, mark the starts of each letter type by a zero-one series,
using a separate mark for the initial term if needed. For negative
positions use zeros. Every fixed coefficient of these indicator
series is eventually specified along the ultrafilter. Formula (5)
then expresses the \(R_l\) by polynomial combinations over K of
these series and a shift by at most A. By
[Regularity](../curves/REGULAR.md), the subfield H of \(K((X))\)
generated over \(K(X)\) by these indicator series is regular
over \(K(X)\). The field fact of §6, applied with H as the
regular extension, gives (10) at every slope. This completes the
second assertion of §1.
