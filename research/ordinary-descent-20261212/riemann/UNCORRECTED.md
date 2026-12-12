# Uncorrected traces, individual cycles and ordinary escape densities

**Proposed written theorem.** We remove the multiplicative
correction from [FLUX](FLUX.md). The new trace has a term linear
in the trit precision at each periodic target. Powers of that term
recover a spectrum over **bounded** components. The remaining
first differences recover the ordinary densities of escaping
components. All notation and external inputs of FLUX are retained.
We use also the first-arrival decomposition
[REACH, (6)](../kepler/REACH.md), whose proof is recalled below.

## 1. Two limits

Use positive odd x and y, and put
\[
        R_n(y)=\sum_{S^n x=y}\frac1x,\qquad
        a_C=\nu\,d(1_C),\qquad
        \nu=\log2-\tfrac12\log3.
\]
The densities use all positive starts, including the even ones.
Each bounded component C has an odd period \(P_C\), the number of
odd states on its cycle. We have \(\sum_C a_C=\nu\), including
both bounded and escaping components. Indeed the positive failures
are a countable disjoint union of record cones with summable
reciprocal bounds by RECORD_CONES (5), and the remaining component
is the basin of one. Each component has positive density, using
the same estimate and the positive unit cone bound for the standard
component, for example at target 5.

In trit notation \(R_n(y)\) sums
\[
               A_w/(y-\beta_w)                                   \tag{1}
\]
over all legal outer-first words w stopping at the n-th one.
This is the weight from FLUX with an extra inverse factor
\(1/(1-\beta_w/y)\), since \(y=A_w x+\beta_w\) and y is odd.
Thus it is a statistic of the marked trit law at a finite depth.
The identity here uses the intercept of the **stopped** word.
The full real series can exceed y at fixed trit depth, so
one must not substitute that series in (1).

For every real \(p>1\),
\[
 \boxed{\displaystyle
  \lim_{n\to\infty}\frac{1}{n^p}\sum_y R_n(y)^p
               =\sum_{C\ {\rm bounded}}\frac{a_C^p}{P_C^{p-1}}.}   \tag{2}
\]
In fact \(R_n/n\) converges in \(\ell^p\) to \(a_C/P_C\)
at the odd cycle sites of each bounded C and zero elsewhere.
Off the periodic sites the sum of p-th powers is \(O_p(n+1)\).
At every fixed nonperiodic y,
\[
              R_n(y)\longrightarrow
                   J(y)=\nu\,d(\{v:\exists i\ge0,\ T^i v=y\}).     \tag{3}
\]
At \(p=2\) the left side of (2) is a synchronized sum of pair
weights \(1/(xx')\) with exactly n odd departures from each start.
For any \(p>1\), equality of (2) with \(\nu^p\) is equivalent
to universal convergence, by positivity of the standard component
and strict convexity. This is a criterion, without an assertion
that equality holds.

For the other limit take \(\Phi\) as in FLUX, so its derivative
at infinity \(L=\lim_{t\to\infty}\Phi(t)/t\) exists and is finite.
Then
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\left[\sum_y\Phi(R_{n+1}(y))-
                         \sum_y\Phi(R_n(y))\right]
      = L\sum_{C\ {\rm bounded}}a_C+
                             \sum_{C\ {\rm escaping}}\Phi(a_C).}  \tag{4}
\]
In particular take \(\Phi(t)=(t-r)_+\), \(r>0\).
Subtracting the result from \(\nu\) gives
\(\sum_{C\ {\rm escaping}}\min(r,a_C)\).
Its right derivative is the number of escaping components
with \(a_C>r\), finite at every positive r. This recovers all
positive escaping-component densities without the survival weight
of FLUX. The bounded-component density is obtained at \(r=\nu\)
from (4) itself. A [single phase](TRACE_PHASE.md) combines
the two types of detection into one vanishing criterion.

## 2. Nonperiodic targets

When y is nonperiodic the paths ending at y are simple, even
with the even steps included. By the uniform reciprocal bound
on simple paths,
\[
            F_n(y)\le R_n(y)\ll F_n(y),\qquad
                          R_n(y)\ll F(y)\quad(n\ge1),             \tag{5}
\]
using the definitions in FLUX and (1) there. If \(3\mid y\),
\(R_n(y)=0\) for \(n\ge1\). The depth zero term is treated
separately as needed.

