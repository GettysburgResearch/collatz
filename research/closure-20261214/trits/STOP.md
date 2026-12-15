# A fair path all the way to an actual first passage

**Proposed written theorem, with the localized progression input [LP] from [BLOCKLAW](BLOCKLAW.md).** This is a forward, translated-interval result. The precision in the coupling is allowed to improve as the interval contracts. At passage we preserve the **exact integer date and count** and a representation of the genuine terminal state. We use it for [moving-target local masses](MAXWELL.md).

The earlier [PR 215, NATIVE_BINOMIAL_TRANSFER](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md) follows an auxiliary stopped fair walk with a genuine endpoint at a chosen date. [PR 230, WINDOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md) preserves a positive fraction of the actual bits up to deterministic precritical dates and couples all preceding counts. It also cites Weaver 191 on simultaneous passage clocks. Here a sequence of couplings with localized errors gives the entire path estimate up to its own crossing. The same argument in reverse time is useful for [LADDER](../algebra/LADDER.md).

## 1. Statement

Put $\alpha=\log_2 3$, $\mu=1-\alpha/2$. Choose a real interval $I\subset(0,\infty)$ of length $2^L$, with arbitrary location. Take $x$ uniformly on its positive integers, and let $Q_t$ count the odd departures on the first $t$ shortcut steps from $x$. Define
$$
 S_t=t-\alpha Q_t,\qquad
 \sigma=\inf\{t\ge0:L-S_t\le B\}.
$$
Take $L>B\ge2$. A tilde denotes the corresponding quantities from an iid fair sequence, with $W_t=L-\widetilde S_t$. Fix $0<\epsilon<1$.

**Theorem.** There is a coupling of the genuine and fair processes such that, except on an event of probability $O_{A,\epsilon}(B^{-A})$ for every $A>0$,
$$
 \begin{gathered}
   \sigma=\widetilde\sigma<\infty,\qquad
   Q_\sigma=\widetilde Q_\sigma,\\
   |Q_t-\widetilde Q_t|\ll_\epsilon W_t^\epsilon,\qquad
   0\le T^t x-2^{-S_t}x\le 2^{C_\epsilon W_t^\epsilon}
                     \qquad(0\le t\le\sigma).                       \tag{1}
 \end{gathered}
$$
The constants do not depend on $L$ or the location of $I$. We can also use the following state representation in this same coupling. At
$$
           \rho=\inf\{t\ge0: W_t\le B+4B^\epsilon\}
$$
choose $z$ uniformly on the integers in $2^{-\widetilde S_\rho}I$, conditional on the stopped fair prefix. Run a genuine shortcut trajectory from $z$. With the exceptions above,
$$
                        T^\sigma x=T^{\sigma-\rho}z .                \tag{2}
$$
The choice of $z$ is allowed to be dependent on the fair continuation beyond $\rho$.

We can take either half-open convention on $I$. If $x$ is instead the floor of a uniform real variable on $I\subset[1,\infty)$, the total variation cost of changing the sampling rule is $O(2^{-L})$. The result describes a population, even when $I$ is very far from zero. Its precision is controlled by the **width** of that population.

## 2. Coupling adjacent processes

Work with sufficiently large $B$ depending on $\epsilon$. At width exponent $w>B+4B^\epsilon$, put $h(w)=\lceil w^{\epsilon/2}\rceil$. Suppose the current state is uniform on the integers of a real interval $J$ of length $2^w$. Compare these two experiments.

* Continue genuinely from this state.
* Choose a fair bit $b$ and use a fresh uniform integer on $(3^b/2)J$ as the next state. Count the bit and continue genuinely from the fresh state.

Couple them so that after $1+h(w)$ steps they agree in count and state with failure probability $O_{P,\epsilon}(w^{-P})$ for every $P>0$. To see this, the true first bit is fair to $O(2^{-w})$. Given an even bit, its successor is exactly uniform on $J/2$. Given an odd bit, the successor is uniform in class $2\bmod3$ on $(3J+1)/2$. Removing that class costs $O_{P,\epsilon}(w^{-P})$ in the joint law of count and state after another $h(w)$ steps. Indeed partition the integers there into consecutive blocks of $2^{4h(w)}$ points. The incomplete block costs $O(2^{4h(w)-w})$ and the full block weights differ in total by $O(2^{-4h(w)})$. On each full block apply [LP] at an arbitrarily large fixed power. Dropping the shift by $1/2$ on the unrestricted interval costs $O(2^{-w})$. Use maximal coupling at the stated date and fill in the intervening paths from their conditional laws. Equal states and counts then persist. One may use the same coupling at all powers by taking maximal coupling for the actual laws.

