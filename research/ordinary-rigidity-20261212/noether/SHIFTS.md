# A set of packing dimension zero for the remaining translations

**Proposed written theorem.** There exists one set
\(\mathcal E\subset\mathbb R\) of packing dimension zero such that
for every pair of nonperiodic odd positive ternary units a,b,
every real \(u\ne0\) and every real c, the ordinary residual laws obey
\[
 {\cal L}_{Q_a}(L_a)\not\perp {\cal L}_{Q_b}(uL_b+c)
       \quad\Longrightarrow\quad
       u\in 2^{\mathbb Z}3^{\mathbb Z},\qquad c\in\mathcal E.          \tag{1}
\]
Here \(\not\perp\) means having a nonzero common part, and the
variables and analytic inputs are those of
[NONRESONANCE](NONRESONANCE.md). The same conclusion holds for
an intersection of positive Hausdorff h-measure of the corresponding
closed sets, as in [CURVATURE](CURVATURE.md). The case \(c=0\)
is already classified by that chain and the PR226 decoder.
The argument here **does not** prove \(\mathcal E=\{0\}\).
It gives a necessary arithmetic condition on the exceptional shifts
at every sufficiently large scale.

The critical step is that a shift giving common mass must nearly
match the **full width** of a rare clock interval. By reversing
the comparison if necessary, no unknown small density ratio is
lost. Near the maximum possible correlation between the two
clock deviations, long runs of equal grade and parity have to
cover nearly every date. They give successively more precise
approximations to the shift with few choices at each refinement.

## 1. Orientation of a common part

It suffices by CURVATURE to take \(u=2^\ell3^v>0\), with
\(\ell,v\in\mathbb Z\). Use the log coordinate z on positive
residuals and the finite measures
\[
    \alpha=d(a){\cal L}(\log L_a),\qquad
    \beta=d(b){\cal L}(\log(uL_b+c);\,uL_b+c>0).
\]
The inverse coordinate on the second root is
\(z\mapsto\log((e^z-c)/u)\) with derivative
\[
                   J(z)=e^z/(e^z-c)>0
\]
where both residuals are positive. Under common mass there is
an orientation with a Borel set W of positive \(\alpha\)-measure
such that
\[
                             \beta\ge J\alpha|_W .                   \tag{2}
\]
Indeed on the common part take points where the density of
\(\beta\) relative to \(\alpha\) is at least J. If these have
zero mass interchange the roots, replacing \(u,c\) by
\(1/u,-c/u\). The derivative in the new coordinate is reciprocal.
This argument uses only the Radon–Nikodym decomposition, and
does not require identifying any exact local mass limit.

Fix this orientation and write \(C=c/u\). We claim that for
every \(0<\delta<1/10\), **all sufficiently large integers n**
admit the intervals of [TRACK §2](TRACK.md) for C and \(\delta\).
The small absolute \(\lambda\) used in \(m=\lfloor\lambda n\rfloor\)
is chosen once for all the comparisons below. It does not depend
on \(\delta\). All other small test parameters are free to depend
on \(\delta\).

## 2. What would happen on scales missing these intervals

Suppose instead there is an unbounded sequence of missing n.
Take \(0<\tau<\delta/100\) and choose
\(0<\epsilon<\tau/100\). Shrink W to lie in a compact subinterval
of the common domain of log coordinates on which J is within
a factor \(1+\epsilon\) of a constant \(J_0=\inf J>0\). We may
take this interval of length less than \(\log2\) and keep
positive mass away from its endpoints, by a countable cover of
the domain by open subintervals with these bounds on their closures.

Use a subsequence of the missing scales \(n=n_i\) satisfying the
growth and PR195 precision conditions of
[CURVATURE §1](CURVATURE.md). In particular with the parameters
of [SHARP_MASS](SHARP_MASS.md), \(D^2/m=z_*=(\kappa^2/\lambda+o(1))\log i\).
Use the meeting tests and union \(F_i\) there. On the b-ray call
the clock central when
\[
              |j-n_-/D_0|\le (1-\tau)D/(2a_0),\qquad
                         j=k(H_-),\quad a_0=\nu/\log2 .              \tag{3}
\]
Use \(G_i\) of SHARP_MASS for this central estimate. We show
that the parameters can be chosen with
\((1+\rho)\kappa^2/\lambda<1\) such that
\[
 \sum_i d(b)Q_b\big(\log(uL_b+c)\in F_i,\
                            G_i,\ \text{not central}\big)<\infty . \tag{4}
\]
We need the estimate only on the fixed compact subinterval above
and can intersect \(F_i\) with it in (4). This keeps all comparisons
within one positive domain.

