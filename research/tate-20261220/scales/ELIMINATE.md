# Reducing the rank before taking exterior powers

**PROPOSED written argument.** All logs in this directory are to base
two. We give the lattice part independently of the input from
Collatz. In particular no claim about a generic distribution of
lattice minima is needed.

## 1. Setup

Let $K\ge16$, $H=\lceil\sqrt K\rceil+2$,
$D=\lceil K/(H-2)\rceil+1$, and set
$$
 B_j=\frac{(4H)^{j-D}}{1000K^3}\quad(0\le j\le D),
 \qquad g=\frac{B_0}{H}.
$$
Take an integer size $M$ with $B_0M\ge 10K^2$. Set $a=4M/5$.
Suppose $9M/10\le n\le M$ and we have $d\le K$ coefficients
$$
 U_0=3^{b_0},\qquad U_i=2^{t_i}3^{b_i}\quad (1\le i<d),
 \qquad 0\le b_i\le M,\quad 0\le t_i\le n-M/(16K).
$$
Exponents are integers. Call the indices after zero *internal*.
Consider
$$
 \Lambda=\{z\in\mathbb Z^d:\ Y(z)=\textstyle\sum_i U_i z_i
                                      \equiv0\bmod2^n\},\qquad
 L(z)=\max\{2^{-a}|z_0|,\max_{i>0}|z_i|\}.
$$
Suppose some $z\in\Lambda$ has $Y(z)\ne0$ and $L(z)\le 2^{B_0M}$.

**Claim.** After retaining just a subset of internal coordinates
and always retaining coordinate zero, use the same notation for
the smaller problem. There is an index $1\le k<\min(d,H)$ with
the following properties. For the base-two logs $\ell_i$ of the
successive minima of $L$ on this lattice, indexed $1,\ldots,d$,
$$
 0\le\ell_1,\qquad \ell_k\le 2 B_D M,\qquad
                 \ell_{k+1}-\ell_k\ge gM.                         \tag{1}
$$
The span of the first $k$ independent minimum vectors contains
a vector with $Y\ne0$. After the diagonal map $z_i\mapsto U_i z_i$
the $k$-plane has projective Plücker height at least $2^{M/(32K)}$.
Here height means the largest absolute primitive minor coordinate.

## 2. Elimination

At stage $j$ we have a witness $u$ with $Y(u)\ne0$ and
$\log L(u)\le B_jM$. Any nonzero vector supported just at zero
has $L\ge2^{n-a}$ since $U_0$ is odd. In particular $d\ge2$,
and always $\ell_1\ge0$. The lattice has index $2^n$, again by
oddness. Taking a determinant of independent minimum vectors
gives
$$
                    \sum_i\ell_i\ge n-a-\log(d!).
$$
Thus $\ell_d>2B_jM$.

If $d\ge H$ and $\ell_H\le2B_jM$, take $H$ independent lattice
vectors with log norm at most $2B_jM$, including the witness.
This is possible by basis exchange. On their span the internal
coordinate functionals have rank at least $H-1$, since forgetting
coordinate zero has kernel dimension at most one. Modulo the
nonzero functional $Y$, they have rank at least $H-2$.
Choose $H-2$ internal functionals independent modulo $Y$.
Among the $H$ vectors choose $H-1$ columns on which these
functionals together with $Y$ have a nonsingular square matrix.

Apply the signed maximal minors of the $H-2$ selected coordinate
rows as coefficients of a combination of these columns. Each
selected coordinate vanishes and its image under $Y$ is the
nonzero determinant up to sign. This is an integer combination
and keeps the full divisibility by $2^n$. Critically, the row
containing $Y$ is **absent** from every combining coefficient.
So is coordinate zero. Consequently the new log norm is at most
$$
        2(H-1)B_jM+\log((H-1)!)\le 4H B_j M=B_{j+1}M .
$$
Delete the selected internal coordinates. No bound on their
relative spacings was used.

The dimension drops by $H-2$ each time, so the process stops
before running out of levels. At its last stage
$\ell_{\min(d,H)}>2B_jM$ and $\ell_1\le B_jM$. Clip these ordered
logs to $[B_jM,2B_jM]$. Some consecutive pair has clipped
gap at least $B_jM/H$. Use this $k$. In particular
$\ell_{k+1}>B_jM$, so the span through $k$ contains the witness
(otherwise it and the first $k$ vectors contradict the next
minimum). This proves (1).

## 3. A height certificate using just the final gap

Take $k$ independent minimum vectors as columns of a matrix $Z$.
The internal rows have rank $k$. Indeed if their rank were $k-1$,
using $k-1$ independent internal rows in the same cofactor
construction would give a nonzero vector supported just at zero
with log norm $\le2kB_D M+\log(k!)<n-a$. This includes $k=1$
with the empty minor equal to one.

Write $X=\operatorname{diag}(U_i)Z$. Choose $k$ independent
internal rows $I$. Their determinant has 2-adic valuation at most
$$
           \sum_{i\in I} t_i+2k B_D M+\log(k!),
$$
by bounding the nonzero minor of $Z$. The sum of all rows of $X$
is nonzero by the witness and has entries divisible by $2^n$.
It can replace some row $i$ of $I$ giving a nonzero determinant.
That determinant has valuation at least
$n+\sum_{j\in I\setminus\{i\}}t_j$. The difference is at least
$$
                  M/(16K)-2k B_D M-\log(k!).
$$
This difference is unchanged upon dividing all minors by their
common gcd. The replacement determinant is a signed sum of at
most $d$ minors. Its primitive value is a nonzero integer divisible
by two to at least the displayed difference, so at least one
primitive minor has log magnitude at least the difference minus
$\log d$, hence at least $M/(32K)$. This proves the claim.
