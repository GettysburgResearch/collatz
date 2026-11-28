# The positive imbalance frontiers of one escaping component

Assume an ordinary positive component \(C\) escapes. With a fixed base
amplitude write \(\xi(n)=P_0 2^{k(n)}3^{g(n)}\), and put
\(I(n)=k(n)+2g(n)\). Raw steps add \(+1\) to \(I\) at odd departures
and \(-1\) at even ones. On every positive escaping path
\(I(T^t n)-I(n)=2Q_t-t\to+\infty\). Indeed
\(3^{Q_t}2^{-t}=\xi(T^tn)/\xi(n)\to\infty\). Define
\[
 M_i=\{x\in C:I(x)=i,\ I(T^t x)>i\text{ for every }t>0\}.
\]
Every member is odd. No two distinct members of \(M_i\) are on the
same forward path. From any fixed starting point, the final visit to
each sufficiently high level \(i\) is a vertex \(r_i\in M_i\).

From \(x\in M_i\) follow its orbit to its final visit \(V(x)\) at
level \(i+1\). The first parity bit is 1. The remaining word \(w\)
is any legal Dyck word of length \(2h\), i.e. it ends at its starting
level with all its partial sums nonnegative, with 1 adding one.
Conversely, every positive inverse realization of \(1w\) from
\(y\in M_{i+1}\) belongs to \(M_i\) and has \(V(x)=y\).
The intervening return word has gain \((3/4)^h\) and takes real input
1 to at most 1 by the Dyck comparison in
[BALANCED_ORDINARY_RETURNS.md](BALANCED_ORDINARY_RETURNS.md). Hence
its full affine intercept after the leading odd step lies in
\([0,1-(3/4)^h/2]\). In particular
\[
  V(x)=\left\lceil A_h x\right\rceil,\qquad
  \xi(V(x))=A_h\xi(x),\qquad A_h=\tfrac32(3/4)^h .                 \tag{1}
\]
The ceiling equality uses integrality of the actual destination.
Given an arbitrary \(h,x\), it does not certify legality of the
corresponding parity word.

## The complete first-passage kernel

In reverse raw order, \(V\)'s inverse branches stop at the *first*
arrival one imbalance level lower. With reciprocal-amplitude branch
weights define positive operators
\[
 (Ef)(y)=\tfrac12f(2y),\qquad
 (Of)(y)=\tfrac32{\bf1}_{y\equiv2\ (3)} f((2y-1)/3).
\]
The sum \(Kf(y)=\sum A_h f(x)\) over all legal first-arrival words
\(1w\) obeys the extended nonnegative kernel identity
\[
                          K=O+EK^2.                                 \tag{2}
\]
The first reverse odd branch stops at once. After a reverse even
branch the path must first go down one level and then first go down
one more. These alternatives partition all finite words; no operator
boundedness is required.

On the full ternary Haar reference, the domain of the inverse of a
specified word has measure \(3^{-(h+1)}\), since the word has \(h+1\)
odd inputs and all powers of two are units. Its integrated gain is
\(A_h3^{-(h+1)}=2^{-(2h+1)}\). There are
\(C_h=(h+1)^{-1}\binom{2h}{h}\) possible Dyck words. Thus the
integrated first-passage coefficients give the probability distribution
\[
       p_h=C_h\,2^{-(2h+1)},\qquad
       \sum p_h=1,\qquad \sum h p_h=\infty.                          \tag{3}
\]
This Haar calculation uses the ternary legal residue alone.

## Conservation and concentration for ordinary precursor densities

