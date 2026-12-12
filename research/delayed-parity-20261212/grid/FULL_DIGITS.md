# A bound on long runs in the full digits of every simple path

**PROPOSED written theorem G23.** Let the positive odd states
\(x_0,\ldots,x_{N-1}\) be distinct, with
\[
         2^{a_i}x_{i+1}=3x_i+1,\qquad
         \gamma=\log_2 3,\qquad
         H_i=\log_3 x_i .
\]
A run means a maximal interval of equal bits in the ordinary
binary expansion without padding, including the two ends.
For \(0<\delta<1\), count **all** runs of length at least
\(\delta\log_2 x_i\) on all N dates, with multiplicity.
Denote their count by \(R_\delta\). Then uniformly over simple
paths, as \(N\to\infty\),
\[
 \boxed{\displaystyle
  R_\delta\le(1-\delta)
       \left(H_0+\sum_{i<N-1}(H_{i+1}-H_i)_+\right)+o_\delta(N).
       }                                                          \tag{1}
\]
Since \(a_i\ge2\) gives no positive increment and
\(\sum_{i<N}1/x_i=O(\log(N+1))\) by distinctness, the right
side equals
\[
      (1-\delta)\left(H_0+(1-1/\gamma)
                          \#\{0\le i<N-1:a_i=1\}\right)
                       +o_\delta(N).                              \tag{2}
\]
In particular on **any fixed nonrepeating positive odd orbit**
the upper density of dates with even one such run is at most
\((1-\delta)(1-1/\gamma)\). For any fixed positive fractional
run threshold at least \(1/\gamma=0.63092\ldots\) of the
dates in lower density have no such run anywhere in the full
expansion. No lower or upper growth rate of the trajectory is
assumed.

This is an obstruction to repeated occurrence of long runs on
a possible escape. It does not force a descent. The estimates
are ineffective. The ingredients are the rational S-adic Subspace
Theorem at infinity, two and three as in
[REALIZATION §2](../gates/REALIZATION.md), and the run and
rank ideas of [LONG_RUNS](LONG_RUNS.md) and
[RECTANGLE](RECTANGLE.md). We give the proof below, including
the additional argument for changing heights. No December 11
preprint is used.

## 1. A local bound charged to connected height components

Fix \(1<q<K\) and \(0<\epsilon<\delta\).
Consider an interval I of at most \(KM\) consecutive dates
with \(M\to\infty\) real. Select the dates
\[
                       T=\{i\in I:M\le H_i<qM\}.
\]
For \(v\ge0\) let \(n_I(v)\) count the connected components
of \(\{i\in I:H_i\ge v\}\) **meeting T**. A connected component
is a run of consecutive dates, using all dates of I for
connectivity, even those outside T. Write \(R_\delta(T)\)
for the counted runs on T. We will prove, uniformly,
\[
    (1-\epsilon/\delta)R_\delta(T)
       \le (1-\delta)\int_{\epsilon M}^{qM} n_I(v)\,dv
                                          +o_{\epsilon,q,K,\delta}(M).
                                                                     \tag{3}
\]
When T is nonempty the integral is at least \((1-\epsilon)M\).
Consequently for any \(\eta>0\) and sufficiently large M the
error in (3) can be replaced by \(\eta\) times the integral,
also when T is empty. This feature will allow summation over
all occupied scales.

### Local coordinates

Discard dates before the first member of T, if any. This
does not change \(n_I\). Number dates locally starting there
at zero and use \(L=\lfloor\log_2 x_0\rfloor\),
\(E_i=\sum_{j<i}a_j\). Define
\[
        X_i=2^{E_i-L}3^{-i}x_i
         =2^{-L}x_0\prod_{j<i}(1+1/(3x_j)).
\]
We have \(1\le X_i\le (2+M)^{O_K(1)}\) by distinctness,
\(L=O_q(M)\), and \(E_i=O_{q,K}(M)\) by this identity
and \(x_i\ge1\). In particular
\[
       (E_i-L)/(\gamma M)
                 =i/M-H_i/M+O_K(\log(2+M)/M).                    \tag{4}
\]
If \(H_l\ge sM\) throughout the interval between two dates
i and j, then
\[
                  |X_i-X_j|\le 3^{-sM+o(M)}                      \tag{5}
\]
uniformly, by summing the individual increments in the product.

Each counted run of length l at a date \(i\in T\) has upper
endpoint F, so its positions end at \(F-1\). There is a
positive odd multiple \(2^F c\) within \(2^{F-l}\) of \(x_i\).
Use the lower boundary of the block for zeros and the upper
one for ones, as in LONG_RUNS §2. Put
\[
 \begin{split}
      e&=v_3(c),\qquad u=3^{-e}c,\qquad
      B=i-e,\qquad A=F+E_i-L,\\
      Y&=2^A3^{-B}u,\quad
      b=B/M,\quad h=A/(\gamma M),\quad r=b-h,\quad t=i/M,\\
      p(i,Y)&=\min(H_i/M,-M^{-1}\log_3|X_i-Y|).
 \end{split}                                                       \tag{6}
\]
Use infinite precision at exact equality before capping.
Each Y uniquely determines \(A,B,u\), since \(\gcd(u,6)=1\).
Signed powers are allowed. These exponents and \(\log u\)
are \(O_{q,K}(M)\) in magnitude. Here and below \(o(1)\) in
the local argument permits the fixed parameters in (3).
We have
\[
 \begin{split}
 b&\le t,\quad r\ge-o(1),\qquad
 t-h=H_i/M-F/(\gamma M)+o(1)\ge-o(1),\\
 p(i,Y)&\ge t-h+l/(\gamma M)-o(1)
                      \ge t-h+\delta H_i/M-o(1).                  \tag{7}
 \end{split}
\]
Indeed \(F\le\log_2 x_i+1\), and multiplying the run error
by \(2^{E_i-L}3^{-i}\) gives the uncapped precision bound.
The cap respects it up to \(o(1)\) since \(F\ge l\).
Also \(Y\le3^{o(M)}\) by proximity to \(X_i\), giving
\(r\ge-o(1)\) by \(u\ge1\).

Group runs by **exactly identical** Y. Distinct runs on one
row have different F and thus different Y. For each group
choose an occurrence maximizing \(p(i,Y)\), and put
\(p=\max_i p(i,Y)\) over this group and \(d=p-r\).
All its dates satisfy by (7)
\[
                 b\le t\le h+(1-\delta)p+o(1),\qquad
                 d\ge\delta-o(1).                                \tag{8}
\]
The upper bound uses \(p(i,Y)\le H_i/M\).
Thus the number of occurrences in one group is at most
\[
          M((1-\delta)p-r)+o(M)
                           \le M(1-\delta)d+o(M).
\]
This uses the largest precision even if it is attained only
on a late occurrence. In the remaining argument we use just
the chosen maximizing date of each group.

### Boundedly many groups on the local scale

Every group has some s from a fixed finite grid in
\((0,q)\) with \(r+\delta/8<s<p-\delta/8\) for all
large M. Fix one such s. Among components of the dates with
\(H_i\ge sM\) only boundedly many contain chosen occurrences
at this s. Each after the first must rise to at least
\((s+\delta/8)M\) from below \(sM\), and \(H_{i+1}-H_i\le1\).
Within any one such component, (5) gives for distinct centers
\[
   3^{M(\min(h_i,h_j)-\max(b_i,b_j))}
              \le |Y_i-Y_j|\le3^{-sM+o(M)} .                    \tag{9}
\]
Here subscripts on the center parameters index groups.
The lower bound follows by factoring out the common powers
at two and three, leaving a nonzero integer. Thus the h values
are separated by at least \(\delta/16\) for large M since
both r values are at most \(s-\delta/8\). They lie in a bounded
interval. This proves the required uniform bound on the number
of groups.

## 2. A rank bound across separate components

Pass along any sequence to a subsequence with fixed number n
of groups, labeled by their selected occurrences in chronological
order, breaking ties arbitrarily. Take limits of all
\(b,h,r,p,d,t\), reusing these symbols for the limits, and
of the minimum of \(H_l/M\) between each pair of selected
dates. Denote the latter by \(m_{ij}\). The heights throughout
the local interval after discarding the prefix are bounded
in units of M by \(q+K\). We have \(0\le r_i<p_i\le q\)
and \(d_i\ge\delta\).

For almost every \(s\in(0,q)\) put
\[
     L_s=\{i:p_i>s\},\qquad H_s'=\{i:r_i>s\},\qquad
     A_s=L_s\setminus H_s'.
\]
Partition \(L_s\) into classes by \(m_{ij}>s\).
This is the eventual component partition at height \(sM\)
on the selected dates with precision above s.
Let \(c(s)\) be its number of classes. Then
\[
             c(s)\le\liminf n_I(sM)                               \tag{10}
\]
since every selected date is in T. We avoid the finitely many
parameter and pair-minimum boundary values.

Choose a rational linear subspace W of smallest dimension R
containing the vectors of distinct centers \((Y_i)\) along an
infinite subsequence, and pass to it. Assume \(n>0\), since
otherwise (3) is immediate. Write \(f_i\) for the coordinate
forms on W, \({\rm rk}(J)\) for the dimension of their span
on an index set J, and
\[
    D_s=\operatorname{span}\{f_i-f_j:i,j\text{ in the same
                                      class at }s\}
                         \ \subset W^* .
\]
We claim that
\[
           \dim D_s\ge |A_s|-c(s)+R-{\rm rk}((H_s')^c) .          \tag{11}
\]

First project modulo the span of the forms with indices
outside \(H_s'\). The image of \(D_s\) contains the images of
all \(f_i,\ i\in H_s'\) whose class contains an active index
in \(A_s\). In each class with no active index the differences
lose at most one dimension compared with all its coordinates.
Thus the image has dimension at least \(R-{\rm rk}((H_s')^c)\)
minus the number of classes with no active index.

In the kernel we use active differences in each class with
active indices, anchored at an active index of largest h.
We show **all these differences together are independent**.
Inside one class the active h values are distinct and for
every active pair
\[
                   \min(h_i,h_j)\le\max(b_i,b_j)-s               \tag{12}
\]
by (9), since the selected precisions exceed s.
Indeed equality of h values would contradict \(r_i,r_j<s\).
So the normalized binary order \(v_2/(\gamma M)\) of
each selected difference tends to its non-anchor h.

For two classes in chronological order choose a date between
them with limiting time u in units of M and limiting height
below s in units of M. Such a date is obtained by taking the
minimum between the last selected date of the earlier class
and the first of the later one, passing to a subsequence if
needed. In the earlier class every non-anchor h is at most
\(u-s\) by (12) and \(b_i\le t_i\). But in the later class
every h exceeds \(u-s\). Indeed by (7) and the positive run
length, at its selected date \(i\) with limiting height y
in units of M,
\[
           h\ge t-y+\delta,\qquad y\le s+t-u ,
\]
where the latter uses the upper rise of one per step from
the intervening date. This proves strict separation across
classes, even when some anchor h values coincide.
The selected differences therefore have distinct limiting
normalized binary orders. A fixed nonzero rational relation
on W would give a unique term of least order, which is
impossible. The kernel contributes at least \(|A_s|\) minus
the number of classes with active indices. This proves (11).

## 3. Paying for the ranks

The spaces \(D_s\) decrease as s increases, changing only
at the finitely many listed boundary values. At infinity
select a basis of forms on W by taking the differences of
largest weight first, extending by independent differences
as the weight decreases, then completing with coordinates.
The weight of \(f_i-f_j\) is \(\min(p_i,p_j,m_{ij})\).
Its evaluated absolute value is at most three to the power
minus M times this weight plus \(o(M)\), by (5) and the
chosen precisions. Coordinates alone are at most \(3^{o(M)}\).
Thus the normalized base-three log of the product at infinity
is at most
\[
                         -\int_0^q\dim D_s\,ds+o(1).
\]
At two choose a coordinate basis minimizing the sum of
\(-h_i\), and at three one minimizing the sum of \(b_i\).
These are the limiting normalized exponents of the two
local absolute values since the residual integers u are
prime to six. The sum of the two minima is at most the
minimum of \(\sum_{i\in B}r_i\) over coordinate bases B.

In any fixed coordinate chart on W from such a basis, a
common factor \(2^{O_{q,K}(M)}3^{O_{q,K}(M)}\) with nonnegative
integer exponents clears all denominators. Integral heights
are \(3^{O_{q,K}(M)}\) and the three-place product does not
change. The rational S-adic Subspace Theorem gives
\[
           \int_0^q\dim D_s\,ds
                   \le\min_{B\ {\rm basis}}\sum_{i\in B}r_i
                   =\int_0^q(R-{\rm rk}((H_s')^c))\,ds .        \tag{13}
\]
In detail a strict violation yields an exponentially small
product with fixed bases. Dividing by the common integer gcd
does not increase it. The Subspace Theorem in the form of
REALIZATION §2 then forces a fixed proper rational subspace
containing infinitely many vectors, contrary to the choice
of W. Bounded primitive height gives finitely many lines and
dimension one uses the product formula. For the last equality
in (13) take a greedy basis by increasing \(r_i\).

Integrate (11), use (13) and cancel the last integral to get
\[
                       \sum_i d_i\le\int_0^q c(s)\,ds .            \tag{14}
\]
The integral below \(\epsilon\) costs at most \(\epsilon n\),
which is at most \((\epsilon/\delta)\sum_i d_i\).
On the remaining interval use (10) and Fatou's lemma.
Multiplying by \(1-\delta\), and using the count bound in
(8), proves (3) on this extraction. If (3) failed uniformly
one could start with a sequence of violations by a fixed
multiple of M and make the same extraction, a contradiction.

## 4. Summing over changing scales

We detail the removal of the local window and height restrictions.
Write
\[
              V^+=\sum_{i<N-1}(H_{i+1}-H_i)_+ .
\]
It suffices to work with \(H_0=O_\delta(N)\). Indeed each
row has at most \(2/\delta\) counted runs, including the possible
state 1. If \(H_0>2N/(\delta(1-\delta))\), (1) is immediate.
In the remaining range \(V^+\le N\) and
\[
                \sum_{i<N-1}|H_{i+1}-H_i|
                        \le H_0+2V^+=O_\delta(N).                 \tag{15}
\]

Fix \(q>1\) and choose a phase \(u\) uniformly in \([0,1)\).
Use all bins \([M,qM)\) with \(M=q^{j+u},\ j\in\mathbb Z\).
For each bin take the maximal intervals of consecutive dates
with heights in the bin. Discard bins with \(M<M_0\), where
\(M_0\) is a fixed threshold large enough for (3) with its
error absorbed by \(\eta\) times the integral there. Also discard
height zero. This costs \(O_{\delta,q,M_0}(1)\) runs by
distinctness, since all discarded states are below \(3^{qM_0}\).
Split each retained interval into chunks of
\(\lfloor KM\rfloor\) dates and a possible shorter last chunk,
where \(K>q\) is fixed before choosing \(M_0\).

For a chunk I in this construction every date is in T. Thus
\[
       \int_{\epsilon M}^{qM} n_I(v)\,dv
               \le H_{\min I}
                +\sum_{i,i+1\in I}(H_{i+1}-H_i)_+ .              \tag{16}
\]
Indeed count components by their first date at each level
and integrate. Here \(H_{\min I}\) means height on the first
date, not the minimum height value.

We bound the sum of the right sides in (16). Splitting inside
a bin adds at most \(2qN/K\) to the sum of starting heights.
Each extra start costs at most \(qM\) and follows a full
chunk of length at least \(KM/2\). Without those cuts, a
new bin start at date \(i+1\) costs at most
\[
      (H_{i+1}-H_i)_+
       +\sum_{\substack{b=q^{j+u}\\
           \min(H_i,H_{i+1})<b\le\max(H_i,H_{i+1})}} b .           \tag{17}
\]
For a downward crossing the crossed boundary is at least the
new height. For an upward crossing add the positive increment.
This also handles entry from a discarded height. The positive
increments used in (17) were omitted from the within-chunk
sums. Counting the initial date separately and averaging over
u, the expected sum of (16)'s right sides is at most
\[
            H_0+V^+ +2qN/K
               +\frac{1}{\log q}\sum_{i<N-1}|H_{i+1}-H_i|.       \tag{18}
\]
Here the logarithm is natural. For \(0\le a<b\), the expected
sum of bin boundaries between a and b is
\(\int_a^b t\,dt/(t\log q)=(b-a)/\log q\), also at \(a=0\).

Apply (3) in each chunk, sum and average. The left side gives
\((1-\epsilon/\delta)R_\delta\) up to bounded error. The right
side is at most \(1-\delta+\eta\) times (18). Choose
\(\epsilon,\eta\) arbitrarily small, q large, then K large
relative to q. Use (15) and finally take N large enough to
absorb the bounded discarded part. This proves (1).

The clock variation in (1) is important. A local count charged
only to the largest height would not directly sum over pieces
of an orbit with repeated increases and drops. The argument
above counts the components of height superlevel sets so that
the charge across all pieces is the initial height plus the
actual upward variation.
