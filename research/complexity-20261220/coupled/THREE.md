# Preserving the entire descent oracle by permuting three odd images

**PROPOSED obstruction, source-qualified.** This strengthens [SWAP](SWAP.md) for the *one-bit* question in [SIGNAL](../oracle/SIGNAL.md). It preserves every indegree, gives the required sign of the cycle product, and keeps every odd step on every failed trajectory strictly above multiplication by $3/2$. Our proof uses [PR 230, PAIR (1)][P] for translated progression rows, the fixed-hit statements in [BINARY §5](../landing/BINARY.md), [LAGS §3](LAGS.md) and [FLIPS](../landing/FLIPS.md), including their named dependencies. We give a small **unconditional** finite construction in §6.

## 1. Claim and limits of the obstruction

Let $T(2v)=v,\ T(2v+1)=3v+2$, $\ell(v)$ be binary length, $\gamma=\log_2 3$, and
$$
             G_{U,\lambda}(v)=
         \mathbf1\{\exists\,1\le j\le\lambda\ell(v): U^j v<v\}.
$$
Fix a finite set of real factors $\Lambda\subset[1,\gamma)$ including 1, positive integers K, M, H and a small $\epsilon>0$. Under the inputs above there is a map U obtained by cyclically permuting the T-images of just three odd inputs $a>b>c>K$ with the following properties.

* For **every positive integer v** and every $\lambda\in\Lambda$,
  $G_{U,\lambda}(v)=G_{T,\lambda}(v)$. The dates of first descent need not agree.
* Every vertex has exactly the same count of even and odd predecessors for U as for T. The even rule and all transitions through K are unchanged. The relative change on every edge is less than $\epsilon$. For every input v and $0\le j\le H$, $U^j v\equiv T^j v\bmod 2M$.
* The cycle $1\leftrightarrow2$ is preserved. Every odd step on every trajectory missing 1 under U satisfies $U(v)>3v/2$. U adds a cycle of length $L>K$, with q odd departures and $0<L-\gamma q<\epsilon$. Its vertices are all above K and the largest is less than $3+\epsilon$ times the smallest. Every one of them reaches 1 under T.
* U loses a set of original successes of natural density strictly between 0 and $\epsilon$ and gains none. Both success and failure under U have positive density. The hit-1 label for U has the full generic middle-bit disagreement rate $2(1-C)p_U(1-p_U)$ of [LAGS §1](LAGS.md). The event of a meeting by $5n$ with no lag in $\{-1,0,1\}$ has positive lower probability.

This rules out deducing a strict deficit from the stated properties and even the exact full oracle table. It does not rule out using the **exact** odd branch on every input. In particular the encoder in SIGNAL uses affine copying beyond these constraints. It still identifies the original source's behavior via the common oracle table. Its conclusion for the modified source would be false. A finite modification of T is not an alternative trajectory of T.

## 2. Two prescribed returns

We give details because preserving a one-bit answer for *every* launch involves starts upstream of the three changed edges. Decrease $\epsilon$ below $1/10$. Take
$$
      P=2^{H+1}\cdot 3M,\quad R=v_2(P),\quad P_o=P/2^R .
$$
Choose positive integers s,w with $\eta=s-\gamma w>0$ arbitrarily small. Then take integers $L,q$ arbitrarily large with
$$
  0<\delta=L-\gamma q\ll\eta,\quad
  100s |\Lambda|\,\delta<1,\quad \gcd(2^L-3^q,P)=1.
$$
The last condition is available by the totient and irrational rotation argument of [SWAP §2](SWAP.md). Put $r=L-s,\ u=q-w$, so
$$
                    \gamma u-r=\eta-\delta>0 .
$$
Require $r>R+5$ and $L>K$. The choices of $\eta,\delta$ can ensure $2^\eta<1+\epsilon/5$. They can also make $\lceil(j+\eta)/\gamma\rceil=\lceil j/\gamma\rceil$ for $1\le j\le R+2$, a fixed finite list.

The first return is from a to b in L steps under T. Prescribe cumulative odd counts
$$
        m_0=0,\quad m_j=\lceil j/\gamma\rceil\ (0<j<L),
                     \quad m_L=q.
$$
These are admissible binary increments. The first is odd, the last two are odd then even, as $m_{L-2}=q-1,m_{L-1}=q$. Require also b odd. Write $x=T(a), z=T(b)$. To impose $x\equiv z\bmod 3P$, use [SWAP (6)](SWAP.md) with modulus parameter $3P$ and the length L word formed by moving the first increment to the end. The extra factor of three is harmless since $2^L-3^q$ is a unit there. This gives one class of x modulo $2^L\cdot 3P$, and $a=(2x-1)/3$ is integral because $z\equiv2\bmod3$. The class of b itself is a progression of step $2\cdot3^qP$ by its affine formula from x. The first step from a goes to x, so indeed $T^L a=b$. Throughout that class,
$$
             b=2^{-\delta}a+O(1),\qquad
             T^j a=2^{\gamma m_j-j}a+O(1)>a\quad(0<j<L)         \tag{1}
