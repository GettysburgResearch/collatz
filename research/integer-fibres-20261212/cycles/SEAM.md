# A multiplicity bound from opposite tags across the rank cut

**Proposed written theorem with finite Lean checks.** Let
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), be a primitive positive
odd cycle. Write p for the least odd period, \(s=\min x_i\),
\(X=\max x_i\). Assume \(X<4s\). Fold the states into \([2s,4s)\)
by doubling those below \(2s\). Write the sorted lifts
\(Y_0,\ldots,Y_{p-1}\) with \(C_r=Y_r/x(r)\in\{1,2\}\), where
\(x(r)\) is the actual odd state of that rank.

For \(1\le W<p\) use the set of **distinct separations**
\[
  \mathcal D_W=\{j+p-i:0\le i,j<p,\ 1\le j+p-i\le W,\
                           C_i=1,\ C_j=2\}.
\]
For any packet of fundamental ranks of diameter at most W
and any nonzero value H, one has
\[
   \boxed{\quad\#\{(a,b)\text{ in the packet}:Y_b-Y_a=H\}
                          \le 1+3|\mathcal D_W| .\quad}             \tag{1}
\]
The finite prerequisite is strict convexity of the lifted ranks.

Let \(0\le\kappa\le0.06\) be fixed, and
\(W=\lfloor p^{1-\kappa}/(\log p)^5\rfloor\). Along any sequence
as above with \(p\to\infty\), strict convexity and
\(s\le p^{\nu+o(1)}\) for fixed \(\nu\ge5/2\), we obtain
\[
 \boxed{\quad
 \frac{\log(1+|\mathcal D_W|)}{\log p}
      \ge \frac83(1-\kappa)-\eta(\nu-\kappa)-o(1),\qquad
 \eta=\frac{(2\gamma-3)3/2+(2-\gamma)5\gamma/3}{\gamma},
                  \quad\gamma=\log_2 3.\quad}                      \tag{2}
\]
Here \(\eta=0.85254527\ldots\). At \(\nu=3\) and \(\kappa=0\)
this gives **more than \(p^{0.1088}\) distinct separations** for
all sufficiently large p. The exponent stays positive even at
\(\kappa=0.06\). Each separation witnesses an actual pair with
\[
             4-O(W/p+p/s)\ \le\ x(i)/x(j)<4 .
\]
In particular both positions are close to the respective physical
edges, and different separations use different pairs.

