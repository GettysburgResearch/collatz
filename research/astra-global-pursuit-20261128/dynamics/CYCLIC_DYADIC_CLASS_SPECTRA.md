# Local order and bounded-window counts also hold in cyclic components

Use the shortcut map \(T\), accelerated odd map \(U\), and balanced
class \(K(n)\) of equal raw time and equal odd count. For every
ordinary positive \(n\) set
\[
                 B(n)=\overline{\bigcup_{a\ge0}2^{-a} K(2^a n)}
                           \ \subset\mathbb R .
\]
The [grade theorem](GRADE_ORDERED_REAL_SPECTRA.md) and
[sublevel count](DYADIC_CLASS_SUBLEVEL_COUNTS.md) describe it in an
escaping component. The local one-sided discreteness of that result
persists in every eventually periodic component.

**Theorem.** For every positive integer \(n\), \(B(n)\) is countable,
closed and well-ordered in increasing real order. For each fixed
finite \(H\), strictly below the finite apex if \(n\) escapes, the
number
\[
                     \#\{m\in K(2^a n):2^{-a}m\le H\}
\]
is eventually a quasipolynomial in \(a\). The nearest strictly larger
balanced mate of \(2^a n\) equals \(2^a(n+\delta_n)\) at all
sufficiently large \(a\) for some positive dyadic rational \(\delta_n\).
On escape \(B(n)\) is bounded, with its single accumulation point
of infinite derivative rank equal to \(\xi(n)\). On eventual
periodicity it is unbounded and has finite derivative rank in each
bounded region. In particular, producing arbitrarily close larger
normalized mates inside the pure dyadic dilations is impossible even
for the standard periodic component.

Here is the cyclic case. Fix an odd vertex \(b\) of the eventual cycle,
with \(d_c\) odd steps and \(s_c\) raw shortcuts per lap. Write
\(\lambda=3^{d_c}2^{-s_c}<1\). For any source reaching \(b\) let
\(d_v,s_v\) denote the two counts to its first visit, including
initial even halvings when needed. Let \(f_b(v)\) be the product of
the odd survival factors through that first hit, and put
\(H_n=b\,2^{s_n}3^{-d_n}\). A positive odd \(v\) represents a
normalized mate of \(n\) precisely when
\[
                 d_v-d_n=r d_c,\qquad r\in\mathbb Z .
\]
In that case the represented value is
\[
                 2^{s_n-s_v+r s_c}v=H_n\lambda^{-r} f_b(v).         \tag{1}
\]
Indeed two balanced trajectories already meeting remain balanced on
continuing to \(b\). Conversely the visits to \(b\) are their first
visits followed by whole laps. Equalizing the odd counts is exactly
the congruence above. The required initial dyadic exponents on the two
arms can then be taken nonnegative with their difference
\(s_n-s_v+r s_c\) as in (1). At a prescribed dilation \(a\) the
resulting member exists exactly when \(a+s_n-s_v+r s_c\ge0\).

The simple first-hit path visits each odd state at most once, including
when it enters the cycle before \(b\). Uniform orbit packing gives
\(f_b(v)\ge c_*>0\) on all these words, as in
[Weaver 175/v1, §6](https://rstation.ai/problems/collatz/papers/175).
Thus in any fixed bounded window (1) allows only finitely many \(r\):
they are bounded below by \(d_v\ge0\), and above by \(\lambda<1\).
For each such \(r\) the inverse depth \(d_v=d_n+r d_c\) is fixed.
The bounded-depth compactness proof of the grade theorem applies to
each first-hit word family: the first exponent tending to infinity
makes the rest of the finite suffix contribute vanishingly to its
intercept, and all distinct nearby values approach the finite
prefix value strictly from below. The prefix has smaller odd depth,
though its value here retains the same fixed prefactor \(H_n\lambda^{-r}\).
This proves local countability, compactness and the absence of any
infinite strictly decreasing sequence. Each positive finite derivative
drops the possible prefix depth before a limit by at least one, so
the rank is bounded on the window.

For clarity, the points introduced by earlier-prefix limits in a fixed
\(r\)-stratum need not themselves be normalized mates of \(n\).
An immediate successor in any such bounded closed row is nonetheless
represented: if it were only a limit, the approximation from strictly
below would contradict its being the immediate successor. The set is
unbounded by the balanced-class variational identity at a periodic
source. One can also see it directly: choose first-hit words of all
depths \(d_n+r d_c\) for large \(r\), starting at \(b\) with a
noncycle unit parent and continuing with unit parents. Their values
are at least \(c_*H_n\lambda^{-r}\). Therefore the immediate successor
of \(n\) exists, lies in some bounded row, and is a dyadic value already
represented at one finite dilation and at every subsequent one. This
proves the nearest-mate claim.

For the quasipolynomial, restrict to the finitely many rows \(r\)
intersecting the bounded window \([0,H]\). In a row \(r\), the
sublevel is the condition \(f_b(v)\le H\lambda^r/H_n\) at fixed
first-hit depth \(d=d_n+r d_c\), with raw total
\(s_v\le a+s_n+r s_c\). If this threshold is at least one the mark
condition is vacuous. Otherwise use the well-ordered compact family
of all first-hit marks of depths at most \(d\) (without the prefactor)
to put a threshold with positive clearance just above it and the same
sublevel. The first crossing on the path to \(b\) has an ordinary
departure bounded by the reciprocal of three times this clearance,
just as in the escaping sublevel count. Thus each qualifying word
is a fixed-depth word ending at one of a fixed finite list of
crossing vertices, followed by its prescribed suffix to \(b\).
Only first-hit words count. If a crossing vertex lies on the cycle,
a prior visit to \(b\) would require the unique cycle path from \(b\)
to that crossing vertex as part of the terminal path. At a fixed
depth, removing all words going through such an earlier \(b\) is a
periodic counting condition up to finitely many prescribed outer
gaps: take the first-hit condition directly by excluding the unique
complete outward lap from \(b\) as the initial \(d_c\) letters
whenever \(d\ge d_c\). Its counts are obtained by fixing those
letters and counting the remaining legal words at fixed depth and
total cap. In a crossing cone, equivalently exclude the unique
outward cycle path from that crossing vertex back to \(b\); a
noncyclic crossing has no such path. These are finite exact fixed
prefix exclusions. Each unrestricted fixed-depth count with a raw
total cap is the sum of binomial quasipolynomials in equation (2)
of the [sublevel theorem](DYADIC_CLASS_SUBLEVEL_COUNTS.md).
Subtract the forbidden prefix count where applicable. Summation over
the disjoint qualifying words proves the assertion at every finite
\(H\). For a strict threshold in place of a closed one, only finitely
many represented dyadic values at the threshold can contribute and
each appears eventually at every dilation, so the same conclusion holds.

The bounded apex in escape and the unbounded range on a periodic
component are the global distinction. Local order, the fixed
positive successor gap and bounded-window polynomial counts alone
do not decide the conjecture.
