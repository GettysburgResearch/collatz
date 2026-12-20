# Building the full merger graph at the cost of distinct states

**PROPOSED.** Use $T(2z)=z,\ T(2z+1)=3z+2$. Let $x_i$ be a nonempty list of positive launches with deadlines $t_i$ given in binary or equal to $\infty$. Let $L$ be their total encoding length including the launches. Consider the directed graph
$$
  V=\{T^a x_i:0\le a\le t_i\},\qquad
  E=\{(T^a x_i,T^{a+1}x_i):0\le a<t_i\},\qquad
  U=|V|.
$$
Repeated states and edges are identified, even across dates and launches.

**Claim.** If $U$ is finite, the graph with all launch labels can be constructed in deterministic $\widetilde O(L+U)$ bit time on a multitape machine. The output uses **short identifiers**, with an exact launch and iterate index identifying each vertex, rather than writing every integer in full. It permits enormous repeated suffixes and arbitrary finite cycles. A supplied positive budget $B$ also permits the unconditional decision
$$
                          U\le B
$$
in deterministic $\widetilde O(L+B)$ bit time, on every input including infinite unions. When $U\le B$ return the complete graph; otherwise one can return a prefix graph containing more than $B$ distinct vertices. The budget is a number of states, not its binary length.

No logarithmic forms bound is needed for these assertions. They use [the exact labels for a list of finite prefixes](LABELS.md). Adding [the order algorithm](ORDER.md) once gives the full order of the distinct heights in the same soft bound, using the additional inputs of that proof.

## 1. Doubling from sinks

Let the scale $d$ start at one. Store one path prefix per launch, initially through date $\min(1,t_i)$. In later rounds the **stored** prefix for a launch may end before or after that launch's requested deadline. What matters is the union of all currently stored vertices and edges, called $G$. We maintain the following three invariants.

1. Each stored prefix is a true trajectory of length at most $d$ in steps.
2. Every stored vertex and edge belongs to the requested graph.
3. For **every** launch, all vertices and edges through date $\min(t_i,d)$ are already in $G$, even if the launch's own stored prefix is shorter.

Build $G$ from the stored lengths by [LABELS](LABELS.md), grouping occurrences and deduplicating edges by their labels. Extra lookahead in that computation is used for equality only. If a budget was supplied and $|G|>B$ in vertices, stop.

A sink of $G$ has no observed outgoing edge. From each original launch follow the current graph conceptually until reaching a sink $s$ at distance $a_i$, or entering a directed cycle in $G$. In the latter case there is nothing left to discover from that launch. For each sink set
$$
         e_s=\min\left(d,\ \max_{i\text{ reaching }s}(t_i-a_i)_+\right)
$$
with obvious conventions at infinity and for an empty maximum. If all $e_s$ vanish, return $G$. Otherwise, for each sink with $e_s>0$, choose **one** stored prefix ending there and extend it by $e_s$ steps. Such a prefix exists because a sink cannot occur strictly before a stored endpoint. Distinct sinks choose different prefixes. Replace $d$ by $2d$ and repeat.

The extensions are valid by determinism. For each positive $e_s$ a launch reaching $s$ still requires those $e_s$ steps, even if the prefix selected to represent $s$ came from another launch with a shorter deadline. All new edges therefore belong to the requested graph. Moreover $a_i\ge d$ whenever a launch needs any continuation from a sink, since otherwise invariant 3 already gives the outgoing edge there. The extra demand from that launch through $\min(t_i,2d)$ is at most both $d$ and its remaining budget. Its sink extension covers that demand. This proves all three invariants inductively, including when separate extensions join one another.

At termination every requested path either runs out of budget on the current graph or can be followed on a cycle forever. The graph is then complete.

## 2. Why the cost is proportional to the union size

