# Paying for long gaps in the carry code

**PROPOSED written lemma, 20 December 2026.** In [Long §3](LONG.md) we charged one unit for a nonzero carry. Here we also charge the logarithm of the length of each zero run. This should close the loss in the short linear range. The two charges use different exposure orders. The proof at the critical bias does not use a nonzero log drift. The count recovery idea is related to the post-agreement test in [Flip §4](FLIP.md), but here we read a Fourier calculation **backward**.

## 1. Statement and coordinates

Use $p=\log_3 2,\ \lambda=\log_2 3$. Consider $M\le n$ independent pairs of Bernoulli-$p$ shortcut parities. Write $D_i$ for the sum on pair $i$, $0\le i<M$. Take nonnegative integer $a_i=a_0-2i$ through $i=M$ and positive integer $b_i=b_0+\sum_{t<i}D_t$. Fix $h\ne0$ with $|h|<3^{b_0}$. We may assume $M\ge1$. Define
$$
 g_i=[h2^{-a_i}]^{\rm centered}_{3^{b_i}},\quad
 \xi_i=g_i/3^{b_i},\quad
 z_i=(g_{i+1}-4g_i)/3^{b_i}\in\mathbb Z .
$$
All $g_i$ are nonzero, $|\xi_i|\le1/2$ and $|z_i|\le6$. Call a date active when $|\xi_i|>1/14$. Put
$$
 m=\sum_{i=0}^{M-1}1_{\{|\xi_i|>1/14\}},\qquad
 F=\cos(\pi/14)^{\#\{i<M:\ |\xi_i|>1/14,\ D_i=1\}}.
$$
Let $N$ count nonzero $z_i$. If a carry is nonzero at least one of its endpoint dates is active, since $(9+4)/14<1$. Thus $N\le 2m+1$ allowing for the last endpoint.

For the carry string write its $N+1$ gaps of zeros, including the prefix and suffix and allowing empty gaps, with lengths $l_0,\ldots,l_N$. All logarithms in the proof are natural except where a base is specified. Set
$$
         K=N+1+\sum_{j=0}^N\log(1+l_j).
$$
There are absolute constants $\alpha>0,\ C<\infty$ such that
$$
            \boxed{\quad \mathbf E[F e^{\alpha K}]
                                  \ \le C(n+1)^C .\quad}            \tag{1}
$$
The polynomial on the right will be harmless. It is important that the estimate is uniform in the nonzero frequency and does not use a union bound over the frequency range.

## 2. The split at a nonzero carry

Consider $l$ zero carries beginning at date $s>0$, immediately after $z_{s-1}\ne0$. They give $g_{s+j}=4^j g_s$ for $0\le j\le l$. Exactly one of the following applies.

* If $4\mid z_{s-1}$, then $|\xi_s|\ge2/9$ since $3^{D_{s-1}}\xi_s=4\xi_{s-1}+z_{s-1}$ and $|4\xi_{s-1}|\le2$. Call this type F.
* If $4\nmid z_{s-1}$, then $4\nmid g_s$ since $3^{b_{s-1}}$ is odd. Consequently
$$
                  l=\lfloor v_2(g_{s+l})/2\rfloor.                \tag{2}
$$
Call this type R. In particular the entire length to be tested can be predicted from the far end.

Write $K_F,K_R$ for the sums of $\log(1+l)$ over the corresponding gaps after a nonzero carry. They do not include the initial gap. We claim that for **each** fixed $\delta>0$ there is $\theta>0$ such that
$$
 \mathbf E\exp(\theta K_F-\delta N)
  +\mathbf E\exp(\theta K_R-\delta N)
                      \ll_\delta (n+1)^{C_\delta}.                \tag{3}
$$

## 3. Forward ballot estimate

At a type F start the classification is known from the past. If there are at least $l$ zero carries, then
$$
  2j-\lambda\sum_{i=s}^{s+j-1}D_i
            \le \log_2(1/(2|\xi_s|))\le\log_2(9/4)
                       \qquad(1\le j\le l).
$$
The walk has independent centered bounded increments of fixed positive variance. Thus conditionally on the past the tail is $O((1+l)^{-1/2})$ by the one-sided ballot bound. For instance stop the walk on first crossing this constant upper barrier or $-\sqrt l$, or at $l$. The probability of reaching the lower barrier is $O(l^{-1/2})$ by the martingale identity and bounded overshoot, and the expected stopped time is $O(\sqrt l)$ by the quadratic identity or a quadratic vanishing just beyond the two barriers. This proves the bound for the truncated run as well.

Start a trial immediately after each nonzero carry, stopping when the next nonzero carry is read or at the band end. Use reward $\log(1+l)$ on type F and zero otherwise. By the uniform tail, the conditional expectation of the exponential of $\theta$ times the reward is at most $e^\delta$ for sufficiently small $\theta>0$ (bound its excess over 1 by $O(\theta)$ for $\theta\le1/4$). Iteration with the discount $e^{-\delta}$ per trial proves the first estimate in (3). One may pad by null trials with factor one up to $M+1$ trials.

## 4. One backward trial

For now prescribe $b_M$ and generate the $D$ values in reverse by independent pairs. Compute $b_i=b_{i+1}-D_i$. Terminate if the path would go below the original $b_0$. This is an auxiliary experiment without endpoint conditioning. We will sum over choices of $b_M$ and retain only paths whose entry count is correct. The test always has both $g_t$ and the actual $b_t$ at its current date $t$.

Let $d=\lfloor v_2(g_t)/2\rfloor$. For a sufficiently large absolute integer $d_0$, consider $d\ge d_0$ and
$$
       H=\lfloor(\log_2 d)/8\rfloor,\qquad d+H\le t .
$$
A marked trial requires the first $d$ reverse transitions to have zero carries, and the next $H$ transitions to be available. Call the mark sparse when at most $H/8$ of those last $H$ carries are nonzero. Conditional on everything observed before this trial, we have
$$
 \Pr(\text{mark occurs and is sparse})\le d^{-\gamma}              \tag{4}
$$
for some absolute $\gamma>0$ and large $d_0$. We bound the joint event, without first imposing the long zero run.

Indeed put $s=t-d,\ G=g_t/4^d,\ e=v_2(G)\in\{0,1\}$. On a mark $g_s=G$. Write $Q$ for the sum of the $d$ new pair totals and expose also the further $H$ pair totals, independent of $Q$. For any proposed list of the last $H$ carries, iterating $g_{i+1}=4g_i+3^{b_i}z_i$ gives
$$
  G\equiv 3^{b_t-Q}
       \sum_{i=s-H}^{s-1}4^{s-1-i}3^{-\sum_{j=i}^{s-1}D_j}z_i
                                                       \pmod {4^H}.
$$
Negative powers of three use the binary unit inverse. Multiplying by $3^Q$ and dividing by $2^e$ in any soluble case fixes $3^Q\bmod 2^{2H-e}$. By $v_2(3^{2^j}-1)=j+2$ for $j\ge1$, this specifies $Q$ modulo $2^{2H-e-2}$. The binomial law $\operatorname{Bin}(2d,p)$ assigns any such residue class probability $O(2^{-2H}+d^{-1/2})$. For a unimodal mass function each progression of step $L$ costs at most $1/L$ plus twice its maximum atom, by comparison with adjacent groups of $L$ terms on the two sides of the mode.

There are at most
$$
             2^{H(h_2(1/8)+(\log_2 12)/8)}
$$
sparse lists. The coefficient of $H$ is less than one, in particular less than two. Multiplication proves (4), with no enumeration of the $d$ unknown pairs. Underflow of the backward count can only prevent the proposed event.

## 5. The backward scan and overlaps

Here are precise rules that also account for a marked interval eating into the next zero run.

1. At the current date $t>0$, read backwards to the first nonzero carry, or to the beginning. In the former case write $l$ for the number of preceding zero **steps in this scan**, so the nonzero carry has index $t-l-1$. We always count this as one trial. If no nonzero carry is found, stop. Stop on count underflow as well.
2. If the nonzero carry is of type R, i.e. not divisible by 4, then $l=d$ by (2) even when the starting date lies inside a longer run. When $d\ge d_0$ and $d+H\le t$, consume the rest of the $H$-block of §4 (the nonzero carry is its first reverse step), and award $\log(1+d)$. Otherwise award zero. In the case $d\ge d_0,\ d+H>t$ finish the scan by consuming all the remaining $<H$ symbols as well. For type F award zero and proceed normally.
3. Start the next trial just beyond the consumed part in the reverse order. Only the first nonzero carry per trial can create a reward.

Use independent trials in the sense of fresh unexposed pairs at each stopping time. The reward of a successful sparse mark, multiplied by a small $\theta'>0$ and then exponentiated, has conditional expectation **including the factor one for no such reward** at most $1+(1+d)^{\theta'}d^{-\gamma}\le e^{\delta'}$, for arbitrary $\delta'>0$ on taking $\theta'\le\gamma/2$ and $d_0$ sufficiently large. Here a success includes the forced type R transition, a restriction of (4). With the discount $e^{-\delta'}$ per trial the expectation of the product is at most one. There are at most $N+1$ trials on each full valid path. For a nonsparse mark its $\log(1+d)$ is bounded by an absolute constant times the number of nonzero carries in its $H$-block. These blocks are disjoint.

