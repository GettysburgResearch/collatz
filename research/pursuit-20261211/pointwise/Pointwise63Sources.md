# How early a fixed escape would need many distinct parity factors

**PROPOSED written strengthening of the [parity complexity
theorem](../complexity/README.md).** This uses its Diophantine estimate
for a run staying high, including the [primitive minor support
argument](../descent/PLUCKER.md) and the qualitative p-adic Subspace
Theorem. We sharpen the combinatorial cost of copying a word and retain
the carry costs along an actual trajectory. Only the finite dictionary
estimate below is formalized here.

Use the shortcut map \(T(x)=x/2\) on even inputs and
\(T(x)=(3x+1)/2\) on odd inputs. Read a parity bit at every departure.
Let \(P_x(p,n)\) count distinct length-\(n\) words **starting** at dates
\(0,\dots,p-1\). This uses \(p+n-1\) parity bits. Put
\(\gamma=\log_2 3\) and \(\beta=\gamma-1\).

For any fixed escaping positive integer \(x\), any fixed \(K>0\) and
\(p/n\to K\), we obtain
\[
 \liminf_{n\to\infty}\frac{P_x(p,n)}n\ \ge    \min\left(K,\frac{\sqrt{1+4K/\beta}-1}{2}\right).                \tag{1}
\]
For an escape with positive lower exponential growth,
\(\liminf_t (\log_2 T^t x)/t>0\), the lower bound \(K/\gamma\)
also holds. If the ordinary limit
\(\lambda=\lim_t(\log_2 T^t x)/t\) exists, then
\[
          \liminf_{n\to\infty}\frac{P_x(p,n)}p
                    \ge \frac1{1+\lambda}.                        \tag{2}
\]
In particular under subexponential growth all \(p\) words are distinct
for sufficiently large \(n\), for each fixed \(K\).

There is a uniform form for moving positive starts. Suppose
\(0\le a<1\) and \(C\ge 2\) are fixed. Whenever
\[
                 K>(\beta C+a)(C+1),                              \tag{3}
\]
every sufficiently large \(n\) with \(p=\lceil Kn\rceil\) and **every**
\(x\le 2^{an}\) whose first \(p\) states are distinct satisfy
\(P_x(p,n)>Cn\). For example, \(a=1/4,\ C=10,\ K=68\) suffice.
Only \(p+n-1\) bits are requested and no assumption is made beyond
the distinctness of the first \(p\) states. The onset is ineffective.

## Charging the entire source union

For any binary sequence, take the first \(L\) positions as the text
to be copied. Let \(P\) count distinct \(n\)-words starting at those
positions. Choose \(1\le m\le n/2\). Partition the text into consecutive
cells of length \(m\) and a possibly shorter final cell. For each cell
use as its source the **first** occurrence of its word. Every source
lies in the text because it starts no later than its target.

Let \(U\) be the union of all source positions. In fact one can
simultaneously include the positions in every first occurrence inside
the text of every word of length at most \(m\). In either case
\[
                            |U|\le P+m.                             \tag{4}
\]
Indeed if \(s\in U\), \(s\ge m\), pick a first source interval
\([i,i+l)\) containing it. Then \(s-m\le i\) and
\(i+l\le s-m+n\), so the \(n\)-word at \(s-m\) contains that entire
source. Any earlier occurrence of the long word would give an earlier
occurrence of the source. Thus \(s-m\) is a first occurrence.
Different such positions charge different words. At most \(m\) initial
positions need a separate charge.

For the chosen cells, cut the source union at **all** endpoints of the
source intervals. This gives at most \(2\lceil L/m\rceil\) disjoint
nonempty atoms, with total length at most \(P+m\). Split each copying
operation into copies of these atoms. There are at most
\(2\lceil L/m\rceil^2\) copies. An overlap of the intervals was paid
for only once. When the text is an interval of the original parity
sequence, its \(P\) is at most the full \(P_x(p,n)\) as long as all
its start positions are among the first \(p\).

[Pointwise63Sources.lean](Pointwise63Sources.lean) proves existence of
first sources, the first-occurrence extension, and (4) for every list
of distinct covered positions. The definition of \(P\) uses actual lists
of Boolean words with duplicates removed. It was compiled with Lean
4.36.0 and warnings as errors. Its three printed axiom lists contain
only standard Lean axioms.

## The cost on one high run

