# All finite trajectory equalities deterministically in nearly linear time

**PROPOSED.** Let $T(2z)=z,\ T(2z+1)=3z+2$. Take any nonempty list of positive launches $x_i$ of bit length $n_i$ and nonnegative deadlines $t_i$. Write
$$
                           N=\sum_i(n_i+t_i).
$$
In **deterministic** $\widetilde O(N)$ bit time on a multitape Turing machine, assign one logarithmic-length label to every occurrence $(i,a)$, $0\le a\le t_i$, such that
$$
           L(i,a)=L(j,b)\quad\Longleftrightarrow\quad T^a x_i=T^b x_j .
$$
In fact the label can be the first occurrence of that state in list order. This includes all asynchronous mergers, simultaneous mergers and repetitions. The result implicitly describes a potentially quadratic set of pairs, without having to store the full integers at all dates.

The preceding [modular certificate](BATCH.md) gives an independent Las Vegas method without looking ahead. The deterministic argument here uses extra departure bits **outside** each requested range, keeping the total number of simulated dates $O(N)$. No probabilistic fingerprint or asymptotic number-theoretic input is needed. The bit cost counts the numerical deadlines, even if represented in binary.

## 1. The sufficient number of future bits

Write $y_{ia}=T^a x_i$ and $l_{ia}$ for its bit length. For any positive integer $B$ and nonnegative integers $z,z'$, the first $B$ shortcut departures agree in parity if and only if $z\equiv z'\bmod 2^B$. Indeed common parity $w$ changes a difference by $3^w/2$. The odd factor preserves the exact loss of one power of two. In particular if $z,z'<2^B$, agreement of these bits is equivalent to equality.

A common global length $B$ can be too costly. For instance one very large trajectory can coexist with many short trajectories. We instead compute in nearly linear total time upper estimates
$$
                          l_{ia}\le U_{ia}\le l_{ia}+1 .           \tag{1}
$$
For each occurrence create **two records**, requesting respectively $B=U_{ia}$ and $B=U_{ia}+1$ future departures. The key of each is $B$ and the corresponding binary substring. Within a key all actual states are equal. Conversely, for any state of true bit length $l$, all its occurrences have a record at $B=l+1$, with the same key. Thus the following simple rule suffices.

* Within each key, mark every record with the smallest occurrence index in its group.
* For each occurrence, take the smaller of the marks on its two records.

The result is exactly the smallest index of its state. This rule is why a one-bit uncertainty in the length estimate causes no loss of exactness.

## 2. Get the parity strings and length estimates

Since $T(v)\le2v$ on positive integers, $l_{ia}\le n_i+a$. Thus the two records fit within a departure string of length
$$
                            m_i=n_i+2t_i+2
$$
starting at $x_i$. Compute those strings by the [recursive affine algorithm](SEARCH.md#1-arithmetic-input-and-credit) based on [Elsenhans, §5.6](https://doi.org/10.1007/s40993-026-00811-5). Since $\sum m_i\le4N$ this takes $\widetilde O(N)$ bit time.

The length scan uses **upper** approximations with a small significand. Let $p=\lceil\log_2(N+1)\rceil+3$. For any positive integer $v$ with bit length $l$ put
$$
                 R(v)=2^d\lceil v/2^d\rceil,\qquad d=\max(0,l-p).
$$
Then $v\le R(v)\le(1+2^{1-p})v$. A value $R(v)$ stores at most $p$ significant bits and an exponent, renormalizing a power of two at overflow. On a trajectory initialize $A_0=R(x_i)$. For departure parity $w$ from the **actual** string put
$$
       B_a=\left\lfloor(3^w A_a+w)/2\right\rfloor,\qquad A_{a+1}=R(B_a).
$$
The floor is intentional. If $A_a\ge y_{ia}$ then
$$
 y_{i,a+1}\ \le\ B_a\
       \le\ \frac{A_a}{y_{ia}}\, y_{i,a+1}.
$$
The first inequality uses integrality of the true next state, even when the parity of $A_a$ is wrong. The second follows from $w\ge0$. Consequently
$$
      1\le A_a/y_{ia}\le(1+2^{1-p})^{a+1}\le e^{1/4}<2 .
$$
Taking $U_{ia}$ as the bit length of $A_a$ proves (1).

Initial rounding uses a scan for discarded nonzero bits. During the recurrence if $A_a=h2^d$ with $d\ge1$ then $B_a=(3^w h)2^{d-1}$ exactly. Otherwise the computation uses the small significand itself. Thus each update and subsequent normalization costs $\operatorname{polylog}(2+N)$ bit operations. There is no scan of $d$ explicit zeros. This step makes the total cost independent of the sum of all intermediate bit lengths.

## 3. Compare all requested substrings without copying them

Provide equality identifiers for all power-of-two length substrings that fit in the strings. At length one use the bits themselves. At length $2s$ pair the identifiers at the two adjacent length-$s$ starts and sort the pairs globally, assigning the same integer exactly to equal pairs. Use the string index and offset to join adjacent halves, omitting any start too near an end. Induction gives exact equality identifiers for that length across **all** strings.

For a record with required length $B$, take the largest power of two $s\le B$. Use as the key $B$ and the two length-$s$ identifiers at its beginning and end. The two possibly overlapping substrings cover all $B$ positions. Hence the three integers suffice, including for identical substrings at different places. Sort and apply §1.

Each doubling level and all lookups need only sorted joins and scans of $O(N)$ records of logarithmic bit length. Ordering records can use ordinary tape merge sorts. There are $O(\log(2+N))$ levels, giving $\widetilde O(N)$ time. No random-access assumption is needed.

## 4. Further exact queries

Grouping by label and departure date instead gives all same-date equalities. For each full label one can store the smallest **launch** reaching it within the given deadlines. Order the initial launches once by their length and then numerically, assigning the same rank to equal integers. Sorting these inputs by length and then within a fixed length by their digits costs $\widetilde O(N)$ total bit time. Carry the short ranks on all occurrence records. Group minima and a final date scan now give, for each launch, its **first merger with any strictly smaller supplied launch**, and a witnessing competitor and date, in the same soft time bound. The partner deadline is independent of the target date. For same-trajectory repetitions use the earliest two distinct dates in each group of fixed trajectory and label.

For two distinct states the number of identical initial departure bits is precisely the exponent of two dividing their difference. Thus the same substring identifiers can also measure common low-order digits. None of these tests supplies the smallest possible launch in the entire infinite basin or bounds when a merger must happen.

[check_labels.py](check_labels.py) replays exact labels, length estimates and selected smaller partners against raw integer trajectories. The code uses dictionaries in place of the proof's tape joins.
