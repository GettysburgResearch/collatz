# A balanced pair of native words can drive its sum to any dyadic multiple family

Write \(q=2^{22}\), \(p=3^{14}\), \(\lambda=p/q>1\). A high block consists of two true words of 22 ticks, both of grade 14, acting on two binary variables with integer sum \(M\). A low block uses eleven ticks, both grades six, and multiplier \(729/2048<1\).

**Forward steering.** For every positive integer sum \(M\) and every positive integer \(B\), some chain of high blocks sends it to \(2^d B\). Such chains have unbounded lengths and unbounded \(d\). The blocks lift to the two true arms at any equal-effective-grade frontier, leaving the new binary split free. From the dyadic final sum, \(d\) common even ticks then send the sum to \(B\). During **all the high blocks**, the total inverse correction on each arm in the starting scale is bounded by an absolute constant. During the common evens it is zero.

**Backward steering.** From any terminal integer sum \(N\), a high-block predecessor exists with affine intercept in \([6,16)\); a low-block predecessor exists with affine intercept in \([0,24)\). Thus their sums can be chosen as \((N-b)/\lambda\) or \((N-b')/(729/2048)\), respectively, with these bounded intercepts. For sufficiently large \(N\) such sums are positive.

## The nonreduced integer carries

For a length-\(t\), grade-\(g\) word with odd dates \(d_1<\cdots<d_g\), write
\[
                   C=\sum_{i=1}^g 3^{g-i}2^{d_i}.
\]
Its transformation is \((3^g z+C)/2^t\). Every word occurs on one binary residue. At any terminal binary coordinate the inverse substitution through that same word is valid. Two such words with ordinary carry sum \(D=C_1+C_2\) give precisely the joint integer-sum transition
\[
                 2^t N=3^g M +D .                                     \tag{1}
\]
In the forward direction, if this displayed equality holds, their initial residues sum to \(M\bmod 2^t\). Choose the free split accordingly. At the terminal frontier every binary split of \(N\) remains available: each arm's next unread bits have odd-unit slope. Equivalently, take a specified terminal pair with sum \(N\) and apply the two inverse words; the resulting initial pair has sum \(M\) by (1). No ternary divisibility of the individual split coordinates is needed. The integer arithmetic here concerns their sum.

The [standalone integer calculation](check_two_sided_sum_steering.cpp) verifies three finite facts.

1. In the high block, the possible \(D\) in \([6q,16q)\) meet every residue modulo \(p\). The minimum count per residue is one.
2. For every starting interval of \(L\) consecutive integer sums, \(1\le L\le94\), the union of the high-block images contains \(L+1\) consecutive integers.
3. In the low block, the possible carries \(D\) in \([0,24\cdot2048)\) meet every residue modulo 729.

The computation builds a bit set for the ordinary carry sum of two words after each raw date, indexed by their two grades to date. If the new date \(a\) is the \(i\)-th odd on a word, it adds \(3^{g-i}2^a\) to its final carry. Four corresponding bit shifts give the next table, counting presence. All contributions are nonnegative, so truncation at the specified upper limit is exact. An independent direct enumeration of complete pairs checks every grade through eight ticks.

For item 2, the 16-bit mask at \(M\) records the attainable outputs \(\lceil pM/q\rceil+j\), \(0\le j<16\). In particular each mask is justified by an exact ordinary \(D\) from (1). Translation by \(q\) in the input translates the output by \(p\). For each of all \(q=4,194,304\) start residues, union the masks at \(M\) and at the interval of size \(L-1\) starting at \(M+1\), shifting the latter by the difference of the two displayed ceilings. Checking consecutive bits gives item 2 over exactly 94 interval sizes. The masks fit in 128 bits since the largest offset is at most \(15+\lceil93p/q\rceil<128\). These finite assertions go beyond modular two-sum coverage in either direction alone. [Reproduction and output](../../../reports/astra-unbounded-20261130/explorer_c/TWO_SIDED_SUM_REPLAY.md).

## From the finite checks to arbitrary heights

For item 1 choose \(D\equiv qN\bmod p\), and similarly for item 3. This immediately proves the backward assertions. By item 2, after 94 high blocks the sums reachable from any singleton include an integer interval \([a,b]\) with \(b-a\ge94\). Each step is an actual union of paths of the same duration.

From any interval \([a_i,b_i]\) all integer targets in
\[
  [a_{i+1},b_{i+1}]=[\lceil\lambda a_i+16\rceil,\ \lfloor\lambda b_i+6\rfloor]
\]
are attainable, because the backward predecessor just proved lies in the original interval. With \(a_0=a,b_0=b\), put \(A=a+17/(\lambda-1)\), \(B'=b+5/(\lambda-1)\). Then \(B'>A\), since \(94>12/(\lambda-1)\). The elementary geometric recurrences give
\[
 a_i\le \lambda^i A-17/(\lambda-1),\quad
 b_i\ge \lambda^i B'-5/(\lambda-1).
\]
In particular the intervals remain nonempty, and all integer targets in \([\lambda^i A',\lambda^i B'']\) are reachable for large \(i\), for any fixed \(A<A'<B''<B'\). Irrationality of \(\log_2\lambda=14\log_2 3-22\) makes the multiples \(i\log_2\lambda\) dense modulo one. Infinitely many such intervals contain \(2^d B\) for the specified \(B\), proving the forward reachability. Choose the initial large interval within the positive sums, since all block intercepts are nonnegative.

The forward corrections in one high block are bounded, as there are finitely many words. The initial inverse scale at the start of the \(i\)-th block is \(\lambda^{-i}\) times the initial one, with indices starting at zero. Discounting the bounded corrections yields a geometric sum over arbitrarily many blocks. At the repeated-even tail choose the entrance split divisible by \(2^d\), which is possible precisely since its sum is \(2^d B\). The two ending coordinates can therefore be any prescribed binary split of \(B\).

The construction does not assert that an already specified ordinary split follows the selected path. Its use in the [real diagonal theorem](EXACT_REAL_FIBRE_AND_ORDINARY_DIAGONAL.md) is to construct two genuine rational inputs after fixing their shared finite past.