To check the bookkeeping, let $V$ be the sum of the sparse rewards. The sum of the lengths of all fully consumed extra blocks is at most $C(V+N)$, since $H=O(\log(1+d))$. A final partially fitting block costs $O(\log(n+1))$ including its missed reward. Every complete type R zero run is partitioned into skipped fragments in those extra blocks and at most one part read normally, the latter adjacent to its defining nonzero carry. When the defining carry itself is skipped, all the zeros to its right have already been consumed in extra blocks or there were none. Indeed an ordinary scan stops on the first nonzero carry. By $\log(1+u+v)\le \log(1+u)+v$ for $u,v\ge0$, skipped fragments cost at most their combined length. The normally read parts with $d<d_0$ contribute at most $N\log(1+d_0)$. Hence
$$
            K_R\le C V+C_{d_0}N+C\log(n+1).                       \tag{5}
$$
This estimate is deterministic on complete valid paths.

Take $\delta'<\delta/2$, then $\theta$ small enough that $C\theta\le\theta'$ and $C_{d_0}\theta\le\delta/2$. The product bound and (5) prove the second estimate of (3) for the valid paths of each auxiliary experiment. Sum over at most $2M+1$ terminal counts. Each forward path occurs exactly once with its original product probability. This finishes (3).

## 6. Combining the costs

