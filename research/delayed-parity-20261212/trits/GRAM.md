# One infinite family in every subcritical space

**PROPOSED written theorem.** We use [MIXED](MIXED.md),
including the dyadic split estimates of [PR 230, SPLIT][S],
and the fair comparison and tail estimates of the
[harmonic notes](../harmonic/README.md). This strengthens
[PR 231, HARMONIC, Theorem 2][H] in one direction. The
functions constructed here are in **all** subcritical
spaces simultaneously. They include signed eigenfunctions
at every unit eigenvalue. We also get a single canonical
solution of a Poisson equation by centering a positive
sequence.

## 1. Setup and conclusions

On ternary Haar probability m let K be the gap transfer
of [MIXED](MIXED.md), and P its adjoint
$$
       P h(x)=\sum_{g\ge1}2^{-g} h((3x+1)/2^g).
$$
All functions are taken modulo Haar-null sets. On each
$L^b,\ 1\le b\le\infty$, both operators are bounded by
the substitutions in the individual terms and interpolation.
Write $W_n=K^n1$, $D=\lim W_n$, and
$\Delta_n=W_{n+1}-W_n$. Let
$$
              \mathcal L=\bigcap_{1\le b<2}L^b(m).
$$
Use complex scalars, or real scalars for real eigenvalues.

**Theorem.**

* For every $|\zeta|=1$, the eigenspace
  $\{h\in\mathcal L:P h=\zeta h\}$ is infinite-dimensional.
  There are mean-zero eigenfunctions whose projections to
  the first j trits span a space of dimension at least
  $c_\epsilon 3^{(1-\epsilon)j}$ for each $\epsilon>0$ and
  large j.
* With $J_n=\int W_n^2\,dm$, the following limit exists in
  every $L^b,\ 1\le b<2$:
  $$
     \boxed{\displaystyle
      H=\lim_{n\to\infty}(P^n D-J_n),\qquad
         P H=H+\kappa,\qquad
         \kappa=\lim_n\int\Delta_n^2\,dm>0.}                    \tag{1}
  $$
  The error in each such norm decays faster than every
  inverse power of n. The solution H has Haar mean zero.
* At the strong endpoint two there are no nonconstant
  eigenfunctions for these eigenvalues. In particular
  the constructed nonzero mean-zero eigenfunctions and
  the solution in (1) are outside $L^2$. They satisfy
  $$
                 \liminf_{b\uparrow2}
                          (2-b)\int |h|^b\,dm>0 .               \tag{2}
  $$
  The companion [WEAK](WEAK.md) supplies two-sided
  weak-$L^2$ bounds for the constructed functions.

## 2. A positive semidefinite limit on trit differences

Write $V_j$ for the space of j-trit functions,
$V_0$ for constants and $E_j=V_j\ominus V_{j-1}$ for
$j\ge1$. Denote conditional expectation onto $V_j$ by
$\mathcal E_j$. We have
$$
 K V_j\subset V_{j+1},\quad K E_j\subset E_{j+1},\qquad
 P V_{j+1}\subset V_j,\quad P E_{j+1}\subset E_j\ (j\ge1).
$$
These follow by the cylinder maps and adjointness. In
particular $P E_1\subset V_0$. Let
$$
         Q=P K-I,\qquad B_r=P^r Q K^r,\qquad
         A_n=P^n K^n=I+\sum_{0\le r<n} B_r .
$$
Here Q is positive in the sense of preserving nonnegativity
by the distinct-gap expansion in MIXED. The $B_r$ are
self-adjoint and preserve nonnegativity. Also
$$
           B_r1=(J_{r+1}-J_r)1 .
$$
Indeed $P^r W_r$ is the constant $J_r$. The differences
$J_{r+1}-J_r$ are bounded by [TAIL §7](../harmonic/TAIL.md)
and equal $\int\Delta_r^2$. Thus every $B_r$ is bounded on
$L^2$ by a single constant, by its row and column sums.

On the space of mean-zero cylinder functions define
$$
                   A f=\lim_{n\to\infty} A_n f .                \tag{3}
$$
For f of depth j, [MIXED (5)](MIXED.md) gives
$$
       \|B_r f\|_1\le\int W_r Q|K^r f|
              \ll_{C,N}(1+r)^{-N}\|f\|_\infty
                         \quad(j\le C\log(r+1)) .               \tag{4}
$$
Each $B_r$ preserves every $E_j$. Thus (3) converges in
each finite space, rapidly in n. The limit is self-adjoint
and positive semidefinite there by
$\langle f,A_n f\rangle=\|K^n f\|_2^2$. In particular
$$
          P A K f=A f,\qquad
          \sup_n\|K^n f\|_2\le C_f                            \tag{5}
$$
for every mean-zero cylinder f. The formula for $P A K$
is taken on this domain only.

For a fixed such f and any $1\le b<2$,
$$
              \|B_r K^j f\|_b
               \ll_{b,f,N}(1+r+j)^{-N} \qquad(N>0).            \tag{6}
