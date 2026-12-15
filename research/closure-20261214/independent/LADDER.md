# A dichotomy at the critical incoming power

**Proposed elementary theorem.** At the meeting point of the two regimes in [INNER](../coordinator/INNER.md), an induced random ternary series decides whether the truncated Green sum has square-root size on typical units. This is a reduction to a single absolute continuity problem. We do **not** settle which alternative holds. In the vanishing alternative, smaller-order divergence also remains possible.

Use $m$ for probability Haar on $\mathbb Z_3$ and $\mathsf U$ for its units. Put $\theta=\theta_*$ and $t=t_*$ as in [EDGE](../coordinator/EDGE.md). Thus
$$
     \tfrac12<\theta<1,\qquad H_2(\theta)=\theta\log_2 3,\qquad
     3^{-t\theta}=1-\theta,\qquad 3^{t(1-\theta)}=3\theta.
$$
Define $F_e(z)=(3^e z+e)/2$ for $e\in\{0,1\}$. The critical operator on densities is
$$
   Lf(y)=(1-\theta) f(2y)
         +3\theta\mathbf1_{y\equiv2\bmod3} f((2y-1)/3),\qquad
   R_N f=\sum_{n=0}^N L^n f .
$$
In particular $R_N1$ is the truncated Green sum in EDGE with **equality** $t=t_*$.

Here is the induced series. Independently generate bits $e_i$ with odd probability $\theta$ and stop at
$$
        \sigma=\inf\{n\ge1:S_n<0\},\qquad
                       S_n=\sum_{i=1}^n(e_i-\theta).
$$
Use the random block map
$$
                         B=F_{e_\sigma}\cdots F_{e_1}
$$
with the first draw **innermost**. For iid copies $B_1,B_2,\ldots$ let $\lambda$ be the law of the limit of $B_1 B_2\cdots B_j(0)$. The order within the blocks is essential. Using the opposite order there would simply reconstruct the original Bernoulli address law.

**Result.** Exactly one of the following holds.

* The induced law $\lambda$ is singular. Then $R_N1/\sqrt{N+1}\to0$ in Haar probability.
* The induced law $\lambda$ is absolutely continuous. Then $R_N1/\sqrt{N+1}$ stays bounded away from zero in probability on the units, in the sense
$$
     \lim_{\delta\downarrow0}\limsup_{N\to\infty}
      m\{y\in\mathsf U:R_N1(y)<\delta\sqrt{N+1}\}=0.                 \tag{1}
$$
In this case $R_\infty1=\infty$ almost everywhere on the units. There also exists a nonzero density $H=LH$ finite almost everywhere, of infinite integral, with $\int\min(H,u)\,dm\ll 1+\ln u$ for $u\ge1$.

In both cases, for $f\ge0$ of integral one, uniformly in N,
$$
        m\{R_N f>u\sqrt{N+1}\}\ll(1+\ln u)/u
                                  \qquad(u\ge1).                  \tag{2}
$$
The dichotomy applies unchanged with this f in place of 1. In particular (1) does not require a positive floor on the starting density. The law $\lambda$ can be tested via the ordinary martingale of its trit cell densities. Square-root growth in (1) would rule out joint atoms at every binary site for generic trits at the critical power, by [MARGINS §2](MARGINS.md).

## 1. Record decomposition

A bit word W is written **chronologically**, with new letters applied on the left of the composition of maps. Let $P_W$ send the density f to the pushforward density by this composition, **without** the bit probability. Thus at legal trits it multiplies the value at the inverse point by $3^q$, q the number of ones, and it is zero elsewhere. Give words their Bernoulli probabilities $\pi(W)$. For the empty word use the identity. All these operators preserve integrals of nonnegative functions. With the probability weight restored, the factor at legal trits is
$$
            \pi(W)3^q=3^{t S_n(W)} .
$$
The walk is centered with variance rate $v=\theta(1-\theta)>0$. It visits both open half-lines almost surely. Indeed it exits any bounded interval in finite mean time by trials of long runs. Optional stopping with bounded overshoot and sending the opposite endpoint to infinity gives the claim. There are no ties between distinct dates since $\theta$ is irrational, as checked in EDGE §3.

