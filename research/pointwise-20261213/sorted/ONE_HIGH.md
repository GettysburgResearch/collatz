# One high value can reverse the second difference

**PROPOSED local obstruction.** Fix \(\epsilon>0\) and an arbitrary
padding length \(N\). For every sufficiently large integer \(s\)
there are three positive odd paths satisfying
\(2^{a_t}x_{t+1}=3x_t+1,\ a_t\ge1\), in \([s,(4+\epsilon)s)\).
Their labels in \([4s,8s)\) are strictly increasing across the three
paths at every date. The second difference of these labels changes
from positive to negative, with at least \(N\) dates on either side.
Across all three paths and all dates together, **exactly one odd
value reaches \(4s\)**.

This addresses the curvature argument of [§1](README.md#1-rank-order-and-the-size-of-curvature).
The paths have different starts and need not belong to a common cycle.

## The crossing

Choose \(0<f<1/100\) with \(4\cdot2^f<4+\epsilon\).
Use phases \(u_t=\{f+t\log_2 3\}\) and common windings
\(b_t=\lfloor u_t+\log_2 3\rfloor\). We can take \(f\) avoiding
all phases equal to zero. Write \(Y_t=(Y_{t,1},Y_{t,2},Y_{t,3})\)
for the sorted triple of labels, \(c_t\) for their tags in
\(\{1,2,4\}^3\) and \(H_t=Y_{t,1}-2Y_{t,2}+Y_{t,3}\).
With juxtaposed tag entries use these departures.

| \(t\) | \(b_t\) | \(c_t\) | \(H_t\) | \(H_{t+1}\) |
|---:|---:|---:|---:|---:|
| -3 | 1 | 242 | 4 | 4 |
| -2 | 2 | 242 | 4 | 2 |
| -1 | 2 | 244 | 2 | 1 |
| 0  | 1 | 144 | 1 | 0 |
| 1  | 2 | 444 | 0 | 0 |
| 2  | 1 | 242 | 0 | -2 |
| 3  | 2 | 442 | -2 | -2 |

These are the indicated windings throughout the chosen range of
\(f\). Group the surrounding windings into \(12\)'s and single
\(2\)'s. This is possible since there are no consecutive ones,
and the displayed segment starts at a one and ends at its own
complete pair. Pad both sides with arbitrarily many full groups.

* Before the table, use \(222,244\) on \(12\) and \(424\) on a
  single \(2\). This gives \(4\to6\to4\) and \(4\to4\).
* After the table, use \(224,244\) on \(12\) and \(244\) on a
  single \(2\). All the second differences remain \(-2\).
  Set the final arrival tags to \(244\).

Every update satisfies \(2^{b_t}H_{t+1}=3H_t+
c_{t,1}-2c_{t,2}+c_{t,3}\), and componentwise
\(2^{b_t}c_{t+1}\ge2c_t\).

## Exact ordinary realization

Let the padded times run from \(a\) through \(b\), and put
\(n=b-a,\ B=\sum_{a\le t<b} b_t\). Unroll the required recurrences
\(2^{b_t}Y_{t+1}=3Y_t+c_t\) as
\(2^B Y_b=3^nY_a+E\) with known integer vector \(E\).
Choose terminal entries two and three within \(O(8\cdot 3^n)\)
of \(4s\,2^{u_b}\) and \(4s\,2^{u_b}+\sqrt{s}\) respectively,
each congruent to four modulo eight and satisfying
\(2^B Y_{b,j}\equiv E_j\bmod3^n\). This uses coprime moduli.
Set \(Y_{b,1}=2Y_{b,2}-Y_{b,3}-2\), which is two modulo four.
The identity for \(H_t\) gives the same required ternary
congruence for this first entry as well.

All reverse updates are integral. Indeed reducing the total
congruence modulo three gives the final reverse step after
cancelling the earlier binary factor. Substitution and division
by three leaves the corresponding congruence for the remaining
steps. At the last date each label is an odd multiple of its tag.
This remains true backwards since \(2^{b_t}c_{t+1}/c_t\) is an
even integer and the odd divisor is three.

At every date the three entries are \(4s\,2^{u_t}+O(\sqrt s)\),
since the reference values obey the same homogeneous recurrence.
Their successive gaps are positive multiples of \(\sqrt s\)
up to bounded errors by the same reverse updates. The constants
may depend on the fixed padded interval and phase. Thus the labels
are in the desired octave and strictly ordered for large \(s\).
Dividing by their tags gives actual odd Collatz paths, as the
tag inequality gives positive valuations. All values with tag two
or four are below \(4s\) and at least \(s\). The only remaining
value is at phase \(f\) and is below \((4+\epsilon)s\) by the
initial strict choice.
