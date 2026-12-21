# The hyperplane from a gap of small index

**PROPOSED written argument.** We work over $\mathbb Q$ and use
the lattice and conclusion of [Eliminate](ELIMINATE.md). This is
the exterior-power and rounding step of the quantitative Subspace
Theorem specialized to this lattice. Compare [Evertse–Ferretti
§11][EF]. We include details because **the exponents can change
at every scale**.

Write $d,k,M,n,a,K,g$ as in Eliminate, $r=d-k$,
$N=\binom d r=\binom d k$. Assume
$M\ge(100NK/g)^{10}$. Use base-two logarithms and the usual
normalizations at primes.

## Output

We obtain an $(N-1)$-dimensional rational subspace $T$ in $N$
variables, spanned by independent integer vectors $y_1,\ldots,
y_{N-1}$. Its primitive integer normal has maximum norm at least
$2^{M/(32K)}$. For each $v=\infty,2,3$ use the following list of
$N$ forms $F_{Iv}$, with the rows indexed by $r$-subsets of
$\{0,\ldots,d-1\}$.

* At infinity and 3 use coordinates.
* At 2 take the exterior power of the matrix replacing coordinate
  zero by the sum, leaving all other coordinates alone.

These matrices and their inverses are integral with entries of
absolute value at most one, as seen by expanding the minors.
There are real bounds $w_{Iv}$ with
$$
  \log|F_{Iv}(y_j)|_v\le w_{Iv},\qquad
  |w_{Iv}|\le 20KM,\qquad
                  \sum_{I,v} w_{Iv}\le-gM/2.                    \tag{1}
$$
The first inequality includes zero evaluations using $-\infty$.

## 1. Product of the minima

In the coefficient space $\Lambda$ let $z_1,\ldots,z_d$ be
independent vectors chosen greedily by increasing norm. Put
$\lambda_i=L(z_i)=2^{\ell_i}$. The box $L(z)\le1$ has volume
$2^{d+a}$. We need only
$$
                     \sum_i\ell_i\le n-a+d .
$$
This follows from Minkowski's second theorem, or directly as
follows. Choose a lattice basis adapted to the flag of real
spans of the $z_i$. This is possible since the intersection of
the lattice with each span is saturated, so the successive
rank-one quotients have generators lifting to such a basis.
For large $R$ let $m_i$ be the smallest power of two strictly
above $2R/\lambda_i$. Two distinct lattice points in the box
of radius $R$ cannot agree in the $i$th adapted coordinate
modulo $m_i$ for every $i$. Otherwise take the last nonzero
coordinate $j$ in the difference. Since $m_j$ divides every
earlier modulus, dividing by $m_j$ gives a lattice point
outside the preceding span with norm below $\lambda_j$.
The count is therefore at most $\prod_i(4R/\lambda_i)$.
It is asymptotic to $2^{d+a-n}R^d$ by periodicity modulo $2^n$,
which gives the inequality. Also $0\le\ell_i\le n$ by the
coordinate vectors multiplied by $2^n$.

## 2. Exterior columns

Set $X_j=\operatorname{diag}(U_i)z_j$. For each $r$-set $J$ of
**column** indices $1,\ldots,d$ take the wedge of $X_j$ for
$j\in J$. Set $\nu_J=\sum_{j\in J}\ell_j$. Order these $N$
independent integer columns by increasing $\nu$, denoting the
ordered values by $\nu_1,\ldots,\nu_N$. By the gap,
$$
                     \nu_N-\nu_{N-1}\ge gM.
$$
Only $J=\{k+1,\ldots,d\}$ omits all the first $k$ columns.
Take $T$ to be the span of the first $N-1$ wedges. A normal is
given, up to signs and complementation, by the minors of the first
$k$ columns of $X$: wedge with their product and read the top
coefficient. Thus the height bound follows from Eliminate §3.

Write $t_0=0$, $t'_0=n$ and $t'_i=t_i$ for $i>0$.
The finite-place bounds on **all** wedge columns are
$$
     w_{I2}=-\sum_{i\in I}t'_i,\qquad
     w_{I3}=-(\log 3)\sum_{i\in I}b_i.
$$
This uses the divisibility of the sum of the original entries
by $2^n$ and the exterior determinant expansion. They survive
all integer combinations. At infinity put
$$
        c_I=\sum_{i\in I}(\log U_i+a\mathbf1_{i=0}) .
$$
Divide each row by $2^{c_I}$ at this place only. The column
number $j$ in these real coordinates has sup norm at most
$r!\,2^{\nu_j}$ by the determinant bound.

## 3. Rounding

On the rescaled real columns perform Gaussian elimination in
order, pivoting at a largest absolute remaining coordinate
of the current column and clearing that row in all later ones.
Each clearing increases the sup norm of an affected column
by at most a factor two. Let $f_i$ be the successive pivot
columns, with pivot rows $I_i$. They have norms at most
$2^N r!\,2^{\nu_i}$. Each original rescaled column $j$ equals
$f_j$ plus a real combination of the earlier $f_i$.

For column $j$, work backwards from $j-1$ to 1, subtracting
an **integer** multiple of the original rescaled column $i$
to leave the coefficient of $f_i$ of magnitude at most $1/2$.
Previously rounded coefficients remain unchanged. Undo the
row scaling. This gives integral triangular changes of columns
and the first $N-1$ new columns still span $T$. In row $I_i$,
only $f_l$ with $l\le i$ and $l\le j$ can contribute. Hence a
common infinite-place bound for the first $N-1$ new columns is
$$
    w_{I_i,\infty}=c_{I_i}+\min(\nu_i,\nu_{N-1})+
                         N+\log(N r!).
$$
This proves the individual bounds in (1).

For the sum let $A=\binom{d-1}{r-1}$. Every row index occurs
$A$ times among the subsets and so does every column index.
Therefore
$$
 \sum_{I,v}w_{Iv}
  \le A(a-n)+A\sum_i\ell_i-gM+N(N+\log(Nr!))
  \le Ad-gM+N(N+\log(Nr!))\le-gM/2 .
$$
This is why the cost is governed by $\binom d k$ at the
**retained** gap.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
