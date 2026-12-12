# Whole denominator windows on an escaping orbit

**Proposed written consequences of the paired grid estimate.** From a
positive integer a use any finite composition of \(F_0(x)=x/2\) and
\(F_1(x)=(3x+1)/2\). Let \(N_k(a)\) count distinct results in
\([1,4)\) of exact denominator \(2^k\). Use binary logarithms and put
\[
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 B_k=2^k/N_k(a),
\]
allowing infinity for a zero count. Let \(v_i=T^i a\) be the genuine
shortcut path, choosing the parity branch. Suppose it escapes. Define
\[
         \kappa_i=\mu^{-1}\log_2 v_i,\qquad
         i_k=\min\{i:\kappa_i\ge k\}.
\]
Fix \(\epsilon>0\). There is \(c=c(\epsilon)>0\) such that, with K
large and \(W=\lfloor c\sqrt{K\log K}\rfloor\), all the following hold.

* **Whole windows.** For every integer \(1000 W\le H\le K/2\)
  there is an integer \(k\in[K-H+W,K-W]\) such that
  \[
       \boxed{\displaystyle
       \min_{|h-k|\le W}\frac{N_h(a)}{2^h}
                   \gg_\epsilon K^{-\epsilon}\sqrt{H/K}.}          \tag{1}
  \]
  Thus for \(0<\delta<1/4\) and \(0<\eta<2\delta\), every sufficiently
  late interval ending at K of length \(\lceil K^{1-2\delta+\eta}\rceil\)
  contains a block of order \(\sqrt{K\log K}\) consecutive exponents
  all with density at least \(K^{-\delta}\).

* **First passage.** For every integer interval \(J=[p,q]\subset[K,2K]\)
  put \(P=i_q-i_p+|J|\). Then
  \[
       \boxed{\displaystyle
          \sum_{k\in J}\max_{|h-k|\le W} B_h
           \ll_\epsilon K^\epsilon
                   \big(P+\sqrt{K\max(P,\sqrt K)}\big).}           \tag{2}
  \]
  In particular if \(i_{2K}\le K^{1+o(1)}\), then for every fixed
  \(\delta>0\), outside \(O_\delta(K^{1-\delta/2})\) exponents in
  \([K,2K]\), the entire W-neighborhood has density at least
  \(K^{-\delta}\), taking \(\epsilon<\delta/4\).
  This applies if \(\liminf_i (\log_2 v_i)/i>0\).

* **One prescribed denominator.** If \(k\in[K,2K]\) and an interval
  of H dates, \(\sqrt K\le H\le K\), contains \(L\ge1\) dates
  satisfying \(|\kappa_i-k|\le W\), then
  \[
       \boxed{\displaystyle
       \min_{|h-k|\le W}\frac{N_h(a)}{2^h}
                  \gg_\epsilon K^{-\epsilon} L/\sqrt{KH}.}       \tag{3}
  \]
  For example, \(K^{1-o(1)}\) such visits in K dates give
  \(N_k(a)/2^k\ge K^{-o(1)}\). For this last conclusion it suffices
  to have that many visits within \(O(\sqrt K)\) in \(\kappa_i\),
  since \(\epsilon\) is arbitrary.

The single-exponent maximum in a window, and the uniform
\(k^{-1/4-\epsilon}\) lower bound, were obtained in
[DYADIC_DENSITY](DYADIC_DENSITY.md).
We use its **mean** bound (3), with all its inputs, and keep the
reciprocal before averaging. The denominator of a paired experiment
can be chosen adversarially in a neighborhood of the critical height,
provided the sums of dates and denominators are distinct. The
statements still allow rare values of k with much smaller density.
None establishes or excludes escape.

## 1. Distinct sums of dates and denominators

Write \(M=\lfloor\sqrt K\rfloor\). Let I be a consecutive interval of H
dates with \(M\le H\le K\). For any subset of the dates take integer
labels \(k_i\) such that
\[
   K/2\le k_i\le 3K,\qquad |k_i-\kappa_i|\le10W,\qquad
                     i+k_i\ \text{pairwise distinct}.
\]
We claim
\[
                        \sum_i B_{k_i}
                      \ll_\epsilon K^\epsilon\sqrt{KH}.           \tag{4}
\]
The sum is only over the selected dates. To prove this it suffices to
take \(H\le K/32\), by breaking longer intervals into a bounded number
of pieces, each of length at least M. Omit the empty case. Reindex at
the first selected date so it is date zero, without changing any
\(k_i\). We use the true segment from here through M dates after the
last selected one. All its states exceed \(2^{c_0 K}\) for a fixed
\(c_0>0\), since \(v_0\ge 2^{\mu K/2-o(K)}\) and each step loses at
most one binary digit. Write \(d_0=\lfloor\log_2 v_0\rfloor\).

