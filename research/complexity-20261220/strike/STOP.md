# Coupling the whole incoming word to a first passage

**PROPOSED.** For y under either conditional experiment of [Clock](CLOCK.md), sample a word W as there. The **entire** inverse path can be coupled with a simple stopped random walk up to changes in a tight number of final letters. The proof uses [Green](GREEN.md), [Ordinary](ORDINARY.md), [Clock §5](CLOCK.md) and the first-gap estimate of [Lift](LIFT.md).

Draw fresh independent gaps $g_i$ of law $3/4^g$. Write
$$
   S_i=\sum_{j=1}^i\log(9/4^{g_j}),\qquad
   \tau(s)=\min\{i\ge0:S_i\ge s\},\qquad t=\log u .
$$
There are couplings of W with this infinite iid sequence for which the word $(g_1,\ldots,g_{\tau(t)})$ and W agree up to deleting $O_{\Pr}(1)$ letters from the end of **each**. Here W is read backward, so these are the letters near the source. The notation means tightness in the limit $u\to\infty$. The infinite iid sequence need not be independent of y. In the ordinary case if x is the sampled source, both
$$
                         \frac{x\sqrt u}{y},\qquad
                         \frac{y}{x\sqrt u}                       \tag{1}
$$
are tight. These claims hold up to $u=Y^{1/25}$.

## 1. The stopping line

Work first on ternary Haar probability P. Fix a large real h and let $t>h$. Use the prefix-free list of words w which first cross $t-h$. Put $N=|w|$, $s_w=t-\log r_w$ with $r_w=e^{S_N}$. By positive drift the list has total probability one under the iid word weights $p_w$. The upward step is bounded by $a_0=\log(9/4)$, so
$$
                           h-a_0\le s_w\le h .
$$
Let $X_w$ be the total contribution of the w branch, including w. As in Clock, for each fixed $z\ge1$ we have
$$
                 u P(X_w>zu)=\frac{p_w}{mz}(1+o_h(1)),            \tag{2}
$$
uniformly over the list and $t>h$, where $o_h(1)\to0$ as h tends to infinity. Under this event, y is distributed as $F_w(y')$ with suffix $y'$ having Haar law conditioned on $G(y')>ze^{s_w}$. We must make these events disjoint with small loss, though their depths vary.

Use the following deterministic decoder, stopping at the same threshold. With a decoded prefix of length i undo the prefix maps on the trits, let $\Delta=t-S_i$, and use
$$
                      n_i=\lfloor\Delta/10\rfloor
$$
trits of the current address to predict the next gap by the maximum posterior rule for $\sigma$. On inconsistency or nontermination declare failure. We show that, in the experiment drawing w from its iid stopped law and then the suffix as in (2), the probability of any error is $O(e^{-ch})$.

For a suffix event A using at most $h/10$ trits we have
$$
           P(A\mid G>ze^{s_w})\le C\sqrt{\sigma(A)}              \tag{3}
$$
for all large h. Indeed the proof of [Green (7)](GREEN.md) gives the bound $C\sigma(A)\log(2/\sigma(A))$ directly after division by the tail, since the earlier depths cost at most $\sum_{i<h/10}3^i=o(e^{s_w})$ (a constant factor for rounding is harmless). When testing the next letter at any **true** prefix $i<N$, at most $h/10$ trits of the suffix are needed. The intervening letters supply $N-i$ trits and $N-i\ge(\Delta-h)/a_0$.

Given the first i letters and $i<N$, first consider an ordinary iid continuation, including a fresh infinite iid tail after the stopping line. The next prediction fails with probability $O(e^{-c_0 n_i})$ by Lift. Now replace the tail after the line by the conditioned Haar suffix above. Conditional on each possible completion up to the line, (3) applies to the error event, including when no suffix trits are needed. Jensen's inequality over these completions bounds the error by $C e^{-c_0 n_i/2}$. The probability of a first error is bounded by summing the resulting estimates at true prefixes. The expected number of visits of $S_i$ to any unit interval is uniformly bounded. After first arrival the probability of returning j steps later is at most $\Pr(S_j\le1)$, exponentially small in j by [Green (3)](GREEN.md). Sum the exponential error over the unit intervals $\Delta\ge h$ to get the assertion.

Intersect (2) with correct decoding. The events are disjoint and the summed loss after multiplying by u is $O(e^{-ch})$ for each fixed z. As $t\to\infty$ then $h\to\infty$, their mass accounts for the full tail $1/(mz)$. Applying the finite threshold grid argument of [Clock §4](CLOCK.md) yields $X_w/G\to1$ in probability on the selected branch in these successive limits. In particular there is a coupling of the sampled W and an iid stopped w in which W extends w with probability arbitrarily close to one for h sufficiently large and then all large t. Indeed the law of the decoded w on the selected events differs from the stopped law by $o_h(1)+o_t(1)$ in total variation by (2), and the conditional path sampler chooses that branch with probability $X_w/G$.

## 2. The terminal cost and the coupling quantifiers

For each **fixed** h, on the matched event the leftover sampled word is tight on the countable space of finite words. To see this, drop the decoder restriction for an upper bound. The suffix measure for each w on $\{X_w>u\}$ has density at most $1/P(G>e^h)$ relative to Haar. Given that the sampled W begins with w, the rest is exactly the G sampler at the suffix. The unconditional Haar sampler is a probability on finite words by Green (3). These bounds are summable with the factors in (2). Extend the independent sequence past N with fresh gaps. Its additional length to reach t and the additional letters are tight for fixed h, by comparison with passage to h for a fresh walk.

For clarity about tightness under a **single** choice of couplings, the following simultaneous construction avoids choosing a new coupling for every tolerance. Use all positive integer levels h with $h<t$. Map any finite word to its prefix through its first crossing of $t-h$, with a cemetery symbol for a missing crossing. These partitions are nested in h. Match the law of W with the law of the iid word stopped at t, maximally at **every** partition. For a finite list of nested countable partitions this is possible by matching inside the finest cells up to the minimum of their two masses, then using the residuals inside each successively coarser cell. Within every cell previously matched masses are equal on both sides, so the total matched there is exactly the minimum. In particular the mismatch probability at each fixed h is its total variation distance, bounded by §1. Complete the iid sequence beyond t independently.

The tail estimate for the letters of W after crossing $t-h$ only concerns its marginal. For each tolerance choose h making the loss in §1 small, then bound those letters outside a finite set as just proved. Do the same for the iid word. On the simultaneous coupling these two bounds and the common crossing prefix prove the claim. The transfer to ordinary endpoints uses the marginal TV comparison of W with the conditional Haar sampler in Clock §5, so the coupling conclusion is unchanged.

## 3. Real size of the ancestor

The argument also gives $\log r_W-t=O_{\Pr}(1)$, since the matched prefix overshoots by a bounded amount and the remaining letters lie in a finite set with arbitrarily high probability. In the notation of Green §3 the real offset at the iid stopping line is
$$
               D_N=\tfrac13\sum_{i=1}^N e^{(S_i-S_N)/2}.
$$
Its expectation is bounded uniformly by the unit-interval occupation bound, summing backward from $t-h$ and including the last term. Adding a tight finite list of remaining letters preserves tightness of this offset since $D_{i+1}=(2^{g_{i+1}}D_i+1)/3$. Transfer to the ordinary W law as above. Exactly $x=y/\sqrt{r_W}-D_W$ and $y/\sqrt u\to\infty$ in the indicated range. This proves (1).

The origins sampled here still go to infinity in probability. This is a concrete reason the conditional law does not by itself exclude the influence of any particular bounded launch on a sparse sequence of endpoints.
