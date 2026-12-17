# A uniform bound over every entering frequency

**PROPOSED written theorem.** This uses the same dependencies
as [Pressure](PRESSURE.md). Under its hypotheses take any initial
$x_0=x\in\mathbb R/\mathbb Z$, allowing **all** lifts, including
$l_0=0$. The integer labels $l_i$ are taken with the specified
half-open representatives. For some fixed $c>0$ we have
$$
   \boxed{\displaystyle
     \sup_{x,\ n\ge1}\ \mathbb E_{\pi^n}
          \sum_{\rm lifts} e^{cJ}\prod_{i<n}w_{t_i}(z_i)
                           <\infty ,\qquad
                    J=\#\{i<n:l_i\ne0\}.}                        \tag{1}
$$
The uniformity concerns a single incoming frequency chosen
before exposing the clocks. In particular, different incoming
frequencies depending on the entire clock string cannot be
chosen inside this expectation.

## 1. Truncate the depth at the remaining time

Recall [Gaps](GAPS.md), using its notation including $B=\mathbb E J$
and $K$ the expected causal clock cost. Allow new paths as above,
and include an initial run of zeros among the gaps, even if
there is no jump. Write
$$
 R_i=1+\log(1/|x_i|)\in[1,\infty],\qquad
 T_i=\min(R_i,1+n-i).
$$
The following bounds replace the first two of Gaps (1), now
uniform in $n$ and $x$:
$$
 \begin{aligned}
   \mathbb E\sum_{\rm jumps} c(t_i)&\ll B+1+K,\\
   \mathbb E\sum_{\rm jumps}\log(1+T_i)&\le C_\epsilon(B+1)
                                                      +\epsilon K .
 \end{aligned}                                                     \tag{2}
$$
Indeed Gaps (4) holds for $T_i$ with $J+1$ in place of $J$,
since the truncated depth decreases by at least
$\min(1,\gamma)$ along zero steps, also when the phase is
zero. For Gaps (5) retain the true depth on the left and
use $T_i$ in the range. If the phase at a jump is zero, the
initial tiny term is simply zero in that argument. In Gaps (6)
integrate to $c T_i$ instead of $c R_i$. The integration ranges
end before $s_n$ for $c\le1/2$, since each step has duration
at least one. There is **no** overshoot cost. The same zero-gap
bound works since a zero gap beginning within an active range
has true depth bounded by (5) there. This gives
$$
     \sum_{\rm jumps}\log(1+T_i)
               \ll J+\sum_{\rm jumps}\log(1+k_i).
$$
The exact argument of Gaps (7) now yields (2), with the added
constant for the initial gap.

## 2. Long gaps viewed through a fixed cutoff

For every $H\ge2$ we claim
$$
   \mathbb E\sum_{\rm gaps}\min(\log(1+v),H)
                  \le C(B+K+1)+C_H                               \tag{3}
$$
with $C$ independent of $H$ and $C_H$ independent of $x,n$.
This suffices for jump limits. We give the changes to
[Gaps §§3–6](GAPS.md), since a true entrance depth here
may exceed every function of the horizon.

First treat gap length in steps instead of duration $v$.
For the scan beginning at depth $R$ use $D=\min(R,e^H)$.
The desired payment for a run of zeros from this entrance
is $O(1+\log D)$, by real expansion if $R<\infty$ and by
the cutoff otherwise. Discard the last $\lceil 10 e^H\rceil$
step positions and any scan with exit jump there or no
exit jump, paying at most $O_H(1)$ for the end. In detail,
stop at the first such exit or unfinished scan, paying up
to $H$ for the part leading to the exit and bounding the
sum on the remaining steps trivially. Scans beginning with
bounded $D$ take one exit and need no special test.
At the other exits with $R_t>D^\alpha$ use
$\log(1+T_t)$ as in Gaps §6, because the remaining horizon
exceeds $e^H$. Here $t$ counts steps from the scanned entrance
and the phase depths at exit use its absolute index. This
includes the case $R=\infty$, since zero steps then remain
at zero.

Otherwise $R<\infty$, $R_t\le D^\alpha$ and $u\asymp R$
in Gaps §3. Keep the centers of its (8) unchanged, with
width $O(\sqrt{R\log D})$ and reference exception
$O(D^{-2})$. Indeed use the maximal exponential-moment
inequality for the sums of $q_i-r k_i$, $r=\mathbb E_\pi q/
\mathbb E_\pi k$, up to $R/\gamma$ steps. For clarity,
for small $\tau>0$ the exponential of $\tau$ times this
sum minus $C\tau^2$ times the number of steps is a
nonnegative supermartingale. Use the first crossing of the
required threshold with $\tau$ comparable to
$\sqrt{\log D/R}$, and likewise the negative sum. This
avoids a union loss depending on $R$. A boundary at any
specified pair of cumulative counts in this window still has
probability $O(R^{-1/2})$ as in Gaps §3.

In the middle range $\lambda\log D<R_t\le D^\alpha$
replace all powers and logs of $R$ in the tests of Gaps §4
by those of $D$. The exception $k_t>C\log D$ costs
$O(D^{-c})$ by the boundary atom bound, since there are
$O(\sqrt{R\log D})$ choices of $u$ and $O(D^\alpha)$ possible
grades per $u$, and the next duration has exponential tail.
For $k_t>R_t/(2a)$ sum the geometric tail in increasing exit
depth as there. The number of $m$-ranges of length $D^{\alpha'}$
in the test (9) is $O(\sqrt{R\log D}/D^{\alpha'})$.
Multiplication by $O(R^{-1/2})$ again leaves just the desired
saving in powers of $D$. The geometric separation argument
uses a preceding run of duration $\gg R\ge c D$. The active
ranges of integration now end within $D^\delta$ units of
the exit and do not extend past the horizon. Every use of
the truncated exit test concerns only those ranges.
Thus the middle-exit payments are $O(B+1+K)$ by (2) and
Gaps (3).

For near exits use $P=\lceil\log D\rceil$ steps and the
threshold $\lambda\log D$. The arc in Gaps §5 has length
$O(D^{-\gamma+\lambda})$. There are
$O(\sqrt{R\log D}/D^\chi)$ subintervals for the $u$-test
of length $D^\chi$. Use the same atom bound and at most
$O(1+\log D)$ grades for each $u$. The reference probability
bound is again $O(D^{-c})$ after choosing $\epsilon$ small.
Pay the skipped steps by the sum of durations at jumps
or by Gaps (3) on this exception. All observations are
available before the horizon by the cutoff on exit positions.
Summing as in Gaps §6 proves (3) for step counts. Its last
duration argument costs $O(B+1+K)$ for the excess, so the
same holds for (3) as stated.

## 3. Entropy and the conclusion

Consider any sequence with $B\to\infty$ and $K=O(B)$.
By (3) the durations $v$ of the zero gaps are tight in
the jump average. Indeed use cutoff $H$ to bound the
upper limiting mean number with $\log(1+v)>H$, divided by
$B$, by $O(1/H)$. Every jump limit has finite log moment
by keeping $H$ fixed before taking the limit, then increasing
$H$. The proof at the end of Gaps §2 gives
$$
    \lim_{A\to\infty}\limsup\frac1B
       \mathbb E\sum_{i:\,l_i\ne0,\ T_i>A}\log(1+T_i)=0 .
$$
Here only tightness is needed for the zero-gap terms
$\min(1,v/A)$, and there is no overshoot.

Use the functional $\mathcal V$ of [Pressure §2](PRESSURE.md)
with this arbitrary fixed initial phase, the same for all
paths at any one horizon. The comparison code there now uses
$T_i$ and gives
$$
              \mathcal V\le C(B+1)-c_0 K
$$
by (2) and the truncated form of Gaps (7). We claim that for
some $c_1>0$ one has $\mathcal V\le-c_1B$ for all sufficiently
large $B$. If this fails take laws with $B\to\infty$ and
$\mathcal V\ge-o(B)$, so $K=O(B)$.

Apply Pressure §§3–5. The item limits are tight by (2)–(3)
and have the required moment bounds. The initial run before
the first jump contributes no item. Before that jump define
age as one plus the date. On bounded ages this adds only a
bounded number of positions at each horizon. For (7) there,
use $T_i$ in place of $R_i$, with the uniform integrability
just proved. The large-age jump count uses (3) for each fixed
age cutoff, then lets that cutoff increase, charging the first
jump separately. These facts give exactly Pressure (6).
The finite and infinite component contradictions there do
not use any starting phase condition. This proves the claim.

It follows that $\mathcal V+c_1 B/2$ is bounded above
uniformly, using the earlier bound for bounded $B$. Its
supremum over the finitely supported laws is the log of
the expression in (1) before the supremum in $x,n$, with
$c=c_1/2$, by the same Gibbs identity as in Pressure. This
establishes (1).
