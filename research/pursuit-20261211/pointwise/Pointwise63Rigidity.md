# Propagation of neighboring label disagreements in both directions

**PROPOSED written theorem.** Let \(f:\mathbb N_{>0}\to\{0,1\}\) satisfy
\(f(2x)=f(x),\ f(2x+1)=f(3x+2)\) wherever defined. Put
\[
 V_j=2^{-j}\#\{2^j\le x<2^{j+1}:f(x)\ne f(x+1)\},\qquad
 W_j=\sqrt j\,V_j.
\]
For each fixed \(0<a<1\) there are \(c_a>0,C_a<\infty\) such that,
uniformly over these labels and \(aM\le j\le M\),
\[
 \boxed{\qquad W_j\le C_a(W_M+M^{-1})^{c_a},\qquad
                W_M\le C_a(W_j+M^{-1/4}).\qquad}                  \tag{1}
\]
In particular if \(W_M\to0\) on any subsequence, the same holds
**uniformly on every fixed proportional range of octave indices**
\([aM,M/a]\) along it. The direction towards smaller octaves uses
a quantitative inversion of an angular averaging operator.
The direction towards larger octaves uses a restriction to the
rare low-bit strings on which an actual label change is possible.

The [earlier neighbor test](Pointwise63Boundary.md) gives a divergent
sum of dyadic minima for any nonconstant invariant label.
Here a small value of \(W_M\) controls all the other values on
the indicated range. It also implies that the angular profiles
throughout that range agree in \(L^1\), up to rotation and \(o(1)\),
by applying (3) of the earlier test to the smaller index of each
pair. We have no proof of a uniform positive lower bound on
\(W_M\) for a nonconstant label or of its vanishing for the label
of the basin of one.

### Inputs and notation

Logs use base two. Write \(\gamma=\log 3,\ \mu=1-\gamma/2\),
\(R u=u+\gamma\pmod1\) on the circle, and
\[
       F_m(u)=f(\lfloor 2^{m+u}\rfloor)\qquad (0\le u<1).
\]
All circle norms use Lebesgue probability. The inputs are

* [The specified progression estimate](../symbolic/Symbolic63Transfer.md)
  with depth at most \(1/20\) of the binary interval-length exponent,
  applied to an invariant label.
* [Counted translation merger on binary cylinders](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md),
  in the form also used in
  [the nearby-factors estimate](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_b/NEAR_EQUAL_FACTOR_FATES.md).
  For fixed integer \(b\ge1\) and clock n the proportion of residues
  modulo \(2^n\) where \(x,x+b\) fail to have equal endpoints and
  equal odd counts at n is
  \(O(\sqrt{(1+\log(2+b))/n})\), uniformly in b.
  Successful agreement holds on every lift. In particular
  \(W_m\ll1\).

We will use the following consequences. First, on an arbitrary
integer interval of length L, restriction to any one residue modulo
\(3^q\), \(q\le (\log L)/40\), changes the average of f by
\(O_A((\log L)^{-A})\) for any fixed A, uniformly in the location.
To pass from binary lengths to L, split into blocks of length
\(2^{\lfloor(\log L)/2\rfloor}\), discarding one incomplete block.
The counts on each full block in the progression have relative errors
\(O(3^q/\sqrt L)\) from rounding. The same conclusion holds for
continuous interval averages of \(f(\lfloor v\rfloor)\), allowing
an endpoint error of \(O(3^q/L)\).

Second, uniformly in integer \(m\asymp M\) and
\(D=\lfloor M^{1/4}\rfloor\), the mean absolute difference of
\(F_m\) at two angles within the same cell of a partition into
intervals of length \(\ell=2^{D-m}\) is \(O(M^{-3/8})\).
Here select a point with bounded density and the second point
uniformly in its cell. This also holds after any common rotation
of the angles. Indeed the first integer is in an octave, with
probability \(O(2^{-m})\) per integer. Discard wraparound at cost
\(O(\ell)\). The second integer differs from the first by at most
\(C2^D\) with conditional probability \(O(2^{-D})\) per possible
difference. Sum the translation estimate over the differences,
using clock \(m-1\) and a bounded number of complete binary periods
to cover the octave. The same proof applies if the second angle is
the first plus an independent uniform shift from \([0,\ell]\).

Third, the direct comparison at \(2k+1,3k+2\), or \(4k+2,3k+2\),
in [the earlier test, §1](Pointwise63Boundary.md) gives
\[
             \|F_m-F_m\circ R\|_1\le C V_m.                        \tag{2}
\]

## 1. Moving an average with the angular coordinate retained