For each integer $i\ge0$ consider a process $H_i$ using fair bits until $i\wedge\rho$ and then fresh genuine continuation from a uniform integer on the interval scaled by $2^{-\widetilde S_{i\wedge\rho}}$. Retain the initial bits, accumulated counts and the states during the genuine continuation. Thus $H_0$ is the actual process from $x$. Join $H_i$ to $H_{i+1}$ keeping the entire fair prefix through $i\wedge\rho$. When $\rho\le i$ take them identical. Otherwise apply the adjacent comparison with $J=2^{-\widetilde S_i} I$. Use successive conditional sampling to put all these processes on one space. Each pair has the prescribed joint law. In particular the increasing fair prefixes have the law of a fair path stopped at $\rho$, which is finite almost surely by the positive drift of $\widetilde S$. The eventual process $H_\infty$ has exactly the prescribed conditional law of $z$ and its genuine trajectory.

The expected number of visits of $W_i$ to each unit strip, even without stopping, is bounded absolutely. After its first entrance, the probability of a visit $j$ steps later is $O(e^{-c j})$ by the drift and Hoeffding's inequality. Thus the chance of any failed link is bounded by
$$
 \ll_{P,\epsilon}\sum_{i\ge0}\mathbb E[{\bf1}_{i<\rho}W_i^{-P}]
        \ll_{P,\epsilon}\sum_{k\ge\lfloor B\rfloor}k^{-P}
        \ll_{P,\epsilon}B^{1-P}\qquad(P>1).
$$
This estimate uses the marginal law of each link. The link failures need not be independent.

## 3. Crossing and path bounds

On every successful link with $i<\rho$, the counts agree through $i$ and both count and state agree from $i+1+h(W_i)$ onward. The first crossing of $B$ cannot have occurred by this latter date in either process. Indeed the width before $i$ was above $B+4B^\epsilon$, each step can reduce it by at most one, and
$$
                       w-B>1+h(w)\qquad(w>B+4B^\epsilon).
$$
Thus all the successful links preserve the crossing time, count and state whenever the crossing is finite. On the final process, conditional on the prefix at $\rho$, the first $\lceil K B^\epsilon\rceil$ genuine bits can be coupled to the corresponding fresh fair continuation with failure probability $O(2^{K B^\epsilon+2-B})$. This follows by complete binary periods and the parity bijection, since $W_\rho>B-1$. Choose $K>8/\mu$. The fair continuation crosses in this time except with probability $O_\epsilon(e^{-c_\epsilon B^\epsilon})$ by Hoeffding's inequality. This proves the exact assertions including (2).

At each $t\le\sigma$ the count of $H_\infty$ therefore equals the fair count. An earlier link can change it only for $i<t$ with $t-i\le h(W_i)$. For such a link $|W_t-W_i|\le h(W_i)$, hence $W_i\le2W_t$. There are $O(W_t^{\epsilon/2})$ such indices and the change at each is at most $O(W_t^{\epsilon/2})$. Summing proves the count estimate in (1).

With the same allowed failure bound we have
$$
 \widetilde S_{i+d}-\widetilde S_i\ge\mu d/2
        \qquad(i<\widetilde\sigma,\ d\ge W_i^\epsilon).
$$
Condition on the prefix at $i$ and apply Hoeffding and a geometric sum over $d$. Sum the cost $O(\exp(-cW_i^\epsilon))$ using the strip bound. For smaller $d$ use the deterministic step bound. Applying (1)'s count estimate at both ends and $W_i\le W_t+t-i$, we get for $0\le i<t\le\sigma$
$$
 S_t-S_i\ge \mu(t-i)/4-C'_\epsilon W_t^\epsilon ,
$$
since a constant times $(t-i)^\epsilon$ can be absorbed by $\mu(t-i)/4$ and a constant. The affine recurrence gives
$$
             T^t x-2^{-S_t}x
               =\tfrac12\sum_{i=1}^t (Q_i-Q_{i-1})2^{-(S_t-S_i)} .
$$
A geometric sum proves the remaining estimate. Bounded $B$ is covered by increasing the failure constant. The estimates require no control of trajectories after the population has become small.
