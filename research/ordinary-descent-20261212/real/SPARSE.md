# Few rounding changes determine a final integer

**Proposed written lemma.** Let \(M>Q>1\) be relatively prime
integers and put \(\rho=M/Q\). For real u write
\[
   N_i(u)=\lfloor \rho^i u+1/2\rfloor,\qquad
   x_i(u)=\rho^i u-N_i(u),\qquad
   a_i=M N_i-Q N_{i+1}=Qx_{i+1}-Mx_i .
\]
Call \(a_i\ne0\) a jump. The real variable u may range over an
interval. These are ordinary rounding rules, with ties fixed
once and for all. The constants below can depend on M,Q.

1. Uniformly for \(1\le |u|\le C\) for any fixed \(C>1\),
   the number of jumps at \(0\le i<n\), divided by \(\log n\),
   tends to infinity.
2. Fix \(C>0\). On an interval of m steps ending with at least h
   zero labels and containing at most \(C\log h\) jumps,
   the initial integer \(N_0\) determines the final integer \(N_m\)
   for h sufficiently large. It need not determine the whole
   label word. There are at most \(2m+3\) possible label words.

The first statement is also a Fourier gap for a real rational
expansion. The second is the part needed to price a long tail of
sparse rounding changes. Compare the direction of the recurrence
in [the ternary argument](../kepler/FOURIER_GAP.md).

## 1. A divisibility argument

More generally suppose \(z_i\) are integers with
\[
 Qz_{i+1}=Mz_i-b_i,\quad |b_i|\le C,\qquad
                     |z_i-v\rho^i|\le C,\quad 1\le|v|\le C .
\]
We claim that \(\#\{i<n:b_i\ne0\}/\log n\to\infty\)
uniformly. Otherwise fix an infinite sequence with only
\(O(\log n)\) changes. Choose an integer R so large that
\((\log M)/R<(\log Q)/2\). Of the disjoint intervals
\([j,k)=[R^s,R^{s+1})\) in \([\sqrt n,n]\), at least one has
a bounded number of changes. Expand
\[
        Q^{k-j}z_k=M^{k-j} z_j-
          \sum_{t=j}^{k-1}b_t M^{k-1-t}Q^{t-j}.               \tag{1}
\]
The important small factor is now at the primes dividing Q.

Pass to a subsequence with a fixed number of nonzero summands
and fixed \(b_t\) in order. Take another on which consecutive
gaps from j through this list are each fixed or tend to infinity.
Absorb any initial cluster within bounded distance of j by
moving the starting date past it, to \(l=j+O(1)\), and use
(1) with l replacing j. Group the remaining clusters of bounded
gaps and discard zero sums. The resulting vector of integer
terms on the right has coordinates
\[
      Y_0=M^{k-l}z_l,\qquad
      Y_d=c_d M^{k-1-t_d}Q^{t_d-l}\quad (d>0)
\]
for fixed nonzero rational \(c_d\), where \(t_d\) is the last
index of that cluster. The successive distances from l through
the \(t_d\)'s tend to infinity. Also \(z_l\ne0\) for large l.
If only \(Y_0\) survives then \(Q^{k-l}\mid z_l\), impossible
since
\[
              |z_l|Q^{-(k-l)}\ll
                    \exp(l\log M-k\log Q)\ll Q^{-k/2}.           \tag{2}
\]

Otherwise apply the rational Subspace Theorem, in the form
of [Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Use the real place and all primes dividing MQ. Use the
coordinate forms except that at each prime dividing Q replace
the first form by the sum of all coordinates. These systems
are independent. The product of the absolute values is at most
\[
        C' M^{k-l}|z_l|\cdot M^{-(k-l)} Q^{-(k-l)}
                            \ll Q^{-k/2}
\]
by the product formula on the fixed multiples of S-units
in the other coordinates, the divisibility in (1), and (2).
The coordinate height is at most \(\exp(O(k))\).
Thus a fixed nonzero rational relation holds on an infinite
subsequence. At any prime dividing M, the last participating
coordinate has uniquely smallest valuation after multiplication
by its coefficient, since \(v_p(Y_d)=(k-1-t_d)v_p(M)+O(1)\)
for \(d>0\), and \(v_p(Y_0)\ge(k-l)v_p(M)\).
This is impossible. The claim follows, and case 1 follows on
taking \(z_i=N_i\).

## 2. Two continuations starting in one cell

Suppose u and v have the same initial integer and distinct
final integers. Their respective last h labels vanish. Thus
\[
 Q^h\mid N_{m-h}(u)-N_{m-h}(v),\qquad
        |u-v|\rho^{m-h}\ge Q^h-1 .
\]
Choose the first index i such that \(\rho^i|u-v|\ge1\),
so \(i\le m-h\) and \(\rho^i|u-v|\le\rho\).
Apply the general claim to
\(z_k=N_{i+k}(u)-N_{i+k}(v)\) over the next h steps.
There are at most \(2C\log h\) changes of this difference,
a contradiction. Therefore the final integer is fixed.
Conditioning on that integer confines u to an interval of
length \(\rho^{-m}\). At each of the m preceding dates its
image has length at most one. Splitting at all rounding
boundaries gives at most \(2m+3\) words even if boundary
points are counted separately.

There is also a version with \(N_0\) specified modulo \(Q^m\).
Adding \(Q^m k\) to u changes \(N_i\) by \(M^i Q^{m-i}k\)
for \(0\le i\le m\), leaving the phases and labels unchanged.
Thus the bound on the number of words applies to that version too.