$$
In fact the 1-norm is bounded by
$\int W_r Q|K^{r+j} f|$, rapidly small by MIXED.
The 2-norm is bounded by (5) and the uniform bound on
$B_r$. Interpolate. We likewise have rapid decay in j
of $\|K^j f\|_b$ by MIXED (1) and (5).

## 3. The projection rank

Let $A^{(j)}$ be A on the mean-zero part of $V_j$.
For every small fixed $\epsilon>0$,
$$
              \|A^{(j)}\|_{2\to2}\ll_\epsilon 3^{\epsilon j},
       \qquad \operatorname{tr} A^{(j)}\ge 3^j-o(3^j).           \tag{7}
$$
To see this truncate at $n=\lceil 3^{\epsilon j/2}\rceil$.
In (4) the hypothesis on depth holds for every $r\ge n$
with fixed $C=C(\epsilon)$. In $V_j$ passing on input from
the 2-norm to the supremum costs $3^{j/2}$, and the same
factor suffices to pass on output from 1-norm to 2-norm.
Taking N large, the truncation error in operator norm
is $O_\epsilon(3^{-2j})$. The operator norm of $A_n$ is
$O(1+n)$ by the uniform bounds on $B_r$. For the trace
use the **full** $V_j$ first. Each $B_r$ has nonnegative
diagonal there in the basis of cell indicators, so the
trace of $A_n$ is at least $3^j$. Remove just the constant
space, of contribution $J_n=O(1+n)$. This proves (7),
and hence
$$
                   \operatorname{rank} A^{(j)}
                             \gg_\epsilon 3^{(1-\epsilon)j}.     \tag{8}
$$
Here the rank uses the positive semidefinite property,
which is distinct from preservation of nonnegativity.

Set $Y_j=A E_j$. For $j\ge2$,
$$
                             P Y_j=Y_{j-1}.                       \tag{9}
$$
One inclusion follows by $P A K=A$. For the other,
if $x\in E_{j-1}$ satisfies $A x=0$, then
$\langle Kx,A Kx\rangle=\langle x,A x\rangle=0$,
so $A Kx=0$. Thus $P Y_j$ is orthogonal to the kernel
of A on $E_{j-1}$ and lies in its image. In particular
the ranks $\dim Y_j$ are nondecreasing, so
$\dim Y_j\ge\operatorname{rank} A^{(j)}/j$.

## 4. Eigenfunctions and the centered limit

For $f\in E_l$ set
$$
            H_\zeta(f)=\sum_{j\ge0}\zeta^j A K^j f .
$$
By (6) and the estimate following it this series converges
in $\mathcal L$ with rapidly decreasing norm tails in each
space. Its trit differences are exactly the displayed
summands, in the successive $E_{l+j}$. Equation (5) gives
$$
                    P H_\zeta(f)=\zeta H_\zeta(f)+P A f .        \tag{10}
$$
For each l choose a basis of $Y_l\cap\ker P$ and take
one preimage f under A in $E_l$ for each basis member.
The functions in (10) have independent projections even
when truncated at depth j simultaneously for all $l\le j$.
Indeed compare the first nonzero trit level of any linear
combination. By (9) the total number of these functions
through j is at least $\dim Y_j-1$, telescoping and allowing
the rank of $P:Y_1\to V_0$ to be one. Applying (8) with
a smaller exponent loss proves the first assertion.

For (1) use $f=\Delta_0$ in $E_1$. Then
$K^j f=\Delta_j$, and $P A_n f=P^{n+1}\Delta_n$
is the constant $\int W_{n+1}\Delta_n=\int\Delta_n^2$.
By TAIL §7 this tends to $\kappa>0$.
Moreover $D-1=\sum_{j\ge0}K^j f$ in $\mathcal L$ and
$K^n D=D$. Thus
$$
 P^n D-J_n=A_n(D-1)
          =\sum_{j\ge0} A_n K^j f\longrightarrow H_1(f).
$$
The error estimate follows by summing (6) over $r\ge n$
and $j\ge0$. Now (10) gives (1).

## 5. The obstruction at two

Suppose $P h=\zeta h+c$ with $|\zeta|=1$, c constant,
$h\in\mathcal L$ nonconstant. Choose some $f\in E_l$ with
$\langle h,f\rangle\ne0$. Then
$$
            |\langle h,K^j f\rangle|
                                      =|\langle h,f\rangle| .
$$
For all j these tests belong to separate orthogonal spaces
$E_{l+j}$ and have uniformly bounded 2-norm by (5).
It follows that
$\|\mathcal E_n h\|_2^2\gg_h n$ for large n.
This rules out $L^2$. Since
$\|\mathcal E_n h\|_\infty\le 3^n\|h\|_1$, for $1<b<2$
we obtain
$$
      \int|h|^b\,dm\ge\|\mathcal E_n h\|_b^b
                    \gg_h n (3^n\|h\|_1)^{b-2}.
$$
Take $n=\lceil1/(2-b)\rceil$ to obtain (2).

All these statements concern Haar spaces. In particular,
one cannot use the centered limit in (1) at an individual
positive integer without further justification.

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/SPLIT.md
[H]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/HARMONIC.md
