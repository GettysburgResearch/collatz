# Halving after a certified equal-time meeting

Use the shortcut map \(T\) on positive integers or on \(\mathbb Z_2\). Write
\(Q_j(x)=\sum_{i<j}{\bf1}_{T^ix\ {\rm odd}}\), with \(Q_0=0\). Two inputs
counted-fuse at date \(j\) when both their endpoints and their odd counts agree.
A meeting persists at every later date.

**H1.** For each integer \(t\ge1\), the following map \(S_t\) has the same
bounded-orbit problem as \(T\), with a fixed comparison delay. Its expanding
branches occupy \(O(t^{-1/2})\) of the binary residues. At ordinary integers,
unboundedness of either orbit means its states tend to infinity.

Let \(B_t\) consist of the odd \(n\) at which \(n,n-1\) fail to counted-fuse
at \(t\), and set
\[
 S_t(n)=
 \begin{cases}
 (3n+1)/2 & n\in B_t,\\
 \lfloor n/2\rfloor & n\notin B_t .
 \end{cases}                                                     \tag{1}
\]
On \(\mathbb Z_2\) floor division means subtract the parity bit and divide
by two. The integer 1 is always exceptional because 0 is fixed. On a residue
modulo \(2^t\) both parity words are fixed. Translating by \(2^t h\) adds
\(3^{Q_t}h\) to each endpoint. Thus counted fusion is constant on that residue,
and \(B_t\) is a decreasing sequence of clopen sets. The claimed proportion
is the fixed-displacement counted-fusion estimate.
[Weaver, Lemma 2 and (18)](https://rstation.ai/problems/collatz/papers/124/v1)

Put \(h_t=T^{t-1}\). On a successful odd replacement,
\(h_t S_t(n)=T^t(n-1)=T^t n\). At every other source this is immediate. Hence
\[
 h_t S_t^j=T^j h_t,\qquad
 \sum_{i<j}{\bf1}_{B_t}(S_t^i n)=Q_{j+t-1}(n)-Q_{t-1}(S_t^j n). \tag{2}
\]
For the second equation compare slopes of the two piecewise affine functions
in the first equation for \(j=1\). On each sufficiently deep binary cylinder
these slopes are \(3^{{\bf1}_{B_t}(n)+Q_{t-1}(S_t n)}2^{-t}\) and
\(3^{Q_t(n)}2^{-t}\). This also follows by deleting the first parity bit
from the counted meeting. Telescope the resulting one-step equality.
In particular the successful path replacements preserve elapsed time, and
the total number of expanding steps differs from \(Q_j(n)\) by at most \(t-1\).
Every fiber of \(h_t\) on the positive integers has at most \(2^{t-1}\)
members. The first assertion now follows directly from (2) and finiteness of
integer orbit segments before the first repeat.

**H2.** For Haar-almost every binary source, the frequency of visits to
\(B_t\) along its \(S_t\) orbit is exactly \(1/2\), simultaneously for all
\(t\). The \(j\) initial shortcut parity bits under Haar are uniform by the
binary parity-vector bijection. Apply the strong law and (2).
There are measures \(\mu_t\), invariant under \(S_t\), for which
\(\mu_t(B_t)=1/2\). Indeed any subsequential weak limit of Cesàro averages of
the iterated Haar laws works since \(S_t\) is continuous and \(B_t\) clopen.
Every weak limit \(\mu\) of any such sequence satisfies
\[
 \mu\left(\bigcap_{t\ge1}B_t\right)\ \ge\ \tfrac12 .
\]
For each fixed \(s\), all \(t\ge s\) have \(\mu_t(B_s)\ge1/2\). Pass to the
weak limit on that clopen set and then send \(s\) to infinity. The intersection
has Haar measure zero. On every escaping ordinary orbit, (2) gives lower
asymptotic expanding frequency at least \(\log 2/\log3\): the exact product
for \(T^j n\) has additive logarithmic error
\(\sum_{i<j,\,T^i n\ {\rm odd}}\log(1+1/(3T^i n))=o(j)\) when its distinct
positive states tend to infinity.

## Unbounded lookahead on an escaping component

Here one can allow every positive counted-equivalent input in place of the
single neighbor. The resulting obstruction has a one-dimensional indexing.

Fix a hypothetical escaping component \(C\). On it define the corrected height
\[
 P(n)=n\prod_{i\ge0:\,T^i n\ {\rm odd}}\left(1+\frac1{3T^i n}\right).
\]
The uniform reciprocal packing bound for distinct positive trajectory states
gives \(n\le P(n)\le K n\) with absolute \(K<\infty\). In particular
\(P(Tn)=3^{{\bf1}_{n\ {\rm odd}}}P(n)/2\).
[Weaver, original deadline and corrected height](https://rstation.ai/problems/collatz/papers/207/v1)
· [repository reconstruction of reciprocal packing](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase4/HARMONIC_SOURCE_PHASE.md)

Within \(C\), two numbers are eventually counted-equivalent if and only if
their \(P\)'s agree. For any common endpoint compare the two respective elapsed
times and odd counts using the displayed identity. Unique factorization forces
both differences zero when the heights agree. Conversely a counted meeting
gives equality immediately. Every such class is finite since its members lie
in \([P/K,P]\).

Choose \(P_0=P(n_0)\). Every corrected height in \(C\) has precisely one
representation \(P_0 2^u3^v\), \(u,v\in\mathbb Z\). For each nonempty column
\(v\), its allowed \(u\)'s are a ray of consecutive integers bounded below:
doubling an input doubles its height, and all heights are at least one. Denote
the smallest height in the column by \(p_v\). Its entire class consists of
odd sources. At any other height in that column there is an even representative,
as the double of a representative one level below. From the bottom of column
\(v\) an odd step produces height \(3p_v/2\) in column \(v+1\), so
\[
 p_{v+1}=3p_v\,2^{-a_v},\qquad a_v\in\mathbb Z,\quad a_v\ge1 .
\]
Successively choosing an even representative whenever one exists descends to
the minimum in each successive column. All sufficiently high \(v\) occur,
and \(p_v\to\infty\) as \(v\to+\infty\), since the distinct minima in any
bounded interval come from a finite set of ordinary sources. Thus even the
unrestricted choice of any counted-equivalent representative does not by itself
provide an escape exclusion. It would suffice to bound these successive minima.
