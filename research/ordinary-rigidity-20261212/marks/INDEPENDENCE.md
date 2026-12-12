# Independent ordinary orbit labels at distinct rational slopes

**Proposed written theorem.** Take \(d\) fixed positive rational numbers
\(\lambda_i\) satisfying
\[
       \lambda_i/\lambda_j\notin 2^{\mathbb Z}3^{\mathbb Z}
                    \qquad (i\ne j).
\]
For \(T(2v)=v,\ T(2v+1)=3v+2\), let \(f_i\) be bounded functions on
the positive integers, each with an ordinary mean \(p_i\), satisfying
\(f_i(Tx)=f_i(x)\) above some fixed height. Then
\[
        \lim_{X\to\infty}\frac1X\sum_{X\le x<2X}
                \prod_i f_i(\lfloor\lambda_i x\rfloor)
                         =\prod_i p_i .                              \tag{1}
\]
For example, if the density reaching one is p, the density of x such
that **both x and \(5x\) reach one** is \(p^2\). If there are distinct
ordinary components, every prescribed assignment of the components
to the distinct slopes occurs with positive density. These statements
involve the actual terminal labels. A limit for the early parity bits
alone would not imply them.

A matched ratio behaves differently. Multiplying x by a fixed
\(2^i3^j\) and rounding changes the ordinary component on a set of
density zero, by the finite-family synchronization theorem. Thus the
group in the hypothesis is the natural obstruction, provided there is
a nonconstant label of mean strictly between zero and one. In no case
does (1) state that any particular initial integer reaches one.

We use the two written arguments
[JOINT](../ramanujan/JOINT.md) and [SPECTRUM](SPECTRUM.md), with
their indicated inputs. The first permits conditioning on a short
interval and observing the actual trajectory up to a high floor. The
second rules out concentration of all the angular frequencies in a
phase window much narrower than the inverse square root of log height.
The passage between them must handle a grade selected from the same
input as the terminal marks.

## 1. A version with translations and large spacing

Take v uniform on V consecutive integers, \(L=\log V\), and let a be
a positive odd integer with \(A_V=(\log a)/L\to A<\infty\) and part
outside a fixed finite set of primes \(V^{o(1)}\). Allow the inputs
\[
      x_i(v)=y_i(v)+O(1),\qquad y_i(v)=\lambda_i a v+r_i,\qquad
                       y_i(v)\asymp aV .                            \tag{2}
\]
The \(r_i\) may be arbitrary real translations subject to these height
comparisons. The integer rounding errors can depend on the input.
We claim \(\mathbb E\prod_i f_i(x_i(v))\to\prod_i p_i\).
Assume \(|f_i|\le1\) by scaling. All convergence below is along the
given sequence. Fix a small \(0<\kappa<1/4\), and set
\[
 N=\lfloor\kappa L/\log2\rfloor,\quad
 \nu=\log2-\tfrac12\log3,\qquad
 t_*=(1+A-\kappa)/\nu,\quad q_*=\frac{\log(aV)-N\log2}{2\nu}.
\]
All logs are natural unless indicated. We stop when the **linear part**
of the current state first falls strictly below \(2^N\), measuring
that part on \(y_i\) but using the actual parities of \(x_i\):
\[
  \tau_i=\inf\{j\ge0:\ 3^{Q_j(x_i)}2^{-j} y_i<2^N\},
                  \qquad q_i=Q_{\tau_i}(x_i).
\]
We allow a failure label if the crossing does not occur. At every
earlier date the true state is at least \((1-o(1))2^N\), since the
intercept in the physical formula is nonnegative and \(x_i/y_i\to1\)
uniformly. Thus the original mark can be read at the stopping time.
The last step must be even. With \(\gamma=\log_2 3\),
\[
 \begin{split}
       t_i(q,v)&=\lfloor\log_2 y_i(v)+\gamma q-N\rfloor+1,\\
       Y_i(q,v)&=3^q2^{-t_i(q,v)} y_i(v)
                  =2^{N-1+\{\log_2 y_i(v)+\gamma q\}},\\
       \tau_i&=t_i(q_i,v).
 \end{split}                                                        \tag{3}
\]
We apply JOINT up to a slightly larger fixed time than \(t_*\), still
strictly below \((1+A)/\nu\). Tightness and the uniform log comparison
show \(\tau_i/L\to t_*\) in probability. Indeed the log of the linear
part through this time is \(\log(aV)-\nu j+O_{\Pr}(\sqrt L)\)
uniformly. This also makes all failures negligible. By the residual
bound of JOINT and (3), with probability tending to one, simultaneously,
\[
          |T^{\tau_i}x_i-Y_i(q_i,v)|\le L^D                           \tag{4}
\]
for a fixed D. The bounded rounding error in (2) is multiplied by a
factor \(O(2^N/(aV))\). The centered paths
\(Z_i(j/L)=(Q_j(x_i)-j/2)/\sqrt L\) satisfy
\[
       (q_i-q_*)/\sqrt L
              =\frac{\log2}{\nu} Z_i(t_*)+o_{\Pr}(1).                 \tag{5}
\]
Indeed substitute \(\tau_i\log2-q_i\log3=\log(aV)-N\log2+O(1)\)
in \(q_i-\tau_i/2\), and use tightness for the change to \(t_*\).
Using \(A_V\) in \(q_*\) is essential for slowly varying spacing.

