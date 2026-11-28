# Every high gain record forces a large common clock row

Fix an ordinary positive odd ternary unit \(r\) whose forward orbit
escapes. A strict record is a target \(y=T^j r\) such that the
homogeneous gain from \(r\) at date \(j\) exceeds its values at all
earlier dates. These records have unbounded height. Write \(P(x)=
\xi(x)\) for the corrected amplitude on their component and
\(F(x)=x/P(x)\). Let \(M_H(y)\) be the maximum number of actual
sources making their first crossing of raw homogeneous gain \(H\) at
\(y\) with one common raw date and odd count.

**Targetwise theorem.** Given any nonempty open interval
\(I\subset(1,\infty)\), there exist \(c_{r,I}>0\) and \(Y_{r,I}\)
such that, at *each* strict record \(y\ge Y_{r,I}\), some nonempty
open subinterval \(I_y\subset I\) satisfies
\[
           \inf_{H\in I_y} M_H(y)\ \ge\
                         c_{r,I} y/\sqrt{\log y}.                    \tag{1}
\]
The open interval can be very short.

We use the nonperiodic fixed-root natural predecessor law. Among odd
positive \(u\) eventually reaching \(r\), the unnormalized empirical
law of \(F(u)\) has a nonzero finite natural limit, with
\(C_*^{-1}\le F(u)\le1\) by reciprocal packing. It suffices here to
use the fixed-root part of [the ordinary real-fibre law, section on
physical survival](../dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md).
A positive-density continuity interval of arbitrarily small
multiplicative width consequently exists. No density for the trace
at the moving record \(y\) is used.

Choose \(1<L<U\) with \([L,U]\subset I\), and a positive-mass
continuity interval \([f_0,f_1]\) for this fixed-root subpopulation
with \(f_1/f_0<U/L\). Choose \(f_1/U<c<d<f_0/L\).
Taking a fixed integer \(B\ge1\), restrict \(v=2^B u\), \(u\) odd,
to \(cP(y)<v<dP(y)\) and \(F(u)\in[f_0,f_1]\) on the precursor
tree of \(r\). For every such source
\[
                  L< P(y)/P(v)< U,                                 \tag{2}
\]
since \(P(2^Bu)=2^BP(u)\). Sampling \(u\) on its indicated interval
has a fixed positive selected fraction in the large-height limit.
The lower bound for this *relative* fraction depends on the marked
law and \(c,d\), and does not depend on fixed \(B\).

Choose \(B\) large enough that fewer than half this fraction can have
gain at least \(2^B L\) before their first global odd minimum.
Indeed the pre-minimum part of [the first-upward law](UPWARD_GAIN_EXIT.md)
gives on every fixed-ratio source window the limiting upper fraction
bounded by the finite-prefix fair crossing probability
\(p_{2^B L}\le 1/(2^B L)\) for all raw starts; restricting to odd
starts costs at most a factor of two. This follows by truncating first
at fixed raw date, using literal binary cylinders there, and then
excluding late pre-minimum crossings via the pre-minimum drawup
bound. Equivalently one can bound on a larger containing octave,
paying a fixed factor for the width of \([c,d]\). This factor is
also independent of \(B\). Now fix \(B\) before sending \(y\) to
infinity.

The odd orbit of each selected \(u\) visits \(r\), so its global
odd minimum is at most \(r\). If the minimum precedes \(r\), the
intervening raw orbit lies in one of finitely many fixed finite
paths from those odd minima to \(r\). Their heights are uniformly
bounded with \(r\) fixed. The total gain from \(v\) to any of these
states \(z\) is at most \(z/v\). If the minimum follows \(r\), the
whole prefix is already covered by the pre-minimum exclusion.
Any inserted raw steps at the minimum or at \(r\) are accounted for
in the raw clock; a raw state between two odd sites is at most
\(3/2+1/(2u')\) times its preceding odd state \(u'\).
Consequently a positive fraction of the indicated \(v\)'s reaches
\(r\) with all prior gains below \(L\).

For each remaining source set \(H_v=P(y)/P(v)\). After reaching \(r\),
the gain from the source to any subsequent \(z\) is \(P(z)/P(v)\).
The strict record property makes \(y\) its exact first crossing of
\(H_v\). Apply the [fixed-root strip clock bound](NEAR_LINEAR_UPPER_EXIT_FIBRES.md)
to \(u\) in the indicated bounded-ratio window, covering it by
finitely many octaves if necessary. After discarding less than half
the retained fraction, at most \(O_{r,I}(\sqrt{\log y})\) pairs of
first-hit clocks \((n,s)\) remain. Every pair gives the same \(P(v)\),
since \(P(v)=2^{B+s}3^{-n}P(r)\), and the same full date and grade
to \(y\). One row thus contains \(\gg_{r,I}y/\sqrt{\log y}\) sources.
They have the same \(H_v\in I\). Finitely many earlier gains of
these finitely many sources are strictly smaller than \(H_v\);
a nonempty left-hand open interval of thresholds inside \(I\)
keeps every first crossing unchanged. This proves (1).

## Consequences with the barrier chosen in advance

Fix \(H>1,\ \delta>0\). At every sufficiently large strict record
whose log-gain gap over the previous record is at least \(\delta\),
one has \(M_H(y)\gg_{r,H,\delta}y/\sqrt{\log y}\). In the preceding
proof take \([L,U]\subset(H,H e^\delta)\) but exclude pre-root gains
at \(H\) by choosing \(B\) using \(2^B H\). At the previous record the
source gain is at most \(H_v e^{-\delta}<H\), and the gain at \(y\)
exceeds \(H\).

For *any specified infinite subsequence* of the strict records and
any \(\omega(y)\to\infty\), there is a dense \(G_\delta\) set of
fixed \(H>1\) for which
\[
         M_H(y)>y/(\omega(y)\sqrt{\log y})
\]
at infinitely many records of that subsequence. For each tail of
the subsequence, take the union over its records of the interiors
of their threshold sets satisfying this inequality. It is open and
dense by (1) on any fixed test interval and by \(\omega(y)\to\infty\).
Intersect the countably many tail unions. This topological conclusion
does not assert full Lebesgue measure.

A bound \(o(y/\sqrt{\log y})\) for these record rows uniform in
\(H\) on a fixed open interval would suffice to exclude escape.
The construction makes the target selectable without assuming a
lower bound on the record gap; that flexibility uses \(I_y\) in (1).
