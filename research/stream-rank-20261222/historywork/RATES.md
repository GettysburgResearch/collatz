# A sharper bound on discarding more than two outcomes

**PROPOSED, optional strengthening of [PROBES](PROBES.md).** No change to the compiler is needed. Use the same shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, with counts incremented at odd departures. The two improvements are a logarithmic estimate for remaining visits to count ties and an intermediate stopping time defined by the observed range. The final observation time is deterministic.

## 1. Claim

At time zero take any list of $m=O(n^{13})$ records of the type in PROBES §2, with counts $a_i(0)\in[0,256n]$ and $|d_i(0)|\le n^{12}$. Use the common fresh fair digits and update rule (2) there. In particular all conditional pair displacements after matching exponents are integers. This includes the whole enlarged list after any fixed prefix, with signed corrections allowed. Let $R_t$ be the range of counts at time $t$, and $J_t$ the event that more than two distinct records remain. For $n\ge2$, $K\ge n^4$ and $\lambda=\log(K+n)$,
$$
 \Pr(J_K)\ll \frac{n^{41}\lambda^{7/2}}{K},\qquad
 \mathbb E[R_K\mathbf1_{J_K}]\ll \frac{n^{41}\lambda^4}{\sqrt K}. \tag{1}
$$
The constants are absolute for a fixed size bound on $m$. Thus $K=n^{96}$ alone suffices in place of the two continuation lengths in PROBES. The proof concerns the fair continuation, with no conditioning on the quality of the initial prefix. It gives no estimate for any particular prescribed continuation.

## 2. A logarithmic cost for unresolved ties

For two records let $A$ be the time to merger, $g$ their initial count gap, and $h=\sqrt{|d_1|+|d_2|}$ at the starting date. The conditional estimates of PROBES §3 can be sharpened to
$$
 \Pr(A>N)\ll\frac{1+g+\log(1+h)}{\sqrt N},
 \qquad
 \mathbb E\,\#\{\text{future unresolved ties, including the starting date}\}
       \ll 1+\log(1+h). \tag{2}
