# An exact deficit from modular words with a size window

**PROPOSED, SOURCE-QUALIFIED.** Retain the definitions and inputs of [Five](FIVE.md). In (1) of that note use every word of length $5m$ with $3m$ ones, with $x=x(w)$ the representative modulo $2^{5m}$. Let $\mu=1-\tfrac12\log_2 3$, $c=\mu\log 2$. Define
$$
  D_N=\frac1{2N}
       \sum_{\lceil N/5\rceil\le m\le3N}
       \sum_{\substack{w:\ |w|=5m,\ |w|_1=3m\\
                    N\le5m-\log_2(x(w))/\mu<2N}}
                       \frac1{x(w)}.                             \tag{1}
$$
This is a finite rational sum. The size window can be tested by
$$
               (4/3)^{5m-2N}<x(w)^2\le(4/3)^{5m-N}.
$$
Then the ordinary positive shortcut has success density p satisfying
$$
                         \boxed{D_N\to c(1-p).}                   \tag{2}
$$
In particular the sum of (1) and [PR 248's balanced first-hit sum][bridge] tends to c under the two sets of inputs. The use of a window in (1) is to remove dependence on the possible **speed** of an individual failure. No existence of such a speed is required.

## 1. Replacing a size by a date

As in Five take $5/8,L=64$. We give the proof including absolute summability, since an unweighted approximation at an individual residue would not justify this limit. For each m and launch x in its complete binary period, write J for the last record above 64 and y for its state. Fixed small launches through 64 never contribute for large N. Terms with $J\ge5m$ cost $O(\exp(-c_1 N))$ after averaging by Five §4. For the others write $s=5m-J\ge0$.

For each terminal y, the contribution of **all** $m$ in the range, divided by $2N$, is bounded by $C/y$ for $J<5m$, even without the size window. Indeed sum Five (8) for $s\le15N$. This permits taking limits at each fixed y. A successful terminal has zero limiting contribution since $r_s$ is bounded, so (5) of Five requires a deviation of order N. This follows by Concentration (1), or just by the polynomial tail of Octaves (3) for this fixed y.

Fix a failed terminal y. The difference between $5m-\log_2 x/\mu$ and s is
$$
   J-\log_2 x/\mu =
                \big(\gamma(Q_J-J/2)-\log_2 y+O(1)\big)/\mu
$$
by Flux (6). At fixed y we can drop $|Q_J-J/2|> N^{2/3}$ at cost $o(1)$ in the normalized sum. For example, use the second bound in Octaves (3) with a sufficiently large power for $J\le15N$, summing over $O(N^2)$ pairs. Hence replacing the window by $N\le s<2N$ costs only the contributions of $O_y(N^{2/3})$ boundary values of s, which are $o(1)$ after normalization by Five (8). For this new window every incoming launch lies below $2^{5m}$ for large N since $x\le 2^{5m-s}y$.

## 2. The constant two

For each $N\le s<2N$ and failed y,
$$
    s/8\le r_s\le s/2,\qquad m_0=2r_s\in[s/4,s],\qquad
                              J_0=5m_0-s\in[s/4,4s].
$$
The center $m_0$ is an integer inside the m range by a margin of order N. At $m=m_0+l$, the required incoming row has date $J=J_0+5l$ and grade at displacement $l/2$ from $J/2$. For $|l|\le A\sqrt{J_0}$, Octaves (3) and Stirling give
$$
       H_{J,3m-Q_s(y)}(y)
         =\frac{H(y)}{\sqrt{J_0}}\sqrt{\frac2\pi}
                   e^{-l^2/(2J_0)}+o_A(1/(y\sqrt{J_0})).
$$
This holds also for nonunits with zero leading term. Summing the remaining tails uniformly costs $o_A(1)/y$, tending to zero with A. Indeed use the integrable profile of Five (8) on $J$ comparable to $J_0$, and the same estimate with a larger power outside this range since $J_0\gg N$. The Gaussian integral over l has total factor two. The sum over m is therefore $2H(y)+o(1)/y$ uniformly over these s for fixed y. There are N choices of s. Dominated convergence with the majorant in §1 now gives $\sum_{\mathcal U}H(y)$, proving (2) by Flux.

[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
