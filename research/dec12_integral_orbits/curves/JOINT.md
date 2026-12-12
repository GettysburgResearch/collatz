# Joint recovery of word pieces at unrelated binary depths

**Proposed theorem using the Subspace Theorem at three places.**
In the word decomposition of [TRANSFERS](../independent/TRANSFERS.md),
one residue modulo \(2^m\) can carry **several** separate pieces.
The capacity condition involves their total information and the
gaps between their ternary exponents. There is no disjointness
requirement on the binary depths of the separate channels.
Even products with independent factors, where the contributions
are taken from unrelated paths, are allowed.

The overlap with
[PR 232, ERASURE_PROJECTIONS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_PROJECTIONS.md)
is substantial. That result treats erasures on a common segment of
nearly constant log height and already gives recovery for critical
words in that setting. Here the object is a map on a Cartesian
product. The observation can be just a residue of an ordinary sum of
the separate functions. No path on the whole interval, upper bound
on its starting location or critical slope is needed. The method
below gives explicit loss terms when the bit and trit budgets differ.

## 1. Finite inputs and the separation theorem

All logs are binary. Write \(\gamma=\log_2 3\).
Let L tend to infinity. Fix the number J of indices i. All
parameters below are \(O(L)\) unless otherwise specified. Take
nonnegative integers \(m,Q,n_i,h_i\) with
\[
            h_1< h_2<\cdots<h_J<h_{J+1}=Q.
\]
For each i take an arbitrary finite list of triples of integers
\((D_i,V_i,A_i)\) satisfying
\[
                    2^{n_i}A_i=3^{Q-h_i}V_i+D_i.                 \tag{1}
\]
For some \(d_i\ge0\) assume
\[
       \mathrm{diam}(V_i)\le2^{n_i+o(L)},\qquad
       \mathrm{diam}(D_i)\le2^{d_i}.
\]
The diameters refer to variation within the list. For a fixed
\(\epsilon>0\) assume
\[
    \boxed{\quad d_i\le\gamma(h_{i+1}-h_i)-\epsilon L,\qquad
                  \sum_i d_i\le m-\epsilon L .\quad}              \tag{2}
\]
Then for sufficiently large L the single observation
\[
                        \sum_i 3^{h_i} A_i \bmod 2^m              \tag{3}
\]
determines **all** the \(D_i\). The threshold is uniform for
the stated bounds and need not be effective. There is no claim
that \(V_i\) is determined unless it is a function of \(D_i\).

Here and below if some \(D_i\)'s agree for a pair being compared,
we can keep the differences in their V coordinates in the common
ternary term of the proof. We do not require constant multiplicity
of the \(D_i\)'s in their lists.

## 2. Proof

Suppose there are collisions changing at least one D. Write
\(\Delta\) for differences of the two inputs and pass to a
subsequence with fixed nonempty support I of \(\Delta D\).
Let \(N=\max_i n_i\) and set
\[
 T_i=2^{N-n_i}3^{h_i}\Delta D_i\quad(i\in I),\qquad
 X=3^Q\sum_{i=1}^J2^{N-n_i}\Delta V_i,\qquad
 Y=X+\sum_{i\in I}T_i .
\]
By (1) and (3), \(2^{N+m}\mid Y\). Moreover
\[
    |X|,|Y|\le 2^{N+o(L)}3^Q,\qquad
    |T_i|_\infty |T_i|_2 |T_i|_3 \le 2^{d_i}.                   \tag{4}
\]
The first bound uses \(2^{d_i}3^{h_i}\le3^Q\).
One feature of this normalization is that all the unrelated
binary depths enter through **one** maximum N.