Let $B$ also denote the average of $P_W$ for the stopped block, a positive integral-preserving contraction on $L^1(m)$. Write $T_j$ for the successive strict descending record dates in an iid chronological walk, starting with $T_0=0$. Put
$$
       J_N=\max\{j:T_j\le N\},\qquad
       a_N=\mathbb E(J_N+1),\qquad
       U_N f=\sum_{j\ge0}\mathbb E[
              \mathbf1_{T_j\le N} P_{e_1\ldots e_{T_j}} f ] .
$$
Then $\|U_N\|_{1\to1}=a_N$. Also $U_N1$ counts all incoming words through length N with score strictly negative on every nonempty prefix in **incoming** order. The condition says exactly that in chronological order the endpoint is a new minimum. Such words decompose uniquely into completed descending record blocks.

Let $A_l$ average $P_W$ at length l with the indicator of $S_i>0$ for all $1\le i\le l$, and put $A_0=I$. Cutting any chronological word at its minimum gives
$$
                         R_N f=\sum_{l=0}^N A_l U_{N-l}f .           \tag{3}
$$
Use $A_l^{[b]}$ when also imposing $S_l\le b$, $b\ge0$. On the set where the largest legal incoming score M at y is at most b, (3) is unchanged by this restriction. We have
$$
             m\{M>b\}\le3^{-tb},\qquad
             \sum_l\|A_l^{[b]}\|_{1\to1}\ll1+b .                  \tag{4}
$$
The first bound is the first-crossing argument of EDGE §2. For the second, stop at $\sigma$ and use
$$
      (\mathbb E e^{-d S_1}-1)
         \mathbb E\sum_{l<\sigma}e^{-d S_l}\le e^d-1,\qquad 0<d\le1.
$$
This follows by telescoping through the stop truncated at a fixed date, using the bounded overshoot, then monotone convergence. The factor on the left is bounded below by a fixed positive multiple of $d^2$. Take $d=(1+b)^{-1}$.

## 2. The renewal count

Here $a_N\asymp\sqrt{N+1}$. The successive descending overshoots are iid in $(0,1]$ of positive mean. Their sum through $J_N+1$ inclusive differs by at most one from $\max_{i\le N}(-S_i)$. Its expectation is the mean overshoot times $a_N$, since inclusion of each new block is decided before drawing it. The maximum has mean $O(\sqrt N)$ by the square-integrable martingale maximal inequality. The lower bound also follows from the next estimate.

For $0<r<1$,
$$
           \Pr(J_N+1\le r\sqrt{N+1})\ll r .                         \tag{5}
$$
Indeed the probability is zero when $r\sqrt{N+1}<1$. Otherwise the negative maximum must be at most $u=r\sqrt{N+1}$. Stop at the first exit from $[-u,\sqrt{N+1}]$. Optional stopping gives mean zero for the exit value and second moment at most $(u+1)(\sqrt{N+1}+1)$ by the overshoot bounds. Thus the expected exit time is at most this divided by v. The probability of upper exit is at most $(u+1)/(\sqrt{N+1}+u+1)$. Add the probability the exit time exceeds N, using Markov's inequality, to prove (5).

Equations (3)–(4) now give (2) by choosing $b=\log_3(u)/t$ and applying Markov on the restricted sum.

## 3. The stationary block law and the singular alternative

With positive probability a block has at least one 1. Thus the products defining $\lambda$ stabilize almost surely at each finite trit depth. The induced trit transition has a unique stationary probability, since the same random maps from any two initial points agree at every fixed precision eventually. Its law is $\lambda$, also by iid reversal of the order of the blocks. Each block sends absolutely continuous measures to absolutely continuous ones and singular measures to singular ones, using countability of the block alphabet. By uniqueness and Lebesgue decomposition, $\lambda$ is purely of one type. It lives on the units, since a 1 sends all trits there and subsequent zeroes preserve them.

For any nonnegative f of integral one,
$$
                        a_N^{-1}U_N f\,dm\ \Longrightarrow\ \lambda .
                                                                         \tag{6}
$$
In fact for $g\in L^1(m)$,
$$
                    \|(I-B)U_N g\|_1\le 2\|g\|_1 .