Take a real \(L\ge m\) comparable to M. For the moment use the
same integer m, D and \(\ell\) as above. On an angular interval
\([u,u+\ell)\subset[0,1)\), consider the average on
\[
                    [2^{L+u},2^{L+u+\ell}).                       \tag{3}
\]
The average can use physical length or angular length at a cost
\(O(\ell)\), because the Jacobian varies by a ratio \(2^\ell\).

Let \(Q_i\) count successes in i independent fair trials. Use
\[
 \tau=\inf\{i\ge0:L-m-i+\gamma Q_i\le0\},\qquad
              m-1<L-\tau+\gamma Q_\tau\le m.                      \tag{4}
\]
The average of \(f(\lfloor v\rfloor)\) on (3) differs from the
expected average on the interval with L replaced by
\(L-\tau+\gamma Q_\tau\) by \(O_A(D^{-A})\).
Indeed, at each intermediate exponent H the interval has length
comparable to \(2^{H-m+D}\). Taking even starts replaces H by
\(H-1\), while taking odd starts gives \(H+\gamma-1\) on one
class modulo three, up to bounded endpoint rounding. Apply the
first input above with arbitrary power on the log length. At each
step the drift of H is \(-\mu\), and the expected number of visits
to any unit strip is bounded absolutely. For example, from the
first visit, return after i further steps requires displacement
at least \(-1\), of probability at most \(C\rho^i\) by a small
positive exponential moment, with \(\rho<1\). Summing errors using
one extra power gives the assertion. The same exponential moment
gives a finite mean stopping time. These are also the estimates
in [the earlier test, §2](Pointwise63Boundary.md).

For (4) the values at the terminal angle v, after normalization to
octave m, agree in integrated mean with
\[
               F_m(v+L-m+\gamma Q_\tau\bmod1).                     \tag{5}
\]
In fact the physical point is either in octave m or in the preceding
one. In the latter case doubling before taking the floor differs
from doubling the floor by zero or one, and f is unchanged on the
doubled integer. The disagreement set therefore has measure
\(O(V_m)\) for v with bounded density, uniformly in the walk.
When the initial angle is averaged uniformly in each cell of a
partition, (5) may in turn be evaluated at a second uniform
point of the same cell at integrated cost \(O(M^{-3/8})\),
by the translation estimate above. The walk law is common to
the cells.

In particular put L equal to the integer M and let \(C_\ell\) be
the operator averaging angular translates by \([0,\ell]\).
The same calculation, now on the sliding intervals starting
at u and ignoring wraparound at cost \(O(\ell)\), yields
\[
 \left\| C_\ell F_M-P_{M,m}F_m\right\|_1\ll_a M^{-3/8},
       \qquad P_{M,m}F=\mathbb E[F\circ R^{Q_\tau}].              \tag{6}
\]
Here and below, bounds with subscript a allow \(m\ge aM/2\).
Both operators in (6) commute with rotations.

## 2. The rare prefixes needed for an actual neighbor disagreement

For integers \(r\ge1\) set
\[
 D_{m,r}=\max_{|d|\le\sqrt r}
                  \|F_m-F_m\circ R^d\|_1
\]
where d ranges over integers. We prove, for \(j\in[aM,M]\),
\(M^{3/4}\le r\le j/2\), \(m=j-r\), that
\[
       V_j\ll_a r^{-1/2}\big(D_{m,r}+M^{-3/8}\big).                 \tag{7}
\]
The same proof applies with \(aM/2\le m<j\le M\) and
\(r>M^{3/4}\) even when \(r>j/2\), changing constants depending
on a.

Use \(t=\lfloor r/100\rfloor\), and decompose the octave starts as
\(x=2^t z+b\), with \(0\le b<2^t\) and integer z in the full
octave \([2^{j-t},2^{j-t+1})\).
Write \(q_b\) for the odd count of b through t shortcuts. Then
\[
          T^t x=3^{q_b}z+c_b,\qquad 0\le c_b\le2\cdot 3^{q_b}.
\]
The formula follows by iteration, with \(c_b=T^t b\) and
\(T^t0=0\). The offset estimate follows by dividing the affine
formula by \(3^{q_b}\) and summing the additive terms, each bounded
by \(2^{i-t}\) for its original position \(0\le i<t\).

For u the angle of z, split into cells of width \(\ell=2^{D-m}\).
The mean of \(f(x)=f(T^t x)\) on each cell, conditional on b,
is given to \(O_A(r^{-A})\) by (3) with
\(L=j-t+\gamma q_b\). Indeed the full interval length is
comparable to \(3^{q_b}2^{r-t+D}\). The actual samples use
one progression of stride \(3^{q_b}\) up to boundedly many
terms at each end. The progression comparison applies since
\(q_b\le t\), and all cell sampling and rounding errors are
exponentially small in r. The cell probabilities for z correspond
to the angular density \((\ln 2)2^u\) up to these errors.

