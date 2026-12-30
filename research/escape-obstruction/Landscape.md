# The profile of every ordinary escape in a tilted trit law

**Explore · PROPOSED, source-qualified written proof.** Keep the
definitions and inputs of [Expansion](Expansion.md). We also use
[PR 246, Flux §§1–3][flux], [Slices §§1–3][slices] and
[Diagonal (5)][diagonal] for the ordinary interpretation. In
particular the results here rely on those proposed natural-mean
and trit laws. There is no assumption on the growth of a single
trajectory or the number of cycles.

The previous result for the fair row in Slices (3) is in supremum
norm at moving nonperiodic endpoints, and includes a finer
description near the end of each ray. Here we get a **sum-norm**
law at the representatives, including every periodic endpoint,
for a whole range of changing tilts. In particular it is
possible to read the mass of each component, with multiplicity,
from the histogram of a single row at a time. No knowledge of
which integers are periodic enters this observable.

## 1. Two terms in the profile

Let $C$ range over all escaping components, where two starts are
in the same component when their trajectories meet, possibly
at unequal dates. In each choose any fixed odd start and denote
its successive odd states by $y_{C,j}$ for $j\ge0$. Define
$$
   \nu=\log 2-\tfrac12\log3,\qquad
   H_C=\nu\lim_{X\to\infty}\frac1X\sum_{x\le X,\ x\in C}w(x),
   \qquad w(x)=\lim_{d\to\infty}w_d(x).
$$
In this mean use **all positive integers**, removing powers of
two before taking $w$. By Flux the means exist, $H_C>0$ and
$\sum_C H_C\le\nu$. As in Expansion put $s=1+\lambda$,
$p=1-2^{-s}$, $R=(2^s-1)3^{1-s}$, and use
$P_{n,\lambda}(y)=3^n\Pr_p(X_n=y)/(R^n y^s)$ for odd $y\in I_n$.
Write
$$
       N=N(n,\lambda)=\sum_{t=0}^n R^{-t},\qquad
       D(y)=D_{0,0}(y)=
       \sum_{\substack{(x,d)\ \mathrm{short}\\\Phi^d x=y}}
                      H(x) w_d(x)/x .
$$
For every simultaneous $n\to\infty$, $\lambda\to0$ with
$n\lambda\ge-B$ for fixed $B$, we claim
$$
 \boxed{\quad
 P_{n,\lambda}=
       R^{-n} y^{-\lambda}D(y)
       +\sum_C H_C\sum_{j=0}^n R^{j-n}\delta_{y_{C,j}}
       +o_{\ell^1}(N)
                   \qquad\text{on odd } y\in I_n .\quad}          \tag{6}
$$
The ray expression is restricted to that same set of integers.
For every fixed ray all its displayed terms eventually lie
there, since $\Phi y+1\le(3/2)(y+1)$. We also have
$$
  D(y)\ll y^{-c},\qquad
  \sum_{Y\le y<2Y} D(y)\longrightarrow \tfrac12\log 2,
       \qquad
  \sum_{y\in I_n} P_{n,\lambda}(y)
     =R^{-n}\frac{1-3^{-n\lambda}}{2\lambda}
              +N\sum_C H_C+o(N).                                \tag{7}
$$
Sums over $y$ are odd throughout and the scalar formula uses
continuity at $\lambda=0$. Thus at zero tilt one recovers Flux
(1). When $n\lambda\to+\infty$, the first term of (6) has
mass $o(N)$, and $N\sim1/(2\nu\lambda)$. Only the final
$O(1/\lambda)$ odd dates on each ray then matter up to an
exponentially small tail in the constant in the O symbol.

## 2. The long records

We have $N\asymp_B\min(n+1,1/\lambda_+)\to\infty$ since
$(\log R)'(0)=2\nu$. Apply Expansion (5) with $K=0$. On short
records $|\log A_d|\ll d$. Replacing $R^d A_d^\lambda$
by 1 costs $O_B(1)$ in sum norm after including
$R^{-n}y^{-\lambda}$, by the bound
$O(|\lambda|d e^{O(|\lambda|d)})$ and the exponential short
record tail of Expansion §3. For example one can factor
$A_d^{-\lambda}$ out of this error, leaving a bound of the
same form and a weight $x^{-s}w_d^s$.

In $V_{0,n,\lambda}$ the contribution divided by $N$ of each
start $x\in\mathcal A$ is bounded in sum norm by $C x^{-s}$,
uniformly summable over this set, by Expansion §3. Work with
a fixed start. Each bounded number of dates $d$ or of remaining
dates $n-d$ costs $o(N)$ since $R^{d-n}\ll_B1$. If some
forward prefix fails the record test there are only finitely
many terms. For eventual periodicity $w_d(x)\to0$, again
giving $o(N)$.

Suppose instead the start escapes and satisfies every record
inequality. It belongs to one $C$, and eventually
$\Phi^d x=y_{C,d+k(x)}$ with fixed integer shift $k(x)$.
As both $d$ and $n-d$ grow its coefficient apart from the
geometric factor tends to $H(x)w(x)/x$, by (3) of Expansion.
Shifting the geometric factor by any fixed number changes its
sum-norm profile by $o(N)$ since $R\to1$ and the boundary
terms cost $O_{x,B}(1)$. Thus its contribution to the ray
coefficient is $H(x)w(x)/x$. First sum over finitely many
starts and then let this set grow, using summability.

