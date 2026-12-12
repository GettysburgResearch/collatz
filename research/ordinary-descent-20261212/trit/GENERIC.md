# Prescribing an entire stationary gap law at a single inverse root

**Proposed written results.** An inverse path from a ternary
unit y has positive integer gaps \(g_1,g_2,\ldots\), with
all successive \((2^g y-1)/3\) integral and units. Encode it
by the binary sequence with ones at the cumulative gap sums.
Give two such sequences distance \(2^{-k}\) if their longest
common prefix has length k.

Fix any stationary law \(\lambda\) on two-sided positive
integer gaps with finite mean a, and let h be its metric
entropy in natural units. Call a path generic here if
its empirical frequencies of **all** finite gap patterns
converge to their probabilities under \(\lambda\), and its
mean gap tends to a. Write \(G_\lambda(y)\) for the set
of such paths. Ergodicity is not required in the next theorem.

* If \(h\ge\log3\), **every** unit y has continuum many
  generic paths and
  \[
        \dim_H G_\lambda(y)\ \ge\ (h-\log3)/(a\log2).            \tag{1}
  \]
  Equality holds for almost every y. If \(\lambda\) is
  ergodic, equality holds for **every** y.
* For \(h<\log3\), almost every y has no generic path.
  For ergodic \(\lambda\) in this range the dimension of the
  set of generic paths is zero even on the exceptional roots.

The almost-everywhere sets can depend on the prescribed law.
The every-unit assertions hold without any genericity condition
on y. For instance even from 1 one may prescribe all the
pattern frequencies of iid geometric gaps of mean \(a_*\)
at the critical endpoint. The corresponding binary sequences
have the pattern frequencies of Bernoulli bits with bias
\(\theta_*\). At fair binary frequencies the fiber dimension
is \(1-\log_2(3)/2\).

The essential ingredients are [STATIONARY](STATIONARY.md),
[INVERSE](INVERSE.md), [UNIVERSAL](../kepler/UNIVERSAL.md)
and [ERGODIC](ERGODIC.md). Our proof repeats the transfer
of [MULTIPLICITY](MULTIPLICITY.md) with the pattern constraints
included. We give details of the uniformity because a typical
trit assertion would not imply (1) at a prescribed integer.

## 1. A large finite list

A neighborhood will mean finitely many bounded-error conditions
on frequencies of finite gap patterns and on the average gap,
all with a positive tolerance around the quantities for
\(\lambda\). In a finite word divide pattern counts by its
length, ignoring occurrences crossing the ends. Changing a
bounded number of entries or cutting at a bounded number of
positions changes each tested frequency by \(O(1/n)\) at
length n, regardless of the sizes of these entries.

For each neighborhood and \(\epsilon>0\) there are
arbitrarily large lengths r and lists of at least
\(\exp(r(h-\epsilon))\) distinct r-gap words of a single
total clock, lying in that neighborhood. To see this,
choose a large fixed block length b. The law of b gaps
has entropy at least bh, expected total ab, and expected
internal pattern counts differing from the b-scaled targets
only by the number of boundary positions. Its entropy is
finite by the one-gap finite-mean bound. Truncate to a
finite list and approximate the probabilities by rationals
while preserving these finitely many expectations and the
entropy within any given tolerances, using finite mean for
the unbounded total. Concatenate many blocks in all orders
with precisely those rational proportions. The multinomial
estimate gives the claim, since the cost at boundaries in
each tested frequency is \(O(1/b)\). First choose b large,
then the approximation sufficiently precise, then the
number of blocks large and suitably divisible.

Conversely, given \(\epsilon>0\), some neighborhood contains
at most \(\exp(n(h+\epsilon))\) n-gap words for all large n.
If not, sample uniformly from violating lists in neighborhoods
decreasing to the specified law and mean. Their uniformly
shifted distributions, padded on both sides by ones, are
tight by the mean bound and must converge to \(\lambda\)
by the pattern constraints. The chain rule, conditioning
on a fixed past of length k, bounds normalized log size
above by the shifted conditional entropy of the next gap
given that past. The finite-window entropies pass to the
limit by the entropy-tail estimate of [MAXIMUM §1](MAXIMUM.md).
Let k increase to infinity to obtain a contradiction.