For each i use M sources \(v_l,\ i\le l<i+M\), with the common
denominator \(2^{k_i}\) for this block. As in DYADIC_DENSITY let
\(r_l\) be the integer such that
\[
    t_l=2^{-k_i}3^{r_l}v_l\in[1,3),\qquad
         |r_l-k_i/2|\le (10\mu/\gamma)W+O(\sqrt K).
\]
The estimates use \(v/2\le T(v)\le2v\). The notation is local to
one block. Let \(A_l\) be its grade-\(r_l\) output set at length
\(k_i\), restricted to \([1,4)\) and exact denominator \(2^{k_i}\).
For any prescribed small \(\zeta>0\), by choosing c sufficiently
small in W,
\[
           K^{-1/2-\zeta}\ll_\zeta 2^{-k_i}|A_l|\ll K^{-1/2}.     \tag{5}
\]
Indeed prescribe a wrong first bit and a sufficiently large fixed
number of final zeros. The number of inner words of the remaining
grade is at least a constant times
\[
         2^{k_i} K^{-1/2}
                   \exp\big(-C(1+W^2/K)\big)
\]
by Stirling's inequalities and the quadratic bound for binary entropy
near \(1/2\). For the intercept control, the mean square root of the
product of the last j inner slopes is at most
\[
       \left((1-p)/\sqrt2+p\sqrt{3/2}\right)^j,
\]
where p is the remaining proportion of ones. This follows by
sampling without replacement, or the elementary symmetric mean
inequality for positive numbers. Since \(p=1/2+o(1)\), the
base is uniformly below one. Expanding the affine composition and
using subadditivity of the square root bounds the expected square
root of the inner intercept uniformly, including the effect of the
first bit. The prescribed final zeros thus give intercept below one
on at least half the words. The first bit ensures exact denominator.
At fixed grade the offsets distinguish the words, by the lowest
differing binary exponent. This proves the lower bound in (5).
The upper is the maximal binomial atom.

Here is the application of DYADIC_DENSITY (3), to specify the
uniformity when H is short or the position set is incomplete.
Fix two offsets \(j,j+d\) in \([0,M)\), \(d>0\), and write \(l=i+j\).
Let \(Q_l\) count the genuine odd departures since date zero and
put \(D_l=Q_l+r_l\). Then
\[
     t_l=2^{-k_i-l}3^{D_l}v_0(1+O(e^{-c_1 K})),\qquad
             D_l=(k_i+l-d_0)/\gamma+O(1).
\]
The correction bound uses the high segment above. At fixed d
split by the boundedly many possibilities for
\(f=D_{l+d}-D_l=d/\gamma+O(1)\). On each part normalize
\(2^{-d_0}v_0|1-2^{-d}3^f|\) into \([1,2)\) by multiplying by
\(2^A\) with integer \(A=O(\log K)\), by the same two-logarithm
bound as in DYADIC_DENSITY. This specifies one common board. Its
positions
\[
                      x=(k_i+l-d_0+A)/\gamma
\]
have spacing at least \(1/\gamma>1/2\) by hypothesis. They lie
in an interval of length \(O(H+W)\), since \(|\kappa_{i+1}
-\kappa_i|\le 1/\mu<5\). We have \(x\asymp K\) as required there,
since \(d_0=\mu\kappa_i+O(H+1)\), \(H\le K/32\).
All other distance hypotheses in SILENT_INTERVALS (4) follow
from the displayed formula for \(t_l\).

