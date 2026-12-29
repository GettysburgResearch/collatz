# A smaller variance for the exterior auxiliary space

**PROPOSED.** This optional refinement of [Balance](Balance.md)
and [Polynomial](Polynomial.md) improves the powers of $d$ in the
scale counts. It uses the Euclidean distance of a weight from the
center, a dimension comparison at nearby radii and unitary symmetry.
[Rates](Rates.md) lists the consequences. The earlier weaker estimates
can be read independently.

Write $d$ for the actual dimension of a single block, $N=\binom dr$,
$1\le r<d$, and use the notation $A,A_R,C_R$ of Balance. Put
$$
 m=d^2-1,\quad s=\sqrt{r(d-r)/d},\quad c=s^2/(d-1),
 \quad Q\ge100d^3N^2,\quad p=Q/(100N)\in\mathbb N .
$$
We construct a space as in Polynomial §1 but with
$$
      \operatorname{Var}Z\ll d^4 (Q/N)^2 M^2
$$
for coefficient weights bounded by $5M$ in absolute value. Here $M$
stands for the individual size $M_h$, so $(Q/N)M=L$ in that argument.

If $N<C_0 d^3$ use the full space of degree $Q$. Under a uniform
$r$-set $I$, the variance of $\sum_{a\in I}c_a$ is
$c\sum_a(c_a-\overline c)^2\ll d M^2$. The composition variance
formula in Polynomial §1 gives the required bound immediately.
In what follows $C_0$ is a sufficiently large absolute constant and
$N\ge C_0d^3$. In particular we may take $d$ sufficiently large.

## 1. Euclidean weights

Define $B_2(R,D)$ exactly as in Balance §1 using diagrams with
$\|\lambda-(rR/d)\mathbf1\|_2\le D$. The integral basis and stability
proofs are unchanged. For a weight $w$ in this space, the sum of its
largest $j$ multiplicities is bounded by the sum of the first $j$
parts of $\lambda$ for some such diagram. Indeed a column of height
$h$ contributes at most $\min(j,h)$ to that sum. Hence
$\|w-(rR/d)\mathbf1\|_2\le D$ by majorization. Appending $p$ columns
of height $r$ has centered Euclidean cost $sp$. Thus
$$
         X_I^p B_2(R,D)\subset B_2(R+p,D+sp).
$$
As in Balance, $B_2(R,D)$ contains all $C_R$-eigenspaces of
eigenvalue at most $D^2$.

In the other direction, the eigenvalues of $C_R$ **on** $B_2(R,D)$
are at most $D^2+d^{3/2}D$. For detail, let $L_{ij}$ be the derivative
of the action at the matrix unit $E_{ij}$. Completeness from Balance
gives
$$
 C_R=\sum_i L_{ii}^2-(rR)^2/d+
              \sum_{i<j}(L_{ij}L_{ji}+L_{ji}L_{ij}).
$$
This operator commutes with the action by the central formula in
Balance (1), and the space is stable under all $L_{ij}$. In any one
of its eigenspaces on $B_2$, take a weight vector of maximal
$\sum_i(d-i)w_i$. For $i<j$ the raising operator $L_{ij}$ kills
this vector. Now $[L_{ij},L_{ji}]=L_{ii}-L_{jj}$ shows the eigenvalue is
$$
     \|w-(rR/d)\mathbf1\|_2^2+\sum_i(d+1-2i)w_i
             \le D^2+d^{3/2}D .
$$

By unitary invariance the normalized trace of $A_R(T)^2$ on
$B_2(R,D)$, for a traceless Hermitian $T$, is proportional to
$\|T\|_{\rm HS}^2$. Diagonalize $T$ and use that every symmetric
quadratic form on its eigenvalues is proportional to the sum of
squares on the traceless subspace. Summing over an orthonormal basis
shows that the proportionality factor is at most
$(D^2+d^{3/2}D)/m$. Take $T=\operatorname{diag}(c_a-\overline c)$.
By permuting coordinates the weight mean is as in Polynomial §1,
so the normalized trace is exactly the variance. Thus
$$
        \operatorname{Var}Z\ll (D^2+d^{3/2}D)M^2/d .               \tag{1}
$$

## 2. A two-sided volume estimate

