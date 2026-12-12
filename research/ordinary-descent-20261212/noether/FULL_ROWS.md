# Nearly full exponents for individual binary words

**Proposed written theorem.** Write \(L(x)=1+\lfloor\log_2 x\rfloor\)
for a positive integer x. For a fixed nonempty binary word w
let \(N_w(x)\) count occurrences in the ordinary binary expansion,
from most to least significant bit, with overlaps and no padding.
Let \(N_{w,K}(x)\) count occurrences in the low K bits, now
padding on the left with zeros when necessary. For every
\(0<\eta<1\) we have the following conclusions.

* For powers of 3, uniformly over odd positive integers d,
  \[
      \#\{0\le t<H:N_{w,H}(3^td)<H^{1-\eta}\}=o(H).              \tag{1}
  \]
  The same holds with \(N_w\) in place of \(N_{w,H}\).
* For any H **distinct** successive positive odd Collatz states
  \(X_0,\ldots,X_{H-1}\), uniformly in the initial value,
  \[
    \boxed{\displaystyle
    \#\{0\le t<H:
          N_w(X_t)<\min(H,L(X_t))^{1-\eta}\}=o(H).}               \tag{2}
  \]
  In particular, on any hypothetical escaping positive orbit,
  at a set of odd dates t of density one,
  \[
                          N_w(X_t)\ge L(X_t)^{1-\eta}.             \tag{3}
  \]
  This last conclusion also holds on all but a vanishing fraction
  of any primitive odd periods tending to infinity.

All the little-oh statements are as \(H\to\infty\), with fixed
w and \(\eta\). For rows whose length is close to \(\log H\)
the separate estimate in [INDIVIDUAL](INDIVIDUAL.md) has the
advantage of its explicit leading constant. The present results
do not imply normality per digit, convergence of Collatz or
finiteness of its cycles.

## 1. Transferring the power estimate to individual odd states

The estimate for changes in [BRANCHING (1)](BRANCHING.md) is
the main input. We first transfer it to the rows \(Y_i=DX_i\)
for fixed \(D\ge1\) coprime to six, so that
\[
                        2^{a_i}Y_{i+1}=3Y_i+D,
                              \qquad a_i\ge1.
\]
Use the notation \(C(Y_i)\) for the full padded count of changes
as in [DENSE](DENSE.md). Consider H successive rows all with
\(L(X_i)\ge H\). Distinctness is unnecessary here. We claim
\[
                  \#\{i<H:C(Y_i)<H^{1-\eta}\}=o(H),              \tag{4}
\]
uniformly over the rows for fixed D and \(\eta\).

Suppose a set S of at least \(\delta H\) dates violates
the change bound, for fixed \(0<\delta<1\). As in
BRANCHING §1 choose \(i\in S\) with at least
\((\delta/4)h\) dates of S in \([i,i+h)\) for every
\(1\le h\le\delta H/4\), with all these intervals in the sample.
Consider the constant-bit runs in the binary expansion of
\(Y_i\) meeting its bottom H bits. Use their full lengths l,
capped at H for sorting into scales. The runs of length less
than \(H^{\eta/2}\) cover at most \(H^{1-\eta/2}\) bits,
since there are at most \(C(Y_i)<H^{1-\eta}\) runs.
Thus for some dyadic R with
\[
                   \tfrac12 H^{\eta/2}\le R\le H
\]
there are N runs with \(R\le\min(l,H)<2R\) and
\(NR\gg H/\log H\). Use the actual top v of each of these
runs, including a top above H if needed. These tops are spaced
at least R apart.

With \(A_0=0,\ A_b=\sum_{0\le j<b}a_{i+j}\), the transfer
of [PATTERNS (7)](PATTERNS.md) gives, for each such run,
\[
       2^{A_b}Y_{i+b}=3^b k2^v+s_b,\qquad 0<|s_b|<2^v,
       \quad 0\le b<m,\qquad
       m=\left\lfloor\frac{\delta R}{8\log_2(3+D)}\right\rfloor ,
                                                                    \tag{5}
\]
for an odd positive k associated with the run. Indeed
\(|s_0|\le2^{v-l}\) and \(s_{b+1}=3s_b+D2^{A_b}\ne0\)
since \(3\nmid D\). While \(|s_b|<2^v\) the nonzero residue
is divisible by \(2^{A_b}\) and \(A_b<v\). Thus
\(|s_{b+1}|\le(3+D)|s_b|\). For \(2\le j<m\), a change
in \(3^b k\) at column j gives an actual change in
\(Y_{i+b}\) at column \(v+j-A_b\).

