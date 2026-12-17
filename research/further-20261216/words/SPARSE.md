# Boundedly many exceptional sextuples per doubling of the date

**Proposed written theorem.** Use rational abc and rational-point
truncated Vojta with the hypotheses of [Six Square](SIXSQUARE.md).
For the version with arbitrary exponents also use the fixed-prime
surface conclusion of [Six Power](../offsets/SIXPOWER.md) and its
additional EffectiveSubspace input. The square version is independent
of that extension.

Write $2^{a_i}x_{i+1}=3x_i+1$ on the odd orbit from a positive odd X,
$A_n=\sum_{i<n}a_i$ and $2^{A_n}x_n=3^n X+C_n$. Use binary logs.
For distinct positive dates $n_0<\cdots<n_5=N$ call the tuple bad if
for some integer $k\ge2$ and integers $B_i$ with $k\nmid B_5$,
$$
 \sum_{\substack{q\ {\rm prime},\ q\nmid 6X\\
          k\nmid\sum_i B_i v_q(C_{n_i})}}\log q<cN .              \tag{1}
$$
For the square version only use $k=2$ and all $B_i=1$.

There are absolute constants $c>0$ and $J<\infty$ such that, outside
finitely many X, **each sufficiently late interval $R\le N<2R$
contains at most J bad tuples in total**. The threshold for R can
depend on X. In particular there are $O_X(1+\log T)$ bad tuples
through T, counting choices of the six dates, not choices of exponents.
In the square version this bounds the number of exact squares and of
products with small squarefree part. There is no prescribed ratio
between the six dates in the test.

The key is to compare many nearby tests simultaneously. A short change
of a date translates $C_n/2^{A_n}$ by a rational of small height, up
to scaling. If many translated products are powers, almost every
moving zero must be shared with another translated factor on a
fixed algebraic variety. The possible partners have tightly related
clocks, which reduces the multiplicative test to fewer dates.

## 1. Compactness and the power on a surface

If the assertion fails, for $c=1/j$ and arbitrarily large requested
counts there are infinitely many launches with arbitrarily late
violations. Use the five-date result in [Six Square §1](SIXSQUARE.md)
and [Frame](../offsets/FRAME.md). We may suppose all six dates
are $\gg R$ with an absolute constant, since omitting an earlier
date costs at most $2n_0+\log X$ and the five-date estimate applies
at N. Eventually periodic paths obey the terminal private-prime
bound of [Private](../offsets/PRIVATE.md), with an absolute lower
constant for this fixed number of dates. Use only paths without
repeated states.

In the general case cancel the gcd of k and all coefficients.
The reduced modulus is bounded by Frame for large j. Each reduced
coefficient is coprime to the reduced modulus, since otherwise a
prime dividing both would give a relation on at most five labels
contrary to the five-date estimate at a date $\gg R$. Choose a
prime p dividing the reduced modulus and reduce the coefficients
modulo p. The resulting support is still bounded above by the
original one. There are just finitely many possible
$(p,e_0,\ldots,e_5)$ with $1\le e_i<p$ obtained this way.

Choose one launch and one interval per j, with $\log X=o(R)$,
using [Diagonal §1](../offsets/DIAGONAL.md) simultaneously for
all the tuples in that interval. We can avoid the first j forbidden
pair relations and the first j polynomials nonzero on the diagonal.
Indeed all dates tend to infinity for each chosen launch as R grows.
Require R so large that the five-date bound applies down to the
fixed positive fraction of R under consideration. For each j
partition the twelve numbers $n_i/R,A_{n_i}/R$ into boxes of
side $1/j$ in a bounded region, and partition by the finite list
of p and e. By taking the requested counts large enough one part
still has at least j distinct tuples. Pass to fixed p and e.

Use a nonprincipal ultrafilter in j. Select a countably infinite
list of tuples from these parts, distinct in pairs, indexed by
$r=1,2,\ldots$. A statement about any fixed finite selection holds
on a set in the ultrafilter. Pass to an infinite sublist such that
each date column is constant or injective in r, as a column of
sequences modulo the ultrafilter. Call the latter columns moving.
At least one column moves. Use one tuple as reference, writing
$n_i$ for its dates and $n_{ir}$ for any tuple in the list.
For every fixed r,
$$
    n_{ir}-n_i=o(R),\qquad A_{n_{ir}}-A_{n_i}=o(R).
