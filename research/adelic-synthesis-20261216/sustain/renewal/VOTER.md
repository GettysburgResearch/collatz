# The joint label law on several levels of the same octave

**PROPOSED, with inputs.** We use [Full shift](FULLSHIFT.md) and the binary clocks from [Replica law §3](../bridge/REPLICA_LAW.md). The label result uses the two-point formula [Arcsine (1), (5)](ARCSINE.md) with its fixed-density comparison. The partition result at a growing cutoff uses [Order (2)](ORDER.md) instead. Each use is subject to the stated inputs there.

[Lean Assurance Lab 355, C1356–C1357](https://rstation.ai/problems/collatz/papers/355) gives conditional coalescing clocks and a two-point label law. See also [their 372](https://rstation.ai/problems/collatz/papers/372) on the first counted merger and the product law of [paper 375, Theorem 4](https://rstation.ai/problems/collatz/papers/375) for distinct slope classes. Here all the rotations are in a **single** slope class. We identify the labels jointly at any fixed finite set of heights and positions. The remaining randomness given the terminal partition consists of one independent sample per class. The statement is for fixed finite lists. Convergence of an entire process of ordinary moving averages remains outside its scope.

## 1. Sampling rule

Let $d=2-\log_2 3$, $R\to\infty$, $N=2R/d$, $X=B2^R$, $B\ge1$. Draw x uniformly real on a fixed-factor interval $[c_1X,c_2X)$ with $0<c_1<c_2$. Write
$$
  b_l=2^{[l]_d},\qquad [l]_d=l-d\lfloor l/d\rfloor,\qquad
  q(t)=\lfloor tR/d\rfloor,\qquad
  A_R(t,w)=\left\lfloor 2^{-d q(t)} b_{\lfloor w\sqrt N\rfloor}x\right\rfloor
$$
for $0\le t<1$, $w\in\mathbb R$. A higher t means a **smaller** starting integer. For fixed t one can replace $q(t)$ by any nonnegative integer with $dq(t)/R\to t$, using the same choice at that date. The indices $l$ can be any integers with $l/\sqrt N\to w$.

Take any finite list $(t_i,w_i)$. Start a standard real Brownian motion at $w_i$ at time $t_i$ for each i. Distinct motions are independent up to contact. At contact they continue as one. A motion entering at an occupied position joins it immediately. Write $\mathcal P$ for the partition of indices by common position at time 1.

1. Take $B=1$ and a fixed label f in a finite alphabet, invariant under the shortcut above a fixed height. Assume the existence of the natural frequencies $p_c$ of its symbols c, and the cited two-point law for their indicators. Give the classes of $\mathcal P$ independent symbols with frequencies $p_c$, independently of the motions. If $C(t_i,w_i)$ are the resulting symbols, then
$$
              (f(A_R(t_i,w_i)))_i
                  \ \xrightarrow{\ \mathrm{law}\ }\ (C(t_i,w_i))_i .       \tag{1}
$$
A finite list of such labels can be combined into one vector label using its joint frequencies and the same hypotheses for the joint symbols. In the application of Full shift with a fixed cutoff $B_0>1$ use rank $R-\log_2 B_0$ there. This changes the scale by a bounded additive amount and all positive limiting time fractions remain the same.

2. Take $B\to\infty$ and let $L_B(n)$ be the first shortcut state at most B on the trajectory from n, with an additional symbol for nonarrival. The partition of the list by equal $L_B(A_R(t_i,w_i))$ converges in law to $\mathcal P$. Nonarrival of any of the finitely many arms has probability $o(1)$. This part specifies **which** arrivals coincide, with no limiting distribution claimed for the numerical value of a single arrival.

Uniform integer x also works. Rounding the original x at each level changes only boundedly many adjacent possibilities in any arm. These changes have probability $o(1)$ of changing its symbol by the last paragraph of [Full shift §2](FULLSHIFT.md), using the real uniform sampling first. For both parts, convergence of finite distributions here is equivalently convergence in total variation.

## 2. The clock with a common base

Fix $s<t<1$. Suppose all the current arms at s have indices $l_i/\sqrt N\to w_i$. Apply the joint binary-period draw of Full shift to the common base $y=2^{-d q(s)}x$, with all displacements zero and the multipliers $b_{l_i}$. Use $Q=q(t)-q(s)$ and terminal date $2Q$. The resulting indices divided by $\sqrt N$ converge jointly to the positions at t of the coalescing motions from s.

Here are details of this clock assertion. For $l=l_i$, register the grade $m_l=\lfloor l/d\rfloor$ and date $h_l=2m_l-l$. The multiplier is $3^{m_l}2^{-h_l}$. At a common date v its position is $(2P_i(v)-v)/\sqrt N$, where $P_i(v)=m_l+p_i(v-h_l)$ and $p_i$ counts odd departures. At $v_0=\lceil N^{2/3}\rceil$, the positions converge in probability to the initial $w_i$, by the marginal fair bits. With time scaled by N, on the remaining interval through $2Q$ these positions are tight, and all joint limits are continuous martingales with individual bracket rate one and cross brackets supported on equality. This is the full-period part of [Replica law §3](../bridge/REPLICA_LAW.md). Equivalently rescale that assertion from the available rank $(1-s)R+o(R)$ back to N. The discarded time is $o(N)$ dates.

The limiting motions preserve order. For unequal starting positions use their order at $v_0$. Each grade increments by zero or one, so an inversion must pass through a grade tie. At the first tie the two values have difference at most $2N^5$ off an exceptional event of probability $o(1)$ by the correction bound of [Replica law (2)](../bridge/REPLICA_LAW.md), since the common base terms cancel. Test this bound at the tie itself. The fresh-suffix estimate [Two groups (2)](../dual/TWOGROUP.md) gives counted merger in the next $\lceil N^{1/4}\rceil$ dates with conditional failure probability $o(1)$ when the test passes. Extend the full-period bits if needed. Thus any inversion is $o(1)$ in scaled position except with vanishing probability. For equal limiting starts the gap at $v_0$ is $o_{\Pr}(\sqrt N)$ in grade units. The same estimate at $v_0$ gives merger by any fixed positive fraction of N further dates, since the intercept divided by $3^{\text{grade gap}}$ is bounded by the sum of the two corrections. Hence these limiting paths agree.

An ordered martingale difference stays zero after first hitting zero, by nonnegativity and optional sampling. Until the first collision of distinct motions the bracket matrix is the identity in rate. Continuing the stopped increments by fresh independent Brownian motions identifies their law up to collision by the continuous martingale characterization. Repeating with one representative per cluster, conditionally from each collision, gives exactly the stated coalescing law. This also proves uniqueness for any fixed finite list and consistency under taking sublists.

## 3. A cut that keeps all later tests

For $s<t$ as above, a list of original arms at s can be replaced by arms at t with **independently drawn joint binary indices** from §2. Independence here is from x. The new indices need not be independent of each other. All other observations at dates $u\ge t$ can be kept, with any bounded test of all the symbols together. The total variation error is $o(1)$.

Indeed put $J=2^{dQ}$ and average the full test after translating y by a common z uniform on $[0,J]$. The overall error is $O(J/(2^{-dq(s)}X))=o(1)$ by the two ends of the interval. In each observation at date u the translation of its real argument has size at most
$$
               2^d J\, 2^{-d(q(u)-q(s))}\le 2^d .
$$
Removing this translation in those observations costs $o(1)$ by Full shift §2 on the corresponding shell, whose rank is asymptotic to $(1-u)R$. Now these observations depend only on the center. [Full shift (3)](FULLSHIFT.md) replaces the law of the s symbols over z by the law at date t with the binary indices, in integrated total variation. Thus all later tests are retained. This proof permits an additional cut with no observations at its terminal date.

Start at the earliest observation date and repeat up to any fixed $\tau<1$ strictly later than the last observation. At each date include the newly entering observations before the next cut. Conditional on the previous independent draws their indices are deterministic. Tightness of all the scaled indices follows from §2 and the binomial marginal bounds. Errors are uniform on each compact range by the sequential versions of the estimates. The final symbols are therefore evaluated on the common base at $\tau$, with a list of indices independent of x whose normalized law converges to the joint coalescing positions $Z_i(\tau)$. To justify composition explicitly, couple converging intermediate indices to converge almost surely along a subsequence, apply §2 for each resulting deterministic sequence of indices and use bounded convergence for bounded continuous terminal tests. There are only finitely many cuts.

For fixed $\tau$ it costs $o(1)$ in integrated symbol disagreement to use instead the indices $\lfloor \sqrt N Z_i(\tau)\rfloor$. Couple the normalized lists to converge almost surely, independently of x. Truncate to a compact range, use [Full shift (4)](FULLSHIFT.md) for differences at most $\delta\sqrt N$, then let $\delta$ tend to zero and remove the truncation. The residual rank is $(1-\tau)R+O(1)$ for the canonical choice of $q(\tau)$, so this step is taken at **fixed** $\tau$.

## 4. Letting the last cut approach 1

Put $Y_R(w)=f(A_R(\tau,w))$ in part 1. For any fixed bounded interval I and any symbol c,
$$
 \lim_{\tau\uparrow1}\limsup_{R\to\infty}
      \mathbb E_x\left|\int_I(\mathbf1_{\{Y_R(w)=c\}}-p_c)\,dw\right|^2=0 .   \tag{2}
$$
For fixed $\tau$, the two-point law on the base $2^{-d q(\tau)}x$ and the fixed-factor mean give the limit of the second moment as
$$
   p_c(1-p_c)\int_{I^2}
         \operatorname{erfc}\!\left(\frac{|w-v|}{2\sqrt{1-\tau}}\right)
                     \,dw\,dv .
$$
Indeed the argument is $\sqrt{d/(8r)}$ times the integer index difference at rank $r=R-d q(\tau)$, and $N=2R/d$. Dominated convergence proves (2). The same calculation works with a fixed stopping height. Only the two-point input is used in (2).

We detail the independence step because the list of Brownian positions generally has singular parts. For each possible partition $\pi$, pick one representative per class, say h in total. The subprobability law of these h positions at $\tau$ on the event of partition $\pi$ has a Lebesgue density $g_{\pi,\tau}$ on $\mathbb R^h$. In fact at any positive distance past all entrance dates, on the indicated event the representatives have been distinct throughout a final interval of positive length. Use the countable union over deterministic final intervals of length $1/j$. Up to first meeting on such an interval their increments can be continued by independent Brownian increments after the stop, with the same argument as §2. Their terminal vector on the event of no meeting is dominated by the law from independent Gaussian increments over the interval. This proves absolute continuity.

Moreover
$$
                     \|g_{\pi,\tau}-g_{\pi,1}\|_1\to0
                                    \quad(\tau\uparrow1).                  \tag{3}
$$
To see this, fix $\tau_0$ strictly after all entrances. For $\tau_0\le\tau\le1$, compare the law in question to $g_{\pi,\tau_0}$ convolved with independent centered Gaussians of variance $\tau-\tau_0$. The total variation error is at most twice the probability of any new merger on $[\tau_0,1]$. Paths already in partition $\pi$ may be continued without coalescing until the first such merger, and paths in other partitions can enter $\pi$ only by merger. For fixed $\tau_0$ the convolved densities converge in $L^1$ as $\tau\uparrow1$. The probability bound tends to zero as $\tau_0\uparrow1$ since no pair has its first meeting exactly at 1, by the ordinary Brownian hitting law after both have entered. This proves (3).

Compute the probability of any prescribed list of symbols after the replacement in §3. On the stratum $\pi$ it is zero if inconsistent within any class. Otherwise it is the integral against $g_{\pi,\tau}$ of
$$
                  \mathbb E_x\prod_{j=1}^h
                       \mathbf1_{\{Y_R(w_j)=c_j\}},
$$
with one required symbol per class. Use (3) to replace the density by $g_{\pi,1}$, then approximate that fixed density in $L^1$ by a finite linear combination of indicators of bounded rectangular boxes. On each box the integral factors **before** taking expectation over x. By (2), telescoping and Cauchy–Schwarz, it tends in the iterated limit to the volume of the box times $\prod_j p_{c_j}$. Let the approximation error tend to zero. Summing over partitions gives (1) since the left-hand distribution before cutting has no dependence on $\tau$.

For part 2, indices equal at $\tau$ give identical symbols. For any two distinct positions $w,v$ at $\tau$, [Order (2)](ORDER.md) gives limiting probability of equal symbols
$$
                \operatorname{erfc}\!\left(\frac{|w-v|}{2\sqrt{1-\tau}}\right).
$$
Integrate over the coalescing positions, restricting to distinct pairs. The result tends to zero as $\tau\uparrow1$, by continuity and the absence of first meetings exactly at 1. On paths meeting before 1 the restriction eventually gives zero. Thus no additional class identifications survive in this limit, and the partition at $\tau$ converges to $\mathcal P$. Nonarrival costs $o(1)$ per original observation by [Additive §2](ADDITIVE.md). This proves part 2.

## 5. Prescribed translations before the last levels

Here is a consequence for the affine launches $y_i(x)=a_i(x+D_i)$ of [Full shift §1](FULLSHIFT.md) satisfying all its hypotheses. Suppose $\log_2(2+\max_i|D_i|)\le bR+o(R)$ with fixed $0<b<1$. Use $J=2^{bR}$ and make the single joint binary-period draw of that result. Along any subsequence on which the terminal indices divided by $\sqrt N$ converge in law to a vector W, both conclusions of §1 apply to these launches with the following sampling rule.

* Draw W, then start the coalescing motions from $W_i$ at time b, independently of W given their initial positions.
* Use their partition at 1 for first arrivals, or give its classes independent symbols for the label law.

Indeed remove the displacements after the cut as in Full shift §6. The lower symbols are exactly the observations at date b, with independent-of-x random indices. Coupling and stability as in §3 permit the limiting W, and (1) or its partition counterpart applies conditionally for each fixed list of positions. There is no claim here that W consists of independent normal variables. Long shared parity runs can affect its law. For zero displacements §2 identifies the whole prefix as coalescing as well.

These distribution laws hold for labels with a finite stopping defect under the same hypotheses. In particular they do not by themselves distinguish a genuine second orbit component.
