# When spatial growth changes the dilation slope

**Proposed written lemma for [finite rank](FINITE_RANK.md).**
The issue here is that the completion of the rotation lattice may
have lost some dimensions of the original span. A degree bound on
the original skew polynomial coefficients alone need not give the
desired spatial bound at the current slope. Instead, if the spatial
bound fails, the growth itself puts another order on the original
span, compatible with all the rotations.

Keep M, $F_i$, G, $L_n$, $\widehat L$, $\sigma$, $\mathcal F$ and
$\mathcal O$ from [the rotation lattice](ROTATION_LATTICE.md).
Suppose there is an $\mathcal F$-linear row assignment $v\mapsto R_v$
on M, with skew Laurent series entries over
$\bigcup_D k(X^{1/(m2^D)})$ for m prime to six, satisfying
$$
      R_{\rho_\zeta v}=\rho_\zeta R_v,\qquad
      R_{\sigma v}=(\sigma R_v)C.                                   \tag{1}
$$
Here $C\in\mathrm{Mat}_r(k[[\tau]])$ and $C^h$ has order p and
invertible coefficient there, where $\lambda=p/h\ge1$. Assume
$R=R_F$ has nonnegative order and satisfies
$$
  R=\sum_{j\ge0}\sum_{x\in m^{-1}\mathbb Z}g_j(x)X^x\tau^j,\qquad
  g(x)=\sum_{j\ge0}g_j(x)\tau^j,\quad
  g(2x)=\tau g(x),\quad \tau g(3x+2)=g(2x+1)C.                      \tag{2}
$$
Assume each j has finite support and R is nonzero.

Set $\gamma=\log_2 3$. We will prove the following assertions.

* If $\lambda<\gamma$ and the bound $|x|\le M_0 2^j$ on the support
  fails for every $M_0$, a quotient rotation lattice has smallest
  slope strictly less than $\lambda$.
* If $\lambda>\gamma$, a quotient rotation lattice has smallest
  slope strictly greater than $\lambda$.

