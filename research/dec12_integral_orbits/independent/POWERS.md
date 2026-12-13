# Hermite–Padé approximation after grouping powers

**Proposed written theorem.** Under a high binary valuation hypothesis, most
orders in a dyadic interval admit polynomially independent short approximants.
All their first coordinates vanish at the sampled rational number. In
particular one must allow an extra rational factor in the determinant,
even for an entire basis over the field of rational functions.

We group the terms of each power separately. This keeps the coefficient
bound uniform through a growing number of powers. The rank conclusion
uses a comparison of different truncation orders for the **same**
grouped polynomials.

Use \(\tau=2/3\), \(\sigma=\log_3 2,\ \rho=1-\sigma\), and the sum
of absolute coefficients for the polynomial norm. Take integers \(N\)
large, \(D\ge N,\ 1\le r\le N^{1/6}\) and an integer polynomial F with

\[
 \boxed{\qquad
  |F(\tau)|\ge1,\qquad
  v_2(F(\tau))\ge ND,\qquad
  \|F\|^r\le 3^D .
 \qquad}                                                        \tag{1}
\]

Set \(z=\tau^D,\ L(X)=3^D X-2^D\). Define

\[
 S_j(X)=\sum_{e\ge0} ([U^e]F(U)^j)\,2^{e\bmod D}3^{D-(e\bmod D)}
                 X^{\lfloor e/D\rfloor},\qquad 0\le j\le r .
\]

Then \(S_0=3^D\), \(S_j(z)=3^D F(\tau)^j\), and
\(\|S_j\|\le 3^{2D}\). Grouping F first and taking powers of the
grouped polynomial would instead introduce a denominator clearing
factor of \(3^{jD}\). In particular the \(S_j\) are not assumed to be
powers in the polynomial ring.

For \(N/2\le h\le N\) write

\[
      d=\lfloor \sigma h-3\sqrt h\rfloor,\qquad
      u=\lceil\sqrt h\rceil .
\]

Consider integer rows \(A=(A_0,\ldots,A_r)\) of polynomials of degree
at most d with individual **coefficients** of magnitude below
\(3^{uD}\), subject to

\[
                            A\cdot S\equiv0\pmod {X^h}.             \tag{2}
\]

The following two statements hold with absolute constants.

* Every such row satisfies \(A_0(z)=0\).
* With at most \(O(r\sqrt N)\) exceptional orders h, these rows
  span \(\mathbb Q(X)^{r+1}\). More precisely, in either interval
  \([N/2,3N/4]\), \([3N/4,N]\) the exceptional orders lie within
  \(O(r\sqrt N)\) of one another.

In particular at an ordinary order one can take a square matrix of
these rows whose determinant is a **nonzero** multiple of \(X^h L(X)\).
The \(X^h\) follows by replacing column zero by the product with S,
since \(S_0\) is a nonzero constant. The factor L follows from the
first assertion. This gives a limitation on arguments seeking a
contradiction merely from the full rank of short rows.

