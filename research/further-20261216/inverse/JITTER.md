# Giving the positions of long zero runs

**Proposed written lemma.** This uses the hypotheses of
[PR 231, Gaps §1][gaps]. It concerns the cost of revealing
physical positions when the return times have bounded
mean logarithm in a sequence of finite path laws. Their
logarithmic tails need not be uniformly integrable. We
use binary logs and entropy in bits.

## 1. Setup

Use a fixed \(M=2^b\), \(Q_i=3^{r_i}\) with
\(0\le r_i\le b\), and a positive reference clock law
\(\pi\) on a finite alphabet such that
\[
                     d=\mathbb E_\pi\log(M/Q_i)>0 .
\]
Use paths of n dates with trit phases
\[
       Q_i x_{i+1}=M x_i+a_i,\qquad -1/2<x_i\le1/2 .
\]
Each item consists of a nonzero label and its following
zero labels up to the next nonzero label or the end. A
first nonzero label taken just before these dates is
also allowed as an initial item. In that convention the
first fixed, extra label counts as one date for item
lengths, with \(Q=3\) and denominator two, but the zero
dates after it have the ordinary clocks. Write h for a
zero count and \(u=h+1\) for the item length. Use any
sequence of joint laws of clocks and label paths, with
J items and \(B=\mathbb E J\), satisfying
\[
  \log(n+2)=o(B),\quad D(\mathcal L(\text{clocks})\Vert\pi^n)=O(B),
                  \qquad \mathbb E\sum\log(1+u)=O(B).             \tag{1}
\]
These hypotheses result from Gaps (3) in the relevant
jump limits. Pass to a subsequence for which the distribution
of lengths seen from items converges. This is the measure
summing over each item, taking expectation and dividing
by B. Take \(A=A_n\to\infty\) slowly enough that
\[
   \lim_{H\to\infty}\limsup_n B^{-1}\,
      \mathbb E\sum_{H\le h<A}\log(1+h)=0 .                       \tag{2}
\]
This is possible by (1) and diagonal extraction. The
threshold may increase as slowly as necessary.

Here is the additional frequency test. Each specified
interval \(I=[s,t)\) among the ordinary dates requires of
a **second** trit path with the same clocks that
\[
        \|v c_I/Q\|\le M^{-|I|}/8,\qquad
        c_I=M^{s-n-1}Q_{[t,n)}\pmod Q,
\]
where Q is the full product, possibly including the extra
factor three, and \(Mx_n\equiv v/Q\pmod1\) for the second
path. We use the power of M as a unit on the trits, as in
[Restrict §2](RESTRICT.md). Equivalently
\[
        \|M^{-|I|}x_t\|\le M^{-|I|}/8
\]
where the division is in the trit group. In particular
for integer \(0\le j\le |I|\),
\[
             |x_{t-j}|\le 2^{-b j} Q_{[t-j,t)}/8 .               \tag{3}
\]
This follows by multiplying the tested character by
\(M^{|I|-j} Q_{[t-j,t)}\) and using the phase equations.

## 2. Conclusion

There is side information of entropy \(o(B)\) specifying
disjoint zones of complete original items, and within
each zone a list of disjoint subintervals consisting of
original zero labels. Every item with \(h\ge A\) belongs
to a zone. In expectation there are \(o(B)\) zones
and subintervals. The sum of the logarithms of one plus
their subinterval lengths is \(O(B)\) in expectation.

Given all the clocks and the side information, for any
entrance phase the number of **second** continuations
through a zone satisfying all its interval tests is at
most \(2^c\), with one nonnegative cost c per zone and
\[
                         \mathbb E\sum c=O(B).                   \tag{4}
\]
This bound is uniform over entrance phases. When
the first extra label lies in a zone, include the three
initial phase choices in this bound or start at the
fixed zero phase before the extra date.

Outside the zones, the exact positions of all zero
runs with \(h\ge H\) can be given at additional entropy
\(o_H(B)\), meaning that the upper limit after division
by B tends to zero as H tends to infinity. The expected
number of these intervals is also \(o_H(B)\).

## 3. A deterministic selection in reverse order

Fix a small constant \(\delta>0\) depending on M and d,
to be taken sufficiently small below. Call items with
\(h\ge A\) large. We describe a subsequence of selected
large items, keeping them in chronological order when
naming predecessors. If there are none, use no zones.
Start at the last large item j. When j is selected, look
back for a large i strictly before j for which
\[
       \sum_{i<k<j}u_k\le\delta u_j,
                 \qquad u_i\ge u_j/K,                            \tag{5}
\]
where K tends sufficiently slowly to infinity, with
\(K\le\sqrt A\). If such an i exists, choose the latest
one, make it the previous selected item, and declare
the link \(i,j\) joined. If none exists, discard as many
preceding items as possible within total length
\(\delta u_j\), then take the last large remaining item
as the previous selection, if any. This link is separate.
In the latter case any discarded large items must lie
in the zone of j. Keep exactly that discarded suffix in
the zone, including any short items in it. In the joined
case include all intervening items and both selections
in a single zone. Thus the zones are the maximal joined
strings, including the discarded suffix immediately
before each string. They are disjoint and contain all
large items.

Let \(p_j=\log u_j\) at a selection j. The following
quantities have expectation \(o(B)\).
* The number of selections times \(1+\log K\).
* The sum of \(p_j\) over the first selections of zones.
* The sum of all absolute differences of consecutive
  \(p_j\) within joined strings, and the sum of \(p_j\)
  over the last selections of zones.

