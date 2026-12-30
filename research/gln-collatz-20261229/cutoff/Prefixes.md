# Almost all leading bits still leave positive uncertainty at a power

**Explore · PROPOSED · source-qualified.** Combine the
weighted comparison of [Probes](Probes.md) with a short
averaging argument and [PR 230, Arcsine (1)–(2)][arc].
Revealing a contiguous prefix gives a different question
from asking a sublinear number of queries. The effect below
persists even when the fraction of bits revealed tends to one.

## 1. Statement

Take the same uniform n-free-bit base V and fixed integer
$a\ge2$. Let f be Boolean with natural mean p, invariant
under the shortcut above some fixed height. Use
$B=f(V^a)$ and reveal the leading $n-b$ free bits,
$$
     R=\lfloor V/2^b\rfloor,\qquad n^{.999}\le b\le n,
             \qquad (n-b)/n\to t .
$$
Set $v=p(1-p)$ and $A(s)=(2/\pi)\arcsin\sqrt s$ for
$0\le s\le1$. Then
$$
      \boxed{\quad
      \mathbb E\operatorname{Var}(B\mid R)\to
                             v(1-A(t/a)).\quad}                 \tag{P12}
$$
The same holds for a fixed target with a deadline
$\lfloor5an\rfloor$ in place of an eventual visit. Thus if
$V'$ is obtained by independently redrawing the hidden bits,
the probability of disagreement tends to twice the displayed
value. For squares at $b=\lceil n^{.999}\rceil$ the answer
is exactly v for disagreement since $A(1/2)=1/2$.
The conclusion need not extend to hiding only a bounded
number of bits.

Equivalently, if $v>0$, sample a nonempty subset of the n
free **base** positions with weights given by the squared
Walsh coefficients of B, normalized to sum to one. Number
bits from 1 at the most significant end. The largest chosen
index divided by n converges in law to
$\min(1,aZ)$, where Z has the arcsine law on $[0,1]$.
Indeed conditional variance removes precisely the coefficients
whose subsets are contained in the revealed portion.
There is an atom of mass $1-A(1/a)$ at one.

## 2. A comparison retaining the complete prefix

Write $X=2^n$, $\epsilon=n^{-.0014}$,
$W=V^a+B_0$ with $B_0$ uniform integral on
$[0,\lfloor X^\epsilon\rfloor)$ independent of V.
Take U uniform real on $[X,2X)$ and put
$Y=\lfloor U^a\rfloor$, with **no jitter**.
Use the prefix of $\lfloor U\rfloor$ on this side.
For every weight L on the prefixes with $|L|\le1$,
$$
 \sup_{\beta\in\mathbb R}
    |\mathbb E L(R)e(\beta W)-\mathbb E L(R)e(\beta Y)|
                                     \le 2^{-n^{.9979}}.         \tag{P13}
$$
We give the argument since paying for the Fourier size
of L directly could cost exponentially too much.

Reduce $|\beta|\le1/2$. If $|\beta|>X^{-\epsilon/2}$,
use the uniform shift for W. On each real cell of width
$H=2^b$, the conditional density of $U^a$ is decreasing
and at most $1/(a H X^{a-1})$. Summing by parts after
rounding costs $O(1/(|\beta|H X^{a-1}))$, including ends.
Both estimates suffice. In the other cases remove the floor
on Y at cost $O(X^{-\epsilon/2})$.

Put $L_0=n^{.998}$. If $|\beta|X^{a-1}<2^{-L_0}$, couple
$V=\lfloor U\rfloor$ and use the derivative bound. The
extra cost of the shift in W is $O(|\beta|X^\epsilon)$
and is negligible too. Otherwise we have
$$
        2^{-L_0}\le|\beta|X^{a-1},\qquad
                       |\beta|\le 2^{-n^{.9986}/2}.
$$
The continuous integral costs $O(2^{L_0}/H)$ by the
monotone derivative estimate on each cell.

For the discrete sum, set $J=\lfloor2^{3L_0}\rfloor$.
After factoring out the independent shift, replace
$e(\beta V^a)$ in the weighted mean by
$J^{-1}\sum_{j=1}^J e(\beta(V+j)^a)$ at cost $O(J/H)$.
Indeed translating the sum by j only changes weights
within j of the cell boundaries, including both outer
ends. Take Cauchy–Schwarz to eliminate the weight, and
expand the mean squared modulus of this last average.
Pairs $|j-k|\le2^{2L_0}$ cost $O(2^{-L_0})$.
All other pairs give polynomial phases
$$
                   \beta((V+j)^a-(V+k)^a).