$$

Set $Y_{ir}=2^{A_{n_{ir}}}x_{n_{ir}}/(3^{n_{ir}}X)$, and use
$Y_i$ for the reference values. Each tuple has a rational locus
of dimension two containing the diagonal, and
$$
                  \prod_i (1-Y_{ir})^{e_i}                       \tag{2}
$$
is a pth power in its rational function field. For squares this
is the argument of Six Square §2 applied separately to each generic
tuple, since the support in (1) has weight $o(R)$. For a general
prime use the fixed-prime conclusion of Six Power. Only the
identity in the function field is needed.

## 2. Coordinates for moving the dates

Use the field K of rational sequences of logarithmic height $o(R)$
inside the field of rational sequences of height $O(R)$ as in
[Kodaira §1](KODAIRA.md). The former is relatively algebraically
closed by the root height bound. Put
$$
    E_i=2^{A_{n_i}}3^{-n_i},\qquad
    f_i=C_{n_i}/2^{A_{n_i}}=x_{n_i}-X/E_i,\qquad
                   Y_i-1=E_i f_i/X .
$$
Each $f_i$ has height $\gg R$, since $C_{n_i}$ is odd.
The similarly defined $E_{ir}/E_i$ is in $K^*$ and
$$
         Y_{ir}-1=E_i(f_i+c_{ir})/X,\qquad c_{ir}\in K .         \tag{3}
$$
For a later date the translation is the intervening offset divided
by three to the power of the date difference. For an earlier date
it is the negative of this expression times $E_{ir}/E_i$.
Both heights are $o(R)$ by the two bounds on date and clock
differences and the intervening affine formula. For each moving
column the $c_{ir}$ are distinct by strict increase of the Y's.

Work in the finitely generated regular field
$G=K(E_i,f_i:0\le i\le5)$ and its compositum with an algebraic
closure $\bar K$. Every expression (2) is a pth power in G.
By [Frame](../offsets/FRAME.md) there is no relation
$$
                 \prod_i (Y_i-1)^{a_i}\in K^*                    \tag{4}
$$
for a nonzero fixed integer vector a. Indeed choose a sufficiently
large prime not dividing the last nonzero entry, and apply Frame
or the five-date estimate to its support. The primes outside $6X$
of an element of $K^*$ have total log weight $o(R)$.

## 3. A common clock for dependent columns

Group moving indices by algebraic dependence of their $f_i$ over K.
This is an equivalence relation because each is transcendental.
In any class we can write
$$
                     E_i=u_i E^{d_i},\qquad
               u_i\in K^*,\quad d_i\in\mathbb Z_{>0}             \tag{5}
$$
for a common E that is a monomial in the $E_i$ and has positive
limiting two-order divided by R.

Here are details. For a dependent pair take a nonzero polynomial
relation over K. At two a monomial $f_i^a f_l^b$ has limiting
negative order divided by R equal to $a w_i+b w_l$, where
$w_i=\lim A_{n_i}/R>0$. The maximum occurs at least twice.
Keep precisely the terms on this face. Substitute $-X/E_i,-X/E_l$
for $f_i,f_l$. The relative two-adic errors have order $\gg R$
since the states are odd. After division by one of the substituted
monomials the result has two-order $\gg R$ or is zero, as all
omitted terms have a strictly smaller limiting weight.
It is a nonzero Laurent polynomial over K at
$U=E_i^a/E_l^b$ for positive coprime a,b with $a w_i=b w_l$.

If $U\notin K$, this is impossible. U is a unit outside two and
three, with $v_2(U)=o(R)$. On its parameter line over K use
the boundary zero, infinity and the distinct nonzero roots of
the Laurent polynomial. If the latter divisor has degree h,
the log canonical height is $h\,h(U)+o(R)$. The truncated
count is at most this quantity less the two-adic proximity to
the reduced roots. That proximity is $\gg R$, by the evaluation
bound, after factoring and removing fixed multiplicities.
This is the moving-parameter Vojta comparison of
[Moving Five §1](../offsets/MOVINGFIVE.md). One only needs the
finitely many elements of K in the polynomial as parameters.
If the evaluation is zero, relative algebraic closure already
gives $U\in K$. This proves commensurability. The subgroup of
$G^*/K^*$ generated by the E's of the class is torsion free of
rank one, so a generator of positive two-order gives (5).

