# A reversal experiment on the Catalan path itself

**PROPOSED, SOURCE-QUALIFIED.** Use [Law](LAW.md), [Meander](MEANDER.md) and [Grid](GRID.md), hence the arithmetic inputs there. On the Dyck portion of a Catalan word the usual reversal interchanges opening and closing parentheses. The uniform law is exactly invariant. The question here is about the **reciprocal weight** of the same words.

Take $t=2n+1$, first centered height one at t, and $D_i=1-b_i$. Write $Z_t=P_t(1)\log 2$ as in [Cutoff](CUTOFF.md). Put
$$
           V_t(i)=\frac1{Z_t}\sum_w\frac{1_{\{D_i\le\sqrt t/2\}}}{x(w)}.
$$
For $i=\lfloor 2n/4\rfloor$ and $i'=2n-i$ we obtain
$$
           \boxed{\displaystyle
                  V_t(i)-V_t(i')\longrightarrow
                             2\mu(1-p)\,c_0,\qquad c_0>0.}        \tag{1}
$$
In fact the same difference with $1/(2^t-x(w))$ in the sum tends to $2\mu c_0$ without a conjecture. Consequently equality of the two quarter-height probabilities up to $o(1)$ along one subsequence under reciprocal sampling of positive representatives would imply Collatz. The unweighted equality holds at **every** n and proves no such thing.

## 1. Two limiting densities

Fix $0<r<1$ and $i/t\to r$. On positive u put
$$
 \begin{split}
    f_r(u)&=\sqrt{2/\pi}\frac{u^2}{[r(1-r)]^{3/2}}
                   \exp(-u^2/[2r(1-r)]),\\
    g_r(u)&=\frac{u}{r^{3/2}}\exp(-u^2/(2r))G(u/\sqrt{1-r}).
 \end{split}
$$
Here $G(v)=2\Phi(v)-1$. Both are probability densities, the second by integration by parts. For either sign of Law the measure placing mass $1/(Z_t x_\pm(w))$ at $D_i/\sqrt t$ converges weakly to
$$
                   (1-\mu) f_r(u)\,du +2\mu d_\pm g_r(u)\,du.    \tag{2}
$$
These are the usual one-time densities of the Brownian excursion and meander. We derive them from the reflection formula below. No path invariance principle is used.

### Inserting a marked date into the grid

One can require i as a grid endpoint in both applications of Grid, by partitioning on either side. Both lengths are comparable to t. For an incoming row of length $J=t-O_A(\sqrt t)$ use its own grid up to $J-\lceil J^{.08}\rceil$, keeping the original i. The stopping dates, the first hidden gap, and the second gap used for the subtraction in Meander §5 are all $o(t)$. The error for that subtraction still holds after adding any indicator to the test, as the estimate there was an upper bound. In bounding from above and below by shifted barriers, $D_i/\sqrt t$ in the shifted walk differs from the tested quantity by at most $2g/\sqrt t=o(1)$. Work on compact subintervals of $(0,\infty)$ and enlarge or shrink by this amount. The formulas below have continuous densities there. Convergence of total masses from Law and normalization of those densities then remove the truncation, including any possible mass near zero.

### The long-interval contribution

With first passage at the very end, the fair kernel through an intermediate distance d is
$$
        P_i(1,d)\,\frac{d}{t-i}p_{t-i}(d)
$$
in the displacement notation of Meander. We justify that this is also the leading formula for the grid calculation summed over any compact scaled d interval. The first kernel after the hidden gap has length $i-U$ and starts at the shifted positive distance a of Meander §3. On $d\asymp\sqrt t$, Meander (7) changes this factor from $P_i(1,d)$ by a multiplier $a(1+o(1))$, uniformly for $a\ge1$, since $a=O(t^{.03})$ and $U=O(t^{.03})$. The expected multiplier is one up to the errors in Meander (10) and the grid shifts. On the last segment use the argument of Meander §4 with initial distance d and length $t-i$ to recover the second factor uniformly. Indeed distance d changes by $o(\sqrt t)$, and the sum of the shifted end distances times the last-hit weights is still $1/2+o(1)$. These errors vanish after taking the initial threshold parameter to infinity.

Divide the fair product by $p_t(1)/t$, use (7) of Meander and Stirling, and sum d at spacing two on the allowed parity. This gives $f_r$. As in Law §2 partial summation on the large octaves yields its multiplier $1-\mu$. The negligible range of octaves there remains negligible.

### The contribution from a terminal

Take a fixed failed terminal y and the levels $\epsilon\sqrt t\le k\le A\sqrt t$ of Law §3. At $J=t-s_k(y)$ the fair kernel through d is now
$$
                            P_i(1,d)P_{J-i}(d,k).
$$
It is multiplied by $H(y)$ in the harmonic sum. The first segment uses the very same shifted-distance argument. On the second segment both distances are on compact positive square-root scales. Changing its length by $O_A(\sqrt t)$ and the ending distance by $O(t^{.08})$ preserves the leading Gaussian difference of Meander (7), on the correct parity. Summing over final K-step grades uses Grid (4). The hidden-hit error summed over d is bounded by the full error per k from Meander §5. The resulting errors after summing over k are $o(1/\sqrt t)$, first taking the limit at fixed cutoffs and sending the stopping threshold to infinity. Law §3 handles all tails.

The subtle factor here is that k ranges over **every** positive integer while d has spacing two. Thus after the Gaussian replacement summing the second kernel over k gives $2G(u/\sqrt{1-r})$ at $d/\sqrt t\to u$. Summing the first factor over d, and normalizing by the total $2P_t(1)$ of the integrated leading kernel, gives $g_r$. Summation of $H(y)$ over terminals gives $c d_\pm$ as before. This proves (2).

## 2. Reversal

The excursion density satisfies $f_r=f_{1-r}$. In contrast, on $0<u\le1/2$,
$$
       \frac{g_{1/4}(u)}{g_{3/4}(u)}
        =3^{3/2} e^{-4u^2/3}
                    \frac{G(2u/\sqrt3)}{G(2u)}
                        \ge 3e^{-1/3}>1,
$$
using concavity of G on the positive half-line and $G(0)=0$. Hence
$$
                      c_0=\int_0^{1/2}(g_{1/4}(u)-g_{3/4}(u))\,du>0.
$$
This proves (1). For clarity, let $w^*$ reverse and complement the first $2n$ letters and retain the final one. Then $D_i(w^*)=D_{2n-i}(w)$. The difference in (1) is exactly
$$
  \frac1{Z_t}\sum_{w:\ D_i\le\sqrt t/2<D_{i'}}
                  \left(\frac1{x(w)}-\frac1{x(w^*)}\right).
$$
No positivity on individual pairs was used. This filter is on two counts of the **same** word, with no decision required on its least ancestor or its eventual destination.
