# Every low bad run entry at the least smooth core escapes in logarithmic time

Call an integer bad if its positive ordinary Collatz orbit misses 1, and let `core` strip all factors of two and three. Suppose \(u\) is the least core of any bad integer. Let \(y\equiv1\pmod 6\) be bad with \(y\le6u\). Starting at \(y\), an actual odd-run entry exceeds \(6u\) within \(O(\log(2u))\) ordinary shortcut clocks. This holds for every such entry and for every value of the least exponent \(h\) with \(3^h u\) bad. It bounds a physical exit from a fixed height interval. The orbit above that interval is unresolved.

More precisely, the last run either has length at least three, in which case the next run at the crossing entry has a nonsingleton exit, or it has length two and the crossing entry lies in
\[
                      6u<y'\le (54u+5)/8.
\]
The logarithmic order cannot be improved using just the run, height, and cofactor inequalities in the proof. Positive ordinary trajectories satisfy these specific local conditions for arbitrarily long segments of order \(\log u\), without asserting any bad basin color for them.

The [least-core launch](../coordinator/LEAST_CORE_CROSSING.md) already handles starts below \(2u-1\), and gives a three-run conclusion for the selected value with \(h=1\). The [PR205 excursion](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md) uses a numerically minimal bad multiple, with a wider admissible range of run lengths and a power deadline. Here the narrow ratio of launch heights gives a logarithmic deadline uniformly in the valuation.

## The surviving interval

Use \(T(2z)=z\) and \(T(2z+1)=3z+2\). Write \(y+1=2^m a\), with \(a\) odd. For a bad \(y\equiv1\pmod6\), \(1<y\le6u\), its half-neighbor \((y-1)/2\) is a positive multiple of three below \(3u\), and is good. The physical PR205 alternative forces a singleton exit. Its next odd entry is
\[
 F_m(y)=\big((3/2)^m(y+1)-1\big)/2\equiv1\pmod6.
\]
If that next entry is still at most \(6u\), it too has a singleton exit. Therefore \(2F_m(y)+1=3^m a\) is bad. Since \(3\nmid y+1\), its core is exactly \(a\), so \(a\ge u\). In particular the run has length one or two, and length two requires \(y\ge4u-1\). At a site below \(4u-1\) every remaining interior edge consequently has length one and strictly decreases. Its third iterate under \(F_1\) is \(1+(3/4)^3(y-1)<2u-1\) for \(u\ge5\). A further interior edge is impossible there. A bad starting value at most \(6u\) requires \(u>2^{68}\) by the published positive verification below \(2^{71}\). [Bařina, 2025](https://doi.org/10.1007/s11227-025-07337-0)

There is no repetition within the low chain. Such a repetition would give a nontrivial cycle of singleton runs. The preceding observation puts all its entries in \([4u-1,6u]\). The largest odd value in a run ending at \(y'\) equals \((4y'-1)/3\), obtained immediately before its last odd step. All odd values in the cycle would therefore lie in \([4u-1,8u]\). This contradicts the [all-height odd spread larger than 2.94](../coordinator/EVERY_CYCLE_ODD_SPREAD.md), whose external inputs are recorded there.

## Only linearly many words at logarithmic depth

Put \(z=\log_2 u\), \(k=\lceil\log_2(2u+1)/2\rceil\), \(D=\log(3/2)\), and \(\beta=\log_{3/2}2\). Consider \(k\) consecutive edges with all \(k+1\) entries in \([4u-1,6u]\). For \(t_i=\log_{3/2}((y_i+1)/(4u))\) and \(S_i=m_0+\cdots+m_{i-1}\), the exact identity \(y_{i+1}+1=(3/2)^{m_i}(y_i+1)/2+1/2\) gives
\[
 t_i=t_0+S_i-i\beta+e_i,\qquad
 0\le e_i\le k/(2u),\qquad 0\le t_i\le1+1/(2u).
\]
Indeed each logarithmic error is at most \(1/(6Du)<1/(2u)\). For fixed \(t_0\), the integer \(S_i\) equals \(\lceil i\beta-t_0\rceil\) unless \(i\beta-t_0\) is within \(\tau=(k+1)/u\) of an integer. At each such position at most the ceiling and its two neighbors need be considered.

