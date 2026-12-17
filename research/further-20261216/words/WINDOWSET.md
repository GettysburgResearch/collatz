# One infinite set of dates with a prime test of unrestricted length

**Proposed written theorem.** Assume rational abc. Fix **any** positive
odd launch X, including eventually periodic trajectories. Write
\(2^{a_i}x_{i+1}=3x_i+1\), \(A_n=\sum_{i<n}a_i\), and
\(C_n=2^{A_n}x_n-3^nX\). There is one infinite set D of positive dates
such that for every sufficiently large T
\[
                  |D\cap[1,T]|\ge \sqrt T/6400,                 \tag{1}
\]
and for every \(n\in D\)
\[
   \boxed{\displaystyle
    \sum_{\substack{q\ {\rm prime},\ q\nmid 6X,\ v_q(C_n)=1\\
               q\nmid C_i\ \text{for every }i\in D,\ i<n}}
                         \log_2 q \ \ge\ n/4 .}                 \tag{2}
\]
In particular for **every finite nonempty subset** \(I\subset D\),
with \(N=\max I\), every modulus \(k\ge2\) and all integer coefficients
with \(k\nmid b_N\), the primes outside \(6X\) detecting
\(k\nmid\sum_{i\in I}b_i v_q(C_i)\) have total binary log at least
\(N/4\). Each prime in (2) at N detects this. The number of terms
may grow arbitrarily. A prime used at n may divide later offsets.

More generally, given \(0<\delta\le1\), we may restrict D to any
prescribed set of marks containing at least \(\delta R\) dates through
each sufficiently large integer R. In (1) replace \(1/6400\) by a
positive constant depending only on \(\delta\). The same \(n/4\)
holds in (2).

The local step uses the clock-window argument of
[PR 244, Private](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/powers/PRIVATE.md)
and the offset gcd bound of [Scaling §2](../states/SCALING.md).
The additional step is to sum losses to earlier blocks over a
whole new block of disjoint prime sets. Scaling gives a larger
\(N^{2/3}\) lower bound for characteristic-zero rank and for all
but a controlled number of characteristics on each dense marking.
Here choosing one prime per selected date gives a triangular minor
with diagonal ones over **every** field for every initial segment
of one sequence.

## 1. Simple primes and the clock

Use binary logs and put \(\gamma=\log_2 3\). We have
\[
      x_n+1\le(3/2)^n(X+1),\qquad
      3^{n-1}\le C_n\le 2^{2n}X,\qquad A_n\le 2n+\log X .
\]
These follow from \(a_i\ge1\), \(3x_i+1\le4x_i\), and
\(C_{i+1}=3C_i+2^{A_i}\). The simple-prime weight outside \(6X\)
at every sufficiently large n is at least \(0.4 n\). In fact, with
\(E_n=\log(C_n/\operatorname{rad} C_n)\), the abc estimate of
[Private §2](../offsets/PRIVATE.md) gives for every fixed
\(\epsilon>0\)
\[
    E_n\le\log K_\epsilon+\log(6X)+\log x_n+
               \epsilon\big(\log(6X)+\log x_n+\log C_n\big).
\]
Hence \(\limsup E_n/n\le\gamma-1\). The simple-prime weight is
at least \(\log C_n-2E_n-\log(6X)\), whose lower limit after
division by n is at least \(2-\gamma>0.4\).

For any \(0<i<j\),
\[
 C_j=3^{j-i}C_i+2^{A_i}P_{ij},\qquad
 P_{ij}=\sum_{l=i}^{j-1}3^{j-1-l}2^{A_l-A_i}
                              <2^{3(A_j-A_i)} .
\]
Indeed the sum of the powers of three is less than \(3^{j-i}\)
and \(j-i\le A_j-A_i\). Since \(C_i\) is odd,
\(\log\gcd(C_i,C_j)\le3(A_j-A_i)\).

## 2. Select one block

Take R sufficiently large, set \(L=\sqrt{\delta R}/20\), and
retain the marks in \([\delta R/2,R]\). There are at least
\(\delta R/2\) such dates and their clocks lie in \([0,3R]\).
Partition this clock range into at most \(4R/L\) intervals of
length at most L. One contains at least \(\delta L/8\) marks.
Take exactly
\[
                    t_R=\lfloor\delta^{3/2}\sqrt R/160\rfloor
\]
of them. We take R large enough that \(t_R\ge\delta^{3/2}\sqrt R/320\).

For each of these candidates n keep its primes outside \(6X\)
occurring once at n and absent from all the other candidates in
the block. The total weight lost to other candidates at n is at
most
\[
               3Lt_R\le3L^2\le0.01\delta R\le0.02n.
\]
Each candidate therefore has at least \(0.38n\) in retained prime
weight. Most importantly the retained prime sets of the candidates
are pairwise disjoint.

## 3. Joining the blocks

Put \(B=\lceil100/\delta\rceil\) and use \(R_j=B^j\) for all
sufficiently large integers j. These date blocks are disjoint and
in increasing order. In block j discard from each retained prime set
the divisors of all offsets selected in earlier blocks. Summed over
the candidates of this block, the loss is at most
\[
      \sum_{i<j}3 R_i t_{R_i}
          \ \le\ \frac{6R_j t_{R_j}}{B^{3/2}-1}
          \ <\ 0.01\delta R_j t_{R_j}.                         \tag{3}
\]
The first bound uses the disjointness from §2 and
\(\log C_n\le3 R_i\) for all dates in each earlier block. The
second uses \(t_{R_i}/t_{R_j}\le2\sqrt{R_i/R_j}\).
For the last, \(B^{3/2}-1\ge999\delta^{-3/2}\).

Select all candidates losing at most \(0.05\delta R_j\). By (3)
there are at least \(t_{R_j}/2\) of them. The loss at each such
date n is at most \(0.10n\), leaving at least \(0.28n\) and proving
(2). Take D to be the union of the selected dates. For
\(R_j\le T<R_{j+1}\) the last completed block alone gives
\[
          |D\cap[1,T]|\ge\frac{\delta^{3/2}}{640\sqrt B}\sqrt T.
\]
When every date is marked, \(\delta=1,\ B=100\) give (1).

This argument selects the dates. It says nothing about the weight
of a test at an arbitrary unselected date against the whole earlier
orbit.
