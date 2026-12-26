# A three-unit perturbation makes deadline parity P-complete

**Proposed theorem.** In the notation of *ConstantCorrection*, retain odd-predecessor counts, even halving, sparse support, uniform threshold evaluation of the step and its odd inverse, and P-completeness of parity at the binary-length deadline. One can impose
$$
                         W(x)-T(x)\in\{-3,0,3\}.
$$
This is the smallest possible nonzero absolute edit if the odd image must be preserved, because that image is $2\bmod3$. Here the initial odd runs can change. The construction in this note makes no descent assertion.

## A branching all-odd trajectory

Use $x=6z-1$. When $z$ is even, $T(x)=6(3z/2)-1$. When $z$ is odd, either exchange of $x$ with $x-2$ or with $x+2$ gives
$$
                  W(x)=6z'-1,\qquad
                  z'\in\{\lfloor3z/2\rfloor,\lceil3z/2\rceil\}.
$$
Indeed $T(x)=9z-1$ and the two exchanges change it by three. Even $z$ uses no exchange. Thus along all-odd computations with multiplier $a=3/2$,
$$
                 |z_{s+1}-az_s|\le\tfrac12,\qquad
                 |a^{-(t-s)}z_t-z_s|<1\quad (s<t).            \tag{1}
$$
At every multiple of eight require $z_s\equiv1\bmod4$. Every such earlier boundary state can be recovered from any current $z_t$ by independent division and rounding to this grid, even at an interior date.

From an odd grid member the possible next $z$ values are consecutive. The image of a consecutive integer interval $[l,h]$ consists of every integer from $\lfloor3l/2\rfloor$ to $\lceil3h/2\rceil$, since successive images touch or are adjacent. Its width is at least $a(h-l)$. Thus after eight steps the width is at least $a^7>17$. For bit 0 or 1 take the first or second grid member in this interval and use the first lexicographic path realizing it, with floor preceding ceiling. This fixed eight-step rule always works. Every boundary pair recovers the bit and the intervening path by testing at most 256 choices.

## Launch and deadline

Take $d\ge2$ with $d\eta\ge1$ and all sufficiently large powers of two $P$. Use $L=P^d$, $N=8L+1$ and the same $P$-bit circuit field $v$ with $P-1$ padded gates as in *ConstantCorrection*. Launch at
$$
                    z_0=2^{N-3}+4v+1,\qquad x_0=6z_0-1.
$$
This has binary length $N$. Append one gate value per block for the first $P-1$ blocks in topological order. Append zero at every remaining block through $L$. At time $8L$, $z_{8L}$ is odd. Thus $T(x_{8L})$ is even. Exchange $x_{8L}$ with $x_{8L}+2$ exactly when the stored answer is one. The requested parity at $N$ is precisely the answer.

Use only exchanges required by these prescribed paths, fixing all other arguments. This defines a single involution. For fixed age $t$, two different initial fields have $z_t$ separated by at least $a^t(4-2)$ by (1). In the $x$ coordinate they are more than four apart. At distinct ages the launch bands are disjoint by large margins, since $z_t=a^t(2^{N-3}+O(2^P))$ and $a>1$. Across different $P$ the lengths range between $N$ and $2N$ and the next $N$ is almost four times as large or larger. Hence planned starts and their neighbors do not interfere, even when an unedited step was intended. The terminal output itself needs no further control.

## Access cost

For an arbitrary $n$-bit integer test the three possible locations of the active argument, all schedules with $N\le n+1$, and all ages $t\le 8L$ in parallel. Given a possible $x_t$, require $x_t=6z_t-1$ and recover every earlier grid date by (1). Require the correct launch syntax. Read all appended bits by checking the boundary transitions, and check the gate equations simultaneously against the proposed bits. Check the trailing zeros and, for an interior date, generate its one additional eight-step block from the known earlier gate values. Require that the claimed current location and the relevant exchange match exactly. At a boundary that starts a new block its control bit uses only earlier gate values, so these tests involve no iterated circuit evaluation. By induction on the gate ordering and deterministic tie-breaking these conditions are sufficient and necessary.

All the divisions, products, comparisons and indexing have polynomial dimensions and fixed uniform threshold depth as in *ConstantCorrection*. The support count is at most twice the sum of $(8L+1)2^P$ over the tested schedules, hence $2^{O(n^{1/d})}$. Positive arguments stay positive, all edited pairs are odd, and $W=T\circ\pi$ so the inverse on the odd image is the usual odd predecessor followed by $\pi$. The launch is a logspace reduction from circuit value and bounded-time membership is in P. This proves the stated result.