The strict convexity input for large s is
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
The \(\nu=3\) hypothesis follows from the two-logarithm bound of
[G. Chudnovsky, Corollary 1.2](https://arxiv.org/html/2611.30820v1#S1.SS2)
since \(0<\sum a_i\log 2-p\log 3\le p/(3s)\) with natural logs.
We have not replayed the preprint's reported formalization.
Neither input is used if the indicated hypotheses are supplied.

**Comparison.** The fixed-width exclusion below four and the
shrinking distance to four are already in the literature of
this repository. See the
[two-grade Sidon argument](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/cycles/TWO_GRADE_SIDON.md),
[matched tag codes](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/cycles/MATCHED_SIDON_CODES.md)
and especially
[three-grade separations](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/cycles/THREE_GRADE_SEPARATIONS.md).
At width four the last paper gives the exponent
\(1-\kappa-(3\eta/8)(\nu-\kappa)\) in its range of application
using a greedy independent set. In the strict fourfold setting,
(2) multiplies that exponent by \(8/3\). The change is to keep
all the columns and pay for the multiplicity in (1) only when
decoding a nonzero signed word. The shorter length used in this
decoding also appears in
[LOCAL_SIDON](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/measure/LOCAL_SIDON.md).

## 1. Rank equations

Use the elementary calculation of [RANK_MASK §1](RANK_MASK.md).
With \(A=\sum_i a_i\), the time permutation is addition of A
modulo p, \(\gcd(A,p)=1\), and after extension of the two arrays
\[
       Y_{r+A}=3Y_r+C_r,\quad
       Y_{r+p}=2Y_r,\quad C_{r+p}=2C_r                              \tag{3}
\]
for every \(r\ge0\). Each winding \(\lfloor(r+A)/p\rfloor\)
for \(0\le r<p\) is 1 or 2, and a 1 forces the next fundamental
tag to be at least the current one. We use
\[
                   |Y_r-2s\,2^{r/p}|\le4p\qquad(0\le r<p).         \tag{4}
\]
For \(j+p-i\le W\), (4) gives \(Y_i\ge4s-O(sW/p+p)\) and
\(Y_j\le2s+O(sW/p+p)\), proving the claim about the physical
ratio since \(x(i)=Y_i\), \(x(j)=Y_j/2\) for the specified tags.

## 2. Opposite sides of an equality

Suppose a nontrivial equality of two pair sums holds among
ranks of diameter at most W. There is no common term after
canceling trivial equalities. The smallest rank occurs just once
by strict increase. The largest lies on the same side of the
equality. Thus for \(0<b\le c<d\le W\) we have \(Z_{r_0}=0\)
with
\[
    Z_r=Y_r+Y_{r+d}-Y_{r+b}-Y_{r+c},\qquad
    V_r=C_r+C_{r+d}-C_{r+b}-C_{r+c}.
\]
Let \(r_t=(r_0+tA)\bmod p\). By (3),
\[
     2^{\lfloor(r_t+A)/p\rfloor} Z_{r_{t+1}}
                           =3Z_{r_t}+V_{r_t}.                     \tag{5}
\]
There must be some \(t<p\) with \(Z_{r_{t+1}}=0\) but
\(Z_{r_t}\ne0\). Otherwise all \(Z_r\) vanish on the fundamental
ranks by working backwards from \(r_p=r_0\). Here is an elementary
divisibility proof of impossibility. If all fundamental \(Y_r\)
are divisible by m, then \(Y_p,\ldots,Y_{2p-1}\) are divisible
by \(2m\). Descend through \(r=p-1,\ldots,0\). The identity
\(Z_r=0\) expresses \(Y_r\) as an integer combination of entries
at three strictly larger ranks, so \(2m\mid Y_r\) as well.
Starting at \(m=1\) and applying this twice gives \(4\mid Y_r\)
throughout, whereas \(Y_r\) is odd or twice odd.

For the specified t, (5) forces \(V_{r_t}\) to be a nonzero
multiple of three. The four tags belong to \(\{1,2,4\}\).
There must be both a 1 and a 4, as the restricted alphabets
\(\{1,2\}\) and \(\{2,4\}\) allow no such signed sum.
Moreover there must be a 1 and a 4 on **opposite sides** of
the comparison. Otherwise they occur on the same side and the
other side must be two copies of 2, giving magnitude one.
The 1 occurs below rank p while the 4 is at or beyond it.
Thus the separation of this opposite pair lies in
\(\mathcal D_W\). Separation is unchanged by the translation of
the quartet.

## 3. Bounding a difference multiplicity

Fix \(H>0\) and list its representations
\(H=Y_{b_i}-Y_{a_i}\) in the packet in increasing order of \(a_i\).
The \(b_i\) are also strictly increasing. Strict convexity means
that \(Y_{r+1}-Y_r\) increases strictly with r. Thus at a fixed
positive rank length l, \(Y_{r+l}-Y_r\) increases strictly with r.
In particular the lengths \(l_i=b_i-a_i\) are all distinct.

Discard the at most \(|\mathcal D_W|\) representations whose
own length belongs to \(\mathcal D_W\). If any remain take the
first of them, indexed by i. For every other remaining j we have
\[
                         Y_{a_i}+Y_{b_j}=Y_{b_i}+Y_{a_j}.
\]
The four possible opposite-side separations are \(l_i,l_j\)
and \(a_j-a_i,b_j-b_i\). By §2 one of the last two must lie in
\(\mathcal D_W\). Each of those two lists is injective in j.
This proves (1). Reverse each pair for \(H<0\).

## 4. Charging only the final ambiguity

Use a packet of W consecutive fundamental ranks with span at most
\(8sW/p\) in the lift coordinates. Such a packet exists by summing
the spans of disjoint complete blocks, of which there are at least
\(p/(2W)\) for large p. Use
\[
                  n=\lceil\log_3(64sW/p)\rceil+3 .
\]
There are at most \(n+1\) winding words in the next n departures
by the rank rotation. Keep a class of size \(M\ge W/(n+1)\)
with a common word. In particular
\(\log M\ge(1-\kappa-o(1))\log p\). Here and in the rest of
the proof use binary logs, except where the base is indicated.
Every winding sum on l of these consecutive departures is
\(l\gamma+O(1)\), since \(A/p=\gamma+O(1/s)\) and \(n=O(\log s)\).
Also the full sum B satisfies \(2^B\ge3^n/2\).

On each column record the n fundamental tags in chronological
order. Equal signed tag differences of two ordered pairs imply
equal initial lift differences. Indeed the difference of those
initial differences is divisible by \(2^B\), as is seen by
subtracting the recurrences (3) with the shared windings. Its
absolute value is at most \(16sW/p<2^B\). This also proves that
the individual words are distinct.

There are no adjacent winding ones since \(A/p>\gamma>3/2\).
Pair each one with its successor if present, giving
\((2-\gamma)n+O(1)\) alphabet-three letters with possible tag
pairs \(11,12,22\), and \((2\gamma-3)n+O(1)\) alphabet-two
singletons. We may pad the word on the right, recomputing the
last pairing if necessary, until
\(n=(\nu-\kappa+o(1))\log_3 p\), using the longer calendar
already when selecting M. More precisely take the maximum of
the displayed n and \(\lceil(\nu-\kappa)\log_3 p\rceil\).
There are then at least \(\log_3 M\) alphabet-three letters,
since \((2-\gamma)(\nu-\kappa)>1-\kappa\).

Use the ternary-first draw as in the
[matched tag argument](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/cycles/MATCHED_SIDON_CODES.md)
and [PREFIX_SPREAD §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PREFIX_SPREAD.md).
Select any \(k=\lfloor\log_3(M/n^2)\rfloor\) alphabet-three
letters as a prefix, with no requirement of chronological order.
Choose a column uniformly, then a second column independently
given this prefix, uniformly among those with the same prefix.
The entropy of the ordered pair is at least
\(2\log M-k\gamma\) by the chain rule. The diagonal has probability
at most \(3^k/M\le1/n^2\), by summing over the possible prefixes.

On each remaining letter of alphabet size a, output zero for
agreement and the ordered pair of symbols otherwise. Conditional
on the prefix, agreement has probability at least \(1/a\)
by Cauchy. The cross entropy against reference weights \(1/a\)
on zero, \(1/a^2\) on each other outcome, is at most
\((2-1/a)\log a\). This bounds entropy even unconditionally
since the same agreement bound holds after averaging. See also
[PAIR_FIBRES §2](PAIR_FIBRES.md).
The total output entropy is at most
\[
                      \eta\gamma n-\tfrac53 k\gamma+O(1).
\]
The outputs determine the signed tag differences on every date,
including all zero differences on the selected prefix. They
therefore determine the initial lift difference. Outside the
diagonal the remaining ambiguity costs at most
\(\log(1+3|\mathcal D_W|)\) by (1), and on the diagonal it costs
at most \(\log M\). Consequently
\[
      2\log M-k\gamma\le
        \eta\gamma n-\tfrac53 k\gamma+O(1)
            +\log(1+3|\mathcal D_W|)+n^{-2}\log M.
\]
Using \(k\gamma=\log M-O(\log n)\) gives (2).

## Checks and limits

[Seam.lean](Seam.lean) proves the finite propagation obstruction,
the doubled-rank divisibility argument, the necessity of opposite
extremes, and the multiplicity count given the rank order,
injections and separation condition. It also checks numerical
bounds giving \(1.58496<\gamma<1.58497\) and
\(\eta=19/3-9/(2\gamma)-5\gamma/3<0.85260\).
[PairFibres.lean](PairFibres.lean) supplies the entropy charge.
Lean 4.36.0 with Mathlib and warnings as errors reports only
propext, Classical.choice and Quot.sound among the printed axioms.
The rank application, entropy argument and asymptotics are
written proofs.

The tagged locations in §2 can actually allow a nonzero multiple
of three in (5). Neither (1) nor (2) rules out sufficiently many
such locations, or gives an exclusion at width four.
