# Fourier energy of inverse origins on restricted trit lifts

**Proposed written estimate.** The only Collatz input below
is [PR 231, Finite (2)][finite] for the maximum trit count,
with its relative entropy assumptions. We use an elementary
version of the small-increment argument in additive entropy
theory. For comparison [PR 243, Additive][add] treats high
moments of the full trit Fourier transform of an inverse
family. Here we use the second moment on sets of frequencies
with many prescribed runs of labels. All logarithms are binary.

## 1. Setup and bound

Set
\[
 \gamma=\log 3,\quad r=\gamma p,\quad u=1-r,\quad
 G=H_2(p)-r,\quad \alpha=G/u ,
 \qquad 0<p<1,\quad u,G>0.
\]
In particular \(0<\alpha\le1\). For each m suppose \(\mathcal X\)
is a finite set of ordinary integers with common terminal
\(T^m X=y\), where \(T(X)=(3^bX+b)/2\) at parity b.
All length-m tapes in the set must have empirical
frequencies tending to those of iid Bernoulli-p bits, uniformly
over the set for every fixed finite pattern, with overlapping
counts. Either sign and arbitrary size of y are allowed.
The estimate applies to sets with these assumptions as
\(m\to\infty\), with the same interpretation for subsequences.

Fix \(M=2^L\) with integral \(L\ge1\) and take any clocks
\(Q_i=3^{r_i}\), \(0\le r_i\le L\), at dates \(0\le i<n\).
Write \(Q_{[a,b)}=\prod_{a\le i<b}Q_i\),
\(Q=Q_{[0,n)}\), and assume
\[
                     \log Q=um+o(m).
\]
In particular Q is on the real width scale of the origin
family at a given grade. Use the subprobability normalization
up to subexponential factors
\[
                 \nu=2^{-Gm}\sum_{X\in\mathcal X}\delta_X .
\]
Write \(\widehat\nu(\theta)=\sum_X \nu(X)e(\theta X)\),
\(e(t)=\exp(2\pi i t)\).

For \(v\bmod Q\) use centered phases and integer labels
\[
    x_0=0,\qquad Q_i x_{i+1}=M x_i+a_i,\qquad
                     Mx_n\equiv v/Q\pmod1 .
\]
These specify a unique path with \(-1/2<x_i\le1/2\), by
successively dividing by the unit M on the trit characters
backwards from the terminal phase.

Choose disjoint intervals \(I_j=[s_j,t_j)\) of dates, their
number \(l=o(m)\), and prescribe all labels inside them.
Let E consist of the consistent residues v. Define
\[
      B=\sum_{i\notin\bigcup I_j}\log Q_i+
                  \sum_j(\log Q_{I_j}-|I_j|\log M)_+ .
\]
Then
\[
 \boxed{\displaystyle
          \sum_{v\in E}|\widehat\nu(v/Q)|^2
                         \le 2^{(1-\alpha)B+o(m)} .}             \tag{1}
\]
Thus only unprescribed dates and the drift deficits on the
prescribed intervals are charged in the main exponent.
One can use a union of \(2^{o(m)}\) such sets with a common
upper bound on B. At \(p=1/3\) the coefficient \(1-\alpha\)
is less than \(0.174\). With no intervals, ordinary spacing
and the count bound nearly give (1) by themselves. With
many prescribed labels the argument below uses their
arithmetic form. The error in (1) is on the scale m. It can
exceed the main term when B is small.

## 2. A positive kernel

