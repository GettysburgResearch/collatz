# Reading a word from a long ternary residue and scattered binary intervals

**Proposed written theorem.** Fix a real \(0<\theta<1/\gamma\) where
\(\gamma=\log_2 3\), and put \(\mu=1-\gamma\theta\).
A binary word b of length N has cumulative counts \(q_i=\sum_{j<i}b_j\),
\(r=q_N\). In chronological order write
\[
 C_i=\sum_{j<i}b_j2^j3^{q_i-q_{j+1}},\qquad C=C_N.
\]
The corresponding shortcut map on a legal start x satisfies
\(2^i T^ix=3^{q_i}x+C_i\). A length-N parity word determines one
starting residue modulo \(2^N\), namely \(-3^{-r}C\).
Call words typical if
\[
                  \max_{i\le N}|q_i-\theta i|=o(N).                 \tag{1}
\]
Here and below this means one specified sublinear error bound, uniform
on the family. Let \(h\ge r\) with \(1-\gamma h/N\to\delta\) for
\(0<\delta<\mu\). The observed data are
\[
                         r,\quad C\bmod 3^h.
\]

**Claim.** For every \(\epsilon>0\), there is a fixed finite list of
masks of dates, each a union of a bounded number of intervals, such that

* every date is included in a fraction \(\le\delta+\epsilon\) of the masks,
* on every mask separately, revealing its bits and the counts \(q_i\)
  at the starts of its intervals, in addition to the observed data,
  identifies the entire typical word for all sufficiently large N.

No bound on the starting integer is imposed. The thresholds can be
ineffective. In particular for **any** distribution supported on these
words, with \(B=(r,C\bmod3^h)\), one has in bits
\[
 H(b\mid B)\le(\delta+\epsilon)\sum_{i<N}H(b_i\mid B)
                                   +O_\epsilon(\log(2+N)).           \tag{2}
\]
The implicit constant can also depend on the fixed parameters.
For a mask, just add the entropy cost of the counts to the sum of
the individual conditional entropies and then average over masks.

The argument generalizes the separation of one short binary record
on an odd progression. Here the records must identify a **difference**
that can be much smaller than its allowed range. We keep possible
linear dependencies among the records. The input is the rational
[p-adic Subspace Theorem, Evertse Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
with places infinity, 2 and 3.

## 1. Making the masks

Choose \(\delta<d<\min(\delta+\epsilon,\mu)\).
Use a rational d. Subdivide the unit time interval into m equal
intervals. Divide each into the same number k of equal parts with
kd an integer. One mask takes the first kd consecutive parts in
each interval, and the k masks shift this pattern cyclically inside
each interval. Subdivide at all original parts if convenient. Round
endpoints down after multiplying by N, with half-open intervals.
Each date belongs to exactly kd masks. On the unit scale, the total
length of selected parts completed before any t is at least
\(dt-2/m\). Choose \(2/m<d-\delta\). In particular at every
\(0\le t\le1\) the completed length is strictly greater than
\[
                              \delta-\mu(1-t).                     \tag{3}
\]
Indeed \(dt-(\delta-\mu(1-t))\ge d-\delta\).
Only the endpoints on the unit scale matter in this inequality.

## 2. A collision produces a simultaneous approximation

Suppose two different words agree on one mask and all the given
data. Argue along a sequence \(N\to\infty\) and fix the mask.
The integer
\[
                       z=(C-C')/3^h
\]
is nonzero. Otherwise the starting residues agree and hence so do
the words. By (1), for all i,
\[
               0\le C_i\le 2^{i+o(N)},\qquad
               0\le C_i'\le 2^{i+o(N)}.                            \tag{4}
\]
Indeed each summand has binary logarithm at most
\(j+\gamma\theta(i-j)+o(N)\le i+o(N)\). Consequently, on a subsequence,
\(\log_2 |z|/N\to\beta\in[0,\delta]\).

For a selected interval \([u,v)\) on the unit scale put
\(i=\lfloor uN\rfloor,\ j=\lfloor vN\rfloor\).
The matching counts and bits imply
\[
              3^h z\equiv3^{r-q_i}(C_i-C_i')\pmod {2^j}.
\]
With \(a=h-r+q_i\) write
\[
         X_{[u,v)}=2^j3^{-a}m,\quad m\in\mathbb Z,\qquad
         z-X_{[u,v)}=3^{-a}(C_i-C_i').
\]
This uses divisibility by \(2^j\) after removing an odd factor.
We have
\[
 \begin{split}
       \gamma a/N&=\mu-\delta+(1-\mu)u+o(1)=:A(u)+o(1),\\
       |z-X_{[u,v)}|&\le2^{(u-A(u)+o(1))N},
       \qquad u-A(u)=\delta-\mu(1-u).                              \tag{5}
 \end{split}
\]
These rationals are S-integers, of heights at most exponential in N.
In particular any interval with \(u-A(u)<\beta\) has nonzero X.

## 3. The rank inequality

Retain the intervals with \(u-A(u)<\beta\). We show that
\[
                      \sum_{\rm retained}(v-u)\le\beta.             \tag{6}
\]
This is where the dependence issue enters. Put the coordinate z
first, followed by the retained X's in increasing time. Pass to a
subsequence of minimal rational rank on which **fixed** linear
relations hold. Explicitly, restrict first to an infinite sequence
on which the vector lies in a rational subspace of least possible
dimension. In that space there can be no further fixed nontrivial
linear relation along an infinite subsequence. Use coordinate
functionals restricted to this space.

Take a greedy basis A in increasing order, starting with z, and a
greedy basis D in decreasing order, possibly omitting z. Write
\(u_z=v_z=A_z=0\) for endpoint weights at the z-coordinate.
At 3 use the A forms, at 2 the D forms. At infinity use A but
replace each noninitial X in that basis by \(z-X\). All these
bases are fixed. The product of local absolute values is at most
\[
                 2^{(\beta+\sum_{i\in A}u_i-\sum_{i\in D}v_i+o(1))N}.
                                                                    \tag{7}
\]
Indeed the cost \(+A(u)\) at 3 cancels the saving at infinity in (5).
The integral z has finite-place norms at most one. If the displayed
exponent were strictly negative, the Subspace Theorem would contradict
minimality. To apply it use the A coordinates of the vector, clear
powers of three, and pass to a primitive integer vector. The first
scaling preserves the product, and the second cannot increase it.
Heights are still at most exponential. The dimension-one case follows
from the product formula directly, up to the fixed nonzero coefficients
of the forms.

For almost every \(t\in(0,1)\), the integrand for
\(\sum_{i\in D}v_i-\sum_{i\in A}u_i\) equals
\[
 \operatorname{rank}\{i:v_i>t\}
       +\operatorname{rank}\{i:u_i\le t\}
       -\operatorname{rank}\{\text{all}\}.
\]
This follows from the two greedy orders by integrating indicators.
The two sets cover every coordinate. Their spans intersect in at
least the line of the nonzero functional X whenever t lies inside
its interval. Thus the integrand is nonnegative everywhere off the
endpoints and at least one on the union of the retained intervals.
This proves (6).

Finally take \(t=1-(\delta-\beta)/\mu\), a positive number at most one.
The retained intervals include all those completed by t. By (3)
their total length is strictly greater than \(\beta\), contradicting
(6). This proves the claim. The strict inequality \(\delta<\mu\)
is important, in particular for differences z of subexponential size.