## 4. Which classes could share all moving zeros?

Fix one class I and write $F=K(f_i:i\in I)$. It has transcendence
degree one. First suppose E is transcendental over F.

If there are at least two distinct weights $d_i$ in (5), then
**I has size at most two**. To see this, put $Z_i=Y_i-1$ for
$i\in I$. The locus of Z over K is invariant under
$Z_i\mapsto z^{d_i}Z_i$ since one can vary E independently
of the $f_i$. Its dimension is at most two by the surface
conclusion. It cannot have dimension one when there are two
or more indices. Otherwise every ratio $Z_i^{d_l}/Z_l^{d_i}$
is constant. More explicitly a nonconstant such ratio in F
and the coordinate $Z_i$ would already have transcendence
degree two. A constant ratio contradicts (4).

The locus thus has dimension two. It equals the base change
of its rational locus, which is geometrically integral since
the sequence field contains no algebraic constants over the
rationals other than rationals. Indeed the latter assertion
follows by testing a rational polynomial on the rational terms
of a sequence. The rational locus contains the full diagonal.
The two-dimensional family
$$
                      Z_i=t z^{d_i}\qquad(i\in I)
$$
is therefore dense in the locus, since the weights are not
all equal. For three or more indices there is a nontrivial
integer vector orthogonal to both $(1)_i$ and $(d_i)_i$.
It gives a relation (4), a contradiction.

