# Coding a short interval of ranks by a second difference

**Proposed written theorem.** Consider a primitive cycle of p distinct
positive odd states with minimum s and all odd states below \(4s\).
Put \(\gamma=\log_2 3\) and
\[
 V=\frac{1.54(2-\gamma)+(3/4)\gamma(2\gamma-3)}{\gamma}
     =0.53070739\ldots .
\]
We propose
\[
 \boxed{p\le s^{(1+V)/(3+V)+o(1)}\le s^{0.43355}
                    \quad\text{for sufficiently large }s.}       \tag{1}
\]
The proof uses [the folded rank order and strict convexity](../orbit/ORDER.md),
including its two-logarithm input. The exponent improves the
[short Sidon interval](LOCAL_SIDON.md) bound without assuming that
all pair differences of the full order are distinct.

**Comparison with earlier work.** [Counting repeated differences](../descent/DIRECTIONS.md)
already proposes a stronger exponent below 0.397 under a weaker spread
hypothesis using the p-adic Subspace Theorem. The purpose of the present
argument is to obtain a bound below one half by ordered ranks without
that theorem. Its external arithmetic input is the two-logarithm estimate
in [Order](../orbit/ORDER.md).

The new idea is to encode one rank using two auxiliary ranks.
The linear part of their three labels can be canceled at the
**end** of a time interval. On decoding backwards we learn a
residue of their three tags at each step. We must still account
for the ambiguity in this residue. After all the tag differences
have been recovered, just one positive label difference of known
rank length identifies its starting rank by strict convexity.

## 1. Cost of the final integer

Use the notation of Order. On \(0\le i<p\) let \(Y_i\) be the
folded labels in increasing order and \(c_i\in\{1,2\}\) the tags.
Write \(D_i=Y_{i+1}-Y_i\), \(\sigma i=(i+e)\bmod p\), where
\(e=A-p\) and \(A/p=\gamma+O(1/s)>\gamma\).
For sufficiently large s,
\[
 D_0< D_1<\cdots<D_p=2D_0,\quad D_0\le2s/p,\quad
 \sum_{i=0}^{p-1}(D_{i+1}-D_i)=D_0.
\]
In particular \(p^2\ll s\). Also \(\log s\ll\log p\) by the
two-logarithm bound in Order. All logarithms in this proof use
base two unless a different base is displayed.

Choose \(J\to\infty\) slowly enough that \(M=9^J\le\log p\),
and set
\[
             N=\lceil\log_3(32sM/p)\rceil .
\]
Partition the ranks into consecutive full blocks of M ranks,
discarding the last incomplete block. Discard blocks cut in two
by the rank wrap at any of the first N rotations, at most N
blocks. On each remaining block the ranks stay in order with
unchanged differences and common schedule \(b_t\in\{1,2\}\),
\[
 2^{b_t}Y_{\sigma^{t+1}i}=3Y_{\sigma^t i}+c_{\sigma^t i}
                        \qquad(0\le t<N).
\]
There are at most \(N+1\) schedules by the floor formula in
[Local Sidon](LOCAL_SIDON.md). At date N we may also discard
blocks where the gap variation between the first and last
rank exceeds \(M(\log p)s/p^2\). Their final intervals are
disjoint, so this costs at most \(2p/(M\log p)\) blocks.
The retained ranks number \((1-o(1))p\).

Choose a retained block uniformly and three distinct ranks i,j,k
in it by the rule in §3 below. For some \(0\le l<J\) we have
\[
         u=(j-i)/9^l\equiv1\bmod9,\qquad
         v=(k-i)/9^l\equiv2\bmod9
\]
with integral signed u,v. Denote the triple of labels at time t
by \(Y(t)\), in the order i,j,k, and similarly for c. Put
\[
   B=(v-u,-v,u),\qquad C_t=B\cdot Y(t),\qquad H_t=B\cdot c(t).
\]
Then
\[
             2^{b_t} C_{t+1}=3 C_t+H_t.                           \tag{2}
\]
Since B annihilates both a constant and the vector of ranks, from
each final label subtract the affine function with slope the first
gap of the final block and matching the first label. The remaining
absolute values are at most M times the gap variation on the block.
It follows that
\[
                 |C_N|\ll M^3(\log p)s/p^2 .
\]
Thus the schedule, u, v, l and \(C_N\) have total entropy
at most \(\log(s/p^2)+o(\log p)\). The block index is **not**
part of this information.

## 2. Backwards decoding by letters

As in [Prefix spread](../descent/PREFIX_SPREAD.md), pair a day with
\(b_t=1\) with its next day if present. These pairs are disjoint.
After subtracting one from each tag the paired alphabet is
\(00,01,11\), as the actual odd gap must be positive.
Code a pair by three times its first digit plus twice its second,
giving \(0,2,5\). A remaining single day uses digits \(0,1\).
There are
\[
     n_3=(2-\gamma)N+O(1),\qquad n_2=(2\gamma-3)N+O(1)
\]
paired and single letters respectively. The counts follow since the
total winding differs from \(N\gamma\) by \(O(1+N/s)\).

