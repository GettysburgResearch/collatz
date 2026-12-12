# Keeping the entire future when the sample lies on an analytic curve

**Proposed written theorem.** Use the shortcut map
\(T(2m)=m,\ T(2m+1)=3m+2\). Let \(Q_j(x)\) count the odd steps
in the first j and put \(C_j(x)=(Q_j(x),T^jx)\). Use natural logs
throughout and write
\[
            L=\log M,\qquad \nu=\log2-\tfrac12\log3.
\]

Let \(F_1,\ldots,F_b\) be positive real analytic functions on a
neighborhood of \([0,1]\), linearly independent **modulo polynomials**
over the reals. This means that if \(\sum c_i F_i\) is a polynomial,
then all \(c_i=0\). Shrinking a neighborhood to a connected one is
understood. Take constants \(A_i>1\) and let
\[
        y_i(u)=M^{A_i} F_i(u),\qquad
        x_i(v)=y_i(v/M)+O(1),\qquad 0\le v<M.
\]
Here M and v are integers, and each launch is an integer.
All the bounded errors can be chosen after seeing all paths.
In particular, sampling \(\lfloor v^{a_i}\rfloor\) for any fixed
distinct nonintegral \(a_i>1\) is allowed on \(1\le v\le M\):
first restrict \(v/M\) away from zero, then remove the restriction.
The independence for powers follows by putting \(u=\exp t\) and
using linear independence of exponentials, including the integral
exponents of an alleged polynomial relation.

In fact one can add **any nonnegative real translation** \(B_i(M)\)
to each \(y_i\) before rounding in both rules, with no upper bound.
Use \(y_i(u)=B_i(M)+M^{A_i}F_i(u)\) in what follows.
Fix \(\epsilon>0\). Compare the two laws below, in total variation
with maximum one.

* Choose v uniformly and observe all \(C_{j_i}(x_i(v))\).
* Choose u uniformly in \([0,1)\) and observe all
  \(C_{j_i}(\lfloor y_i(u)\rfloor)\).

Then
\[
 \boxed{\quad
 d_{\rm TV}\ \longrightarrow\
 \begin{cases}
 0 & j_i\ge ((A_i-1)/\nu+\epsilon)L\ \text{for every i},\\
 1 & j_i\le ((A_i-1)/\nu-\epsilon)L\ \text{for some i}.
 \end{cases}\quad}                                                   \tag{1}
\]
Dates are nonnegative integers. The late comparison therefore
applies to **arbitrary moving tests of the full subsequent paths**,
without translating time or grades. It includes the much later
date \(A_iL/\nu\) where an ordinary random start encounters the
small-state problem. We make no claim at the edge of (1).

Here is a stronger version of the zero limit. Fix any
\(0<\kappa<1\) sufficiently close to one in terms of \(\epsilon\).
Partition the unit interval into cells of length
\(\lfloor M^{1-\kappa}\rfloor/M\), with a final shorter cell.
Keep the index of the sampled cell in both laws. We can even replace
the single u in the second law by **independent** uniform \(u_i\)
in that cell, first choosing the common cell by its length.
This independence is conditional on the cell.

### Inputs and relation to earlier results

