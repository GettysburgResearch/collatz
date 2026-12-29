# Starting neighboring paths throughout a block of dates

**PROPOSED.** This supplies the upper estimate in [Radius](Radius.md).
Use [Chambers](Chambers.md) for notation, the elementary scalar
[Pair (2)][pair] and the three-path estimate [Triple (1)](Triple.md).

Let $X$ have fair low binary bits and $X_j=T^j X$.
At **each** date $0\le j<L^2$, start all the paths from
$$
                 X_j+d,\qquad |d|\le 2^L ,
$$
where $L$ is a positive integer. These arms inherit the current
grade of $X_j$. Track their affine expressions in the **same**
unread source. Include the base arm throughout. No path receives
a second change. For large $L$ and
$C_* L^2\le n\le L^2(\log L)^J$,
$$
  \Pr(\text{at least three expressions remain at date }n)
                       \ll_J (L^2/n)^{3/2}.                        \tag{1}
$$
Here $C_*$ is an absolute constant. The estimate for all the dates
together has the scale of a single test. This is needed to avoid an
incorrect count of independent opportunities.

## 1. Compressing a given family

Use the residuals $B$ of Chambers §2, keeping the same real center
through an insertion, so a new residual is the base residual plus $d$.
Through any fixed multiple of $L^2$ the chance that any residual
ever exceeds $e^{C L}$ is at most $e^{-c L}$, with $c$ as large as
desired by increasing $C$. In fact (3) of Chambers and the insertion
rule bound each expected square root by $O(1+2^{L/2})$. Sum over at
most $O(L^4 2^L)$ arm-date pairs. Fix $c$ large enough below to pay
also for any **fixed** moments of the total number of births used here.

Given the current data of a family with no further births, suppose
its grade spread is $R$ and its residuals at most $e^{CL}$.
After $t\ge C_1 L$ new steps the conditional expected number of
distinct affine expressions is
$$
                     \le 1+C_2(R+L)/\sqrt t .                     \tag{2}
$$
Indeed per grade the residuals are spaced by at least one, so the
initial sum of $1+\sqrt{|B|}$ is at most $(1+R)e^{O_C(L)}$.
The one-step contraction plus bounded cost per grade in
[Windows §1](Windows.md) makes its expectation $O(R+L)$ after
$C_3 L$ steps. Choose $C_1>2 C_3$. Sort the remaining expressions
by grade and use Pair (2) on neighbors. For a gap $g$ the absolute
displacement divided by $3^g$ is at most the sum of their absolute
residuals. The gaps sum to at most $R+C_3 L$. The number of distinct
outputs is bounded by one plus the number of adjacent pairs that
failed to join, proving (2). This argument does not require the
expressions to stay in grade order.

## 2. Joint control of the grade range

Here is a proof that avoids a maximum over $L^2$ unrelated
binomial estimates, which would lose a logarithm. Enlarge the birth
interval to $[0,H)$ with $L^2\le H<2L^2$, where $H$ is obtained
by doubling $h_0=\lceil C_1 L\rceil$ an integral number of times.
For large $L$ this is possible. Consider its dyadic subdivisions down
to length $h_0$. For a node $I=[a,a+h)$ let its family consist of
the base and just the births in $I$. Its two observation dates are
$a+2h$ and $a+3h$. Let $R_I$ be the maximum absolute grade difference
from the base over its family at these two dates, and $K_I$ its
number of distinct expressions at the second date.

For each fixed moment $q\ge1$ needed below, put
$$
            B_*=\max_h L^{-1}\left\|\max_{|I|=h}R_I\right\|_q .
$$
It is finite by the deterministic horizon bound. Applying (2)
between observation dates, bounding the spread by twice the
radius, and paying for exceptional residuals by the total number
of births gives
$$
                \mathbb E K_I\ll (1+B_*) L/\sqrt h .             \tag{3}
$$
Here $h\le H<2L^2$ absorbs the constant 1.
For the leaves $R_I\le 3h_0$. To bound a parent of length $2h$,
observe that both children's second dates are at or before the
parent's first date. The grade difference of any arm at either
parent date is bounded by the corresponding child radius plus
the absolute difference of its new centered increments and those
of the base, over at most $6h$ steps. It suffices to test only
the surviving child representatives at their second dates.
Given the information at that date each representative and the
base have marginally fresh binomial increments. A union bound
and (3) give for the maximum $Y_h$ of these extra differences
over all such children and both parent dates
$$
       \Pr(Y_h>u\sqrt h)
         \le \min\{1,C(1+B_*)(H/h)^{3/2} e^{-c' u^2}\}.
$$
No independence across the nodes has been used.

Thus, by integrating and summing the successive radii bounds,
$$
 B_* \le C_q+\frac{C_q}{L}\sum_{h<H}
      \sqrt h\,\big(1+\sqrt{\log(1+B_*)}+\sqrt{\log(H/h)}\big)
       \le C'_q(1+\sqrt{\log(1+B_*)}).
$$
Only the dyadic lengths are summed. It follows that $B_*=O_q(1)$.
At date $3H$ the radius of the full family divided by $L$ has
bounded $q$-moment and its expected count is bounded by (3).

## 3. Enough moments of the number of survivors

At dates $3H,4H,\ldots,16H$ let $K,R$ denote the count and radius
for the full family. The normalized radius $R/L$ has bounded
moments at all of them. From $3H$ onwards the count never increases.
For each later date take binomial tails for the representatives
at $3H$, summing over their bounded expected count as above.
It suffices to use radius moments through order 32.
From any such date to the next, for $1\le a\le6$, monotonicity and
(2) give
$$
      \mathbb E K_{\rm next}^{a}
        \ll \mathbb E[K^{a-1}(1+R/L)] + O(e^{-L}).
$$
In this estimate take the residual threshold of §1 so the sixth
power of the deterministic count is paid for on the exceptional
event. For $a\ge 3/2$ Hölder bounds the right side by a constant
if $\mathbb E K^{a-1/2}$ is bounded, using a radius moment of order
$2a-1$. Starting from the first moment at $3H$, this gives a bounded
sixth moment by $13H$ and hence at $16H$.

## 4. Completion

At $m=16H$ sum [Triple (1)](Triple.md) conditionally over triples
of the remaining representatives, centering at the base grade then
observed. The expected sum of the weights $V$ is bounded by
Cauchy–Schwarz using the sixth count moment and the sixteenth
normalized radius moment. A large residual at that date has
exponentially small probability. Any three distinct terminal
expressions come from three distinct representatives that did not
join. With $C_*$ large enough, (1) follows. In particular no
assumption about refreshed randomness for two attempts on the
same path was needed.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