For the first estimate use (1) and take
\(\log K=o(\log A)\). For the second estimate, if
\(u_j\le K(A+1)\), the total log length of these items
is \(o(B)\) by making A increase sufficiently slowly,
so (2) holds with \(K(A+1)\) as upper cutoff as well.
Otherwise every item examined before the unjoined
overflow has length below \(u_j/K\), including the item
at which the overflow occurs. Indeed a larger one would
be large and qualify in (5). Except where the beginning
is reached before overflow, the discarded suffix has
length at least \((\delta-1/K)u_j\). The ratio
\(\log(1+u)/u\) is decreasing. Hence the sum of
\(\log(1+u)\) in this suffix is at least
\[
       (\delta K-1)\log(1+u_j/K)
                         \gg_\delta K\log u_j ,
\]
using \(K\le\sqrt A\). These suffixes are disjoint.
At most one beginning exception costs \(O(\log(n+2))\).
This proves the second estimate. For the third, positive
increments of \(p_j\) within each joined string cost
at most \(\log K\) each. The negative increments and the
final value are bounded by these costs plus the first
value by telescoping. This proves all three assertions.

## 4. Coding the intervals

For a selected item j write \([s_j,t_j)\) for its zero
labels. Set \(e_j=\lfloor\log u_j\rfloor\).
Supply the exponents \(e_j\), the number of selections
and the flags indicating zone boundaries. This costs
\(O(\log(n+2)+\sum_j\log(2+e_j))\) bits by
self-delimiting integer codes. Its expectation is \(o(B)\)
by (1) since \(e_j\to\infty\) uniformly on selections.

Give each zone's starting date and the exact \(t_j\)
of its last selection. Here is how to give the locations
at small entropy cost, together with the internal
positions. First the physical lengths of **exposed
stretches** of unzoned items between zones cost \(o(B)\)
bits in expectation. To see this, encode the total
number of items in each such stretch and give its
physical length. If m items of maximum length v are
in the stretch this takes
\(O(1+\log(1+m)+\log(1+v))\) bits. The sum of the
terms in m is \(o(B)\) in expectation by concavity and
the expected number of stretches \(o(B)\), or by
\(\log(1+m)\le\epsilon m+C_\epsilon\).
For v use (2) and
\(\log(1+v)\le\log(2+H)+\sum_{H\le h<A}\log(2+h)\)
within the stretch. Take H large after n. This also
handles both end stretches.

Now code each zone from its known starting date. Round
each \(s_j\) up on the integer grid of step
\(2^{\max(0,e_j-c_0)}\), for a fixed integer \(c_0\)
with \(2^{-c_0}\le\delta\). Round \(t_j\) down on the
grid of step \(2^{\max(0,\min(e_j,e_{j'})-c_0)}\) where
\(j'\) is the next joined selection. Keep the last
\(t_j\) exact. Write \([s'_j,t'_j)\) for the
resulting test intervals. Each has length at least
\((1-3\delta)u_j\) once A is large. The physical
distance from the preceding rounded end, or from the
zone entrance for the first interval, to \(s'_j\)
is at most \(4\delta u_j\), by (5) or the discarded
suffix rule. Therefore the rounded start costs
\(O_\delta(1)\) bits given the preceding position and
\(e_j\). The rounded end costs
\(O_\delta(1+(e_j-e_{j'})_+)\) bits or
\(O(1+e_j)\) for the exact last end, since the item
length is below \(2^{e_j+1}\). These costs are
\(o(B)\) in expectation by §3. The last end is also
the zone end. This codes the advertised positions, with
the sum of log test lengths bounded by (1).

Outside the zones, give the exact positions of the gaps
with \(h\ge H\) by giving their individual lengths and
the lengths of intervening runs of items with \(h<H\).
The former costs \(o_H(B)\) by (2). If there are m
short items together their physical length costs at most
\(O(1+\log H+\log(1+m))\). The number of these runs
is at most the number of given gaps plus the number
of zones plus one. The total \(\log H\) overhead is
bounded using (2) and the fixed-H limit first for the
zones. The other terms are controlled by concavity as
above. This proves the last claim of §2.

## 5. Counting continuations

Consider a piece from the preceding rounded end through
\(t'_j\), and write \(I=[s'_j,t'_j)\), \(w=|I|\).
Let l be the number of dates preceding I within this
piece, so \(l\le4\delta u_j\). Call the piece good if
\[
                         \log Q_I\le(b-d/2)w.
\]
From a fixed entrance phase the possibilities at
\(s'_j\) form a translate of the grid of denominator
the product of the first l trit multipliers, each
reached by one label path. This follows by induction
from the phase equations using that the dyadic factors
are coprime to three. By (3) the whole range of
admissible phases there is in an interval of length
at most \(2^{-dw/2}/4\). Taking \(\delta\) small
relative to b and d gives at most one such phase.
Given that phase, the distinct outgoing phases at
\(t'_j\) form a translate of the grid with
denominator \(Q_I\). Their trit divisions by \(M^w\)
are still a translate of that grid. The test confines
the divided phases to length \(M^{-w}/4<1/Q_I\).
There is again at most one continuation.
This proves uniqueness through each good piece.

On a bad piece use the log cost \(O_b(w)\) from the
number of lifts at all its dates. Conditional on the
supplied positions, the mean clock divergence from the
reference product law is at most its unconditioned value
plus the entropy of the positions, hence \(O(B)\).
Under product clocks on any given positions the sum
of w over bad disjoint intervals has an exponential
moment at some positive parameter bounded by two to
the number of intervals. This is the elementary
exponential deviation bound for the bounded independent
grades, with w tending to infinity on these intervals.
By the entropy variational inequality the expected
sum in the actual laws is \(O(B)\). The dates before
the tested intervals are covered by the same costs,
as \(l=O(w)\). This proves (4).

[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
