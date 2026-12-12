# Repeated differences with independent choices of pairs and observation times

**Proposed written theorem with finite checks.** Use the same cycle
assumptions as [RANK_MOMENTS](RANK_MOMENTS.md). The odd states
are distinct, positive, cyclically indexed by i modulo p, with
\[
  2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\qquad s=\min x_i,
     \qquad x_i<4s,\qquad p^{2.53}\le s\le p^{3+o(1)} .           \tag{1}
\]
Fold by \(Y_i=c_i x_i\in[2s,4s)\), \(c_i\in\{1,2\}\), and write
\(r_i\in[0,p)\) for the integer rank of \(Y_i\). We use the rank
rotation of [RANK_MASK §1](RANK_MASK.md) and strict convexity of
the sorted labels as in [SEAM](SEAM.md), from
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
Assume strict convexity directly if desired. As in RANK_MOMENTS,
the length range in (1) can be supplied by AXES and the external
preprint bound on the irrationality exponent of \(\log_2 3\)
cited there. We have not replayed the preprint's formalization.
We need no decoupling theorem here.

Given a fixed integer \(d\ge2\), put
\[
  T=\lfloor p^{0.02}\rfloor,\qquad m=\lfloor p^{0.005/d}\rfloor,
       \qquad \|z\|_p=\operatorname{dist}(z,p\mathbb Z).
\]
Take **any set of at least \(p^{0.998}\) launch dates**.
For p sufficiently large we can choose m ordered pairs of launches
\((i_{q0},i_{q1})\) from this set and m times
\[
                0=t_0<t_1<\cdots<t_{m-1}\le T
\]
with all the following properties.

* All \(2m\) launch windows of radius T are disjoint with the same
  winding calendar. Throughout those windows
  \[
       Y_{i_{q1}+t}-Y_{i_{q0}+t}=H_t>0
               \qquad(-T\le t\le T)                              \tag{2}
  \]
  is independent of q, including dates outside the selected times.
* Set \(I_{qej}=i_{qe}+t_j\bmod p\) for \(e=0,1\). Thus there are
  **\(2m^2\) different observed dates**. Consider every integer
  array \(b_{qej}\) with at most d nonzero entries and
  \(|b_{qej}|\le m\). Write \(\sum bY,\sum br,\sum bI\) for
  the linear combinations of \(Y_{I_{qej}},r_{I_{qej}},I_{qej}\)
  respectively. Then
  \[
   \boxed{
   \begin{split}
    |\textstyle\sum bY|\le\sqrt p
     \quad\Longleftrightarrow\quad&
      b_{q0j}+b_{q1j}=0\quad(\text{all }q,j),\\[-2pt]
      &\textstyle\sum_q b_{q1j}=0\quad(\text{all }j).
   \end{split}}                                                   \tag{3}
  \]
  The two conditions on the right are required together.
  When they hold the sum is exactly zero, by (2).
* For the other two measurements the rule is
  \[
   \boxed{
   \begin{split}
    \|\textstyle\sum br\|_p\le m
      \quad\Longleftrightarrow\quad&
    \|\textstyle\sum bI\|_p\le m\\
      \quad\Longleftrightarrow\quad&
       \textstyle\sum_j b_{qej}=0\quad(\text{all }q,e),\\[-2pt]
       &\textstyle\sum_{q,e} b_{qej}=0\quad(\text{all }j).
   \end{split}}                                                   \tag{4}
  \]
  Again the last two conditions are required together. Then both
  sums vanish modulo p.

Thus on this grid the short relations between ordinary labels
come exactly from the common pair differences, and the short
relations between ranks or dates come exactly from the rows being
translates. These two descriptions differ already for \(d=4\).
For example subtract two representations of \(H_0\) from each
other. The label combination vanishes but neither the date nor
the rank combination is even close to zero modulo p.

## 1. Intersecting a difference fibre with a line