In the remainder, work along a sequence with \(p/n\to K\) and
\(P_x(p,n)/n\to M\). Write \(X_t=T^t x\). Consider a contiguous
interval \([u,v)\subset[0,p)\) with
\[
  (v-u)/n\to L,\qquad (\log_2 X_u)/n\to s,\qquad
  \min_{u\le t<v} X_t\ge 2^{\eta n}
\]
for a fixed \(\eta>0\), and with all logarithms \(O(n)\).
Then
\[
                            L\le s+\gamma M.                       \tag{5}
\]
Use (4) with \(m=\lfloor\theta n\rfloor\) for any fixed
\(0<\theta<1/2\). Both atom and copy counts are bounded as \(n\)
grows. Use the [high-run estimate](../complexity/README.md#the-cost-of-a-copied-binary-word)
with normalizing scale \(n\). More explicitly, for each positive
atom carry \(C_i\), let \(c_i\) be what remains after removing
its powers of two and three. The estimate gives
\[
                     L\le s+\limsup\sum_i n^{-1}\log_2 c_i.         \tag{6}
\]
The change of scale in that proof replaces the normalized total binary
clock one by \(L\), the initial log size by \(s\), and the strict
real loss by at least \(\eta\). Indeed, the relative correction on the
whole run is \(O(n2^{-\eta n})\). Its positivity bounds each grouped
carry term by this fraction of the initial term. The maximizing minor
and top-part argument is unchanged, since all exponents are \(O(n)\)
and the loss is fixed and positive. The case \(L=0\) is immediate.
Use \(c_i\le 3^{l_i}\) for atom length \(l_i\), then (4), to get
\(L\le s+\gamma(M+\theta)\). Let \(\theta\) tend to zero **after**
the large-\(n\) limits. This proves (5).

When \(\log_2 X_t=\lambda t+o(n)\) uniformly through these dates and
their final endpoint, with \(\lambda\ge0\), one has the sharper
\[
                         L\le s+(1+\lambda)M.                      \tag{7}
\]
In fact, if an atom of length \(l_i\) at position \(t\) has \(q_i\)
ones, then
\[
 C_i=2^{l_i}X_{t+l_i}-3^{q_i}X_t
 \le 2^{l_i}X_{t+l_i}\sum_{k=t}^{t+l_i-1}\frac1{3X_k}.
\]
This follows from the product formula and
\(1-\prod(1+u_k)^{-1}\le \sum u_k\) for \(u_k\ge0\).
For positive carries,
\(\log_2 c_i\le (1+\lambda)l_i+o(n)\) by the assumed profile.
The bounded atom count gives (7) from (6).

For a fixed escape with positive lower exponential growth, restrict to
\([\lfloor\delta p\rfloor,p)\) for a fixed \(0<\delta<1\). This is
a high run and \(s\le\beta\delta K\) along subsequences, by
\(X_{t+1}+1\le(3/2)(X_t+1)\). Letting \(\delta\) decrease to zero in
(5) proves the \(K/\gamma\) claim. If the growth limit exists and is
positive use (7) instead, giving (2). For a zero limit all the first
\(p\) states are below \(2^n\) for large \(n\). They are distinct
by escape. A shared length-\(n\) parity word forces the two states
congruent modulo \(2^n\) by subtracting their affine formulas and
cancelling the common odd slope numerator. This proves the zero case.

## Combining large excursions without any growth hypothesis

Assume the first \(p\) states are distinct and
\(\limsup n^{-1}\log_2 x\le a<1\). This permits both moving starts
and any fixed escaping start with \(a=0\). Set
\[
              z_t=n^{-1}\log_2(X_t+1),\qquad
             -1/n\le z_{t+1}-z_t\le\beta/n .
\]
Call a date low if \(z_t<1\). The number of low dates in \([0,p)\)
is at most \(P_x(p,n)\), by the congruence argument just given.

Fix \(0<\epsilon<1-a\). Take the maximal runs of \(z_t>\epsilon\)
in \([0,p)\) containing at least one nonlow date. Write \(r\) for
their number. All dates outside these runs are low. We first bound how
many low dates lie **inside** them.

* Each run starts at height at most \(\epsilon+\beta/n\) except for
  a possible run at date zero, where the upper bound
  \(a+\epsilon+o(1)\) suffices. Up to its first nonlow date it uses at
  least \((1-\epsilon)n/\beta-O(1)\) low dates, with an allowance
  \(an/\beta+o(n)\) for the run starting at zero.
* After its last nonlow date, any such run ending before \(p\)
  uses at least \((1-\epsilon)n-O(1)\) low dates inside the run,
  by the maximal downward step. At most one run can miss this charge.

These charges are disjoint. In particular \(r\) is bounded independently
of \(n\), and uniformly for all small \(\epsilon\). For fixed
\(\epsilon\), stabilize \(r\) and pass to limits on all runs.
Their internal low dates, in units of \(n\), total at least
\[
           B_\epsilon=(1-\epsilon)(r\gamma/\beta-1)-a/\beta .
\]
The total run lengths in the same units are at most
\(a+r\epsilon+r\gamma M\) by (5), since
\(X_t\ge2^{\epsilon n/2}\) throughout for sufficiently large \(n\).
There are at most \(M-B_\epsilon\) units of dates outside the runs.
Let \(\epsilon\downarrow0\) through a sequence with the same bounded
integer \(r\), after taking the preceding limits. If \(r=0\), then
\(K\le M\). Otherwise
\[
 \frac{r\gamma}{\beta}-1-\frac a\beta\le M,\qquad
 K\le M+1+a+\frac a\beta+r\gamma(M-1/\beta).                     \tag{8}
\]

For a fixed escape set \(a=0\). If \(r\ge1\) then
\(M\ge1/\beta\), so the second bound increases with \(r\).
Substitution of its upper bound gives \(K\le\beta M(M+1)\).
Including \(r=0\) proves (1).

For (3), a countersequence would have some limit \(M\le C\).
In (8) replace \(M\) by \(C\) in both inequalities, which only
weakens them. Because \(C\ge2>1/\beta\), the right side increases
with \(r\). Substituting \(r\gamma\le\beta(C+1)+a\) gives
\(K\le(\beta C+a)(C+1)\), contrary to (3). A subsequence with
\(r=0\) is excluded by \(K>C\).

The fixed constants in these conclusions may be chosen arbitrarily
before taking limits. No estimate here lets the number of independently
specified source pieces grow with the Diophantine scale. General
positive escape and additional cycles remain unresolved.
