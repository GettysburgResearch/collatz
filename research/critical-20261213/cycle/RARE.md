# Large valuations may carry arbitrarily many halvings

**Proposed written theorem.** In this note we charge only the
**number** of odd steps with $a_i\ge3$. A small set of these
steps is free to carry a positive fraction of the total halving
count. Write $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, on positive
odd integers. For real $H$ tending to infinity put
$$
 \gamma=\log_2 3,\quad I=[H^{.999},H],\qquad \tau=2^{-17},
 \qquad l=\lceil(\log_3 H)/4\rceil,\quad n=6l.
$$

There are at most $H^{.499}$ odd starts satisfying
$$
 x_0,x_n\in I,\qquad
 \#\{0\le i<n:x_i\notin I\}\le\tau n,\qquad
 \#\{0\le i<n:a_i\ge3\}\le\tau n.                                \tag{1}
$$
Only the classical rational Subspace Theorem is needed in addition
to the [finite third moment check](check_triples.py).

In particular, using [CLOCK](CLOCK.md), every sufficiently large
primitive cycle of odd length $p$ and harmonic mean $X$ satisfies
the following for every $1\le H\le X^{1.001}$:
$$
 \#\{i:x_i\notin[H^{.999},H]\}>2^{-20}p
       \quad\text{or}\quad
                 \#\{i:a_i\ge3\}>2^{-20}p.                       \tag{2}
$$
Indeed if both counts are small, more than half the launches satisfy
(1) by double counting, and $H$ grows by distinctness. This would
give $p/2\le X^{.499499}$, impossible. Thus if valuation at least
three occurs at most $2^{-20}p$ times, the ratio of maximum to
minimum exceeds $X^{.001}$ for all sufficiently large cycles.
Otherwise take $H=\max x_i$, so that $H\le X^{1.001}$ and
$\min x_i\ge H^{.999}$ since $X\le H$.

**On any escape with $x_i$ between $c i^\alpha$ and $C i^\alpha$
eventually, $0<c\le C$, $0<\alpha<1/.499$, divisions by at least
eight have positive lower density on the odd clock.** No external
irrationality bound is needed. For dates $[M,2M]$ take
$H=C(2M)^\alpha$, so all those states are in $I$ for large $M$.
There are $o(M)$ good launches in this range by (1). Double
counting complete windows shows at least $\tau M/2$ divisions
by at least eight there. Taking $M=\lfloor N/2\rfloor$ proves
the assertion through date $N$.

## Proof

Use the notation and arguments of [TWOS §§2–4](TWOS.md).
We give the changes for the unbounded excess allowed in (1).

The bound $x_{i+1}+1\le(3/2)(x_i+1)$ before and after each run
outside $I$ gives, uniformly in the window,
$$
  \max_i\log_2 x_i-\min_i\log_2 x_i
       \le .001\log_2 H + 2(\tau n+1)(\gamma-1)+o(1)
       <.0065 l .
$$
In particular the total log correction tends to zero. For
the reversed letters $b_j=a_{n-j}$, let
$B_t=\sum_{j\le t}b_j,\ h_t=B_t-\gamma t$, including $h_0=0$.
Then the range of $h_t$ has length less than $.0065 l$ for
sufficiently large $l$, and $B_n<2n$. Both $h_l$ and $h_n$ exceed
$-l/100$. We may use the full projection estimate (4) of TWOS
since its proof needs just these inequalities and $B_n=O(l)$.
In that estimate $R_i\le .0065l$ for each of the six pieces.

Fix the positions and the values of the letters above two. The
number of choices is at most $2^{42\tau n}$ for large $n$.
Indeed the positions have at most $2^{19\tau n}$ possibilities.
At $k\le\tau n$ prescribed positions, lists of positive integers
of sum at most $2n$ number $\binom{2n}{k}\le (2en/k)^k$
for $k>0$, at most $2^{20\tau n}$. Also fix the six piece totals
and the minimizing positions and partial sums in TWOS §2 at
polynomial cost. No separate coding of states outside $I$ is needed.

On all free letters give the two possibilities equal weights.
Write $k_i$ for the number of fixed letters in piece $i$ and $P_i$
for its difference count. The unbiased instance of the same
12-trit check gives
$$
 T=213816231760,\qquad \log_2(T)/12<3.137 .
$$
On each full free block use the Hölder and unit-multiplier estimate
of TWOS §3 with $M(1,1)=T/2^{72}$. Skip the final partial block
and the blocks touched by fixed letters, at cost at most
$3^{24 k_i+O(1)}$ since $M(1,1)\ge3^{-24}$.
The letters at fixed positions are deterministic. All accumulated
powers of two are still units at three, regardless of their size.
Removing the probabilities of the six words costs at most $2^{6l}$,
so
$$
           \log_2\sum_t P_i(t)^3\le 3.137 l+24\gamma k_i+O(1).
$$
With $R'_i=R_i+\mathbf1_{i=0}l/100$,
the two groups and the three projections in TWOS §4 therefore
give an upper log count including all choices of
$$
 \begin{aligned}
    &3.137l+\tfrac13\sum_i R'_i+4\gamma\sum_i k_i+42\tau n+o(l)\\
    &\quad\le
     \big(3.137+2(.0065)+1/300+6(4\gamma+42)\tau\big)l+o(l)
       < .499\log_2 H .
 \end{aligned}
$$
This proves (1).
