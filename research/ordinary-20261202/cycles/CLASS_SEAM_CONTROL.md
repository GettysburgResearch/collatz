# A single winding-two seam can split two arbitrarily large classes of native four-sums

For any positive integers \(B,T_-,T_+\), there are \(2B\) pairwise disjoint quadruples of finite, positive ordinary odd paths. Each quadruple has one arm in each of four ordered, disjoint rank intervals. All paths share a winding calendar and a physical strip of ratio strictly less than three. At every date from \(-T_-\) through zero their folded four-sums agree. One winding-two step splits them into two groups of size \(B\). The sums in each group continue to agree at every date through \(T_+\), and the sums of the two groups differ at every one of those dates. All odd states on the whole rectangle can be chosen distinct and prime to three.

There is also a growing-window form. Let \(s\) be the auxiliary lower bound for the physical strip. For any fixed \(\beta>0,\tau_->0,\tau_+>0\) with
\[
                      \beta+\tau_-+\tau_+<1,
\]
the construction works for all sufficiently large \(s\) with \(B=\lfloor s^\beta\rfloor\) and \(T_\pm=\lfloor\tau_\pm\log_3s\rfloor\). This quantitative refinement uses the cited two-logarithm estimate. These open paths test the proposed step of bounding the size of a single birth using a local strip, common sum, rank order and the length of its two native paddings. A single closed orbit with its global rank distribution has additional requirements. [Earlier two-quadruple control](../creative/FOUR_SUM_SEAM.md) · [Required large classes on a hypothetical cycle](FOUR_SUM_CLASSES.md) · [Integer replay](check_class_seam.py)

## The calendar and the four-sums

