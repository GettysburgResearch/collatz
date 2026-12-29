# A gap at any index and a hyperplane of exterior vectors

**PROPOSED, written proof.** We adapt the arithmetic argument of
[PR 250, Eliminate][el] and [Wedge][we] (both at
$\mathtt{a3f79072713e6dcb5db169632efe0a3376f75fdb}$).
We omit the elimination of coordinates and keep the weights in a special
form suitable for [Polynomial](Polynomial.md). Logs are binary.

Take an integer $d$ sufficiently large, a power of two $M\ge 2^{d^2}$,
and integers satisfying
$$
 9M/10\le n\le M,\quad 0\le b_i\le M,\quad
 t_0=0,\quad 0\le t_i\le n-M/(16d)\quad (1\le i<d).
$$
Use $U_i=2^{t_i}3^{b_i}$, $a=4M/5$, $B=1/(100 d^2)$, $g=B/d$.
The hypothesis is that for some $z\in\mathbb Z^d$,
$$
     Y(z)=\sum_{i=0}^{d-1} U_i z_i\ \in 2^n\mathbb Z\setminus\{0\},
     \qquad L(z)=\max_i\{2^{-a\mathbf1_{i=0}} |z_i|\}\le 2^{BM}.    \tag{1}
$$
There is no monotonicity assumption on the exponents. Coordinates with
zero coefficients can be added freely subject to the displayed ranges.

## Output

For some $1\le r<d$ and $N=\binom d r$ there is a rational hyperplane
$T\subset\mathbb Q^N$ spanned by $N-1$ integral vectors $y_j$.
Its Euclidean projective height $H_2(T)$ (norm of the primitive integral
normal) is at least $2^{M/(32d)}$. At $v=\infty,2,3$ there are exterior
changes of coordinates $F_{Iv}$ as in Polynomial, and weights
$w_{Iv}=\sum_{i\in I} c_{iv}$, $|c_{iv}|\le5M$, such that
$$
 \begin{split}
       &\sum_{v,i}c_{iv}\le d,\\
       &\log|F_{Iv}(y_j)|_v
           \le w_{Iv}+\mathbf1_{v=\infty}
                 \left(3d^2-gM\mathbf1_{I=I^*}\right)              \tag{2}
 \end{split}
$$
for one special $r$-set $I^*$. We use $|p|_p=1/p$ and
$\log 0=-\infty$.

## 1. Minima and height

Use the full lattice $\Lambda=\{z:Y(z)\in2^n\mathbb Z\}$ of determinant
$2^n$ since $U_0$ is odd. Choose independent lattice vectors $z_j$ greedily
by increasing $L$, $1\le j\le d$, and let $\ell_j=\log L(z_j)$.
A vector supported just at zero has log norm at least $n-a$ if nonzero.
By the coordinate vectors multiplied by $2^n$, and by the determinant
lower bound and Minkowski's second theorem for the box of volume $2^{d+a}$,
$$
    0\le\ell_j\le n,\qquad
 n-a-\log(d!)\le\sum_j\ell_j\le n-a.                             \tag{3}
$$
The weaker upper bound $n-a+d$ proved by elementary counting in
[Wedge §1][we] also suffices. By (1) and (3) we have
$\ell_1\le BM$ and $\ell_d>2BM$. Clip the ordered list to $[BM,2BM]$.
There is some $1\le k<d$ with clipped gap at least $gM$ from $k$ to
$k+1$. Then
$$
 \ell_k\le 2BM,\quad \ell_{k+1}-\ell_k\ge gM,\quad
 \ell_{k+1}> BM .
$$
In particular the witness is in the span of the first $k$ columns.

Let $Z$ be the first $k$ columns of the lattice vectors, and
$X=\operatorname{diag}(U_i)Z$. The internal rows (indices $i>0$)
of $Z$ have rank $k$. Otherwise their rank is $k-1$. Take signed
maximal minors of $k-1$ independent internal rows as coefficients of
a nonzero column combination. This is supported just at zero and
has log norm at most $2kBM+\log(k!)<n-a$, impossible.
The same argument works with the empty minor at $k=1$.