Use the enlarged b-landing progressions and clocks \(s,j\) of
CURVATURE §2. The sum of all enlargement costs over the words
and bands is \(O(1)\); on each band there are \(O(D)\) clock pairs.
By (4) there,
\[
     |s-2j|\ge (1-\tau)D-O(\log n)
\]
when (3) fails. Indeed \(D_0=2a_0\log2\). Also
\(|s-n/\nu|,|j-n/(2\nu)|\le n^{2/3}\) eventually by the prescribed
clock bounds. Put \(P=2^s3^{-j}\), and write y for the b-landing.

For the extreme input \(X=3^h x,\ h=0,D\), at the date
\(d=t-s+\ell\ge0\) the alignment of CURVATURE §3 becomes
\[
      T^d X=3^{h+Q_d(X)+j-k+v}(y+PC)+O(e^{O(D)}).
\]
As there, \(0\le d\ll D\). Take \(G=\lceil C_{10}D\rceil\)
large enough that all new grades
\(G+h+Q_d(X)+j-k+v\) are nonnegative. Write
\(y=3^G w+r_0,\ 0\le r_0<3^G\). The actual arms lie in the family
of [TRACK §3](TRACK.md) with the same C, on taking its \(C_0\)
large. They give the event E there, by the early prefix condition
through \(d+\lfloor\theta m\rfloor\) and their joining by m.
The choice of x and first-root clocks need not be summed over.

For precision about the remaining clocks, set \(M=\lceil(1+\eta)m\rceil\).
On each enlarged progression split by \(r_0\) and \(w\bmod2^M\).
The complete periods give at most twice the Haar prefix bounds
of TRACK (3) plus exponentially small error; the parity of w may
be fixed. The endpoint progression has step
\(3^{Q_M(y)}\operatorname{lcm}(3^l,3^G)\), where l is the landing
word length in the enlargement. These are precisely the counts
in NONRESONANCE §4. The choice of \(\lambda\) and sufficiently small
fixed source exponent in the enlargement make the endpoint interval
and modulus eligible for the local visit estimates (2) of CURVATURE.
On the class under consideration \(Q_M(y)\) is fixed. Require
\(T^{s-M}(T^M y)=b\) with remaining odd count \(j-Q_M(y)\).

If \(|Q_M(y)-M/2|<(1-2\tau)D/2\), these remaining clocks differ
from twice the count by at least \(\tau D/2\) for large i.
The enhanced estimate in CURVATURE (2) thus applies with some
\(\sigma_2>0\). Otherwise use its ordinary bound and the joint
bound of TRACK (3), available because every selected n is missing
the required intervals. In total for this clock pair the fraction
is bounded by
\[
       \ll n^{-1/2}\!
             \left(i^{-\sigma_2} e^{-(1-\rho)z_*}
                            +e^{-(1+c_\delta)z_*}\right)+O(n^{-5}). \tag{5}
\]
This uses the progression comparison at precision five, and
\(\kappa\) has only been required in the range of SHARP_MASS
when choosing \(\sigma_2\).

Sum over \(O(D)\) clock pairs and the enlargement costs, including
the \(O(n^{-5})\) landing comparison error. Choose \(\kappa^2/\lambda\)
strictly below but sufficiently close to one, then \(\rho>0\)
small enough that
\[
 (1+\rho)\kappa^2/\lambda<1,\qquad
 (1-\rho)\kappa^2/\lambda+\sigma_2>1,\qquad
                   (1+c_\delta)\kappa^2/\lambda>1 .
\]
Take \(\eta,\theta\) as in TRACK and SHARP_MASS sufficiently
small for both, and then the small fixed source exponents.
Since \(D/\sqrt n=O(\sqrt{\log i})\), (5) proves (4).

## 3. Forcing the full width