Write $B_T=A(T)/\sqrt c$ as in Balance §2. For $v$ on the unit
sphere in $\mathbb C^N$ let
$$
 U(v)=\sup_{\|T\|_{\rm HS}=1}|v^*B_Tv|,
$$
where $T$ ranges over traceless Hermitian matrices. We show for
uniform $v$ and $a\ge1$ that
$$
 \begin{aligned}
 \Pr\{U(v)\le d^{5/2}/(4N)\}
        &\ge (c_1 d^{3/2}/\sqrt N)^m,\\
 \Pr\{U(v)\le a d^{5/2}/N\}
        &\le (C_1 a d^{3/2}/\sqrt N)^m
 \end{aligned}                                                     \tag{2}
$$
with absolute positive constants. Matching the powers of $N$ and $d$
in both bounds saves a factor of order $d$ in the number of
multiplication steps.

### Upper bound

Let $z$ have independent standard complex Gaussian entries
($\mathbb E|z_i|^2=1$). In a real orthonormal basis $(T_i)$ of
traceless Hermitian matrices, the characteristic function of
$(z^*B_{T_i}z)_i$ at $T=\sum t_iT_i$ has absolute value
$$
       \prod_{j=1}^N(1+\lambda_j^2)^{-1/2}
               \le (1+d\|t\|^2)^{-N/(2d)},
$$
where $\lambda_j$ are the eigenvalues of $B_T$. Indeed, squared
complex Gaussian magnitudes are independent mean-one exponentials
after unitary change of basis. Also
$\sum\lambda_j^2=N\|t\|^2$, $\max\lambda_j^2\le d\|t\|^2$ by Balance.
Use concavity of $\log(1+x)$ between zero and $d\|t\|^2$.

The last bound has integral at most $(C/\sqrt N)^m$. For
$\|t\|\le d^{-1/2}$ use $\exp(-N\|t\|^2/4)$. In shells
$2^j\le\sqrt d\|t\|\le2^{j+1}$, $j\ge0$, use
$2^{-(j+1)N/(2d)}$ times the volume bound
$(C2^j/\sqrt{dm})^m$. The resulting geometric series suffices since
$N/(dm)\ge C_0$. Fourier inversion bounds the density by
$(C/\sqrt N)^m$. The direction of $z$ is independent of its norm
and $\|z\|^2\le 2N$ with probability at least $1/2$. Integrate over
a ball of radius $2a d^{5/2}$ using the unit ball volume bound
$(C/\sqrt m)^m$. This proves the upper estimate.

### Lower bound

As in Balance, $\mathbb E U(v)^2\le d^2/N$. With probability at
least $1/2$ we have both
$$
 U(v)\le 2d/\sqrt N,\quad
       1/\sqrt2\le\|B_T v\|\le2
                \quad\text{for all unit }T .                     \tag{3}
$$
To see the simultaneous bound, first fix a unit $T$. Then
$\|B_T z\|^2$ is a sum of independent mean-one exponentials
multiplied by weights in $[0,d]$ summing to $N$.
The chance of relative error above $1/10$ is at most $2e^{-c_2N/d}$
by the exponential moment bound $-x-\log(1-x)\le x^2$
for $|x|\le1/2$, using parameters $\pm1/(20d)$.
Apply this also to $\|z\|^2$. A $1/20$-net of the unit $T$ sphere
of size at most $41^m$ then gives squared norms in $[9/11,11/9]$
on the net except with probability below $1/4$, by choosing $C_0$
large. Extend by linearity, first bounding the operator norm
by $\sqrt{11/9}/(1-1/20)$ and then using it for the lower bound.

For each $v$ in (3) minimize $f(T)=\|\exp(B_T)v\|^2$ on the ball
of radius $b=10d/\sqrt N$. By the argument in Balance §2
the minimum is interior, has value at most one and at a minimizer
$T_*$ the normalized direction
$$
            v(T)=\exp(B_T)v/\|\exp(B_T)v\|
$$
has $U(v(T_*))=0$. Only the real quadratic bound (3) was used there.

We detail two uniform estimates needed when discretizing at this
larger radius. On the ball, for $0\le h\le 2$,
$\|\exp(hB_T)\|\le 2$ and
$\|\exp(hB_T)v-v\|\le4\|B_Tv\|\le8b$.
Thus for unit $S$,
$\|B_S\exp(hB_T)v\|\le2+8b\sqrt d\le C$.
The integral derivative formula
$$
 D\exp(B_T)[S]
       =\int_0^1\exp((1-u)B_T)\,B_S\,\exp(uB_T)\,du