## 2. From unconstrained words to a typical trit input

First suppose \(h>\log3\), and fix a finite neighborhood
and \(0<\epsilon<h-\log3\). We may use any smaller
tolerances during the construction. At Haar-almost every
unit y we claim that, for every sufficiently large n
depending on y, there are at least
\[
                        \exp(n(h-\log3-\epsilon))                \tag{2}
\]
legal n-gap paths in the neighborhood, ending at a unit.

Use the raw lists of §1, in much smaller tolerances and with
entropy error less than \(\epsilon/8\). From a word of length
\(r-2\), prepend a first gap of one, increase the first raw
gap by one, and append a final gap of five. The resulting
r-gap words have a common cost l, their first position is 1,
the middle positions lie between 3 and \(l-5\), and the
last position is l. Take r so large that the bounded
pattern and mean changes fit inside the smaller tolerances
and the list has size
\[
                       L>\exp(r(h-\epsilon/4))>Q=3^r .
\]

Now apply the construction of INVERSE with this list instead
of the full binomial list. In the slow version shift all
positions except the first by \(2Q\). Separation, the
first-position choices, the last-position changes and the
two disjoint sets of possible final positions are identical
to those in INVERSE §§1–3. These properties and \(L>Q\)
were the only requirements on the list. Therefore the
constructed trit Y has an absolutely continuous law. The
proportion of slow blocks tends to zero almost surely. Each
normal block has the prescribed pattern frequencies and cost
within the selected tolerances before corrections. Corrections
and concatenation change only a bounded number of entries
per block, so the frequency errors from these changes are
\(O(1/r)\) for the fixed tests. In the cumulative clock the
last-position changes telescope, and the possible additional
\(2Q\) per slow block has vanishing average for fixed r.
Consequently the realized paths eventually satisfy the
smaller neighborhood with room to spare.

At \(n=mr\), any one physical prefix has probability at most
\(L^{-m}\) by the parsing in MULTIPLICITY §1. The number of
root classes needed to decide all n-gap words with a unit
endpoint is at most \(3^{n+1}\). Thus the probability of
realizing a prefix in the smaller neighborhood at an input
having fewer than \(\exp(n(h-\log3-\epsilon/2))\) such paths
is at most \(3e^{-n\epsilon/4}\). Borel–Cantelli gives
the desired eventual count at multiples of r. Complete
intervening lengths by at most \(r-1\) bounded gaps. Absolute
continuity transfers the eventual count to a positive Haar
measure set, using the slack in error and exponent.

Increase the first gap by j to transport a list from y
to \(2^{-j}y\). At any fixed j the additional error tends
to zero, including the effect on mean gap. Ergodicity of
division by two on trit units, as in INVERSE §4, then gives
(2) in the original neighborhood.

## 3. Supplied sources

For the same \(h>\log3\), given a neighborhood and
\(\epsilon>0\), there are arbitrarily large lengths N such
that **every** unit has at least
\(\exp(N(h-\log3-\epsilon))\) legal N-gap paths in the
neighborhood, ending in a unit. We can require at least
two paths by using a smaller error. Here is the uniform step.