$$
All nonconstant coefficients are at most
$C_a|\beta|J^a\le2^{-L_0/2}$ in absolute value eventually.
The coefficient of degree $a-1$, multiplied by $X^{a-1}$,
has modulus at least $2^{L_0}$. Apply the fixed-degree
finite-difference proof of [Moving powers (M3)](MovingPowers.md)
at parameter $\epsilon'=L_0/n$. The saving before the
square root is $O_a(2^{-c_a L_0})$, as in [Probes §2](Probes.md).
This proves (P13), since $b\ge n^{.999}$ and $.998>.9979$.

Now (P10) applies with these W and Y. Indeed (P13) with
weight one gives (G3), and Y has bounded density relative
to uniform on $[1,(4X)^a]$ at fixed a. The same proof
allows any f as in §1 since all exceptional transitions
are at fixed heights, included in the early-visit bound.
Remove the shift on W using binary mergers before any
exceptional transition. Apply (P13) to the polynomial
in (P10) against **each bounded L**, paying
$\exp(O(n^{.997}))$ in Fourier cost. By duality,
$$
      \mathbb E_R|\mathbb E(B\mid R)-\mathbb E(f(Y)\mid R)|=o(1).
                                                                    \tag{P14}
$$

Here the comparison couples the prefixes exactly. For the
deadline test the right-hand label in (P14) may use eventual
arrival by [Samples §3](Samples.md) and the fixed marginal
density bound. More explicitly one may use a constant
strictly between $1/\lambda$ and 5 in Samples on each of
the a octaves to cover the $O_a(1)$ difference in deadlines.

## 3. Computing the projected variance

Use $w=a\log_2(U/X)\in[0,a)$. Its density
$D(w)=(\log 2)2^{w/a}/a$ is smooth, bounded above and
bounded away from zero for fixed a. On the unit subinterval
$i+[0,1)$ let
$$
        F_i(v)=f(\lfloor 2^{an+i+v}\rfloor)-p,\qquad v=w-i .
$$
The revealed cells in w have lengths comparable to
$h=2^{b-n}$, since their lengths in U are $2^b$.
Write P for conditional expectation on these cells
with the weight D. This is a projection in $L^2(D\,dw)$.

Split the Fourier series of each $F_i$ on the unit circle
at $K_\pm=h^{-1}2^{\pm\sqrt n}$. Use frequencies
$|\ell|\le K_-$ in the low part, $|\ell|>K_+$ in the high
part. By Arcsine (1) the middle parts have total squared
norm $o(1)$, as both thresholds have limiting log ratio
$t/a$ and the law has no atoms. At $t=0$ use the same
no-atom property at zero. The low part on each unit
interval has squared norm tending to $v_0 A(t/a)$, with
$v_0=p(1-p)$, since the constant term tends to zero by
partial summation.

These low parts also have **spatially uniform** limiting
squared mass on each unit interval. Indeed Arcsine (2)
at rotation count one shows that $F_i$ changes by $o(1)$
in $L^2$ on translating by $\log_2 3$ modulo one.

Projection to low frequencies commutes with that translation,
so the square moduli change by $o(1)$ in $L^1$. Every weak
limit is a multiple of Lebesgue measure by irrationality,
as can also be seen on each nonconstant Fourier coefficient.
Consequently the full weighted squared norm of the joined
low parts is $v_0 A(t/a)+o(1)$. For $t>0$ the O(a) cells
meeting an internal unit boundary carry vanishing low mass
by the same weak convergence. On the other cells P changes
these low parts by $O_a(h K_-)=o(1)$ in norm by integrating
the derivative and using Parseval. For $t=0$ the low norm
already tends to zero.

Finally P sends the joined high parts to $o(1)$ in norm.
To see this take any function g constant on the cells with
weighted norm one. On each unit interval periodize $gD$.
For $0<u\ll_a h$ its squared translation difference at u
is $O_a(u/h)$. Indeed the smooth part costs $O_a(u^2)$
and each jump costs $O_a(u)$ times the sum of the squared
adjacent cell values. Include endpoints and use the full
original cells to bound the sum of these squares by
$O_a(1/h)$, even if one cell was split. Average over
$0<u<1/K_+$ and use Parseval. The squared norm above
$K_+$ of this periodic weight is $O_a(1/(h K_+))$
since each such frequency has a translation multiplier
bounded below on average in squared modulus. Pair with
the high parts to get the assertion by duality.

It follows that the squared norm of the conditional mean
of $f(Y)-p$ tends to $v_0 A(t/a)$. The marginal mean
tends to p by partial summation. Use (P14), boundedness
and the variance decomposition to finish (P12).
The result quantifies a possible failure but gives no
upper bound forcing $v_0=0$.

[arc]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