$$
for large a. All implied constants may depend on the fixed words. The first L states are distinct for large a by the different slopes and irrationality. Also $a-b=2(x-z)/3$ is a multiple of $2^{H+1} M$.

The shorter return, from c to a point d just above b, has counts
$$
        m'_0=0,\quad m'_j=\lceil(j+\eta)/\gamma\rceil\ (0<j<r),
                       \quad m'_r=u.
$$
Again these are binary increments, with $m'_{r-1}=u$, and the first $R+2$ agree with those of the first return. For $0<j<r$ the slope $2^{\gamma m'_j-j}$ is strictly above $2^\eta$, since $(j+\eta)/\gamma=(j+s)/\gamma-w$ is irrational. Impose $c\equiv a\bmod P_o$ by fixing a residue of c modulo $P_o$ in addition to its prescribed r parities. The residue of a is already fixed because the x spacing is divisible by $3P_o$. The common parity prefix gives $c\equiv a\bmod 2^{R+2}$, hence $T(c)\equiv T(a)\bmod P$. With these constraints $d=T^r c$ ranges over an arithmetic progression of **odd** step $3^u P_o$, since c varies by $2^r P_o$.

We will choose a large N and the two endpoints b,d satisfying
$$
  0.6\cdot 2^N\le b<d\le0.7\cdot 2^N,\qquad d/b=1+O(N^{-3}).   \tag{2}
$$
Then $a>b>c$ and all of $a,b,c,d$ have length N, since
$$
              c=2^{-(\eta-\delta)}d+O(1),\qquad a/c\to2^\eta.
$$
In particular $T^j c>a$ for $0<j<r$ when N is large, and $b<d<a$. Relative changes between the three odd images are less than $\epsilon$.

## 3. Choosing the bit length

There are arbitrarily large N with both properties below, using $\|\,\cdot\,\|$ for distance to the nearest integer.
$$
\begin{aligned}
 \|t/\gamma\|&\gg 1/N
                      &&(1\le t\le 2N+L),\\
 \|(\lfloor\lambda N\rfloor-h)/\gamma\|&>2\delta/\gamma
                      &&(\lambda\in\Lambda,\ r\le h<L).           \tag{3}
\end{aligned}
$$
Take a large continued fraction denominator Q of $1/\gamma$ and $Q/8<N<Q/6$. For the first bound, every tested integer is less than $Q/2$ for Q large. Approximation by the reduced fraction of denominator Q with error at most $1/Q^2$ gives a lower bound $1/(2Q)$. For the second bound, $\lfloor\lambda N\rfloor$ is injective in N and ranges in an interval of length at most twice the length of the N interval, up to rounding. By equidistribution of irrational rotation, per $\lambda,h$ at most a fraction $8\delta/\gamma+o(1)$ of the N interval fails. There are $s|\Lambda|$ tests, proving (3).

## 4. Choosing two successful paths in a narrow interval

We require a little more than (2). Both b and d must stay strictly above a **from their first positive step** through $\lfloor\max(\Lambda)N\rfloor$ steps. Both must reach 1 under T and neither original path starting at a or c may visit the other start. We also require that the c path never visits b. Here are the choices and the analytic input.

Put $h=R+1$. On its progression b has fixed initial h parities because the step has two-order h. Its first departure is odd and its next $h-1$ parities are the initial ones of z, which match those of x by the congruence modulo P. Thus the first h steps of b have cumulative counts $m_j$ for $1\le j\le h$. In choosing $\eta,\delta$ require also $\gamma m_j-j>2\delta$ for this fixed initial range, which is possible. Consequently $T^j b>a$ for $1\le j\le h$ by (1).

Choose $\max(\Lambda)/\gamma<\beta<1$ and $t_0=\lfloor\beta N\rfloor$. On b's progression the slope of $T^h b$ in the progression index is odd. Impose $T^h b\equiv-1\bmod 2^{t_0}$ and require d to have exactly the same residue as b modulo $2^{h+t_0}$. This latter choice is available on d's odd-step progression by the Chinese remainder theorem. Thus d follows the same first $h+t_0$ branches, ending with $t_0$ odd steps. From (2) the initial h outputs for d are even larger than those for b. Both paths remain above a from the first step through the largest deadline. This follows from the all-odd ascent and the subsequent worst-case factor $1/2$ per step, with a margin of $(\gamma\beta-\max(\Lambda))N-O(1)$ in the base-two logarithm at the deadline.

For each of b and d the eligible numbers in the large interval of (2) form one row of step $A_i2^{h+t_0}$ with $A_i$ fixed odd, ignoring at most fixed initial cutoffs well below the interval. At time $h+t_0$ they are mapped by the **same affine map** to two odd-step progressions, of respective steps $A_i3^{m_h+t_0}$. Apply [PAIR (1)][P] separately on each row in any subinterval of (2) of length at least a fixed multiple of $2^N N^{-3}$. Delete at most two partial periods per row in the image interval, a negligible error. Each row has at least $2^{(1-\beta)N-O(\log N)}$ terms, every prime in the step belongs to a fixed set, and the step is bounded by a fixed power of the row length. With $N^2$ **further** steps, the final-state laws are both within $o(1)$ in total variation of the law from the common full image interval. The error is uniform over all subintervals of this size, by applying the result to any violating sequence. In particular the proportions reaching 1 by $N^2+h+t_0$ steps differ by $o(1)$ on each such subinterval, using the test of final membership in $\{1,2\}$.