We use the rational Subspace Theorem in the form stated in
[Evertse–Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
For a nonzero integer vector of fixed dimension at least two,
with coordinates bounded by \(2^{C L}\), suppose a fixed
system of independent linear forms at each of infinity, 2 and 3
has product of local absolute values at most \(2^{-\epsilon L/2}\).
These vectors lie in a finite union of proper rational subspaces.
Indeed passing to primitive vectors does not increase the product,
by the product formula for the common divisor. Dividing by the
local maximum norms to the power of the dimension then gives
(1.1) with a fixed positive saving in the height exponent.

First suppose \(X\ne0\) on the subsequence. Use variables
\(((T_i)_{i\in I},X)\). At infinity and 2 take the forms
\(((T_i)_{i\in I},Y)\). At 3 take the coordinates. Each system
is independent. Their product is at most
\[
  2^{\sum_{i\in I}d_i} |Y|_\infty |Y|_2 |X|_3
     \ \le\ 2^{\sum_i d_i-m+o(L)} .
\]
Thus along a subsequence there is a fixed nontrivial integer
relation. It must use at least one T since X is nonzero.

If instead \(X=0\), use only the variables \((T_i)_{i\in I}\).
Take coordinate forms at infinity and 3. At 2 replace one
coordinate \(T_j\) by \(Y=\sum_{i\in I} T_i\). This time
\[
  |T_j|_\infty |T_j|_3\le 2^{N-n_j+d_j},\qquad
  \text{product}\le2^{\sum_i d_i-m-n_j}.
\]
For dimension one this is already impossible by the integer
product formula. In larger dimension there is again a fixed
nontrivial relation on a subsequence. This separate argument
is necessary because the relation \(X=0\) by itself would not
lead to the next contradiction.

Take the **first** T with nonzero coefficient a in the fixed
relation, say \(T_i\). All later terms and X are divisible by
\(3^{h_{i+1}}\). Hence \(3^{h_{i+1}-h_i}\mid a\Delta D_i\),
which is impossible by (2) and fixed a. This proves the theorem.
[Joint.lean](Joint.lean) checks the integer clearing step and
the final exclusion of a fixed relation. The Subspace Theorem
and the application of its inequalities are written inputs.

## 3. Observation cost with no strict slack

Suppose instead the \(D_i\) have diameters at most
\(2^{d_i+o(L)}\), with arbitrary nonnegative \(d_i\).
The number of distinct D vectors over any one residue (3)
is at most
\[
 \boxed{\displaystyle
    2^{\max\{\sum_i d_i-m,\ \sum_i(d_i-\gamma(h_{i+1}-h_i))_+\}
                   +o(L)}.}                                      \tag{5}
\]
Indeed choose \(0\le u_i\le\min(d_i,\gamma(h_{i+1}-h_i))\)
with sum \(\min(m,\sum_i\min(d_i,\gamma(h_{i+1}-h_i)))\).
For each fixed small \(\rho>0\), group \(D_i\) into intervals
of length \(2^{\max(0,u_i-2\rho L)}\), half open with integer
points assigned uniquely. Fixing these bins costs at most
\(\sum_i(d_i-u_i)+2J\rho L+o(L)\) bits. Coordinates with
\(u_i\le2\rho L\) are determined, so only the others can
belong to the support I in §2. The proof there now applies:
the changed coordinates have the needed slack, while the
unchanged ones can still contribute to X with (4) valid.
If no coordinate can change the conclusion is immediate.
Send \(\rho\) to zero.

In particular when each \(d_i\le\gamma(h_{i+1}-h_i)\) and
\(\sum_i d_i\le m\), (3) loses at most \(o(L)\) bits of
Shannon entropy under **any** joint input law. This applies
conditionally if the parameters and lists are specified by
side information and all bounds are uniform.

## 4. Shortcut observations

In a physical parity word W of length l with q ones let
\(Q_j\) count earlier ones and put
\[
         D(W)=\sum_{j:W_j=1} 2^j 3^{q-Q_j-1}.
\]
At fixed l and q, D determines W by triangularity in binary.
For a piece starting at s in a full length L word of total
grade Q, let r be the number of ones through its end. Take
\[
       n=L-s,\quad h=Q-r,\quad
       V=[-3^{-r}D(W)]_{2^n},\quad A=(3^r V+D(W))/2^n .
\]
Use least nonnegative residues. In any given interval of
\(2^{L+o(L)}\) possible starting integers the terminal state
equals the sum (3) before reduction, over **all** pieces,
plus \(3^Q k\) for one of \(2^{o(L)}\) consecutive integers k.
This is [TRANSFERS (3)](../independent/TRANSFERS.md) and
[Transfers.lean](../independent/Transfers.lean).
Supply all piece grades and the words on any pieces already read.
The remaining contributions can be treated as independent lists,
without assuming that all their combinations arise in the given
interval. Order them by increasing h, thus in reverse time.
For now assume positive grade gaps. Zero gaps can be treated by
fixing the words of the intervening zero-grade pieces for free.

For each unread piece let \(g_i=h_{i+1}-h_i\), including any
known pieces between successive unread ones. One may take
\[
      d_i=\gamma q_i+\max_{0\le j\le l_i}(j-\gamma Q_{i,j}),       \tag{6}
\]
using one common upper bound on the maximum for all its allowed
words. Indeed each term in the numerator has log magnitude
at most this expression. The number of joint completions when
the low m terminal bits are specified is bounded by (5).
If the earliest unread piece has no ones, supply it first.
All remaining nonempty unknown pieces have positive grade
after supplying all zero-grade words.

For example, at critical slope the partial counts on each
unread piece satisfy
\(Q_{i,j}=j/\gamma+o(L)\) uniformly. Then \(d_i=l_i+o(L)\)
and \(\gamma g_i\ge l_i-o(L)\). The terminal bits recover
any such selection of pieces of total length at most m,
up to \(2^{o(L)}\) possibilities. Known pieces can have
arbitrary slopes. For subcritical flat pieces of slopes
\(u_i<1/\gamma\), the same \(d_i=l_i+o(L)\) works, and
the additional required grade in the preceding known gaps
is \((1/\gamma-u_i)l_i+o(L)\). For supercritical flat pieces
the relevant d is \(\gamma q_i+o(L)\). These tests can be
combined in one selection.

## 5. Sums of separate contributions

For each piece use any \(K=2^{o(L)}\) independent choices
of a word from its list, or more generally any joint law.
Sum their triples with fixed signed integer coefficients of
total absolute value \(2^{o(L)}\), separately for each piece.
The hypotheses of (5) persist with the same \(d_i\)'s.
Consequently at zero loss in the exponent a single residue of
the sum of the resulting contributions retains, up to \(o(L)\),
the **joint** entropy of all the separate signed D sums. This
does not require the affine contributions themselves to be
functions of the corresponding D sums.

In this last formulation one can use the same binary depth n
for every list, since (1) allows that choice. For instance
take J fixed independent copies of the same critical l-bit
word source at the same depth n, with a common grade q. Use
\(Q=Jq\), \(h_i=(i-1)q\) and \(m=Jl\). Then one output
modulo \(2^m\) preserves the entropy of all J numerator sums
up to \(o(L)\) where \(L=l\) and \(n=O(l)\). There is no
claim that one physical orbit supplies these independent
choices. Accounting for dependencies when applying the
bound to consecutive windows remains essential.
