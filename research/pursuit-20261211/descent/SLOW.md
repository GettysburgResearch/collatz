# Moving coefficients and the cost of low anchors

**PROPOSED written result.** In the arithmetic estimates the rational
coefficient field may be enlarged by stabilized sequences of rationals
with sublinear logarithmic height. In the [binary two-basis estimate](BINARY_BASES.md)
there is also an explicit loss for anchors of small **positive** normalized
height, provided one keeps track of the degrees used in those anchors.
No bound is required on degrees in the binary unit parameters.

## Setting

Use an unbounded positive scale p. For a rational \(a=m/n\) in lowest
terms put \(H(a)=\log_2\max(|m|,|n|)\). Work with a stabilized field of
sequences modulo eventual equality. One may first specify countably
many sequences, then stabilize all rational polynomial tests on those
generators by a diagonal subsequence. Use only sequences with height
\(O(p)\). These form a field under the usual height rules. The elements
with height \(o(p)\) form a subfield L. In particular this field allows
integers that grow arbitrarily quickly subject to that sublinear
bit-length condition. The set of places S below consists of infinity,
two and three.

## A moving-basis version of the arithmetic input

Let \(z_1,\ldots,z_r\) be independent over L. Suppose they are S-integers
after multiplication by one nonzero integer sequence of height \(o(p)\).
For each place \(v\in S\), let \(y_{v,1},\ldots,y_{v,r}\) be any L-basis
of their span with
\[
          \limsup p^{-1}\log_2|y_{v,i}|_v\le h_{v,i}.
\]
Then
\[
                            \sum_{v,i} h_{v,i}\ge0.                  \tag{1}
\]

Take the finite list of entries of all the basis changes from z to the
y's. Write \(A_N\) for the rational span of all monomials of total degree
at most N in these entries, and \(m_N=\dim_{\mathbb Q}A_N\). These
dimensions grow at most polynomially, so there are arbitrarily large N
with \(m_{N-1}/m_N\) arbitrarily close to one. Otherwise they would grow
at least geometrically. Choose rational bases of these spaces nested
by inclusion.

For fixed N use all \(a z_i\), a in the chosen basis of \(A_N\), as
rational coordinates. They are independent over the rationals by
independence over L. At place v use the forms giving all
\(a y_{v,i}\) for a in the basis of \(A_{N-1}\). These forms have
fixed rational coefficients, since multiplying by a basis-change entry
takes \(A_{N-1}\) into \(A_N\). They are independent for the same
reason as the coordinates. Complete them by original coordinate forms.

The normalized log cost of all forms at the three places has limiting
upper bound
\[
        m_{N-1}\sum_{v,i} h_{v,i}+O(m_N-m_{N-1}).
\]
Indeed each fixed a has height \(o(p)\) and the original z have heights
\(O(p)\). The implicit constant is independent of N. If (1) fails,
fix N giving a strictly negative bound. The coordinates have a common
denominator outside S of logarithmic height \(o(p)\): multiply the
given clearing factor by the finitely many denominators of the a's.
Clearing this denominator therefore preserves a strictly negative
bound. Clear powers of two and three, and divide out the common gcd to
get a primitive integer vector. This does not increase the product,
and the logarithm of the largest absolute value is \(O_N(p)\).

