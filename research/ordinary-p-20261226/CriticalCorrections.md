# How much of a large rise has to encode unknown data?

**PROPOSED.** This is a restriction on attempts at P-hardness for the ordinary shortcut. It gives a deterministic logarithmic-space simulation even in the presence of some exponentially large rises. It also measures the failure probability of a simpler earlier simulator to within constants. Neither argument decides worst-case P-hardness.

Throughout $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$ on positive integers. The input $X$ has $n$ bits. Fix a polynomial horizon $P(n)$ computable in logarithmic space, including the case $P(n)=n$. The targets include the last parity and whether any strictly smaller value than $X$ occurs by the deadline. The resource is deterministic work space with two-way read-only input and write-only output.

The starting point is [PR 248, space/RECORDS §§1–2](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/RECORDS.md). Its bounded-window simulator already covers all polynomial upward multiplier ratios. [PR 251, mixing/SKIP](https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/mixing/SKIP.md) instead analyzes a polylogarithmic-space decoder with small average error on a critical survivor distribution. Here the algorithm either has the exact answer or flags failure on each input. We need no distributional premise in §§1–3.

## 1. Approximate corrections from a short list

Set $x_t=T^t X$, $e_t=x_t\bmod2$, $q_t=\sum_{j<t}e_j$, and
$$
 M_{i,t}=\frac{3^{q_t-q_i}}{2^{t-i}},\qquad
 b_t=x_t-M_{0,t}X=\frac12\sum_{j<t}e_j M_{j+1,t}.                 \tag{1}
$$
A list generator, given $(X,t)$, offers polynomially many signed dyadic centers $c$ of polynomial bit length. Their bits must be computable in deterministic logspace by index, **without** an oracle for the orbit. Fix an integer polynomial $D=D(n)\ge0$. There is a deterministic logspace algorithm for the following test, which also outputs the entire trajectory on success,
$$
 \forall\,0\le t<P(n)\quad
 \exists\,c\text{ on the list at }t
 \quad |b_t-c|\le D .                                           \tag{2}
$$
The centers at different dates can use independent indices. They need never follow one another dynamically, and the algorithm does not need an instruction for choosing the correct one.

**Proof.** At each date store the count $q_t$, an index for a passing center, and
$$
 r_t=x_t-\lfloor M_{0,t}X+c\rfloor,\qquad |r_t|\le D+1 .
$$
Reconstruct any requested bit of the current integer on demand. The count gives $M_{0,t}$, so use an iterated product, shifts and additions. These are uniform logarithmic-space operations by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9), with constant levels of logspace composition. At time zero test the actual $X$. From the stored record at $t$, form bits of $x_{t+1}$ by one ordinary step. Compute $q_{t+1}$ and test all candidate centers for (2) by exact dyadic comparisons, storing just the first passing index and the new residual. The comparison uses the reconstructed integer before switching centers. The arithmetic nesting depth is constant since the old residual is already stored. At the final date the output uses just the last reconstructed ordinary step. A dry run followed by replay avoids partial output on failure.

Setting $c=0$ recovers the old bounded-correction simulation. A single huge correction is harmless if approximable by one of the new alternatives. Example: on an all-odd word of length $t$ take $c=(3/2)^t-1$. A more useful selection principle follows.

## 2. Only the highly amplified departures need describing

Fix integer polynomial $A=A(n)\ge1$. At each $t<P(n)$ consider the odd departures $j<t$ satisfying
$$
                          M_{j+1,t}>A .                          \tag{3}
$$
Suppose a fixed logspace transducer given $(X,t)$ and $O(\log n)$ extra bits can list **some** set of pairs $(j,q_t-q_{j+1})$ from odd departures $j<t$, without repetitions, containing all those in (3). It may include any number of true additional pairs. The extra bits may be different for every $t$, and need not be computable. Then the full trajectory on this family is computable in logspace.

In fact enumerate the possible extra strings and use the resulting sums from (1) as the centers. Check output syntax, ordering or uniqueness, and index bounds as needed. Ignore malformed outputs. There is no need to check that the pairs reflect the actual trajectory. The promised index gives a residual in $[0,P(n) A/2]$ since all omitted contributions are individually at most $A/2$. Apply (2) with the rounded-up bound. Even if an invalid description happens to pass the numerical test, the selected record is exact.

Here are three sufficient conditions illustrating the scope.

