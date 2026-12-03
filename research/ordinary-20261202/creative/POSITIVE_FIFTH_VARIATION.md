# The fifth difference restricts both neighbouring convergents

Suppose the least and greatest odd sites of a nontrivial ordinary positive cycle satisfy \(s\le M<3s\), its least odd period is \(p\), and its maximum lies \(k\) ranks before \(3s+1\) in the [shared octave](RAW_TERNARY_CHART.md). Put \(q=A-p\), where \(A\) is the total valuation; let \(qw\equiv1\pmod p\). If \(8\le k\le15\), then
\[
 s>2^{-120}p^5,\qquad s b^6\|bw\|_p>2^{-170}p^6\quad (1\le b\le p^{1/16}),       \tag{1}
\]
where \(\|\cdot\|_p\) is distance to \(p\mathbb Z\). In particular both the preceding convergent denominator \(p_-\) and \(p-p_-\) exceed \(2^{-170}p^6/s\). With the external all-height [two-logarithm estimate](../coordinator/EVERY_CYCLE_ODD_SPREAD.md), these exceed \(2^{-171}p^{.945}\). The proof of (1) itself uses the elementary clock, the certified finite interval and the other inputs of the [fifteen-position theorem](../coordinator/EXTREME_RANK_MASKS.md). Specifically \(p>2^{33,554,432}\), \(p^2/s<1\) and \(1\le k\le15\). As in the [inverse clock theorem](INVERSE_CLOCK_GAPS.md), \(A/p\) is a convergent of \(\log_2 3\) and \(w\equiv\pm p_-\pmod p\).

## Nonnegative fifth differences on a fixed arc

Put the cutoff ten positions before \(2s\). Use its fundamental labels and tags \(Z,c\), spatial shift \(E\), and
\[
 Q(T)=(T-1)^2(T^2-1)(T^3-1)^2,
 \quad [T^j]Q=(-1,2,0,0,-3,0,3,0,0,-2,1).
\]
Write \(H=Q(E)Z,d=Q(E)c\), so the positive and negative coefficient masses are six. For \(k\ge11\) every winding-one arrival is forced two. For \(8\le k\le10\) use the compressed two-step equation of the [extreme-mask proof](../coordinator/EXTREME_RANK_MASKS.md), with width ten in place of sixteen. On the exceptional starts \(0\le r\le10-k\) its possible integer exits from \([-3,3]\) are given by \((9h+3d_r+2d_{r+q})/8\). In each row of the following table each mask fixes the same actual near-extreme tag bits on every start. The four entries count respectively masks with no exit, only positive exits, only negative exits, and exits of both signs.

| \(k\) | Neither | Positive | Negative | Both |
|---|---:|---:|---:|---:|
| 8 | 5 | 7 | 4 | 0 |
| 9 | 4 | 0 | 0 | 0 |
| 10 | 0 | 1 | 0 | 0 |

The [exact replay](check_fifth_variation.py) uses the physical endpoint tags at \(2s\) and \(M\) and allows all other eligible bits. The rational expression at the sole \(k=10\) start is \((9h+5)/8\).

On the arc \(.80<r/p<.90\) the corrected labels \(V_r=Z_r+4c_{r-q}\) satisfy
\[
                     G_r:=Q(E)V_r\ge0 .                                      \tag{2}
\]
Indeed, the [compressed sign-run argument](../coordinator/EXTREME_RANK_MASKS.md) up to its strict-sign alternative uses only the two equal coefficient masses, forced high rows, and actual exit signs. If the true \(H\) has one strict sign, the first and last forced values \(4g,4h\) on this two-step arc have that sign. Otherwise the absence of either exit in the table gives the corresponding one-sided bound \(g\le1\) or \(g\ge-1\). For \(k\ge11\) there are no exceptions and it gives both bounds. In all cases \(8h=9g+d_{r-q}\), \(|d|\le6\), and \(G_r=36(h-g)\). Thus \(G\) has one weak sign over the whole arc. A nonpositive sign is impossible. Take \(t=\lfloor p/10000\rfloor\) and convolve with the five positive factors \(1+E^a+\cdots+E^{(t-1)a}\), with strides \(a=1,1,2,3,3\), at \(r=\lfloor.81p\rfloor\). The support stays in the sign arc. The result, \(\prod_a(E^{at}-1)V_r\), is strictly positive. Its geometric contribution is at least \(s(t/(2p))^5\) since \(2^x-1\ge x/2\), whereas the total anchored error is less than \(96p\) by \(|V_j-Z_0 2^{j/p}|<3p\) and \(s>p^2\). This proves (2). For \(k\ge11\) a changing sign of \(H\) would give \(|g|,|h|\le1\) and consequently \(G=0\) over the arc; the same strict convolution excludes it. A strict negative \(H\) is excluded in the same way, so \(Q(E)Z\ge1\) at every fundamental rank in these cases.