$$
Indeed at successive count ties use the nonnegative displacement $D$. The drift bound there is $\mathbb E[\sqrt{D'}\mid D,\text{past}]\le\chi\sqrt D+C$, $\chi<1$. Jensen gives
$$
 \mathbb E[\log(1+\sqrt{D'})\mid\text{past}]
      \le \log(1+\chi\sqrt D+C).
$$
Outside a fixed interval this is smaller than $\log(1+\sqrt D)$ by a positive constant. Stopped summation gives logarithmic expected transitions to the interval. The same finite trials as in PROBES §3 give bounded expected remaining transitions from the interval. At the initial tie use PROBES (8) and Jensen to bound the expected logarithm by $O(1+\log(1+h))$. This proves the second estimate. Add the initial truncated waiting time $O(g\sqrt N)$ and charge $O(\sqrt N)$ conditional expected truncated duration per subsequent tie transition. Dividing by $N$ proves the first estimate.

For a fixed initial pair and $1\le t\le K$, write $p=\Pr(A>t)\ll n/\sqrt t$. At time $t$ put $h_t=\sqrt{|d_1(t)|+|d_2(t)|}$. The one-step square-root contraction implies $\mathbb E h_t\ll n^6$ at each deterministic date. Thus the expected number of unresolved ties from $t$ onwards is
$$
 \ll \mathbb E[\mathbf1_{\{A>t\}}(1+\log(1+h_t))]
 \le p\big(1+\log(1+C n^6/p)\big)\ll n\lambda/\sqrt t. \tag{3}
$$
Use conditional Jensen, with the expression zero at $p=0$. The middle expression increases with $p>0$, so one may substitute the upper bound even when it exceeds one.

## 3. Stopped gap estimates

For any stopping time $\tau\le K$, any fixed triple of initial indices, and its sorted counts $A_t\le B_t\le C_t$, set $P_t=(B_t-A_t)(C_t-B_t)$. Then
$$ \mathbb E P_\tau\ll n^2\lambda^{5/2}. \tag{4} $$
Use the conditional drift proof of PROBES (10), multiplying each increment by the past-measurable indicator $\mathbf1_{\{\tau>t\}}$. Drop that indicator in the upper bound on the cost of ties. With exceptional probability $O((K+n)^{-10})$ the marginal Hoeffding estimates give $C_t-A_t\ll n+\sqrt{t\lambda}$ simultaneously up to $K$. Charge the exception by the deterministic bound $K(256n+K+1)$ in the sum of costs. For a dyadic block $u\le t<2u$, $u\ge1$, the remaining upper bound by (3) is
$$ O\left((n+\sqrt{u\lambda})\,n\lambda/\sqrt u\right). $$
Sum over $O(\lambda)$ blocks and include the initial product and the time-zero term. This proves (4).

A second stopped estimate uses the absolute gap $G_t$ of a fixed pair. Its drift is zero when positive, because signed gap increments have mean zero and cannot cross zero in one step. When zero its drift is at most one per unresolved tie and zero after merger. Equation (2) therefore gives $\mathbb E G_\tau\le G_0+O(1+\log n)$. Order the initial indices once by initial count. At any date the sum of the absolute gaps along this fixed chain dominates the current range, regardless of later reordering. The initial chain sum is at most $256n$. Consequently
$$ \mathbb E R_\tau\ll n^{13}\lambda. \tag{5} $$

## 4. Look for a large range before the midpoint

Set $r=\lceil\sqrt K/\lambda\rceil$ and $T_0=\lfloor K/2\rfloor$. Stop at the first date with $R_t\ge r$ or at $T_0$, whichever is earlier. Write $E$ for the event of reaching the threshold by $T_0$, including at $T_0$. By (5),
$$ \Pr(E)\ll n^{13}\lambda/r . \tag{6} $$

At all dates through $K$, all corrections have magnitude at most $(K+n)^{120}$ except with probability $O((K+n)^{-30})$, by the square-root expectation bound $O(n^6)$ and a union bound over $m(K+1)$ observations. This polynomial cap is only for analysis.

On $E^c$ it is very unlikely that any pair survives to the midpoint. To see this, inspect deterministic intervals of length $\lceil C_1 r^2\rceil$ up to $T_0$. At the beginning of each complete interval, provided the range is below $r$ and the corrections are under the cap, any fixed pair has conditional probability at most $1/2$ of failing to merge by its end. This follows from (2) since $\lambda=o(r)$ and $C_1$ can be chosen large. For this estimate impose only conditions on the past. Iterating bounds the probability of survival **and** satisfying these starting conditions at all the checkpoints by $2^{-\Omega(\lambda^2)}$. There are $\Omega(\lambda^2)$ complete intervals for large $K$. Sum over pairs and add the cap exception. This gives
$$ \Pr(J_K\cap E^c)\ll (K+n)^{-30} . \tag{7} $$
Here and below estimates for bounded $K$ can be included by enlarging constants because $K\ge n^4$.

## 5. Use the large range to pay for the third record

On $E$ select indices $i_-,i_+$ realizing the minimum and maximum counts at $\tau$. Assign each index $l$ to the nearer of those two in count and let $\delta_l$ be that distance. Use fixed tie-breaking. Then
$$
     r\delta_l\le R_\tau\delta_l\le 2 P_\tau(i_-,l,i_+).
$$
For the second inequality the larger of the two gaps is at least $R_\tau/2$. Bounding the random selection by summing over all fixed triples and using (4),
$$
 \mathbb E\left[\mathbf1_E\sum_l\delta_l\right]
       \ll m^3 n^2\lambda^{5/2}/r . \tag{8}
$$

At least $K/2$ fresh bits remain. If each index merges with its assigned one then $J_K$ cannot occur. On $E$ and with the cap holding at $\tau$, the conditional probability of $J_K$ is at most
$$ \frac{C_2}{\sqrt K}\left(m\lambda+\sum_l\delta_l\right) $$
by (2). The cap at the stopping date is past-measurable. Applying (6)–(8) and adding the exceptional cases gives
$$
 \Pr(J_K)\ll
 \frac{m n^{13}\lambda^2+m^3 n^2\lambda^{5/2}}{r\sqrt K}
 +(K+n)^{-30}
 \ll n^{41}\lambda^{7/2}/K .
$$
Finally $R_K\ll\sqrt{K\lambda}$ outside a set of probability $O((K+n)^{-10})$ by marginal Hoeffding and a union bound, with deterministic bound $K+256n$ otherwise. This proves the weighted estimate in (1).

Only the date used to select two comparison records was random. The actual experiment always uses exactly $K$ digits. Its untruncated final count contrast therefore has the same mean as at the start, with no selection of the output horizon.
