# Controlling all moments between decisions in the cap-five inverse tree

**Proposed written results.** Let \(U=\mathbb Z_3^\times\).
A step from \(z\in U\) chooses any
\[
        e\in\{1,2,3,4,5\},\qquad I_e(z)=(2^e z-1)/3\in U .
\]
A decision is a date at which there are two choices. A
forced date has just one. In the original chain the decision
coins are fair. More generally let the conditional probability
of each available choice at each decision be at least a fixed
\(\delta>0\), with full past dependence allowed.
Put \(p=1/13\).

Prior results include [Weaver 127, Theorems 1 and 5](https://rstation.ai/problems/collatz/papers/127)
on stationary measures, [Weaver 129](https://rstation.ai/problems/collatz/papers/129)
on time versus decisions and fixed-source hitting moments,
[Weaver 131](https://rstation.ai/problems/collatz/papers/131)
on real dimension, and the common-source counting methods
of [Weaver 133](https://rstation.ai/problems/collatz/papers/133)
and [Weaver 134](https://rstation.ai/problems/collatz/papers/134).
In particular 134 already proves Haar occupation and an
averaged complete-return moment of order \(11/10\) for
the original chain at positive odd integer roots. Here
we use a different comparison over **all dates** on two
histories. We obtain all powers, including pathwise control,
and a result for **every** starting unit, even irrational,
with the possible exception of actual absorption.

Use zero-based decision times \(\sigma_j\) in odd inverse
steps, with decision j made at \(X_{\sigma_j}\).
Let \(W_j=\sigma_{j+1}-\sigma_j\), assigning infinity
if decision j occurs but there is no next one. Write
\(\mathcal F_j\) for the history before its coin is tossed.
The following estimate applies when the conditioning
decision exists. Missing later decisions do not qualify.

**Theorem.** There are nondecreasing integers
\(M(b)\ge b+4\), \(\log M(b)=o(b)\), such that for any
starting unit, any of the decision rules above, and
\(j\ge b-1\), \(b\ge1\),
\[
 \Pr(\sigma_j<\infty,\ W_j>M(b)\mid \mathcal F_{j-b+1})
                         \le C b^2 M(b)(1-\delta)^b.              \tag{1}
\]
The constants need not be effective. In fact the number
of strings of b decisions from a given decision state
for which the last waiting time exceeds \(M(b)\) is
at most \(C b^2 M(b)\), independently of probabilities.

On paths that never hit p, almost surely
\[
              \sup_{m\ge1}\frac1m\sum_{j<m} W_j^s<\infty
                        \qquad(0<s<\infty).                     \tag{2}
\]
For a fixed rational unit of odd numerator and odd
denominator different from p,
\[
                    \sup_{j\ge0}\mathbb E W_j^s<\infty
                        \qquad(0<s<\infty).                     \tag{3}
\]
In particular for the **original** chain at every unit,
the empirical state law tends almost surely to the
normalized Haar law on U if p is never reached, and to
\(\delta_p\) otherwise. An irrational input cannot reach p.
For every strictly positive rule determined by finitely many
trits, the corresponding statement holds with the nonatomic
stationary law of 127 in place of Haar. Complete return
lengths to \(2+3\mathbb Z_3\) satisfy the pathwise
analogue of (2) and, at the rational inputs of (3), the
averaged expectation bound of 134 with **any** finite
power. See §5 for the resulting empirical moments.

## 1. A short proof of a sparse recurrence bound

We use the p-adic Subspace Theorem over the rationals
as in [Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
For fixed dimension \(r\ge2\), take r linearly independent
rational forms at each of infinity, two and three. If
the product of all their local absolute values at a nonzero
integer vector v is less than \(\|v\|_\infty^{-\epsilon}\)
for a fixed \(\epsilon>0\), the vectors lie in finitely many
proper rational subspaces. Here the infinity norm is the
ordinary maximum of the absolute values. The integral form
follows from the primitive one by removing the gcd. Doing
so can only decrease the product and the height.

Consider a string of **nonzero ordinary integers**
\(D_0,\ldots,D_d\) with
\[
          3D_{i+1}=16D_i+c_i,\qquad |c_i|\le e^A,\quad A\ge1.     \tag{4}
\]
If at most m increments \(c_i\) are nonzero, then
\[
                      d\le4\log|D_0|+C_m A .                    \tag{5}
\]
The coefficient of the initial logarithm is independent of m.
Only the qualitative theorem in each fixed dimension is needed.

If (5) fails at some fixed m, take a sequence with
\(d\to\infty, A=o(d),\ \log|D_0|\le d/4\). Expand
\[
       3^d D_d=16^dD_0+
          \sum_{0\le i<d} 3^i 16^{d-1-i}c_i .                  \tag{6}
\]
Take a subsequence on which the number of nonzero summands
is fixed and each ordered index divided by d has a limit.
Group the terms by their limiting ratio \(\theta\), putting
the root term in group zero. Delete any zero group totals,
passing to a subsequence with fixed surviving groups.

Group zero survives. If it contains all increments with
indices through \(l-1\), with l one past its last index
(or zero if there is none), its value is
\(v_0=16^{d-l}3^l D_l\), with \(l=o(d)\).
Thus \(|v_0|\ge16^{d-o(d)}\), and its 3-order satisfies
\[
                 v_3(v_0)\log3\le d/4+o(d),
\]
since \(\log|D_l|\le\log|D_0|+o(d)\) by (4).
At the three chosen places the product of the absolute
values of this coordinate is at most
\(\exp(d/4+o(d))\), using the same factorization.
For any other surviving group take its first and last
indices u and v. Divide its total by
\(3^u16^{d-1-v}\). This leaves a nonzero integer of
size at most \(e^{o(d)}\), since \(v-u=o(d)\).
Hence its product at the three places is \(\le e^{o(d)}\),
and the ordinary log magnitude of that coordinate is
\[
             d\big((1-\theta)\log16+\theta\log3\big)+o(d).
\]
All surviving coordinates are therefore exponentially
separated in ordinary absolute value, with group zero
the largest.

If only group zero survives its 3-order contradicts (6).
Otherwise take the coordinate forms at all places, replacing
the group-zero form at three by the sum. The product is
bounded by
\[
           \exp\{d/2-d\log3+o(d)\}.
\]
Indeed (6) gains at least \(3^{-d}\) at the cost of
removing the earlier group-zero valuation factor. The
ordinary height is at most \(\exp((\log16+1/4)d+o(d))\).
Thus the theorem applies, for example with exponent
\(1/10\). No fixed nontrivial rational linear relation
can persist among exponentially separated coordinates,
a contradiction proving (5).

Here is the consequence we need. If the initial value and
all increments in (4) are bounded in absolute value by
\(e^{C(b+1)}\), and there are at most \(C(b+1)\) nonzero
increments in total, then
\[
                             d\le e^{o(b)} .                    \tag{7}
\]
This means a common upper function with logarithm \(o(b)\)
as \(b\to\infty\), for each fixed C. Indeed throughout,
\(\log |D_i|\le C'(b+1)+C'i\) with \(C'\) independent
of m. Split the interval into packets of at most m nonzero
increments, using at most \(C(b+1)/m+1\) packets, attaching
all zero increments to neighboring packets or using one
packet if there are no nonzero ones. By (5) a packet beginning
at date t ends by date \(K t+K_m(b+1)\) with K independent
of m. Thus the limsup of \(\log(1+d)/b\) is at most
\(C\log K/m\). Let m increase. The bound is finite also
for each fixed b by (5).

## 2. Two paths from the same state

The rows modulo nine are
\[
\begin{array}{c|rrrrrr}
z\bmod9&1&2&4&5&7&8\\\hline
e&2,4&1,3&2&3,5&4&1,5
\end{array}
\]
as checked by the unit test. A forced two leads to a
decision on the next date, and a forced four is equivalent
to \(v_3(13z-1)\ge2\). At every step
\[
              3(13I_e(z)-1)=2^e(13z-1)+(2^e-16).                \tag{8}
\]
In particular a four reduces the valuation by one when
it is finite. The only infinite forced path is at p. A
finite prefix with at most b decisions uses at most
\(2b+1\) labels different from four, by charging each
forced two to the next decision, with one possible leftover.

Compare two paths of the same length T beginning at the
**same arbitrary** \(z\in U\), each using at most b
decisions. Use superscripts u and v, and write
\(S_i^u=\sum_{j<i}e_j^u\), with zero-based labels. Set
\(K=2b+2\),
\[
     D_i=2^{K+4i-S_i^u}(13X_i^u-1)
                      -2^{K+4i-S_i^v}(13X_i^v-1).
\]
The exponents are between 0 and \(8b+5\). The recurrence
(8) gives (4) with
\[
 c_i=2^{K+4(i+1)-S_{i+1}^u}(2^{e_i^u}-16)
             -2^{K+4(i+1)-S_{i+1}^v}(2^{e_i^v}-16).
\]
There are at most \(4b+2\) nonzero increments, of size
\(e^{O(b+1)}\). Although defined on arbitrary trits,
each \(D_i\) is an ordinary integer. In fact \(D_0=0\),
the recurrence gives a rational with denominator dividing
\(3^i\), and trit integrality is automatic from the
original definition.

Any consecutive stretch of nonzero \(D_i\) begins with
an integer of size at most \(e^{O(b+1)}\), by the update
from zero. By (7) choose a common integer \(L(b)\ge1\)
with \(\log L(b)=o(b)\) such that **every interval of
\(L(b)\) consecutive dates** in \([0,T]\) contains some
\(D_i=0\). Call this an alignment. At that date
\[
            v_3(13X_i^u-1)=v_3(13X_i^v-1).                       \tag{9}
\]
This includes the infinite valuation case. Thus if one path
has a string of forced fours starting at an alignment, the
other path also has those forced fours for the entire
string within the compared dates. This follows directly by
(8) and equal valuations. It is unnecessary to assert that
paths which once diverged can never align again.

## 3. Counting the decision strings

Start at a decision state and abbreviate \(L=L(b)\).
Consider strings giving b actual decisions, with the wait
after the last decision greater than \(L+3\), possibly
infinite. If no string qualifies there is nothing to prove.
In any qualifying path let t be the date of its last decision
in this string. Immediately after its outgoing step there
must be at least L forced fours. The only possible forced
two before the next decision is at its last forced step.

Take a reference string with the latest t. Among the
reference steps up to and including that decision there
are at most \(2b+1\) steps which are not forced fours.
Each possible t is at or within L dates after such a
step, or among the first L dates. Otherwise the preceding
L dates ending with t are all forced fours on the reference.
Compare through date t with the candidate. An alignment
in those L dates, followed by (9), would make t a forced
four on the candidate too, impossible. There are consequently
\(O(b L)\) possible t, even if the reference length is
arbitrarily large.

At any one t compare two qualifying strings through the
appended L forced steps. There is an alignment at some date
in \([t+1,t+L]\). The increments of (4) vanish starting
at \(t+1\) on the appended stretch, so necessarily
\(D_{t+1}=0\). If the clocks \(S_{t+1}\) are identical,
this implies equality of the two endpoints at that date.
The word of \(t+1\) labels is then identical. Indeed,
at fixed grade and total clock, the intercept numerator
of a word is
\[
        \sum_{i=1}^{t+1}3^{i-1}2^{S_{t+1}-S_i}.
\]
Different words differ at a least power of two, with odd
coefficient in the difference. The endpoints at common
source and clock recover this numerator. Finally there are
only \(O(b)\) clocks at fixed t, by the non-four count.
Thus the number of qualifying strings is \(O(b^2 L)\).

Increase \(L(b)+3\) to a nondecreasing majorant
\(M(b)\ge b+4\) by taking a running maximum, still with
\(\log M(b)=o(b)\). Each decision string has conditional
probability at most \((1-\delta)^b\). Starting this count
at decision \(j-b+1\) proves (1).

## 4. The entire sequence of waits

Use \(p_b=\min(1,C b^2 M(b)(1-\delta)^b)\) for the bound
in (1). Let
\[
     Z_{j,b}=1_{\{\sigma_j<\infty,\ W_j>M(b)\}},\qquad j\ge b-1 .
\]
Use an inert state for missing decisions, with all these
indicators zero once decision j is missing. This can be
implemented in decision time since (8) determines the
whole forced wait after each coin, finite or infinite.
Then \(Z_{j,b}\) is known by \(\mathcal F_{j+1}\), and
its conditional mean at \(\mathcal F_{j-b+1}\) is at
most \(p_b\).

A useful maximal estimate is
\[
    \mathbb E\sup_{m\ge1}\frac1m
                    \sum_{b-1\le j<m} Z_{j,b}\ll b\sqrt{p_b}.   \tag{10}
\]
Split the indices by residue modulo b. On one residue
subtract the indicated conditional means obtaining martingale
differences \(Y_i\), numbering them from 1. Their second
moments are at most \(p_b\). By Doob's inequality,
\(\mathbb E\sup_l|\sum_{i\le l}Y_i/i|\ll\sqrt{p_b}\).
Partial summation bounds every absolute prefix average
of the \(Y_i\) by twice that supremum. Add back at most
\(p_b\) for the means and sum over the b residues,
bounding a residue's denominator below by the number of
terms in it. This proves (10).

Since \(\sum_b p_b<\infty\), only finitely many
\(Z_{j,j+1}=1\) occur almost surely. On paths avoiding p
these exceptional waits are all finite. All other waits
satisfy
\[
    W_j^s\le M(1)^s+\sum_{b=1}^j M(b+1)^s Z_{j,b}
\]
by taking the first threshold large enough. By (10)
the expected sum over b of the weighted maximal averages
is finite, since \(\log M(b)=o(b)\). This proves (2),
simultaneously for all finite powers by intersecting at
positive integral powers.

At a rational start \(x=N/q\) as in (3), every visited
state has denominator dividing q and odd numerator,
including before any reduction. It cannot reach p from
another such state, since its one-edge predecessors would
be \(16/(13\cdot2^e)\), with both numerator and denominator
odd only at \(e=4\), the fixed point itself. All waits are
finite. Apply (7) also to a **single** prefix of at most
b decisions via the nonzero integers
\[
            D_i=2^{K+4i-S_i}q(13X_i-1) .
\]
The initial size and all increments are at most
\(e^{O_x(b+1)}\) by (8). This bounds its entire duration
by a deterministic function \(M_x(b)=e^{o_x(b)}\),
which we may take increasing. In particular
\(W_j\le M_x(j+1)\), using the prefix through the next
decision state, without its outgoing step. Add
\(M_x(j+1)^s Z_{j,j+1}\) to the threshold bound above.
Its expectation tends to zero and the other terms have
uniformly bounded expectation, proving (3).

## 5. Occupation and return rewards

For a nonabsorbed path, a date with \(v_3(13X_t-1)\ge k\)
has at least \(k-1\) forced steps before another decision.
Apart from a finite initial segment, these dates therefore
lie in decision intervals with \(W_j\ge k\). Up to date N
there are at most \(N+1\) intervals, even including an
unfinished last interval. By (2) at power two,
\[
    \limsup_N N^{-1}\#\{t<N:v_3(13X_t-1)\ge k\}
                                  \le C(\text{path})/k.         \tag{11}
\]
This conclusion requires no stationarity. For a fixed
finite-trit rule with all legal choices of positive
probability, the lower bound \(\delta>0\) is automatic.
The kernel is Feller. Every empirical subsequential limit
is almost surely stationary, by the martingale difference
strong law for the countably many cylinder indicators
and telescoping, with continuous tests obtained by uniform
approximation. The sets in (11) are clopen, so these limits
have no atom at p. The stationary classification of 127
now proves the stated empirical convergence. The only other
case is hitting p, which forces all subsequent labels four.
The inverse branches take irrational trits to irrational
trits and hence the latter case cannot occur there.

For clarity take the return class \(C_2=2+3\mathbb Z_3\),
and include the initial entrance as a piece if necessary.
Take \(L_i\) to be the successive piece lengths and
\(B_i\) the numbers of decisions made in them, excluding
the outgoing step from the right endpoint. Reaching
\(C_2\) is always one of the two available outcomes of a
decision, by the table, so the probability of making
at least r decisions before a piece ends is at most
\((1-\delta)^{r-1}\) conditional on its start. This
estimate applies before any absorption, counting only
actual decisions. If absorbed, stop the final count there
and set further decision counts to zero. Thus for each
fixed s, \(B_i^s\) has uniformly bounded conditional
second moments and \(\sum_{i<n}(1+B_i)^s=O(n)\) almost
surely by the martingale difference strong law.
Also \(H_n=\sum_{i<n}B_i\) satisfies
\(\Pr(H_n>j)\ll e^{-c j}\) for \(j>C' n\), by iteration
of the uniform conditional exponential moment bound.

On paths without absorption, all these returns occur
almost surely. Each piece is the sum of lengths of its
intersections with at most \(1+B_i\) consecutive decision
intervals, allowing the initial forced segment as well.
For \(s\ge1\), Hölder within each piece and then
Cauchy–Schwarz over all intersections give
\[
 \sum_{i<n} L_i^s \le
  \left(\sum_{i<n}(1+B_i)^{2s-1}\right)^{1/2}
  \left(\sigma_0^{2s}+\sum_{j\le H_n} W_j^{2s}\right)^{1/2}.   \tag{12}
\]
Indeed the intersections within one decision interval
have total length at most its wait. By (2) both factors
are \(O(\sqrt n)\) almost surely. At the rational inputs
of (3) their squared expectations in the sense of second
moments are \(O_x(n)\). For the second factor use
\[
  \mathbb E\sum_{j\le H_n} W_j^{2s}
  \le \sum_{j\ge0}(\mathbb E W_j^{4s})^{1/2}
                       \Pr(H_n\ge j)^{1/2}=O_x(n).
\]
Thus \(n^{-1}\mathbb E\sum_{i<n}L_i^s=O_{x,s}(1)\)
as claimed, with the smaller positive powers immediate.

In the original chain the empirical return-length law
on a nonabsorbed path consequently converges almost surely
in every finite moment to the law of a first positive
return from Haar conditioned on \(C_2\). For each fixed
length r, the numerator counting visits with that return
length is a finite-block test. Its expectation from a
single state is continuous. To replace its time average
by that of the test itself, split dates by residue modulo
r and use the bounded martingale difference strong law
on disjoint windows. Divide by the limiting visit
frequency \(1/2\). Return counts up to the n-th return
give the same limiting probabilities by taking that
subsequence, with at most a bounded boundary error.
The pathwise bounds above at higher powers justify
the passage to moments, and at the rational inputs of
(3) the higher moment expectation bounds give convergence
in mean as well. The same argument works for fixed strictly
positive finite-trit rules with their nonatomic stationary
law (positive on \(C_2\) by 127).

This changes the decision and return estimates for the
inverse chain. The nondegenerate random choice at a decision
is essential to (1) as a probability estimate. These results
do not imply that an actual forward Collatz trajectory has
such choices.