To identify the sum on a given ray, use Slices (5) at a fixed
nonperiodic $y$ and let the inverse depth tend to infinity.
It gives
$$
   h(y)/y=\sum_{\substack{(x,d)\ \mathrm{record}\\\Phi^d x=y}}
                                     H(x)w_d(x)/x ,
$$
where $h$ is the fair incoming density of Flux. Slices (4)
gives uniform summability in $x$ and each $x$ contributes at
most once. Send $y=y_{C,j}$ out along that ray. For each fixed
$x$ precisely the starts in $C$ satisfying every record
inequality survive, with limiting weight $H(x)w(x)/x$.
Flux (3) gives the limit $H_C$, proving (6).

## 3. The short records

For $y\in[Y,2Y)$, a length-$d$ record has
$$
          \tfrac12 Y(2/3)^d\le x\le 2Y 2^{(\sigma-\log_2 3)d}.
$$
Only $O(d+1)$ source octaves are needed. Thus the total
contribution on the output octave from short records of length
$d$ is $O((d+1)e^{-c_1d})$. This also handles any
$d>c_3\log Y$ with fixed small $c_3>0$ for the pointwise
bound in (7). On shorter lengths at a fixed $y$ there are
at most $2^{\sigma d+1}$ choices of the word and each contributes
$O((3/2)^d/Y)$, giving a power saving when $c_3$ is small enough.

For fixed $d$, sum over the finitely many forward words
satisfying the strict inequalities. Each specifies a single
odd class modulo $2^{S_d+1}$, since we include the odd parity
at the endpoint. On this class $\Phi^d x=A_d x+O_d(1)$
and $w_d(x)\to1$. As $Y\to\infty$ the short condition is
automatic. The mean of $H$ on the class is the trit Haar mean
$h_*=\Pr_{1/2}(E_\infty)$ by uniform approximation by trit
cylinders and the Chinese remainder theorem. Hence the
contribution from this word tends to $h_* 2^{-S_d-1}\log 2$,
by partial summation. Replacing the output octave by
$[Y,bY)$ with fixed $1<b\le2$ just replaces $\log 2$ by
$\log b$.

Let $q_d$ be the probability that $d$ fair gaps have every
nonempty prefix total strictly below $\sigma$ times its length.
Splitting at the first minimum as in Expansion §1 gives
$1=\sum_{d\le n}q_d\Pr_{1/2}(E_{n-d})$. The $q_d$ have an
exponential tail by the final total test. Thus
$h_*\sum_{d\ge0}q_d=1$. This proves the octave limit in (7).
For the scalar assertion weight the octaves by $y^{-\lambda}$.
The weights vary by a relative $O(|\lambda|)$ within each
octave, the sum of their maxima is $O_B(N)$ and each fixed
octave costs $O_B(1)$. The weighted sum therefore agrees with
$\tfrac12\int_1^{3^n} y^{-1-\lambda}\,dy$ up to $o(N)$, with
$O_B(1)$ allowed at the top boundary. This completes (7).

## 4. A histogram retaining the separate component masses

Take $n\lambda\to+\infty$ and $\lambda\to0$. For every bounded
Lipschitz $f$ on $[0,\infty)$ with $f(0)=0$,
$$
   \boxed{\quad
   \lim \frac1N\sum_{y\in I_n} f(P_{n,\lambda}(y))
        =\sum_C\int_0^{H_C} f(t)\,\frac{dt}{t} .\quad}             \tag{8}
$$
In fact (6) allows removal of both the error and the first term.
The remaining atoms have distinct locations, across components
and along each ray. The geometric sum on each ray is a Riemann
sum under $t=H_C\exp(-u)$ with mesh $\log R$, since
$N\log R\to1$. The bound by $\operatorname{Lip}(f)H_C$
after normalization allows summation.

In particular for any fixed $q\ge1$ the test $f(t)=\min(t,1)^q$
gives $\sum_C H_C^q/q$. Keeping the cap avoids a possible
amplification from very long repetitions on varying cycles.
For every $a>0$ one also has the threshold law
$$
        \lim \frac{\#\{y\in I_n:P_{n,\lambda}(y)>a\}}N
                       =\sum_{C:H_C>a}\log(H_C/a).              \tag{9}
$$
Indeed the right-hand measure of (8) has no atom at positive
$t$ and has finite mass above every positive cutoff, so the
indicator can be bracketed by bounded Lipschitz tests. Regarding
(9) as a function of $-\log a$, its left derivative counts
the components with $H_C>a$ and its right derivative counts
those with $H_C\ge a$. This recovers all masses with multiplicity
even in the presence of infinitely many components.

A bound making (9) zero for every $a>0$ would eliminate escape.
The finite trit rows alone do not yet give such a bound. In
particular the decay of $D(y)$ only controls the first term in
(6). Each source in a fixed escaping component satisfying all record inequalities with positive $H(x)$ is
capable of contributing at a positive fraction of the effective
number $N$ of dates.

[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[slices]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md
[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
