# A single distance from the largest inverse grade counts all failures

**PROPOSED written theorem with the indicated inputs.** This gives
a finite test at **one integer grade**, using one ordinary orbit per
source and a maximum over congruence classes at its terminal integer.
It detects both escapes and arbitrary extra cycles. It has no time
limit assumption for reaching one.

Use $T(2x)=x,\ T(2x+1)=3x+2$, and let $Q_t(x)$ count odd departures
among t steps. At an ordinary integer y put
$$
        m_t(y)=\max_{v:\ T^t v=y} Q_t(v).
$$
This maximum uses only $y\bmod 3^t$. Start with $m_0=0$. Then
$m_{t+1}(y)$ is the larger of $m_t(2y)$ and
$1+m_t((2y-1)/3)$, including the latter only if $y\equiv2\bmod3$.
Positivity and integrality at each step follow from this one trit
test. Also $m_{t+1}(y)-m_t(y)\in\{0,1\}$ by prepending a halving
or deleting the first step.

## The test

Set $X=2^{n/50}$ and $K=\lfloor n/300\rfloor$. For each integer
$3\le x\le X$ let $s$ be the **first maximum** date of
$$
       D_i(x)=22i-35Q_i(x),\qquad
       0\le i\le40n,\quad i<H(x):=\min\{j:T^j x\le2\}.
$$
Set $H=\infty$ on a miss. This definition only requires a finite
prefix. Continue the ordinary trajectory if necessary, including
through the standard cycle. Compute
$$
 \begin{split}
      t&=n+s,\qquad y=T^t x,\\
      k&=m_t(y)-Q_t(x),\qquad b=m_{t+1}(y)-m_t(y).
 \end{split}
$$
The target y stays fixed when computing b. The maximum here is
the finite version in [FLOOR](../weights/FLOOR.md), with k the
distance of the actual grade from that maximum. **Retain exactly
$k=K$**. Write
$$
 W_n=\sum_{\rm retained}\frac1x,\qquad
 F_n=\sum_{\rm retained}\frac{2b-1}{x}.
$$

Let d be the natural density of starts never reaching one,
$\nu=\ln2-\frac12\ln3$, and let $\theta_*=0.609089\ldots$
solve $H_2(\theta_*)=\theta_*\log_2 3$ on $(1/2,1)$ for binary
entropy $H_2$. We obtain
$$
 \boxed{\displaystyle
         \lim_{n\to\infty} F_n=2\nu d,\qquad
         2\nu d\le\liminf W_n\le\limsup W_n
                    \le\frac{\nu d}{\theta_*-1/2}.}               \tag{1}
$$
Every nonempty failing component has positive density by the same
inputs. Thus a vanishing subsequence for **either** finite test
is equivalent to ordinary Collatz. The result also holds
componentwise with the sums restricted to that component and d
its failing density.

A positive $F_n$ on one finite range has no such implication.
The missing step is to prove small mass on the selected layer, or
cancellation of its two signs. The proof gives no estimate of
the delay for which a converging orbit can imitate a failure.
The difference of signs comes from a telescoping probability in
a walk with a **moving integer boundary**, even when the individual
boundary increments have no known limiting average.

## 1. Inputs and root summation

Use the proposed [PR 231, RECORD_CONES][R] and
[PR 231, UNIVERSAL (2)][U] with their dependencies.
For $u\ge3$ write
$$
 \begin{split}
 A_u(s,j)&=\{x:T^s x=u,\ Q_s(x)=j,\ D_i(x)<D_s(x)\ (0\le i<s)\},\\
 V_u(s,j)&=\sum_{x\in A_u(s,j)}u/x,\qquad
 B_s(j)=2^{-s}\binom sj .
 \end{split}
$$
Include the empty word and take zero outside $0\le j\le s$.
Write $\gamma=\log_2 3$, $\kappa=1-22\gamma/35>0.003$.
The record estimates give, with an absolute $a_0>0$,
$$
     a_0u\,2^{s-\gamma j}\le x\le u\,2^{s-\gamma j},
     \qquad s-\gamma j\ge\kappa s .                               \tag{2}
$$
There are coefficients $\lambda_u\asymp\mathbf1_{3\nmid u}$
such that
$$
       \sup_j|V_u(s,j)-\lambda_u B_s(j)|\ll(1+s)^{-1},\qquad
       \sum_{u\in E}\frac{\lambda_u}{u}=\nu d,\quad
 E=\{u\ge3:D_i(u)\le0\ (i\ge1)\}.                                 \tag{3}
