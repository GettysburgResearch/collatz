# One fixed window and the next bit

**PROPOSED written criterion.** Take the shortcut $T(2v)=v$,
$T(2v+1)=3v+2$ and $q_n$ the odd count in the first n steps.
All logs without a subscript are natural. For n even put
$$
 \begin{gathered}
       r=3/4,\qquad R=(4/3)^{n/2},\qquad L=256\log(4/3),\\
       \mathcal W_n=\{x:Rr^{320}<x\le Rr^{64},\quad q_n(x)=n/2\},\\
       C_n=\frac{\sqrt{\pi n/2}}L\sum_{x\in\mathcal W_n}
                       \frac{11-20\mathbf1_{\{T^nx\ \mathrm{odd}\}}}x .
 \end{gathered}
$$
Thus the next even bit scores 11 and the next odd bit scores
$-9$. Both endpoints correspond to fixed displacements from
$n/2$ in the exponent of $4/3$, independent of n.

Let $d_1$ be the logarithmic density of starts reaching one.
Then
$$
   \boxed{\displaystyle
         \limsup_{n\to\infty,\ 2\mid n} C_n\le d_1,\qquad
         C_n\to d_1\quad\text{if there is no extra cycle}.}        \tag{1}
$$
In particular the full Collatz conjecture is equivalent to
$\limsup C_n\ge1$. We have no proof of that lower bound.
This uses Tao's Proposition 7.3 through [TAO](../harmonic/TAO.md),
[ONE_GRADE §1](ONE_GRADE.md) and [CELLS](../bit/CELLS.md).
A counterexample implies $d_1<1$ as in
[CURRENT §§2–4](../harmonic/CURRENT.md).

The width is fixed. We move the whole sample low enough that
even a long finite path without repetitions cannot contribute.
The negative score for odd outcomes keeps extra cycles from
supplying the missing positive mass. This changes the statistic
from the conditional proportion in [NARROW](../bit/NARROW.md),
where the window grows. In particular no assertion about a
fixed-width conditional proportion follows from (1).

## 1. Explicit constants for a simple trajectory

On any finite list of distinct consecutive positive states,
$$
                       \sum_v\frac1v<27.                         \tag{2}
$$
Here is an elementary estimate including the numerical margin.
Write $N_i$ for the number of listed states at most $2^i$.
For $i\ge10$ let $\alpha=\log_3 2$ and
$$
        P_i=2^{-i}\sum_{j>\alpha(i-5/4)}\binom ij .
$$
Then
$$
                    N_i\le N_{i-1}+2^iP_i+i .
$$
Indeed the last i positions can be omitted. Among the
remaining states through $2^i$, at most $2^iP_i$ have first
i odd count above the specified threshold by the parity
bijection. Every other one moves in i steps to a state
at most $2^{i-5/4}+(3/2)^i\le2^{i-1}$ by the affine
expansion. The common date shift is injective.

The finite sum of $P_i+i2^{-i}$ from $i=10$ through 255
is less than $7.6$, by [check_window.py](check_window.py)
using just $3^{4j}>2^{4i-5}$ to test the threshold. For
$i\ge256$, $\alpha>.63$ gives
$\alpha(i-5/4)>5i/8$, hence $P_i\le e^{-i/32}$ by
Hoeffding. The remaining sum is below $.02$ by the
geometric series. Summing the recurrence after division
by $2^i$ gives
$$
     \sum_v 1/v\le\sum_{i\ge0} N_i2^{-i}
                   \le 10+1+2(7.6+.02)<27 .
$$
This proves (2).

Thus the product $U$ of $3v/(3v+1)$ over the odd departures
of such a list is at least $e^{-9}$, since
$\log(1+1/(3v))\le1/(3v)$. For a full lap of any cycle
on distinct states the decrement
$$
          \Delta=\sum_{v\ \mathrm{odd\ on\ lap}}\log(1+1/(3v))
$$
lies in $(0,9]$. If the period is p and the odd count on
the lap is q, $\Delta=p\log2-q\log3$ by multiplying the
true step ratios. On every extra cycle
$$
                            q/p>.59 .                            \tag{3}
$$
Indeed all states are at least 5, since the first four
positive integers reach one. Hence
$2^p\le(3+1/5)^q$, giving (3) by $(16/5)^{59}<2^{100}$.

The product relation $x/R=T^n x\cdot U$ holds on our grade.
Because $64\log(4/3)>18$, every counted trajectory has
already repeated. In particular an escaping start cannot
enter the window.

## 2. The standard pair

For large n the sampled start exceeds four. If $T^n x$
is one or two, it passed through 4 at a unique date
$t=n-j$ where $j\ge1$. Let U be the product up to 4.
At each of the following dates the scale and grade conditions
are exact:
$$
 \begin{array}{c|c|c|c}
          j & T^n x & x/R & 2q_t(x)-t\\ \hline
          2l+1 &2&2Ur^l&1\\
          2l+2 &1&Ur^l&2
 \end{array}
       \qquad(l\ge0).
$$
At fixed U in $[e^{-9},1]$ each row contains exactly 256
eligible l, since the interval is half-open of length
$256\log(4/3)$ in log coordinates and even its upper endpoint
is below U. All these l are bounded independently of n.
By [ONE_GRADE (3)](ONE_GRADE.md) the reciprocal mass at
each of these offsets, multiplied by $\sqrt{\pi n/2}$,
uses the same limiting U measure of mass $\nu d_1$,
$\nu=\tfrac12\log(4/3)$, integrated against its interval test.
Summing the two rows with scores 11 and $-9$ therefore
gives $256(11-9)\nu d_1=Ld_1$ before division by L.

If there is no extra cycle, this exhausts the sample.
Indeed a start ending outside the standard pair with a
repetition already made would be on an extra cycle at
that date. This proves the second part of (1).