Write \(y_a\) for the label of rank a, so
\(y_a=2s\,2^{a/p}+O(p)\) on the fundamental ranks.
For **any** nonzero h and **any** affine line in the rank plane,
the number of points \((a,b)\) on the line with
\(y_b-y_a=h\) is
\[
                       O\left(1+\sqrt{p^3/s}\right).               \tag{5}
\]
The constant is independent of the line. This complements the
all-directions count in [FREE_LETTERS §1](FREE_LETTERS.md).

Exchange a and b for negative h. If two of the points exist,
strict increase forces the line to have positive slope. Take a
primitive integer direction \((u,v)\) on it with \(u,v>0\).
If \(u=v\) the rank gap is constant. Strict convexity gives at
most one point in this case. Otherwise parameterize the line
by \((a(x),b(x))=(a_0+ux,b_0+vx)\) about an integer point.
The other integer points have integral x by coprimality. Work
on the interval \(0\le a(x)<b(x)<p\). The required points obey
\[
 F(x)=h/(2s)+O(p/s),\qquad
 F(x)=2^{b(x)/p}-2^{a(x)/p}.
\]
For \(\ell=\ln 2\) the derivative satisfies
\[
 F'(x)=\frac{\ell}{p}2^{a(x)/p}R(x),\qquad
 R(x)=v2^{(b(x)-a(x))/p}-u,\qquad
 |R'(x)|=\frac{\ell}{p}v|v-u|2^{(b(x)-a(x))/p}\ge\frac{\ell}{p}.
\]
On each side of a possible zero of the monotone R, the integral
of \(|R|\) over length L is at least \(\ell L^2/(2p)\).
Thus the absolute change in F is at least
\(\ell^2 L^2/(2p^2)\). Two hits on that side are separated by
\(O(\sqrt{p^3/s})\) at most. This proves (5).

## 2. Keeping enough representations after extending the windows

Let \(A=\sum_i a_i\). The rank advances by A modulo p and
\(\gcd(A,p)=1\). The winding \(b_i^*=\lfloor(r_i+A)/p\rfloor\)
satisfies
\[
            2^{b_i^*}Y_{i+1}=3Y_i+c_i,\qquad
        A/p=\gamma+O(1/s),\qquad\gamma=\log_2 3 .
\]
On the radius-T windows there are at most \(2T+1\) winding
words, by the floor cuts of the rank angle. Choose a class of
size \(M\ge p^{0.978-o(1)}\) in the prescribed launch set.
Write \(B_t\) for the common winding sum from 0 to t, with reversed
sign before zero. Then
\[
        B_t-B_u=(t-u)\gamma+O(1),\qquad
                       -T\le u\le t\le T.                        \tag{6}
\]

We use the ternary-first draw of [SEAM §4](SEAM.md) and the
extension of [PAIR_FIBRES §3](PAIR_FIBRES.md). Here are the
parameters and entropy argument. All logarithms are binary except
where marked. Put \(\nu=\log_p s\), \(n=\lceil\log_3(32s)\rceil\).
On the n forward departures starting at time zero, pair each
winding one with its successor if present, leaving singletons
elsewhere. There are \((2-\gamma)n+O(1)\) paired letters of
alphabet size three and \((2\gamma-3)n+O(1)\) singles of size two.
The tag pair can be \(11,12,22\) at a paired letter.
Select any \(k=\lfloor\log_3(M/n^2)\rfloor\) paired letters.
There are enough since \(2.53(2-\gamma)>1\).

Draw a launch uniformly among the M. Draw another independently
conditional on agreement of those selected symbols, meaning
uniformly in the same class of this selection. Write
\(D_t\) for the signed difference of their labels at time t,
\(d_t\) for that of their tags. The ordered pair has entropy at
least \(2\log M-k\gamma\). At any unselected letter of size a
the two symbols agree with probability at least \(1/a\) by
conditional independence with identical laws and Cauchy.
Thus the signed difference of the symbols has entropy at most
\((2-1/a)\log a\), by comparison with weights \(1/a\) for
equality and \(1/a^2\) for each ordered pair of unequal symbols. Selected
letters have zero cost. The signed differences on the n dates
determine \(D_0\) modulo \(2^{B_n}\), hence exactly, since
\(2^{B_n}\ge 3^n/2\) by the floor rule and \(A/p>\gamma\).
Their entropy is at most
\[
     \xi\log s-\tfrac53 k\gamma+O(1),\qquad
     \xi=\frac{(2\gamma-3)3/2+(2-\gamma)5\gamma/3}{\gamma}<0.8528.
\]