$$
The density identity holds on any failing component separately as
well. Also for every $A>0$,
$$
 V_u(s,j)+B_s(j)\ll_A
    (1+s)^{-1/2}
    \left(1+\frac{|j-s/2|}{\sqrt{1+s}}\right)^{-A}.               \tag{4}
$$
For $B_s$ use Stirling near the center and a binomial tail outside
$[s/4,3s/4]$. For V use the exact convolution $V_u=B*E_u$ with
all time moments of the signed source bounded uniformly, as in
[RECORD_CONES (8)][R] on the constant test. Shifting by $(i,l)$,
$0\le l\le i\le s$, costs at most $C_A(1+i)^{A+1}$ on the right
of (4), absorbed by those moments.

For $r\ge0$ let $E^*_r$ consist of $u\ge3$ with
$D_i(u)\le0$ for $0\le i\le r,\ i<H(u)$.
By the first-maximum convention the sources with given $s,u=T^s x$
are exactly the cells $A_u(s,j)$ with $u\in E^*_{40n-s}$, cut
at X. Indeed no earlier visit to $\{1,2\}$ can precede u, and the
root test says that no later value of D in the tested range
strictly beats the attained maximum. By (2), for large n the
cutoff requires
$$
               s<10n,\qquad u\le X/a_0.
$$
Consequently all such roots belong to $E^*_{30n}$. Each is odd
or is 4, since $D_1(u)>0$ for an even u and $H(u)=1$ among
even $u\ge3$ only at 4. In particular $T^n u$ is a unit modulo
three.

All possible u here lie in **one fixed set** of finite reciprocal
sum. Indeed on $[2^l,2^{l+1})$ we have $H(u)\ge l-1$, so for large
l and $u\le X/a_0$ the tested prefix includes $l-2$. It requires
$Q_{l-2}\ge22(l-2)/35$. Each binary word of that length determines
a single class modulo $2^{l-2}$. This follows inductively from the
two shortcut branches, whose multiplication factors before halving
are odd. The binomial tail now gives at most
$O(2^{lH_2(22/35)})$ candidates on that octave.

## 2. The moving boundary

Fix one root u. The whole orbit after reaching it is independent
of the prefix. Put
$$
 M_s=m_{n+s}(T^n u)-Q_n(u),\quad j_s=M_s-K,\quad
 b_s=M_{s+1}-M_s,\quad z_s=j_s-s/2.
$$
The required $j$ is exactly $j_s$ and $b=b_s$. For each fixed
$1/2<\theta<\theta_*$ and $s\ge r\ge0$,
$$
         \theta(s-r)-C_\theta\le M_s-M_r\le s-r.                 \tag{5}
$$
For the lower bound take an inverse word attaining $m_{n+r}$.
If its source is a ternary unit we can extend it at that end.
Otherwise it has an odd departure, since the terminal is a unit.
At the first odd departure replace its input w by $4w+1$ and
append two extra halvings immediately after that departure,
keeping the old number of initial halvings. This preserves the
arrival and the odd count, furnishing a unit source at a cost of
two dates. The identity is $T^3(4w+1)=Tw$ for odd w, with
the last two departures even. At a unit, [UNIVERSAL (2)][U]
furnishes at least $\theta h-O_\theta(1)$ odd inverse steps in h
available shortcut dates, with an initial string of halvings to
fill any unused dates. These are ordinary positive inversions
since every intermediate ternary condition ensures integrality.
This gives (5), absorbing the two dates and small lengths. The
upper bound follows from the one-step property of m.

Let $r_*$ be the first s with $z_s\ge0$. By (5) it exists and
$$
             |z_s|\ge(\theta-1/2)|s-r_*|-C_\theta-1.
$$
Compare to $r_*$ on the right and $r_*-1$ on the left.
Thus (4) gives, uniformly in u and n,
$$
                  \sum_{s\ge0} V_u(s,j_s)\ll 1 .                 \tag{6}
$$
Indeed for $s$ between $r_*/2$ and $2r_*$ this is a summable
envelope on the scale $\sqrt{1+r_*}$. Below that interval the
total is $O_A((1+r_*)^{(1-A)/2})$ for large A, by using
$|z_s|\gg r_*$ for large $r_*$. Above it one similarly sums
$O_A((1+s)^{-(A+1)/2})$, increasing constants at small s.
The same bounds hold with B and with $j_s-1$.

