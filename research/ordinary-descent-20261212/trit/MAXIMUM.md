# The largest inverse trees and the paths that realize them

**Proposed written theorem.** Use the unit-endpoint convention
of [MULTIPLICITY](MULTIPLICITY.md). Put
\[
 B(a)=a\log a-(a-1)\log(a-1),\qquad f(a)=B(a)-\log3,
\]
with \(0\log0=0\). Define
\[
 F(a)=\begin{cases}
   (a-1)\log(3/2), &1\le a\le3,\\
   f(a), &a\ge3.
 \end{cases}
\]
Then for every \(a\ge1\), both for cost at most \(an\)
and for cost exactly \(\lfloor an\rfloor\),
\[
       \lim_{n\to\infty}\frac1n\log\max_y N_n(y,a)=F(a).
                                                               \tag{1}
\]
[FLATTENING §4](../kepler/FLATTENING.md) proves (1) by a
different method, also obtaining all intermediate norm
exponents. Here we use [ERGODIC](ERGODIC.md) to obtain
**rigidity** of the paths counted by any extremizing sequence.

Let \(J_b\) denote the iid geometric law on gaps of mean b,
with \(J_1\) the constant ones. For \(1\le a\le3\) define
\[
             R_a=\tfrac{3-a}{2}J_1+\tfrac{a-1}{2}J_3 ,
\]
a mixture of processes (choose once for the entire process).
For \(a\ge3\) put \(R_a=J_a\). Sample uniformly from any
\(\exp(nF(a)-o(n))\) distinct words from a **common**
root \(y_n\) with cost at most \(an+o(n)\). Then the empirical
frequency of every fixed finite gap pattern converges in
probability to its probability under \(R_a\), and cost per
gap converges to a. In fact any fixed deviation in one of
these tests has exponentially small probability. This
identifies the two distinct local behaviors forced by
maximal counts on the linear part of (1).

## 1. A variational upper bound at a prescribed root

Consider any collection of words as above without the
hypothesis on its size, writing \(s_n\) for log size divided
by n. Pass to a subsequence with \(s_n\to s\). Sample a
uniform word and continue it legally with gaps at most six.
Pad the negative dates with ones. The resulting bi-infinite
gap sequence determines the correct states \(Y_i\) by the
convergent ternary series in ERGODIC. In particular \(Y_0=y_n\)
before any shift. This construction uses only the unit at the
end of the sampled word, since every unit has a unit-preserving
choice among six gaps.

Take the mixture of these laws shifted to the n dates of
the word, with equal weights. Extract a weak limit \(\lambda\)
on the two-sided gap shift. Indeed each fixed coordinate
has uniformly bounded mean by the cost and padding bounds,
which gives tightness by choosing summable tail tolerances
on the countably many coordinates. The limit is stationary
by telescoping and has mean gap at most a by truncation.

For fixed \(k,d\ge1\), the mixture satisfies
\[
    H(G_0\mid G_{-k},\ldots,G_{-1},[Y_0]_d)\ \ge\ s_n.           \tag{2}
\]
Condition further on the chosen date i and the entire prefix
of the sampled word before that date. These data determine
the k preceding gaps and the current state, since the
original root is fixed. The chain rule gives precisely
\(s_n\) after averaging.

The left side passes to the limit. All variables in it
are finite-window functions and the ternary residue needs
only d future gaps. For the countable coordinates with mean
bounded by C, truncation above L loses entropy uniformly
tending to zero. Indeed if the tail has mass p, its
conditional entropy times p is bounded by
\(\epsilon C+p\log\sum_{j\ge1} e^{-\epsilon j}\) by relative
entropy against the geometric weights. Take first L large
using \(p\le C/L\), then \(\epsilon\) small. Apply this
to joint entropies coordinate by coordinate.
Letting k and d increase in (2) gives
\[
       s\le H_\lambda(G_0\mid \mathcal P_0,Y_0).                \tag{3}
\]
Here \(\mathcal P_0\) is the entire strict past.

## 2. Equality and rigidity

The right side of (3) averages over the ergodic components
of \(\lambda\). Indeed the component is measurable modulo
null sets from the strict past alone, by backward time averages
of a countable separating set of cylinder indicators. Equivalently,
condition on this component as well before taking the two
limits in (2). For an ergodic component of mean b and
entropy rate h its contribution is \((h-\log3)_+\) by
ERGODIC. Almost all components have finite mean. Using the
one-letter entropy bound against the geometric law,
\[
           (h-\log3)_+\le (B(b)-\log3)_+\le F(b).
\]
The last inequality follows from strict concavity of B and
the tangent to f at 3, which passes through \((1,0)\).
F is concave and strictly increasing. Integration and Jensen
give \(s\le F(a)\).

If \(s=F(a)\), the limiting mean must be a. The second
inequality above is strict for \(1<b<3\). When \(b\ge3\),
equality also requires \(h=B(b)\), forcing the iid geometric
process by equality in the one-letter bound and independence
of the next gap from the entire past. A component of mean one
is deterministic. Equality in Jensen therefore forces precisely
\(R_a\), since F is strictly concave above 3.

If a fixed positive deviation on a single test occurred with
probability \(\exp(-o(n))\) along a subsequence, retain
only those words and one sign of the deviation. This still
gives equality. An empirical pattern frequency then contradicts
the prescribed mixture tested on its cylinder (boundary
discrepancies are \(O(1/n)\)). A lower cost deviation contradicts
the strictly smaller upper bound with that budget. Upper cost
deviations are excluded by the hypothesis. This proves the
exponential assertion, including for a varying sequence of roots.

## 3. Realization

For \(a\ge3\), MULTIPLICITY supplies the lower bound even
at every unit. Its exact-clock proof works unchanged for any
integer budgets with ratio tending to a, since the final
pair of gaps has linear slack. For \(1<a<3\), start at
\(-1\) and use \(n-m\) ones, with
\(m=\lfloor(\lfloor an\rfloor-n)/2\rfloor\). These keep
the same root. Then use the lower bound at mean three for
the last m gaps with total cost \(3m\) or \(3m+1\), as
required. Since \(f(3)=2\log(3/2)\), this gives (1).
At \(a=1\) use only ones.

The proof gives the same supremum exponent if restricted
to positive integer roots varying with n, by lifting the
maximizing unit class modulo \(3^{n+1}\). [EXCURSIONS](../kepler/EXCURSIONS.md)
shows that a single fixed positive root never realizes the
linear branch on its open interval.