With $\beta=-\log(1-2p(1-p)\sin^2(\pi/14))>0$, predictability gives
$\mathbf E[F^2 e^{\beta m}]=1$. Indeed at an active date the next pair is mixed with probability $2p(1-p)$, independently of the past. Use
$$
 F e^{\alpha K}
   =(F^2 e^{\beta m})^{1/2}\,
      e^{\alpha K-\beta m/2}.
$$
Apply Hölder with powers $2,4,4$ to the first factor and the two gap estimates in (3). Explicitly the two quarter powers contribute $e^{\theta(K_F+K_R)/4-\delta N/2}$. Since $K\le N+1+\log(1+n)+K_F+K_R$ and $N\le2m+1$, take $\delta>0$ small compared with $\beta$, then $0<\alpha\le\theta/4$ small enough that $2\alpha+\delta<\beta/2$. All remaining terms are bounded by a polynomial. This proves (1).

Only the forward ballot step uses zero drift. The backward argument needs independence, the count atom bound and the binary order of three. A change to an arbitrary biased source may invalidate the forward step.

## 7. Lean scope

[Carry.lean](Carry.lean) verifies both start tests, the zero-run identity and its length bound, the reverse count restriction and the finite collision witness from [Relative §2](RELATIVE.md). Run **lean Carry.lean** with Lean 4.24.0 and Std. For the count restriction compare any two admissible candidates with the same $b_t$. On the preceding $H$ transitions they have the same cumulative pair sums relative to entry and the same proposed carries. The offsets at entry differ by $e=Q_1-Q_2\ge0$ on ordering them. Thus $4^H\mid(3^e-1)G$ by subtracting the recurrences, and $4\nmid G$ gives $2^{2H-3}\mid e$ as proved in **recoverCount**. This weaker common modulus for both possible valuations suffices for (4). The probability bounds, asymptotics and Subspace Theorem step are written proofs only.

[check_gaps.py](check_gaps.py) checks the finite bookkeeping. Run **python3 -B check_gaps.py**. The window cost inequality is tested on 29,791 triples of nonempty-support windows. Scanning all 177,147 length-11 strings over zero, F and R gives 56,394 marks and 1,572 type R runs split between skipped and normally scanned portions. The short scan uses enlarged extra blocks to exercise those splits. A separate seeded reverse experiment constructs 12,780 histories with a prescribed long zero run and checks 5,502 repeated lists against the count restriction. It varies the length of the preceding block freely. These are arithmetic checks, with no estimate of an asymptotic probability.
