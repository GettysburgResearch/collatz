# Translation matrices of the nominal derivative

**Explore · PROPOSED · source-qualified.** We use the full
angle calculation [Flat](Flat.md) and the finite-range
correlation bounds in [Rotation arcs](RotationArcs.md).
When many translates are observed together, two
different contributions can be distinguished in operator
norm. The small eigenvalues recover the label variance
even at sizes where individual fixed harmonics contribute
substantial large eigenvalues.

## 1. Result

Keep the notation of [Nominal](Nominal.md). Define
$$
  a_n=n\widehat P_F(n),\qquad
  A=\frac{(\ln 2)^2}{4\pi^2}Kp(1-p),\qquad
  X_M(v)=\sum_{1\le |n|<2^M}a_ne(nv),
  \qquad e(u)=e^{2\pi i u}.
$$
Take positive integer M and any positive integer R.
Write $G=G_{M,R}$ for the positive semidefinite matrix
$$
      G_{ij}=\frac1{\sqrt M}\int_0^1
               X_M(v+i\gamma)\overline{X_M(v+j\gamma)}\,dv ,
                     \qquad 0\le i,j<R.
$$
Let $\lambda_1\ge\ldots\ge\lambda_R$ be its eigenvalues,
and $q_1\ge q_2\ge\ldots$ the nonincreasing rearrangement
of $|a_n|^2$ for all nonzero n, padded with zeros if
needed. The latter sequence exists and tends to zero by
(N2). Then
$$
  \boxed{\quad
    \lim_{M\to\infty}\sup_{R\ge1}
       \max_{1\le j\le R}
    \frac{|\lambda_j-A-(R/\sqrt M)q_j|}{1+R/\sqrt M}=0 .
      \quad}                                                     \tag{G1}
$$
Moreover for some $\tau>0$,
$$
 \lim_{M\to\infty}\sup_{1\le R\le M^{1/2+\tau}}
                   |\lambda_R-A|=0.                              \tag{G2}
$$
Thus below the scale $\sqrt M$ all eigenvalues tend
to A. At $R/\sqrt M\to t\in(0,\infty)$ each fixed index
has limit $A+tq_j$. At larger sizes in (G2) the lowest
eigenvalue still has limit A. The use of the signed set
of frequencies in $q_j$ counts each conjugate pair twice.

## 2. A block of frequencies away from zero

Let $v_n=(e(in\gamma))_{0\le i<R}$, and
$m_n=\lfloor\log_2|n|\rfloor$. Then
$$
      G=\frac1{\sqrt M}\sum_{0\le m_n<M}|a_n|^2 v_n v_n^* .
$$
For each fixed $0<b<1$ we have in operator norm
$$
 \sup_{1\le R\le M^{1/2+\tau}}
 \left\|\frac1{\sqrt M}\sum_{bM\le m_n<M}|a_n|^2 v_n v_n^*
                          -(1-\sqrt b)A\,I_R\right\|
                                   \longrightarrow0.              \tag{G3}
$$
Indeed the sum norm convergence of the coefficients in
[Rotation arcs §4](RotationArcs.md), with $g=1/2$ by
(F6), controls the absolute sum in every row of the
error and hence its operator norm. There the weights
are $|c_n|^2$ with $c_n=3^{-z_n}(1-z_n)\widehat P_F(n)$.
Here we use
$$
       |a_n|^2=\frac{(\ln2)^2}{4\pi^2}
                  (|c_n|^2-|\widehat P_F(n)|^2).
$$
The discarded positive matrix has norm at most its
trace, which before the constant is
$O((R/\sqrt M)2^{-2bM})$ by (N2).
This proves (G3). Positivity of the rest yields (G2)
on sending b to zero, since $\lambda_R$ is at most the
mean eigenvalue, which tends to A by (F6).

## 3. The frequencies near zero