Apply BRANCHING (1) with exponent loss \(\eta/2\) and width
and time span m at each of the N tops separately. For each
top, at least \((\delta/8)m\) dates in \([i,i+m)\cap S\)
have at least \(m^{1-\eta/2}-2\) changes in its specified
columns. This is uniform since \(m\to\infty\) and the
estimate is independent of k. On each date these strips
are disjoint by the spacing of the tops. Consequently
\[
    m H^{1-\eta}\gg_\delta
                    m N m^{1-\eta/2}
            \gg_{\delta,D} m H^{1-\eta/2}/\log H ,
\]
a contradiction for large H. This proves (4).

## 2. A varying length threshold

Write \(P_i=\min(H,L(X_i))\). The elementary facts
\[
            P_{i+1}\le P_i+1,\qquad
            \sum_{i<H-1}|P_{i+1}-P_i|\le3H                      \tag{6}
\]
follow from \(X_{i+1}\le2X_i\) and the telescoping of the
signed differences. For distinct rows, for each fixed K the
number with \(P_i<K\) is at most \(2^K\) when \(H\ge K\).
We claim uniformly
\[
                 \#\{i<H:C(DX_i)<P_i^{1-\eta}\}=o(H).            \tag{7}
\]

For each large dyadic K up to H mark the dates
\(K\le P_i<2K\), and partition time into blocks of length
\(h=K/2\), allowing a final shorter one. In each block
containing marked dates let t be the last such date.
If \(t+1\ge h\), take the length-h interval ending at t.
It contains all the marked dates in this block and all its
rows have length at least h by (6). Thus by (4), for any
fixed \(\epsilon>0\), at most \(\epsilon h\) of its marked
dates violate the bound in (7), for sufficiently large K.
Here we use (4) with loss \(\eta/2\) since
\((2K)^{1-\eta}\le h^{1-\eta/2}\) for large K.

If \(t+1<h\), we instead need to count the marked dates
near the initial boundary. Discarding a whole initial block
at each scale could cost order H. We give a uniform treatment
of the boundary and of the other blocks below.

### Counting intervals, including the left boundary

For each block with a mark use the interval ending at t just
described, truncated at zero, and write a for its actual
length. We first show
\[
              \sum_{\text{blocks with marks at all scales}} a
                                  \ll H .                         \tag{8}
\]
At each scale the intervals overlap at most twice, being
contained in their own block and the immediately preceding
one. If all the values of P in the interval are below \(4K\),
each row there has \(K/2\le P_i<4K\) and pays one toward
(8), at bounded multiplicity over the dyadic scales.
Otherwise a value at least \(4K\) occurs before a value
below \(2K\), so the variation within this interval of
\[
                       u_K(P)=\min(4K,\max(2K,P))
\]
is at least \(2K\ge a\). Charge to this variation. The
intervals \([2K,4K]\) have disjoint interiors over the
dyadic K. Thus the sum over K of the variations of \(u_K(P)\)
on the whole sample is at most the variation in (6).
The overlap bound proves (8).

There is at most one truncated interval at each scale.
Those with \(a<h^{1-\eta/4}\) cost
\(O_\eta(H^{1-\eta/4})\) dates in total, by a geometric sum.
For each remaining interval use (4) with H there equal to
a, since all rows have length at least \(h\ge a\). For
large K,
\[
         (2K)^{1-\eta}\le
           (h^{1-\eta/4})^{1-\eta/2}\le a^{1-\eta/2}.
\]
Therefore the number of marked failures in these intervals
is again at most \(\epsilon a\). Equation (8), the bounded
cost of any fixed initial range of scales and the arbitrariness
of \(\epsilon\) prove (7).

## 3. From changes to a fixed binary word