$$
shows that $\|D v(T)[S]\|\le C$, since normalization is away
from zero. Differentiating the scalar tests of $U$ thus shows
$U(v(T))$ is Lipschitz with absolute constant. Also
$|D^2 f(T)[S,S]|\le C$. Indeed differentiate
$v^*\exp(2B_T)v$ twice by the same integral formula. The integrands
are bounded multiples of
$$
 v^*\exp(h_1B_T)B_S\exp(h_2B_T)B_S\exp(h_3B_T)v,
 \qquad h_i\ge0,\quad \sum_i h_i=2,
$$
and the two outer vector norms are bounded as just shown.

Use a net in the ball of radius $b$ with mesh
$\rho=c_3 d^{5/2}/N$, for a small absolute $c_3>0$.
Its size is at most $(1+2b/\rho)^m\le(C\sqrt N/d^{3/2})^m$.
At the nearest net point $T'$ to $T_*$, we have
$U(v(T'))\le d^{5/2}/(4N)$ and $f(T')\le 1+C\rho^2$ by
Taylor's formula at the minimum. For some one net point
the set satisfying these two bounds has measure at least one
half divided by the net size. Its angular Jacobian for the map
$v\mapsto v(T')$ is $f(T')^{-N}$, as in Balance, and hence at least
$\exp(-C N\rho^2)\ge \exp(-C d^2)$. This proves the lower bound of (2).

## 3. Dimension comparison

Put
$$
 D_0=\sqrt c\,d^{5/2}Q/N,\qquad
 R_j=Q+jp,\qquad D_j=D_0+jsp,\qquad
 V_j=B_2(R_j,D_j).
$$
For $J=\lceil C_2d^2\rceil$ we have
$Q\le R_j\le2Q$ and $D_0\le D_j\le(1+C_2)D_0$ throughout
$0\le j\le J$, for fixed $C_2\ge1$ and large $d$.
Let $A_j$ denote the full degree-$R_j$ dimension.

By the first line of (2), and exactly the projection argument
of Balance §3,
$$
             \dim V_0/A_0\ge \tfrac12(c_1 d^{3/2}/\sqrt N)^m .
$$
Indeed on that event the squared moment term of the Casimir expectation
is at most $D_0^2/16$ after scaling by $Q(Q-1)$ and the linear term
is at most $d^3 Q<D_0^2/4$.

Conversely, suppose $U(v)>2D_J/(\sqrt c\,R_J)$.
Choose a unit $T$ with $v^*A(T)v>2D_J/R_J$, changing sign if necessary.
The operator $A_{R_J}(T)$ has all eigenvalues between $-D_J$ and
$D_J$ on $V_J$ by diagonalization, unitary invariance and the weight
bound. On $v^{\otimes R_J}$ its spectral measure is the sum law of
$R_J$ independent samples of the one-copy spectral measure of $A(T)$
at $v$, by diagonalizing the sum of the operators on the tensor factors.
Each sample is bounded in magnitude by $\sqrt d$. Hoeffding's inequality
therefore bounds the squared norm of projection onto $V_J$ by
$\exp(-D_J^2/(2dR_J))$. The exponent in magnitude is $\gg d^6$
since $c\ge1/d$ and $Q\ge100d^3N^2$. Integrate over the sphere.
The other directions are covered by the upper bound of (2) with
$a=2(1+C_2)$. Thus
$$
         \dim V_J/A_J\le (C(1+C_2)d^{3/2}/\sqrt N)^m ,
$$
absorbing the exponentially small term since $N\le 2^d$.

Now $A_J/A_0\le\exp(J/100)$ by the same binomial comparison
as in Polynomial. Consequently
$$
 \dim V_J/\dim V_0
        \le \exp(J/100)(C(1+C_2))^{d^2}<2^J
$$
by choosing a sufficiently large absolute $C_2$.
At some step $1\le j\le J$, multiplication by $X_{I^*}^p$ from
$V_{j-1}$ to $V_j$ accounts for at least half the dimension.
At this step $D_j\ll d^{5/2}Q/N$ and (1) gives the desired
variance bound. All generators retain the integral height from
Balance. This completes the refinement.