## 3. The contribution from possible extra cycles

We now bound the limsup of the rest by zero without a
hypothesis on the number of cycles. Use the first-maximum
decomposition of [CELLS §§1–3](../bit/CELLS.md).
Write $\beta=11/20$, $d=\log(4/3)$,
$J=(b_0,b_1]=(-320d,-64d]$. For each $y\ge3$ put
$$
 r_j=2q_j(y)-j,\qquad
 v_j=\log(yU)+q_j(y)\log3-j\log2,\qquad w_j=2\phi(r_j/\sqrt n)
$$
where $\phi$ is the standard Gaussian density and U is
the product on the strict prefix ending at y.
Take j from the initial interval of integers
$$
 0\le j\le10n/11,\quad T^jy>2,\qquad
             q_i(y)\ge\beta i\quad(1\le i\le j).                  \tag{4}
$$
By [CELLS (3) and (6)](../bit/CELLS.md) the contribution to
the unnormalized sum of scores times $\sqrt n$ is
$$
     \sum_{y\ge3}\frac1y\int
          \sum_{j\text{ in (4)}} w_j
              (11-20\mathbf1_{\{T^j y\ \mathrm{odd}\}})
                    \mathbf1_{\{v_j\in J\}}\,d\Lambda_y(U)
         +o(1).                                                   \tag{5}
$$
Here the measure is the reciprocal strict measure of CELLS,
of bounded mass, supported on $[e^{-9},1]$ by (2) and
simplicity of strict prefixes at $y\ge3$.

We justify the $o(1)$ in (5) in this fixed interval. For
$j<\lfloor\log_2 y\rfloor$ we have $v_j\ge-9$ by the
scale relation, so there is no contribution either in the
original term or in the approximation. The possible y in
the remaining terms satisfy (4) through
$\lfloor\log_2 y\rfloor$, apart from the n cutoff.
Write $\mathcal Y$ for these y. Then
$\sum_{y\in\mathcal Y}1/y<\infty$ by the binomial upper tail.
For fixed y the dates j whose interval can meet the U support
form a bounded set independent of n. Indeed before a repetition
$v_j=\log(U T^j y\,U_j(y))\ge-18$ by (2), where $U_j(y)$
is the product from y through j steps. A repetition above two
puts the path on an extra cycle, where $v_j\to-\infty$
uniformly in U by the positive lap decrement. Thus the error
tends to zero at each y by CELLS (3), and its absolute sum
over j is bounded by $C/y$ by the summable
$n^{-1/2}(1+j/\sqrt n)^{-2}$ bound there. This proves (5).

For each fixed y,U the inner sum in (5) has a nonpositive
limit. It suffices to consider paths with a repetition
above two admitted by (4). Such paths obey the slope
requirement thereafter, since one full lap has already
been admitted and every later lap adds positive excess
by (3). At each phase of the cycle the first value of v
is at least $-18$ and subsequent values decrease by
$\Delta$ per lap. Hence in the limit each phase contributes
either $N=\lfloor L/\Delta\rfloor\ge8$ or $N+1$ terms with
common limiting weight $2\phi(0)$. The total score before
this weight is at most
$$
         N(11p-20q)+11(p-q)
             <p\big(-.8 N+11\cdot.41\big)<0                      \tag{6}
$$
by (3). All terms before the cycle vanish.

## 4. A summable upper bound for the signed contribution

For a uniform upper bound in (5) keep y,U fixed and write
$I_j=\mathbf1_{\{v_j\in J\}}$. Let
$G(v)=\max(0,\min(L,v-b_0))$. The exact increment is
$v_{j+1}-v_j=\mathbf1_{\{T^j y\ \mathrm{odd}\}}\log3-\log2$.
Consequently
$$
 I_j(v_{j+1}-v_j)
     \ge G(v_{j+1})-G(v_j)
           -(\log2)\,\mathbf1_{[b_0-\log(3/2),\,b_0+\log2]}(v_j).
$$
This is just clipping at the two ends. As in
[NARROW §2](../bit/NARROW.md) the weighted sum of the
G differences is bounded below by $-O(L)$.
Indeed $r_j\ge j/10$, $|r_{j+1}-r_j|=1$, and the
Gaussian derivative bound gives $\sum|w_{j+1}-w_j|\ll1$
on the admitted interval. The weights are also bounded.

The weighted count of the boundary strip in the last
display is at most $\tfrac18\sum w_j I_j$. To see this,
only an extra cycle can reach that strip, again by (2).
On each phase the v values progress down by $\Delta$ and
the weights are nonincreasing by (3). If $\Delta>\log3$,
at most one strip date occurs on this phase. If admitted,
it has at least N window dates up to and including that
date, since any later term is below the window. Thus its
weight costs at most $1/N\le1/8$ times their combined weight.
If $\Delta\le\log3$, compare the at most
$1+(\log3)/\Delta$ strip dates to the strictly earlier
window dates above $b_0+\log2$. When a strip date occurs,
there are at least $(L-\log2)/\Delta-1$ such earlier dates,
so the ratio is at most
$$
              \frac{\Delta+\log3}{L-\log2-\Delta}<1/8.
$$
This also works on the truncated interval (4).

Combining these bounds gives
$$
 \sum_j w_j (11-20\mathbf1_{\{T^j y\ \mathrm{odd}\}}) I_j
 \le O(L)+\left(11-20\alpha+\frac{20\alpha}{8}\right)
                      \sum_j w_j I_j\ \le O(L),
$$
because $\alpha>.63>22/35$. The constant is independent
of y,U,n. In (5) use this upper bound with the finite
total weight on $\mathcal Y$ and apply the upper form of
Fatou's lemma with (6). The limsup is at most zero.
Section 2 now proves (1).
