# An exact table of all finite mergers in nearly linear expected time

**PROPOSED.** Consider any nonempty finite list of positive binary launches $x_i$, lengths $n_i$, and nonnegative shortcut deadlines $t_i$. Put $N=\sum_i(n_i+t_i)$. Use $T(2z)=z,\ T(2z+1)=3z+2$.

**Claim.** A Las Vegas algorithm on a multitape Turing machine produces labels of $O(\log(2+N))$ bits satisfying, simultaneously,
$$
       L(i,a)=L(j,b)\quad\Longleftrightarrow\quad
       T^a x_i=T^b x_j
       \quad(0\le a\le t_i,\ 0\le b\le t_j)
$$
in expected $\widetilde O(N)$ bit time. Every accepted table is exact. The random choice only affects how many attempts are made. In particular, some **one odd modulus** of logarithmic bit length certifies all these equalities and inequalities, with deterministic verification in $\widetilde O(N)$ bit time.

For a deterministic algorithm using extra future departures see [the length and parity construction](LABELS.md). Here the only observed departure bits are inside the supplied ranges.\n\nThe output is one label per occurrence, at most $N$ labels in trajectory order. It can represent quadratically many equal pairs without listing every pair. The time bound uses the numerical deadlines. It covers asynchronous meetings and repeated states, with no prediction about dates outside the supplied ranges.

## 1. One candidate table