For every positive measure $\mu$ on the circle, and
every $P(u)=\sum_{i=0}^{R-1}p_i e(iu)$, one has
$$
  \int |P|^2\,d\mu\ \ll\
        R\sup_{|I|=1/R}\mu(I)\,\sum_i|p_i|^2 .                   \tag{G4}
$$
Indeed partition the circle into R such intervals.
In each the supremum of $|P|^2$ is at most its Lebesgue
average on that interval plus $\int_I 2|P'P|$.
Summing and using $\|P'\|_2\le2\pi R\|P\|_2$ proves (G4).

For a fixed positive integer J, write
$$
              B_{R,J}=\sum_{0\le m_n<J}|a_n|^2 v_n v_n^* .
$$
We claim
$$
 \lim_{J\to\infty}\limsup_{M\to\infty}\sup_{R\ge1}
     \frac{\|G-AI_R-M^{-1/2}B_{R,J}\|}{1+R/\sqrt M}=0.             \tag{G5}
$$

Fix a large threshold D. For
$\mu=\sum_{J\le m_n<bM}|a_n|^2\delta_{n\gamma}$,
the iteration in Rotation arcs §5 gives
$$
      \sup_{|I|=1/R}\mu(I)\ll
           \frac{\sqrt{bM+1}}{R}+D^{-\omega/4}
                            \quad(R\ge D) .                       \tag{G6}
$$
Here J need only exceed
$\lceil D^{(2-\omega)/(1-\omega/4)}\rceil$.
To see the uniformity, begin with the width parameter
$H=R$, and iterate (A11) down to H below D. The
$1/\sqrt{J(H)}$ in the first step is
$O(D^{-1+\omega/2})$. After this step the costs total
$O(D^{-\omega/4})$ and the final fixed cutoff
is below J, so there is no residual term.
One may use $|a_n|^2\ll|c_n|^2$ throughout.

Applying (G4) and normalizing as in (G5) now bounds the
intermediate range $J\le m_n<bM$ by
$O(\sqrt b+1/\sqrt M+D^{-\omega/4})$ for $R\ge D$.
For $R<D$ use its trace $O(D\sqrt{b+1/M})$ instead.
The constants are absolute for the fixed mark and
independent of b and D.

It remains to bound the high range $bM\le m_n<M$.
For $R\le L=\lfloor M^{1/2+\tau}\rfloor$ use (G3).
For $R>L$ partition the coordinates into
$\lceil R/L\rceil$ consecutive intervals of sizes at
most L. Each diagonal block of this positive matrix
has norm $O(1)$ by (G3), since a common translation
of indices does not change the entries. The full norm
is at most the sum of the diagonal block norms, by
factoring through a square root and using the triangle
inequality on the products of its column blocks with
their adjoints. Thus, for $R>L$, both this norm and
that of $AI_R$ divided by $1+R/\sqrt M$ are
$O(\sqrt M/L)=o(1)$. Combining all ranges proves (G5),
by choosing D large, then b small with D fixed and J
above the fixed cutoff.

## 4. The finite harmonics

At fixed J the positive eigenvalues of $R^{-1}B_{R,J}$
are those of the matrix
$$
   \left(|a_n|\, |a_{n'}|\, v_n^*v_{n'}/R\right)_
                          {0\le m_n,m_{n'}<J}.
$$
As $R\to\infty$ the latter tends in norm to the diagonal
of the retained $|a_n|^2$, since $\gamma$ is irrational.
After sorting and padding with zeros, the retained
diagonal differs in supremum norm from the sequence
$q_j$ by at most $\sup_{m_n\ge J}|a_n|^2=o_J(1)$.
For bounded R the entire finite matrix term in (G5)
and $(R/\sqrt M)q_j$ tend to zero at fixed J.
Hence the min-max eigenvalue bound applied to (G5)
proves (G1).

A proof that the least eigenvalue in (G2) approaches
zero along any allowed subsequence for the success
label would settle ordinary Collatz. The estimates
above ensure that a linear dependence found using many
translations would suffice, but they provide no such
dependence.