For the three ranks suppose the digits in the current letter are
x,y,z. We need its shape \((x-y,z-y)\). At a paired letter each
nonzero difference identifies the two ordered digits, so these two
differences determine the separate tag differences at **both** dates,
including the zero case. On decoding from the right, (2) determines
\[
    x-2y+z\bmod3\quad\text{on a single day},\qquad
    x-2y+z\bmod9\quad\text{on a pair}.
\]
Indeed \(B\equiv(1,-2,1)\bmod9\). In the paired case,
\(2^{1+b_{t+1}} C_{t+2}=9 C_t+3H_t+2H_{t+1}\).
Once the shape is supplied we know the actual H values because B
sums to zero, and can continue (2) backwards.

For each possible residue in increasing order from zero, the
numbers of different shapes are respectively
\[
             (1,3,3),\qquad(1,5,2,3,3,3,3,4,1).
\]
[TripleCodes.lean](TripleCodes.lean) verifies these lists by
enumeration, the paired congruence, and the numerical inequalities
below. In the entropy chain rule the conditional entropy of the
current shape given the initial data and later shapes is at most
the expected log of the corresponding list entry. The actual
digit distribution can be arbitrary at this step.

To finish decoding, consider two realizations with identical
supplied data and shapes. The initial label differences between
ranks i and j agree modulo \(2^{\sum b_t}\) by iterating the
pair equation and using coprimality with three. Their absolute
values are each at most \(4sM/p\) and the modulus is at least
\(3^N/2\), so the two differences agree as integers. The rank
difference \(9^l u\) is known and nonzero. At fixed positive
length the sum of that many consecutive gaps is strictly increasing
in the starting rank. Reverse the pair if necessary. Thus i is
determined. See also [LocalSidon.advances](LocalSidon.lean).

## 3. Three ranks that sample letters nearly independently

The following argument only concerns single-letter marginals.
In particular we do not require independence between dates, an
assumption that would be problematic in a deterministic cycle.

Within the chosen block identify ranks by their offsets from
0 through \(M-1\). Choose l uniformly from \(0,\ldots,J-1\),
then choose the common l low base-nine digits uniformly, and a
further digit a uniformly from 0 through 8. Prescribe digit l
of i,j,k to be \(a,a+1,a+2\) modulo nine. Fill all higher digits
independently and uniformly for each rank. Then i is uniform in
the block and u,v have the required residues. In particular
\(H(i)=\log p+o(1)\), where H here denotes entropy.

For any one letter in this block let \(P_l\) be the frequency
vector of its digit given the low l base-nine digits of a uniform
offset. Orthogonality of the successive differences gives
\[
       \sum_{l=0}^{J-1}\mathbb E\|P_{l+1}-P_l\|_2^2\le1 .
\]
Indeed each successive conditional mean equals the previous
vector, so this follows by subtracting the expected squared norms.
Conditional on the common low digits, l and a, our three digits
are independent with the three corresponding child distributions.
Each child index is marginally uniform. Thus after averaging,
replacement by three independent draws with the **same** law
\(P_l\) costs \(O(J^{-1/2})\) in the expectation of any bounded
letter cost of size at most three. Use the sum of the three
one-coordinate total variation distances and Cauchy–Schwarz.
This estimate is uniform over all retained blocks and letter
positions.

## 4. The entropy estimate

For a single day the residue vanishes exactly when all three
digits agree. Under any common law for three independent samples
this has probability at least \(1/4\). The cost is therefore at
most \(3\gamma/4\) in expectation.

For a paired letter write the probabilities of \(0,2,5\)
as \(a,b,c\), and \(d=b+c\). Condition on the unordered triple.
The mean costs over its permutations satisfy the following bounds.

| Multiset | Mean cost in bits, at most |
|---|---:|
| All identical | 0 |
| 002 or 005 | 1.20 |
| 022 or 055 | 1.87 |
| 225 or 255 | \(\gamma\) |
| 025 | 2.22 |

These follow from the nine-entry list in §2. The rounded bounds
use \(\log 3\le1.59,\ \log 5\le2.33\). For 225 and 255 all
permutations have list entry 3. Using \(bc\le d^2/4\) and
\(3\gamma/4\le1.19\) gives a mean cost at most
\[
 \begin{aligned}
  &3.60a^2d+3(1.87)a(b^2+c^2)+6(2.22)abc+3\gamma bcd\\
  &\hspace{10mm}\le 3.60a^2d+6.135ad^2+1.19d^3\ \le\ 1.54.
 \end{aligned}
\]
The last cubic bound is checked with cleared denominators by
`TripleCodes.cubic`. All the empirical probabilities in §3
are rational.

By the chain rule and the reconstruction in §2,
\[
 \log p\le \log(s/p^2)+1.54 n_3+(3\gamma/4)n_2+o(\log p)
          =\log(s/p^2)+ V\log(s/p)+o(\log s).
\]
Indeed the \(O(N/\sqrt J)\) total sampling error is \(o(\log p)\).
Rearrange to obtain (1).

## Remaining arithmetic

Since \(0<A/p-\gamma\ll1/s\), this forces upper rational
approximations with error at most \(p^{-2.30658}\) for sufficiently
large s. The known input used in [Parity Rank](../descent/PARITY_RANK.md)
allows exponent three and therefore does not exclude them. The
argument also does not cover a cycle exceeding four times its
minimum, nor any trajectory escaping to infinity.
