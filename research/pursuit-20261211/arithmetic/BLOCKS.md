# How much information is left after aligning the odd steps?

**PROPOSED, elementary.** Consider a primitive nontrivial positive integer cycle with p odd states. Write its equations as
\[
  2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\quad E_j=\sum_{i<j}a_i,\quad A=E_p.
\]
Start at the least odd state m. Put \(\gamma=\log_2 3\). The product identity gives \(\gamma p<A<2p\), the second inequality because all odd values exceed 1. Along any sequence with p tending to infinity we have \(m\to\infty\) and \(A=\gamma p+o(p)\). We also use the elementary bound \(\log_2 m=o(p)\) from the [prior two-logarithm proof](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/ELEMENTARY_CYCLE_CLOCK.md) only when including m in an asymptotic estimate.

## Aligned blocks

Suppose \(p=M d\) with \(M\ge2\). Lay the valuation list in M successive rows of d entries. Mark a column if its M entries are not all the same. Cut each row immediately after every marked column, and at the row boundary. Omit empty blocks. Write \(t_i\) for the starting column and \(L_i\) for the number of steps in block i, with columns numbered from zero. Define its integer
\[
 C_i=\sum_{0\le j<L_i}3^{L_i-1-j}2^{E_{t_i+j}-E_{t_i}}.
\]
A block's last valuation plays no part in this sum. All M copies therefore have exactly the same C, including when the last valuation differs by an arbitrarily large amount. Unrolling the ordinary lap, with no reduction modulo a proper divisor, gives
\[
 (2^A-3^p)m=\sum_i P_i C_i,\qquad
 P_i=\sum_{0\le k<M}2^{E_{kd+t_i}}3^{p-kd-t_i-L_i}.                 \tag{1}
\]
Every C is odd and prime to three, by its first and last terms. For a rotation of bounded order M with at most s unequal entries, the number of marked columns is at most s. Indeed, the rotation acts transitively on the rows in each column. This leaves at most s+1 distinct block positions in (1).

## A strict saving even at unrestricted physical heights

Let \(R_i=\sum_{j=0}^{L_i-2}(a_{t_i+j}-1)\), with the empty sum equal to zero. Replacing every prefix excess by the entire internal excess gives
\[
 C_i\le 2^{R_i}\sum_{j<L_i}3^{L_i-1-j}2^j
       =2^{R_i}(3^{L_i}-2^{L_i}).
\]
Every internal excess is paid M times in the lap, hence \(M\sum R_i\le A-p\). In particular
\[
 \left(\prod_i C_i\right)^M < 3^p 2^{A-p},\qquad
 \sum_i\log_2 C_i < \frac{A+(\gamma-1)p}{M}.
\]
For M at least two the last bound is strictly below \(A-p/2\), since \(A>\gamma p\). Thus even after including m, the total logarithmic size of the distinct positive coefficients in (1) saves at least \(p/2-o(p)\) bits against the full binary clock. No assumption on the peak of the orbit was used.

**Where the difficulty lies.** Expanding each P separately and charging C for every occurrence discards this saving. A Subspace Theorem argument must handle repeated coefficients jointly, including any further linear dependencies among their translates by powers of two and three. Small total size alone proves no contradiction. The displayed bound is a bound on a product of integers, not a probabilistic assertion about compressibility.

## Lean scope

[Aligned.lean](Aligned.lean) proves the strict form \((\prod_i C_i)^2 2^p < 2^{2A}\) directly from the actual odd equations grouped into M rows. In Lean, an internal list contains each internal division count minus one. A block with no internal entries has one last step. The inductive predicate `Rows` repeats one layout, with independent last exponents. The lemma `affine` derives each block carry, and `lap_saving` proves the strict inequality, including its clock premise. Run `lean Aligned.lean` with Lean 4.36.0 and Std. The alignment of a mismatch list into this layout and the Diophantine argument in [Translated equations](TRANSLATES.md) are written mathematics.
