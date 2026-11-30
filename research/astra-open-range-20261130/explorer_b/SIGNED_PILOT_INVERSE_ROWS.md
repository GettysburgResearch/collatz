# Opposite grade signs on genuine inverse rows of one root

**Source-qualified written theorem.** Let \(T\) be the one-halving Collatz shortcut, \(Q_j\) its number of odd departures through date \(j\), and \(E_j(x)=T^j x-3^{Q_j(x)}2^{-j}x\) its nonnegative additive carry. Fix a sufficiently large positive odd \(m\) prime to three. Set \(q=\lceil40\log m\rceil\), \(r=(3/4)^q\), \(K=\sqrt{q\log q}\) and \(h=\lceil B K\rceil\), with an absolute fixed \(B\) chosen below. There is an absolute fixed \(F\ge1\). Put \(s=2q+h\). There are two populations of genuine positive ancestors \(u\) with \(T^su=m\). For the first population \(e=Q_s(u)=q+h\), and
\[
 -3h/2\le Q_{2s}(u^2)-2e\le-h/2,
 \qquad Q_{2s+4h}(u^2)>2e.                                      \tag{1}
\]
It contains \(\gg r^{-1}3^{-h}/\sqrt q\) distinct ancestors. For the second population \(e=q+1\) and \(h/2\le Q_{2s}(u^2)-2e\le3h/2\). It contains \(\gg r^{-1}/\sqrt q\) ancestors. On either population
\[
 0\le m-3^e2^{-s}u\le F+1,\qquad
 \max_{2s\le j\le2s+4h}E_j(u^2)\le q^D                              \tag{2}
\]
for a fixed absolute \(D\). These claims are pointwise in the choice of the target \(m\) above the common onset. No square comparison or component hypothesis enters the construction.

## Two finite signed prefixes