By (4), Borel–Cantelli and eventual regularity we may restrict
the b-rays, losing arbitrarily little mass, so they are regular
and central whenever they belong to the tested \(F_i\) at all
\(i\ge i_0\). Call the resulting image measure \(\beta'\).
By (2), on choosing the loss sufficiently small,
\[
                \beta'\ge (1-\epsilon)J_0\alpha|_{W'}
\]
for some \(W'\subset W\) of positive \(\alpha\)-measure.
Indeed on the set in W where the remaining density is smaller,
the lost density is at least \(\epsilon J_0\).

Keep intervals \(I_x\) of SHARP_MASS contained in the chosen domain
with \(\alpha(W'\cap I_x)\ge(1-\epsilon)\alpha(I_x)\).
Their limsup covers almost all of \(W'\) for \(\alpha\) by
differentiation and SHARP_MASS (1). For each i select a maximal
disjoint collection of the kept intervals, with union V. Then
\[
 \begin{split}
  \beta'(V)&\ge (1-\epsilon)^3 J_0(D/\nu)|V|-O(n^{-3}),\\
  \beta'(V)&\le (1-\tau+\epsilon)(1+\epsilon)J_0(D/\nu)|V|
                                                   +O(n^{-3}+i^{-3}).
 \end{split}
\]
The first inequality uses the **aggregate** lower bound of
SHARP_MASS. The second uses its (3) after the coordinate change
to \(\log L_b\). Our choice of \(\epsilon\) makes the first
leading coefficient strictly larger. Consequently
\((D/\nu)|V|=O(n^{-3}+i^{-3})\). The threefold dilates cover
all kept intervals, so a second use of the central estimate
bounds their kept union in \(\beta'\)-mass by the same summable
order. Here restrict to the kept union when requiring centrality;
the dilates may extend outside \(F_i\). On the slightly enlarged
coordinate domain J is still bounded above and below by fixed
constants for large i. The bound is summable also for the
\(\alpha\)-mass inside \(W'\), contradicting the limsup assertion.
This proves the claim about all sufficiently large n.

## 4. Counting the possible shifts

Put \(\mathcal D\) equal to the set of C for which the claim holds
for every \(\delta=1/h\), \(h>10\) integral. We show this set has
packing dimension zero. Fix \(\delta\) first and restrict to bounded
\(|C|\le A\) and n above a common onset. Use the geometric sequence
\[
             n_k=\lfloor r^k\rfloor,\qquad r=(1-\nu\lambda)^{-1}.
\]
At a stage \(n=n_k,\ n'=n_{k-1},\ m=\lfloor\lambda n\rfloor\),
choose the data of TRACK §2. There are at most \(m^{3/4}\)
retained runs. Record s,j and the starts t, lengths L and initial
counts \(q_t\) for these runs, together with \(q_m\).
There are \(\exp(O(n^{3/4}\log n))\) choices, since each entry
has \(O(n)\) possibilities. We restrict to data extendible to
one of the count paths described there, without recording that
whole path. Put
\[
                  F_t=2^{s-t}3^{q_t-j}
\]
at the recorded dates and at zero. We have
\[
      \log F_0=n+O(n^{2/3}),\qquad
      \log F_m=n'+O(n^{2/3}),\qquad
      F_t/F_u\le 2^{u-t}\quad(t\le u)
\]
by monotonicity of the count and the definition of r.

Suppose C was already restricted to an interval of length
\(e^{-n'}\). Process the runs in **decreasing** order of their
starting dates. At run \([t,t+L)\), with u the previous processed
start or m at the beginning, (2) of TRACK puts C within
\(n^{20}/F_t\) of a multiple of \(2^L/F_t\). The number of
possibilities inside the previous interval, including the tolerance,
is
\[
                \ll n^{20}\,2^{u-t-L}
\]
after the first run, since the previous interval has length at
most \(2n^{20}/F_u\). For the first run allow an extra factor
\(\exp(O(n^{2/3}))\) for the initial length. The exponent
\(u-t-L\) is exactly an uncovered gap. Finally refine the last
interval, for the earliest recorded start \(t_0\), by intervals of
length \(e^{-n}\). This costs at most
\(\exp(O(n^{2/3}))\,2^{t_0}\) possibilities. The total uncovered
length, including \(t_0\), is at most \(\delta m\).

Thus the refinement factor over all data at this stage is at most
\[
                \exp(\delta m\log2+O(n^{3/4}\log n)).
\]
Start at any sufficiently late level with a finite cover of
\([-A,A]\). Multiply over the geometric levels through \(n_k\).
Since \(\sum_{j\le k}\lambda n_j\le n_k/\nu+O(k+1)\), the
logarithm of the cover count is at most
\((\delta\log2/\nu)n_k+o(n_k)\). Intermediate scales cost a
factor at most r in the resulting upper box dimension bound.
Thus each fixed-onset bounded set has upper box dimension at most
\(r\delta\log2/\nu\). Taking the countable union over bounds A
and onsets gives the same upper bound for packing dimension.
Finally let \(\delta\downarrow0\).

In the original orientation C is \(c/u\), and if the roots were
interchanged it is \(-c\). Consequently one can take
\[
       \mathcal E=(-\mathcal D)\ \cup\
              \bigcup_{u\in2^{\mathbb Z}3^{\mathbb Z}}u\mathcal D ,
\]
which still has packing dimension zero by countable stability.
This proves (1) subject to the named written analytic inputs.
No exclusion of individual nonzero numbers in \(\mathcal D\)
is implicit in this dimension estimate.