Assume E nonempty and take \(v_0\in E\). Put
\[
             c_j=M^{s_j-n-1}Q_{[t_j,n)}\pmod Q,
         \qquad R_j=\lceil M^{|I_j|}/8\rceil ,
\]
using modular division by M. If \(v\in E\) then
\[
               \|(v-v_0)c_j/Q\|\le M^{-|I_j|},                  \tag{2}
\]
where the left side is distance to an integer. Indeed,
\(x_{t_j}\) represents the trit character
\(M^{t_j-n-1} Q_{[t_j,n)} v/Q\). For the two paths the
ordinary phase difference satisfies
\[
        (x_{t_j}-x'_{t_j})/M^{|I_j|}
                       =(x_{s_j}-x'_{s_j})/Q_{I_j}
\]
since the labels agree there. The right side has ternary
denominator, so the division on the left also gives division
on trit characters, proving (2).

Let P be the progression in \(\mathbb Z/Q\) of all
\(\sum_j z_j c_j\) with \(0\le z_j<R_j\) integral.
Let \(\sigma\) be the law for independent uniform choices
from those intervals. We have
\[
  |P|\ge\prod_j\min(R_j,Q_{I_j})\ge 2^{-3l}Q\,2^{-B},
      \qquad \|\sigma\|_\infty\le 2^l/|P| .                    \tag{3}
\]
For the first inequality restrict each interval of choices
to the stated minimum. Two different tuples give different
residues by considering the **last in time** differing
interval and reducing modulo \(Q_{[s_j,n)}\). For the second
take the preimage of a most frequent value. Its translates
by one representative tuple per element of P are disjoint
and fit in twice the box. This proves the atom estimate.
The empty progression convention is the singleton zero.

By (2), for all \(v\in E\) the Fourier magnitude
\(|\widehat\sigma((v-v_0)/Q)|\) is at least \(2^{-l}\),
by the phase spread in each factor. Multiply the squared
Fourier summands in (1) by this squared magnitude, enlarge
the sum to all residues and use orthogonality. The kernel
in physical space has support \(P-P\), up to translation of
the frequency which contributes only a unit phase. It is
bounded in magnitude by the atom bound of (3). Thus
\[
   \sum_{v\in E}|\widehat\nu(v/Q)|^2
       \le 2^{3l}\frac{Q}{|P|}\,\|\nu\|_1
                     \sup_h \nu(h+P-P),                          \tag{4}
\]
where the last test uses residues modulo Q. We will show
\[
     |\mathcal X|\le 2^{Gm+o(m)},\qquad
     \#\{X\in\mathcal X:X\bmod Q\in h+P-P\}
                              \le |P|^\alpha 2^{o(m)} .          \tag{5}
\]
Equations (3)–(5) imply (1).

## 3. Entropy of a progression intersection

For a finite real random variable Z and an independent
uniform U on \([0,1]\) define
\[
 R_i(Z)=h_{\rm diff}(Z+2^i U)-i,\qquad
 e_i(Z)=R_i(Z)-R_{i+1}(Z),\qquad i\ge0 ,
\]
in bits. The density for the differential entropy is bounded
with compact support. Equivalently \(R_i\) is the average entropy
of Z quantized by a uniformly translated grid of width
\(2^i\), by conditioning on the fractional part of
\(2^{-i}Z+U\). This fractional part is uniform and independent
of Z. Thus for integral Z,
\[
       H(Z)=\sum_{i\ge0}e_i(Z),
\]
since \(R_0=H(Z)\) and \(R_i\to0\) by the translated-grid
description. Also
\[
       e_i(Z)=H(\epsilon\mid Z+2^i(U+\epsilon))
\]
for an independent fair bit \(\epsilon\), by subtracting the
two differential entropies. In particular \(0\le e_i\le1\)
and adding independent noise to Z only increases \(e_i\).

**Smoothing a window.** Given \(\delta>0\) and integer
\(L_0\ge1\), there are positive integers a and k such that
for every Z and i with \(e_i(Z)>\delta\), a sum \(Z^{(k)}\)
of k independent copies satisfies
\[
         e_{i+a+j}(Z^{(k)})\ge1-\delta
                               \qquad (0\le j<L_0).              \tag{6}
\]
Here is an elementary justification. Use a uniformly translated
grid of width \(2^{i+1}\) and subdivide each cell into two
halves. By the average-entropy description, the expected
binary entropy of the split, sampling a cell according to Z,
is \(e_i(Z)\). With probability bounded below in terms of
\(\delta\), both halves therefore have conditional mass
at least some \(c_\delta>0\). One may additionally require
each to have conditional mass at least \(c_\delta/2\) at
distance at least \(c'_{\delta} 2^i\) from the midpoint.
Indeed the expected mass within that distance is at most
\(c'_{\delta}\), so take it sufficiently small first.
It follows that the law of Z is a mixture putting weight
bounded below on equiprobable pairs whose gap belongs to
\([c'_{\delta}2^i,2^{i+1}]\). For instance fix a grid with
the stated proportion of good cells, take equal portions
from the separated sides in each good cell and pair them
by independent draws.

For k copies, with probability tending uniformly to one as
k grows, at least \(c''_\delta k\) independent fair pair
choices are available. Condition on the mixture components,
the pairs and all remaining values. After translation and
division by \(2^i\), the sum is a sum of a uniform random
subset of m' numbers in \([c'_\delta,2]\), with
\(m'\ge c''_\delta k\). Write it as the sum of the first
R numbers in a uniform random permutation, where
\(R\sim\mathrm{Bin}(m',1/2)\) independently.

For \(D=2^{a+j}\) let q be the nearest integer to D divided
by the mean of those numbers. Replacing R by
\(\min(R+q,m')\) costs \(O_\delta(D/\sqrt{m'})\) in total
variation by unimodality and the binomial atom bound.
When \(R+q\le m'\) the added numbers sum to D with expected
absolute error \(O_\delta(\sqrt D)\), by the variance bound
for sampling without replacement. The truncation event itself
has probability \(O_\delta(D/\sqrt{m'})\) when k is large
relative to the fixed D. After adding independent uniform
noise of width D, an error of size t costs at most
\(\min(1,|t|/D)\) in total variation. Hence the smoothed
sum and its translate by D have arbitrarily small total
variation distance by taking a large and then k large, for
the whole specified window. Undo the scaling and average
the mixture. The conditional entropy of the fair shift bit
is at least one minus this distance, by the chord bound on
binary entropy. This proves (6).

For any set \(\mathcal Y\) of integers in an interval of
length Q supported modulo Q in \(h+P-P\), let V be uniform
on \(\mathcal Y\), assumed nonempty. If \(k\mathcal Y\)
denotes its k-fold sumset, then
\[
           |k\mathcal Y|\le (k+1)(2k+1)^l|P| .                  \tag{7}
\]
Indeed modulo Q cover the sum of k copies of the difference
box by at most \((2k+1)^l\) translates of the original box,
then lift from an interval of length kQ.

Fix \(L_0,\delta\). Partition any range of nonnegative i
into disjoint windows of length \(L_0\). Call a window
selected if some \(e_i(V)>\delta\) there. The total length
of the selected windows is at most
\[
            \frac{\log|P|+O_{L_0,\delta}(1+l)}{1-\delta}.        \tag{8}
\]
In fact, using (6) with window length \(2L_0\), each selected
window translated by the same \(a+L_0\) lies in a window
where the independent sum has every entropy increment at
least \(1-\delta\). These translates are disjoint. Sum the
increments and apply (7).

## 4. Entropy along the real scales of inverse origins

We recall how [Finite (2)][finite] gives the first estimate
in (5). Split the tapes in reverse order into fixed K-bit
blocks and a remainder, and give the grades of the blocks and
the remainder bits. The number of classes is at most
\((K+1)^{m/K}2^K\). For any sequence of nonempty classes,
the empirical law of their block grades converges to that
of independent \(\mathrm{Bin}(K,p)\) counts. In fact any limit
of aligned K-bit samples is shift-by-K invariant and the
average of its K shifts is the Bernoulli law by hypothesis.
Ergodicity of the Bernoulli law under that shift forces
equality, as in [Additive §2][add]. Given a block grade q
the digit list has \(\binom Kq\) distinct residues modulo
\(2^K\) by the parity bijection. Its expected log size under
the limit is \(K H_2(p)-O(\log K)\), greater than rK
for large K. All admissible words in a class have the same
required trit address y modulo the product of the full block
grades' powers of three. The empirical-string assertion of
Finite bounds the class size by \(2^{Gm+o(m)}\), using
the upper bound \(K H_2(p)\) on the expected log list size.
Use this on a maximizing class and then let K grow.

In particular, for each \(\eta>0\) there is a finite pattern
test with positive tolerances such that for every sufficiently
large t and every terminal, the number of t-step predecessors
whose parity tapes pass that test is at most \(2^{(G+\eta)t}\).
Otherwise a sequence of failures using increasing tests and
decreasing tolerances would contradict the estimate just proved.

For the second estimate of (5), write
\[
 q_t=q_t(X)=\sum_{j<t}(T^jX\bmod2),\qquad
 D_t=t-\gamma q_t,\qquad
                  T^tX=2^{-D_t} X+\beta_t .
\]
Here D is a log scale, distinct from the usual digit numerator.
Uniform empirical convergence implies \(D_t=ut+o(m)\)
uniformly for \(0\le t\le m\). Indeed every macroscopic
prefix has the same empirical limit by the ergodicity argument
above, decomposing the global empirical law into the prefix
and its complement along a subsequence. Also
\[
               0\le\beta_t\le\sum_{j=1}^t2^{D_j-D_t}
\]
by accumulating the affine corrections. Thus
\(\beta_m\le2^{o(m)}\). On fixing the final grade,
the origins lie in an interval of length \(2^{um+o(m)}\) by
the common endpoint. Split by grade and then into intervals
of length Q, at a total cost of \(2^{o(m)}\). We work in one
such interval with V uniform on the intersection in (5).

For a suitable common alignment we prove the following entropy
bound for **any selection** of its disjoint scale windows \([i,i+L_0)\) inside
\([0,um-o(m)]\), down to the common cutoff specified below.
Use \(L_0\) sufficiently large depending on small \(\eta>0\),
then take m large at fixed \(L_0\). If the total selected
length is A, then
\[
          \sum_{i\ \mathrm{selected}}
                (R_i(V)-R_{i+L_0}(V))
             \le (\alpha+O_p(\eta)) A+O_p(\eta m).               \tag{9}
\]
The sum runs over window starts.

For each X take the first dates \(\tau_i\) at which
\(D_t\ge i\), starting with \(\tau_0=0\), through the
largest multiple of \(L_0\) below both \(um\) and the
minimum final log scale \(D_m\) over the family. This cutoff
is \(um-o(m)\). Each crossing satisfies
\(i\le D_{\tau_i}<i+1\) because steps up are of size one.
The dates are distinct, and given the date the grade there
is known since \(\gamma>1\).

A window beginning at i has crossing dates
\(a=\tau_i\), \(b=\tau_{i+L_0}\). We call it good for X when
\[
 \begin{gathered}
 L_0-1\le b-a\le (L_0+2)/(u-\eta),\qquad
       \max(\beta_a,\beta_b)\le C_p 2^{\eta L_0},\\
 \text{the tape on }[a,b)\text{ passes the finite test above.}
 \end{gathered}                                                  \tag{10}
\]
We take \(\eta<u/2\). Averaged over all unit-spaced window
starts i below the cutoff, the number failing (10) is
\(o_{L_0\to\infty}(m)\) uniformly over X, in the iterated
order m first. Here are the details.

* The lower length bound is automatic. Except at the last
  \(O_p(L_0)\) dates, test at each candidate a all lengths
  between \(L_0-1\) and \(\lceil3L_0/u\rceil\). Require
  the finite test and scale growth at least \((u-\eta)\)
  times length on those prefixes. The fraction of failures
  tends to zero by the iid strong law followed by empirical
  convergence for each fixed test window. This guarantees
  the upper bound on \(b-a\) and the pattern test.
* Except at a vanishing fraction of dates t, every suffix
  ending there of length \(j\ge\eta L_0\) has log scale
  growth at least \(uj/2\). To verify this, choose a fixed
  K large. The limiting fraction of K-windows with growth
  below \(3uK/4\) tends to zero with K. Each violating
  interval of length \(\ge C_p K\) contains a fixed positive
  fraction of those bad K-windows, by summing their
  increments and using bounded steps for the boundary
  error. Choose disjoint violating intervals greedily in
  decreasing length. Their triples cover the union, so the
  proportion of affected endpoints is bounded by a constant
  times the bad fraction. Take \(\eta L_0\ge C_p K\).
  On the good dates the long suffixes give a geometric
  bound for \(\beta_t\). The short suffixes give
  \(O_p(2^{\eta L_0})\) by the maximal one-step decrease
  \(\gamma-1<1\).
* Distinct unit-spaced i give distinct a, and likewise b.
  Thus the two estimates prove the assertion.

Use all \(L_0\) possible alignments and select one for which
the expected number of bad windows under V is at most
\(\eta m/L_0\). The preceding average ensures such an
alignment. In (9) we use this alignment throughout, keeping
also each of its two end fragments of length less than
\(L_0\) out of the selected windows.

Give the vector of crossing dates at this alignment.
It costs \(O_p(m\log L_0/L_0)\) bits by the count of
increasing sequences. For a good window, given the dates
and an interval of length \(2^{i+L_0}\) for V, there are
\(O_p(2^{\eta L_0})\) possible terminals \(T^b V\),
by the scale and intercept bounds. For each terminal the
number of possible \(T^a V\) is at most
\(2^{(G+\eta)(b-a)}\) by the finite test. Given this last
value there are only \(O_p(2^{\eta L_0})\) possible fine
intervals of length \(2^i\) in any translated grid, again
by the intercept and scale bounds. Their total log count
is at most \((\alpha+O_p(\eta))L_0+O_p(1)\).

To convert to (9), take a common grid shift uniform over
one period of the coarsest grid, with the grids nested.
Each difference on the left is the conditional entropy
of the finer quantization given the coarser one and the
shift. Supplying the vector of dates throughout costs at
most its entropy in the sum, by telescoping information on
nested grids and nonnegativity on omitted windows. Supply
one flag per window for goodness. The bad flags allow at
most \(L_0\) bits each in the corresponding conditional
entropy, costing \(\le\eta m\) in expectation. This proves
(9) on the selected alignment.

Finally apply (8) to the windows of this alignment,
with \(\delta=\eta\). Retain those selected in (8) for use
in (9). Each unselected window contributes at most
\(\eta L_0\) to \(H(V)\). The two end fragments and all
scales at or above the cutoff together contribute \(o(m)\),
by the interval of length Q for V and the quantization bound
on an interval. Therefore
\[
      H(V)\le (\alpha+O_p(\eta))\log|P|+O_p(\eta m)+o(m),
\]
since \(l=o(m)\). Send m to infinity first and then
\(\eta\) to zero. Uniformity over the chosen nonempty
intersections follows by taking a maximizing sequence.
This proves (5), hence (1).

[finite]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[add]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ADDITIVE.md

## 5. A stronger count of available scales at bounded rank

Here is a refinement of (1) with a further arithmetic input,
the rational Subspace Theorem with the two finite places
2 and 3, as stated in [Gain (3)](GAIN.md). Assume \(n=O(m)\), assume the number l of prescribed intervals stays bounded, and order them by increasing time. Put
\[
 B_* = \log Q-\max \sum_{j=1}^l d_j ,
 \qquad
 \begin{cases}
  0\le d_j\le |I_j|\log M ,\\
  \displaystyle\sum_{a\le j} d_a\le\log Q_{[0,t_j)}
                                     & (1\le j\le l).
 \end{cases}
\]
Then (1) holds with \(B_*\) in place of B. In particular
\(B_*\le B\), by the choices
\(d_j=\min(|I_j|\log M,\log Q_{I_j})\).
For a single prescribed final interval,
\(B_*=(\log Q-|I_1|\log M)_+\). More generally, a long
prescribed interval can cover some unprescribed earlier
dates.

To prove the claim it suffices to show
\[
              \log |P|\ge \sum_j d_j-o(m).                      \tag{11}
\]
Fix \(\epsilon>0\). At each j use only integers
\(0\le z_j<2^{(d_j-\epsilon m)_+}\) in the definition
of P. These are allowed for all large m. We show
injectivity for all such m. If two tuples coincide in
the residue, write \(w_j\) for their differences and take
the largest J with \(w_J\ne0\). Ignore indices with
zero difference. Clearing the cyclic unit and removing
\(Q_{[t_J,n)}\) gives
\[
            X_j=M^{s_j} Q_{[t_j,t_J)}w_j,\qquad
                    \sum X_j\equiv0\pmod {Q_{[0,t_J)}} .
\]
Use coordinate forms on this nonzero vector everywhere
except at 3 where we replace the last coordinate by the
sum. Since \(|X_J|_3=|w_J|_3\), the product of all form
values obeys
\[
    \prod_{v=\infty,2,3}\prod_j |L_{v,j}(X)|_v
        \le Q_{[0,t_J)}^{-1}\prod_j |w_j|\le 2^{-\epsilon m}.
\]
There is no solution in dimension one since the last
difference has magnitude smaller than \(Q_{[0,t_J)}\).
In higher dimension first divide all coordinates by
\(M^{s_{j_0}}\), where \(j_0\) is the first surviving
index, without changing the product. For
\(n=O(m)\) the integral vector already has log height
\(O(m)\). The displayed product estimate implies a
bounded-coefficient nonzero integral dependence by
the rational Subspace Theorem. Indeed apply the theorem
with a sufficiently small fixed negative power of
height to the primitive vector. For bounded primitive
height the same conclusion is immediate. But the
2-orders of consecutive nonzero terms are separated
by at least \(\epsilon m\), since
\[
       v_2(X_j)\le s_j\log M+\log|w_j|
                         \le t_j\log M-\epsilon m .
\]
No bounded-coefficient relation is possible. The cost
from shrinking the ranges is at most \(l\epsilon m\).
Letting \(\epsilon\downarrow0\) proves (11) when
\(n=O(m)\).

For clarity, the **hypothesis for this refinement is
\(n=O(m)\)**. It holds for instance for any clocks of
mean grade bounded away from zero. With unrestricted
date gaps it is possible for very large powers of M to
repeat modulo Q, so the height restriction matters.

## 6. Finite checks

Run `python3 -B check_restrict.py` in this directory.
The exact checks include all clocks of total grade at
most five at the three choices \((L,n)=(1,5),(2,4),(3,3)\).
They verify the lift bijection on 11,208 paths, the
phase differences on 864,897 pairs sharing labels of
one interval, and the cardinality and multiplicity
bounds on 5,664 progressions. They also verify (7) for
1,546 sumsets at rank zero or one. These tests concern
the finite identities and bounds. They do not check
the limiting arguments.