For fixed \(D_0\) there are \(O(T)\) choices of \(D_T\) by
(6) and the recurrence with signed error of size at most one.
Then \(D_T\) determines every \(D_t,d_t\) for \(-T\le t<T\)
by reduction modulo 3. The diagonal has probability
at most \(3^k/M\le n^{-2}\). Its contribution to the expected
logarithm of the class size given \((D_0,D_T)\) is \(o(\log p)\).
Since conditional entropy is at most expected log class size,
some nonzero class of size L satisfies
\[
 \log_p L\ \ge\ \tfrac83(0.978)-0.8528\nu-0.02-o(1).
\]
For \(\nu\le3.0001\) this lower bound before the \(o(1)\) exceeds
\(0.029+\max(0,(3-\nu)/2)\). In particular, eventually
\[
              L\ \ge\ p^{0.028}(1+\sqrt{p^3/s}).                  \tag{7}
\]
Order the two launches so that \(D_0>0\) and use \(H_t=D_t\).
Their order is unchanged over the window because they have
common windings and the affine update preserves strict order.
This gives (2) for the entire class. Each launch occurs at most
once in each role by the fixed nonzero difference.


## 3. Selecting many times with separated multipliers

We use nonnegative times here. Set
\[
         h_t=tA-p B_t,\qquad
         \lambda_t=3^t 2^{-B_t}.
\]
Every launch i in the class has \(r_{i+t}=r_i+h_t\) in fundamental
ranks. In particular \(|h_t|<p\) and the \(h_t\)'s are distinct
integers by coprimality. Also
\(\lambda_t=2^{h_t/p}+O(T/s)\), by the bound on \(A/p\).
Hence the \(\lambda_t\)'s are separated by \(\gg1/p\).
In addition to \(t_0=0\), choose \(m-1\) distinct times in
\([1,T]\) so that the following hold for every nonzero integral
coefficient vector with at most d nonzero entries, each of
absolute value at most \(2dm\).

1. On the list of nonzero times the weighted sum has cyclic
   distance greater than m from zero, both using the \(t_j\)
   and using the \(h_{t_j}\).
2. On the list of **all** selected times, including zero,
   \[
                       \left|\sum_j z_j\lambda_{t_j}\right|
                                            \ge 1/p .             \tag{8}
   \]

Indeed start with zero alone, which satisfies (8). When adjoining
a new time there are \(O_d(m^{2d})\) tests using it with nonzero
coefficient, allowing for the choices of positions and coefficients.
For each cyclic test, at most \(O(m)\) exact residues of the weighted
sum are forbidden. For each residue there are \(O_d(m)\) solutions
for t modulo p since the new coefficient is nonzero of magnitude
at most \(2dm\), and A is a unit modulo p. For (8) only \(O(1)\)
times can fail one given test by the multiplier spacing.
Since \(m^{2d+2}\le p^{0.015}\), fewer than T candidates are
excluded. Reorder the selected times by size after the construction.

## 4. Selecting pairs and testing all the grid entries