For the shortcut Collatz map use
\(F(U)=x+1+\sum_{e\in E}3^{D_e}U^e\) where E consists of the even
departures through \(ND\) steps and \(D_e=\#(E\cap[0,e))\).
Then \(F(\tau)=\tau^{ND}3^{|E|}(1+T^{ND}x)\) by the recurrence in
[Shifts](../tensor/SHIFTS.md). Thus (1) holds for
\(r(|E|+\log_3(x+2))\le D\). For a scalar comparison see
[the missing band test](../tensor/PADE.md). The rank theorem does
not give a polynomial lower bound on the number of departures.

## 1. Short rows and rank

By (1)–(2), \(A_0(z)\) has binary valuation at least hD. After
multiplication by \(3^{dD}\) we obtain an integer of absolute value
at most \((d+1)3^{(d+u)D}<2^{hD}\). This proves the first assertion.

Let \(V\) be the rational linear span of the rows in coefficient
space. Then
\[
                \dim_{\mathbb Q} V\ \ge\
             (r+1)(d+1)-h-3\sqrt h .                              \tag{3}
\]
In fact take the box \([0,3^{uD})\) of integers in every input
coefficient. Each of the h output coefficients in (2) has fewer
than \(3^{(u+3)D}\) possible values by the norm bound on S.
Translate the largest fibre by one member. Its differences are
among the allowed rows. The fibre has size at most
\(3^{uD\dim V}\) by projection onto a suitable subset of the input
coordinates. Comparing with the box size divided by the number of
outputs gives (3).

A subspace of rank k over \(\mathbb Q(X)\) injects into k of its
polynomial coordinates, so contributes at most \(k(d+1)\) rational
dimensions at degree d. Since \(2(d+1)>h+3\sqrt h\) eventually,
(3) gives rank at least r. At an exceptional h the rank is exactly r.

## 2. A long common rational approximation in the exceptional case

Take a primitive polynomial normal vector W to the exceptional
rank-r space, with integer coefficients and no nonconstant common
factor over \(\mathbb Q\). Put \(n=\max_i\deg W_i\) and let
\[
        \nu=\min\left(h,\min_{i,j}\operatorname{ord}_X
                  (W_i S_j-W_j S_i)\right)
\]
with the order of zero infinite. We claim
\[
                 n+h-\nu\le h-d-1+3\sqrt h .                      \tag{4}
\]

Here are details of the polynomial row reduction used for this estimate.
Start with any coefficient-space basis chosen from the allowed rows.
Whenever the leading vectors of the nonzero rows are dependent over
\(\mathbb Q\), use a dependence to cancel the leading vector of a row
of highest degree among those involved, multiplying the other rows
by the needed nonnegative powers of X. Delete zero rows. This decreases
the sum of one plus degree over nonzero rows while preserving their
\(\mathbb Q[X]\)-span. At the end there are r rows \(B_i\) of degrees
\(d_i\le d\). Indeed their leading vectors are independent, so the
degree of a nonzero polynomial combination is the maximum of the
individual product degrees. Consequently the rows are independent
over \(\mathbb Q(X)\), and the module they generate has only
\(\sum_i(d+1-d_i)\) rational dimensions through degree d. By (3),

\[
                         \sum_i d_i\le h-d-1+3\sqrt h.
\]

The signed maximal minors of the reduced rows form a polynomial
multiple \(gW\), by primitivity of W. Their largest degree is
\(\sum_i d_i\), using again independence of the leading vectors.
All reduced rows satisfy (2). Hence
\[
                 X^h\mid g(W_i S_j-W_j S_i)
\]
for all i and j, by expanding a determinant with one column
replaced by the product of the rows with S. Thus \(\deg g\ge h-\nu\).
This proves (4).

To bound the norm of W, return to r independent **original** rows.
Each maximal minor has degree at most \(rd\), and norm at most
\(r!((d+1)3^{uD})^r\). After removing common factors, W can be
taken with
\[
             \log_3\max_i\|W_i\|=O(r\sqrt h\,D).                    \tag{5}
\]
Here one takes a primitive common polynomial divisor over the
integers and removes any remaining common integer content. An
integral polynomial factor of a nonzero degree-k integral polynomial
has norm at most \(2^k\) times the original norm, by multiplicativity
of Mahler measure and its lower bound one on nonzero integral
polynomials. Equivalently, apply
\(1+|\alpha|\le 2\max(1,|\alpha|)\) to the selected roots, and bound
the original measure by the coefficient norm. This suffices since
\(D\ge N\).

## 3. Both places prescribe the degree

From (4),
\[
            n\le\rho h+O(\sqrt h),\qquad
            \nu\ge\sigma h+n-O(\sqrt h).                         \tag{6}
\]
Put \(R_j=3^D W_j-W_0 S_j\). The definition of \(\nu\) gives
\(X^\nu\mid R_j\). As \(S_j(z)\) has binary valuation at least hD
for \(j\ge1\), also \(v_2(W_j(z))\ge\nu D\) for every \(j\ge1\).
But
\[
            \sigma\nu-n\ \ge\
            (\sigma^2-\rho^2)h-O(\sqrt h)
\]
by (6), and this dominates the \(O(r\sqrt h)\) in (5).
Clearing denominators by \(3^{nD}\) proves \(W_j(z)=0\) for
every \(j\ge1\). Primitivity now gives \(W_0(z)\ne0\).

At the real place, use \(R_1\) and (1) to get
\[
     3^{-nD}\le |W_0(z)|\le
        3^{-D}|R_1(z)|\le 3^{O(r\sqrt h\,D)} z^\nu .
\]
Thus \(n\ge\rho\nu-O(r\sqrt h)\). Substituting the lower estimate
for \(\nu\) from (6) gives
\[
                n=\rho h+O(r\sqrt h),\qquad
                \nu=h-O(r\sqrt h).                              \tag{7}
\]

## 4. Comparing two orders

For exceptional \(h\le h'\) in the same one of the two stated
intervals, \(h'\le 3h/2\). Use primes on the data from the second
order. Then
\[
           n+n'\le(5\rho/2)h+O(r\sqrt h)
                  <\min(\nu,\nu')
\]
for large N because \(5\rho/2<1\).
Since \(S_0\) is a nonzero constant, \(W_0 W'_j-W'_0 W_j\) is
divisible by \(X^{\min(\nu,\nu')}\) and has smaller degree.
All these polynomials are zero. Hence the two primitive normals
are proportional by a nonzero rational constant, in particular
\(n=n'\). Equation (7) proves \(h'-h=O(r\sqrt N)\) as claimed.

[Powers.lean](Powers.lean) checks the monomial regrouping, the
finite projection count and the numerical inequalities deriving the
degree bounds, the binary margin and the comparison of orders.
The polynomial row reduction and the remaining estimates above
are written mathematics.