For every integer \(d\ge1\), take the nearest integer \(n\) to \(d\beta\). Then \(1\le n\le2d\) and \(3^n,2^{n+d}\) are distinct integers with ratio within a factor two. Therefore
\[
  \|d\beta\|=|\log(3^n/2^{n+d})|/D\ge 2^{-3d-1}.
\]
Divide the indices \(1,\ldots,k\) into consecutive blocks of length at most \(r=\lfloor z/6\rfloor\). At \(z>68\) there are at most four blocks, and distinct positions in one block have circular separation at least \(1/(2\sqrt u)>2\tau\). The last inequality follows from \(2(z+5)<2^{z/2}\). Thus there are at most four ambiguous positions for each \(t_0\).

On the interval \(0\le t_0\le1+1/(2u)\), cut at each position where \(i\beta-t_0\) is an integer or has distance \(\tau\) from one. Each of the three kinds of cut occurs at most twice per \(i\). Counting also the cut points themselves gives at most \(12k+3\) pieces. On each piece the reference ceilings and the set of ambiguous indices are fixed, so there are at most \(3^4(12k+3)\) cumulative sum lists. Each determines its physical run word.

The raw parity word is \(O^{m_0}E\cdots O^{m_{k-1}}E\) and fixes one initial residue modulo \(2^{k+S_k}\). This elementary parity coding follows by lifting the next bit with odd coefficient \(3^{S}\). Since \(2^{k+S_k}\ge2^{2k}>2u+1\), there is at most one integer in \([4u-1,6u]\) for each word. Distinct visited starting sites that still have a full \(k\)-edge window in this interval thus number at most \(3^4(12k+3)\). There are at most \(k\) terminal high sites, and at most four subsequent low sites before the crossing. All interior runs cost at most three raw clocks. The final crossing run costs at most \(1+\log_2(6u+1)\) clocks. This proves the claimed deadline.

A run of length one cannot cross because it decreases. A crossing run of length two has \(y'=F_2(y)=(9y+5)/8\). If \(m\ge3\), then \(a\le(6u+1)/8<u\), so \(2y'+1=3^m a\) is good. The crossing entry has a nonsingleton exit by the same positive merger alternative.

## Application at valuation two

If \(9u\) is bad and \(3u\) is good, then \(2u-1\) is good. For \(u\equiv3\bmod4\), its exit has \(3u\equiv1\bmod4\) and it joins \(u-1\), which is good. For \(u\equiv1\bmod4\), its next entry is \(v=(3u-1)/2\). The upper neighbor \(2v+1=3u\) and the lower neighbor \((v-1)/2=3(u-1)/4\) are both good, so \(v\) is good. The possible \(u=1\) has \(9u=9\) good directly.

If \(9u\) has a nonsingleton first exit, then \(9u-1\) and hence \(4u-1\) are bad, since the latter reaches \(9u-1\) in two odd steps. Were \(u\equiv1\bmod4\), that smaller precursor would have a nonsingleton exit and would join the good \(2u-1\). Thus \(u\equiv3\bmod4\), and \(s=(9u-1)/2\equiv1\bmod6\) is an actual bad entry below \(6u\). Its trajectory crosses by the logarithmic deadline. In particular \(u\equiv5\bmod8\) is impossible for a least-core exponent two, as \(9u\equiv5\bmod8\) has a nonsingleton first exit.

## Positive controls at the order of the bound

For each \(k\), select \(t\in[0,1)\) so all \(\{t-i\beta\}\), \(0\le i\le k\), stay at least \(1/(4(k+1))\) from either endpoint. The excluded arcs have total length at most one half. The successive representatives define a word \(m_i\in\{1,2\}\) by \(\{t-(i+1)\beta\}=\{t-i\beta\}+m_i-\beta\). Prescribe its ordinary raw word and an odd sentinel. The binary residue for the launch is compatible with being one modulo three. Choose a positive lift \(y\) of size comparable to \((k+1)^2 2^{3k+10}\), then take an odd ternary unit \(u\) within three of \((y+1)/(4(3/2)^t)\). The initial phase error and the sum of all \(k\) positive additive errors are \(O((k+1)/u)\). They fit inside the prescribed margin for sufficiently large \(k\) (or by increasing the absolute lift constant). Thus every tested entry is in \([4u-1,6u]\), every raw exit is singleton, and each cofactor \((y_i+1)/2^{m_i}\) is a ternary unit at least \(u\). Since \(\log u=O(k)\), these are physical controls of the asserted order. Their local inequalities alone carry no conclusion about bad basin membership. [Replay](check_logarithmic_core_escape.py)