We give details establishing (3) and the reverse bound for (5)
at the limit. Take \(E_d^*\) as in FLUX §3. A first record
cut selects the set
\[
               \mathcal J_y=\{(z,d):S^d z=y,\ z\in E_d^*\}.
\]
For any integer v eventually reaching y, take the first date
of the maximum of the score \(22t-35Q_t\) through its arrival
and call the state there z. The maximality condition on the
remaining word gives \(z\in E_d^*\). A nonempty remaining word
begins with an odd step, and the last state y is also odd.
The initial segment places v in the strict record cone at z.
Conversely the strict cone at any selected z gives inputs
reaching y with exactly this cut. Since y is nonperiodic the
arrival is unique. Thus (REACH (6))
\[
        J(y)=\sum_{(z,d)\in\mathcal J_y}\frac{\lambda_z}z .         \tag{6}
\]
Here \(\lambda_z/(\nu z)\)
is the ordinary cone density from RECORD_CONES. Every selected
z is at least three. The sum of \(1/z\) on the selected pairs
is bounded by TERNARY_TRACE (12). This justifies passage from
the disjoint partition to the sum of densities by the uniform
cone bound.

For the initial segment with \(j=n-d\) odd steps take the
strict half-column \(S_j^z\) in TERNARY_TRACE (4).
It uses precisely the strict reverse words stopped at the
j-th one, so its sources are odd, and at \(j=0\) it is a
single empty word. A mark v and multiplier A on this column
correspond to a source x with \(z-v=Ax\).
We have \(z-v\ge c_0 z\) for some absolute \(c_0>0\) by
simplicity. Therefore the bounded Lipschitz test
\(z/\max(z-v,c_0 z)\) converts the mass weight A to \(z/x\).
Its limiting integral is \(\lambda_z\) by the same change
of weight on the strict rows, as in REACH §1. Consequently
\[
 R_n(y)=
  \sum_{\substack{(z,d)\in\mathcal J_y\\d\le n}}
       \frac{1}{z}\int \frac{z}{\max(z-v,c_0 z)}\,dS_{n-d}^z(v)
                    \longrightarrow J(y)
\]
by bounded column masses and dominated convergence. In particular
\(F(y)\le J(y)\ll F(y)\) by (5), and \(J(y)\le\nu\). Passing
to the limit in \(R_{n+1}(y)=\sum_{Sx=y}R_n(x)\) now gives
\[
                       J(y)=\sum_{Sx=y}J(x)                       \tag{7}
\]
at each nonperiodic y. Indeed \(\sum_{Sx=y}F(x)\le4F(y)/3\)
by FLUX (1). Also \(J(y)\to a_C\) along an escaping trajectory
in C by (6) and the same finite truncation as in FLUX §3.
Equivalently one can use monotone exhaustion of the component
by the first-hit sets, with summable record-cone bounds to
justify the densities.

## 3. Entry to cycles

Write P for the set of odd periodic integers. For \(y\in P\)
let \(p(y)\) denote its previous odd cycle site. Set
\[
 I_n(y)=\sum_{\substack{Sx=y\\x\notin P}} R_n(x),
 \qquad I(y)=\sum_{\substack{Sx=y\\x\notin P}}J(x).
\]
For each bounded component C,
\[
             \sum_{y\in P\cap C} I(y)=a_C .                       \tag{8}
\]
Indeed all starts entering an odd cycle from an odd start off
it have a unique last nonperiodic odd site. The remaining starts
are powers of two times one of the finitely many odd cycle
sites, of density zero. Passing to the sum of densities can
be justified using the disjoint cone partitions in (6) at the
last sites. For each possible last site x, its nonperiodicity
and the short and long split of FLUX §3 give
\[
  \sum_{\substack{(z,d)\in\mathcal J_x\\d<\kappa\log_2 z}}\frac1z
                                      \ll x^{6\kappa-1}.
\]
This is summable over the last sites since each has
\(x=(2^g y-1)/3\) for \(g\ge1\) and one of the finitely many
cycle sites y. For all the remaining pairs the
sum of \(1/z\) is finite even before the endpoint is prescribed,
since z belongs to the one sparse set in FLUX §3. No z can be
used twice by uniqueness of the last site and its arrival.
Thus the union of cone partitions has summable reciprocal bound,
proving (8) by dominated convergence.