Partition the v interval into cells of integer length
\[
                       U=\lfloor V2^{-N}e^{-\sqrt L}\rfloor
\]
with a negligible final piece. The normalized grades in (5)
conditioned on their common cell have the limit of **independent**
normal variables of variance
\[
                   \sigma_\kappa^2=(\log2/\nu)^2t_*/4                \tag{6}
\]
in expected bounded-Lipschitz distance over the cells. Indeed
\(\log U/L=1-\kappa+o(1)=\nu t_*-A+o(1)\), so the critical cell result
in JOINT applies at \(t_*\). The error in (5), truncated at two,
also has vanishing mean over cells. In particular on any fixed finite
grid of intervals the joint bin probabilities have vanishing **mean
absolute** errors. No local central limit assumption is used.

## 2. A mark for a cell and a grade bin

Fix \(M>0\) and partition \([-M,M]\) into finitely many intervals of
width at most \(\eta>0\). For a bin I consider the deterministic list
of integers \(q\) such that \((q-q_*)/\sqrt L\in I\), with a fixed
endpoint convention. Use nonempty bins of positive fixed length,
so the list is nonempty eventually. At each i and each v-cell consider
all positive integers within \(2 L^D\) of a value \(Y_i(q,v')\)
for any listed q and any \(v'\) in the cell. Call the cell bad for this
i and I if the mark \(f_i\) is not constant on this whole list of
integers. Uniformly over these bins,
\[
           \Pr_v(\text{bad cell for }i,I)
                     \ll \frac{\eta}{\sqrt\kappa}+o(1).              \tag{7}
\]
The leading constant depends on the fixed height and slope comparisons.
In particular it need not grow as the number of bins increases.

Here is the proof, including both varying clocks. Let \(q_0\) be the
first grade in the bin and \(t_0\) the greatest \(t_i(q,v')\) on
the cell and bin. Put \(G=\lceil\eta\sqrt L\rceil+2\).
The possible times have range at most \(2G+2\) by (3).
**For the sampled v itself** put
\[
                     z=\lfloor 3^{q_0}2^{-t_0}y_i(v)\rfloor .
\]
Then every integer on the list is of the form
\[
       2^e3^g z+c,\quad 0\le e\le 2G+2,\quad 0\le g\le G,\qquad
                              |c|\le \exp(C(G+\log L)).                \tag{8}
\]
Indeed the
variation of \(3^{q_0}2^{-t_0}y_i(v')\) in the cell is
\(O(2^N U/V)=o(1)\), and we allow the full rounding and residual errors.
All z have size between \(2^{N-O(G+1)}\) and \(2^N\).

The law of z can be dominated for our purposes by finitely many
ordinary interval laws. On the **whole** v population the possible
values of \(t_0\) number \(O(1)\), since the maximum occurs at the
last grade and \(y_i(v)\asymp aV\). For each fixed candidate t the
variable \(\lfloor3^{q_0}2^{-t} y_i(v)\rfloor\) progresses with
positive real step of order \(J/V\) over an interval of length
comparable to \(J=3^{q_0}2^{-t}aV=2^{N-O(G+1)}\) up to fixed constants.
Each integer has probability \(O(1/J)\) since \(J\ll V\).
Dropping the condition selecting t only enlarges upper bounds.

For (8) take e actual steps on each candidate. The resulting arms
are \(3^{g+Q_e(c)} z+T^e c\), with grade spread \(O(G)\) and log
total residual weight \(O(G+\log L)\) at center zero. For signed c
this calculation uses the finite signed parity formula. By
[PR222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md),
the chance of failing to join the entire family by
\(\lfloor N/3\rfloor\) further dates on a uniform binary input is
\(O((G+\log L)/\sqrt N)\). This event uses only that many low bits
and transfers by entire periods to the preceding ordinary intervals.
All the actual inputs used here stay above any fixed cutoff, by the
lower bound for z and the halving bound. A join suffices for equality
of all marks even with differing initial e steps. This proves (7).
In particular, there is no union bound over the \(\sqrt L\) possible
values of the selected grade.

## 3. Removing the random grades

Assign to each i and bin a cell mark, for example the mark of the
rounded representative at the first grade and first point of the cell.
On the good event (4), it agrees with the actual initial mark whenever
the actual grade lies in the bin and the cell is good for this bin.
By (5)–(6), for each fixed i the total error probability from bad cells
is bounded by
\[
   \sum_I \Pr\{N(0,\sigma_\kappa^2)\in I\}
                  \Pr_v(\text{bad cell for }i,I)+o(1)
                     \ll\eta/\sqrt\kappa+o(1).
\]
This uses mean conditional convergence on the cells and a **fixed**
finite number of bins. We also lose the normal tail beyond M.
Now replace the joint bin choices by independent Gaussian ones in the
product of cell marks. The cost is \(o(1)\), by the same conditional
convergence against the bounded cell-dependent product.

Let \(p_L(q)\) be the probabilities of rounding \(q_*+\sqrt L Z\)
down to q, where \(Z\sim N(0,\sigma_\kappa^2)\). The rounding changes
only negligible probability at the finitely many bin boundaries.
Using (7) once more, now with these independent choices, permits
replacing the cell marks by \(f_i(\lfloor Y_i(q,v)\rfloor)\).
Send the scale to infinity, then \(\eta\) to zero and M to infinity.
At each fixed \(\kappa\) this proves
\[
 \mathbb E_v\prod_i f_i(x_i(v))
      =\mathbb E_v\prod_i
           \left[\sum_q p_L(q) F_{i,N-1}
                     (\{\log_2 y_i(v)+\gamma q\})\right]+o(1),         \tag{9}
\]
where \(F_{i,n}(z)=f_i(\lfloor2^{n+z}\rfloor)\) on \(0\le z<1\).
Formula (3) defines the ideal coordinates for all integer q, including
the negligible tails. The bracketed averages can still be evaluated
at highly dependent real phases.

## 4. The real phases wash out

For each i the Gaussian grade width \(\sigma_\kappa\sqrt L\) is
\(B_\kappa\sqrt{N-1}(1+o(1))\) with
\(B_\kappa=\sigma_\kappa\sqrt{(\log2)/\kappa}\to\infty\) as
\(\kappa\downarrow0\). On the uniform circle the bracketed function
of phase in (9) differs from \(p_i\) in \(L^2\) by an amount whose
limsup goes to zero, by
[SPECTRUM (1) and its consequence](SPECTRUM.md#consequences).
The center of the grade kernel may be arbitrary. Its total variation
as a sequence in q is \(O(1/(\sigma_\kappa\sqrt L))\).

For completeness this \(L^2\) estimate applies also at the discrete
phases in (9). The continuous v-interval of length V has a pushforward
under \(\{\log_2 y_i(v)\}\) with bounded density by (2), uniformly in
the scales. The squared error as a function of the phase has total
variation \(O(2^N)\) since each rotated profile does and the
coefficient sum is one. The cumulative discrepancy of discrete versus
continuous v on phase intervals is \(O(1/V)\), by monotonicity with
a bounded number of wraps. Thus the additional mean-square error is
\(O(2^N/V)=o(1)\). Telescoping the product in (9), then sending
\(\kappa\downarrow0\), proves (1) and (2)'s asserted limit.

## 5. What is observed

* This applies to fixed hitting indicators. The indicator of reaching y
  is invariant except possibly at y and has an ordinary mean by the
  predecessor density result cited in
  [DENSITY](../fiber/DENSITY.md#1-the-inverse-law-including-a-uniform-lower-bound-near-zero).
  Thus one may prescribe **different actual targets** on the d arms.
  For ternary-unit targets the limit is positive by the same input.
* For a whole component existence of the mean follows, for example,
  from the trivial twists in
  [PR215, native Mellin rigidity (4)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md).
  Each component contains an odd ternary unit. The same mean statement
  applies to the complement of any union of components. The means of
  the countably many components sum to one by
  [PR229, ONEBIT §2](https://github.com/GettysburgResearch/collatz/blob/4f444880aa53850e13c88142e48fc6cda227aebd/research/pursuit-20261211/arithmetic/ONEBIT.md)
  and equality of ordinary and logarithmic means when the former exists.
  Consequently the joint component distribution converges even in
  total variation to the product law, by finite truncation.
* For slopes in the same \(2^{\mathbb Z}3^{\mathbb Z}\) class and
  **proportional** linear parts, fixed rounding errors do not matter.
  One can split v by a fixed denominator in the case \(a=1\), or
  simply count over the actual full integer x for (1). Both rounded
  inputs are \(2^e3^g u+c\) for common u obtained by taking a fixed
  rational divisor and rounding, with nonnegative bounded e,g and
  bounded offsets. The law of u on the full interval is bounded by
  a constant times the uniform interval law. Applying the argument of
  (8) with a fixed family gives a common state with probability
  tending to one. This last observation concerns the full intervals
  of (1), without independent arbitrary translations.

The logarithmic-profile estimate and joint path theorem are indispensable
written inputs in this proof. The conclusion is compatible with a single
component of density one. It does not prove uniqueness of the component,
nor exclude any particular ordinary infinite trajectory.

## Lean verification boundary

[Clocks.lean](Clocks.lean) checks the integer alignment in (8), the
affine lift of a counted join test to every higher binary lift, and
the equality of the initial and terminal marks with different arrival
clocks. Its version uses a lower integer anchor so that all carries
are nonnegative. In the application one may decrease z by two before
rounding up the carry allowance. The physical interval between nearby
linear parts then lies above the changed anchor. The claim about
probabilities of such tests, the conditional Gaussian argument and
the spectrum estimate are separate written arguments.
