# A deterministic Fourier gap for expanding rational slopes

**Proposed written theorem.** We use the rational p-adic Subspace
Theorem in the same form as
[FREQUENCIES §1](../proportional/FREQUENCIES.md), cited there
to [Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Onset is ineffective. Only fixed-dimensional instances are needed.

## Statement

For positive integers \(M=2^l>Q=3^r>1\) put
\[
   x_j=b M^{j-1}/Q^j\pmod 1,\qquad 1\le j\le n,
   \qquad b\in\mathbb Z,\quad Q\nmid b.
\]
Use \(\|x\|\) for distance to the nearest integer. If
\(0<c<1/(M+Q)\), then **uniformly in b**
\[
          \frac{\#\{j\le n:\|x_j\|>c\}}{\log n}
                              \longrightarrow\infty .           \tag{1}
\]
It follows that for every fixed \(A,\lambda>0\),
\[
 \sup_{Q\nmid b}\prod_{j=1}^n
       \exp\big(-\lambda\|b M^{j-1}/Q^j\|^2\big)
                                   \ll_{A,\lambda,M,Q}n^{-A}.
\]
Here the dependence on c can be removed by taking
\(c=1/(2(M+Q))\). The bound applies as well to the absolute
Fourier product of independent fair switches with these phases,
since \(|\cos(\pi x)|\le\exp(-2\|x\|^2)\).

We prove a version allowing variable lengths and counts. Take fixed
\(L\in\mathbb N,\delta>0\), integers \(1\le l_i\le L\),
\(0\le r_i\le L\), \(M_i=2^{l_i}, Q_i=3^{r_i}\), and write
\[
 A_j=\prod_{i<j}M_i,\quad B_j=\prod_{1\le i\le j}Q_i,
 \quad x_j=b A_j/B_j\pmod1,\quad Q_1\nmid b .
\]
Suppose \(\log A_k-\log B_k\ge\delta k\) for every integer
\(\sqrt n\le k\le n\). Then (1) holds uniformly for these choices
with any \(0<c<1/(2^L+3^L)\). More generally replace the latter
denominator by a common upper bound for \(M_i+Q_{i+1}\).
The constant-slope assertion follows by taking
\(\delta<\log(M/Q)\).

## Proof

Choose the centered representatives and set \(y_j=B_j x_j\).
They are nonzero ordinary integers since \(Q_1\nmid b\) and
all the \(A_j\) are units at 3. We have
\[
         y_{i+1}=M_i y_i + a_i B_i,\qquad
        a_i=Q_{i+1}x_{i+1}-M_i x_i\in\mathbb Z .
\]
The \(a_i\) range over a fixed finite set. If both adjacent
centered representatives have absolute value at most c then
\(a_i=0\).

Suppose (1) fails along a sequence \(n\to\infty\). There are
\(O(\log n)\) indices with \(a_i\ne0\). Fix an integer R so
large that \((L\log2)/R<\delta/4\). Among the disjoint
intervals \([j,k)=[R^s,R^{s+1})\) in \([\sqrt n,n]\), one
has a bounded number of such indices, since there are
\(\gg_R\log n\) intervals. In this interval
\[
   \log(A_k/A_j)-\log B_k>\delta k/2,\qquad
   y_k=(A_k/A_j)y_j+
         \sum_{t=j}^{k-1}a_t (A_k/A_{t+1})B_t .                   \tag{2}
\]

Pass to a subsequence with fixed number of nonzero terms in the
sum. List their indices in order, preceded by j, and pass again
so each consecutive distance stays bounded or tends to infinity.
Collect consecutive indices separated by bounded distances into
clusters. Absorb the cluster containing j into the initial term by
moving j just beyond its last nonzero index in (2), leaving j
unchanged if the cluster has no such index. This only moves j
by \(O(1)\), and the new \(y_j\) is still a nonzero integer.
We can use \(\delta k/3\) in (2) after this change.

For every other cluster, let t be its last index. The combined
term has the form \(d (A_k/A_{t+1}) B_t\) for a rational d
from a fixed finite set. Indeed all ratios within a cluster
involve only bounded powers of 2 and 3. Discard any zero clusters
and take another subsequence with fixed nonzero coefficients.
We now have
\[
    y_k=Y_0+Y_1+\cdots+Y_m,\qquad
    Y_0=(A_k/A_j)y_j,\qquad
    Y_i=d_i (A_k/A_{t_i+1})B_{t_i}\quad(i>0),
\]
with all coordinates nonzero integers, since each cluster is
an integer sum. The gaps in \(j,t_1,\ldots,t_m\) tend to
infinity. If \(m=0\), then
\(B_k\ge|y_k|\ge A_k/A_j\), impossible by (2).

Use at the real place the sum of coordinates and the individual
coordinates with index above zero. Use all coordinate forms at
both 2 and 3. These systems are linearly independent at each
place. The product of their absolute values is bounded by
\[
 |y_k|\,|Y_0|_2 |Y_0|_3
          \prod_{i=1}^m |Y_i|\, |Y_i|_2 |Y_i|_3
      \ll B_k (A_k/A_j)^{-1}<e^{-\delta k/3} .
\]
The implied constant in the penultimate comparison depends
only on the fixed coefficients, by the product formula for
powers of 2 and 3. Since the coordinate height is at most
\(\exp(O_L(k))\), the Subspace Theorem puts these vectors in
finitely many proper rational subspaces. Thus one fixed nonzero
rational linear form vanishes along an infinite subsequence.

This is impossible. For \(i>0\),
\(v_2(Y_i)=\sum_{u=t_i+1}^{k-1} l_u+O(1)\), while
\(v_2(Y_0)\ge\sum_{u=j}^{k-1}l_u\). In the putative relation
the last included coordinate has strictly least 2-adic
valuation, even after multiplying by the fixed coefficients,
because the gaps grow and \(l_u\ge1\). Its term cannot cancel.
This proves (1).