Write \(d(x)\) for the density of ordinary predecessors with the
fixed odd-source convention, setting it to zero on ternary nonunits.
At each \(y\in M_{i+1}\) the natural inverse-path law at a unit \(y\)
hits imbalance \(i\) in finite time almost surely, by
[the fixed-root two-sided oscillation](INVERSE_CLOCK_OSCILLATION.md).
The first such hit is an odd state. The probability of its particular
finite inverse odd prefix at nonperiodic \(y\) is \(d(x)/d(y)\).
Thus
\[
                         d(y)=\sum_{x:V(x)=y}d(x).                   \tag{4}
\]
The identity is zero on both sides when \(3\mid y\), since the only
raw ancestors are even lifts and no first lower-level hit is possible.
The same stopped cylinder sum, using the canonical law, gives
\(h(y)=\sum_{x:V(x)=y} A_{h(x)}h(x)\) at odd \(y\).
[Weaver 12/v1, §§9–10, canonical and natural inverse laws](https://rstation.ai/problems/collatz/papers/12/v1).

The nonnegative total \(\sum_{x\in M_i}d(x)\) is constant across all
integer \(i\) by (4). It is at most the component density \(d_C\)
by the antichain property. All densities here are natural densities
relative to the odd integers. For each fixed \(M\), the finitely many
odd \(b\le M\) in \(C\) merge into the fixed forward spine. Beyond
all these merger dates every odd source in \(C\) whose future visits
\([1,M]\) is a predecessor of \(r_i\). Hence for all sufficiently
large \(i\),
\[
       0\le d_C-d(r_i)\le
       \overline d_{\rm odd}\{n:\min_{j\ge0}U^j(n)>M\}
                           \ll_A(\log M)^{-A}.
\]
This uses the ordinary minimum bound of [Wren 7/v3, Theorem 1,
including its cited priority](https://rstation.ai/problems/collatz/papers/7).
First let \(i\to\infty\) and then \(M\to\infty\).
The conserved constant is \(d_C>0\). The probability laws
\(\nu_i(x)=d(x)/d_C\) on \(M_i\) push forward under \(V\), and
\(\nu_i(r_i)\to1\) as \(i\to+\infty\).

Finally \(\xi(r_i)\to\infty\). Multiplying (1) between successive
levels gives
\[
   \limsup_{m\to\infty}\frac1m\sum_{i=i_0}^{i_0+m-1}h(r_i)
                \ \le\ \frac{\log(3/2)}{\log(4/3)}.                 \tag{5}
\]
For each *fixed* clipping level \(H\), concentration at \(r_i\) changes
the Cesàro mean of \(\min(h,H)\) by \(o(1)\). Consequently the same
upper bound holds for the Cesàro mean of
\(\sum_{x\in M_i}\nu_i(x)\min(h(x),H)\).
The Haar mean with just \(H=4\) already equals
\[
          \sum_h p_h\min(h,4)=187/128
                         > \log(3/2)/\log(4/3).
\]
The strict rational-power comparison is \(2^{502}>3^{315}\).
In reverse order \(\min(h,4)\) is a bounded test decided by the first
seven raw steps (or by the earlier first hit). Equation (4) does not
identify its moving, ordinary, precursor-density-weighted expectation
with the independent Haar value in (3). That specific comparison is
still missing. The finite positive discrepancy strips and balanced
first-visit constructions in [Weaver 211/v1](https://rstation.ai/problems/collatz/papers/211/v1)
have different stopping and weighting conventions.


## The ordinary reciprocal weight on the high frontiers vanishes

Let \(H_i\) be the minimum odd physical state in \(C\) with
\(I\ge i\), restricting to positive \(i\) for which the set is
nonempty. Then \(H_i\to\infty\) by finiteness of every bounded set
of ordinary states. Every odd forward state of a vertex in \(M_i\)
is at least \(H_i\). For each unit \(r\in M_i\) use its ordinary
bounded-intercept carrier of odd-relative lower density at least
\(c/r\), all reaching \(r\) with full inverse intercept
\(\beta\le1/2\). At each nonempty inverse odd prefix of such a path
one has \(A_j\le3\beta_j\le3/2\) and
\((r-\beta_j)/A_j\ge r/3\). Every point in the carrier therefore has
entire odd-orbit minimum at least \(H_i/3\). The carriers are disjoint
by the antichain property. Applying the same minimum law to each
finite union, and then taking the supremum, gives for every fixed \(A>0\)
\[
        \sum_{\substack{r\in M_i\\3\nmid r}}\frac1r
                        \ll_A (1+\log H_i)^{-A}
                           \longrightarrow0 .
\]
Use \(M=\lfloor H_i/4\rfloor\) in the strict minimum-tail bound.
The carrier input is [PR 221, bounded-real-offset unit carriers,
41d227c9](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md).
The positive conserved precursor weight in (4) therefore differs
asymptotically even from the total ordinary reciprocal weight of its
supporting unit vertices.
