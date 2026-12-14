# The integer dynamics of the positive increments

**Proposed written theorem.** [LINEAR](LINEAR.md) splits a trace into individual persistent increments. Keeping all ties gives a single sequence of positive odd numbers prime to three for each escaping component, and a cyclic sequence for every extra cycle. The transitions come with restrictions involving the exact powers of three in the ties. These rules exclude some natural compressions of the problem. I do not prove nonexistence of the sequences.

Use the shortcut $T$ and the odd map $S(x)=(3x+1)/2^{v_2(3x+1)}$. Let $Q_n(x)$ count odd departures in $n$ shortcut steps. Write
$$
             H_n(y)=\min_{T^n x=y} 3^{Q_n(x)} x,\qquad H_0(y)=y.
$$
Thus $L_n(y)=\log(2^ny/H_n(y))$ and a positive increment at depth $n$ means $H_n(y)<2H_{n-1}(y)$. Call such a depth a record. Every minimizer at a record is odd, since the path from an even origin drops the first step without changing the cost. All minimizers have the same part prime to three
$$
         s=H_n(y)/3^{v_3(H_n(y))}.
$$
Let $V$ be the set of $v\ge0$ for which $3^vs$ is a minimizing origin. Record both $\ell=\min V$ and $r=\max V$. Intermediate exponents are not assumed to occur.

## Adjacent records

Read two **consecutive** records in the forward direction, from deeper to shallower. Take their depths to be $n,n-d$ with data $(s,V,\ell,r)$ and $(s',V',\ell',r')$. Put
$$
           K=v_3(H_n(y))-v_3(H_{n-d}(y)).
$$
Then $d,K\ge1$ and the following hold.
$$
\begin{gathered}
           2^d s'=3^K s+b,\qquad
           1\le b\le3^{K-1-r},\qquad b\ \text{odd},\quad 3\nmid b,\\
           I_n(y)=\log\left(1+\frac{b}{3^K s}\right),\qquad K\ge1+r.     \tag{1}
\end{gathered}
$$

In particular $K$ is a **difference of trit valuations**, not a prescribed number of odd steps in the first $d$ positions. There are three possibilities.

* If $\ell'=0$ and $b=1$, then $K=1+r$ and $S(3^rs)=s'$ with exact valuation $d\in\{1,2\}$.
* If $\ell'=0$ and $b>1$, then $b\ge5$, $K\ge3+r$ and $d\le2$. Thus $s'>(27/4)3^rs$. A switch here produces a substantial rise in a single transition.
* If $\ell'>0$, then $K\ge2+r$. In particular the difference in **actual** total odd counts of paths from $3^rs$ and $3^{r'}s'$ is $K-r+r'\ge3$. Every gap $d>2$ is in this case.

For both cases with $\ell'=0$, $s'\equiv2\bmod3$ forces $d=1$. If there is just one origin per record and every transition is of the first type, all the origins with a predecessor record are units. On that part of the chain the transitions are ordinary $S$ steps of valuation one or two.

**Proof.** There is no intervening record, so $H_{n-1}=2^{d-1}H_{n-d}$. The argument bounding increments in LINEAR works for **any** maximizing path. Applied to the origin $3^r s$ it gives
$$
       0<2^d s'-3^K s\le3^{K-1-r}.
$$
If $K\le0$, multiplication by $3^{-K}$ gives an impossible positive integer at most $1/3$. So $K\ge1$ and the difference is an integer $b$, odd and prime to three by the left expression. This proves (1).

If $\ell'=0$, the origin $s'$ can be extended backwards by one odd departure followed by $a-1$ even departures where $a=1$ for $s'\equiv2\bmod3$ and $a=2$ otherwise. This strictly increases the cost at depth $n-d+a$, hence $d\le a$. When $b=1$ the identity in (1) means the odd number $3^{K-1}s$ goes to $s'$ by one odd step followed by $d-1$ even steps. The resulting full path is minimizing because its weighted origin is $3^K s$ times the old power of three in $H_{n-d}$. Hence $r\ge K-1$, giving equality. When $b>1$, its first possibility is 5, proving the second case.

If $K=1+r$, (1) forces $b=1$. Starting at $3^rs$, the first $d$ steps therefore lead to $s'$ with exactly one odd departure. The remaining path attains $H_{n-d}$, as its weighted origin equals $H_n/3^K$. Thus $\ell'=0$. This proves the last assertion by contraposition. $\square$

## Persistent sequences

For an escaping component use the date coordinates and drops $M_j-M_{j+1}$ of [LINEAR, (6)](LINEAR.md). Put a record at every integer $j$ with positive drop. In order of increasing $j$ this gives an infinite sequence to the right, possibly with a first term. The origin set at each such date consists of **all** $x$ of date $j$ with $W(x)=M_j$. It is finite, by the bounded-site argument there. Every fixed finite consecutive list is realized, with exactly those origin sets, by consecutive records at a sufficiently far endpoint along a common ray. In fact the maximizers meet that endpoint by then. A positive-depth candidate of date $j$ and cost $M_j-W(y)$ must itself have $W(x)=M_j$. Between two fixed dates the zero drops are eventually zero increments as well. Thus (1) and all the transition conditions hold. In particular no choice of tie-breaking is needed for $K$ or $b$, since $e^{I_n(y)}=2^ds'/(3^K s)$.

Writing $u_i$ for the drops, $K_i,d_i$ for the transitions, and $s_i$ for the units, one has along this sequence from any fixed record
$$
       \log(s_N/s_0)=\sum_{i<N}(K_i\log3-d_i\log2+u_i),\qquad
       \sum_{i\ge0} u_i<\infty .
$$
Consequently $\sum_{i<N} K_i\ge (\log_3 2)\sum_{i<N}d_i-O(1)$, without any speed assumption on the escape.

For an extra cycle of shortcut length $L$ and odd count $Q$, fix a cycle endpoint $y$. At all sufficiently large depths the last $L$ steps of every minimizing path follow the cycle, by the uniform simple-path bound in LINEAR. Hence $H_{n+L}(y)=3^Q H_n(y)$ and the origin sets repeat exactly. There is at least one record per period since the increments over one period sum to $\Delta=L\log2-Q\log3>0$. The resulting cyclic sequence obeys (1) and
$$
             \sum d_i=L,\qquad \sum K_i=Q,\qquad \sum u_i=\Delta.
$$
In particular at most $Q$ distinct record dates occur per period. The record origins need not have been assumed to lie on the cycle.

## Two finite cautions

Taking a greedy inverse step from a unit minimizing origin need not produce the next winning path. For example with endpoint $151877$, the depth-17 minimizing origin is $1011361$, a unit. At depth 19 the winner is $149831$ with $K=3,d=2,b=7$. The ordinary inverse from $1011361$ at gap two gives $1348481$, which loses. This is a finite example of the second case. A long delay need not satisfy $d\ge2K-1$ either. At endpoint $27218$ the depth-15 transition has $d=6$ and actual odd-count difference 5 for the maximizing origins used in the replay.

See [check_records.py](check_records.py) for exact integer checks of the claims on finite records and examples. The checks do not give an infinite record sequence.
