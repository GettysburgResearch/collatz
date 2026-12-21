# Linear or larger multiplicative rank from two blocks of one trajectory

**PROPOSED.** The [one-start result](DENOMINATORS.md) has two regimes. A narrow band of odd counts gives strong arithmetic separation. A wide band permits many kinds of overlaps. Here a wide band itself provides many more different counts, by sliding the starting and ending dates on the **same** ordinary trajectory. This recovers at least linear rank in all cases. No theorem on linear forms, radicals or $S$-units is required.

Use the shortcut $T(2y)=y$, $T(2y+1)=3y+2$. For one fixed positive integer $x$ write $x_i=T^ix$ and $P_i$ for the number of odd departures before date $i$. Use two blocks of dates
$$
 s_i=2N+2i,\qquad e_j=8N+2j,\qquad 0\le i,j\le N.
$$
Each pair gives clocks and a signed rational periodic point
$$
 t=e_j-s_i,\qquad q=P_{e_j}-P_{s_i},\qquad
 Z_{ij}=\frac{2^t x_{e_j}-3^q x_{s_i}}{2^t-3^q}.
$$
As in [Denominators §1](DENOMINATORS.md#1-a-denominator-that-survives-cancellation), this point returns after $t$ steps, repeating the exact parity word. All words may be read directly from one ordinary path. Let $D_{ij}$ be the reduced positive denominator, $B$ the base-two log of their least common multiple, and $r$ their multiplicative rank, i.e. the rational rank of their vectors of prime valuations.

Write
$$
 A_i=P_{s_i}-P_{s_0},\qquad B_j'=P_{e_j}-P_{e_0},\qquad
 \alpha=A_N/N,\qquad
 W=1+\max_{0\le i\le N}\max(|A_i-\alpha i|,|B_i'-\alpha i|).
$$
Thus $1\le W\le2N+1$. The second block is measured against the first block's slope. The intervening gap contributes no term to $W$.

**Theorem.** Both implications hold for all sufficiently large $N$ depending only on $x$.

* If $x_{2N}\in\{1,2\}$, then $B=r=0$.
* If $x_{4N}\notin\{1,2\}$, then with absolute constants
$$
                 B\asymp N^2 W,\qquad r\gg NW.                     \tag{1}
$$

The second alternative already gives these orders on a subfamily using just one representative for each of $\asymp NW$ different clock pairs. The rank upper bound by the number of pairs applies to that subfamily. Multiple occurrences of the same pair may have different reduced denominators.

For a fixed $x$ that reaches one the first alternative eventually holds. A counterexample, of either kind, satisfies the second for every large $N$. In particular **any** common rational multiplicative basis for these denominators using $o(N)$ generators, even along one subsequence, would imply convergence of the given source. A corresponding criterion uses $o(N^2)$ bits for a common integer clearing every denominator. The proof gives no reason for these upper bounds on all positive sources. A compact description by recurrence is available in all cases, and operates outside these restricted representations.

## 1. A strip containing many different clock pairs

Every pair satisfies
$$
  4N\le t\le8N,\qquad |q-\beta-\alpha t/2|\le 2W,
  \qquad \beta=P_{e_0}-P_{s_0}-3N\alpha .
$$
This gives $O(NW)$ possibilities. To see the lower bound, for each $-N\le d\le N$ let $w_d$ be one plus the range of the integers $B'_{i+d}-A_i$ on the available indices. Write $S=\sum_d w_d$. As $i$ advances by one, the changes have magnitude at most two. Hence at least $w_d/2$ distinct values occur, and different $d$ give different lengths.

We claim $W\le33 S/N$. For $1\le h\le\lceil N/2\rceil$ form the nonwrapping increments of each list, $U_i=A_{i+h}-A_i$, $V_j=B'_{j+h}-B'_j$. Then
$$
                        |U_i-V_j|\le w_{j-i}.
$$
For fixed $i$ average over $j$. Each difference index occurs just once, and there are at least $N/2$ terms. Every $U_i$ is within $2S/N$ of the mean of $V$. The same holds with the roles exchanged. It follows that each list of increments has range at most $4S/N$, and $|A_h-B'_h|\le6S/N$.

Extend $A$ by $A_{i+N}=A_i+A_N$. Its $N$ cyclic increments of length $h$ have average $\alpha h$. Every nonwrapping one differs from $A_h$ by at most $4S/N$. A wrapping increment splits into lengths $a$ and $h-a$. Its first part differs from $A_a$ by at most $4S/N$, and the second part is $A_{h-a}$, differing from $A_h-A_a$ by at most $4S/N$. Thus
$$
             |A_h-\alpha h|\le8S/N,\qquad |B'_h-\alpha h|\le14S/N .
$$
For a longer $h$ split it into two short lengths. The second increment costs at most $4S/N$ more than its counterpart at zero. Hence the error in either list is at most $32S/N$, proving the claim since $S\ge N$.

We have obtained at least $NW/66$ distinct pairs. Keep one representative per pair that admits a nonreturn $x_{e_j}\ne x_{s_i}$, choosing that occurrence. If there is any return at all, its launch lies on one cycle of least period $p>2$ because $x_{4N}\notin\{1,2\}$. A return length must be a multiple of $p$, and there is just one return count at each such length. Among $2N+1$ consecutive even lengths at most $N+1$ are multiples. Thus at least $N$ different pairs survive and at most $N+1$ are lost. The survivors number at least $NW/198$.

Discard also pairs with $|2^t-3^q|<\max(2^t,3^q)2^{-N/10}$. There is at most one such count at a given length. The ratios $3^q/2^t$ of two such pairs differ multiplicatively from each other by at most $8\cdot 2^{-N/10}$ relative error. If the larger length exceeds the smaller by $u$, the ratio of ratios is $3^v/2^u$. For large $N$ we must have $v\ge0$, and its distance from one is at least $2^{-u}$. This forces $u\ge N/10-3$, leaving only $O(1)$ discarded pairs. Retain at least $NW/220$.

## 2. Large surviving denominators

The exact identity is
$$
  D_{ij}=\frac{|2^t-3^q|}{\gcd(2^t-3^q,x_{e_j}-x_{s_i})}.
$$
Here $s_i\le t$. As in [Denominators §1](DENOMINATORS.md#1-a-denominator-that-survives-cancellation), the elementary growth bound gives
$$
 |x_{e_j}-x_{s_i}|\le(x+2)2^{-2t/5}\max(2^t,3^q).
$$
For every retained pair, $\log_2 D_{ij}\ge 2t/5-N/10-\log_2(x+2)\ge N$. Every raw difference has at most $16N$ bits in logarithmic size. Thus the sum of logs on the chosen representatives is at least $N^2W/220$. The product of all the distinct raw differences, in absolute value, clears every denominator even before discards. This gives the upper bound $B\ll N^2W$.

## 3. Reuse of prime powers in two dimensions

For a prime power $p^a$ occurring in the retained denominators take the set of its clock pairs. Give the layer weight $\log_2 p$ and count all exponents from one up to the largest valuation separately. All primes are coprime to six, since a word with zero odd count has denominator one and every other raw difference is coprime to six.

If there are at least two occurrences, choose a pair of them at minimum distance $g$ in the maximum norm. Orient their difference $(u,v)$ so $u\ge0$. The congruences $2^t\equiv3^q\pmod{p^a}$ imply
$$
            p^a\mid 2^u3^{\max(-v,0)}-3^{\max(v,0)}.
$$
This is nonzero by unique factorization and has absolute value at most $6^g$. Assign the layer to just one such difference. The total assigned weight at any fixed $(u,v)$ is therefore at most $3g$.

At each $g$ there are at most $20\min(g,W)$ eligible differences. Indeed $\max(u,|v|)=g$ gives at most $4g+1$ choices before using the strip. With $|v-\alpha u/2|\le4W$ there are at most $8W+1$ at $u=g$. On $v=g$ we need $u\ge g-4W$, and $v=-g$ requires $g\le4W$, since $0\le\alpha/2\le1$.

For $1\le g\le N$, the number of occurrences of a layer with separation at least $g$ is at most
$$
 (1+8N/g)(2+4W/g)\le36(N/g)(1+W/g).
$$
Partition the length axis into intervals of width $g/2$. In each interval the counts are separated by at least $g$ and have range at most $4W+g/2$. This is a packing argument on clock pairs, which is why we retained just one representative per pair.

The contribution to the sum of logs from layers of minimum distance at most $G\le N$, **with all their occurrences included**, is now at most
$$
 \sum_{g\le G} 3g\cdot20\min(g,W)\cdot36(N/g)(1+W/g)
                    \le4320 G N W .
$$
For $G=\lfloor N/10^7\rfloor$ this is below $N^2W/440$. Every remaining layer, including a singleton, occurs only $O(1)$ times by the same packing estimate and $W\le2N+1$. Summing their weights without multiplicities proves $B\gg N^2W$. Finally the [column maximum argument](DENOMINATORS.md#3-from-common-denominator-size-to-rank), with row log sums at most $16N$, gives $r\gg NW$. The constants have not been optimized.

## Finite checks

[check_blocks.py](check_blocks.py) tests the near-additivity estimate on pairs of finite increment strings. On small sets of genuine launches it checks all denominator identities, the assignments of shared prime powers to two-dimensional differences, and the rank comparison. This is separate from the asymptotic estimates.