For each positive extension choose a witnessing launch reaching that sink at distance at least $d$. Its observed path to the sink is simple because it cannot have previously entered a cycle. Witness paths to **different** sinks have disjoint vertex sets by outdegree at most one. Consequently
$$
       \sum_s e_s\ \le\ d\cdot\#\{s:e_s>0\}\ \le\ |G| .           \tag{1}
$$
A nonterminal round requires $d<|G|$. Thus for finite $U$ there are $O(\log(2+U))$ rounds, and the sum of stored prefix lengths even at the last round is $O(L+U\log(2+U))$. Rebuilding all labels from scratch each time costs only $\widetilde O(L+U)$. The number of first-round vertices is $O(L)$. With a budget, all rounds before the first overrun have $|G|\le B$, and the overrun adds at most $B$ further vertices by (1). A nonterminal round also requires $d<B$ before an overrun. These estimates prove the budget bound without assuming that the paths ever repeat.

To compute the sink distances, add a self-loop and mark distance zero at each sink temporarily. Store a one-step successor with length one elsewhere. Repeatedly compose the resulting jump with itself, adding distances, until it spans at least $|G|$ steps. A jump ending at a marked sink gives the exact distance. Any other endpoint implies no sink is reachable. This takes logarithmically many sorted joins on short records. Very long binary deadlines need only a scan to cap each at $|G|+d$ for this round, because all finite sink distances are less than $|G|$. One more grouping takes the maximum residual per sink. All identifiers can be computed anew each round. No path of an astronomical binary length needs to be unrolled when its union is small.

## 3. The unrestricted incoming test

Take **all** launches $1,\ldots,X$ with infinite deadlines. If their union is finite, $U\ge X$ and $L=O(X\log(2+X))$ can be absorbed in $\widetilde O(U)$. The graph is then successor-closed. One can find, for every represented state $v$, its true least positive ancestor
$$
                      m(v)=\min\{z>0:\exists j\ge0,\ T^jz=v\}
$$
at the same soft cost. Some supplied launch reaches $v$, so $m(v)\le X$. All candidates that can improve on it are included. This removes **both** competitor restrictions, on time and on launch, for the represented targets.

Write $S$ for the graph successor and $m_d(v)$ for the smallest supplied launch reaching $v$ at a date in $[0,d)$, with infinity on an empty set. Initialize $m_1$ at the launches. Use
$$
       m_{2d}(v)=\min\bigl(m_d(v),\min_{u:\,S^d u=v}m_d(u)\bigr).
$$
Sorted joins and grouping implement this together with successor doubling. At $d\ge U$, first occurrences have already been covered, so the answer is exact at every vertex. Since $m(Sv)\le m(v)$, one can find the first date on each path with a strictly smaller partner than its launch by binary lifting. For example, jump by descending powers of two while the endpoint's minimum remains at least the launch. If a smaller partner ever appears, it appears by date $U$.

With the ranks of [ORDER](ORDER.md), all first descent times are available too. Store for each $v$ the minimum rank at dates $1,\ldots,d$ on its orbit and the jump $S^d v$. The update to $2d$ combines two consecutive ranges. For each start jump by descending powers of two whenever the next range has minimum rank at least the starting rank. This finds the first strict drop, or certifies its absence after observing $U$ steps. These operations take $\widetilde O(U)$ time across all vertices by sorted joins.

This is an algorithmic version of the small [unlimited census](../growth/check_unlimited.py). It does not require a common known terminal cycle. For a mixture of deadlines the graph need not be successor-closed and the unrestricted conclusions do not follow.

## 4. Scope and replay

[check_union.py](check_union.py) compares the algorithm against direct set enumeration, including unequal deadlines, repeated cycles, very large binary deadlines, and exact budget tests. No asymptotic timing result is inferred from those runs.

An unbounded run of the procedure need not terminate if even one infinite-deadline trajectory escapes. A bound on $U$ for all inputs, even without this algorithm, would exclude escape. To settle convergence one would also have to exclude every nontrivial cycle. The computational improvement here changes the cost of handling known finite data, leaving those two mathematical issues open.