Use (2) for prefixes of \(r-2\) gaps in tighter tolerances
with exponent loss \(\epsilon/4\). In particular require the
mean gap within \(\eta\) of a, where \(\eta>0\) is sufficiently
small. The test for a large list uses just r trits and its
good proportion among units tends to one. Complete these
prefixes to a common block of cost
\(l=\lceil(a+2\eta)r\rceil\) by the last two gaps of
UNIVERSAL §4. There is more than 12 spare clock for large r.
This gives the normal lists. Use duration
\(l'=\lceil(a+8)r\rceil\) for the slow option. As in
MULTIPLICITY §2 choose uniformly between the two admissible
previous edits and then within the normal list, using slow
blocks for both when either lacks the required list.

For fixed large r use a preliminary block followed by m
blocks. The empirical estimates of UNIVERSAL §§3–5 hold
in probability uniformly over all starting states. The
slow frequency is within any fixed tolerance of its Haar
frequency with probability tending to one, and that Haar
frequency tends to zero as r increases. Thus choose r
so large that normal boundaries, the two completion gaps
in each normal word, and the permitted proportion of slow
blocks leave all frequencies and the clock ratio in
the specified neighborhood. Here \(l'/r\) is uniformly
bounded. Also the average negative log choice probability
per gap exceeds \(h-\log3-\epsilon/2\) by the list sizes
and the small slow frequency. Taking m large gives a set
of probability at least one half in the neighborhood
with each individual label string of mass at most
\(\exp(-N(h-\log3-3\epsilon/4))\), \(N=(m+1)r\).
End at an allowed last edit and omit the at most four
trailing zeros. The parsing in UNIVERSAL keeps the
N-gap words distinct, giving the assertion.

For \(h=\log3\), mix the prescribed law with a sufficiently
small positive fraction of an iid geometric law of mean
two, choosing once for the entire two-sided process. The
mixture has entropy above \(\log3\) by concavity of
finite-word entropy followed by passage to the rate.
Its mean and tested frequencies can be made arbitrarily
close to the originals. The same construction then gives
at least two choices at every source in each neighborhood.

## 4. Infinite paths and dimension

Take successively tighter finite neighborhoods exhausting
all the pattern tests and the mean. Use the lengths \(N_j\)
of §3 tending to infinity with exponent errors tending to
zero. At each stage use a sufficiently large finite number
of consecutive pieces of that type that the total number
of gaps before the next stage is at least \(jN_{j+1}\).
At each new piece the preceding endpoint is an actual unit,
so the next list is available. Every choice history gives a
generic path. Boundary errors vanish by \(N_j\to\infty\),
the weighted errors at whole pieces tend to zero, and
an unfinished piece has cost \(O(N_j)\), negligible
relative to the preceding total. Distinct histories give
distinct paths since the gap lengths of the pieces are
prescribed. There are at least two choices at each step.

Choose uniformly from the retained lists. The probability
of any cylinder specifying k complete gaps up to a piece
boundary is at most \(\exp(-k(h-\log3)+o(k))\), with
uniform errors. The binary length through those gaps is
\(ak+o(k)\), and the next piece costs \(o(k)\).
A binary cylinder up to any point determines all the
preceding complete pieces. The mass distribution principle
therefore gives (1), with dimension zero as the trivial
lower bound in the equality case \(h=\log3\).

For the almost-everywhere upper bound use the upper list
of §1, also imposing \(|\text{mean}-a|<\epsilon\). Each
word costs at least \(n(a-\epsilon)\) binary positions
and is compatible with at most a single class modulo
\(3^n\). Integrating over y and using Markov and
Borel–Cantelli gives at most \(\exp(n(h-\log3+2\epsilon))\)
compatible words eventually almost surely. A negative
exponent gives eventual absence. Otherwise cover by
their binary cylinders, first restricting to paths passing
the tests for every n beyond a fixed date, then taking
the countable union over dates. Send \(\epsilon\downarrow0\)
through a sequence.

Finally suppose the given law is ergodic. The upper
list bound at **any** root holds with exponent
\((h-\log3)_++\epsilon\) in a sufficiently small neighborhood.
Otherwise repeat the uniform-word contradiction in §1 at
a common root for each list, now conditioning on the current
trit as well as the finite past. This is exactly
[MAXIMUM (2)–(3)](MAXIMUM.md). The limiting law is the
specified ergodic law, so [ERGODIC](ERGODIC.md) bounds the
rate by \((h-\log3)_+\). The same covering argument proves
the all-root assertion.

To read the geometric examples in binary, the limiting
frequency of a block can be computed by counting its starts
in each successive gap. For a block of fixed length this
uses at most that many subsequent gaps and a contribution
bounded by the current gap. Truncating the gap lengths and
then removing the truncation is valid by convergence of
the empirical first moments to the finite mean. For the
geometric process the resulting binary law is iid by
memorylessness. This proves the examples.