Set \(n_*\) to the least power of two at least \(K^\zeta\) and N
to the greatest power of two at most \(H K^{-\zeta}\), with
\(0<\zeta<1/8\). Cover the position range by \(O((H+W)/N)\)
dyadic N-cells. By DYADIC_DENSITY (3) with its \(\eta=\zeta\)
and the common-output bound there, we obtain
\[
 \sum_i 2^{-k_i}|A_{i+j}\cap A_{i+j+d}|
  \ll_\zeta
      \frac{(H+W)\sqrt{n_*}}{\sqrt{K N}}(N/n_*)^\zeta
            +(H+W)K^{-4}
  \ll_\zeta K^{3\zeta}\sqrt{H/K}.                                  \tag{6}
\]
Here \(W/H=O(\sqrt{\log K})\). In particular there is no division
by the number of labels retained in a cell.

For each i, the union of its M sets is among the outputs counted by
\(N_{k_i}(a)\), since all the sources are on the true path. The
normalized sum of individual sizes is \(\gg_\zeta K^{-\zeta}\)
by (5). Cauchy–Schwarz on the multiplicities gives
\[
              B_{k_i}\ll_\zeta
                 K^{2\zeta}\sum_{0\le j,j'<M}
                       2^{-k_i}|A_{i+j}\cap A_{i+j'}|.
\]
Sum over i and use (6) off the diagonal and (5) on it. This yields
\(O_\zeta(K^{5\zeta}\sqrt{KH})\), proving (4) with
\(5\zeta\le\epsilon\). Formula (3) follows by assigning the same h,
a maximizer of \(B_h\) on the given neighborhood, to each of the L
dates.

## 2. Maximizing over whole first-passage neighborhoods

Partition J into consecutive blocks of W integers, the last
possibly shorter. For each block with first exponent m, choose
h maximizing \(B_h\) on the block enlarged by W on each side.
Assign this same h to \(|\mathrm{block}|\) consecutive dates
starting at \(i_m\). Their critical heights \(\kappa_i\)
are within \(10W\) of h. Indeed the first overshoot is at most
five and each next date moves by at most five.

Process the blocks separately by their index modulo 20. In one
such list the h increase by at least W, and the \(i_m\) are
nondecreasing. Thus all assigned **sums** of dates and labels
are distinct. The intervals of dates themselves are also disjoint
within that list, since \(i_{m'}-i_m\ge(m'-m-5)/5\) for
\(m'>m\) and successive first exponents differ by at least \(20W\).

In each list all dates lie in a single interval of length at most
\(P=i_q-i_p+|J|\). Apply (4) in pieces of length K, enlarging a last
piece shorter than M to length M. Its bound is at most
\[
   O_\epsilon\!\left(K^\epsilon
                   \big(P+\sqrt{K\max(P,\sqrt K)}\big)\right).
\]
This estimate includes the sum over all full pieces. The total
over the fixed number of lists bounds the left side of (2).

## 3. Finding a whole window in every late range

Reindex so that date \(R=\lfloor H/32\rfloor\) is the first crossing
of critical height \(K-3W\), retaining its preceding R dates.
These exist for large K by the growth bound and the fixed start a.
For \(0\le i\le R\) we have
\[
        K-H+W\le m_i:=\lfloor\kappa_i\rfloor\le K-W .
\]
Choose \(h(i)\) maximizing \(B_h\) on \([m_i-W,m_i+W]\).
The integers \(z_i=i+m_i\) have upward jumps at most six and
\(z_R-z_0\ge R\). For each \(0\le j\le\lfloor R/(10W)\rfloor\)
take the first date i with
\[
                z_i\ge z_0+10jW .
\]
The overshoot is at most five. Assign \(h(i)\) to dates
\(i,\ldots,i+W-1\). The assigned intervals of dates are disjoint,
since successive chosen \(z_i\) differ by at least \(10W-5\).
The intervals of sums of dates with their assigned labels are also
disjoint since \(|i+h(i)-z_i|\le W\). Every assigned label is within
\(10W\) of the critical height at its date, using again the variation
bound of five.

This gives at least \(R/10\) assigned dates in a span \(R+W\).
By (4) one of the maximizing labels has
\(B_{h(i)}\ll_\epsilon K^\epsilon\sqrt{K/H}\).
The choice of \(h(i)\) proves (1) with \(k=m_i\).

## Verification boundary

[DynamicsWindows.lean](DynamicsWindows.lean) checks the overshoot,
two spacing assertions and size calculation in Section 3. The
window estimates are written arguments using the source-qualified
mean bridge estimate.
