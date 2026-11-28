# A repetition budget for shrinking record gains

Consider any escaping positive raw trajectory. Choose an arbitrary
decomposition of a tail of its true parity word into consecutive
blocks \(W_j^{k_j}\), with lengths \(L_j=|W_j|\ge1\) and finite
multiplicities \(k_j\ge1\). Let \(x_j\) be the first actual positive
state of the block, \(p_j=\xi(x_j)\) and
\(\delta_j=q(W_j)\log3-L_j\log2\). No word, clock, primitive-period
or frequency assumption is made on the contracting blocks.
Suppose only that the positive \(\delta_j\) are bounded above. Then
\[
 \sum_{j:\delta_j>0}\delta_j
       \left(\frac1{L_j}+\frac1{\log p_j}\right)=\infty.             \tag{1}
\]
All sums may omit a bounded initial part. In particular compression
of repeated positive motifs down to single copies must still leave
divergent total positive log gain. Arbitrarily many repeats of a
fixed true word cannot recover a summable sequence of prototype gains.

In fact \(x=x_j\) and \(x'=T^{L_j}x\) share their next
\((k_j-1)L_j\) actual parity bits. The native parity bijection gives
\[
                2^{(k_j-1)L_j}\mid(x'-x).
\]
They are distinct on an escaping trajectory. When \(\delta_j>0\)
the positive affine intercept gives \(x'>x\), and
\(x'\le\xi(x')=e^{\delta_j}p_j\). Thus exactly
\[
   k_j\le1+\frac{\log(x'-x)}{L_j\log2}
        \le1+\frac{\log p_j+\delta_j}{L_j\log2}.
\]
Since \(\log p_{j+1}=\log p_j+k_j\delta_j\), on positive blocks
\[
 \log\log p_{j+1}-\log\log p_j
      \le \frac{k_j\delta_j}{\log p_j}
      \le \frac{\delta_j}{\log p_j}
        +\frac{\delta_j}{L_j\log2}
           \left(1+\frac{\delta_j}{\log p_j}\right).
\]
On other blocks the difference is nonpositive. The telescoped left
side tends to infinity on escape; bounded positive prototype gains
give (1). This uses actual forward integer realization, not just the
real drift of the words.

For example let \(a_n/b_n\) be the upper convergents of
\(\beta=\log_3 2\), and allow each positive prototype word of a tail
to be an arbitrary arrangement of \(a_n\) odd steps in \(b_n\) raw
steps for one of these indices. If the number of positive blocks
assigned to index \(n\), *before* expanding the specified repetitions,
is \(O(b_n^{1-\epsilon})\) for some \(\epsilon>0\), the tail cannot
escape. Indeed its positive prototype log gains satisfy
\(0<a_n\log3-b_n\log2<(\log3)/b_n\), and the convergent denominators
grow at least geometrically over pairs of indices. Their total from
the displayed multiplicities converges, contradicting (1). A more
precise count may use the denominator of the immediately following
convergent in the upper bound. Contracting pieces may be inserted
with arbitrary complexity, length, and multiplicity. No balanced or
Sturmian assumption on the arrangements of the positive words
is involved.

The test applies to record excursions, including the regime in
[the physical-upward law](PHYSICAL_FIRST_UP_RECORD_ROWS.md).
If all relative physical record jumps tend to one, all sufficiently
late record states are even: an odd record would immediately produce
a new physical record of ratio greater than \(3/2\). The ratio of
corrected heights between successive record states tends to one as
well, since \(F=x/\xi(x)\to1\) along the native tail. Each positive
record-to-record homogeneous increment then tends to zero and its
clock length tends to infinity by discreteness at any bounded clock.
Decompose the sequence of record-to-record words into maximal runs
of identical words. A final infinite repeated word would make the
positive parity sequence periodic from an ordinary state, hence
that state the unique rational affine fixed point for the period;
its orbit would repeat. Therefore the decomposition has finite runs
on escape. Formula (1) now gives an additional arrangement
restriction in this critical-frequency regime. It gives no upper
bound for the number of distinct single-use excursions at comparable
clock and gain. That is a genuine remaining possibility.

[Finite native control](check_record_repetition.py) independently
recovers the divisibility and the integer repetition bound on short
raw trajectories. The estimates above follow from the all-length
parity bijection.

## Ordinary spacing of positive-gain records

There is also a repulsion estimate without any repetition hypothesis.
If \(x,y\) are successive homogeneous-gain record states on a true
positive trajectory, and their intervening word has clock \(L\),
odd count \(q\) and multiplier \(A=3^q2^{-L}>1\), then
\[
                  y-x\ \ge\ (A-1)x+q/2.                              \tag{2}
\]
Indeed every proper forward prefix from \(x\) has multiplier at most
one. Each odd step adds \(1/2\), subsequently multiplied by its
remaining suffix gain, which is at least one, including the empty
suffix. The same bound holds between any two strict homogeneous
records: the final multiplier dominates every earlier prefix, so
every such suffix still has gain at least one.

For successive *physical* records on an escaping positive trajectory
with \(A>1\), (2) holds with \(c_*q/2\) in place of \(q/2\), for
the absolute simple-segment packing constant \(c_*>0\). In fact,
for any suffix from a previously visited raw state \(z\) to \(y\),
its gain is \(P(y)/P(z)=(y/z)F(z)/F(y)\ge c_*\), since \(z\le y\).
The intervals between consecutive physical records of nonpositive
log gain carry only finite total logarithmic growth:
\(\log(y/x)=\log A+\log(F(y)/F(x))\), and the latter correction
is nonnegative with bounded telescoping sum along the entire
simple escape trajectory. In particular the total discarded log
width after any late record tends to zero.

Let \(\beta=\log_3 2\). The positive-gain condition gives
\(q>\beta L\). The explicit two-logarithm estimate
\(|q/L-\beta|\ge(1200 L^{143/10})^{-1}\), quoted with its
Lagarias source in [Weaver 84, (42)](https://rstation.ai/problems/collatz/papers/84),
gives \(\log A\gg L^{-133/10}\).
It follows from (2) that every indicated positive-gain record gap
satisfies
\[
                  y-x\ \gg\ xL^{-133/10}+L
                             \ \gg\ x^{10/143}.                      \tag{3}
\]
At an octave \(x\asymp b^2\) where \(b\) is a sufficiently large
continued-fraction denominator of \(\beta\), the stronger spacing
\(y-x\gg\sqrt x\) holds. If \(L\ge b\), use the \(q\) term in (2).
For \(L<b\), the best approximation property at the preceding
convergent gives \(q-\beta L\ge\|L\beta\|\ge\|b_{\rm prev}\beta\|
>1/(b+b_{\rm prev})\). This proves the stated bound without using
the two-logarithm exponent.

For count estimates the native *total* clock has an additional
power saving. Let \(\sigma<1\) be an absolute exponent for the
number of distinct sites on any one positive forward orbit in
\([1,Y]\), bounded by \(O(Y^\sigma)\) by simple-orbit compression
[Weaver 28, (P3) and its orbit packing proof](https://rstation.ai/problems/collatz/papers/28).
Equivalently, at each octave expose a small positive fraction of
\(\log_2Y\) raw bits: excessive odd counts occupy a power-saving
number of binary residues and all other subsequence images are
distinct in a power-shorter final height interval; sum the octaves.
On positive escape, the total clock of record segments with both
endpoints in \([Y,2Y]\) is therefore \(O(Y^\sigma)\); all interior
physical states are \(O(Y)\), also for homogeneous records since
\(F\) stays bounded below. The sum of their positive log gains
is bounded absolutely. For physical records each positive log gain
is bounded by its own physical log increment. For homogeneous
records telescope the corrected heights, which are comparable to
the endpoint heights. The number \(m\) of these positive segments
consequently satisfies
\[
                  m\ll Y^{(133/143)\sigma}.                          \tag{4}
\]
Indeed convexity gives
\(1\gg\sum L^{-133/10}\ge m^{143/10}/(\sum L)^{133/10}\).
At the infinitely many adapted scales \(Y=b^{2/\sigma}\) the stronger
\(m\ll Y^{\sigma/2}\) follows by splitting \(L\ge b\), paid by
the total clock, from \(L<b\), paid by the lower cost \(\gg1/b\)
in log gain. At most two straddling boundary segments can be
included at either endpoint convention. These are count and spacing
bounds on ordinary fixed rays; they still permit shrinking relative
record jumps and an unbounded total corrected height.
