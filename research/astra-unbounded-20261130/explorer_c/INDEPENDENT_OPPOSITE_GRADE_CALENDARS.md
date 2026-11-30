# Independent eleven-step grade calendars on opposite affine arms

Fix any prescribed pair of sequences \(p_j,q_j\in\{4,5,6,7\}\), and any binary cylinder for \(x\). There is a compact subset of Hausdorff dimension at least \(3/11\) of that cylinder on which the native words from \(x,-3x\) have exactly \(p_j,q_j\) odd departures on successive eleven-step blocks after its frontier. The grade gap may diverge arbitrarily. At any initial finite horizon the cylinder has genuine positive ordinary representatives for these two opposite words. On any address in the compact set the [optimal real witness cost](REAL_COST_OF_SHARP_SIGNED_LANDINGS.md) is governed by the two grade calendars themselves.

Let \(G_p\) be the subset of residues modulo \(2048\) whose eleven-step word has grade exactly \(p\). For each power-of-three residue \(c\), each residue \(M\), and every indicated grade pair there are at least eight ordered splits
\[
                   u+c v=M\pmod{2048},\qquad u\in G_p,\ v\in G_q .
\]
The table gives the minimum over \(M,c\); rows and columns are in grade order 4,5,6,7.

| | 4 | 5 | 6 | 7 |
| --- | ---: | ---: | ---: | ---: |
| 4 | 8 | 21 | 32 | 17 |
| 5 | 21 | 24 | 54 | 33 |
| 6 | 32 | 54 | 50 | 30 |
| 7 | 17 | 33 | 30 | 8 |

The [verifier](check_independent_grade_blocks.py) computes the 512 powers of three modulo 2,048 and uses exact integer multiplication in base 65,536 to count ordered sums. Each ordinary or circular coefficient is at most \(\#G_p\le462\), so no base digit carries. It checks the minimum and total mass on all 16,777,216 cells. [Replay](../../../reports/astra-unbounded-20261130/explorer_c/INDEPENDENT_GRADE_REPLAY.md).

At each frontier the two physical arms satisfy \(A+3^rB=M\) after orientation, with an ordinary integer \(M\). Either arm can be read through all residues with the next eleven bits, and the other is then fixed. The grade table remains valid if the arm ordering swaps. Iteration and eight choices per block prove the dimension bound by the cylinder mass argument. The simpler equal-grade result gave dimension \(\log(10)/(11\log2)\) when the grade may vary above six. Here the grades are fixed in advance independently on both arms.

For example, let \(P_j=\sum_{i=1}^j p_i\), \(Q_j=\sum_{i=1}^j q_i\). Each block contributes to the corresponding positive inverse correction between two absolute constant multiples of its starting inverse scale, since the block has eleven steps and at least four odds. Thus finiteness of both full inverse corrections is equivalent, on these same addresses, to finiteness of both sums \(\sum_{j\ge0}2^{11j}/3^{P_j}\), \(\sum_{j\ge0}2^{11j}/3^{Q_j}\). One may prescribe both limiting grade fractions equal to \(\log_3 2\) yet choose either convergence decision independently. For instance take cumulative grades within constant distance of \(11j\log_3 2+b\log_3(j+1)\) for the desired exponent \(b\); successive grades six and seven suffice after a finite beginning, since \(6<11\log_3 2<7\). Additive constants cover the beginning. The series then has the same convergence as \(\sum (j+1)^{-b}\). This concerns binary sources. The opposite signs are essential to the stated uniform coverage; a same-slope affine relation that has already identified the two arms cannot support independent grades.
