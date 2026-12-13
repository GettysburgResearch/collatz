# Variation between neighbors at every polynomial time scale

**Proposed written result.** Use the fourfold cycle and ranks of
[PAIRS](PAIRS.md), including its finite computation and the cited
input [PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
Write \(x(r)\) for the actual odd state at rank r, extended
periodically. Consider the normalized sums
\[
              W_q(r)=\sum_{0\le i<q}\frac{2s}{x(r+iA)}
                           \qquad(0\le q\le p).
\]
The variable q is an observation length in odd time. In
[PR 234, Curvature Averages](https://github.com/GettysburgResearch/collatz/blob/56876c67634ec58d4422b21e58fb9771e22810a8/research/integer-fibres-20261212/cycles/CurvatureAverages.md)
the means \(W_q(r)/q\) have upper estimates on variation with
rank. The question there of a lower estimate admits the
following answer with an exceptional set of lengths.

Fix \(0<\delta<1\) and \(d\in\mathbb N\).
There is \(\sigma>0\) such that for **every** starting rank r,
**every** integer interval \(J\subset[0,p]\) of cardinality
at least \(p^\delta\), **every** \(1\le h\le p^\sigma\)
and **every** real polynomial P of degree at most d,
\[
  \boxed{\quad
    \#\{q\in J:\ |W_q(r+h)-W_q(r)-P(q)|\le p^\sigma\}
                       \ll_{\delta,d}|J|p^{-\sigma} .
  \quad}                                                          \tag{1}
\]
Thus for neighboring ranks, outside this exception the absolute
difference of the means exceeds \(p^\sigma/q\) when \(P=0\).
The exception can depend on the starting rank. By averaging,
apart from \(O(|J|p^{-\sigma/2})\) choices of q the inequality
for \(P=0,h=1\) holds on all but \(O(p^{1-\sigma/2})\) ranks,
where here the inequality is the strict **lower** bound on the
absolute difference. Exceptions are necessary since at the full
period all the means agree.

One can also make any of these replacements for the expression
before subtracting \(P(q)\) in (1).

* \(W_q(r)\) alone.
* \(2^{h/p}W_q(r+h)\pm W_q(r)\) with **every** \(1\le h\le p/2\).
  The weight matters at large displacements. Unweighted
  differences at ranks one odd departure apart are bounded.
* In all versions each summand \(2s/x\) can be replaced by
  \(6s\log(1+1/(3x))\), with the natural logarithm.

The argument only uses \(p^2\ll s\le p^B\) with some fixed B
and the elementary lift, order and calendar facts in PAIRS.
A finite irrationality measure suffices for the short segment
selection. The exponent in (1) can be very small, and there
is no contradiction with the upper bounds in Curvature Averages.

## 1. A temporal polynomial test

Keep either signed measurement
\(Z_v=Y_{v+h}\pm Y_v\) with \(0\le h\le p/2\), omitting zero
offset with the minus sign. Let \(v(q)\in[0,p)\) be the
representative of \(r+qA\) modulo p. We claim that for some
\(\epsilon>0\) and every polynomial P as above,
\[
 \#\{q\in J:|2^{-v(q)/p}Z_{v(q)}-P(q)|\le p^\epsilon\}
                          \ll |J|p^{-\epsilon}.                  \tag{2}
\]
Here and below we can enlarge d to be at least one.

Set \(\gamma=\log_2 3\). Use
\(\|l\gamma\|_{\mathbb R/\mathbb Z}\gg l^{-D}\) for integers
\(l>0\), with some fixed \(D\ge1\). Take
\(0<a<\delta/(4(D+1))\). Pigeonhole to obtain
\(1\le l\le\lceil p^a\rceil\) with \(\|l\gamma\|\le p^{-a}\).
The correction \(l|A/p-\gamma|=O(l/s)\) is \(o(p^{-aD})\).
Hence
\[
              p^{-aD}\ll w=\|lA/p\|\ll p^{-a}.
\]
Split J into progressions with step l. On each, the angular
coordinate \(v(q)/p\) advances by \(w\) or by \(-w\) modulo one.
Break at wraps and discard the two incomplete stretches at the
ends. This discards \(O(l/w)=O(p^{\delta/4})\) dates in all.
Reverse the order on a decreasing stretch. Each complete
stretch has \(M\asymp1/w\) points in increasing angular order
\[
                 u_j=u_0+jw,\quad 0\le j<M,\quad
                 0\le u_0\le w,\quad Mw=1+O(w).
\]
The time q is affine in j. We have \(p^{a/2}\le M\le p\)
for large p.

Here are details of the estimate on each stretch. The measurement
lies in \([cp,p^{B+1}]\) and by PAIRS (6) uses at most
\(O((m+1)Q^{124/125})\) residues modulo \(Q=3^m\), for every m.
We apply the proof of PAIRS §§3–4 with M in place of p for the
grid size. Explicitly, the test
\[
               |Z_{p u_j}-2^{u_j}P(q(j))|\le 2M^\zeta
\]
has \(O(M^{1-\zeta})\) successes for a fixed \(\zeta>0\).
Indeed on \(M^{1-\zeta}\) successes interpolation of
\(P(q(Mt))\) gives coefficient norm between \(\gg M\) and
\(\ll M^{2(B+1)/a+d\zeta}\). The exponential factor is
\(2^{u_0}2^{(Mw)t}\). In PAIRS §3 the same proof works uniformly
with \(\log 2\) replaced by any number in
\([(\log 2)/2,2\log 2]\). The inverse linear map on the finite
polynomial space is uniformly bounded by compactness, the derivative
zero counts are unchanged, and all constants remain uniform.
With these changes PAIRS §4 gives the stated bound, choosing
the trit power and accuracy exponent using only \(a,B,d\).
Choose \(\epsilon<a\zeta/2\) and smaller than \(\delta/2\).
Summation including the discarded ends proves (2).

## 2. Returning to the corrections

Put \(F_v=2^{-v/p}Y_v\), \(E_v=F_v-2s=O(p)\).
For one odd step the exact equation is
\[
   \log(F_{v+A}/F_v)=
      \log(1+1/(3x(v)))-(A/p-\gamma)\log 2 .
\]
All logarithms in this display are natural. Its right side is
\(O(1/s)\). Exponentiate and use \(F_v=2s+O(p)\) to get
\[
   3(F_{v+A}-F_v)=
             2s/x(v)-6s(A/p-\gamma)\log 2+O(p/s).
\]
This also holds with the exact logarithmic summand in place
of \(2s/x(v)\). Summing to any \(q\le p\) costs \(O(p^2/s)=O(1)\)
total error. Therefore
\[
    W_q(r)=3(F_{v(q)}-F_r)+6sq(A/p-\gamma)\log 2+O(1).
\]
The weighted signed pair of endpoint terms in this identity is
exactly \(3\cdot 2^{-v(q)/p} Z_{v(q)}\), by the doubled extension
at the cut. All initial and drift terms are affine in q. Apply
(2) to obtain all the weighted conclusions, reducing the
exponent to absorb constants. Taking \(h=0\) with a plus sign
gives the individual assertion.

Finally \(W_q(r+h)=O(p)\), so dropping the weight on this term
costs \(O(h)\). Take, for example, \(\sigma<\epsilon/3\). This
proves (1) and the same estimate with an unweighted sum in
place of the difference for these small offsets. The assertion
about most q follows by counting pairs \((r,q)\) in both orders.

The finite state counting in [Calendar.lean](Calendar.lean)
and [check_calendar.py](check_calendar.py) is shared with PAIRS.
The polynomial time selection, differencing and the asymptotic
conclusions are written mathematics.
