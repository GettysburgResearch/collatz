# Predicting the labels before very long gaps

**Proposed written lemma.** We use the setup of
[GAPS](GAPS.md), with \(M=2^L\) fixed. Its sum of log gaps
is bounded on average per jump. In taking limits, some of
that sum might be carried by a vanishing fraction of extremely
large gaps. We will mark intervals containing all these gaps.
The main point is that in the marked intervals the labels have
negligible **causal** entropy. The proof predicts from the
clock at the current date without knowing later clocks.

## 1. Two different futures

Write \(r_*=\mathbb E_p r\). For large h call a clock string
of length at most \(h^4\) regular at h if on every subinterval
of length \(m\ge h^{1/4}\) the sum of the r's differs from
\(mr_*\) by at most \(m h^{-1/20}\). For independent p clocks
failure has probability \(O(\exp(-c h^{1/8}))\) by bounded
increments and a union bound.

Fix \(C>0\). On an interval of known length at most \(h^4\)
with a given initial phase, consider paths obeying all three
restrictions

* at most \(C\log h\) nonzero labels,
* at least h final zero labels,
* a clock string regular at h.

For sufficiently large h, the next label of such a path is
uniquely determined by the common history **including the
current clock**. We mean that any two such paths sharing these
data agree at this label. Their future clocks may differ.
In particular the assertion is stronger than recovering a
word from the full clock string.

