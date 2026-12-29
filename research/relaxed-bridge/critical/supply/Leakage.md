# A one-sided fair-code test for every ordinary failure

**Explore · PROPOSED.** This is a finite identity and asymptotic
reduction. The detector for convergence needs no density, entropy
or effective time theorem. The exponential-rate comparison uses
the elementary orbit packing argument of [Survival §2][survival].
Only the candidate **sharp** bound at the end uses the proposed
inverse entropy supply theorem [there][survival] §4.

The comparison is with [PR 246, Diagonal][diagonal] §§1–2, which
takes a limit on the real fibre at each fixed integer address.
Here we sum over **all** addresses before passing to a limit and
retain a small term in the upper real tail. Replacing the finite
experiment by a fixed-address limiting law would lose precisely
the quantity at issue.

## 1. A fair input and a real perturbation

Choose $n$ independent gaps with $\Pr(G_i=k)=2^{-k}$ for positive
integers $k$. In natural logarithms set
$$
 S_j=\sum_{i=1}^j G_i,\qquad A_n=3^n2^{-S_n},\qquad
 Z_n=\sum_{j=1}^n 3^{j-1}2^{-S_j}.
$$
Use $Z_n$ both as a real number and modulo $3^n$ by inverting two.
Let $Y_n$ be its unique odd representative in $(0,2\cdot3^n)$.
Independently sample $V$ on $[1,\infty)$ with density
$(s-1)v^{-s}$, $s>1$. Define the **real** remainder
$$
             D_n=(Z_n+A_n V-Y_n)\bmod (2\cdot3^n)
             \quad\text{in }[0,2\cdot3^n).
$$
Take $0<a<b\le1$. For $0<t\le1$ put
$$
 B_n(s,t)=\frac{3^n}{(s-1)(b-a)t}\Pr(a t<D_n<b t).
$$
For example at $s=2$, $V$ is the reciprocal of an independent
uniform number on $(0,1)$. Every gap is sampled with the fair
law, even at this second order.

Let $S$ denote the ordinary odd return $Sx=(3x+1)/2^{v_2(3x+1)}$
and let $G=\log(4/3)$. Write $\mathcal E$ for escaping positive
odd starts and $\mathcal F$ for those never reaching 1. For every
fixed $s>1$,
$$
 \boxed{\begin{aligned}
    \lim_n B_n(s,1)&=\sum_{x\in\mathcal E}x^{-s},\\
    \lim_n B_n(s,e^{-cn})&=\sum_{x\in\mathcal F}x^{-s}
              \qquad(\log(28/27)<c<G).
 \end{aligned}}                                                  \tag{1}
$$
In particular one may take the rational scale $t=(4/5)^n$.
Ordinary Collatz is equivalent to
$$
 \Pr\!\left(\tfrac12(4/5)^n<D_n<(4/5)^n\right)
                          =o((4/15)^n)                           \tag{2}
$$
at $s=2$. There is no logarithmic-time requirement for (2).

## 2. Exact computation

Let $u_n(x)$ sum the first $n$ forward valuations of the positive
odd integer $x$ and $\lambda_n(x)=3^n2^{-u_n(x)}$. For all $s,t$
as above,
$$
 B_n(s,t)=\sum_{x>0\ {\rm odd}}\frac1{b-a}
        \int_a^b\left(x+\frac{r t}{\lambda_n(x)}\right)^{-s}dr .
                                                                    \tag{3}
$$
At $s=2$ the integral average is
$[(x+a t/\lambda_n)(x+b t/\lambda_n)]^{-1}$.

Indeed count every odd $y\equiv Y_n\bmod 3^n$ with
$a t<Z_n+A_n V-y<b t$. There can be at most one because the spacing
is $2\cdot3^n$. Negative odd integers are impossible since
$Z_n+A_n V>0$ and $b t\le1$. For each positive such $y$, undo the
gaps in order via $z\mapsto(2^{G_i}z-1)/3$. The congruence gives
integrality by reducing modulo three successively, and all states
are positive odd. The resulting ancestor is $x=(y-Z_n)/A_n$.
Every $x$ arises once from all pairs of a gap word and an address,
since the endpoint $S^n x$ and reversed valuations are forced
by $x$. This includes ancestors divisible by three and repeated
visits in a cycle.

Now $V$ must lie in
$(x+a t/A_n,x+b t/A_n)$, entirely above one. Its density integral
times the gap probability $2^{-S_n}=A_n/3^n$ gives (3) by the
substitution $v=x+r t/A_n$. This also explains the use of a real
perturbation. At $V=0$ the indicated intervals have **zero**
probability at every depth.

For an escaping start $\lambda_n\to\infty$. To check this, set
$$
 W_n(x)=S^n x/\lambda_n(x)
       =x\prod_{j<n}(1+1/(3S^j x)).
