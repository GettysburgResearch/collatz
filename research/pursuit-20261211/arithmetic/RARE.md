# Occupation in translated intervals, allowing visits to 7 modulo 8

**Proposed written result.** Let \(x_0,\ldots,x_{n-1}\) be any finite simple positive shortcut trajectory, with no restriction on its parity sequence. Put \(J=\#\{0\le i<n:x_i\equiv7\pmod8\}\). For every interval I of X consecutive positive integers,
\[
       \#\{0\le i<n:x_i\in I\}
            \le C X^{3/10} + 3\,752\,000\,000 J .                 \tag{1}
\]
The absolute constant C is ineffective and independent of the location of I. The coefficient of J is intentionally very large. In a family with \(J=o(n)\), any interval containing a fixed positive fraction of all n states has length \(\gg n^{10/3}\). This includes a full primitive period. It also includes prefixes of an escaping orbit on which the hit frequency tends to zero.

There is a more local version. For \(N=\lceil (\log_2 X)/50\rceil\ge1\) set \(H=938000N\). Apart from at most \(C X^{3/10}\) of the dates in I, each such date has at least \(N/4000\) hits among its next H dates, counting the date itself and using only dates in the path. This is a lower bound conditional on sufficiently many visits to a narrow interval. It does not prove that any given infinite path visits 7 modulo 8.

## An estimate at a single scale

Retain the notation and proof of [the avoiding case](SEVEN.md), using M for its scale N. Among the integers in **any** interval of length \(2^{50M}\), count those with at most \(M/1000\) occurrences of 111 in their first \(67M\) parity bits, allowing overlaps, and satisfying
\[
           Q_t\ge\theta t-0.006 M\qquad(t=18M,67M).
\]
The count is \(O(2^{14.994 M})\). Here are the changes needed in that proof.

1. Write \(x=B+z\), \(1\le z\le 2^K\), \(K=50M\), where B is any nonnegative integer. The residue formula at the first endpoint is unchanged. The interval of possible endpoints at fixed Q is now translated by \(B3^Q/2^K\). Subtract the fixed translation \(\lfloor B/2^K\rfloor 3^Q\) before bounding the number of choices of the multiple of \(3^Q\). The translated endpoint is between 0 and \(3\cdot3^Q\). The translation reappears in the dyadic Fourier equation as a fixed phase. Its size does not enter arithmetic separation. There is still at most one original start per K-bit prefix.
2. Give each word w weight \(19^{q(w)}2^{-16h(w)}\), where h counts occurrences of 111. Cap the number of trailing ones at two, charging a new hit on a 1 from state two. Writing \(u=8.392\), \(b=19/2^{16}\), the three one-word potentials \(1,(u-1)/19,1/(u-b)\) bound the next-step growth by u since \((u-b)(u(u-1)-19)\ge19^2\). In the four-word inequality (3) of the avoiding proof, also allow a of the remaining \(4-i-j\) words to take a 1. Multiply the summand by \(\binom{4-i-j}{a} b^a\), replace the next potential by \(F_{4-u'-v-a,u'}\) where \(u'\) is the number of 1 choices in state zero, and require \(u'+v+a\equiv e\pmod2\). The same factor 3086 works. [Lean verifies the enlarged transfer and its iteration](Rare.lean) after clearing the four denominators per step.
3. Restrict each length-\(16M\) chunk separately to \(h\le M/1000\). In a suffix of length d, splitting into disjoint triples bounds the number of ones by \(2d/3+1+M/1000\). Thus the carry has binary log at most \((32/3+0.001)\gamma M+O(\log M)\), strictly below \(17M\) by a linear margin. Also \(\gamma Q_{18M}\ge(18-0.006\gamma)M>17M\). This gives precisely the two margins needed by the arithmetic separation proof.
4. Weighting the pieces separately omits hits across the cuts, increasing their product weight. Each original start contributes weight at least \(19^{67\theta M-0.006M}2^{-0.016M}\). In the last exponent calculation the extra charge per M is at most \(0.006(4.25)+0.016\), since \(19^4<2^{17}\). Adding this to 14.951 gives 14.9925. Absorb the polynomial in M into the remaining margin to 14.994.

This proves the estimate assuming the written arithmetic and Fourier argument in the avoiding case.

## Passing to the whole path

Use the original N, enlarging I to length \(2^{50N}\). Set aside the last H dates, absorbed into the first term of (1). Consider only dates with \(x_i\in I\) and fewer than \(N/4000\) hits over the H dates starting there. We bound the number of these dates. Small N may be handled trivially by simplicity, so take N arbitrarily large.

Initially the dates under consideration are at offset zero in one interval at scale \(M=N\). At each stage of a tree, a node has a fixed offset from the original dates, and an interval of length \(2^{50M}\) containing their current states. Stop at \(M\le N/4\), where simplicity leaves at most \(2^{12.5N}\) dates at that node. Otherwise, test the next \(67M\) bits. The number of triples 111 in them is less than \(N/4000\le M/1000\), since these bits lie within the original horizon as checked below. The dates passing both odd-count tests at this node number \(O(2^{14.994 M})\) by simplicity and the estimate above. End their branches.

Split the other dates according to one failed test time t (use the earlier one if both fail) and its exact count \(Q_t\). Advance the offset by t. With the count fixed, the affine endpoint lies in an interval of diameter at most
\[
           2^{50M-0.006\gamma M}+(3/2)^{67M},
\]
using \(C(w)\le3^t\), which follows by replacing all bits by ones. Regardless of the location of the previous interval, this fits in \(2^{50M'}\) consecutive integers for large M, where \(M'=\lfloor 9999M/10000\rfloor\). Indeed \(0.006\gamma>0.005\) and \(67(\gamma-1)<40\). Each resulting node has a single fixed offset and a single interval again.

There are at most 14000 tests in a branch since \((9999/10000)^{14000}\le e^{-1.4}<1/4\). The time used is at most \(14000\cdot67N=H\), including the entire final test. The tree has polynomially many nodes in N, since each level branches into at most \(2(67N+1)\) children per node and the depth is bounded absolutely. Therefore all terminal and successful node counts together are \(O(2^{15N})=O(X^{3/10})\). This proves the local version.

For the other initial dates, each of their length-H windows contributes at least \(N/4000\) hits and any one hit is charged at most H times. This gives at most \(4000 HJ/N\) such dates and proves (1).

## A cycle consequence in the avoiding case

Let m be the minimum, p the odd period, A the shortcut period, and Y the maximum of a primitive positive cycle avoiding 7 modulo 8. By summing (1) over dyadic shells starting at m, weighted by the reciprocal of the lower endpoint,
\[
  0<A-p\gamma=\sum_{x\ \mathrm{odd}}\log_2(1+1/(3x))
                 \ll m^{-7/10}.
\]
Using [Chudnovsky, arXiv:2610.28079v1, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11) as an external input gives \(A-p\gamma\gg_\epsilon p^{-2-\epsilon}\) for each \(\epsilon>0\), since 3 and 2 are multiplicatively independent. This also holds for unreduced pairs by reducing the fraction first. Therefore
\[
 p\gg_\epsilon m^{(7/10)/(2+\epsilon)},\qquad
 Y\gg p^{10/3}\gg_\epsilon m^{(7/3)/(2+\epsilon)}.
\]
In particular every unbounded family of such cycles would satisfy \(\liminf \log Y/\log m\ge7/6\). Bounded m allows only finitely many cycles by determinism. This argument does not bound the largest possible Y from above. The logarithm theorem is used only in this last section. Its formalization was not run here.
