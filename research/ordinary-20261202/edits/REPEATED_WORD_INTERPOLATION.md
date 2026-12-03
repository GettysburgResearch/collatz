# Smaller ordinary companions for arbitrary switches between repeated two-odd words

Write \(T(2x)=x\) and \(T(2x+1)=3x+2\). For the signed centers \(p=-5,-7,-10\), let \(W_p\) be the respective three-step words \(110,101,011\). Each has two odd departures, acts by \(F_p(x)=(9x-p)/8\) on its ordinary cylinder, and increases a positive input over the complete word.

**Unconditional two-word exclusion.** For every proposed least bad multiple \(M\), the native trajectory cannot be an infinite concatenation of the two blocks \((101)^6\) and \((011)^6\). The choices can be arbitrary and nonperiodic. On every one of the 269,297 relevant congruence classes a single smaller good source works through all subsequent choices. The finite covering proof appears below.

**Three possible words.** Suppose \(M>20\) is a proposed least bad multiple and \(M\equiv7,10,12\pmod {17}\). Its native trajectory cannot be an infinite concatenation of pairs \(W_pW_p\) with arbitrary \(p\in\{-5,-7,-10\}\). The choice may change at every pair boundary, including between odd-entry and even-entry phases.

Choose the unique \(j\in\{-10,-7,-5\}\) congruent to \(M\) modulo 17. The positive original \(g=(8M+9j)/17\) satisfies \(2g+1<M\), so it reaches one by the [PR195 global floor](https://github.com/GettysburgResearch/collatz/blob/51d97cbe17054415acaf95e422801a3532545033/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md). At the boundary of every native pair the two physical states are \(x\) and \(y=(8x+9j)/17\). During a native pair \(W_p W_p\), the companion takes \(W_j W_p\). In fact, at the next boundary
\[
 x'=(81x-17p)/64,\qquad x'\equiv x\pmod {17},\qquad
 F_p(F_j(y))=(81y-9j-8p)/64=(8x'+9j)/17.
\]
The last expression is integral. For a prescribed raw binary word the formal endpoint on an integral source is integral exactly on that word's ordinary source cylinder. Its endpoint numerator is \(3^q x+C\), which fixes a single residue modulo \(2^L\) for a word of length \(L\) and grade \(q\). At each additional step exactly one of the two lifts of the previous cylinder has the prescribed parity. This proves the ordinary replay at every switch.

While the program continues, the companion's boundary value increases by a factor greater than \(81/64\) every six clocks. This contradicts its positive orbit eventually staying in \(\{1,2\}\). In a finite native prefix of \(k\) complete pairs, one must have \(6k<\tau(g)\) for \(g>2\), where \(\tau\) is the first hitting time of one.

## Repeated blocks and their congruences

For \(k\ge1\), put \(D=9^k,\ Q=8^k,\ J=D-Q\). The native block \(W_p^k\) acts by \((Dx-Jp)/Q\). Let \(\mathcal A_k\) be the set of raw offsets for \(3k\)-clock words with \(2k\) odd departures. The offset of a word whose odd inputs have zero-based positions \(i_1<\cdots<i_{2k}\) is \(\sum_{r=1}^{2k}3^{2k-r}2^{i_r}\).

Suppose \(a\ge1,\ 2a<J\) and \(b+5a,b+7a,b+10a\) all belong to \(\mathcal A_k\). Whenever \(aM\equiv b\bmod J\), the whole family of native blocks has the single ordinary companion \(g=(aM-b)/J\), provided it is positive. At a boundary \(x\), its profile is \((ax-b)/J\). During \(W_p^k\) use the ordinary offset \(b-ap\). Integrality follows from \(x'\equiv x\bmod J\), and substitution gives the next profile exactly as above.

For \(k=6\), **161,841 distinct residues out of 269,297** have such a companion. This excludes arbitrary concatenations of all three six-copy blocks on more than 60% of the residue classes for sufficiently large selected starts. It counts specified ordinary congruences. No probability for a putative least bad multiple enters. For \(2\le k\le6\), \(M\ge10^{10}\) suffices uniformly. Every offset lies in \([0,2^k(9^k-4^k)]\), by placing all the odd inputs as late as possible. Hence \(|b|<4\cdot10^7\). Both \(aM-b>2J\) and \((J-2a)M>J-2b\) follow at the stated threshold, giving \(g>2\) and \(2g+1<M\).

| Repeats per native group | Distinct raw offsets | Integer pairs \((a,b)\) | Covered residues | Modulus \(J\) |
|---:|---:|---:|---:|---:|
| 2 | 15 | 6 | 3 | 17 |
| 3 | 84 | 126 | 30 | 217 |
| 4 | 495 | 1,936 | 931 | 2,465 |
| 5 | 3,003 | 32,704 | 7,204 | 26,281 |
| 6 | 18,564 | 585,488 | 161,841 | 269,297 |

The counts are finite enumeration. Each possible least offset \(b+5a\) and middle offset \(b+7a\) uniquely determines the pair. Membership of the third offset decides the test. Solve each surviving linear congruence with its actual greatest common divisor. The three-class paired-word proof itself uses only the displayed two-word substitutions.

## Coverage of the two specified words at every residue

Use the same proof with just \(p=-7,-10\). For \(k=6\) and \(J=269297\), enumerate \(c,d\in\mathcal A_6\) with \(c<d\), \(d-c=3a\) and \(2a<J\). Put \(b=c-7a\). The offsets \(c=b+7a\) and \(d=b+10a\) give the two ordinary companion blocks. Mark every solution to \(aM\equiv b\bmod J\). The exact enumeration marks **all 269,297 residues**. Thus at every large selected \(M\) the same positive good source \(g=(aM-b)/J\) grows at all group boundaries under arbitrary switches. Its orbit cannot reach one while this continues indefinitely. The total group count is strictly less than \(\tau(g)/18\).

For \(M<10^{10}\), oddness requires that the first group be \((101)^6\), so \(M\equiv-7\bmod 2^{18}\). The checker verifies convergence of every positive multiple of three in this single progression below the threshold by literal ordinary shortcuts. The theorem therefore applies at every height. [Exact enumeration and positive orbit replay](check_repeated_words.py)

The [four-word construction](FOUR_WORD_ESCAPE_EXCLUSION.md) uses a different original source and individual words from two signed cycles. The [integrated factor-complexity result](../../integrated/factor-complexity/README.md) constrains repetition in a specific centered \(64\)-to-\(81\) model. Here the proof acts on the ordinary initial value and allows arbitrary switches in the indicated alphabet. It leaves possible finite exits and other word schedules.