Use the [PR215 physical fixed-total bounded-offset atom floor, (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md). On writing \(U\) for the odd-to-odd map, it gives \(\gg r^{-1}/(3^a\sqrt q)\) distinct positive odd \(z\) in any prescribed unit class modulo \(3^a\) with \(a=o(q)\), such that
\[
 U^qz=m,\quad S_q(z)=2q,\quad \beta=m-rz\in[0,F].                  \tag{3}
\]
Here \(S_q\) is the total halving exponent. Indeed every word of this total has weight \(2^{-2q}\), and the source unit congruence is one residue of the offset modulo \(3^{q+a}\). Distinct words at the specified depth yield distinct genuine sources. The floor applies also when \(m\) is periodic. The interval \(I=[(m-F)/r,m/r]\) contains all selected \(z\).

For (1) impose \(z\equiv-1\pmod{3^h}\), write \(z=3^h v-1\), and take \(u=2^h v-1\). All of its first \(h\) departures are odd, and \(T^hu=z\). The combined root carry is \(\beta+r((3/2)^h-1)\le F+1\) for large \(q\). The square has the same first \(h+1\) parities as \(1\), since its input is \(1\bmod2^{h+1}\).

For the other sign impose \(z\equiv2^{-h}\pmod3\), write \(z=3v+z_0\) with \(z_0\in\{1,2\}\), and take \(u=(2^h z-1)/3=2^h v+b\), \(b=(2^h z_0-1)/3\). Its first departure gives \(2^{h-1}z\); the remaining \(h-1\) halve to \(z\). The combined root carry is \(\beta+r2^{-h}\). The square has the same first \(h+1\) parities as the dyadic-integral rational \(1/9\). The latter follows \(1/9,2/3,1/3,1,2,1,\ldots\). This rational calculation fixes a finite parity prefix on ordinary positive lifts. In both cases the square prefix has grade \(p=(h+1)/2+O(1)\) and physical carry at most two, by evaluating the same affine word at \(1\) or \(1/9\).

## Grades on each entire cofactor interval

In the first construction put \(b=-1\). In both, the full interval of integer \(v\) cut out by \(z\in I\) has length \(M\asymp V/m\), where \(V\) is its right endpoint. In the first case \(V=(m/r+1)/3^h\), in the second \(V=(m/r-z_0)/3\). Write \(L=\log V\); thus \(0.079<(\log m)/L<0.081\) for every sufficiently large \(m\), with onset allowed to depend on fixed \(B\). The genuine row (3) is a proportion \(\gg1/\sqrt q\) of this entire cofactor interval in either case.

After the prescribed square prefix the exact physical polynomial is
\[
 G(v)=T^{h+1}((2^h v+b)^2)=2^{h-1}3^p v^2+3^p b v+T^{h+1}(b^2).
\]
Its linear coefficient is odd, and its quadratic coefficient is even. Its divided difference is odd, so it permutes every binary quotient. The ratios of the linear and constant coefficients to the quadratic coefficient are bounded in absolute value: \(|b|\le2^h\), and the constant is the common linear-on-input word evaluated at \(b^2\), with additive carry at most two as above. Set \(s_0=\lfloor L/4\rfloor\). Since \(M\gg2^{s_0}\), the initial \(s_0\)-bit word from \(G(v)\) has bounded likelihood relative to a fair word for uniform \(v\) on the interval.

Here is the real grid comparison in the remaining blocks. Take a postprefix date \(s_0\le t\le 2s+4h-(h+1)\), a candidate grade \(k=t/2+O(K)\), and \(\alpha=3^k/2^t\). Put \(A=\alpha2^{h-1}3^p\), \(Y'=AV^2\). Uniformly \(A\le V^{-0.03}\) eventually since \(h=o(L)\) and \(\nu=\log2-(\log3)/2\). For each \(P=2^j\le V^{1/1000}\), every subset of residues of \(\lfloor\alpha G(v)\rfloor\bmod P\) has its uniform mass up to \(O(V^{-c})\), with an absolute \(c>0\). If \(Y'\ge V^{3/4}\), then \(M^2 A\gg Y'/m^2\ge V^{0.58}\). The ordinary quadratic second derivative bound at frequency \(l\) is \(O(\sqrt{l A/P}+1/(M\sqrt{l A/P})+1/M)\), without restrictions on the linear term. Erdős–Turán through \(V^{1/100}\) and a sum over the \(P\) cells gives the claimed error. If \(Y'<V^{3/4}\), the image length \(W\asymp AVM\asymp Y'/m\) satisfies
\[
 W\ge m\exp[-O_B(K)]\ge V^{0.07}.
\]
Indeed \(e^{-4q\nu}=r^2\), the extra dates and logarithms of the factors \(2^h,3^h\) are all \(O_B(K)\), and \(V=(m/r)\exp(O_B(K))\). The derivative is \(O(AV)=O(V^{-1/4})\) and varies relatively by \(O(M/V)\) over the interval. Removing incomplete periods costs \(O(P/W)\), and counting individual lattice points in the at most \(O(W+1)\) preimage intervals costs \(O((W+1)/M)\). This proves the grid comparison. Its error exponent and admissible grid size are independent of the fixed constants multiplying \(K\). [Physical integer-grid argument and its classical quadratic estimate](PRIME_SQUARE_FIXED_TARGETS.md#2-comparing-binary-tests-inside-one-fibre) · [Unsteered matched row](../explorer_a/MATCHED_SQUARE_STATES_FROM_EVERY_ROOT.md)

Partition the postprefix dates after \(s_0\) into a bounded number of blocks, each with length between \(c_1 L/3\) and \(c_1 L\), for fixed small \(c_1\) with \(2^{c_1 L}\le V^{1/1000}\). The number has an absolute bound independent of \(B\), since \(q/L\) has a fixed limit and \(h/L\to0\). On a fair block of length \(j\) the maximal centered grade costs \(O(q^{-a})\) beyond \(C_a K\), by maximal Hoeffding. From its own start the block carry \(E_i^{\rm blk}\) has expectation \(i/4\) at each prefix, since \(E'=(3^d E+d)/2\) for the next independent fair bit \(d\). The block multiplier \(M_i=3^{Q_i}2^{-i}\) is a nonnegative mean-one martingale. Therefore, for each fixed \(a\), outside rate \(O(q^{-a})\), **all** prefixes satisfy \(E_i^{\rm blk}\le q^{a+3}\) and \(M_i\le q^{a+1}\), by Markov and a sum over \(i\), and by Doob's maximal inequality, respectively.

If the old carry from the full square is \(\le q^{D_j}\), its physical state is a shift of \(\lfloor\alpha G(v)\rfloor\) by an integer from \(0\) to \(q^{D_j}+1\). Indeed the postprefix carry alone is nonnegative and bounded by the full carry. Apply the grid test to every such shift and each of the \(O(q)\) possible good old grades, before selecting the actual one. Take \(a>D_j+8\); the total exceptional fraction in the entire interval stays \(O(q^{-4})\). At every prefix the new full carry is \(M_i E_{\rm old}+E_i^{\rm blk}\le q^{D_j+a+4}\). This also works on the initial \(s_0\) fair-dominated block with old carry at most two. After the bounded number of blocks, with absolute constants \(C,D\), all but \(O(q^{-3})\) of the full interval satisfy
\[
 \max_{h+1\le j\le 2s+4h}|Q_j(u^2)-j/2|\le CK,
 \qquad \max_{h+1\le j\le2s+4h} E_j(u^2)\le q^D.                    \tag{4}
\]
The number of blocks, fair bounds and exponent increments used to choose \(C,D\) are independent of the fixed pilot amplitude \(B\). Choose once \(B>4C+10\); the real-grid estimates above then hold uniformly past a common onset. Deleting (4)'s exceptions costs a vanishing fraction of each genuine row, by (3). At date \(2s\) the grade center is \(2q+h\), whereas twice the true root grades are \(2q+2h\) and \(2q+2\). At \(2s+4h\) the center is \(2q+3h\). These inequalities give (1), (2) and the assertion for the other sign.

## Removing the residual power of three

On the negative row take the first date \(2s+\kappa\) after \(2s\) at which the square grade equals \(2e\). By (1), \(1\le\kappa\le4h\), and with \(E=m-3^e2^{-s}u\) the integer
\[
 W=2^\kappa T^{2s+\kappa}(u^2)=(m-E)^2+2^\kappa E_{2s+\kappa}(u^2)
\]
is in the actual ordinary component of \(u^2\). Thus \((m-F-1)^2\le W\le m^2+2^{4h}q^D\). The error \(2^{4h}q^D\) is \(m^{o(1)}\). The fixed-root selection in this proof guarantees the sign needed for this exact clock and dyadic correction. Earlier source-native fluctuations alone do not guarantee it. Explorer A's companion counts distinct physical integers in this common unscaled window. No constancy of the square marks over the whole window follows from the individual identities.
