# Packing large constant runs across many powers of three

**Proposed written theorem.** Let \(d\) be any odd positive
integer. In the array of powers \(n_t=3^t d\), with
\(0\le t<H\), consider the first K binary columns,
\(0\le j<K\), starting at the units bit. As in
[DENSE](DENSE.md), \(E_j\) is the indicator that bits
\(j-1,j\) differ, using zero padding at both ends of the row.
A *run in the window* is a maximal nonempty subinterval of
the K columns on which \(E_j=0\). Its length is counted only
within the window.

For every fixed \(B\ge1\) and \(0<\epsilon<1\), for all
sufficiently large K, whenever \(1\le H\le BK\),
\[
  \boxed{\displaystyle
      \#\{(t,j):j\text{ belongs to a run in the window
                  of length at least }\epsilon K\}
                        \le 512 K^2 .}                            \tag{1}
\]
The threshold may depend on B and \(\epsilon\), but the
constant **512 is absolute**, and everything is uniform in d.
In particular the time span can be an arbitrarily large fixed
multiple of the width while the upper bound stays the same.

The proof uses the rational Subspace Theorem in
[DENSE (5)](DENSE.md), as in
[Evertse and Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Here we keep track of small residues at **different times**.
They have distinguished powers of 3 from their times of origin.
One basis of the vector space of residue sequences will pay
for the area on *all* the length scales in (1). This packing
bound is used in [BRANCHING](BRANCHING.md) to obtain estimates
for individual rows, despite the lack of an effective threshold.

## 1. Labels for runs at their first appearance

We use the run chains in [DENSE §2](DENSE.md), including
the runs clipped at the right edge. Here are all the
properties needed. For an interior run \([u,v)\), with a change
at \(v\le K\), write
\[
       n_t=k2^v+s,\qquad k>0\text{ odd},\qquad
           -2^{u-1}\le s<2^{u-1},\quad s\ne0.                    \tag{2}
\]
Here and below \(u=u(s)\) is given by DENSE (7). It is one
plus the binary length of s for positive s, and one plus the
binary length of \(-s-1\) for negative s, taking the length
of zero to be zero. The description follows from the
constant bits from \(u-1\) through \(v-1\). If the final run
\([u,K)\) also has \(E_K=0\), use \(v=K+1\) in (2), now
permitting k even or zero. This uses the constant bits
through K. These conventions include a run continuing through
the entire upper padding.

An initial run of length \(l=\min(v,K)-u\) continues at the
same v for as long as \(u(3^a s)<\min(v,K)\), with k and s
multiplied by \(3^a\) after a steps. The lower endpoint moves
one or two places per step by DENSE (8). In the clipped case
the condition \(u(3^a s)<K\) again gives \(E_K=0\).
At any \(t\ge1\) the run has a predecessor of this kind
exactly when \(3\mid k\). Indeed divisibility then holds for
s too, and dividing both by 3 gives the preceding run by
the same description. This also holds when \(k=0\).
A chain means all the consecutive continuations from a run
with no predecessor, or from one present at time zero.
Run chains are disjoint as sets of cells.

A chain starting with length l accounts for at most \(l^2\)
cells over its whole lifetime, since the length drops by at
least one per step. It accounts for at least \(l^2/4\)
cells in the extended array \(0\le t<H+K\) if it starts
before H, since the length drops by at most two. The chains
beginning at zero cost at most \(K^2\) in total since their
initial lengths sum to at most K.

Consider only the remaining chains with initial lengths
\(l_i\ge\epsilon K\), starting at \(1\le t_i<H\).
There are at most \(4(B+1)/\epsilon^2\) of them.
Write \(v_i,k_i,s_i\) for (2) at those starting times.
We have
\[
  3\nmid k_i,\quad 3\nmid s_i,\qquad
       0<|s_i|\le2^{v_i-l_i-1}.
\]
Put
\[
                 Z_i=3^{H-t_i}s_i .
\]
The following data will be used at the real, 2-adic and
3-adic places, respectively.
\[
 \begin{split}
      |Z_i|&\le 2^{v_i-l_i-1}3^{H-t_i},\\
      Z_i&\equiv 3^H d\pmod{2^{v_i}},\\
      \nu_3(Z_i)&=H-t_i .                                      \tag{3}
 \end{split}
\]
These integers are distinct. At different dates this follows
from their 3-adic valuations. At the same date the centers
\(k_i2^{v_i}\) are different since the smaller v has odd k.
Here the convention at the clipped edge is harmless.

## 2. The length budget for an independent sublist

Suppose for a contradiction that (1) fails along a sequence
with fixed B and \(\epsilon\), and \(K\to\infty\). Pass to
a subsequence with a fixed finite list of labels i, ordered
by decreasing \(l_i\), and fix the weak ordering of the
\(v_i\) as well. By diagonal selection over rational coefficient
vectors, assume every fixed rational linear relation on the
\(Z_i\) either holds eventually or fails eventually.
This uses only that each truth value is binary. Regard the
\(Z_i\) as vectors in the rational vector space of sequences
modulo eventual equality. Then for any independent sublist I,
\[
                            \sum_{i\in I} l_i\le K+o(K).         \tag{4}
\]

Indeed the cases of zero or one label are immediate. For at
least two, let b be a label in I with maximal \(v_b\).
At infinity and 3 take the coordinate forms, and at 2 take
\(Z_b\) and \(Z_i-Z_b\) for \(i\in I\setminus\{b\}\).
They are independent forms at each place. Their product of
absolute values as in DENSE (5) is at most
\[
             \prod_{i\in I} 2^{v_i-l_i-1}
                \prod_{i\in I\setminus\{b\}} 2^{-v_i}
                         \le 2^{K-\sum_{i\in I}l_i}.
\]
The maximum ordinary norm of this vector is at most
\(2^K3^{H}\le2^{(1+2B)K}\). If (4) failed by a fixed
positive fraction along a further subsequence, the Subspace
Theorem would give a fixed nonzero rational linear relation
infinitely often. By the diagonal selection this relation
would hold eventually, contradicting independence.

## 3. Many independent labels at a given length scale

Take \(L=2^{-j}K\) for a fixed nonnegative integer j, and
consider all labels with \(l_i\ge L\). Fix their set along
a further subsequence. Write \(N_j\) for their number,
\(r_j\) for their rank in the vector space above. We claim
\[
                        N_j\le32(K/L)r_j.                       \tag{5}
\]

Use a periodic set of integer times of period \(4K\),
taking a consecutive band of \(q=\lfloor L/4\rfloor\)
times in each period. Some translate captures at least
\(qN_j/(4K)\ge L N_j/(32K)\) of these labels, by averaging.
Pass to a subsequence with a fixed subset so captured.
Every such subset is independent. It is enough to rule out
a fixed integral relation on it that holds along this
subsequence.

Within one time band, order the labels by \(v_i\).
For \(v_i\le v_a\), \(i\ne a\), (3) and distinctness give
\[
   |Z_i-Z_a|\ge 2^{v_i}3^{H-\max(t_i,t_a)},\qquad
   |Z_a|/|Z_i|\ge 2^{L}3^{-q}-1\ge 2^{L/2}-1 .
\]
Consequently any nonempty fixed combination with nonzero
integer coefficients from just one band is nonzero for
large K. Its last summand dominates in absolute value.
This is uniform over the finitely many sublists of a
proposed relation.

Across different bands, consider the latest band having a
nonzero coefficient. If p is the earliest participating date
in that band, all terms of the earlier bands are divisible
by \(3^{H-p+2K}\). The absolute value of the sum in the
latest band is at most \(C 2^K3^{H-p}\), with C depending
only on the proposed coefficients. This is strictly less
than that modulus, so the latest sum would vanish, contrary
to the preceding paragraph. Thus (5) holds.

## 4. One basis for all the scales

Take \(0\le j\le J\), where \(2^{-J}\le\epsilon\),
and perform the finite subsequence selections of §3.
The ranks are unchanged under these selections by the
eventual truth or falsity of every relation in §2.
Scan the labels in decreasing length, retaining a label
whenever it increases the span. The resulting basis I
contains exactly \(r_j\) labels of length at least
\(L_j=2^{-j}K\), simultaneously for every j.
We obtain
\[
 \begin{aligned}
     \sum_i l_i^2
       &\le 4\sum_{j=0}^J L_j^2 N_j
        \le 128 K\sum_{j=0}^J L_j r_j \\
       &\le 256 K\sum_{i\in I} l_i
        \le 256 K^2+o(K^2).
 \end{aligned}
\]
The third inequality sums the geometric progression of
thresholds below each retained length. Adding \(K^2\)
for chains at time zero still contradicts the assumed
failure of (1). Only chains starting with at least the
specified length can contribute, since their lengths
strictly decrease.

No effective dependence of the threshold on B and
\(\epsilon\) is needed here. The bound does not require that
the initial multiplier have a small binary length.

### Verification boundary

[Macro.lean](Macro.lean) checks the finite arithmetic in
§§1–3 for arbitrary labels satisfying the center equation,
time bounds, indivisibility and size bound. In its notation
\(\texttt{Launch.close_excludes}\) rules out a relation
within a band when the coefficient norm plus two, times
the relative power of three, fits under the appropriate
power of two. The lemma \(\texttt{Launch.far_excludes}\)
checks that no earlier band can cancel that sum under the
displayed modulus gap. The Subspace Theorem, subsequence
argument and packing estimates are written proofs.
[check_macro.py](check_macro.py) tests the run chains,
clipped labels and separation on finite arrays.
