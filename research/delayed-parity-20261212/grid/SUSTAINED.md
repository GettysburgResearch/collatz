# Long digit blocks are charged to sustained growth

**PROPOSED written theorem G25.** Use
\(2^{a_i}x_{i+1}=3x_i+1\) on positive ordinary odd states,
\(\gamma=\log_2 3,\ H_i=\log_3 x_i\).
We strengthen the full-digit results
[G23](FULL_DIGITS.md) and [G24](RATIONAL_BLOCKS.md), with
their classical inputs. Their bounds can use the upward
variation of the height **sampled on any suitable partition**.
In particular they can ignore fluctuations on bounded time
scales.

## 1. Sampling the height

Let \(x_0,\ldots,x_{N-1}\) be distinct.
For a partition \(\mathcal P\) into consecutive nonempty
intervals of dates, let \(0=s_1<\cdots<s_m\) be the starts
and put
\[
             W_{\mathcal P}
               =H_0+\sum_{j<m}(H_{s_{j+1}}-H_{s_j})_+ .
\]
Use \(R_\delta\) for the number of all binary runs of length
at least \(\delta\log_2 x_i\) as in G23, and \(N_2,N_3\)
for the numbers of dates with a rational block in the indicated
base as in G24 (1).

Fix \(0<\delta<1,\ \xi>0\) and an integer \(r\ge1\).
Then for some \(\eta>0,N_0\), on all these paths with
\(N\ge N_0\), use any partition with
\[
               |I|\le r+\eta\min_{i\in I}H_i
                               \qquad (I\in\mathcal P).
\]
With this same \(\eta\) in the rational denominator bound
\(D\le x_i^\eta\) one has
\[
      \boxed{\quad
        \max\{R_\delta,N_2,N_3/\gamma\}
                  \le(1-\delta) W_{\mathcal P}+\xi N .
              \quad}                                             \tag{1}
\]
The estimates are uniform over the partitions, which may
depend on the whole observed path. They give upper bounds for
rates of long repetitions on hypothetical escapes. They do not
exclude an escape or a cycle.

## 2. The local rank estimate with sampled components

Fix \(1<q<K\). Consider a chunk of at most \(KM\) consecutive
dates all satisfying \(M\le H_i<qM\).
Within it use the first date and all the partition starts it
contains as samples. Denote its sampled initial height plus
sampled upward variation by \(W_*\). We claim that jointly as
\(M\to\infty\) and \(\eta\to0\), each of the three counts on
the left of (1), restricted to this chunk, is bounded by
\[
                           (1-\delta)W_*+o(M).                    \tag{2}
\]
All sample gaps, including the unsampled final part, are
bounded by \(r+\eta qM=o(M)\). This holds even for partition
blocks meeting the chunk in a proper subinterval.

Use the extractions, group count and rank comparison of
FULL_DIGITS §§1–3, and for the rational tests the modifications
of RATIONAL_BLOCKS §§2–3. Each group of limiting height d
contributes at most \((1-\delta)d+o(1)\) after dividing the
respective count by M. The integral bound of FULL_DIGITS (14)
is
\[
                   \sum_i d_i\le\int_0^q c(s)\,ds ,
\]
where \(c(s)\) counts components at normalized height s
containing representatives of precision greater than s.
This definition uses limiting pairwise minima along the
original paths on the chunks.

Let \(n_*(s)\) count all components at level \(sM\) in the
ordered list of sampled heights. For almost every s,
\[
                         c(s)\le\liminf n_*(s).                    \tag{3}
\]
Indeed every contributing representative has limiting height
strictly greater than s in units of M. Its nearest sample at
or before it is still above \(sM\) for large M, since the
height rises by at most one per date. Between representatives
in different components there is a dip of limiting height
strictly below s, ignoring the finitely many boundary values.
The first sample at or after the dip remains below \(sM\).
Such a sample must occur before the next representative,
because regaining the positive height margin takes more than
the sample spacing. Thus the two preceding high samples are
in different sampled components. This proves (3) even for
paths with abrupt downward steps.

By counting starts of sampled components,
\(\int_0^q n_*(s)\,ds=W_*/M\). Fatou's lemma proves (2)
on the extraction. A sequence violating (2) by a fixed
multiple of M would permit that same extraction. Consequently
for any fixed \(\kappa>0\) and sufficiently small \(\eta>0\)
and large \(M_0\), we may replace the error in (2) by
\(\kappa W_*\) for every \(M\ge M_0\), since \(W_*\ge M\).

## 3. Removing the chunk restrictions

Work as in FULL_DIGITS §4, assuming \(H_0=O_\delta(N)\)
since otherwise the bound is immediate.
Partition the positive heights into bins
\([M,qM),\ M=q^{j+u}\), with uniformly random phase
\(u\in[0,1)\). Discard bins with \(M<M_0\) and height zero,
costing only boundedly many dates by distinctness. Within
each retained bin cut its maximal intervals of dates into
chunks of \(\lfloor KM\rfloor\) dates and a possible shorter
last one. Let S be the sum of the heights on the first dates
of all retained chunks.