Choose an odd integer $p\ge3$ of $O(\log(2+N))$ bits. The proposed labels are the actual states modulo $p$. Obtain all departure bits for each trajectory by [recursive affine evaluation](SEARCH.md#1-arithmetic-input-and-credit). This is the fast polynomial construction of [Elsenhans, §5.6](https://doi.org/10.1007/s40993-026-00811-5). Then scan the bits $w$ in chronological order, updating the label by
$$
                v\ \longmapsto\ (3^w v+w)\,2^{-1}\pmod p.
$$
This uses the **actual branch** $w$, never the parity of the residue. No primality condition is needed. The initial residues are obtainable by a binary scan. Total cost so far is $\widetilde O(N)$, with at most $N$ records containing launch index, date, label, neighboring labels where present and start/end flags.

A mismatch of labels proves inequality. A match still needs checking. Join all occurrences of each label as one proposed graph vertex. Give it all observed directed edges to the next labels, counting any parallel copies once. Reject if there are two distinct outgoing neighbors at any vertex. Equal states must have the same successor whenever a successor is observed. Vertices of outdegree zero are allowed.

Call a vertex an **event** if it is used at any start or endpoint, or has at least two distinct incoming neighbors. Between consecutive event dates on one trajectory, the start label determines the entire sequence up to and including the next event label. This follows from the outdegree bound and the rule that every endpoint is an event. For every event with an outgoing edge, store one such segment as the triple $(u,v,d)$ of starting label, next event label and positive length. A segment may end at its own start. The sum of these lengths is at most $\sum_i t_i$ because each retained segment is selected from the disjoint partition of the observed transitions by consecutive event dates.

## 2. How to certify a table

Choose one occurrence per event as its representative. Compute its **full integer value** $V(u)$ from the input. Scan each trajectory's selected dates in increasing order and advance from the preceding selected date or the launch by the exact block algorithm of [SEARCH](SEARCH.md). Reject the modulus as soon as the sum of the bit lengths of these representatives exceeds $6N$. The cap is justified in §3. Require both of the following.

* Every start $x_i$ equals $V(u)$ at its label $u$.
* For every saved triple, $T^d V(u)=V(v)$ exactly.

If all checks pass, then on each supplied trajectory every event occurrence has its assigned value, by induction along the consecutive event dates. For a **non-event** all occurrences have a predecessor and all predecessors have the same label, by indegree one. Given two occurrences at that label, trace their labels backward until reaching an event. This must happen by reaching a start if necessary, and must be simultaneous since event status is a property of the label. The two occurrences therefore have equal values by forward determinism from that event. This proves exactness of all equal-label claims. Together with the modular check it proves the biconditional.

### Cost on every attempt

Sort records by label to check neighbors and mark events and representatives. Sort back by trajectory and date to obtain the saved triples and full representatives. Deduplicate the triples by source label, checking agreement. Merge sorted records by label to perform the joins with full values.

For representative extraction the sum of all numerical advances is at most $\sum_i t_i$. The sum of the bit lengths at the **beginnings** of these advances is at most $\sum_i n_i+6N$ before rejection, because each selected value is used to begin at most one further advance. Even a final over-budget call therefore costs $\widetilde O(N)$ within the total. For triple checks each source value begins just one advance. The sum of source lengths is at most $6N$, the sum of advances is at most $N$, and hence the sum of result lengths is at most $7N$ by $T(z)\le2z$. Compare these results and the original launches to assigned target values by sorting the candidate values under their target labels. When a label is repeated, compare lengths before rescanning a target, so that rescan costs are charged to the candidate lengths. Variable-length records with logarithmic headers can use sequential merge sorts on fixed tapes in $\widetilde O(N)$ total bit time. These bounds apply even if the proposed graph is wrong.

## 3. Why genuine tables fit in the cap

Suppose $p$ distinguishes all distinct states. Each graph vertex now corresponds to a true value with bit length $l(v)$. Along any edge $u\to v$,
$$
                         l(v)\le l(u)+1 .
$$
The total lengths of distinct start and end vertices are at most $N$ each. The issue is the extra cost of branch vertices. Charging every branch the longest input length could give quadratic cost.

In each weak component remove one edge on its directed cycle if there is a cycle. There is at most one such cycle because outdegree is at most one. Let $D$ be the set of targets of removed edges. Then $\sum_{v\in D} l(v)\le N$, since each such value occurs in a supplied trajectory, has bit length at most that trajectory's $n_i+t_i$, and trajectories in different components are disjoint as lists of occurrences.

The resulting acyclic graph has sources among starts and $D$. At every nonsource choose a single incoming edge. The chosen edges partition the vertices into disjoint directed paths, possibly single vertices, starting at the sources. Any unchosen edge leaves the last vertex of such a path because outdegree is at most one. Append it to that path, allowing the appended endpoint to belong to a different path. Each edge is now used once. The sum of the initial lengths of these paths is at most $2N$ and the total edge count at most $N$.

At every vertex with at least two incoming edges in the acyclic graph, some unchosen edge arrives. Select one. These selected arrivals end distinct extended paths. Their total endpoint lengths are therefore at most $2N+N=3N$. Any original branch which lost that status lies in $D$, adding at most $N$. Thus all original branch vertices cost at most $4N$. Including starts and ends gives the asserted $6N$ bound. This also covers a cycle with only one observed start, paths beginning inside others, duplicated inputs and zero deadlines.

## 4. Randomness and certificate length

Take $B=2^{8\lceil\log_2(N+2)\rceil}$ and sample uniformly among the odd positive integers below $B$, retrying on 1 or rejection. The algorithm does not test primality. At most $N^3$ primes divide a nonzero difference between two observed states. There are at most $N^2$ pairs and every state has bit length at most $N$.

For completeness, at least $B/(2\log_2 B)$ primes are at most $B$. Indeed
$$
            2^B/(B+1)\le \binom B{B/2}\le B^{\pi(B)} .
$$
For the upper bound each prime contributes at most $B$, since its exponent is a sum of at most $\lfloor\log_p B\rfloor$ floor differences each at most one. The lower bound uses the largest binomial coefficient. With the chosen $B$, discarding 2 and the bad primes still leaves at least $B/(4\log_2 B)$ primes. Every remaining prime passes. Hence $O(\log(2+N))$ independent attempts suffice in expectation. There is no error probability on acceptance.

A successful $p$ alone suffices as a certificate since the verifier rebuilds the table and checks it as above. An unlucky modulus only yields a failed certificate, and other choices remain possible. For a single pair or one cycle test, [ordered block search](SEARCH.md) already gives deterministic nearly linear time.

## 5. What the table can answer

For every pair of launches, the label lists identify all intersections within their deadlines. For a fixed candidate set with one deadline per launch, a scan sorted by label also gives the least observed launch reaching each state, then each launch's first observed meeting with a smaller partner. These are finite tests. Any assertion about **all** smaller launches at **unbounded** competitor times would require a separate argument like the counting work in [TAIL](../growth/TAIL.md).

[check_batch.py](check_batch.py) uses in-memory dictionaries to replay the certificate logic against all exact states on finite examples. It deliberately tries unsuitable small moduli and checks accepted composite moduli too. The implementation is a correctness test, not a multitape benchmark.

The replay compares acceptance with injectivity on the exact state set in 10,845 trials. Of these, 3,595 pass. The other rejections split into 6,785 inconsistent successors, 79 inconsistent launches and 386 failed segment checks. A fixed large prime can be a poor choice. In the power-of-two family the moduli $2^{61}-1$ and $3(2^{61}-1)$ both collide, since the latter divides $2^{122}-1$. Every accepted table still requires exact comparisons.
