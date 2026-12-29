# Balancing polynomials on an exterior power

**PROPOSED, written proof.** This is the representation-theoretic part of
a scale count for positive Collatz orbits. It is independent of the dynamics.
Logs are binary. Constants in the $O$ notation are absolute. Work throughout
with $d$ sufficiently large, $1\le r<d$, and put
$$
 E=\mathbb C^d,\qquad V=\bigwedge^r E,\qquad N=\binom d r.
$$
Use the standard orthonormal bases $e_a$ and $e_I$. Identify
$\operatorname{Sym}^R V$ with the homogeneous polynomials of degree $R$ on
$N$ formal generators $X_I$ by sending $e_I$ to $X_I$. A monomial
$\prod_I X_I^{b_I}$ has **weight** $m=(m_1,\ldots,m_d)$, where
$m_a=\sum_{I\ni a}b_I$. Thus $\sum_a m_a=rR$. An exterior change of variables
is substitution by the matrix $\bigwedge^r g$, $g\in\mathrm{GL}_d$.
The transpose convention makes no difference since we allow every $g$.

## Lemma

Suppose $N\ge 10^6 d^5$. For each
$R\ge100 d^3 N^2$ and real $D\ge R/N$ there is a rational subspace
$B(R,D)$ of the degree-$R$ polynomials with the following properties.

1. It is stable under all exterior changes after extension of scalars.
   Every monomial occurring in it satisfies
   $|m_a-rR/d|\le D$ for every $a$.
2. It has a basis of integer polynomials of coefficient $\ell^1$ norm
   at most $(d!)^{rR}$.
3. For every $I$ and every integer $p\ge0$,
   $X_I^p B(R,D)\subset B(R+p,D+p)$.
4. Its dimension is at least
   $2^{-C d^3}\binom{N+R-1}{R}$.

The constants here are deliberately loose. The last bound need only hold
for $D=R/N$. In particular it holds independently of how large $R$ is.
This independence matters when polynomial degrees at separated arithmetic
scales have extremely different sizes.

## 1. Integral generators and the Casimir operator

Use $L=rR$ slots and the surjection
$$
 \phi:E^{\otimes L}\longrightarrow \operatorname{Sym}^R V
$$
which takes wedges on consecutive groups of $r$ slots and multiplies the
results. For a partition $\lambda$ of $L$ of length at most $d$, padded by
zeros, use its Young diagram if $|\lambda_a-L/d|\le D$ for all $a$.
Assign its boxes to the $L$ slots in any order. Alternate independently in
each column, without dividing, then apply $\phi$. Let $B(R,D)$ be the
span of these images on all basis tensors and all chosen diagrams and
assignments. These generators have the claimed integral size by expansion.
The operations commute with simultaneous changes of basis. In any nonzero
term a given letter occurs at most once per column and exactly once in every
column of length $d$. Hence each multiplicity is between $\lambda_d$
and $\lambda_1$. This proves 1 and 2. Appending $p$ columns of height $r$
and sorting columns gives an allowed diagram at $(R+p,D+p)$. Assign the
new columns to the new groups of slots with basis letters indexed by $I$.
This produces multiplication by $(r!)^p X_I^p$ and proves 3.

Let $T_1,\ldots,T_{d^2-1}$ be an orthonormal basis of traceless Hermitian
matrices for $\operatorname{tr}(ST)$. Let $A(T)$ be the derivative of the
action of $\exp(tT)$ on $V$ at zero and $A_R(T)$ the corresponding
operator on the symmetric power, realized as symmetric tensors with the
induced inner product. Put
$$
                       C_R=\sum_j A_R(T_j)^2 .
$$
This positive semidefinite operator is induced from the following operator
on the $L$ slots, where $(uv)$ interchanges slots:
$$
           \left(dL-\frac{L^2}{d}\right)\mathbf 1
                         +2\sum_{u<v}(uv).                         \tag{1}
$$
Indeed, adding $\mathbf 1/\sqrt d$ to the basis gives the completeness
identity $\sum T\otimes T=\mathrm{swap}$ (expand in matrix units using
the trace pairing). On a single slot $\sum T^2=d\mathbf 1$ with that
addition. On subtracting the scalar contribution to the square of the
sum over slots one obtains (1).

