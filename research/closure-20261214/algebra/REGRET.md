# A linear obstruction to choosing one cheap inverse history

**Proposed written theorem.** Optimizing the inverse clock separately at each depth does not select a single near-optimal path in general. There is a dense $G_\delta$ in the trit units on which **every** infinite inverse history pays linear excess over the minimum at infinitely many depths. This remains true with all states required to be units.

The finite obstructions occur arbitrarily deep inside every unit trit cylinder, with positive odd integer targets. A fixed positive integer cannot lie in infinitely many of the particular bad cylinders constructed here. This distinction matters in trying to connect the minimum classes of [BUFFER](BUFFER.md). It rules out a uniform argument using arbitrary trit targets and leaves room for one using their size as ordinary integers.

## 1. Precise words

An inverse step with gap b is $z\mapsto(2^b z-1)/3$, legal when the result is in $\mathbf Z_3$. Words in this note are read starting at the target, in **inverse** order. For a unit target z let $t_h(z)$ be the least sum of h gaps. The version requiring a unit at every date is $t_h^*(z)$. At a positive odd target the paths are ordinary inverse odd paths.

Fix $k\ge2$ and $\sigma\in\{1,2\}$. Take $N=10k,\ h=N+3,\ a=2k+\sigma$ and define
$$
          b_j=14(3/2)^j-1,\qquad
          Z_{k,\sigma}=\frac{3b_N+1}{2^a},\qquad
          U_{k,\sigma}=Z_{k,\sigma}+3^{h+1}\mathbf Z_3 .
$$
For every $z\in U_{k,\sigma}$ the two minima coincide. Their **unique** winning word is
$$
                  (a,\ \underbrace{1,\ldots,1}_{N},\ 2,\ 1)
          \quad\text{of total}\quad a+N+3=h+a.                         \tag{1}
$$
Moreover any word starting with gap at most $a-4$ pays **more than $2k/3$ extra ticks**. In particular the last chronological letter of a uniquely selected word in [FRONT](FRONT.md) can be a positive fraction of its length.

At the central trit target the first inverse reaches $b_N$, the ones lead to $b_0=13$, and the last two gaps lead through 17 to 11. All are units. Legality and all these unit tests persist throughout $U_{k,\sigma}$. With the first gap fixed at a, the budget on the remainder has only one tick beyond the all-ones length. The first N ones are forced under this budget since replacing a legal one costs at least two extra ticks. The next legal gap is even, forcing the displayed word. A larger first gap must exceed a by at least two and is too expensive.

## 2. The nearest smaller gap

Let x be the first inverse from z with gap a. Write $x_0=x$, and $x_j$ for the result after j subsequent ones, $j\le N$. Then $x_j\equiv2\bmod3$ for $0\le j<N$ and $x_N\equiv1\bmod3$.

Taking first gap $a-2$ gives $(x-1)/4$, congruent to 1 modulo three. Take its least inverse gap, two. The result is $(x_1-1)/2$. Continuing with ones gives $(x_j-1)/2$ at every $1\le j\le N$, by direct substitution. At $j=N$ this state is a multiple of three, so there is no continuation.

The first deviation from these cheapest choices must increase a gap by an even positive number. An increase of four or more already exceeds the budget, which allows only three extra ticks beyond $N+2$ on the remainder. Increasing by two at step j gives
$$
                      4(x_j-1)/2+1=2x_j-1 .
$$
For $j<N$ this is again a multiple of three. For $j=N$ it requires the next gap to be at least two. With the initial two and the extra two ticks this costs at least four extra ticks on the remainder. This excludes all ties with (1).

## 3. All other smaller gaps

For a first gap $a-2r$ with $2\le r\le k$ the new state is
$$
      4^{-r}\big(x-(4^r-1)/3\big)
                 \equiv -\frac{4^r+2}{3\cdot4^r}
                 =:\rho_r\pmod{3^N}.
$$
This uses $x\equiv-1\bmod3^N$. Any legal continuation of N letters is consequently legal at the exact negative dyadic rational $\rho_r$. Its real value is strictly between $-1/2$ and $-1/3$, and its reduced denominator is $2^{2r-1}$.

Starting from $\rho_r$, denote the successive inverse states by $v_j$, and let $E_j$ be the total of the first j gaps minus j. At $j\ge2r$ the state $v_j$ is a negative odd integer. Indeed the accumulated power of two has cleared the dyadic denominator, and divisibility at three holds by legality. The state is odd by the final inversion after clearing the denominator.

