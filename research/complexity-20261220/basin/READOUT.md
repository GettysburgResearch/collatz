# Reconstructing an upper first entrance from a lower one and the exact time between them

**PROPOSED, using [Entrance](ENTRANCE.md), [Profile](PROFILE.md) and [Finite §1](FINITE.md#1-date-and-landing-label).** The task here is an inverse one. If a computation checks the same trajectory at two widely separated thresholds, how much of the earlier state is still undetermined by the later state and the exact elapsed time?

Take integers $M>N$ with both $N$ and $R=M/N$ tending to infinity, and put $L=\log_2 R$. Use a uniform integer $x$ in $[X,2X)$ with $X/M\to\infty$, or the limiting law as $X$ tends to infinity first. Put
$$
   U=Y_M(x),\quad V=Y_N(x),\quad D=t_N(U),\quad
   O=(D,V).
$$
An unavailable state or date is the symbol $\infty$. Thus $O$ is a deterministic function of $U$, even on misses. The date is in shortcut steps starting at $U$. No claim about the cost of obtaining $O$ is required.

## 1. Size of a prediction list

Fix $0<\epsilon<1$. Let $a_\epsilon$ be the smallest list size allowing a prediction of $U$ from $O$ with probability at least $1-\epsilon$. Then
$$
                       \boxed{\quad a_\epsilon\asymp_\epsilon R/\sqrt L.\quad}      \tag{1}
$$
Lists may depend arbitrarily on the observations. Even if only $U\bmod m$ is requested, a list for this success probability must have size
$$
                        \gg_\epsilon \min(m,R)/\sqrt L .           \tag{2}
$$
Here $m\ge1$ is an arbitrary integer modulus. Knowing that residue as additional data **suffices** for exact recovery of $U$ with probability tending to one if $m/R\to\infty$. All the results hold with the odd departure count from $U$ to $V$ given too. In fact this count is already determined by $O$ on finite landings for all sufficiently large $N$.

For example any classical algorithm given $O$ that guesses $U$ with fixed positive probability needs
$$
                  L-\tfrac12\log_2 L-O(1)
$$
further binary answers in the worst case. Condition on any random coins and list the possible outputs at the leaves of the decision tree. For arbitrary binary questions the bound is sharp up to a constant by (1). This is a statement about information, allowing arbitrary preprocessing and questions. It does not preclude fast forward iteration.

### A narrow interval from the two readouts

For finite $V$, set $q=Q_D(U)$ and $u_i=T^i U$. Then
$$
     B=2^D V/3^q=U\prod_{0\le i<D:\ u_i\ \mathrm{odd}}
                                      (1+1/(3u_i)).                \tag{3}
$$
Before $V$ the $u_i$ are distinct by first entrance. By [PR 237, Floor §3](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md), their reciprocal sum is $O(N^{-\eta})$ with $\eta=.08873$, uniformly over the whole trajectory. Since $M/2<U\le M$, exactly one integer grade makes $M/2<B\le 4M/3$ for sufficiently large $N$. This determines $q$ on every finite landing, since the allowed ratio is strictly below three.

There is a sharper bound in probability. For absolute positive constants $C,c$, $\eta'=0.01$ and $h\ge1$,
$$
      \Pr(V=\infty\ \text{or}\ B-U>C h R)
                 \ll e^{-c h}+N^{-\eta'}.                         \tag{4}
$$
To prove this, divide the descent into pieces from first entering at most $\min(2a,M)$ to first entering at most $a$, at $a=2^k N<M$, $k\ge0$, with all cutoffs inclusive. Each piece starts at $Y_{\min(2a,M)}$, which is at most $2a$. If still above $a$ after $l$ steps with no earlier hit, the product bound through that date gives
$$
            3^{Q_l}2^{-l}>\tfrac12(1+1/(3a))^{-l}.
$$
For sufficiently large $a,l$ this implies $Q_l\ge\beta l$ at a fixed $\beta\in(1/2,\log_3 2)$. At $l\le\lfloor\log_2 a\rfloor$ only $O(a e^{-c_0 l})$ possible starts in $[1,2a]$ meet this bound, by complete parity periods and a binomial tail. Apply Entrance (1) at the upper cutoff to see that this long duration costs $O(e^{-c_1 l}+a^{-\eta})$, including any failure to enter there. Choose
$$
                   l=\min(\lceil h\rceil+k,\lfloor\log_2 a\rfloor).
$$
Take $\beta=3/5$, so $1-H_2(\beta)>.02$ for the entropy in bits. When $l=\lfloor\log_2 a\rfloor$ the binomial tail and Entrance (1), including the logarithmic loss, thus cost $O(a^{-\eta'})$. Summing over $k$ gives the error in (4). Off this event,
$$
              \sum_{i<D}1/u_i\le \sum_{k\ge0}
                           \frac{\lceil h\rceil+k}{2^k N}\ll h/N.
$$
Using the uniform bound on $B/M$ in (3) and $1-e^{-v}\le v$ proves (4). In particular taking $h$ growing slowly gives recovery from a large modulus by choosing the unique candidate in $[B-ChR,B]$.

### Proof of the list bounds

By [Finite (1)](FINITE.md) at a uniform launch on $J_M=(M/2,M]$, $D$ is tight about $L/\mu$ on scale $\sqrt L$. The change of center by a constant is harmless. This holds also under the actual law of $U$, since by Entrance (1) any exceptional subset of $o(M)$ sites, including any missing outcome, has probability $o(1)$. Thus for any prescribed small error, one can restrict to $O_\epsilon(\sqrt L)$ dates, at most $N$ endpoints and $U$ in the interval of (4) with fixed $h$. At each observation and each predicted residue the interval contains at most $O_\epsilon(1+R/m)$ integers. With a list of length $a$ the total number of possible successful launches in $J_M$ under these restrictions is
$$
                     O_\epsilon(N\sqrt L\,a(1+R/m)).
$$
For a fixed positive success probability at least a constant times $M$ sites are necessary, again by Entrance (1). This proves (2) and the lower bound of (1), even when the grade is supplied.

For the upper bound use the cut of Entrance §2 at the **lower** threshold $N$, on the path starting at $U$. Let $G$ be the event that $U,V$ are finite and the remaining word length $j$ before the last halving satisfies $j\le c_0L$ for a sufficiently small fixed $c_0$. For the uniform law on $J_M$, Entrance (5) and the prefix count give
$$
                \Pr(G^c)\ll e^{-c_1 L}+N^{-\eta}.                 \tag{5}
$$
The law of $U$ inherits this with possibly smaller positive exponents. For each $v\in J_N$ let $h_N(v)$ be the sum of $1/z$ over **all** eligible cut states $z>N$ giving $v$. By Entrance (5), $\sum_v h_N(v)\ll1$.

At every exact observation $(d,v)$ the number of possible starts in $J_M$ on $G$ is
$$
                         \ll M h_N(v)/\sqrt L .                   \tag{6}
$$
Indeed at fixed $z$ the date $t=d-1-j$ in its strict cone is fixed, and $z\le2N\,2^{\gamma j}$ implies $t\gg L$ since $U\le 2^t z$. The multiplier strip in Finite §1 leaves boundedly many grades for this $t$. The convolution there is $O(t^{-1/2})$ at each cell, using the maximal binomial atom for shifts through $t/2$ and the summable tail moments for larger shifts. Undoing the normalization costs $O(M/z)$. Summing over $z$ proves (6).

All but $O(N/K)$ sites have $h_N(v)\le K/N$. The exceptional sites have arbitrarily small total probability for sufficiently large fixed $K$ by Entrance (1) at threshold $N$. Now list the starts counted in (6) on the retained observations. This proves (1). The upper bound is existential. No cost for computing the lists has been estimated.

## 2. Conditional entropy

For $M\le N^C$ with any fixed $C>1$, the following estimates in nats hold, uniformly in $m$,
$$
 \begin{aligned}
    \mathcal H(D\mid V)&=\tfrac12\log L+O(1),\\
    \mathcal H(U\mid O)&=\log R-\tfrac12\log L+O(1),\\
    \mathcal H(U\bmod m\mid O)&\ge
                  \log\min(m,R)-\tfrac12\log L-O(1).               \tag{7}
 \end{aligned}
$$
Use a separate remainder symbol for an unavailable state. The upper bound on the last quantity is the lesser of $\log(m+1)$ and the second line. In particular the whole leading term is known for each fixed fractional band of low digits in any fixed base.

**The lower bound for the first line.** Compare the law $P$ of $U$ with a benchmark $Q$ giving probability $1/2$ to $\infty$ and distributing the rest uniformly over $J_M$. Their relative entropy $D_{\rm KL}(P\|Q)$ is bounded by Profile (6), or directly by Entrance (6). Conditional on $G$, the relative entropy of the induced laws on $O$ is still $O(1)$ by the chain rule and data processing, since $P(G)\to1$. By (6) and $Q(G)\gg1$,
$$
                Q(O=(d,v)\mid G)\le C'\rho(v)/\sqrt L
$$
for a probability vector $\rho$ proportional to $h_N$. Cross entropy against this upper bound and nonnegativity of relative entropy on $V$ give
$$
   \mathcal H_P(O\mid G)\ge\tfrac12\log L+
                         \mathcal H_P(V\mid G)-O(1).
$$
Here conditioning on $G$ means restriction to its true event. The probability discarded in (5) times $\log L$ goes to zero in the stated range. Conditioning on its indicator can only decrease entropy, giving the lower bound.

**The upper bound for the first line.** On a finite landing, the strict prefix length $t$ satisfies $2^{\gamma t}\le 2M/N$ by the strict suffix bound. The remaining length $j$ exceeds $a$ with probability $O(e^{-ca}+N^{-c'})$ for some $c,c'>0$ by Entrance (5) and the same transfer from uniform sites used above. Thus we may discard misses and $j>C_1\log N$ at cost $O(N^{-c''})$ for some $c''>0$. The entropy contribution of the discarded part is $o(1)$, since there are at most $M+1$ possible dates and $\log M=O(\log N)$.

On the retained part, $D$ has second moment about $L/\mu$ bounded by $O(L)$. Through deviations $\sqrt L\le u\sqrt L\le L$ sum the tail in Finite (1) with a sufficiently large exponent, using that the law of $U$ assigns at most $O(\sqrt\delta+M^{-\eta})$ to any fraction $\delta$ of the sites by Entrance (1). Between deviations $L$ and $C_2L$ use the same estimate at $u=\sqrt L$. Beyond $C_2L$ for large enough $C_2$ the tail is bounded by that of $j$ at a constant times the deviation, and all retained dates are $O(\log N)$. These bounds prove the moment claim, including when $L$ grows slowly. Comparing the retained date distribution to the discrete Gaussian proportional to $\exp(-(d-L/\mu)^2/L)$ gives entropy at most $\tfrac12\log L+O(1)$. This proves the first line.

**Recovering the two other lines.** Since $O$ is a function of $U$, subtract $\mathcal H(V)+\mathcal H(D\mid V)$ from $\mathcal H(U)$. The common constant in the two marginal deficits of Profile (6) cancels. This gives the second line. For the last line take as auxiliary variable the least positive integer $h$ sufficient in (4) on finite observations, using $h=\lceil N\rceil$ on misses and increasing $C$ to at least one. Then $h\le N$ and (4) gives $\mathbb E\log(1+h)=O(1)$, hence $\mathcal H(h)=O(1)$ by comparison with probabilities proportional to $(1+h)^{-2}$. Given $h,O$ and the residue there are $O(1+hR/m)$ possible starts, also on misses since $M=NR$. This bounds the remaining conditional entropy by $\log(1+R/m)+O(1)$, proving (7).

The estimates above concern exact time and state readouts. [Address](ADDRESS.md) separates the real and ternary information in one such readout. [check_readout.py](check_readout.py) checks the clock reconstruction, list and entropy calculations on small exact data.