We recall the standard characteristic-zero Young symmetrizer theorem
(e.g. Fulton–Harris, *Representation Theory*, §4.1). The group algebra
of the symmetric group is the sum of its simple two-sided ideals generated
by the column alternator times the row symmetrizer for each partition.
Either order of the two factors works by taking the involution. The central
sum of transpositions acts on such an ideal by
$\sum_i\binom{\lambda_i}2-\sum_j\binom{\lambda'_j}2$.
To check the scalar, compare identity coefficients after multiplication
by the central sum. The symmetrizer product has identity coefficient one.
Its transposition coefficients are $1$ for a pair in one row, $-1$ for
a pair in one column, zero otherwise. Indeed fixed letters of a product
of a column and a row permutation must be fixed by both.

A diagram of length greater than $d$ acts by zero here. On the ideal
for any other diagram, (1) is scalar with value
$$
   \sum_a(\lambda_a-L/d)^2+\sum_a(d+1-2a)\lambda_a
                      \ \ge\ \sum_a(\lambda_a-L/d)^2.             \tag{2}
$$
The final sum in the expression is nonnegative by pairing the first and
last rows and proceeding inwards. The image of each ideal on tensors,
followed by $\phi$, lies in the span using the corresponding column
alternators because left permutations just change the assignment.
Since $\phi$ intertwines the operators, the eigenspaces of $C_R$ with
eigenvalues at most $D^2$ are contained in $B(R,D)$ over $\mathbb C$.

## 2. Many directions with small moment

For $v$ on the complex unit sphere of $V$ consider the linear functional
$T\mapsto v^*A(T)v$ on traceless Hermitian matrices, with the dual
Hilbert–Schmidt norm. We claim that for a uniform $v$,
$$
       \Pr\left\{\left(\sum_j |v^* A(T_j)v|^2\right)^{1/2}
                   \le 1/(4N)\right\}\ \ge\ 2^{-O(d^3)}.          \tag{3}
$$
Here the exponentially large exterior dimension is important. Controlling
a ball around a single vector would give a much worse estimate.

For $c=r(d-r)/(d(d-1))$, put $B_T=A(T)/\sqrt c$. Diagonalizing $T$
shows that $A(T)$ has eigenvalues the sums of $r$ distinct eigenvalues
of $T$. Averaging their squares, and using polarization, gives
$$
    \operatorname{tr} B_T=0,\qquad
    N^{-1}\operatorname{tr}(B_T B_S)=\operatorname{tr}(TS),\qquad
    \|B_T\|_{\rm op}\le\sqrt d\,\|T\|_{\rm HS}.
$$
For the last inequality center the indicator of an $r$-subset by $r/d$
and apply Cauchy–Schwarz. Abbreviate $B_j=B_{T_j}$,
$u_j=v^*B_jv$, $G_{ij}=v^*B_iB_jv$. The spherical second moment bound
$$
 \mathbb E|v^*Mv-\operatorname{tr}(M)/N|^2
               \le \operatorname{tr}(MM^*)/(N(N+1))
$$
follows by integrating four coordinates (or the tensor identity in §3
at degree two). Thus
$$
 \mathbb E\|u\|^2\le d^2/N,\qquad
 \mathbb E\|G-\mathbf 1\|_{\rm HS}^2\le d^5/N .
$$
For the latter use $\operatorname{tr}(B_i B_j^2 B_i)\le d N$.
On a set of measure at least $1/2$ we have
$\|u\|\le 2d/\sqrt N$ and $\|G-\mathbf 1\|_{\rm HS}\le 1/2$.

For each such $v$ minimize $f(T)=\|\exp(B_T)v\|^2$ over the ball
$\|T\|_{\rm HS}\le b=10d/\sqrt N$. The operator norm of $2B_T$ is
at most one there. From $e^{2x}\ge1+2x+x^2$ for $|2x|\le1$ we get
$$
 f(T)\ge1-4d\|T\|_{\rm HS}/\sqrt N+\tfrac12\|T\|_{\rm HS}^2 .
$$
Thus a minimum occurs in the interior, with value at most one. At the
minimizer $T$, $w=\exp(B_T)v$ satisfies $w^*B_Sw=0$ for all $S$.
Indeed the polar decomposition of
$\exp(t S/\sqrt c)\exp(T/\sqrt c)$ is a unitary times
$\exp(T_t/\sqrt c)$ with $T_t$ traceless Hermitian and $T_t\to T$
as $t\to0$. Pass to the exterior power to differentiate
$\|\exp(t B_S)w\|^2$ at its minimum.

Use a fixed $\delta$-net in the ball, $\delta=1/(1000 d N)$, of size
at most $(1+2b/\delta)^{d^2}\le2^{O(d^3)}$, by packing and $N\le2^d$.
Replace the minimizer by a net point $T'$. The unnormalized vector
$w'=\exp(B_{T'})v$ changes from $w$ by at most $2\sqrt d\,\delta$,
using the integral formula for the difference of two matrix exponentials.
Both norms exceed $1/2$. The two normalized vectors differ by at most
$8\sqrt d\,\delta$, so testing against each $B_S$ with
$\|S\|_{\rm HS}=1$ shows that $w'/\|w'\|$ satisfies the event in (3)
since $\sqrt c\le1$.

For some single $T'$ a set of measure at least $2^{-O(d^3)}$ of the
original sphere maps into the event, with $\|w'\|\le1+2\sqrt d\,\delta$.
The angular map $v\mapsto Mv/\|Mv\|$ with $M=\exp(B_{T'})$
has real surface Jacobian $\|Mv\|^{-2N}$, by taking radial cones and
using $\det M=1$. On this set it is at least $1/2$. This proves (3).

## 3. Dimension

For unit vectors $v$ with the uniform spherical measure, the average
of the orthogonal projections onto $v^{\otimes R}$ is the identity
on $\operatorname{Sym}^R V$ divided by its dimension. Indeed phases
annihilate off-diagonal entries in the normalized monomial basis, and
the squared coordinate magnitudes on the sphere are uniform on the
simplex (normalize independent complex Gaussians). Their monomial
integrals are $(N-1)!\prod b_I!/(N+R-1)!$, cancelling the multinomial
factor.

For each $v$ in (3), evaluating the Casimir on a product gives
$$
 \begin{aligned}
 \langle v^{\otimes R}, C_R v^{\otimes R}\rangle
  &= R\sum_j\|A(T_j)v\|^2
      +R(R-1)\sum_j |v^*A(T_j)v|^2 \\
  &\le d^3R+R^2/(16N^2)<D^2/2 .
 \end{aligned}
$$
More than half of the squared norm is on eigenspaces of eigenvalue
at most $D^2$. By (2) these are in the proposed subspace.
Averaging the projections now proves property 4.

