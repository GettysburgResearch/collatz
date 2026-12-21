# A logarithmic gap for counts with few repetitions

**PROPOSED.** For $T(2a)=a$, $T(2a+1)=3a+2$ write $Q_t(x)$ for the number of odd departures through the first t steps. Use the octave $X$ uniform on $[2^n,2^{n+1})$ and
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 k=\lfloor n/\mu\rfloor,\quad D_n=2Q_k(X)-k,\quad
 \rho=1/\gamma,\quad h=h_2(\rho)=0.9499555\ldots ,
$$
where $h_2$ is binary entropy. Write $R_k$ for the maximum number of occurrences of any one state among $X,TX,\ldots,T^k X$, **including** the endpoint. The estimates through §2 use [Local](LOCAL.md) with its one-block input. They do not use asymptotic independence of marks or estimates on individual basins.

## 1. Only a small fraction can be near zero before repetition

For some absolute $A>0$, all $d\ge0$ and integers $r\ge1$,
$$
  \boxed{\displaystyle
  \Pr\{D_n\le d,\ R_k\le r\}
       \ \ll\ \frac{r\,2^{Ar}\,3^{hd/2}}{\sqrt{n(1+d)}} .}         \tag{1}
$$
In particular from a single count in the critical octave, a result at most zero entails more than $c\log n$ copies of a state, except on an $O(n^{-1/4})$ fraction of **all** launches, for a sufficiently small absolute $c>0$. The exceptional set estimate is one-sided. No assertion of a hit at 1 is involved.

For unrepeated paths the estimate tends to zero even at
$$
  d_n=\frac{\log_2 n+\log_2\log_2 n}{\gamma h}-u_n,\qquad
  u_n\to\infty,\quad d_n\ge0 .                                    \tag{2}
$$
It suffices to replace $u_n$ by $\min(u_n,\sqrt{\log_2 n})$. This includes escapes with arbitrarily slow growth. With the additional visit bound in [Conditional XOR](../growth/XOR.md), replace $h$ by $.93647$ on the right of (1) **and omit** the factor $\sqrt{1+d}$ in the denominator. This gives the alternative threshold $(\log_2 n)/(.93647\gamma)-u_n$. That improvement uses an ineffective arithmetic input.

## 2. Proof

Here is a stand-alone elementary visit estimate. On any finite segment of distinct positive states the number of visits at or below $Y\ge1$ is
$$
                   O\left(Y^h/\sqrt{1+\log Y}\right).             \tag{3}
$$
For $Y=2^m$ leave off the last m positions. From each other visit run exactly m steps. At most $O(2^{hm}/\sqrt{1+m})$ of the initial values have $q=Q_m>\rho m-2$, since the positive integers through $2^m$ realize each word once, and Stirling's estimate for the first binomial term and the decreasing geometric ratios give the bound. For the rest, the endpoint is at most
$$
              3^q+(3/2)^q-1\le 2\cdot 3^q\le 2^m/2 .
$$
The additive part is bounded by summing the q odd additions placed as late as possible. The destinations are distinct because the displacement in time is the **same** for every selected visit. Thus the count up to $2^m$ is bounded by the count up to $2^{m-1}$ on the very same segment plus the displayed binomial cost and m. Summing the geometric estimate and rounding up proves (3).

Consequently the sum of reciprocal states on such a segment is absolutely bounded, by summing dyadic shells in (3). On a segment with multiplicities at most r, the same two estimates hold with an extra factor r. Indeed split at the first repeated state and use successive periods, including any incomplete final period. The first distinct piece includes one full period if a repetition occurs, so at most r distinct pieces are needed. For some absolute B the affine correction is therefore bounded by
$$
      \log_2\frac{2^k T^k X}{3^{Q_k(X)} X}
       =\sum_{i<k}\log_2\left(1+\frac{T^i X\bmod2}{3T^i X}\right)
       \le Br .
$$
As $n-\mu k<\mu$, on the event in (1) the endpoint satisfies
$$
             T^k X\le Y=2^{2+Br}3^{d/2}.                         \tag{4}
$$
Use the nonnegative observation $F_j(x)$ that the first $j+1$ states have maximum multiplicity at most r and $T^j x\le Y$. Deleting the first state preserves an accepted observation at the shifted date. For fixed x the allowed prefixes are truncated by the first excess multiplicity. Thus the sum over j is at most $O(rY^h/\sqrt{1+\log Y})$ by (3), using finite truncations if necessary. Apply Local (3). Its additive $\log(2Y)$ term is absorbed by the same budget, giving (1) after enlarging A. The version using XOR follows the same way.

## 3. A sign test for escape

For this section additionally assume [Renewal](../flip_audit/RENEWAL.md) and the one-arm argument of [Window §§2–3](../flip_audit/WINDOW.md). Write $p_{\rm esc}$ for the density of escaping inputs. For **any** $a_n\ge0$ with $a_n=o(\sqrt n)$ and $d_n$ as in (2),
$$
 \begin{aligned}
       \Pr(D_n<-a_n)&\longrightarrow (1-p_{\rm esc})/2,\\
       \Pr(-a_n\le D_n\le d_n)&\longrightarrow 0,\\
       \Pr(D_n>d_n)&\longrightarrow (1+p_{\rm esc})/2 .           \tag{5}
 \end{aligned}
$$
Thus the strict sign alone works, with ties of vanishing mass even if some hypothetical escapes have zero exponential speed. The band estimate for escaping paths is quantitative by (1). The cyclic part of (5) has no uniform rate here.

To see this, restrict to any one fixed cyclic component. By [Shortfall §2](../response/SPECTRUM.md) and the same calculation *without taking a positive part*, conditionally $D_n/\sqrt k$ tends in law to $Z$ when $Z\ge0$ and $c_C Z$ when $Z<0$, with $Z$ standard normal and $c_C=(1-\gamma q/P)/\mu>0$ for its count q and period P. There is no atom at zero and the sign is balanced. The natural component weights sum to one by the finite-floor truncation of Shortfall §2. Sum first over finitely many cyclic components and then let their omitted mass tend to zero. On every escaping component $R_k=1$ so (1) bounds the entire exceptional fraction at once. This proves (5).

This observation separates two mathematical tasks. Getting the positive-sign frequency down to $1/2+o(1)$ on a subsequence would exclude escape. That frequency would still be $1/2$ in the presence of other cycles alone. Their effect is visible in the magnitude on the negative half as in Shortfall. [Signed law](LAW.md) treats the shape on the other half and what would follow from mere convergence.