Suppose two continuations first disagree in a label, and
renumber this date zero. At least h further steps remain.
Use primes to distinguish the two continuations and put
\[
  P_i=\prod_{j<i}Q_j,\qquad
  D_i=P_i x_i-P'_i x'_i .
\]
Then \(D_0=0\), and
\[
                D_{i+1}=M D_i+a_i P_i-a'_i P'_i.                \tag{1}
\]
Here \(D_1=a_0-a'_0\ne0\) has absolute value strictly below
\(Q_0=Q'_0\), since the two current lifts are distinct in
a half-open interval of length one. Every subsequent \(D_i\)
is an ordinary integer nonzero modulo \(Q_0\). In addition,
for \(h^{1/4}\le i\le h\),
\[
     |D_i|\le (P_i+P'_i)/2\le\exp((d+o(1))i),\quad
        d=r_*\log3<\log M.                                     \tag{2}
\]
At these indices both \(P_i\) and \(P'_i\) have log size
\((d+o(1))i\), uniformly.

We detail the Diophantine step. As in
[FOURIER_GAP](../kepler/FOURIER_GAP.md) use the rational
p-adic Subspace Theorem in
[Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2),
with places infinity, two and three. At fixed dimension
at least two, independent systems at each of these places
and product of form values below a fixed negative power
of the maximum coordinate height put the nonzero integer
vectors in finitely many proper rational subspaces.

Suppose examples exist along \(h\to\infty\). Fix an integer
\(R>1\) with \((1-1/R)\log M>d\).
Among the disjoint intervals
\([j,k)=[R^s,R^{s+1})\) in \([\sqrt h,h]\), one has only
boundedly many nonzero letters of either path, since there
are \(\gg_R\log h\) intervals. Expand (1) there:
\[
 D_k=M^{k-j}D_j+
         \sum_{j\le i<k} M^{k-1-i}(a_iP_i-a'_iP'_i).
\]
On a subsequence the number of individual summands is fixed
and their indices divided by k have limits. Group by these
limits, including the first term at \(1/R\). Its group
is \(Y_0=M^{k-l}D_l\) with \(l=j+o(k)\), by moving j
past the last grouped increment. It is nonzero. Discard
zero groups and pass to a subsequence fixing the survivors.

Each other surviving group \(Y_v\) at ratio \(\theta>1/R\)
is an integer divisible by
\[
              M^{(1-\theta)k+o(k)}3^{r_*\theta k+o(k)}
\]
with integral exponents, by taking the minimum exponents
separately. Its absolute value is at most that quantity
times \(e^{o(k)}\) by (2) and the bounded number of terms.
Consequently the product of its absolute values at the
three places is at most \(e^{o(k)}\). Its real log magnitude
divided by k tends to \((1-\theta)\log M+d\theta\).
In particular its 2-order divided by k tends to
\((1-\theta)L\), since after removing the two minimum
prime powers the remaining integer has log size \(o(k)\).
The 2-order of \(Y_0\) divided by k has lower limit
at least \((1-1/R)L\).
If only \(Y_0\) survives, its real magnitude is at least
\(M^{k-l}\), contradicting (2).
Otherwise use the sum in place of its real coordinate form,
and all other coordinate forms unchanged. The product is
at most
\[
         |D_k| M^{-(k-l)}e^{o(k)}
               \le\exp\big((d-(1-1/R)\log M+o(1))k\big).
\]
The coordinate height is at most exponential in k. Thus
a fixed nontrivial rational dependence holds along a
subsequence. The last participating
group has uniquely smallest 2-order even after multiplication
by the fixed coefficients, so cannot cancel.
This contradiction proves the prediction assertion.

## 2. Marking intervals in jump order

Consider a sequence of probability laws as in GAPS with
\[
       \log(n+1)=o(B),\qquad K=O(B),\qquad
       D(\mathcal L(\text{clocks})\Vert p^n)=o(B).              \tag{3}
\]
We will pass to subsequences. Number the J jumps in order.
An item consists of a jump and the h zero steps following it,
including the possibly unfinished last gap. With expected
counts normalized by B, the distribution of h has bounded
mean \(\log(1+h)\) by GAPS (3). Pass to a weak limit. There
are integer thresholds \(A=A_n\to\infty\) so slowly that
\[
 \lim_{m\to\infty}\limsup_n \frac1B
       \mathbb E\sum_{m<h<A}\log(1+h)=0.                        \tag{4}
\]
Indeed the limiting distribution has finite log moment by
truncation. Use diagonal convergence for each bounded range.
We may take \(A\le n\).

Choose \(C=C_n\to\infty\) still more slowly. In particular
take \(C\le\log A\) and require §1 with constant \(2C\)
and its stated length range to apply for every \(h\ge A\).
For every item j with \(h_j\ge A\) mark the interval of
\(b_j=\lceil C\log(1+h_j)\rceil\) items ending at j, truncating
at the beginning. Mark their union. Call all other items
retained. All retained gaps satisfy (4) for their entire
upper tail because they are less than A.

Here is a partition of the marked items into consecutive
pieces. Start at the leftmost uncovered marked item u.
Of the original intervals containing u take the largest
**untruncated** length D. Select the rightmost endpoint j
among them whose length is at least \(D/2\). Take the
piece \([u,j]\) and repeat. For any item i in this piece,
\(h_i\le (1+h_j)^2 e^{O(1/C)}\). Indeed a length
\(b_i>D\) would also cover u. Hence a piece has at most
\(2C\log h_j\) jumps for large A, ends with \(h_j\)
zero labels, and has physical length at most \(h_j^4\).

Let \(D_l,m_l\) be the successive maxima D and selected
piece lengths in items. Then
\[
                     \sum_l D_l\ll J+C\log(n+1).                \tag{5}
\]
Consider the interval giving the next maximum. Its endpoint
cannot be beyond the end of the next piece by the rightmost
rule there. If it covers the previous u, its length is below
\(D_l/2\) by the rightmost rule at u. Otherwise, if the
pieces touch, its length is at most \(m_l+m_{l+1}\).
When the pieces do not touch, every candidate containing
the new u starts at that u, so \(D_{l+1}\le m_{l+1}\).
Thus \(D_{l+1}\le D_l/2+m_l+m_{l+1}\), and (5) follows.
In particular
\[
       \sum_{\rm pieces}\log(1+h_j)\ll J/C+\log(n+1).            \tag{6}
\]
The index j here denotes the last item of each piece.

## 3. What it costs to give the partition

Let Z give the physical positions of all marked pieces and
the \(h_j\) at their ends. Then
\[
                              H(Z)=o(B).                         \tag{7}
\]
For each piece encode its length and \(h_j\) at cost
\(O(\log(1+h_j))\) by the fourth-power bound. For a retained
interval of m items between pieces encode its physical
length at cost \(O(1+\log A+\log(1+m))\), since the length
is at most \(m A\). The first and last intervals may be
encoded separately in \(O(\log(n+1))\). Self-delimiting
integer codes with these bounds follow by giving the bit
length in unary, then the bits, with flags for terminations
and interval types. If N denotes the number of pieces, (6)
gives \(\mathbb E N\log A=O(B/C+\log(n+1))=o(B)\).
The expected sum of the \(\log(1+m)\)'s is \(o(B)\) by
concavity, or by bounding each by
\(\epsilon m+O_\epsilon(1)\). Expected code length proves
(7), with fixed conversion to nats.

Conditioning on Z costs \(o(B)\) also for the clocks:
\[
   \mathbb E_Z D(\mathcal L(\text{clocks}\mid Z)\Vert p^n)=o(B) \tag{8}
\]
by (3) and mutual information. A marked piece with last
gap h has a clock failure probability at most
\(O(e^{-c h^{1/8}})\) under product clocks when Z is fixed
as a list of intervals. We claim the expected sum of
\(C\log^2(1+h)\) over failed pieces is \(o(B)\).
Indeed for product clocks on these disjoint, specified
intervals the exponential moment of that sum is bounded by
\(2^N\) for large A, since \(C\le\log A\). Apply the
exponential variational bound, then (8).

Append to Z the failure flags and, on failed pieces only,
the actual list of jump positions and labels. Call the
result W. It still has entropy \(o(B)\), since there are
at most \(2C\log h\) positions to give in a piece of length
at most \(h^4\). When W is supplied before all the symbols,
the label at every marked step is determined by the two
pasts and the current clock, by §1 on nonfailed pieces.
The initial phase of each piece is known from the past
because the whole path begins at zero. Thus the chain rule
for the joint sequence, ordered clock then label, gives
\[
 H(\text{labels}\mid\text{clocks})\le o(B)
   +\sum_{i<n}\mathbb E
      \left[ 1_{\{i\ {\rm retained}\}} H_i^W
                                  -D(p_i^W\Vert p)\right].       \tag{9}
\]
Here \(H_i^W,p_i^W\) are the same conditional quantities as
in GAPS, now including W in the past. To see this, bound
joint entropy by \(H(W)\) plus joint entropy given W,
and subtract the entropy of the clock string, which is
the expected negative product log likelihood less \(o(B)\)
by (3). In particular the entire causal clock divergence
with W known is at most \(K+H(W)=O(B)\) by the chain rule
for mutual information. The entropy estimate (12) in GAPS
holds also with \(H_i^W\), by concavity since \(D_i\) is
known from the past.

## 4. Testing the clocks on retained segments

For any fixed integer k, subdivide each consecutive retained
portion into blocks of k items beginning on the left, with
a possible shorter last block. Give the physical lengths
of all these blocks in addition to W, with a flag for
shorter blocks. Call the list \(W_k\). Then
\[
               \lim_{k\to\infty}\limsup_n H(W_k)/B=0.           \tag{10}
\]
In fact the number of blocks is at most \(J/k+N+1\).
For a block of items its physical length is at most k times
the maximum of the individual lengths. For fixed T, the
logarithm of the latter maximum is at most
\(\log(1+T)+\sum_{h_i>T}\log(1+h_i)\) in the block.
Use (4), first sending k to infinity, then T.
Thus the left side of (8) with \(W_k\) in place of Z,
divided by B, tends to zero in the same iterated sense.

Fix a finite clock word, a tolerance \(\epsilon>0\), and a
constant \(D_0\). In blocks of physical length from k
through \(D_0 k\), the **expected number of items in blocks**
with empirical frequency of that word off by more than
\(\epsilon\) from its iid probability, divided by B, tends
to zero in the iterated limit. Count only occurrences
entirely inside a block, normalizing by physical length.
For fixed \(W_k\) under product clocks each block fails
with probability \(O(e^{-c k})\) by using disjoint residue
classes of starting positions modulo word length and the
binomial tail estimate. The blocks are disjoint. The
exponential moment of \(c k/2\) times the number of failing
blocks is therefore at most two to the total number of
blocks for large k. The relative entropy estimate after
(10) proves the claim.

The same conclusion holds for the length-k block beginning
at **each** retained item whose next k items including
itself are retained. Indeed use each of the k offsets for
the subdivisions, allowing a shorter first block as well.
The bounds just proved are uniform in the offset. Summing
the number of failing full blocks over these offsets uses
the factor k already allowed in counting items. This test
does not presume that the retained portions were specified
independently of the clocks.