Choose $k$ independent internal rows $I$ of $X$. Their determinant has
2-adic order at most $\sum_{i\in I} t_i+2kBM+\log(k!)$ by bounding
the corresponding nonzero minor of $Z$. The sum of the rows of $X$
is divisible by $2^n$ and is nonzero by the witness. It can replace some
$i\in I$ to give a nonzero determinant, with order at least
$n+\sum_{j\in I\setminus\{i\}}t_j$. The order difference is at least
$$
             M/(16d)-2kBM-\log(k!)> M/(32d)+\log d .
$$
After dividing all minors by their common gcd this difference persists.
The replacement determinant is a signed sum of at most $d$ minors, so
the largest absolute primitive minor is at least $2^{M/(32d)}$.

## 2. Exterior columns

Set $r=d-k$, $X_j=\operatorname{diag}(U_i)z_j$ on **all** $d$ columns.
For an $r$-set $J$ of columns let $X_J$ be their exterior product
in increasing order. The vector coordinates are indexed by $r$-sets
of rows. Order these $N$ columns by increasing
$\nu_J=\sum_{j\in J}\ell_j$ with ties broken lexicographically.
The last column $J^*=\{k+1,\ldots,d\}$ has a gap at least $gM$
from its predecessor. The span $T$ of the first $N-1$ is the kernel
of wedging with $X_1\wedge\cdots\wedge X_k$. Its normal consists of
the signed complementary minors from §1, giving the height assertion.

At infinity and 3 take $F$ to be the identity. At 2 take the exterior
power of the matrix replacing row zero by the sum and leaving the other
rows unchanged. Both it and the inverse have entries in $\{0,\pm1\}$
by the determinant expansion. Put
$$
       c_{i3}=-b_i\log 3,\qquad c_{02}=-n,\qquad
                      c_{i2}=-t_i\quad(i>0).
$$
The finite inequalities of (2) hold on all integral combinations of
all exterior columns by divisibility of the rows and row sums.

## 3. Keeping the real weights additive

One must pivot in dimension $d$ **before** taking the exterior power.
Arbitrary pivots in dimension $N$ need not give additive weights.

Rescale row $i$ of the original $X_j$ by
$2^{-u_i}$ where $u_i=\log U_i+a\mathbf1_{i=0}$. In these real
coordinates column $j$ has norm at most $2^{\ell_j}$ in the sup norm.
Proceed through the columns in order. Choose a row $\pi(j)$ of largest
absolute entry in the current column, and use this column to clear
that row in all later columns. Clearing costs at most a factor two in
sup norm for any later column. Write $f_j$ for the resulting pivot
column, so $\|f_j\|_\infty\le 2^{d+\ell_j}$. The original rescaled
column $j$ equals $f_j$ plus a real combination of earlier $f$'s.

For the rescaled exterior columns it follows that column $J$ equals
$f_J$ plus a real combination of earlier $f_A$ in the chosen ordering.
Indeed, apart from the diagonal term any nonzero wedge in the expansion
replaces indices by weakly smaller ones, with at least one strict decrease
in the sorted tuple. Also $f_A$ can be nonzero in row $\pi(J)$ only
when $A$ is coordinatewise at most $J$ in sorted order, by the zeros
in earlier pivot rows. Its sup norm is at most $r!2^{dr+\nu_A}$.

For each of the first $N-1$ exterior columns $J$ go backwards through
earlier columns, subtracting integer multiples of the original rescaled
columns so that each coefficient of $f_A$, $A<J$, is left of magnitude
at most $1/2$. Undo the real row scaling. This gives integral vectors
$y_J$ in the same span by triangular operations. In row $\pi(J')$
of any such vector we used at most $N$ pivot wedges, each with
$\nu_A\le\nu_{J'}$ and $A\ne J^*$. Hence, with $I^*=\pi(J^*)$,
$$
 \log |(y_J)_{\pi(J')}|
  \le\sum_{i\in\pi(J')}u_i+\nu_{J'}-gM\mathbf1_{J'=J^*}
                                +\log(Nr!)+dr .
$$
Use $c_{i\infty}=u_i+\ell_{\pi^{-1}(i)}$. The last two errors sum
to at most $3d^2$. The three-place total is $a-n+\sum_j\ell_j\le d$
as required, and the individual bounds follow from (3) and the
ranges of the exponents. This proves (2).

[el]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/ELIMINATE.md
[we]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/WEDGE.md