If all the weights are equal, fix one reference column l of I.
The ratios $E_i/E_l$ have negligible height. Unique factorization
then gives $n_i-n_l=o(R)$ and $A_{n_i}-A_{n_l}=o(R)$. Formula
(3) with this common reference gives
$$
                   Y_{ir}-1=E_l(f_l+c'_{ir})/X
                             \qquad(i\in I).
$$
Within each tuple the translated constants are distinct, and
in each column they are injective in r. Thus on the line of
$f_l$ the finite zeros are simple and unshared.

Next suppose E is algebraic over F. Then each $Y_i$ is algebraic
over $K(E_i)$, and
$$
                       \log x_{n_i}=o(R)\qquad(i\in I).           \tag{6}
$$
Here is a proof. On the curve with coordinates $E_i,1/E_i,Y_i$
the union of their poles has degree at most two on the smooth
proper model, by [Moving Five §1](../offsets/MOVINGFIVE.md)
with these three functions. All denominators outside two and
three divide X. As usual it suffices to spread over finitely
many small parameters, enlarging their field by its relative
algebraic closure in the function field. Since $E_i$ is
nonconstant it has exactly one geometric zero and one pole.
At two both $E_i$ and $Y_i$ tend to zero with order $\gg R$.
Consequently the zero of $E_i$ maps to $Y_i=0$. If (6) fails,
at the real place $E_i$ tends exponentially to zero while
$Y_i>1$ and $\log Y_i=o(R)$, impossible at that same zero.
For an algebraic formulation, take the irreducible equation
in $E_i,Y_i$ after projecting away the inverse coordinate. Its
projective image is attained by the proper curve. Its specialization at $E_i=0$ is nonzero and
has zero constant term by the two-adic orders. It has no
nonzero finite root since the unique point above zero maps
to zero. It is therefore a monomial. At the real place this
term has log magnitude $o(R)$ and the terms containing $E_i$
are exponentially small if (6) fails.

The shifted states also have negligible height, by the bounds
on the changes of date and clock (solve the intervening affine
formula in either direction). Thus
$$
              Y_{ir}=a_{ir} E^{d_i},\qquad a_{ir}\in K^*.
$$
Orient the generator E in (5) as a positive monomial. All
$a_{ir}$ are positive in the ordering on K from the sequences.
Choose one index l of largest weight D in this class. On the
E-line, $1-Y_{lr}$ has a simple root not shared with any other
factor of the class. Take a positive Dth root of $1/a_{lr}$
in a real closure times a primitive Dth root of unity. A
smaller positive exponent cannot give a positive real value
at this root. Equal exponents have distinct coefficients by
strict increase of the orbit coordinates within a tuple.
These roots are distinct for different r. Each $f_i$ is
$x_{n_i}-X/E_i$, so E is algebraic over any one $K(f_i)$
here, and we may use the E-line in place of the class curve.

## 5. Comparing divisors on different curves

We make explicit why a simple unshared zero in one class is
impossible and why two moving columns cannot suffice. Work over
$\bar K$. For each class take the smooth proper curve of its
$f_i$, using the E-line instead in the algebraic case of §4.
The equal-weight case of §4 with E independent uses the
$f_l$-line. All the class curves have genus zero by the
moving-curve argument of Moving Five §1, since each $f_i$ has
denominator a power of two. For clarity the argument spreads
a finite presentation of the curve over the field generated by
its finitely many negligible-height coefficients. The resulting
generic curve has the given geometric function field after
base change. A nonempty pole divisor and genus at least one
would give positive log canonical degree and a truncated pole
count of weight zero. This is impossible since the coordinate
heights are $\gg R$.

Take a smooth projective model W of $\bar K G$ mapping to all
the chosen curves, resolving the graphs. In (2) each moving
factor, apart from a nonzero scalar, is the pullback of a
function of its class curve times a fixed function on W. In the
independent case use $f_i+c_{ir}$ from (3), or the translated
functions with the common reference. In the algebraic case use
$1-a_{ir}E^{d_i}$. Denote the product of the curve functions
in a class, with exponents $e_i$, by $P_{I,r}$. Its pole divisor
before cancellation is independent of r. Its zeros before
cancellation avoid any prescribed finite set of points for
all but finitely many r, by injectivity in each column.

For all but finitely many r, the zeros of $P_{I,r}$ have
multiplicity divisible by p on the class curve itself. Here
are the details.

* The map from W to that curve has smooth fibers away from
  finitely many points by generic smoothness in characteristic
  zero and properness. Thus such a fiber is nonempty and reduced
  as a divisor. No component can be one of the finitely many
  fixed prime divisors from constant factors, poles or the
  multipliers in (3), after excluding finitely many points.
* Two different class curves have dominant joint projection
  from W by algebraic independence of a representative pair.
  A divisor common to fibers of both maps must be in the
  exceptional locus where the fiber of the joint map has
  dimension at least $\dim W-1$. This locus in W is closed and
  proper by upper semicontinuity and the generic dimension
  $\dim W-2$. It contains only finitely many prime divisors.
  Thus after deleting finitely many further points there is
  no shared component across classes.
* On every remaining component the order of (2) equals the
  order on the class curve, which proves the divisibility.

This immediately excludes both cases of simple unshared zeros
in §4, since $p\nmid e_l$. The sole remaining possibility is a
class I with at most two moving columns. For two sufficiently
late distinct choices r and s of the list, $P_{I,r}/P_{I,s}$
has divisor divisible by p, because the fixed poles cancel.
On a genus-zero curve over $\bar K$ it is a pth power.
It follows that
$$
                \prod_{i\in I}
             \left(\frac{Y_{ir}-1}{Y_{is}-1}\right)^{e_i}
                                  \in K^* G^{*p}.                \tag{7}
$$
Indeed the ratio is a pth power over $\bar K G$. To descend
up to a constant, expand a root in a finite Galois extension
of constants. All its conjugates are scalar multiples of it,
as the ratio is defined over K. Choose a K-basis of G and extend scalars to the finite
Galois field, which is linearly disjoint from G by regularity.
In this basis divide the root by any nonzero coefficient. The normalized element is Galois invariant and
belongs to G. The remaining scalar to the pth power lies in K.

Equation (7) forces a power relation of negligible support
outside $6X$ on at most four dates. Some exponent remains
nonzero modulo p. Indeed the two increasing lists of dates in
I differ, so some date in their symmetric difference occurs
just once. Fix their relative order and coincidences in the
ultrafilter. All dates are $\gg R$. After canceling terms
zero modulo p, apply [Diagonal (2)](../offsets/DIAGONAL.md) at
the largest remaining date. We chose the interval sufficiently
late for this four-date bound as well, or can use the five-date
bound from §1. This contradicts (7).

There must have been a moving column. The contradiction proves
the theorem. It still permits rare exceptional sextuples along
an orbit and does not require any such tuple on an escape.
