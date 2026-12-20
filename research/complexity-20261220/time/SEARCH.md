# Exact first descent, finite mergers and first repetitions in nearly linear bit time

**PROPOSED.** Use $T(2z)=z,\ T(2z+1)=3z+2$. Let $x$ be a positive $n$-bit integer and $t$ a nonnegative finite shortcut horizon. Write $\widetilde O(N)$ for $O(N\log^C(2+N))$ bit time for some fixed $C$. No typicality, convergence or number-theoretic separation premise is required.

On a deterministic **multitape** Turing machine each of the following tasks admits time $\widetilde O(n+t)$.

* Compute the endpoint $T^t x$, all $t$ departure bits in order, and the minimum and maximum heights and dates through $t$.
* Find the **first strict descent**, or report none through $t$. The same holds for the first hit of 1.
* List, count or find the first dates in a given integer interval, adding the bit lengths of its two endpoints to the size bound. In particular this includes exact membership of a specified height.
* Find the first repeated state through $t$, if any, and in this case the start and primitive period of the resulting cycle.

For a second positive $b$-bit integer $y$ with horizon $u$, find whether
$$
                  T^i x=T^j y,\qquad 0\le i\le t,\quad 0\le j\le u ,
$$
and if so the lexicographically first such pair, in $\widetilde O(n+t+b+u)$ bit time. The two dates can be different.

Time is measured in the **numerical** horizons, even if supplied in binary. This improves on materializing and repeatedly scanning every full state. It still allows linear work in the number of steps and does not bound when a future descent or meeting happens. The [quadratic transport lower bound](TRANSPORT.md) is for one tape with one head, which cannot make the independent scans used here.

## 1. Arithmetic input and credit