No 5,000 consecutive values of \(G\) vanish in \((.810p,.811p)\). If they did, the homogeneous recurrence on these values of \(V\) would give a polynomial of degree at most four along every progression of stride six, since \(Q\mid(T^6-1)^5\). The [two-translates and nine-residues proof](SIXTEEN_RESIDUAL_RANKS.md) then applies, with this shorter stride in place of 60. Its nonconstancy also follows using stride 60, which is permissible and increases the true labels by more than four. The physical interval, auxiliary octave and bounded corrections are the same as there. In the preceding convolution at \(r=\lfloor.8101p\rfloor\), each coefficient at offsets between \(t/2\) and \(3t/4\) is at least \((t/32)^4\). The other four strides sum to nine, leaving the first unit stride to complete the offset. At least \(t/25000\) of those entries are positive integers. Since the result has magnitude at most \(160s\), this proves \(s>2^{-120}p^5\).

## The total positive mass

Now use the cutoff \(16b\) places before \(2s\) for the sixth-order stencil, as in [the inverse clock proof](INVERSE_CLOCK_GAPS.md). Within \(.801<r/p<.899\) the two cutoffs describe exactly the same fundamental labels and the same predecessor tags, with a constant shift of rank \(16b-10\). The fractions differ by less than .0001. Thus (2) holds there for \(V\) in the new chart as well. Put
\[
               J=[.81005p,.8111p]\cap\mathbb Z .
\]
Apply the five-stride positive convolution to \(G\) with \(T=\lfloor p/200\rfloor\) starting at \(\lfloor.8075p\rfloor\). Its support stays inside the weak-sign interval. Every index in \(J\) is in its central range of offsets from \(T/2\) to \(3T/4\). Its coefficient is at least \((T/32)^4\), so
\[
                         \sum_{j\in J}G_j\le 2^{62}s/p^4 .                  \tag{3}
\]
Here the upper bound on the full finite difference is \(160s\) and \(T\ge p/201\).

## Summing the sixth differences over ordinary stretches

Fix \(u=\|bw\|_p>0\), and put \(t=3\lfloor p/(2^{25}b u)\rfloor\). If \(t<100000\), then \(bu>2^{-41}p\), and the first bound of (1) already implies the second. Otherwise \(t\ge p/(2^{25}bu)\). Use the candidate starts \(.8102p<r<.8107p\). Remove every start whose chronological date is within \(16tu+4\) dates, in either direction, of one of the at most \(16b\) exceptional departures for the dilated sixth stencil. This removes at most \(16b(32tu+9)<.0001p\) starts, by the definition of \(t\) and \(b\le p^{1/16}\). There are more than \(p/4000\) retained starts. For each one, all \(r+bj\) with \(0\le j\le16t\) have dates in the same regular stretch, with three preceding dates inside. These ranks are in \(J\), since \(16bt\le48p/2^{25}\). The signed sixth difference \(P(E^b)V\), with strides \(1,1,2,3,4,5\) as in the inverse clock proof, has one weak sign on this progression. Its sign can depend on the chosen start.

At each retained start the positive sixth convolution and its 5,000-point zero obstruction from the [inverse clock proof](INVERSE_CLOCK_GAPS.md) give
\[
          |D_r|>2^{-40}t^6,\qquad D_r=\prod_{a=1,1,2,3,4,5}(E^{abt}-1)V_r .
\]
For the upper bound, factor the first five strides by those of \(Q\). The first four match and \(3\mid 4bt\) because \(3\mid t\). Thus \(D=(E^{5bt}-1)KG\), where \(K\) has nonnegative coefficients summing to exactly \(4(bt)^5/3\). All evaluations of \(G\) lie in \(J\). Summing over the retained starts and using (3) gives
\[
    2^{-52}p t^6<\sum_r |D_r|\le 2\|K\|_1\sum_{j\in J}G_j
                        <2^{64}(bt)^5s/p^4 .
\]
Indeed each fixed evaluation of \(G\), summed over distinct base ranks, is counted with weight at most \(2\|K\|_1\). Inserting the lower bound for \(t\) proves (1).
