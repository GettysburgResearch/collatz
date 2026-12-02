# A four-sum zero arc below three and a native obstruction at three

Use the [odd rank chart](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) and the [effective recurrence test](../coordinator/EFFECTIVE_RANK_RECURRENCE.md). Let the cycle have odd minimum \(s\), maximum \(M\), odd period \(p\), total valuation \(A\), fixed phase \(v=1/8\) and \(\alpha=A/p-1\). Fix a window of offsets of width \(W\). Suppose all its fundamental rows with mixed tags belong to
\[
 I=[v-\epsilon,v+\eta+\epsilon],\quad \eta=\log_2(M/(2s)),
\]
and every row above this interval has all its unwrapped tags equal to two. The low rows have common tag one. The errors \(\epsilon\) allow for both rank discrepancy and \(W/p\). Assume \(0.5849<\alpha<0.5851\), \(0<\epsilon<1/1000\), \(\eta+2\epsilon<\alpha\), and \(M\ge2s\). These conditions let the physical ratio approach three from below when the errors decrease.

For two multisets of four offsets, write \(H_r\) for the difference of their label sums and \(d_r\) for the corresponding difference of their tag sums. The exact next fundamental row satisfies
\[
  2^b H_{r'}=3H_r+d_r,\qquad |d_r|\le4.
\]
A constant row forces \(d_r=0\). An equal-length difference at a constant-one row is even because every label is odd. At a constant-two row it is divisible by four because every label is two modulo four. Write \(f=r/p\).

* If \(H_r=0\) and \(H_{r'}\ne0\), the departure is mixed. A winding-one step gives \(f'=f+\alpha>v+\eta+\epsilon\) and \(|H_{r'}|\le2\). Divisibility by four rules this out.
* A winding-two departure gives \(d_r=\pm4\) and \(H_{r'}=\pm1\). Both constant rows exclude an odd difference. Consequently
\[
 v-\epsilon\le f'\le v+\eta+\epsilon+\alpha-1<0.30.
\]
The next winding is one, and its arrival exceeds \(v+\eta+\epsilon\) because \(\eta+2\epsilon<\alpha\). Its difference has magnitude at most \(7/2\) and is divisible by four, hence it vanishes.

Thus any four-sum difference which is zero once is zero at every fundamental rank with fraction in \([1/2,3/4]\). This supplies a longer interval than the sparse recurrence test requires. The strict inequality in the line of hypotheses matters.

## An ordinary matched-sum control with ratio three

Let \(s=36028797018963969\). The initial labels are \(2s\) plus the following signed offsets, in the order of the two four-sums:
\[
 (-606447,-501847,1937399,1260343),\qquad
 (325620,722612,68788,972428).
\]
All eight labels are distinct. At every date reconstruct the odd state by dividing its label by one if odd, or by two if it is two modulo four. The [exact replay](check_four_sum_seam.py) verifies every native odd-to-odd edge, the physical bounds \([s,3s]\), and preservation of the order of all eight labelled paths throughout. No divisions by four occur when recovering the odd states. With common windings
\[
  (1,2,1,2,2,1,2,1,2,1,2,2,1)
\]
the two sums have successive differences
\[
 (0,-2,-2,-4,-3,-2,-3,-2,-4,-3,-4,-3,-2,-4).
\]
The slopes and the physical congruences of individual trajectories permit a four-sum collision to persist through all thirteen edges as a nonzero difference. This tests local arguments at the threshold; a common periodic orbit for these starts is an additional assumption.

## The remaining seam with four ordered books

Give each of four users a disjoint offset interval, ordered by spatial rank. Each comparison uses one positive and one negative term in each interval. The initial collision in the preceding control starts with a winding-one departure of magnitude two. That departure cannot survive with this coloring at \(M\le3s\). Up to interchange of signs, every positive old tag is two and every negative old tag is one. Every positive old label is at least \(2s\) and each still has tag two at the next date. A negative term with next tag one has old label \(Z\) satisfying \((3Z+1)/2\le3s\), therefore \(Z<2s\). Integrality at the next winding-two date forces exactly two negatives to have next tag one. They would both precede the smallest positive, contrary to one term of each sign in each ordered interval.

There is a different winding-two initial departure. An exact control takes \(s\) as above and uses the common center \(96076792050570584\). Add the offsets
\[
 (-2038914,-527234,512442,2183834),\qquad
 (-1941823,-295711,422757,1944905).
\]
The two entries with the same position in these lists occupy a common spatial interval disjoint from each of the other three pairs. The next twelve windings are
\[
 (2,1,2,1,2,2,1,2,1,2,1,2).
\]
The successive four-sum differences are
\[
 (0,1,2,2,4,3,2,3,2,4,3,4,3).
\]
The first four tag-sum differences are \(4,1,2,2\). Every source is a positive odd integer after removing its prescribed tag, every native edge stays in \([s,3s]\), and all eight labels retain their original order. The replay verifies these statements for both controls. Hence the ordered argument disallows one of the two seam departures and the other occurs in a fully ordinary open configuration.