It follows from (3) and (5)–(8) that \(I_n\to I\)
in \(\ell^1(P)\) for \(n\ge1\). We also have \(I_0,R_0|_P\in\ell^1(P)\).
Indeed the possible inputs to y are
\(x=(2^g y-1)/3,\ g\ge1\), so \(\sum_{Sx=y}1/x\ll1/y\).
For the reciprocal sum over P use that T is injective on all
the shortcut cycles taken together. At each dyadic octave
\([X,2X)\) test the first \(m=\lfloor\tfrac12\log_2 X\rfloor\)
shortcut bits. The set of all sources with at least \(0.6m\) ones
has size \(O(X e^{-c m})\) by the parity bijection and the binomial
tail. Every other endpoint after m dates is at most
\[
             2X(3^{0.6}/2)^m+(3/2)^m,
\]
by the affine formula and comparison of the intercept with the
all-odd word. This is \(O(X^{1-c'})\) for some \(c'>0\), and
the endpoints are distinct on the periodic inputs. This proves
the asserted summability.

The recursion on P reads
\[
                   R_{n+1}(y)=R_n(p(y))+I_n(y).
\]
Let V be the corresponding permutation \((Vf)(y)=f(p(y))\)
on P. It is an isometry of \(\ell^1(P)\). Iterating and
dividing by n, the initial term and the errors from replacing
\(I_j\) by I have norms tending to zero, the latter by the
Cesàro average of the error norms. The remaining average of
\(V^j I\) converges in \(\ell^1(P)\) to the mean on each
finite cycle. One can truncate to finitely many cycles and use
the isometry to control the tail. By (8) this mean is \(a_C/P_C\).

## 4. Merging and the two limits

Let \(K_\Phi\) be as in FLUX §4. For every nonperiodic y put
\[
               b(y)=K_\Phi((J(x))_{Sx=y}).
\]
The sum over nonperiodic y is finite by (5), (3), monotonicity
of \(K_\Phi\) and FLUX (2) with a scaled argument.
On an escaping component C its sum is exactly \(\Phi(a_C)\).
Indeed use (7) to telescope first on sources of one y, whose
total J at each inverse depth is \(J(y)\). The boundary at
depth n tends to zero by FLUX (7), (5), (3) and \(\Phi(t)=o(t)\)
at zero. Then exhaust C and use \(J(y)\to a_C\).
In a bounded component the same argument off the cycle gives
\(\sum_{x\notin P,\ Sx\in P\cap C}\Phi(J(x))\).

The energies in (4) are finite at every fixed n. One way to see
this independently of (5) is \(R_n(y)\le C^n/y\) by the
single-step inverse bound above. Their successive difference
is the sum of \(K_\Phi((R_n(x))_{Sx=y})\) over all y.
Off P these summands converge in \(\ell^1\) to b by (5),
continuity and the same scaled FLUX majorant. On P write the
summand as
\[
  \Phi(R_n(p(y))+I_n(y))-\Phi(R_n(p(y)))-
                       \sum_{\substack{Sx=y\\x\notin P}}\Phi(R_n(x)).
\]
It is between zero and \(L I_n(y)\), and converges to
\(L I(y)-\sum_{Sx=y,\ x\notin P}\Phi(J(x))\). This follows from
\(R_n(p(y))\to\infty\) by §3, the limit of the slopes of \(\Phi\)
and convergence of the incoming sums. Summation is justified by
the \(\ell^1\) convergence of \(I_n\) for \(n\ge1\).
The cycle-entry terms cancel precisely the off-cycle sums from
bounded components. This proves (4).

Finally by (5) and (3), \(R_n(y)\) is uniformly bounded off P
for \(n\ge1\). Choose \(\Phi\) agreeing with \(t^p\) up to this
bound and extended by its linear tangent. By (4), its total
energy is \(O_p(n+1)\). This proves the bound off P in (2).
Combining with the norm limit on P completes the proof.

## Boundary of the result

The equality test for (2) requires maximal concentration of the
synchronized landing law, even though the starts have different
orders of magnitude. The tested left sides involve the true
integral lifts in (1). Weak convergence of the trit densities at
a fixed target with bounded continuous marks would not control
the singular mark near a cycle. The argument above supplies the
limits, but no lower bound forcing the maximal value.