* **Few intervals.** For each $t$, all the marked departures (3) fit in a fixed number of intervals in $[0,t)$. Within each interval its parity word can be generated by a fixed logspace transducer from $(X,t)$, the endpoints and logarithmically many bits. Guess those descriptions and the number of odds from each interval end to $t$. Each suffix count in the interval now takes just a rescan. Intervals may be taken disjoint, by splitting overlaps at the listed endpoints. This covers arbitrary lengths of jointly predictable expansion, such as periodic strings with period $O(\log n)$, interspersed with other departures.
* **Many prepared bursts.** Partition the path into consecutive blocks. Suppose each completed block has multiplier at most one and **each of its suffixes** has multiplier at most $A$. Within each block allow a fixed number of pieces, each either covered by the parity-word description above or having all internal multiplier ratios at most $A$. This works for any number of blocks, with no algorithm for finding their boundaries. To see it, at time $t$ guess the start $i$ of the block in progress. The correction $b_i$ is at most $P(n) A/2$ by (1) and the completed-block conditions. Guess $q_i$ and $\lceil b_i\rceil$ to recover $x_i$ exactly. For each piece through $t$, guess its endpoints and either a parity-word description or its odd count and the ceiling of its local correction, bounded by $P(n) A/2+1$ in the latter case. This uses only logarithmically many bits in total. Compute the successive integers by (1) or by the floor plus ceiling formula. The resulting candidate integers minus $3^{q}X/2^t$ for guessed $q$ give exact centers for (2). Use all prefixes of the piece descriptions where necessary. For example arbitrarily many independent runs of ones followed by sufficiently many zeros qualify, with exponentially large peaks inside blocks.
* **Global schedules.** The logarithmic extra string may index a single generator describing arbitrarily many separated intervals and all their suffix counts together. Unlike the previous two examples, the only requirement is correct coverage of (3) by this one descriptor. For example known block counts determine the needed interblock suffix counts even when the low-impact parts of the parity words cannot be produced by the generator.

In the second condition, parity generators for pieces can use the actual full piece endpoints and their own prefix of a prescribed length as output. All guesses of counts, residuals, endpoints and private descriptions refer to a **single date**. There is no implicit tape of advice for the algorithm.

## 3. A constraint on reductions

Suppose a deterministic logspace many-one reduction maps a P-complete language to one of the two deadline questions. If $\mathrm{P}\ne\mathrm{L}$, then for **every** fixed generator and fixed polynomial tolerance as in §1, there must be arbitrarily long reduction outputs with at least one date violating (2). Otherwise the simulator followed by the chosen test would decide the source language in logspace, with finitely many short output strings handled by a fixed table. The same conclusion holds for a generator given the source input as well, with the resource and tolerance bounds measured at the source length and the finitely many exceptions then measured at that length.

In particular exhibiting extreme growth on a reduction family is insufficient. A reduction needs large correction terms outside every such polynomial list. This concerns **descriptions relative to the input**, which can contain as many known wires or reference words as the constructor can prepare. It is not a lower bound on the ordinary problem. A generator that could compute the whole trajectory in logspace could of course always give one exact center.


## 4. Sharp overflow scale of the zero-center simulator

Here specialize to $P(n)=n$, uniform positive $n$-bit launches, and the sole center zero. Let $m=n-1$, $B\ge 8$ be an integer, and
$$
       p=\Pr\{\max_{0\le t\le m} b_t>B\}.
$$
This is exactly the failure probability in (2) with cap $D=B$. It is essential to leave the final date for the uncompressed one-step output, because the first $m$ departure bits are uniform. Indeed adding $2^j$ to a launch preserves the first $j$ branches and changes the value at date $j$ by an odd number. Thus the first $m$ bits run through all words once on this shell.

With natural logarithms we have
$$
 \boxed{\quad
 \frac{m-32\mathrm e\ln B}{m+6B+2}
             \le p\le \min(1,m/(4B)).
 \quad}                                                         \tag{4}
$$
In particular for $B\ge8$ with $\log B=o(n)$, the failure scale is $\Theta(\min(1,n/B))$. If $B=o(n)$ failure tends to one. This concerns the specified simulator and cap. Other center lists can behave differently on the same paths.

**Proof.** By (1), $b_{t+1}=(3^{e_t}b_t+e_t)/2$. Conditional on the exposed bits, $b_t-t/4$ is a martingale in the sense that its next conditional expectation equals its present value. Stop at the first crossing of $B$ or $m$ if none, calling the stopping time $\tau$. Summing the stopped increments gives
$$
       \mathbb E b_\tau=\mathbb E\tau/4,\qquad
       Bp\le\mathbb E b_\tau\le m/4 .
$$
The loss in the opposite direction is controlled by a truncated fractional moment. For $1/2\le s<1$ put $h_s=(2^{-s}+(3/2)^s)/2$. Subadditivity of the $s$ power gives
$$
      \mathbb E b_{t+1}^s\le h_s\mathbb E b_t^s+1/2.
$$
By convexity in $s$, $1-h_s\ge2(1-h_{1/2})(1-s)\ge(1-s)/16$. Starting at zero gives $\mathbb E b_m^s\le8/(1-s)$. Taking $s=1-1/\ln B$ yields
$$
       \mathbb E\min(b_m,B)\le B^{1-s}\mathbb E b_m^s
                           \le8\mathrm e\ln B.
$$
On crossing, $b_\tau\le(3B+1)/2$. Without a crossing $\tau=m$. Thus
$$
 \frac m4(1-p)\le \mathbb E b_\tau
             \le\frac{3B+1}{2}p+8\mathrm e\ln B ,
$$
which proves (4). In particular a cap $B=\lceil n^{1+c}\rceil$ gives failure probability of exact order $n^{-c}$ for each fixed $c>0$.

## 5. Checks

Run **python3 -B check_corrections.py**. The script exhausts small shells, checks the stopped expectation with integers, and compares a logspace-style record update with direct iteration on both ordinary and deliberately high-rise inputs. Python's large integers test the identities and the selection logic. They do not implement the claimed workspace bounds.