$$
On every unrepeated ordinary segment $W_n(x)\ll x$ with an absolute
constant. Here is a short version of the packing argument. In
$[2^k,2^{k+1})$ the first $k$ shortcut parities give one complete
binary period by the parity bijection. At most $2^k e^{-k/50}$
integers have more than $.6 k$ odd departures, by the binomial
bound. All others have shortcut images after $k$ steps at most
$2\cdot3^{.6 k}+(3/2)^k$, by the affine formula. On a segment
of distinct shortcut states these images are distinct after
discarding at most the last $k$ positions. This is a uniform power
saving per octave, so the sum of reciprocals is bounded. The
argument holds on an escaping orbit and up to entry into any cycle.
In the latter case discard the final $k$ shortcut positions before
entry. After the first repeated shortcut state, the next odd
state would already be on a cycle.

At a periodic odd orbit $C$ set
$$
              g_C=\frac1{|C|}\sum_{y\in C}\log(1+1/(3y)).
$$
Thus on any fixed start that enters it, $\lambda_n\asymp_x e^{-g_C n}$.
The trivial orbit has $g_C=G$. Every other one has minimum at
least nine by direct iteration of $1,3,5,7$, hence $g_C\le\log(28/27)$.
For either scale in (1), $t/\lambda_n$ therefore tends to zero
on the indicated exceptional set and to infinity off it. Domination
in (3) by $x^{-s}$ proves (1). The second line includes all
failures because every positive even integer has an odd part.

## 3. The entire pressure comparison

Use the same normalization as [Survival][survival],
$$
 J(s)=\liminf_n-\frac1n\log\sum_{x>0\ {\rm odd}}W_n(x)^{-s}.
$$
The following statements hold without assuming the entropy supply
theorem:
$$
 \begin{aligned}
 \liminf_n-n^{-1}\log B_n(s,1)&=J(s),\\
 \liminf_n-n^{-1}\log B_n(s,e^{-cn})
       &=(1-c/G)J(s)
       &&(\text{if Collatz holds},\ 0\le c<G).                  \tag{4}
 \end{aligned}
$$
Under universal convergence both identities also hold with both
liminfs replaced by limsups.

Indeed $x\le W_n(x)$ and $1/\lambda_n(x)\le W_n(x)$. Thus
$B_n(s,1)\ge2^{-s}\sum W_n(x)^{-s}$. If there is an escape then
$J(s)=0$, as follows already from its individual term.
If there are infinitely many cycles then $J(s)\le s g_C$ for each
such cycle, also giving zero since their minima are unbounded.
In either case the opposite rate inequality is immediate from
the uniform upper bound in (3). For finitely many cycles and no
escape, the comparison
$x+r/\lambda_n\gg W_n(x)$ is uniform, by packing up to cycle
entry and boundedness of all periodic values afterwards.

Under universal convergence write $j=j(x)$ for the first odd
date of entry into 1. Then
$W_k(x)\asymp x\exp(G(k-j)_+)$ uniformly for $k\ge0$. For $n\ge j$
use $1/\lambda_n=W_n$, and for $n<j$ use $1/\lambda_n\le W_n\ll x$.
These give, uniformly over $r\in[a,b]$,
$$
     x+r e^{-cn}/\lambda_n(x)
             \asymp W_{\lfloor(1-c/G)n\rfloor}(x).
$$
The new index attains every sufficiently large integer and its
ratio to $n$ tends to $1-c/G$. This proves the remaining assertion.

For $g_*=a_*\log2-\log3$ and $s_*=\log_2(a_* /(a_*-1))$ from
[Survival §4][survival], the proposed sharp upper envelope for
$J(s_*)$ is $s_*g_*$. Since $\log(28/27)<g_*<G$, the corresponding
sharp **lower bound on the decay rate** of $B_n(s_*,e^{-n g_*})$
would be $(1-g_*/G)s_*g_*$. By (1) and (4) such a bound would give
both ordinary convergence and the sharp rate assertion. Neither
a vanishing estimate as in (2) nor a sharp rate is proved here.

## 4. Check and obstruction

Run `python3 -B check_leakage.py` here. It checks (3) at several
orders and scales on a finite truncation, including real crossings
through nonminimal odd representatives. The two sums retain exactly
the same starts. It gives no rate estimate.

A uniform unweighted real distribution of $D_n$ would already
produce $B_n(s,t)=1/(2(s-1))$. Thus a Fourier argument that only
suppresses nonzero modes would go in the wrong direction. Also a
compact seed can isolate a single integer exactly. For instance
take a continuous density supported in $(x_0-1,x_0+1)$ at one odd
$x_0>1$. Normalize by $3^n/((b-a)t)$. On the shrinking scale in (1)
its limit equals the seed density at $x_0$ times the indicator of
failure there. In (3) with this density in place of the power,
only finitely many starts enter, and the same pointwise argument
works. Hence smoothness alone need not settle the problem.

[survival]: ../../grid/Survival.md
[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