At a winding-two step the labels obey \(4Z'=3Z+c\), where every tag is one or two. For quadruples with the same old sum, their four tag sums lie in one residue class modulo four inside \([4,8]\). A split is possible only between quadruples with four old ones and quadruples with four old twos. At the arrival each such quadruple is also monochromatic in the ternary residues of its individual labels.

Use the limiting folded sizes and integer windings
\[
 \lambda_t=2\,3^{t-1}/2^{\lfloor (t-1)\log_23\rfloor}\in[2,4),\qquad
             2^{h_t}=3\lambda_t/\lambda_{t+1}.
\]
Here \(h_t\) is one or two. The special sizes \(\lambda_1=2\) and \(\lambda_2=3\) occur only at those dates. Each of the \(B\) copies of group A has the same four tag histories, and similarly for group B. For \(t<0\) set every tag to one when \(\lambda_t<3\) and to two otherwise. The following rows start the separation. The entries within each group follow the four books from left to right.

| Date | Group A | Group B | Difference of folded sums |
|---|---|---|---|
| 0 | 2, 2, 2, 2 | 1, 1, 1, 1 | 0 |
| 1 | 1, 1, 2, 2 | 1, 1, 2, 1 | 1 |
| 2 | 2, 2, 2, 2 | 1, 1, 2, 2 | 2 |
| 3 | 2, 2, 1, 2 | 2, 1, 1, 1 | 2 |
| 4 | 2, 2, 2, 2 | 2, 2, 2, 2 | 4 |

At date four \(\lambda_4=27/8>3\). Continue to any desired date using \(2^{h_t}H_{t+1}=3H_t+d_t\), where \(d_t\) is the difference of the tag sums. At every \(\lambda_t>3\) row the difference is four and both groups use four twos. Its winding is two, and its successor has difference three and size strictly between two and three. At such a successor choose group A all ones and group B with exactly one two, giving \(d_t=-1\). A winding one returns directly to a row of size above three with difference four. A winding two gives a row of size in \((2,9/4)\) with difference two. On that row take group A with two twos and group B with four ones, giving \(d_t=2\). Its winding one returns to size above three with difference four. This proves the continuation and permits choosing the final date \(J\ge\max(4,T_+)\) at a forced row, with \(J\le\max(4,T_+)+2\).

The native valuation on an arm is \(e_t=h_t+\log_2(c_{t+1}/c_t)\). It is always positive. Every generic winding one lands on a forced row with tag two or begins on a pre-seam row of tag one. The winding one from date one to date two satisfies the condition individually in the displayed table.

## One exact starting sum for all the arms

For a tag history write the composite folded edge on dates \(a\) through \(b\) as
\[
     2^{D_{ab}}Z_b=3^{b-a}Z_a+C_{ab},\qquad
      D_{ab}=\sum_{t=a}^{b-1}h_t .
\]
Choose the initial label \(Z_0\) to satisfy the terminal congruence \(Z_J=2\pmod4\) in this identity and the initial past congruence \(Z_{-T_-}=1\pmod3\) in its past counterpart. They are independent congruences modulo \(2^{D_{0J}+2}\) and \(3^{T_-+1}\), respectively. Let \(Q\) be the product. The binary congruence gives integrality of every future intermediate by reducing the composite numerator modulo the successive powers of two. The ternary congruence gives every past intermediate by reversing and canceling the successive powers of three. Descending from the final tag, positivity of \(e_t\) gives \(Z_t=c_t\pmod{2c_t}\) at every date. Indeed the right side of \(3Z_t+c_t=2^{h_t}Z_{t+1}\) vanishes modulo \(2c_t\). Consequently \(Z_t/c_t\) is odd, and the equation between two such quotients has precisely the specified native valuation. The earliest state is a ternary unit, and the edge ensures the same for each subsequent state.

The four residue classes for group A and the four for group B have the same sum modulo \(Q\). For the ternary part all eight past histories agree. For the binary part the difference of the aggregate forward carries equals \(2^{D_{0J}}H_J=4\cdot2^{D_{0J}}\) since \(H_0=0\). The prescribed terminal congruences are identical. This proves the assertion for both prime powers.

Put \(G=32BQ\) and choose a common integer \(U\) in the sum class within \(Q\) of \(4\lambda_0s\). For one copy in either group choose the first three initial labels in their required classes within \(Q\) of \(\lambda_0s-3G,\lambda_0s-G,\lambda_0s+G\). Set the fourth to \(U\) minus the first three. It is in its required class within \(4Q\) of \(\lambda_0s+3G\). For copy \(j\), \(0\le j<B\), add \(jQ\) to each of the first three labels and subtract \(3jQ\) from the fourth. All copies retain the same sum. Within each book the two groups have different initial parities, and the copies in the same group are distinct.

At every date the label is \(\lambda_ts+O(G+T_-+J)\). More precisely, an initial offset is multiplied by \(\lambda_t/\lambda_0\in[1/2,2]\), and the additive error is \(O(T_-+J)\) in either direction because all intervening products of slopes also lie in \([1/2,2]\). For sufficiently large \(s\), all labels occupy one octave starting just below \(2s\), for example at \(2s-100G\) when \(G\) dominates the horizon. At date one, every tag-two entry is in one of the two right-hand books and therefore has true state greater than \(s\). At date two, every tag-one entry is in one of the two left-hand books and has true state less than \(3s\). Every other true state has limiting normalized size strictly between one and three. Thus all actual states are in \((s,3s)\). The increasing common update preserves order because \(3Z+c\) strictly increases on different integer labels with tags in \(\{1,2\}\). This also gives order in reverse. At a fixed date a fundamental octave makes the odd representatives distinct. At different dates the nominal physical values \(\lambda_t/c_t\) are distinct because their ratio is a nontrivial power of three times a power of two.

## Heights and lengths

The exact calendar gives \(2^{D_{0J}}=3^J\lambda_0/\lambda_J\), so \(Q=O(3^{T_-+J})\). Set \(N=T_-+J+2\). The margin between any two distinct nominal physical values at different dates is \(\gg N^{-4.055}\), since the logarithm of their ratio has the form \(a\ln2-b\ln3\) with \(1\le |b|\le N\). The same bound holds for each nonspecial distance from a folded size to two, three or four, using the reference dates one and two and their dyadic scalings. The elementary mean value theorem converts logarithmic distances on these compact intervals to absolute distances. Under the displayed condition on \(\beta,\tau_-,\tau_+\), we have \((G+N)N^{4.055}=o(s)\). Hence the required octave, distinctness and physical inequalities hold uniformly throughout the growing rectangle. Any finite irrationality-measure bound for \(\ln 3/\ln 2\) suffices in this last argument. For fixed windows, distinctness of the finitely many nominal values alone suffices. [Two-logarithm source and audit](../square/WOODS_ALL_HEIGHT_AUDIT.md)
