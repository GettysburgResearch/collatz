# Sorting every state of many Collatz paths in nearly linear bit time

**PROPOSED.** The claim concerns exact total order, including ties. The algorithm uses [recursive affine evaluation](SEARCH.md#1-arithmetic-input-and-credit) and the [upper mantissa scan](LABELS.md#2-get-the-parity-strings-and-length-estimates). For its time bound it needs a classical lower bound for a fixed linear form in two logarithms. There is no convergence assumption. The most important checks are the consistency of the two clock offsets in §3 and the safe loss of large differences in §5.

Use $T(2z)=z,\ T(2z+1)=3z+2$. Given positive launches $x_i$ of bit lengths $n_i$ and finite nonnegative deadlines $t_i$, put $N=\sum_i(n_i+t_i)$. In deterministic $\widetilde O(N)$ bit time on a multitape Turing machine one can assign integer ranks to **all** occurrences $y_{ia}=T^a x_i$ for $0\le a\le t_i$ satisfying
$$
 \operatorname{rank}(i,a)\le\operatorname{rank}(j,b)
                          \quad\Longleftrightarrow\quad y_{ia}\le y_{jb}.
$$
Here $\widetilde O$ suppresses fixed powers of $\log(2+N)$. There are at most $N$ output records. Storing every state explicitly could require quadratic space. In particular one can compute every lower record on every path, first descents from *every date on each supplied path* within its remaining budget, and all finite merger classes. The simpler [label algorithm](LABELS.md) suffices for equalities alone.

The idea is to separate almost all comparisons by a leading approximation. The difficult case is many very large values indistinguishable in their leading digits. Rather than increasing precision to the full state lengths, we align those comparisons on **two integer clocks**, then propagate only local differences at successively finer scales.

## 1. Approximate clusters and length scales

Assume $N\ge1$. Compute the exact departure words through the deadlines in $\widetilde O(N)$ time by the fast arithmetic of [Elsenhans, §5.6](https://doi.org/10.1007/s40993-026-00811-5), as explained in [SEARCH](SEARCH.md). Write $\lambda=\log_2 3$.

Start with $p=32\lceil\log_2(N+2)\rceil+32$ and double $p$ on a failed clock-consistency test below. For each occurrence use the $p$-bit upper approximation $A$ of [LABELS §2](LABELS.md#2-get-the-parity-strings-and-length-estimates) using only the supplied trajectory. With $\epsilon=2^{-p/2}$,
$$
                       (1-\epsilon)A\le y\le A .
$$
Indeed $A/y\le \exp(N2^{1-p})\le1+\epsilon$ by this choice of $p$. The endpoints and intersections of these intervals need only $O(p+\log N)$-bit significands and binary exponents. Comparing exponents first avoids ever expanding a long string of zeros.

Sort the intervals by $A$ and form connected components under overlap, called clusters. Values in different clusters are strictly ordered. Within a cluster any two endpoints of any intervals have ratio between $(1-\epsilon)^N$ and $(1-\epsilon)^{-N}$, by a chain of overlaps. In particular their log heights differ by $O(N\epsilon)$ and their ratio in either direction is less than two.

For each cluster let $h$ be the largest power of two at most the minimum bit length of its integer approximations $A$. The actual bit lengths lie between $h-1$ and $2h$. If $h\le p/16$, the absolute error is less than one, so the integers $A$ are exact. For larger $h$ we now handle each scale separately.

## 2. Blocks and their clocks

Fix a high scale $h$ and let $R=h/4$, a power of two. On each trajectory partition the dates from zero into consecutive blocks of $R$ dates, truncating the last. Keep the blocks containing at least one occurrence assigned to this scale. These assigned occurrences are the **targets**. Each kept block has true bit lengths between $h/2$ and $3h$, since a step changes bit length by at most one. Use the exact state $z_B$ at the first date of each block $B$ and its departure word. At local date $s\in[0,R)$ write $q_B(s)$ for the count of odd departures before that date in this block.

These exact initial states fit the time bound. For a path present at a scale, the number of blocks times $R$ is at most $t_i+1+R=O(n_i+t_i)$ because $h\le n_i+t_i+1$. Scan the selected starts on that path, using exact recursive advances from one selected start to the next. The total numerical distance is at most $t_i$ at each scale, and the sum of the lengths of the starting values, including the original $x_i$, is $O(n_i+t_i)$. There are $O(\log(2+N))$ scales.

Assign to each block two integer offsets $a_B,b_B$. For every cluster insist that all its occurrences have the same ordered pair
$$
                     (a_B+s,\ b_B+q_B(s)).                         \tag{1}
$$
This is a system of prescribed differences on the block graph. For each cluster put edges from one of its occurrences to all the others, allowing loops and parallel edges between the blocks. An edge from $(B,s)$ to $(C,u)$ prescribes
$$
           (a_C-a_B,b_C-b_B)=(s-u,q_B(s)-q_C(u)).
$$
Offsets are computed independently in each connected component. Reject this $p$ and double it if any edge constraint fails. **After a successful test** all comparisons required within an approximate cluster concern exactly aligned clocks. No quantitative separation assumption is required in the remaining exact comparison algorithm.

## 3. Why logarithmic precision eventually passes

For any kept block,
$$
     \log_2 y_{B,s}
      =\log_2 z_B+\lambda q_B(s)-s+O(N2^{-h/2}) .
$$
Indeed each odd departure from $v$ contributes an extra $\log_2(1+1/(3v))$ and the bit length is at least $h/2$. Thus on an edge the error in expressing $\log_2 z_C-\log_2 z_B$ as $\lambda(b_C-b_B)-(a_C-a_B)$, using the prescribed differences, is $O(N\epsilon+N2^{-h/2})$.

Sum around a simple cycle of edges, reversing signs when needed. Denote the two sums of prescribed differences by $v,w$ respectively. Since the blocks at one scale number at most $N$ and each edge difference is $O(N)$,
$$
 |v|+|w|=O(N^2),\qquad
             |\lambda w-v|\ll N^2(\epsilon+2^{-h/2})
                                  \ll N^2 2^{-p/32}.              \tag{2}
$$
This includes cycles of length one or two. For nonzero integer pairs the left side is at least $(2+|w|+|v|)^{-C_0}$ for an absolute constant $C_0$. This is the fixed-$2,3$ consequence of [Matveev's linear forms theorem](https://doi.org/10.1070/IM2000v064n06ABEH000314), also used in [Full clocks §1](../growth/FULL_CLOCKS.md). Independence follows from unique factorization, and if either coefficient is zero the bound is elementary.

As soon as $p$ exceeds a sufficiently large constant times $\log(2+N)$, (2) forces both sums to be zero on every cycle at every active scale. Thus the system is consistent. The algorithm needs no explicit value of $C_0$. All attempts have $p=O(\log(2+N))$ and the number of doublings is bounded by an absolute constant. This proves that the arithmetic precision used in §1 stays logarithmic. It gives no useful small numerical bound on that constant.

## 4. Grouping the exact comparisons

Fix a component with consistent offsets and scale $h$. Partition each of the two clock axes into half-open intervals of length $R$ with endpoints integer multiples of $R$, including negative coordinates. A target belongs to a square of side $R$ according to (1). Each block contributes to at most two time intervals and at most two count intervals. Process each occupied square separately.

For a square $[a,a+R)\times[b,b+R)$ a participating block gives a row with an exact state at clock time $a$ and an initial count $p_i$. Here and below the row index $i$ is local to the square. If $a$ is inside the block, take the true state and count there, including the offset $b_B$. If $a<a_B$, prepend $a_B-a$ artificial even steps by multiplying the initial state by $2^{a_B-a}$, and keep count $b_B$ at $a$. These steps end at the true block start. No query uses a date after the end of the block, so missing trailing departure bits can be filled arbitrarily. Initial bit lengths are $O(R)$ and all these preparations cost $\widetilde O(R)$ per participating row.

Subdivide a square of side $r>1$ into four squares of side $r/2$, keeping only the target records in each. A row participates only if it has at least one target in the square. At a square $[a,a+r)\times[b,b+r)$ denote by $X_i$ the exact integer at the square's starting time on that row and by $p_i$ the count there. We may have $p_i<b$, but
$$
       b-r\le p_i<b+r,\qquad M=\max_i p_i,\qquad 0\le M-p_i\le2r ,
$$
because the row reaches a target within the square and the count increases by at most one per date. Conceptually let
$$
                              Z_i=3^{M-p_i} X_i .
$$
These integers can still be very large in small squares. We store their **exact order** and adjacent gaps up to $2^{16r}$, marking gaps greater than this as large. At the root, $r=R$, compute the $Z_i$ exactly and sort. They have $O(R)$ bits. At side one, all rows have their target at exactly the same time and count, so $Z_i=X_i$. The order and zeros among the gaps then solve all comparisons in that cell. All occurrences of a given original cluster go to the same cell by (1).

## 5. Passing only short differences to a child

In a parent square of side $r$, suppose the child time advances by $d=0$ or $r/2$. The child's initial counts $p_i'$ are obtained by counting the intervening departures, and $M'$ is their maximum over its own rows. For a participating row
$$
      2^d X_i'=3^{p_i'-p_i} X_i+C_i,\qquad 0\le C_i<3^d ,
$$
since the affine numerator of a word of length $d$ is bounded by the all-odd numerator $3^d-2^d$. Thus
$$
              Z_i'=2^{-d}\left(3^{M'-M} Z_i+
                                      3^{M'-p_i'}C_i\right).      \tag{3}
$$
All powers are manageable as $-2r\le M'-M\le r$ and $0\le M'-p_i'\le r$. A negative exponent in (3) denotes an exact rational coefficient common to all rows.

Split the parent's sorted list at its marked large gaps. For any two rows in different groups the old distance exceeds $2^{16r}$. The common coefficient of $Z_i$ in (3) is greater than $2^{-5r}$ and each additive term is less than $2^{3r}$. Their order therefore persists and their new distance is greater than $2^{11r}-2^{3r+1}>2^{8r}$, which is large even on the child's scale. This holds for any subset of rows retained in the child.

Within a parent group sum the known gaps to get each row's exact offset from the group's least value. These offsets have $O(r+\log(2+N))$ bits. Insert the offsets in place of $Z_i$ in (3), using the common denominator $2^d3^{\max(0,M-M')}$. This merely translates the whole group by a common amount. Sort surviving rows by parent group order and then by these exact numerators. Adjacent differences within a group divided by the common denominator are exact **integer** differences. Clip again at $2^{8r}$. Between different parent groups record a large gap.

All arithmetic on these short values costs $\widetilde O(r+\log(2+N))$ per row. For division first shift out $2^d$ and then multiply by the inverse of the odd divisor modulo a power of two larger than the numerator. The inverse of an odd $u$ is obtained by doubling precision with $v\mapsto v(2-uv)$ starting at $v=1$ modulo two. Exact divisibility makes the resulting residue the quotient. To compute $C_i$ from the intervening parity segment, concatenate subwords using
$$
               C(uv)=3^{|v|_1} C(u)+2^{|u|} C(v).
$$
Divide and conquer gives $\widetilde O(r)$ bit time with [fast integer multiplication](https://annals.math.princeton.edu/2021/193-2/p04). This calculation requires no full child state.

## 6. Work accounting

At side $r$ each original block of $R$ dates meets at most $R/r+2$ intervals on the time axis. Within one of these its count increases by at most $r-1$, so at most two count intervals are occupied. Thus this block contributes $O(R/r)$ rows at that level, each costing $\widetilde O(r)$ including its departure segment. The total over all levels is $\widetilde O(R)$ per block and $\widetilde O(N)$ across scales. Target records can be kept separately with short identifiers and routed by sorted joins. At the leaves sort target records by original cluster, then by the exact local rank in their cell, identifying ties. This gives the global order.

For completeness the offset step also has a tape implementation. Form a spanning forest with distinct edge identifiers. In each round each nonisolated component chooses its smallest outgoing edge. Orient these choices toward their chosen neighbors. The only directed cycles are reciprocal choices of one edge, since identifiers would otherwise strictly decrease around a cycle. Break each reciprocal choice at one endpoint, forming a rooted forest. By repeated pointer doubling, summing the signed pair differences, compute the offset to each root. Contract these trees, adjusting differences on remaining edges. Every active component combined at least two old components, so there are $O(\log(2+N))$ rounds. Isolated components can finish immediately. Every original offset to its new root comes from a path in the selected forest, so all numbers have $O(\log(2+N))$ bits even in an inconsistent instance. Check all original edges at the end, including loops. Minimum choices, pointer doubling and contractions use only sorts and joins on logarithmic records. This construction is independent of the precision argument.

Variable-length tape records at fixed scale and level can be padded to their common bit budget before sorting. Keeping large state values only at block starts and the largest squares is essential. A separate exact comparison by recomputing both states at each tied pair would not have this cost bound.

## 7. Limits and replay

Lower records follow by scanning ranks in time order. For the next strictly smaller rank at every date of a trajectory, scan backwards with a stack, removing all entries whose rank is at least the current rank, reading the new top if present, then pushing the current record. Each record is pushed and removed at most once. No result here rules out an exceptionally long first descent or predicts the fate of a fixed launch from a short time interval.

[check_order.py](check_order.py) replays the construction against direct integer sorting. The implementation uses ordinary in-memory grouping for the graph and sorting steps. Additional tests directly exercise (3), large clipped gaps and negative shifts of the count normalization. These checks are finite and do not establish the asymptotic estimate.