Here a quotient rotation lattice is obtained from the **original**
$\widehat L$ by dividing by a closed $\mathcal O$-submodule stable
under rotations and $\sigma$. We will prove it has a nonempty
basis of rotations over $\mathcal O$ starting with F, integral
invertible rotations and dilation entries of order at least one.
Over $\mathcal D$ the induced dilation has spanning image. Thus
[the slope construction](ROTATION_LATTICE.md#4-the-smallest-slope)
applies anew.

## 1. A degree measurement

For a rational function in fractional powers of X let H be the
maximum of zero and the pole orders at zero and infinity, scaled
so $H(X)=1$. Use zero for the zero function. Take the maximum
over entries for rows or matrices. Thus
$$
 H(AB)\le H(A)+H(B),\quad H(A+B)\le\max(H(A),H(B)),\quad
 H(A^{[2^i]})=2^i H(A).
$$
The last rule uses entrywise powers. For any row series W use
$$
           D_j(W)=\max_{i\le j}2^{-i}H([\tau^i]W),\qquad
           D_j(v)=D_j(R_v) .
$$
These are maxima over only finitely many relevant indices, taken
to be zero on the empty set. In particular $D_j(F)$ is the largest
$2^{-i}|x|$ appearing at any order $i\le j$ in (2).

For any nonzero scalar $A\in\mathcal F$,
$$
                   D_j(AW)=D_{j-o(A)}(W)+O_{A,W}(1).               \tag{3}
$$
Indeed $\sup_i 2^{-i}H([\tau^i]A)<\infty$. This is immediate for
polynomials and is preserved by products of series bounded below in
order. For inverses of nonzero polynomials, factor off a monomial
and expand the remaining inverse geometrically. In any product of
positive order terms, the exponent of two multiplying each coefficient
height is the sum of the preceding orders as an exponent. The sum of
these powers of two at total order n is at most $2^n$ since the
partial sums are distinct nonnegative integers below n. This gives
the claimed bounded supremum for every left fraction. In the
product AW, a term of total order n from index i of A has normalized
height at most
$$
         2^{-n}H([\tau^i]A)+2^{-(n-i)}H([\tau^{n-i}]W).
$$
The first summand is bounded since $n-i\ge o(W)$ for a nonzero
contribution. This proves one inequality of (3), and $A^{-1}$
proves the other.

For right multiplication by a constant-coefficient matrix of order
p with invertible leading term, the corresponding formula is exact,
with a factor $2^{-p}$ from the shift. The upper bound follows term
by term and the lower bound from its inverse of order $-p$. Set
$\alpha=3/2^\lambda$. Equation (1) gives
$$
 \begin{aligned}
 D_{j+p}(\sigma^h v)&=\alpha^h D_j(v),\\
 D_j(\sigma^i v)&\le 3^i D_j(v) \quad(i\ge0),\\
 D_j(\rho_\zeta v)&=D_j(v).
 \end{aligned}                                                     \tag{4}
$$
The first equality uses the scaling of pole orders under
$X\mapsto X^{3^h}$.

## 2. Exponential growth in the two cases

For a nonzero row y over $k[[\tau]]$ put
$$
          w(y)=\min_{0\le a<h}(o(yC^a)-a\lambda).
$$
We use $w(x)=w(g(x))$ when $g(x)\ne0$. As in
[the vector rotation test](VECTOR_ROTATIONS.md), we have
$o(g(x))-p\le w(x)\le o(g(x))$. On following T, w changes by
$-1$ on an even departure and $\lambda-1$ on an odd departure.
The support is closed in both directions under legal steps.
Zero is excluded by (2). Put $z(x)=|x|2^{-w(x)}$.

For $\lambda<\gamma$ the assumed failure of the spatial bound gives
arbitrarily large z. On a forward even step z is unchanged and on an
odd one it is at least
$$
                  \alpha z-2^{-\lambda-w(x)}
                       \ \ge\ \alpha z-2^{p-\lambda}.
$$
Start large enough that this is at least $c z$ with a fixed $c>1$.
There are infinitely many odd steps since a nonzero element of this
lattice cannot be halved forever. After q odd steps the order of the
corresponding row is at most $w(x_{\rm start})+\lambda q+p$ while
its normalized size at that order is at least $2^{-p}c^q z(x_{\rm start})$.

For $\lambda>\gamma$ take a supported ternary unit. Such a unit
occurs after the first odd departure from any supported point.
By doubling, make its absolute value as large as desired. At every
unit y choose $6\le e\le11$ with $2^{e+1}y\equiv4\bmod 9$, possible
since two generates the units modulo nine. Apply e reverse doublings
then the legal odd inverse, obtaining
$$
        y'=(2^{e+1}y-1)/3,\qquad
        z(y')=\alpha^{-1}\big|1-1/(2^{e+1}y)\big|\,z(y).
$$
The result stays a unit, and for sufficiently large $|y|$ its
absolute value increases and the factor for z is at least a fixed
$c>1$. After q repetitions the order is at most
$w(y_{\rm start})+12q+p$.

In both cases, putting $D_j=D_j(F)$, we obtain
$$
                       B=\limsup_{j\to\infty}D_j^{1/j}>1.
$$
In fact $B<\infty$. Choose any nonzero finite relation
$\sum_i A_i\sigma^{hi}F=0$ over $\mathcal F$, which exists by
finite dimension of M, and omit zero coefficients. By (3)–(4)
its i-th term has measurement
$$
                 \alpha^{hi} D_{j-b_i}+O(1),\qquad
                 b_i=o(A_i)+pi .
$$
Among the terms with smallest $b_i$, one has strictly largest factor
$\alpha^{hi}$ because $\alpha\ne1$. Its measurement is at most the
maximum of the others by the relation. With $n=j-\min b_i$ this
implies $D_n\le C_0(1+D_{n-1})$ for a fixed $C_0$: terms at n
have a strict factor gap, and every other term uses an index at most
$n-1$. This proves finiteness.

## 3. Taking the order of the growth

Choose a positive sequence $W_j$, $j\ge0$, with
$$
          D_j\le W_j,\qquad
          \limsup_j D_j/W_j=1,\qquad W_{j+1}/W_j\longrightarrow B. \tag{5}
$$
Here is one construction. Put
$f_j=\log\max(1,D_j)-j\log B$, so $\limsup f_j/j=0$. For each
$\delta_n=2^{-n}$ choose $j_n$ arbitrarily large with
$f_{j_n}\ge-\delta_n j_n/2$. Maximize
$f_j-\delta_n|j-j_n|$ over $j\ge0$ at $k_n$. A maximum exists and
we can arrange $k_n\to\infty$ by taking $j_n$ sufficiently large,
since every fixed finite initial segment eventually loses to $j_n$.
Then $f_{k_n}+\delta_n|j-k_n|$ dominates $f_j$ by the triangle
inequality. Take $b_j$ to be the infimum of these majorants.
Equality holds at every $k_n$, and $|b_{j+1}-b_j|\to0$ because
each finite initial set of the majorants is eventually larger than
one with a smaller positive slope. Now take $W_j=B^j\exp b_j$.
It tends to infinity and satisfies (5).

For $v\in M$ define
$$
             \nu_0(v)=-\log_B\left(\limsup_j D_j(v)/W_j\right),
$$
with $-\log_B0=+\infty$. The limsup is finite by (3)–(5) and the
finite expressions in terms of the $F_i$. This order obeys the
minimum inequality on sums, is unchanged by rotations, satisfies
$\nu_0(Av)=o(A)+\nu_0(v)$ for nonzero $A\in\mathcal F$, and is zero
at F. Equation (4) gives
$$
       \nu_0(\sigma^h v)=\nu_0(v)+h\lambda',\qquad
                    \lambda'=\lambda-\log_B\alpha .                \tag{6}
$$
Put $\widetilde\nu(v)=\min_{0\le i<h}(\nu_0(\sigma^i v)-i\lambda')$
and subtract $\widetilde\nu(F)$ to obtain $\nu$ with $\nu(F)=0$.
This keeps the sum, scalar and rotation rules, using
$\sigma^i\rho_\zeta=\rho_\eta\sigma^i$ for $\eta^{3^i}=\zeta$.
It also gives $\nu(\sigma v)=\nu(v)+\lambda'$.

One further identity is essential. For $a,b\in L$,
$$
                  \nu(\tau a+X\tau b)=1+\min(\nu(a),\nu(b)).       \tag{7}
$$
Indeed $R_a,R_b$ have coefficients rational in $X^{1/m}$ by
their polynomial expressions in rotations of R. The same holds
after applying $\sigma^i$ by (1). At each order,
$\tau R_{\sigma^i a}$ and $X^{3^i}\tau R_{\sigma^i b}$ have
disjoint even and odd exponents in their Laurent expansions at
both zero and infinity, since m is odd. Hence H of their sum is
the maximum of the two H values. The fixed monomial shift changes
the normalized measurements by a bounded amount, since these rows
have nonnegative order. Taking the limsup and then the finite
minimum yields (7). This uses actual disjointness at the two
places, beyond the minimum inequality alone.

## 4. Returning to an integral lattice

On $L_n$ we have $\nu\ge n$ by the scalar and rotation rules.
Consequently $\nu$ extends continuously to $\widehat L$ in the
sense of the nonnegative size $B^{-\nu}$. The scalar rule extends
to $\mathcal O$ by truncation, and (7) and rotation invariance
extend too. The shift by $\lambda'$ under $\sigma$ still holds.
To check it first on L, (3) of
[the lattice construction](ROTATION_LATTICE.md) expresses each
dilated rotation with an order-zero polynomial denominator and a
polynomial row of positive order in rotations. Truncations of its
inverse approximate the same value in the $\nu$ order, since the
scalar remainder has arbitrarily high order. Now use continuity
of the lattice dilation for all of $\widehat L$.

Factor out the closed submodule on which $\nu=+\infty$, giving
$L^\sharp$, with $L_n^\sharp$ the images of the original order
$n$ neighborhoods. We still have $F\notin L_1^\sharp$.
Choose rotations starting with F that form a K-basis modulo
$L_1^\sharp$. These are a free $\mathcal O$-basis for $L^\sharp$.
The argument in [§3 of the lattice construction](ROTATION_LATTICE.md#3-the-integral-lattice)
applies here with (7) in place of splitting Laurent series.
Explicitly, a relation modulo $L_n^\sharp$ has zero constant
coefficients. Split it and a lift of the remainder as sums of
$\tau a+X\tau b$. Their difference has infinite order, so each of
the two differences has infinite order separately by (7). This
reduces n by one. Generation follows by expansion modulo successive
$L_n^\sharp$ and convergence of the coefficients in $\mathcal O$,
since $\nu\ge n$ on $L_n^\sharp$. In this basis $L_n^\sharp$ is
precisely the set of rows of order at least n.

The new lattice has the stated rotation and dilation properties.
After extending scalars to $\mathcal D$, the map from the original
space is a surjective matrix map intertwining the semilinear
operators, so the new dilation has spanning image. Also
$$
                    u^\sharp(v)\le\nu(v)\le u^\sharp(v)+C_1         \tag{8}
$$
for all nonzero vectors of $L^\sharp$, with $u^\sharp$ minimum
coordinate order. The first inequality is immediate. To see the
second first treat $u^\sharp=0$. If there were no uniform bound,
the K-subspaces of vectors with $\nu\ge N$ would have nonzero
images modulo order one for all N. Modulo each order j their
images stabilize as N increases, by finite dimension. The stable
images for successive j map onto one another, by using an N large
enough for both. Thus we could lift a nonzero stable residue at
order one to a coherent sequence, hence to a lattice element of
order zero. It would have $\nu\ge N$ for every N by comparison
modulo order N. This contradicts removal of the infinite kernel.
For $u^\sharp=t$, split the coefficients in the basis
$1,X,\ldots,X^{2^t-1}$ over $K^{2^t}$. This writes the vector as
$\sum_{b<2^t}X^b\tau^t v_b$ with at least one $v_b$ of order zero.
Repeated application of (7) gives $\nu=t+\min_b\nu(v_b)$, proving
(8).

In particular
$u^\sharp(\sigma^n F)=n\lambda'+O(1)$. In the
[smallest slope construction](ROTATION_LATTICE.md#4-the-smallest-slope)
this same order equals n times the smallest slope up to a bounded
error. Thus the new smallest slope is exactly $\lambda'$.
Its strict change in the two claimed directions follows from (6).
This finishes the lemma.
