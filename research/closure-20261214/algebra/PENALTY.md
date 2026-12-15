# Every inverse path has large losses on a positive density of horizons

**Proposed written theorem.** Use [CAP](CAP.md) with its dependencies and the bounded-gap construction of [TWIN](TWIN.md). We also allow an unbounded alphabet, using [PR 231, UNIVERSAL (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md) in place of CAP. This is an almost-everywhere theorem on the trits. It supplies no such conclusion at any specified ordinary integer.

Take an integer $B\ge150$ or $B=\infty$. From a ternary unit y let $t_n(y)$ be the minimum total of n inverse gaps in $[1,B]$ staying on the units. The map of gap g is $y\mapsto(2^g y-1)/3$. For an infinite legal inverse path write $T_j=g_1+\dots+g_j$. For some absolute C, for each integer $L\ge1$ there is a set $E_{B,L}$ of trit units with
$$
               \dim_H E_{B,L}\le 1-\exp(-CL)
$$
such that outside it one has
$$
     \boxed{\quad
      \liminf_{n\to\infty}\ 
         \inf_{\text{all paths from }y}
         \frac1n\#\{1\le j\le n:T_j-t_j(y)\ge L\}
                        \ \ge\ \exp(-CL).
     \quad}                                                        \tag{1}
$$
The trit metric gives a cylinder of depth n diameter $3^{-n}$. Thus at almost every unit (1) holds simultaneously for all these caps and thresholds. Each fixed tolerance for **all-time** additive optimality places a root in a set of strictly smaller dimension. The same estimates hold if the finite minima allow a terminal nonunit, since this can only decrease the minima. The comparison is always against the same cap as the paths.

## 1. Optimal frequencies

Write $P(g)=z^g/Z$ on $1\le g\le B$ with $Z=\sum z^g$, choosing z in $(1/4,1/2)$ so P has entropy $\log3$. All logs are natural. Existence and uniqueness follow from the strict entropy increase with z, whose derivative is $-(\log z)\operatorname{Var}_P(g)/z$. At $1/4$ even the full geometric law has smaller entropy, and at $1/2$ the law truncated at four already has larger entropy. At fixed z the entropy increases with the cap since adding an atom smaller than all the others and renormalizing decreases every proper initial probability sum in decreasing order.

Let $a=\sum g P(g)$. At every unit,
$$
                     t_n(y)\le(a+o(1))n .                          \tag{2}
$$
For finite B this follows by taking the iid stationary law of P in CAP (1). For the infinite alphabet $1/a$ is the entropy threshold of UNIVERSAL. The matching almost-everywhere lower bound follows since any word of total at most $(a-\delta)n$ has product probability at least $3^{-n} z^{-\delta n}$, while its legal target class has trit depth n. Sum over such words and apply Borel–Cantelli.

## 2. A forcing pattern

For each L there is an inverse gap pattern P* of length m and total cost at most $C_1 L$, with all gaps at most 150, and an index $1\le j_*\le m$ such that
$$
       (g_{i+1},\ldots,g_{i+m})=P^*
                 \quad\Longrightarrow\quad
                      T_{i+j_*}-t_{i+j_*}(y)\ge L.                \tag{3}
$$
Use the long witness $1^{20N}v$ of TWIN, reading it from the endpoint back to its odd launch as gaps. Take $j_*=q(w)$ for the short benchmark w. Its last N bits v have $q(w)-K$ odd departures. So the first $j_*$ inverse gaps of this long witness use $N+K$ bits. At the same target w supplies $j_*$ legal inverse gaps of cost N. In fact for **any** occurrence of the long pattern, its starting trit is specified modulo $3^m$, with $m=20N+q(v)>q(w)$. This suffices to make w legal with a unit terminal by the trit check in TWIN §5. At date i we can therefore retain the preceding i gaps and use w instead. Choosing $K\ge L$ with $K=O(L)$ gives (3), using $N=O(K)$. The short witness works under the same cap.

In particular this pattern is an obstruction even if optimizing under a bounded alphabet. For an unbounded alphabet alone, a single sufficiently expensive gap would suffice.

## 3. Removing exceptional targets

Put $p=P^{\otimes m}(P^*)$. Since $z>1/4$ and $Z\le1$, we have $p\ge\exp(-C_2 L)$. Among n-gap words test only the disjoint occurrences in the $\lfloor n/m\rfloor$ successive full m-blocks. For $n\ge2m$ the product law assigns probability at most
$$
                      \exp(-pn/(16m))
$$
to fewer than $pn/(4m)$ successes by the lower binomial tail. Take $\delta=p/(64m)$. A word of total cost at most $(a+\delta)n$ has probability at least $3^{-n}z^{\delta n}$. Thus there are at most
$$
                    3^n\exp(-pn/(32m))
$$
such words with too few successes. Each word determines the first n trits of every possible target, by composing its forward gap maps. Define $E_{B,L}$ to be the limsup of those cylinders. Summation in the trit metric gives dimension at most $1-p/(32m\log3)$.

Outside this set all sufficiently long prefixes with the indicated cost upper bound have the required occurrences, uniformly over paths. At a large horizon n consider any path. If every $j\in[\lceil n/2\rceil,n]$ has loss at least L, the desired bound already holds. Otherwise take a j there with smaller loss. By (2) its prefix costs at most $(a+\delta)j$ for large n. By (3) the disjoint occurrences therefore give at least $pj/(4m)\ge pn/(8m)$ distinct dates with loss at least L. Absorbing the factor m into the absolute exponential proves (1).

This statement permits paths of asymptotically optimal speed. A positive frequency of fixed additive losses is compatible with a mean loss per elapsed step tending to zero. Excluding a bounded-loss path at a positive ordinary target would require an additional argument.