We also have $v_j\ne-1$ at every date. From $-1$ the **forward** maps $v\mapsto(3v+1)/2^b$ can stay at $-1$ or reach $-1/2$, but any other first departure, or any continuation from $-1/2$, lands above $-1/3$ and can never reach $\rho_r$. It follows that $|v_j|\ge3$ for $j\ge2r$.

Direct induction gives $|v_j|\le 2^{E_j}$, since $(2^b M+1)/3\le2^{b-1}M$ for $M\ge1$. For $|v_j|\ge3$ a sharper inequality applies:
$$
                     |v_{j+1}|\le(7/9)2^{b-1}|v_j|.
$$
Consequently
$$
                   3\le |v_N|\le (7/9)^{N-2r}2^{E_N}.
$$
As $(9/7)^3>2$, the excess over the cost in (1), even using only the minimum possible cost for the final two gaps, is at least
$$
                   E_N-1-2r>
             \log_2 3-1+(N-2r)/3-2r > 2k/3 .
$$
This completes the proof.

## 4. A single nested obstruction and the size restriction

For fixed $\sigma$ the target cylinder lies in the class $-2^{1-\sigma}\bmod 3$. In fact
$$
            Z_{k,\sigma}\equiv -2^{1-\sigma}4^{-k}\pmod{3^{N+1}} .
$$
As k varies these residues visit every subcylinder of that unit class arbitrarily late. This follows from $v_3(4^j-1)=1+v_3(j)$ for $j>0$, by cubing and the geometric sum for j prime to three. Thus for every M the union of our cylinders over $k\ge M$ and both choices of $\sigma$ is open and dense in the units. The intersection over M is a dense $G_\delta$, of Haar measure zero since the cylinder measures sum.

At any point of the intersection, fix **any** infinite legal history. Its first gap is fixed. At infinitely many depths $h=10k+3$ that gap is at most $a-4$. If $A_h$ is the sum on this history, we obtain
$$
           \limsup_{h\to\infty}\frac{A_h-t_h^*(z)}h\ge\frac1{15}.
$$
Thus a single ray cannot even be optimal up to an additive $o(h)$ on those targets.

For a positive integer $z\in U_{k,\sigma}$, however,
$$
                      2^{a-1}z+1\ge 3^{N+1} .                       \tag{2}
$$
The left side is a positive multiple of the right side. This excludes infinitely many such tests at a fixed positive integer. It also shows directly why these cylinders cannot be used as small-source examples for FRONT. A forward history of length h satisfies $z+1\le(3/2)^h(u+1)$ if launched from u. Together with (2) this requires $u+1\ge 2^{8k-O(1)}$.

## 5. Connection with the layer argument

For a unit target z in the escaping layer $L_i$, put $P_j$ as in BUFFER and let $B_j^*$ denote the least unlifted V over units in $L_j$. At any depth h an inverse unit source x satisfies
$$
             V(x)=2^{A_h}3^{-h}V(z),\qquad
             2^{t_h^*(z)}3^{-h}V(z)\ge B_{i-h}^* .
$$
If z is taken farther and farther along a reference escaping orbit with $i-h$ fixed, the last inequality eventually becomes equality. Indeed a minimizing unit at the fixed date eventually joins that orbit and is then a competitor.

Hence a universal constant additive bound on the cost of an entire unit ray relative to the separate minimum clocks would produce bounded bands on all finite intervals of an escaping component. Take the common target sufficiently late, use $c\le K$ and $B_j^*\le P_j\le 2^{K+2}C_j$, then restrict the ray to the interval. The finite examples above exclude such a universal bound over **all** positive integer targets. On one of the cylinders, an initial gap $b\le a-4$ incurs loss $>2k/3$ at depth h, while $b>a-4$ incurs loss at least $a-6$ at depth one since $t_1^*\le4$. They do not exclude a bound restricted to targets far along a single ordinary orbit, or an estimate depending on the source size along that orbit.

## 6. Comparison with the inverse probability law

With the inputs of [LADDER](LADDER.md), the trit density H is bounded below on units by a positive absolute constant. The cylinder weight of (1) therefore gives
$$
                       H(z)\gg 3^h 2^{-h-a}
                           \qquad (z\in U_{k,\sigma}).
$$
This uses only the nonnegative inverse recursion for H. It also follows by taking the limit of the cylinder masses after restricting to the single word in (1). In particular the nested infinite obstruction lies in the infinite-value set of H. A bound uniform on targets with a prescribed finite H upper bound would not be contradicted here.

## Replay

Run [regret.py](regret.py) with Python 3.11 or later. It exhausts the competitive words at positive odd representatives of both families for $2\le k\le10$, and checks the residue covering through eight trits.