The [p-adic Subspace Theorem, Theorem 1.1 in Evertse's notes](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
places the primitive vectors in finitely many proper rational subspaces.
One is met infinitely often, contrary to stabilization and independence
of the original coordinates. In dimension one an exponentially small
product already contradicts primitivity. This proves (1).

## Choosing the unit generators modulo L

Take finitely many positive rational S-unit sequences of height
\(O(p)\), and take limits of their two normalized finite valuations
on a further subsequence. Stabilize on that subsequence. Map their
multiplicative group to \(\mathbb R^2\) by
\[
           U\longmapsto (\lim v_2(U)/p,\ \gamma\lim v_3(U)/p),
                     \qquad\gamma=\log_2 3.
\]
The kernel consists exactly of the units of height \(o(p)\). The
finitely generated image is torsion-free. Lift a group basis to
\(u_1,\ldots,u_d\). Each original unit is an L-element times a Laurent
monomial in these generators.

These monomials are linearly independent over L. Otherwise take a
minimal relation on q distinct monomials. Deleting any one leaves an
L-basis of their span. At each of the three places delete a term of
maximal normalized local log absolute value. The total over places
of each individual monomial's normalized local logs is zero. Thus
(1), applied to the remaining bases, gives that the sum of the three
deleted maxima is at most zero. Comparing to any one term, each maximum
must equal the corresponding value for that term. This holds for every
term. It contradicts the distinct normalized valuation pairs of the
chosen monomials.

The same argument gives the expected local value for any nonzero
Laurent polynomial over L. More precisely, its normalized local log
absolute value tends to the maximum monomial weight at that place.
Indeed replacing a maximal coordinate by the sum with its nonzero
coefficients in L gives another basis. A strict loss on a subsequence
would contradict (1) with the original bases at the other places.
The independent valuation pairs persist on the subsequence, so the
independence argument just given still applies there. This also
gives the corresponding formula for ratios by subtraction.

## Consequence for the general support theorem

In [the primitive support proof](PLUCKER.md) replace the rational
coefficient field of the Laurent polynomials, coordinate spaces and
translation spaces by L, and put \(K=L(u_1,\ldots,u_d)\). All
linear-algebra and module arguments there take place over a field and
are unchanged. In particular the primitive wedge, the filtered
dimensions, and the scalar common-divisor calculation have exactly
the same definitions with this coefficient field. Every nonzero
L-coefficient has normalized log absolute value zero at the three
places.

At the final arithmetic step the bases of the translated space are now
over L. Use (1) on these bases. Each fixed evaluated coordinate is a
finite Laurent combination over L of the original integer columns, and
its denominators outside S are cleared by an integer of height \(o(p)\).
The evaluation is injective over L by independence of the coordinate
generators over K. All the local upper bounds for the chosen bases
remain valid. Thus the support theorem holds over this K, including
with the general local budgets of the [quotient estimate](../arithmetic/QUOTIENT.md).
For \(d=0\) the basis inequality itself follows directly from (1).
The quotient argument is again exterior algebra over the same field.
The [polynomial construction](POLYNOMIAL.md) then works over L as the
field of constants in characteristic zero. In particular one can
force the polynomial images of two columns proportional over L to
retain that proportionality.

## Anchors of small positive height

Here use the original binary field \(K_2\) of
[the direct estimate](BINARY_BASES.md#a-binary-field-and-two-bases).
Let \(a_1,\ldots,a_d\) be nonzero **integer** sequences with
\(\limsup H(a_i)/p\le\epsilon\), and put \(K'=K_2(a_1,\ldots,a_d)\).
No algebraic independence of the anchors is required, even over
\(K_2\).

Let w and v be two \(K'\)-bases of the same r-dimensional space of
integer sequences of height \(O(p)\), with
\[
     \limsup H(w_i)/p\le h_i,\qquad
     \liminf \gamma v_3(v_i)/p\ge k_i .
\]
Suppose a common nonzero polynomial denominator D and a matrix P
over \(K_2[a_1,\ldots,a_d]\) satisfy
\[
                          Dv=Pw,
\]
with all degrees, including that of D, at most C in the anchors.
For an auxiliary integer \(N\ge C\) the following bound holds.
\[
 \boxed{
   \sum_i k_i\le
       \left(\prod_{j=0}^{C-1}\frac{N-j+d}{N-j}\right)
                \left(\sum_i h_i+rN\epsilon\right).}                \tag{2}
\]
The empty product is one. In particular the loss is \(O(\sqrt\epsilon)\)
as \(\epsilon\downarrow0\) with \(d,C,r,\sum h_i\) bounded, by choosing
N of order \(1/\sqrt\epsilon\). The result does not claim a uniform
small error for unbounded anchor degrees.

To prove it, choose the monomial basis of the \(K_2\)-span of degree
at most N in the a's by greedily retaining independent monomials in
increasing graded lexicographic order. Write \(m_N\) for its dimension.
The basis is nested as N increases. The retained exponent vectors
form a downward closed set since a relation expressing a monomial by
earlier ones can be multiplied by another monomial, preserving order.
If \(b_j=m_j-m_{j-1}\), with \(m_{-1}=0\), then
\[
                        j b_j\le (j-1+d)b_{j-1}\qquad(j\ge1).
\]
Indeed count each retained exponent at level j with its j possible
unit decrements, counted with multiplicities given by its coordinates.
Each predecessor at level \(j-1\) receives total multiplicity at most
\(j-1+d\). Summing from one through N gives
\(N m_N\le(N+d)m_{N-1}\). Thus \(m_N/m_{N-C}\) is at most the product
in (2).

Multiply D and P by a common nonzero binary Laurent polynomial and
fixed rational denominator to clear their \(K_2\)-coefficients. Then
multiply by a sufficiently large binary monomial to make every
coefficient an integer sequence. Such a monomial may be taken in
\(K_2\) since there are finitely many coefficients and each binary
power or its inverse can be used to clear its negative exponent.
More explicitly one may take a product of inverses of all occurring
binary monomials with negative exponent on a further subsequence.
All these operations keep the degrees in the anchors unchanged.
The resulting denominator, still denoted D, is a nonzero integer
sequence of height \(O(p)\).

On the right take the \(K_2\)-basis of all \(a^\alpha w_i\) with
\(a^\alpha\) retained through degree N. On the left start with
\(a^\alpha Dv_i\) for the monomials retained through degree \(N-C\).
These lie in the right span by the polynomial identity and are
independent over \(K_2\) by the basis property over \(K'\). Complete
with right columns. All columns are integers. Applying the binary
two-basis estimate gives
\[
                  m_{N-C}\sum_i k_i
                       \le m_N\left(\sum_i h_i+rN\epsilon\right).
\]
The ratio bound proves (2).

These extensions handle changes of coefficients at the indicated
heights. They supply no estimate for replacing an unbounded collection
of independent trajectory states by a fixed finite dictionary.