Use one common randomized binary comparison g on the cells.
For each cell take the value of
\(F_m\circ R^{q_0}\) at a uniform point in that cell, where
\(q_0=\lfloor r/(2\mu)\rfloor\). Draw these choices independently
of z and b. The discrepancy against g is an affine test of the
cell mean for each fixed g. Thus the estimate (5), including the
second-point comparison, gives
\[
 \Pr_{z,g}\{f(2^t z+b)\ne g(u)\}
 \ll_a M^{-3/8}
       +\mathbb E\|F_m\circ R^{q_b+Q_\tau}
                              -F_m\circ R^{q_0}\|_1 .             \tag{8}
\]
The integer difference \(j-t-m\) disappeared in (5).
The random variable \(Q_\tau\) here uses L from this conditional
experiment.

Writing \(X_i=Q_i-i/2\), the first and second stopped moment
identities give \(\mathbb E\tau\le(L-m+1)/\mu\) and
\(\mathbb E X_\tau^2=\mathbb E\tau/4\). These follow first
at bounded times, then by the exponential tail for (4). Moreover
\[
 Q_\tau=(L-m)/(2\mu)+X_\tau/\mu+O(1),
\]
by (4), so
\(\mathbb E|q_b+Q_\tau-q_0|\ll \sqrt r+|q_b-t/2|\).
Subadditivity of rotation cost now bounds (8) by
\[
      C_a\left(M^{-3/8}
             +(1+|q_b-t/2|/\sqrt r)D_{m,r}\right).                \tag{9}
\]

Let \(E_t\) be the bad binary residues for counted merger of x
and \(x+1\) through t. These events decrease with t. In addition
to \(\Pr(E_t)\ll1/\sqrt t\), we need
\[
  \mathbb E_b\,1_{E_t}
        (|q_b-t/2|+|q_{(b+1)\bmod 2^t}-t/2|)\ll1.                \tag{10}
\]
Under the uniform binary source each individual parity string
is fair by the parity bijection, including the string at the
translated start. For either string, conditional on the first
s binary source bits, its next \(l\le s\) bits are fair and
independent when \(s+l\le t\). In fact the first s parity bits
encode exactly these first s binary bits, also for the translated
integer. For the centered count Z in this block, Cauchy–Schwarz
and nesting give
\[
     \mathbb E 1_{E_t}|Z|
         \le \big(\Pr(E_t)\mathbb E1_{E_s}Z^2\big)^{1/2}
         \ll(s/t)^{1/4}.
\]
Sum over \(s=1,2,4,\ldots<t\), with \(l=\min(s,t-s)\), and add
the initial bit to prove (10). No independence between the two
strings is used.

Only \(E_t\) can contribute to \(V_j\). Apply (9) at b and at
\(b+1\), with the same g, discarding \(b=2^t-1\) at cost
\(2^{-t}\). Sum on \(E_t\) and use (10). This proves (7).

## 3. Inverting the angular average at a chosen resolution

Fix a large absolute constant B for now. We use
\(m=j-r\ge aM/2\), \(M^{3/4}\le r\le j\), \(j\le M\).
The stopped operator in (6) has multiplier
\(p(k)=\mathbb E\exp(2\pi i k\gamma Q_\tau)\).
For \(\omega\in[-1/2,1/2]\) representing \(k\gamma\) modulo one
and \(|\omega|\le B/\sqrt r\), we have
\[
      |p(k)|\ge \exp(-C B^2 (M-m)/r) - O(B M^{1/4}/\sqrt r).       \tag{11}
\]
Indeed take \(n=\lfloor(M-m)/\mu\rfloor\). The stopped moment
estimates above give \(\mathbb E|\tau-n|\ll\sqrt M\).
The squared mean distance between the centered counts satisfies
\[
             \mathbb E|X_\tau-X_n|^2=\tfrac14\mathbb E|\tau-n|.
\]
Expand both stopped sums in the same centered increments. The
coefficient at each date is fixed by the earlier increments, so
the cross terms vanish. Consequently the modulus in (11)
differs from \(|\cos(\pi\omega/\mu)|^n\) by at most the indicated
error, proving (11).