We use the following topological consequence of
[INDIVIDUAL §1](INDIVIDUAL.md), including its use of
[Host's theorem](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2).
Let \(T_a z=az\) on the circle and take the open interval J
given by the interior of the binary interval for w.
For every set A of nonnegative integers of positive upper
density the closed set
\[
         \{z:T_2^u T_3^j z\notin J
                        \text{ for every }u\ge0,\ j\in A\}
\]
is a finite set of rationals.

Suppose (2) fails along a sequence of samples, and mark
the violating rows. There is a fixed integer d and a fixed
finite list of pairs \((u,j)\), both entries nonnegative,
with the two properties below along a subsequence.

* At least \(\delta H\) dates i are marked along with all
  the dates \(i+j\) in the list, for some fixed \(\delta>0\).
* The sets \((T_2^u T_3^j)^{-1}J\) in the list cover the
  compact set \(\{z:T_d z\in[1/4,3/4]\}\).

Indeed the selection of [INDIVIDUAL §3](INDIVIDUAL.md)
only uses positive density of the marks. In brief, take a
stationary limit of the marks, periodized and viewed from
a uniform origin. Almost surely on a mark at zero, the
nonnegative marked set A has positive density by the
ergodic theorem. Choose d annihilating the displayed finite
set of rationals and take a finite subcover with \(j\in A\).
Some such choice occurs with positive probability by
countability. Requiring a mark at zero and those finitely
many j is a cylinder condition. Transfer to the samples and
drop boundedly many dates to avoid wraparound.

Write \(d=2^a3^b D\) with D coprime to six. By the fixed
multiplier argument of [PATTERNS §1](PATTERNS.md), at every
selected i for which the required rows exist,
\[
   C(D X_{i+b})\ll_{d,\text{list}}
                       1+\sum_{(u,j)}N_w(X_{i+j}) .
\]
This is the pointwise step before summing over i in that
argument. It uses the affine identity (4) of PATTERNS and
the fixed margin of the finite cover. Since
\(P_{i+j}\le P_i+j\), the right side is \(O(P_i^{1-\eta})\).
For all but \(o(H)\) dates we have \(P_i\to\infty\) and
\(P_{i+b}\ge P_i/2\). More precisely, omit the bounded
number below any fixed threshold and use (6) to bound
the number with \(P_i\ge M,\ P_{i+b}<P_i/2\) by
\(6bH/M\), then let M tend to infinity. Equation (7)
with loss \(\eta/2\) contradicts the positive fraction of
selected dates. This proves (2).

For (1), repeat the selection with the violating dates for
\(n_i=3^i d_0\), where \(d_0\) is the given odd multiplier.
Here \(T_2^uT_3^j(n_i/2^r)\) is exactly
\(n_{i+j}/2^{r-u}\) modulo one. For any change at position
\(r-1\) of \(d n_i\), \(1\le r\le H\), the point
\(n_i/2^r\) belongs to the covered compact set. Apart from
the boundedly many smallest depths, a pair giving membership
in J therefore supplies an occurrence of w in the low H
bits of \(n_{i+j}\). Each occurrence pays at most once per
pair. Hence \(C_H(d n_i)\ll H^{1-\eta}\) on the selected
dates, and removing a fixed power of two changes the truncated
count by at most its exponent. BRANCHING (1) with loss
\(\eta/2\) and odd initial multiplier \(d_0 d/2^a\)
contradicts this. This establishes (1) for the padded count.

For the ordinary count one can instead repeat the argument
using only \(1\le r\le\min(H,L(n_i))\). To retain the same
width in BRANCHING, first omit \(i<cH\) for a fixed c smaller
than half the putative exceptional fraction and use just the
first \(\lfloor cH\rfloor\) columns throughout. The remaining
integers all have at least that length. Apply BRANCHING in
successive intervals of \(\lfloor cH\rfloor\) dates, allowing
one overlapping final interval. There are boundedly many such
intervals and their multipliers are unrestricted odd integers.
This proves the ordinary-count statement.

## 4. Full lengths on escapes and cycles

For an escape from a fixed starting value all the odd rows are
distinct and \(L(X_i)\le L(X_0)+i\). Thus \(P_i\) is at least
a fixed positive multiple of \(L(X_i)\) throughout a long
initial sample. Apply (2) with \(\eta/2\) and use the bounded
number of integers below any fixed length. This proves (3).

For a primitive odd period H one also has
\(\max_i L(X_i)=O(H)\) with an absolute constant. Indeed take
a rotation beginning at the minimum x. Write \(p=\sum a_i\).
Multiplying the step equations gives
\[
       1+3^{-H}\le\frac{2^p}{3^H}
          =\prod_{i<H}\left(1+\frac1{3X_i}\right)
                         \le\exp(H/(3x)).
\]
The first inequality holds since \(2^p>3^H\) are integers.
It gives \(x\le 2H3^H\) by taking logarithms, so the claimed
length bound follows by (6) for the uncapped lengths.
This gives (3) on periods by the same argument with smaller
exponent loss.