On the full interval in (2) these proportions tend to the positive original success density p. Indeed the full image interval has length comparable to its height, with bit lengths $O(N)$ tending to infinity. Use the natural density and [BINARY §5](../landing/BINARY.md) on a bounded number of octaves, since $N^2$ exceeds five times all those bit lengths. Partition (2) into $\lceil N^3\rceil$ equal intervals. Some interval has proportion at least $p/2$ on the b row. Subdivide that one into a fixed number $J>16/p$ of equal pieces. At least two have b proportion at least $p/4$ for large N, since their row sizes are asymptotically equal. Use an earlier such piece for b and a later one for d. By the uniform comparison the d proportion in its piece exceeds $p/8$. This ensures (2), with exponentially many successful choices independently on each side.

For each successful choice of b, its corresponding a path has length $O(N^2)$ to 1, so at most $O(N^2)$ possible c starts occur on it. Conversely on each c path at most $O(N^2)$ candidate a or b values occur. The correspondence from b to a and d to c is injective. A union bound over the Cartesian product excludes a vanishing fraction of choices. This gives all the required avoidances. The argument does **not** require uniform successful proportions on a prescribed shrinking interval.

## 5. Why no launch changes its answer

Set
$$
                U(b)=T(a),\quad U(a)=T(c),\quad U(c)=T(b)
$$
and change no other transitions. This gives the desired indegrees. Agreement of the three old images modulo $2^{H+1}M$ gives the iterate congruences by induction as in SWAP. The b cycle now runs through $T(a),\ldots,T^{L-1}a,b$. It is simple by (1), its odd count is q, and its largest vertex divided by b is below $3+\epsilon$ for N large by $2^{\gamma m_j-j}<3$ and $a/b\to2^\delta$. The only downward adjustment is at a. It leads to a successful trajectory, by the avoidances in §4. The changed edge at c also leads to success.

Take any launch X and $\lambda\in\Lambda$. Up to its first visit to a changed input, its trajectory is the same under T and U. If a strict descent has already occurred, or if no such visit occurs by the deadline, there is nothing to prove. A first visit to c requires $X\le c$, and neither continuation drops within the time left, by §4 and $d>b>c$. At b one has $X\le b$ and neither continuation drops either. The same holds at a for $X\le b$.

Suppose the first changed input is a at time t with $b<X\le a$, so $\ell(X)=N$. Write $k=\lfloor\lambda N\rfloor$. Since every preceding state is at least X, the exact shortcut identity gives
$$
  \log_2(a/X)=\gamma Q_t(X)-t+O(N2^{-N}),                           \tag{4}
$$
by summing the odd logarithmic corrections. In particular $X>d$. Otherwise (1), (2) give $\log_2(a/X)=\delta+O(N^{-3})$, forcing
$$
                     \|(t+L)/\gamma\|=O(N^{-3})
$$
in contradiction to (3). Also $t\notin(k-L,k-r]$. Indeed in that range $t=k-h$ with $r\le h<L$, and (4) implies $\|t/\gamma\|\le \delta/\gamma+O(N2^{-N})$, again contradicting (3). Thus either at least L steps remain or fewer than r remain. On T the first drop from X after reaching a occurs L steps later at b. On U it occurs r steps later at d, since the intermediate states on either path are above a. Both answers therefore agree. This handles all launches, including the possible start $X=a$.

The only lost successes are in $B_b\setminus B_a$, where $B_v$ denotes the original basin of v. Indeed no path from c hits b or a, and the paths redirected from c and a are successful. Just as in [SWAP §4](SWAP.md), $B_{4b}$ lies in the difference, since the original penultimate pair before b is odd then even, with last input $2b$. The small positive density bound, unchanged generic FLIPS law for the new hit-1 mark and positive lag anomaly now follow verbatim from SWAP §§4–5. For the lag witness a prior visit to c before $4b$ is also impossible because it would imply a visit to b on the original c trajectory.

## 6. A small exact example

For $a=1915,\ b=1819,\ c=1787$ the three new odd images are
$$
             U(a)=2681,\qquad U(b)=2873,\qquad U(c)=2729.
$$
Every first-descent **bit** through binary length is unchanged. For the check one only needs the 1915 starts through a, since any first encounter from above a already gives a strict drop. Exactly one first-drop record changes. From a, the date and value move from $(8,1819)$ to $(11,1910)$. The new cycle is
$$
      1819,\ 2873,\ 4310,\ 2155,\ 3233,\ 4850,\ 2425,\ 3638
$$
followed by 1819. It has five odds in eight steps and hence $3^5<2^8$. The three image differences are multiples of 48. The two routes redirected to success and the original success of the cycle vertices can all be checked by direct iteration. [Replay](check_swap.py) exhausts the descent questions and checks these finite assertions. This example is separate from the large parameter choices in §§2–5.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
