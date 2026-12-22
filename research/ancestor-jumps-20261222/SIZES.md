# Jump sizes and the arithmetic of the profile

**PROPOSED.** Use the notation of [Walk](WALK.md) and
[Matching](MATCH.md). The link to finite positive launches is in
[Count](COUNT.md). No arithmetic mixing premise enters this note.

## 1. The function

Write $\Phi(s)=\nu\{M<s\}$ and
$$
        F(x)=\kappa\sum_{r\ge1}\rho^{r-x}\Phi(r-x),
                        \qquad 0\le x<1.                        \tag{1}
$$
Here $M$ is the largest eligible score at the ternary endpoint of the
history, $I$ its maximizing length, and
$J_n=\int_{\{I=n\}}\rho^M\,d\nu$. Since $C\le M<\infty$ almost
everywhere, $\Phi(s)\le U^+(s)$ and $\Phi(s)>0$ for all sufficiently
large $s$ (use the probability $\eta$). Thus $F$ is bounded above and
away from zero. Strict inequalities make $F$ right-continuous.

Interchange the nonnegative sum and integral in (1). For a history with
$I=n$, the score $M$ is an integer minus $pn$. The first contributing
$r$ is $1+\lfloor x+M\rfloor$. Thus
$$
              F(x)=\frac{\kappa}{1-\rho}
                    \sum_{n\ge0} J_n \rho^{1-\{x-pn\}}.          \tag{2}
$$
By Matching (7) this series has uniform tail $O(N^{-1/2})$ past $N$.
The weighted function $\rho^x F(x)$ is nonincreasing and purely atomic
in its variation on $[0,1)$. Indeed each weighted term is a step
function and the variations are summable. At $x_n=\{pn\}$,
$$
                       F(x_n-)-F(x_n)=\kappa J_n.                \tag{3}
$$
At zero use the periodic left limit $F(1-)$. Irrationality separates
all the jump locations. There are no other discontinuities.

## 2. The same profile counts its own jumps

[Marks (1)](MARKS.md) and [the normalization proof](ROOT.md) give,
uniformly for possible scores $s=q-pn>0$,
$$
 n^{3/2}\nu\{I=n,M=s\}
            =\kappa\Phi(s)+O((1+s)^4/\sqrt n).
$$
Multiply by $\rho^s$ and sum on $s=r-x_n$, $r\ge1$.
The extra main terms beyond $q=n$ cost exponentially little since
$\Phi$ grows at most linearly. We obtain
$$
          J_n=n^{-3/2} F(x_n)+O(n^{-2}).                         \tag{4}
$$
In particular $J_n\asymp n^{-3/2}$ at **every sufficiently large**
index, and the discontinuities are dense. For any constant multiple
$F_A=c_\infty F$ with $c_\infty>0$,
$$
       n^{3/2}\frac{F_A(x_n-)-F_A(x_n)}{F_A(x_n)}
                         =\kappa+O(n^{-1/2}).                   \tag{5}
$$
Here $\kappa=1/\sqrt{2\pi p(1-p)}$. Neither (4) nor (5) follows
from differencing approximations to the physical counts, whose
individual error terms are larger than the jumps at these indices.

## 3. Tail on any phase interval

For any interval $B$ of phases in $[0,1)$, the total
jump mass satisfies
$$
     \sqrt N \sum_{\substack{n>N\\x_n\in B}}
               (F_A(x_n-)-F_A(x_n))
           \longrightarrow 2\kappa\int_B F_A(x)\,dx.             \tag{6}
$$
Indeed the $O(n^{-2})$ terms are negligible. The bounded variation
of $F_A$ makes $\mathbf1_B F_A$ Riemann integrable. Apply irrational
rotation equidistribution to its partial sums and then partial
summation with $n^{-3/2}$. Endpoint conventions do not affect this
limit. The convergence is uniform over intervals by subdividing into
a fixed fine grid, since the limiting measure has bounded density.