The recursive arithmetic comes from [Andreas-Stephan Elsenhans, *Numerical verification of the Collatz conjecture for billion digit random numbers*, especially §5.6](https://doi.org/10.1007/s40993-026-00811-5). The use here of his fast standard-polynomial computation is on a supplied finite interval. A hypothesis about how long it takes to reach 1 is unnecessary for that problem. The additional steps below order **all** states inside each interval, search that order and then use determinism to test finite merger and repetition. For integer multiplication the [Harvey–van der Hoeven theorem](https://annals.math.princeton.edu/2021/193-2/p04) suffices.

For any $m\ge0$ the triple $(T^m z,Q_m(z),w_m(z))$ consists of the endpoint, the count of odd departures and the $m$-bit departure word, first departure in the low digit. Allow zero for internal residue calculations. For $z=r+2^m h$ with $0\le r<2^m$, only the endpoint changes relative to $r$, by $3^{Q_m(r)}h$. This follows by induction since the high term retains a factor of two before each departure.

For $m\ge2$ split into lengths $a=\lfloor m/2\rfloor$ and $d=m-a$. Recursively compute the first triple on $z\bmod 2^a$, lift its endpoint to $Z=T^a z$, then compute the second triple on $Z\bmod 2^d$ and lift its endpoint to $T^m z$. Sum the counts and concatenate the words. The two calls use only $a$ and $d$ input bits, respectively. At recursive nodes of length $m$ the arithmetic has $O(m)$ bits, by $T(v)\le2v$ on nonnegative integers. Powers of three can use repeated squaring. Thus each recursion level costs $\widetilde O(m)$ at total length $m$, and an initial argument of bit length $l$ gives total time $\widetilde O(l+m)$. Fixed tapes suffice by keeping suspended values on a stack, with linear scanning cost per arithmetic node aside from the multiplication and powering routines.

## 2. A whole block has a known order

At a current positive value $z$ of bit length $l$ use a block of length
$$
          m=\min(\text{remaining steps},\ \max(1,\lfloor(l-1)/2\rfloor)).
$$
Assume $m>0$. Write $q_j=Q_j(z)$ and $s_j=3^{q_j}2^{-j}$. The surprising convenience is
$$
        T^i z<T^j z \quad\Longleftrightarrow\quad s_i<s_j
                       \qquad (0\le i,j\le m).                    \tag{1}
$$
Indeed the multipliers are pairwise distinct by unique factorization. After multiplication by $2^m$ they are integers, giving separation at least $2^{-m}$. The additive error $T^j z-s_jz$ belongs to $[0,(3/2)^m-1]$, by iterating the larger affine branch on that error. For $l\ge3$ we have $z\ge2^{2m}$, so the separation on multiplying by $z$ is at least $2^m$, larger than the whole error range. For $l<3$ the only positive length is one and the order is immediate. This proof uses the **common** denominator $2^m$ and works even on an interval that rises and falls many times.

## 3. Sort the multipliers in nearly linear time

A comparison by individually forming $3^{q_j}$ at every date could be quadratic. Instead find a positive rational $A/D$ with $O(\log(2+m))$-bit numerator and denominator on the same side as $\lambda=\log_2 3$ of **every** rational $p/q$ with $1\le q\le m$. Then
$$
                     A q_j-Dj
$$
sorts the block exactly, since differences of counts have absolute value at most $m$.

Here is a construction which does not assume estimates for irrationality measures. Set $M=8m^2$. Find $K$ with
$$
              K/M<\lambda<(K+2)/M .
$$
For example, take the floor after multiplying a lower approximation with error below $1/M$ by $M$. To enclose $\ln v$ for $v=2,3$, take $w=(v-1)/(v+1)$ and sum $2\sum_{j<h}w^{2j+1}/(2j+1)$ with remainder between zero and $2w^{2h+1}/((2h+1)(1-w^2))$. This is the integral of a geometric series. Taking ratios of the rational bounds works in $\operatorname{polylog}(2+m)$ time since $w\le1/2$ and $h=O(\log(2+m))$ suffices. The exact logarithm ratio is irrational by unique factorization.

The closed interval with those endpoints has length less than $1/m^2$. Hence at most one distinct rational with denominator at most $m$ lies in it, by cross multiplication. Scan the $m$ denominators using small integer arithmetic. If none occurs use the midpoint. If $p/q$ occurs, determine its side by a **single** exact comparison of $3^q$ and $2^p$ and choose the midpoint of the part containing $\lambda$. These midpoints have denominator at most $2Mm$. This step protects even an unusually close rational approximation at a large block size.

Scan the departure word once to accumulate $q_j$ and make the records $(A q_j-Dj,j)$. A multitape merge sort on these logarithmic-length records costs $\widetilde O(m)$. The resulting list of dates is sorted by actual height by (1).

## 4. Search with exact comparisons

Use dates $1,\ldots,m$ in each block, processing date zero once separately. For a threshold $B$, binary search the sorted list for the first height at least $B$. To compare one date $j$, evaluate the exact integer $T^j z$ by §1. Even a full scan of the sorted list at each probe costs only $\widetilde O(m)$ for the logarithmic number of probes. A fixed number of thresholds therefore costs $\widetilde O(l+m)$ for the block, apart from reading the thresholds themselves. Precompute their lengths once. Compare lengths first, scanning a threshold only when lengths agree, so every such rescan costs $O(l+m)$. Minimum and maximum also use only two probes. To find first visits take the smallest time index among the selected records. If listing in time order is desired, sort the selected indices by date. A binary time offset adds only logarithmic cost per index.

Advance by the exact block endpoint. For every nontruncated block $l=O(m)$ and the lengths $m$ sum to $t$. At the final possibly truncated block $l\le n+t$. Thus the sum of the $l+m$ is $O(n+t)$. If threshold lengths are very large, logarithmic overheads in the combined input size are harmless. This proves the stated search bounds.

## 5. Two reductions to search

For two trajectories the bounded meeting condition is exactly
$$
 T^t x\in\{T^j y:0\le j\le u\}
       \quad\text{or}\quad
 T^u y\in\{T^i x:0\le i\le t\}.                               \tag{2}
$$
From a meeting, advance both by the smaller remaining time, reaching at least one endpoint. The reverse is immediate. Compute both endpoints, then use §4 to test (2). The predicate is monotone in the first deadline, so a binary search gives the least feasible $i$. Membership of $T^i x$ on the second trajectory yields the least $j$ for that $i$.

A repeated state through date $v$ exists exactly when $T^v x$ occurs among the earlier dates. To see this, extend a pair of equal states until the later one reaches $v$. Thus the predicate can again be tested in nearly linear time and is monotone in $v$. Binary search for the first repeat date $v$, then find its earlier date $i$. Distinctness before $v$ implies the preperiod is $i$ and the primitive period is $v-i$. Recomputing the needed trajectories for each of the logarithmically many deadline probes keeps the same soft bound.

## 6. Replay and boundary

[check_search.py](check_search.py) implements the recursive arithmetic, rational ordering, range search, merger and repetition tests. It compares them against direct iteration on finite instances. Python's own multiplication and sorting do not implement the multitape cost proof.

The [parallel oracle equivalence in PR 249](https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/EQUIVALENCE.md) has a different objective. Here the recursive calls can be sequential. No small parallel depth follows, and the input horizon has not been replaced by its logarithm.