When $r_*\to\infty$, this argument restricts the sums to
$|s-r_*|\le L\sqrt{r_*}$ at an asymptotic cost tending to zero
with L. By (3) the substitution $V_u(s,j_s)\mapsto\lambda_u B_s(j_s)$
therefore costs $o(1)$ in sum norm. So does the substitution
$B_s(j_s-1)\mapsto B_s(j_s)$ by the uniform adjacent difference
bound $O((1+s)^{-1})$. The latter bound follows by Fourier
inversion, integrating
$|e^{it}-1||\cos(t/2)|^s$ over $[-\pi,\pi]$.

## 3. The two possible fates of a fixed root

If u eventually reaches one, then
$Q_n(u)=n/2+O_u(1)$. By the supplied-unit estimate in (5) applied
from scratch with $\theta=.60$, we have
$z_0\ge .10n-K-O_u(1)$. Thus the sum in (6) tends to zero by
(4)–(5), dominated by a summable power of $1+s$. This covers
arbitrarily late fixed returns. If u never reaches one but
$u\notin E$, its root eligibility eventually disappears for all
$s<10n$.

Now take $u\in E$, necessarily failing by [RECORD_CONES][R].
Every positive input through 200 reaches one by the direct
check there. Thus all sites on this path exceed 200.
For an inverse word attaining the maximum at $T^n u$, its source
is at least one, so $3^{m_n(T^n u)}\le 2^n T^n u$. The actual
path from u gives
$$
 0\le M_0
     \le \log_3 u+
        \sum_{\substack{i<n\\T^i u\ {\rm odd}}}
                       \log_3\left(1+\frac1{3T^i u}\right)
     \le\log_3 u + \frac{n}{603\ln 3}.
$$
Consequently $K-M_0\gg n$ for each fixed such u and large n,
and (5) gives
$$
           r_*\ge 2(K-M_0),\qquad r_*\le 10K+O(1)
$$
by using $\theta=.60$. All $s\le n/20$ are eligible at this root
and the entire $j_s$ cell passes the size cutoff for large n.
Indeed $j_s\ge .60s-K-O(1)$ and (2) yields
$$
 \log_2 x\le (1-.60\gamma)s+\gamma K+O_u(1)< n/50 .
$$
The remaining s have negligible sum by (4)–(5).

## 4. One layer suffices

For a fixed failing root in E, define
$c_s=\sum_{j\ge j_s} B_s(j)$, so $c_0=1$ for large n and
$c_s\to0$ as $s\to\infty$ by (5). Here the subscript 0 in
$c_0$ denotes this walk's initial date. Binomial recursion gives
$$
    2(c_s-c_{s+1})=
                 b_s B_s(j_s)-(1-b_s) B_s(j_s-1).
$$
By §2 the shift by one costs $o(1)$ in the sum. Thus
$$
         \sum_s(2b_s-1) V_u(s,j_s)=2\lambda_u+o(1).
$$
The same asymptotic holds with the size cutoff and eligible
dates by §3.

For the corresponding unsigned sum we have
$$
        \limsup_{n\to\infty}\sum_s B_s(j_s)
                              \le\frac1{\theta_*-1/2}.           \tag{7}
$$
Indeed on $|s-r_*|\le L\sqrt{r_*}$ the summands, uniformly there,
are
$$
 \frac1{\sqrt{r_*}}\left(\sqrt{2/\pi}
                  \exp(-2z_s^2/r_*)+o_L(1)\right)
$$
by Stirling and $|z_{r_*}|\le1/2$. For any real interval
$[a,b]$ the number of s with $z_s/\sqrt{r_*}\in[a,b]$ is at most
$1+((b-a)\sqrt{r_*}+C_\theta)/(\theta-1/2)$ by applying (5)
to the first and last such dates. On a fixed compact interval
containing the displayed central range, take upper Riemann sums
of the Gaussian, which has integral one on the line.
Let $L\to\infty$ using the tail bound in §2, then
$\theta\uparrow\theta_*$.

Finally divide by u and sum, using (6) and the fixed summable
majorant of §1. Equations (3) and (7) prove the limit and the
upper bound in (1). The lower bound follows from $F_n\le W_n$.

[Finite replay](check_layer.py) checks the endpoint recursion,
first-maximum cut, two extra dates at a unit replacement and
the moving-boundary identity with exact integers. It supplies
no estimate of (1) at a limiting scale.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md