At a crossing into a retained bin, its initial height is at
most \(1+1/M_0\) times a crossed height boundary. Indeed on
a rise the new height exceeds the lower boundary by at most
one, and on a drop the upper boundary suffices. Counting
the initial date and the internal cuts separately as in
FULL_DIGITS (17)–(18) gives
\[
            \mathbb E S\le H_0+\frac{2qN}{K}
                 +\frac{1+1/M_0}{\log q}
                        \sum_{i<N-1}|H_{i+1}-H_i|.               \tag{4}
\]
The sum of absolute changes is \(O_\delta(N)\).

Consecutive original partition starts in a single chunk add
their corresponding terms of \(W_{\mathcal P}-H_0\) at most
once. In a chunk starting away from such a start, the rise to
the first partition start in it, if present, costs at most
\(r+\eta qM\), since the height rises by at most one per
date. Hence, deterministically,
\[
          \sum_{\rm chunks} W_*
              \le W_{\mathcal P}-H_0+
                              (1+r/M_0+\eta q)S .                \tag{5}
\]
Sum the local estimates for any one test and average.
Take \(\kappa\) small, q large, then K large compared with q,
then \(\eta\) sufficiently small and \(M_0\) sufficiently large.
The local estimates allow these choices. Since
\(W_{\mathcal P}\le H_0+N\), (4)–(5) and a final increase
of \(N_0\) to absorb the bounded discarded part give (1).

## 4. Fixed windows and empirical valuation laws

Average (1) over partitions into intervals of length r with
a uniformly chosen offset and truncated boundary intervals.
On the right we can therefore replace \(W_{\mathcal P}\) by
\[
     H_0+\sum_{i=0}^{N-r-1}
              \left(1-\frac{\sum_{j=i}^{i+r-1}a_j}{\gamma r}
              \right)_+ +O(r+\log(N+1)).                         \tag{6}
\]
Indeed interior increments contribute
\((H_{i+r}-H_i)_+/r\) on average, with boundary errors \(O(r)\).
The odd-step product formula changes the sum by at most
\(O(\sum_{i<N}1/x_i)\).

For a fixed nonrepeating positive odd orbit take any subsequence
along which the empirical distribution of the forward
valuation tapes \((a_i,a_{i+1},\ldots)\), \(i<N\), tends
to a law \(\nu\). One may compactify the positive integers
by a point at infinity. The limiting law is stationary by
translation, and its one-symbol mean is at most \(\gamma\)
by truncation, since
\(\sum_{i<N}a_i\le\gamma N+\log_2 x_0+O(\log(N+1))\).
In particular it gives no mass to an infinite symbol.
Write \(\nu=\int\omega\,d\Pi(\omega)\) for its ergodic
decomposition. Then along the subsequence
\[
      \limsup \frac{R_\delta}N
        \le (1-\delta)\int
              \left(1-\frac{\mathbb E_\omega a_0}{\gamma}\right)_+
                                                     d\Pi(\omega). \tag{7}
\]
The same bound holds for \(N_2/N,\ N_3/(\gamma N)\) when
the allowed denominators in G24 (1) are \(x_i^{o(1)}\)
as \(i\to\infty\). For a bound with any small added error
one may instead use a sufficiently small fixed positive
exponent.

Indeed at fixed r the summand in (6) is a bounded continuous
function of the r symbols, defined to be zero if any is
infinite. For the variable denominator exponents only finitely
many dates exceed the \(\eta\) for a fixed choice of parameters.
Take the subsequential limit and then let r tend to infinity
using the ergodic theorem and bounded convergence. For a fixed
denominator exponent chosen to a tolerance, take r sufficiently
large first and then choose the exponent from (1).

For example, if every ergodic component of the limiting
valuation law has mean at least \(\gamma\) up to a null set,
the right side vanishes. Then the rational-block tests with
subpower denominators mark zero density along that subsequence
in both bases.

## 5. Heights asymptotic to a nondecreasing function

A separate consequence illustrates the variable windows in (1).
Suppose a fixed nonrepeating trajectory satisfies
\(H_i\sim f(i)\) with \(f\) positive and nondecreasing.
Then along the whole orbit
\[
       \max\{R_\delta,N_2,N_3/\gamma\}
                        \le (1-\delta)H_{N-1}+o(N)               \tag{8}
\]
for subpower rational denominators. This includes growth to
infinity slower than any positive power of the date, provided
the stated asymptotic hypothesis holds.

To see this, for the \(\eta>0\) in (1) with \(r=1\), take
successive blocks starting at large i of length
\(\lfloor\eta f(i)/2\rfloor\), at least one, truncating the
last block. After finitely many singleton dates the mesh
condition holds since \(H_j\ge f(j)/2\) and f is nondecreasing.
The sum of the f values at the starts is \(O_\eta(N)\) by
the lengths of the complete blocks and \(H_{N-1}=O(N)\)
for the last one. Therefore replacing H by f in
\(W_{\mathcal P}\) costs \(o(N)\) for fixed \(\eta\).
The variation telescopes for nondecreasing f to at most
\(f(N-1)\). This proves (8) by sending the tolerance to zero.
In particular if \(H_i=o(i)\) under this hypothesis, both
bases have zero density of marked dates for every fixed
positive length fraction and subpower denominators.