$$
Applying B adds a new independent block at the chronological end. All complete paths cancel except the empty one and the paths stopped on the first record date **strictly later** than N. Their unsigned probability is one in each case. The induced transition on continuous tests preserves continuity, by uniform convergence of its probability series. Every weak limit is therefore stationary, proving (6).

If $\lambda$ is singular, (6) implies $U_N f/a_N\to0$ in Haar probability. To see this, cover a null carrier by an open set of arbitrarily small Haar measure and use weak convergence on the closed complement. For fixed l the same argument applies after $A_l^{[b]}$, which maps the singular limiting measure to a singular measure. Here $a_{N-l}/a_N\to1$ since $a_N-a_{N-l}\le l$. The sum of the remaining terms after a large cutoff in l costs arbitrarily little in normalized $L^1$ by (4), with b fixed. Finally increase b to infinity in (4). This proves the singular assertion.

## 4. The absolutely continuous alternative

Write $\lambda=h\,dm$ so $Bh=h$. Then $h>0$ almost everywhere on the units. Indeed the one-letter zero block gives $h(y)\ge(1-\theta) h(2y)$ almost everywhere. Doubling is ergodic on units because it cycles the unit residues at every trit depth. Thus the zero set there has measure zero.

For every $g$ of integral zero,
$$
                             \|U_N g\|_1=o(a_N).                    \tag{7}
$$
First, $\|U_N(I-B)g\|_1\le2\|g\|_1$ for arbitrary g. The new block now occurs at the **beginning** of the chronological string. The cancellation is between the event that all j blocks fit by N and the event that the last $j-1$ blocks fit. Summing the probabilities of their differences gives
$\sum_{j\ge1}[\Pr(T_{j-1}\le N)-\Pr(T_j\le N)]=1$, besides the empty word. This proves the bound.

It remains to see that the closed range span $\overline{(I-B)L^1}$ is the integral-zero subspace. Its annihilator consists of bounded functions fixed under the adjoint trit transition. Under the stationary law h, such a function has the same value before and after a transition almost surely, by expanding the squared difference and using stationarity and the fixed-function identity. A nonconstant function would split the stationary probability into two distinct invariant probabilities by a level test, contradicting uniqueness. It is therefore constant almost everywhere on the units. From any nonunit the chance of avoiding the units for j blocks decays geometrically, and the block maps preserve Haar-null exceptions under pullback. Iterating the fixed-function identity proves the same constant almost everywhere there too. This proves the density claim by duality, and (7) by the operator norm of $U_N$.

To bound $U_N h$ from below, fix a positive integer J. The sum of the first J **untruncated** terms is $Jh$. The total $L^1$ mass removed by the time restriction in these terms is
$$
            \sum_{j<J}\Pr(T_j>N)
                   \le J\,\Pr(J_N+1<J)\ll J^2/\sqrt{N+1}.
$$
Therefore on taking $J=\lfloor\epsilon\sqrt{N+1}\rfloor$, we have $U_N h\ge Jh/2$ outside a set of h-mass $O(\epsilon)$. More precisely the claim concerns points with positive h and follows by integrating the removed mass there. Since $h>0$ almost everywhere on units, sets there with vanishing h-mass have vanishing Haar measure. Letting first N and then $1/\epsilon$ grow, this gives (1) for $U_N h$, then for $U_N f$ by (7), and hence for $R_N f$ by positivity.

Finally let $H=\sum_l A_l h$. By (4) this is finite almost everywhere and has the claimed capped integral, taking $b=\log_3(u)/t$. Also $H\ge h$. Its integral is $\mathbb E\sigma=\infty$, since otherwise optional stopping of the centered walk with bounded steps would give $\mathbb E S_\sigma=0$, impossible. Appending a single last bit to a positive chronological word, including the empty one, produces either a nonempty positive word or a complete first descending block. Hence $LH=H-h+Bh=H$, as required.

**Outstanding step.** Prove or disprove absolute continuity of the reversed stopped-block series. Entropy alone does not give an immediate answer. The expected score of the block is strictly negative, but its expected length is infinite, so finite-mean block theorems need a new argument here.
