# Averaging the prefix length while keeping a fixed future

**PROPOSED.** This gives a shorter and stronger version of [Local](LOCAL.md) for dates at least a constant times the bit length. It also gives a bound with an **exact prescribed total count** and any prescribed endpoint. The proof adapts the time averaging in [Phase §§1–2](../orbit/PHASE.md). That note propagates labels through exact recurrences with isolated defects. Here we leave an extra fixed block before reading a test. This allows arbitrary one-sided restrictions on the entire remaining path, including tests depending on the count consumed so far.

The only analytic input is the translated-class estimate [Renewal §7, (14)](../flip_audit/RENEWAL.md), which uses its one-block comparison. Use the ordinary map $T(2x)=x$, $T(2x+1)=3x+2$ on positive integers, with $Q_t$ its odd departure count. Put $\gamma=\log_2 3$.

## 1. The delayed comparison

Let $J=[N,(1+\Delta)N)$ with $0<\Delta\le1$ fixed and $n=\lfloor\log_2 N\rfloor$ large. Averages over real intervals below mean the uniform average on their integers. Write $X\sim J$. Put $h=\lfloor n/4\rfloor$. For each $n/8\le s\le n/4$ and **every** function $|g|\le1$ of two integers,
$$
 \mathbb E g(Q_{s+h}(X),T^{s+h}X)
   =\sum_{q=0}^s K_s(q)\ \mathbb E_{v\sim 3^q2^{-s}J}
                         g(q+Q_h(v),T^h v)+O_{B,\Delta}(n^{-B})
 \tag{1}
$$
for every fixed B, where $K_s(q)=2^{-s}\binom sq$. The function may depend on s.

Indeed when unrolling one step from an interval $J'$ at depth $i<s$, even inputs give the uniform law on $J'/2$ up to endpoint errors. The odd ones give class 2 modulo 3 on $3J'/2$ up to bounded endpoint errors. Each next interval has length at least $\Delta N 2^{-s}$. The remaining test on that input uses the count and state after $s+h-i-1\ge h$ steps, with the already assigned count added. Its expectation over class 2 differs from its uniform expectation by $O_{B,\Delta}(n^{-B-2})$ via Renewal (14), since the interval length is at most $2^{2n}$ for large n. The same estimate absorbs the endpoints and deviations of the two branch probabilities from $1/2$. Iterate by averaging, with at most s times the one-step error. The resulting intervals depend only on the count q, giving (1).

In using this for an observation on a trajectory through $t\ge n/2$, first discard any conditions on the first $s+h$ steps that can be discarded for an upper bound. Everything remaining must be a function of the count and state at that date. Apply (1) and average over the integer s in the indicated range.

## 2. A counting rule for allowable pairs

For a fixed v the only possible pairs satisfy
$$
           \log_2(v/N)-\log_2(1+\Delta)<\gamma q-s\le\log_2(v/N).
 \tag{2}
$$
Each pair after averaging over s has weight $O(n^{-3/2})$ by the maximal binomial probability. The uniform mass of v at such a pair is $O_\Delta(1/v)$, and the sum of $1/v$ over all possible v is $O(n)$ from $N2^{-n/4}\le v<2N(3/2)^{n/4}$. Consequently if the sum of the nonnegative tests at fixed v over all eligible pairs is at most H, the original probability is
$$
                   O_\Delta(H/\sqrt n)+O_{B,\Delta}(n^{-B}).       \tag{3}
$$
If H is a bound on the number of pairs passing a Boolean test and $H\ge1$, absorb the last error.

For example, take nonnegative-index observations $F_j(x)$ of Local (1). Apply $F_t(x)\le F_{t-s-h}(T^{s+h}x)$ before (1). At fixed v the sum of $F_{t-s-h}(T^h v)$ over s is at most H, and there is at most one q per s in (2) since $\gamma>1$. By rescaling to $\|F_j\|_\infty\le H$ this gives $O_\Delta(H/\sqrt n)$ without any condition on $F_0$. In particular the extra $\log(2Y)$ in Local (3) is unnecessary at these dates. Even a different first target on each component is allowed by the time budget.

## 3. An exact count and any single endpoint

For $t\ge n/2$ and any integer j, we claim
$$
 \Pr\{Q_t(X)=j,\ T^t X=y\}\ \ll_\Delta\
       \frac1{\sqrt n}\begin{cases}
         1 & y\text{ is not periodic},\\
         1+1/(P-\gamma a) & y\text{ lies on a cycle of period P and count a}.
       \end{cases}                                                \tag{4}
$$
The second denominator is positive by multiplying around the cycle. To see (4), fix v and let $l=t-s$. The remaining test in (1) just requires
$$
                    T^l v=y,\qquad q=j-Q_l(v).
$$
At a nonperiodic y this gives at most one pair. At a periodic y, if y is ever reached, the possible l form a single arithmetic progression of step P, and increasing l by P increases $Q_l(v)$ by a. Thus $\gamma q-s$ increases by $P-\gamma a$ per term of the progression. The strip (2) has length at most one, yielding the claim by (3). The bounds extend by summation to arbitrary finite sets of y. For a set of nonperiodic states one can instead use its maximum number of visits on a single trajectory.

In [Cycles](CYCLES.md) the interval has $N=2.1(4/3)^m,\ \Delta=2/21$ and $t=2m$, so the hypothesis $t\ge n/2$ is satisfied. The count j can equal m exactly. The proof would be invalid with only a weak central limit for j.