This uses the probability argument of
[PR 230, FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
and the synchronization estimate in
[PR 222, mixed families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).
Compare [PR 230, PAIR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md)
for a smooth arithmetic progression,
[POLYNOMIAL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md)
for rational polynomial inputs and terminal colors, and
[the power saving here](FAIR_CLOCK.md) for a different question.
We use the written arguments in the cited files with their inputs.
The new sampling step below is a cancellation estimate on average
over **arbitrarily short cells of power size**, even if the first
derivatives at the sampling locations are very large.
No ordinary mean or angular spectrum assumption on a terminal test
is needed for (1).

[Sampling.lean](Sampling.lean) checks the signed-carry identity (6)
at the exact remaining time and both directions of the assertion
that an effective-grade and endpoint match depends only on the
binary residue of the anchor. The probability and analytic
arguments are written mathematics.

## 1. Cancellation inside a cell

Fix \(0<\kappa<1\), \(B<\infty\), and \(0<\delta<1-\kappa\).
Use the cells above. For any real vector \(\theta\) with
\[
             M^{\kappa+\delta}\le R=\|\theta\|_\infty\le M^B
\]
we claim, for some \(c>0\) depending only on these fixed data and
the functions,
\[
 \mathbb E_{\rm cell}\left|
       \mathbb E_{v\mid{\rm cell}}
       e\left(\sum_i\theta_iF_i(v/M)\right)\right|\ll M^{-c},
                  \qquad e(t)=\exp(2\pi i t).                        \tag{2}
\]
The same holds for continuous u. We give a proof also for the
discrete uniform grid with mesh \(M^{-D}\) for any fixed integer
\(D\ge1\), for which \(v/M\) in the display denotes the grid point
and each full cell has \(M^{D-\kappa+o(1)}\) points.

Take \(H=\lfloor M^{D-\kappa-\delta/4}\rfloor\). In the mean over
cells replace each phase factor by its forward average over
\(1\le h\le H\) shifts of the grid index. The total error in
the cell means, averaged in absolute value, is \(O(M^{-\delta/4})\)
by the two ends of each cell. Use Cauchy–Schwarz to bound the
square of the resulting left side by the **global** mean square
of the forward averages. Pairs of shifts with difference
\(<H M^{-\delta/4}\) in modulus cost \(O(M^{-\delta/4})\).
All other pairs give global phases of the form
\[
   S G(u),\qquad M^{\delta/3}\le S\le M^B,\qquad
   G(u)=\sum_i\frac{\theta_i}{R}\,
          \frac{F_i(u+t)-F_i(u+t')}{t-t'},\quad
          S=R |t-t'|,
\]
up to sign, where \(t,t'\) are the shifts divided by \(M^D\).
Here and below the estimates apply for large M. The functions are
defined a little beyond the ends.

Choose an integer \(r>B+2\). There exist \(K\ge r\) and \(c_0>0\)
such that for every such G and every \(u\in[0,1]\),
\[
                  \max_{r\le j\le K}|G^{(j)}(u)|\ge c_0 .             \tag{3}
\]
Indeed otherwise take limits of the base points and of the normalized
coefficients. The divided differences tend with all fixed derivatives
to the first derivatives. By analyticity some nonzero combination
of the \(F_i'\) would be a polynomial, impossible. Equivalently,
take a finite subcover on the compact set of points and directions
for the limiting family, then use uniform convergence.

Choose \(0<\eta<\min(1/2,\delta/(12K))\). Divide the global grid
into groups of \(\lfloor M^{D-\eta}\rfloor\) consecutive indices.
Drop the last fragment at cost \(O(M^{-\eta})\). On each full group
Taylor-expand \(SG\) at the first point up to a fixed degree
\(J\ge K\) with \(\eta(J+1)>B+1\). The phase error is \(O(M^{-1})\).
For the index within the group, starting at zero, the coefficient of
the degree j in (3) has modulus
\[
           \asymp S M^{-Dj}\le M^{-2},\qquad
            S M^{-Dj} (M^{D-\eta})^j\ge M^{\delta/4}.
\]
The [inverse Weyl bound](https://arxiv.org/pdf/0709.3562#page=20)
(Green–Tao, Proposition 4.3, as in [Fair clock](FAIR_CLOCK.md))
therefore gives a power saving on every group. In detail a failure
for a sufficiently small exponent would give an integer
\(1\le q\le M^\xi\) making this coefficient times q within
\(M^\xi M^{-(D-\eta)j}\) of an integer, for
\(\xi<\min(1,\delta/8)\). Conversion of the polynomial basis and
translation by one index cost constants depending on J. Only zero
is possible for the integer, contradicting the lower bound.
This proves (2) after taking the square root. For continuous u
approximate the means using a grid with fixed \(D>B+2\).
The pointwise phase error on a grid mesh is \(O(M^{B-D})\).

## 2. Short binary grids all the way from time zero

Fix an interior horizon \(t_i>0\) in each coordinate, with
\[
                         A_i-\nu t_i>\kappa.                         \tag{4}
\]
In coordinate i take finitely many intervals \([s,t]\subset[0,t_i]\)
with strict gaps **within that coordinate**. Intervals in different
coordinates can agree or overlap. Let \(n_s=\lfloor sL\rfloor\)
and for each interval fix an integer \(g_s=n_s/2+O(\sqrt L)\)
equal to zero if \(s=0\). Use separate indices within each coordinate,
suppressed in the subscripts. If the total duration over all intervals
and coordinates is below a sufficiently small fixed \(\lambda>0\),
we claim that the quantities
\[
           W_{i,s}=\left\{3^{g_s}2^{-n_t} y_i(u)\right\}
\]
are effectively independent uniforms, including conditional on the cell
in mean. Precisely, divide the circle for each into
\(2^{n_t-n_s}3^{E_s}\) equal parts, where \(0\le E_s=O(\sqrt L)\)
is an integer. The joint law of the indices and cell differs by
\(o(1)\) in total variation from independent uniform indices times
the law of the cell. This holds with common grid u or continuous u.

Choose \(\delta>0\) with \(A_i-\nu t_i>\kappa+5\delta\) for all i
and \(\delta<1-\kappa\). Take \(B>\max A_i+2\) in §1. For a fixed
list of m intervals use integer Fourier indices
\(|b_{i,s}|\le2^{n_t-n_s} M^\xi\), where \(m\xi<\lambda\)
and \(\xi/\log2\) is smaller than half each positive gap within a
coordinate. If at least one index is nonzero we can apply (2) with
\[
         \theta_i=M^{A_i}\sum_s b_{i,s}3^{g_s}2^{-n_t}.
\]
The translations add only a constant to the phase of an exponential
sum and do not affect its modulus. The upper bound is immediate.
For the lower bound take a coordinate i
with some nonzero index and omit zero terms. With \(N=\max_s n_t\)
over the remaining terms, take integer coordinates
\(Y_s=b_{i,s}3^{g_s}2^{N-n_t}\). Replacing the largest absolute
coordinate by the sum at infinity, and using the coordinate forms
at 2 and 3, gives product of absolute values at most
\[
       \frac{|\theta_i|}{\max_s M^{A_i}|b_{i,s}3^{g_s}2^{-n_t}|}
                      \prod_s |b_{i,s}| .
\]
Here the denominator is at least
\(M^{\kappa+5\delta-\lambda\log2+o(1)}\), and the product is at
most \(M^{\lambda(1+\log2)+o(1)}\). For \(\lambda<\delta/4\),
a violation of the lower bound in (2) would give a negative
power of M. The [rational Subspace Theorem](CONTACT_TIMES.md)
puts the vectors of polynomial height satisfying this in finitely
many proper rational subspaces, exactly as in POLYNOMIAL §2.
For a single term the conclusion follows directly. In higher
dimension the valuation intervals
\[
    N-n_t\ \le v_2(Y_s)\le\ N-n_s+\xi L/\log2
\]
are separated by diverging gaps. In any fixed nonzero rational
relation the term of smallest 2-adic valuation is unique for
large M, which is impossible. This proves the frequency claim.

Take \(\lambda\) small enough also that
\(\lambda(1+\log2)<c/2\) for the c in (2), **before** choosing
the fixed list or \(\xi\). Smooth each coordinate by independent
circle noise with Fejér density of order
\(\lfloor2^{n_t-n_s}M^\xi\rfloor\). The joint smoothed density
differs from one in supremum norm by \(o(1)\) in mean over cells,
by summing (2) over its frequency box. With probability \(1-o(1)\)
each displacement is at most \(2^{-(n_t-n_s)}M^{-\xi/2}\)
by the bound \(O(1/(H\|u\|^2))\) on an order H kernel.
The probability that a smoothed point is within this distance
of any cell boundary of the corresponding circle partition is
\(o(1)\), since \(3^{E_s}=M^{o(1)}\). This removes the smoothing
and proves the claim. The product with independent resampling
within the parameter cell follows also, by the marginal claims
and the triangle inequality for products.

## 3. Localizing the grades

Let u stand for any of the sampling rules in §2, using \(u_i\)
for a separate parameter when needed. Write
\(z_i=\lfloor y_i(u_i)\rfloor\). For horizons satisfying (4),
the processes, with linear interpolation,
\[
    Z_i(t)=\frac{Q_{\lfloor tL\rfloor}(z_i)-\lfloor tL\rfloor/2}
                  {\sqrt L},\quad 0\le t\le t_i
\]
have independent Brownian limits of variance rate \(1/4\).
For every fixed finite collection of continuity sets of the
limiting law the conditional probabilities given the cell
converge to those probabilities in mean absolute error. Also,
with probability tending to one,
\[
  \max_{i,\,j\le t_iL}
   \left|T^j z_i-3^{Q_j(z_i)}2^{-j}y_i(u_i)\right|\le L^{D_0}            \tag{5}
\]
for a fixed \(D_0\). These conclusions persist with any bounded
integer perturbation at launch.

Here are details of the application of FLOW, to specify the
independence and sampling needed. First, all unconditional
conclusions on *limiting laws* apply also after restriction to
**any moving union of cells of mass bounded below**. Indeed the
total variation error of §2 divides by at most the reciprocal
mass. This implies the asserted mean conditional convergence:
if the mean absolute error stays positive, restrict to the cells
of one sign of error with magnitude bounded below. No pathwise
statement on every cell is intended.

On a short interval \([s,t]\) the entire array of prospective
arms
\[
 \lfloor3^g2^{-n_s}y_i(u_i)\rfloor+c,\qquad
       |g-n_s/2|\le K\sqrt L,\quad |c|\le L^D
\]
is needed only modulo \(2^{n_t-n_s}\) to read its words. At zero
take \(g=0\). This array is read from the single index of §2 with
\(g_s\) the minimum g and \(E_s\) the grade spread. The identity
is obtained by multiplying the integer and fractional parts
of the minimum-grade prediction by \(3^{g-g_s}\). Thus the
full array has the common fair binary input with a phase
subdivision required in FLOW §3. In particular its estimates
(6) and (7) apply simultaneously to residual propagation and
order at grade gaps of at least \(\alpha\sqrt L\) for every
fixed \(K,D,\alpha>0\). This argument uses the real baseline
\(y_i(u_i)\) in the array and allows arbitrary carries c.

For clarity the rest of this application is as follows.

* On rational inputs to each limiting centered grade map,
  normalized increments have the normal marginals from a
  fair tape. Order gives nondecreasing maps. FLOW §4 extends
  independence on strict gaps to touching intervals by inward
  restriction using order and the marginal second moments.
  Across different coordinates no gaps were needed in §2.
  At a subdivision cut the actual endpoint has a polynomial
  carry by (6) of FLOW. Bracket its random grade by deterministic
  rational inputs and use (7) there. Independence of the next
  submap makes it continuous almost surely at the incoming
  grade, as in the composition argument of FLOW §4.
* The small-total-duration argument of FLOW §1 applies to
  intervals from all coordinates together. Each tested map
  over a short interval is approximated in mean square by
  terms involving at most \(m^{3/4}\) of m equal submaps,
  using resampling and order. For any fixed number b' of tested
  maps the expanded square products then involve duration
  at most \(2b'\lambda m^{-1/4}\). Hence only the independence
  proved for small total duration is used. This yields independent
  increments on long partitions. Following the actual arms
  through finitely many cuts propagates (5), with possibly
  increasing but fixed polynomial exponents. Tightness between
  cuts follows by a fixed finite mesh of grade brackets and
  the fair-tape maximum bound as in
  [JOINT §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md).
* At zero the unperturbed integer has an asymptotically fair
  initial tape directly by §2. All bounded offsets merge with
  it, with their grades, by \(\lfloor L^{1/3}\rfloor\) dates
  except on a set of probability \(o(1)\), by the mixed-family
  bound on that tape. The possible initial discrepancy is
  \(o(\sqrt L)\) on the centered scale. The residual bound on
  that first piece holds for all the offsets by the same
  finite-family fair-tape estimate as for one input.

We also use the boundary \(A_i-\nu t_i=\kappa\) in the conditional
conclusion. Back off every terminal date a fixed positive amount,
then send it to zero. The expected conditional cost of changing
the grade, truncated at a fixed constant after normalization,
is its unconditional cost. For the common samples the unconditional
path law holds even slightly farther by choosing smaller \(\kappa\)
in §2. For independent resampling within the cell only the individual
marginals are needed for this cost and (5), and they too are
unconditional continuous samples. The Brownian continuity and the
triangle inequality now give the boundary assertion.

## 4. Matching the actual endpoints, grades and dates

Fix \(0<\kappa<1\) with \(1-\kappa<\epsilon\nu/3\).
Write
\[
 N=\lfloor\kappa L/\log2\rfloor,\quad
 t_i=(A_i-\kappa)/\nu,\qquad
 q_{*,i}=(A_i L-N\log2)/(2\nu).
\]
For each arm stop when the rescaled **range**
\(3^{Q_j}2^{-j} M^{A_i}\) first falls strictly below \(2^N\).
A crossing, if it occurs, is by an even step. By §3, applying
the unconditional bounds on an interval going a little past
\(t_i\), with probability tending to one there is a crossing
and its date divided by L tends in probability to \(t_i\).
At grade q at this crossing its date and rescaled range are exactly
\[
      d_i(q)=\lfloor A_i\log_2 M+q\log_2 3-N\rfloor+1,
             \qquad 2^{-d_i(q)}3^q M^{A_i}\in[2^{N-1},2^N).
\]
The state is within \(L^{D_0}\) of \(2^{-d_i(q)}3^q y_i(u_i)\).
As in
POLYNOMIAL §5, writing \(q_i\) for the crossing grade gives
\[
       (q_i-q_{*,i})/\sqrt L=(\log2/\nu) Z_i(t_i)+o_{\Pr}(1).
\]
This follows by substituting the crossing equation in
\(q_i-d_i/2\) and using tightness at the random date. Truncating
the errors also gives convergence in mean of their conditional
cost. Thus in every fixed finite partition of a bounded window
into grade bins of width at most \(\eta>0\) on this normalized
scale, the **joint bin probabilities conditional on the cell**
converge in mean absolute error to those for independent normals
of variances \((\log2/\nu)^2 t_i/4\).

We show that in a cell and fixed bin, one common output pair
suffices at date \(j_i\), except for cells of small total mass.
For this part restrict to a compact subinterval with
\(|F_i'|\) bounded below for each i. The complement of finitely
many such subintervals can have arbitrarily small mass since the
functions are analytic and nonconstant. Boundary cells can be
discarded. All constants in what follows may depend on this
restriction, removed at the end.

Take \(k\) the smallest grade in a bin for i. Take d the greatest
\(d_i(q)\) in that bin, and let z be the
floor of \(2^{-d}3^k y_i(u)\) at its left endpoint. The range
of this real expression on the cell has length \(O(1)\), since
\(2^{-d}3^k M^{A_i}\ll 2^N\). An actual state at a candidate
crossing in that bin, including any allowed residual from (5),
has the form
\[
         2^e3^g z+c,\qquad e=d-d_i(q),\quad g=q-k,
     \quad 0\le e,g\ll 1+\eta\sqrt L,\quad
             |c|\le\exp(O(1+\eta\sqrt L+\log L)).
\]
At **the common date d**, after e additional steps, its grade
and state have the form
\[
         (k+h,\ 3^h z+a),\qquad
   0\le h\ll 1+\eta\sqrt L,\quad |a|\le\exp(O(1+\eta\sqrt L+\log L)).
                                                                    \tag{6}
\]
Indeed the first e letters are determined by c modulo \(2^e\)
and \(h=g+Q_e(c)\) using the shortcut map on all integers.
It is essential here that the change of actual elapsed time is
exactly e. A comparison only up to a time shift would not imply
(1).

For each bin d is fixed. The anchor lies in a translated interval
of length \(O(J)\), with
\[
          J=2^{-d}3^k M^{A_i}
                       =2^{N-O(1+\eta\sqrt L)}\ \text{up to constants}.
\]
Each anchor value has probability \(O(1/J)\), by the derivative
lower bound and the spacing of the left endpoints of full cells,
using \(J\ll M^\kappa\). No conditioning on the realized grade
was used in this count.

Take \(r=\lfloor c_*L\rfloor\), with
\(0<c_*<\min(\kappa/(3\log2),\epsilon/3)\). For large M we have
\(d+r\le j_i\) in the bounded window. Test all the arms in (6)
simultaneously through r dates. The equality of both effective
grades and endpoints then depends only on \(z\bmod 2^r\):
adding any multiple of \(2^r\) to z adds that multiple times
\(3^{\text{final grade}-k}\) to each endpoint, preserving the
grades. Thus the bad-anchor probability is at most a constant
times its Haar binary value, since \(2^r=o(J)\).
By [mixed families, (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
applied to the whole box in (6), the latter is
\(O((1+\eta\sqrt L+\log L)/\sqrt r)=O(\eta)+o(1)\).
The family size, offset bound and grade span all enter this
estimate. Equality persists through date \(j_i\) and forever.

For each common cell and tuple of bins assign the resulting
output pairs, assigning arbitrary pairs on bad cells. In each
law the error in this replacement is at most the residual and
crossing errors, the mass beyond the window, and a sum over
coordinates and bins of their bad-cell masses **weighted by
their limiting bin probabilities**, plus \(o(1)\). This last
step uses the conditional convergence of bin probabilities for
each fixed partition. Thus no inverse bin-width factor occurs.
The common limiting bin law on every cell gives an \(o(1)\)
total variation error for the finite partition between the
assigned outputs. First send M to infinity, then \(\eta\) to
zero, enlarge the window and remove the compact restrictions.
This proves the late comparison, including the cell and the
independent resampling version.

## 5. Separation before the threshold

Pass to a subsequence with one fixed i in the early case. By
§3 applied to the continuous marginal, with probability \(1-o(1)\)
the final grade q satisfies \(q=j_i/2+o(L)\) and (5) holds.
For every output pair meeting these bounds, the real launch must
lie in an interval of length at most
\[
      2L^{D_0} 2^{j_i}3^{-q}
                   \le M^{A_i-1-\nu\epsilon+o(1)} .
\]
On the compact restrictions used above, the continuous launch
has density \(O(M^{-A_i})\). All M possible output pairs from
the discrete sample together thus capture \(o(1)\) of its
probability there. Remove the restrictions to prove the early
comparison, also with the cell retained. There is no assumption
that the endpoints themselves are distinct.

## 6. A sparse one-bit test

Use the written [uniform one-bit criterion of PR 237](https://github.com/GettysburgResearch/collatz/blob/a8de46561e1866dd81ed6b9ca55acfd94494b8fc/research/delayed-parity-20261212/local/UNWEIGHTED.md)
and its [quantitative version](https://github.com/GettysburgResearch/collatz/blob/a8de46561e1866dd81ed6b9ca55acfd94494b8fc/research/delayed-parity-20261212/local/GAP.md),
with their inputs, including Tao's Proposition 7.3. Take any
fixed nonintegral \(a>1\), and \(n\) an integer such that
\(\nu n=a\log M+o(\sqrt{\log M})\). Put
\[
             P_a(M)=\frac1M\#\{1\le v\le M:
                               T^n(\lfloor v^a\rfloor)\text{ is odd}\}.
\]
If all positive starts reach one, \(P_a(M)\to1/2\). If the least
failure is m, then
\[
                \liminf_{M\to\infty}(P_a(M)-1/2)\gg m^{-2}.          \tag{7}
\]
In particular a single subsequence upper bound of \(1/2+o(1)\)
for \(a=3/2\), say, would suffice. The sampling error tends to
zero for each fixed a, so the absolute constant of the input
inequality carries over without a loss depending on a.
The sample can have arbitrarily small fixed positive power density
exponent relative to its largest member.

Indeed by (1) we may use \(x=\lfloor M^a u^a\rfloor\) for uniform
\(0<u<1\), disregarding \(x=0\) which has probability \(1/M\).
To pass from the closed-interval convention to this range, cut
off \(u<\eta\), then rescale the remaining grid to a unit mesh
in the normalized parameter. Equivalently carry out §§1–5 on
\([\eta,1]\) with the same M, dropping boundary cells. The last
grid point and the change at the first point cost \(O(1/M)\).
Then send \(\eta\) to zero. Write \(b=1/a\). The law of \(u^a\)
is the mixture of uniforms on \([0,t]\) with mixing measure
\[
             b\,\delta_1(dt)+b(1-b)t^{b-1}\,dt,\quad 0<t\le1 ,
\]
as seen by integrating \(1/t\) above a given point. For each
fixed t the rounded law is within \(o(1)\) of uniform on
\(1,\ldots,\lfloor tM^a\rfloor\), and the date is still within
the allowed centered range. Apply the uniform criterion and
bounded convergence or Fatou's lemma.

This changes the sampling problem. The outstanding problem is
to bound the odd proportion **from above** at that date. The
short-grid proof does not extend to the date at which the real
variation of the predictions vanishes. No individual positive
orbit is ruled out by (7).