For some small \(b_B>0\) and all large M the main term in (11)
dominates twice its error whenever \((M-m)/r\le b_B\ln M\).
Apply (6) and (2) to a difference by \(R^d\), \(|d|\le\sqrt r\).
The functions being compared take values in \([0,1]\), so
\[
  \|P_{M,m}(F_m-F_m\circ R^d)\|_2^2
                        \ll_a \sqrt r V_M+M^{-3/8}.               \tag{12}
\]
On \(|\omega|\le B/\sqrt r\) the contribution to
\(\|F_m-F_m\circ R^d\|_2^2\) is thus at most the right side
of (12) times \(C\exp(CB^2(M-m)/r)\).

For the other frequencies average
\(\|F_m-F_m\circ R^l\|_2^2\) over integers
\(1\le l\le N=\lceil 2\sqrt r/B\rceil\).
Each such squared norm equals the corresponding \(L^1\) norm
by binarity, hence is at most \(C N V_m\). For
\(|\omega|>B/\sqrt r\) the mean of
\(|1-e^{2\pi i l\omega}|^2\) is at least one by summing the
geometric progression. Parseval therefore bounds the sum of
\(|\widehat F_m(k)|^2\) over these frequencies by
\(C\sqrt r V_m/B\). Each contributes at most four times its
mass to any squared difference. Combining both estimates and
using binarity again,
\[
 D_{m,r}\ll_a
 e^{C B^2 (M-m)/r}\left(\sqrt r V_M+M^{-3/8}\right)
                     +\frac{\sqrt r}{B}V_m .                     \tag{13}
\]
In particular (7) gives, for any fixed \(0<\rho<1\), after
choosing B sufficiently large in terms of a and \(\rho\),
\[
 W_j\le
 C_{a,\rho}\exp\!\left(C_{a,\rho}\frac{M-j+r}{r}\right)
                  (W_M+M^{-1/4}) +\rho W_{j-r}.                  \tag{14}
\]
This holds under the same lower bounds on r and \(j-r\)
and with \((M-j+r)/r\le b_B\ln M\).
The power \(-1/4\) uses
\(\sqrt{M/r}\,M^{-3/8}\le M^{-1/4}\).

## 4. Obtaining both inequalities

Fix \(\rho=1/16\). To go backwards, take
\(1\le K\le b'_a\ln M\) with \(b'_a>0\) sufficiently small.
Iterate (14) K times with the **same** M and
\(r=\lfloor aM/(4K)\rfloor\), decreasing j by r at each step.
All indices stay above \(aM/2\), all ratios in (14) are
\(O_a(K)\), and \(W_{j-Kr}\ll1\). Thus
\[
              W_j\le C_a e^{C_a K}(W_M+M^{-1/4})+C_a\rho^K.
\]
If \(U=W_M+M^{-1}\) is bounded below there is nothing to prove.
Otherwise take K the integer part of a sufficiently small positive
multiple of \(\ln(1/U)\), using one if necessary. Since
\(W_M+M^{-1/4}\le2U^{1/4}\) for \(U\le1\), this proves
the first inequality of (1).

For forward comparison, if \(M-j\ge M^{3/4}\), use (7) at
octave M with \(m=j\) and \(r=M-j\), allowing the extended range
there. By (2), \(D_{j,r}\ll\sqrt r V_j\), giving
\(W_M\ll_a W_j+M^{-1/4}\).

For closer indices we give the short backward estimate separately.
For all large j put \(l_0=\lceil 2j^{3/4}\rceil\).
With j as the new top index in (14), start at \(j-l_0\) and
repeatedly take the step size equal to the current distance from
j. Thus the distance doubles and the ratio in (14) is exactly
two. Stop when the distance first exceeds \(j/4\), so every
index is still at least \(j/2\). There are
\(\tfrac14\log j+O(1)\) steps. The geometric sum in (14)
and the boundedness of W give
\[
                   W_{j-l_0}\ll W_j+j^{-1/4}.
\]
If \(M-j<M^{3/4}\), then \(M-(j-l_0)\ge M^{3/4}\) for large M,
and \(j-l_0\ge M/2\). Apply the forward comparison already proved
from \(j-l_0\) to M to finish (1). Bounded values of M are
covered by increasing the constants.

### Verification boundary

[The Lean 4.36.0 file](Pointwise63Rigidity.lean) checks the finite
second moment bound used in (10). It proves the exact lift and
periodicity of the failed state-and-count test, the weighted
block variance for either translated start, and the Cauchy–Schwarz
estimate for the actual nested failures. Its Z is **twice** the
centered count used in (10). All four axiom reports use only standard
Lean axioms. The remaining estimates and (1) are written deductions
from the named translation and progression inputs. The argument uses the binary range in (8), (12) and (13).
It leaves open both additional positive cycles and escaping trajectories.
