# A negative-integer test for the counted-sibling maximum

**Written elementary result.** The fixed-positive-source hypothesis is essential to [the even-sibling alternative](../explorer_a/DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md). On the signed shortcut map there are genuine negative odd integers with no larger counted sibling and arbitrarily large distance to the nearest even counted sibling below. These examples have finite, arbitrarily large real normalized parity-offset sums. Every prescribed finite length of the same failed test can be realized by an ordinary positive source, changing the source with the length.

Extend the shortcut rule to negative integers; it preserves their sign. In magnitudes the map is `V(n)=n/2` on evens, `(3n−1)/2` on odds. Its positive fixed point 1 corresponds to the signed fixed point `−1`. For a magnitude `n` actually reaching 1 write `J(n)` for its total number of even departures before its first visit. The fixed point has only odd departures thereafter. Two negative starts ending at `−1` have a common state at the same date with the same odd count **if and only if** they have the same `J`. At any sufficiently late common date `t` both states equal `−1` and their odd counts are `t−J`. Conversely any counted meeting persists to such a date.

For integer `j≥0` define

\[
 m(j)=\min\{n\ge1: V^t n=1\text{ for some }t,\ J(n)=j\}.
\]

The witness `2^j` makes the set nonempty. Doubling adds one even departure. Hence `m(j)≤2m(j−1)` for `j≥1`, and the smallest even magnitude in class `j` is exactly `2m(j−1)`. Also `m(j)→∞`, since each bounded finite set of magnitudes has only finitely many defined values of `J`.

In fact `2^{-j}m(j)↓0`. To check the zero limit, start at the unit magnitude `u=1` and make a genuine inverse odd-to-odd step to `u′=(2^e u+1)/3`. For every positive odd unit `u`, some `3≤e≤8` gives another unit integer: the six powers of 2 modulo 9 run through all units, and residues `2,5` of `2^e u` give an integral unit quotient. The new state is odd, is larger than `u`, and first returns to `u` after one odd and `e−1` even departures. If `u` has label `j`, the new label is `j′=j+e−1` and

\[
 \frac{u'}{2^{j'}}
 =\frac{2+2^{1-e}/u}{3}\frac{u}{2^j}
 \le\frac34\frac{u}{2^j}.
\]

The labels increase without bound, and the normalized minima decrease by the doubling inequality. This proves the limit.

Put `g(j)=2m(j−1)−m(j)`. For every `j≥0`, telescoping the normalized minima to their zero limit gives the exact identity

\[
                  m(j)=\sum_{t\ge1}2^{-t}g(j+t).
\]

Consequently `g(j)` is unbounded. A positive gap forces `m(j)` odd. The signed odd source `−m(j)` is maximal among all of its counted siblings. The nearest even sibling below it is `−2m(j−1)`, with displacement exactly `g(j)`. Positive starts and zero cannot reach its negative orbit.

Writing `q_t` for its odd count and `C_t` for the ordinary affine numerator, the real normalized identity is

\[
  -m(j)+C_t/3^{q_t}=2^t3^{-q_t}T^t(-m(j))\longrightarrow0,
\]

because the late state is `−1` and `q_t=t−j`. Its total offset `lim C_t/3^{q_t}` is thus exactly `m(j)`. Finiteness of this real sum, together with the exact source-minimal numerator condition at every prefix, does not force a bounded even sibling on signed inputs.

For the finite positive realization fix this negative source `−m(j)`, a raw date `N`, and a budget `B<g(j)`. Take any positive `x≡−m(j) mod 2^N`. It has the same `N` parities and grade `q`. If a positive larger counted sibling or one of the smaller even candidates within `B` merged with `x` by date `N`, extend both words to date `N`. If their signed source difference is `h`, shift the two starts by the same multiple `−(x+m(j))` of `2^N`. The words remain valid with the same grades. Their common endpoint moves by the same quantity `−3^q(x+m(j))/2^N` on both arms. This would supply the forbidden sibling of `−m(j)` with that same displacement. Both arms necessarily have negative sources since only negative starts can reach the now negative endpoint. Thus no such finite positive certificate exists through `N`. For fixed `j` a positive `x` cannot equal `−m(j)` modulo `2^N` for unbounded `N`. The result leaves the positive orbitwise alternative open.