For each b on the whole proposed grid collect its coefficients at
the launches and nonzero times,
\[
        f_{qe}=\sum_j b_{qej},\qquad
        g_j=\sum_{q,e} b_{qej}\quad(j>0).
\]
There are \(O_d(m^{3d})\) such tests, allowing \(O(m^2)\) choices
of position and \(O(m)\) choices of value at each occupied slot.
Whenever \((f,g)\ne0\) require cyclic distance greater than m
from zero in both cyclic sums
\[
  \sum_{q,e} f_{qe} i_{qe} +\sum_{j>0}g_j t_j,
      \qquad
  \sum_{q,e} f_{qe} r_{i_{qe}} +\sum_{j>0}g_j h_{t_j}.
\]
If every f vanishes, §3 gives the result, since g has at most
d nonzero entries of magnitude at most dm. Otherwise test at
the stage of choosing the **last** pair with a nonzero f.
For any single new test the coefficients on the new pair are
not both zero. There are \(O(m)\) forbidden residues of their
linear combination of ranks, also for the date test by
\(r_i=r_0+iA\bmod p\). Each residue has \(O_d(m)\) lifts to
an integer value because the ranks lie in \([0,p)\). Applying
(5), the \(O_d(m^{3d})\) tests together exclude at most
\[
                      O_d(m^{3d+2}(1+\sqrt{p^3/s}))               \tag{9}
\]
pairs. Disjointness from the already chosen windows removes
\(O(mT)\) pairs by the single occurrence property. The two
windows of a new pair must also be disjoint. A cyclic date
separation of magnitude at most \(2T\) gives \(O(T)\) possible
differences of fundamental ranks, and each such fixed rank gap
supports at most one pair by strict convexity. This costs
another \(O(T)\) pairs.

For the ordinary labels use the common expansion
\[
        Y_{i+t}=\lambda_t Y_i+O(T),\qquad
        H_t=\lambda_t H_0+O(T),
\]
from (6). Given any coefficients b as in the statement, define
\[
       u_q=\sum_j(b_{q0j}+b_{q1j})\lambda_{t_j},\qquad
       v=\sum_j\left(\sum_q b_{q1j}\right)\lambda_{t_j}.
\]
Then
\[
          \sum bY=\sum_q u_qY_{i_{q0}}+v H_0+O_d(mT).              \tag{10}
\]
By (8), each nonzero weight among \(u_q,v\) has absolute
value at least \(1/p\), and each is zero only when every
coefficient of its multipliers is zero.

For each b having at least one nonzero u, impose the extra test
\[
            \left|\sum bY\right|> \sqrt p
\]
at the stage of choosing the **last** pair q with \(u_q\ne0\).
This can be done even if b has nonzero coefficients on later
pairs. For each such pair l, \(u_l=0\) gives
\(b_{l0j}=-b_{l1j}\) at every j by (8). Its exact contribution
is \(\sum_j b_{l1j}H_{t_j}\), already fixed independently of
the choice for l. Each test removes at most one candidate.
Indeed the varying main term in (10) has spacing
\(\gg s/p^2\ge p^{0.53}\) up to a fixed factor, since the
labels in the cycle are separated by \(\gg s/p\) by the rank
estimate. The error \(O_d(mT)\) is much smaller than \(\sqrt p\).
The number of new tests is \(O_d(m^{3d})\), allowing
\(O(m^2)\) positions per nonzero coefficient. Together with
(9) and the window costs, these exclusions are \(o(L)\), by
\(mT\le p^{0.0225}\), \(m^{3d+2}\le p^{0.02}\) and (7).
This finishes the greedy choices.

If all u's vanish, (10) has main term \(vH_0\) alone.
For \(v\ne0\) this has size \(\gg s/p^2\) by (8) and distinctness
of the labels forming \(H_0\). If also \(v=0\) the two conditions
in (3) hold, and (2) gives exact zero. This proves (3).
For (4), collecting the coefficients in either sum gives exactly
the two cyclic tests above, modulo p. If all f and g vanish
the missing column sum at zero also vanishes, by summing the
row sums. This proves (4).

## Scope and replay

[PairGrid.lean](PairGrid.lean) checks the two array identities,
the exact-zero implication, the spacing exclusion for two
candidates, the quadratic span estimate given one-sided
increments, and the exponents for (7). All six axiom reports
on Lean 4.36.0 with Mathlib and warnings as errors use only
\(\texttt{propext}\), \(\texttt{Classical.choice}\) and
\(\texttt{Quot.sound}\). The real derivative estimate, entropy
argument and asymptotic selections are written proofs.

The conclusion rules out many further coincidences on a large
repeated-difference array. It does not rule out the array itself.
