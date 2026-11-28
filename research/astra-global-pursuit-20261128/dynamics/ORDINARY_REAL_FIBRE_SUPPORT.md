# Every positive integer root has a closed real coding set of zero length

Let \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on the positive odd integers. Fix a
positive odd root \(a\). Write \(P_a\) for its odd ancestors, including \(a\)
itself. A finite inverse word from \(a\) has odd depth \(j\), exponent total
\(s\), gain \(A=3^j2^{-s}\), source \(v\), and real intercept
\(R=a-Av\). Let \(K_a\) be the closure of these intercepts over first visits
to \(a\), including the empty word.

**Theorem.** \(K_a\) has Lebesgue measure zero for every positive odd
integer \(a\). The same holds for the closed set obtained by allowing
arbitrary repeat visits. In particular, the real coordinates of *all*
legal infinite inverse rays at the specified ternary integer belong to
one compact null set. For a ternary unit the closed unrestricted set has
Hausdorff dimension one. For a nonunit the only finite word is empty.

**Earlier repository proofs.** PR 193 already proves both the fixed-root
closed nullity theorem and the whole escaping-component closed nullity,
using its canonical inverse path measure, a one-sided cylinder mass
floor and a finite-crossing differentiation argument. PR 212 already
proves a universal compact null set for all simple positive segment
corrections, which also implies the all-component survival conclusion
by passage to limits. The proof here instead constructs its singular
measure directly from ordinary finite-source minimum cells and places
bounded-intercept physical sibling carriers inside each individual
edge. No priority is claimed for the closed nullity statements.
[PR 193, CLOSED_CORRECTION_SUPPORT, pin 100ba857](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md) ·
[PR 212, universal simple-segment closure, pin 36c64bdf](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md).

Weaver 175/v1, Theorem 2, derives an anomalously slow first-hit
consequence from \(|K_a|>0\). Its Theorems 1 and 3 put the natural
measures and all rays with geometric frequencies and mean two on null
carriers. The argument here rules out the positive-length premise for
the *whole closed set*, with the additional bounded-intercept ordinary
density floor below. It imposes no digit frequency, speed or typicality
on the ray. The imported results have not been formally rebuilt here.
[Weaver 175/v1, Theorems 1–3](https://rstation.ai/problems/collatz/papers/175) ·
[Weaver 19/v2, §9, integer codes and real gap](https://rstation.ai/problems/collatz/papers/19).

## Singular measure and ordinary weight on each edge

For the unique first-hit word from \(v\in P_a\) write
\[
 f_a(v)=Av/a=1-R/a=\prod_{0\le i<J_a(v)}
                         \frac{3U^iv}{3U^iv+1},\qquad f_a(a)=1.
\]
Extend \(f_a\) to sources with odd part in \(P_a\) by first stripping
powers of two. For \(N\ge1\) put mass \(1/N\) at each \(f_a(n_{\rm odd})\)
with \(n\le N\) and \(n_{\rm odd}\in P_a\). Fix any subsequential weak
limit \(\mu_a\) of these subprobabilities on \([0,1]\); existence of a
unique whole-sequence limit is unnecessary for the edge argument.

Every such \(\mu_a\) is singular. Indeed the global orbit minimum \(r\)
of a source contributing to it satisfies \(r\le a\). On the cell of
minimum \(r\), the natural law of \(f_r\) is singular by Weaver 175,
Theorem 1, after the Lipschitz coordinate change
\(\rho\mapsto2^{-\rho}\); zero-density cells contribute zero. Split
according to the order of the first occurrences of \(r\) and \(a\).
If \(r\) comes first then \(f_a(v)=f_r(v)f_a(r)\); if \(a\) comes
first then \(f_a(v)=f_r(v)/f_r(a)\). Use the multiplier one when
\(a=r\). Only use a factor whose associated directed segment exists.
Each restricted empirical measure of \(f_r\), against any nonnegative
continuous test, is dominated by the empirical measure on the whole
cell. By passing to a common further subsequence over this finite
partition, its limit is dominated by that cell's singular law. The
finitely many constant multiples of the values still give singular
measures. Summing proves the assertion.

Fix \(x\in P_a\setminus\{a\}\) and \(y=Ux\). The mark interval on its
edge is
\[
 I_x=[f_a(x),f_a(y)],\qquad |I_x|=\frac{f_a(x)}{3x}\le\frac1{3x}.
                                                                    \tag{1}
\]
There is an absolute \(c>0\) such that
\[
                        \mu_a(I_x)\ge c/x\ge 3c|I_x|.               \tag{2}
\]
To prove this choose a side parent
\(z=4^\ell x+(4^\ell-1)/3\) of \(y\), with \(1\le\ell\le6\),
that is a ternary unit and nonperiodic. The candidates successively
advance by one modulo three, so four are units. At most one candidate
is periodic, since such a parent would be the unique cycle predecessor
of \(y\). Thus \(4x+1\le z\ll x\). The forward segment from \(y\) to
the first \(a\) is fixed. Neither \(z\) nor any ancestor entering \(z\)
can have visited \(a\) earlier, since \(a\to z\to y\to a\) would
put \(z\) on a cycle. In particular \(z\in P_a\).

At each nonperiodic unit \(z\), the bounded-intercept carrier \(G_z\)
of PR 221 has odd sources of lower natural density at least \(c_0/z\),
all hitting \(z\) with intercept \(\beta\le1/2\). This statement is
uniform in \(z\); its proof uses the bounded-real, fixed-total atom
floor and prepends one large legal exponent. For \(v\in G_z\),
\[
 \frac{f_a(v)}{f_a(y)}
 =\frac{3z}{3z+1}(1-\beta/z)
 \ \ge\ \frac{3z}{3z+1}(1-1/(2z))
 \ \ge\ \frac{3x}{3x+1}=\frac{f_a(x)}{f_a(y)} .
\]
The penultimate inequality follows from \(z\ge4x+1\); the ratio is
also at most one. Thus every such ordinary \(v\) contributes inside
the closed interval \(I_x\). The closed-set weak-limit inequality proves
(2). This use of the carrier is the step extending typical-ray
singularity to arbitrary attainable points.
[PR 221, bounded-intercept carriers at all nonperiodic units, 41d227c9](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md) ·
[Freelan 200/v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

## Every nontrivial accumulation point differentiates the edge measure

Put \(E_a=\overline{\{f_a(v):v\in P_a\}}\), so \(K_a=a(1-E_a)\).
Except for a countable set, a point \(t\in E_a\) is strictly between
zero and one, is not attained by any vertex, and is approached by
ordinary mark values from below. Indeed an unattained point of the
closed set with a left neighborhood free of points is an endpoint of
a complementary interval, and these intervals are countable. For such
a \(t\) take marks \(f_a(v_n)\uparrow t\). Their forward paths terminate
at mark one and strictly increase. Select on each path the unique edge
\(x_n\to Ux_n\) crossing \(t\). Then
\[
                    f_a(v_n)\le f_a(x_n)<t<f_a(Ux_n).
\]
Thus \(f_a(x_n)\to t\); the \(x_n\) eventually avoid every finite set,
and \(r_n=|I_{x_n}|\to0\) by (1). The symmetric interval of radius
\(r_n\) at \(t\) contains \(I_{x_n}\), hence (2) implies
\[
            \limsup_{r\downarrow0}\frac{\mu_a([t-r,t+r])}{2r}
                               \ge 3c/2.
\]
The differentiation theorem for finite measures on the line gives
symmetric derivative zero at Lebesgue-almost every point for the
singular measure \(\mu_a\). It follows that \(E_a\), and hence \(K_a\),
has length zero.

If \(a\) is nonperiodic, every visit is a first visit. At a periodic
\(a\) a finite word beyond the first hit appends \(k\) complete forward
laps, multiplying \(a-R\) by \(b^k\), where \(b\) is the product of
\(3u/(3u+1)\) over the odd states of one lap. Since \(0<b<1\), the
complete closed set is the union of the resulting countable compact
copies of \(K_a\) and their one possible further limit point \(a\).
Every infinite legal ray gives a limit of its ordinary finite-prefix
intercepts. For each ternary unit the unrestricted closure carries
the exact-dimension-one [canonical real fibre](ORDINARY_REAL_FIBRE_DIMENSION.md),
which proves the dimension assertion. The same dimension holds already
for the first-hit closure at a unit: when the root is periodic,
countable stability of Hausdorff dimension and the preceding lap
decomposition give it back.

## Escape and finite cuts at every complementary interval

On a hypothetical escaping component \(C\), let \(F(v)\) be the product
of the odd survival factors over its entire future. Set
\(E_C=\overline{\{F(v):v\in C\}}\). This is again a compact null set of
Hausdorff dimension one. For the length conclusion, fix \(\varepsilon>0\).
If \(F(v)\le1-\varepsilon\), then its forward odd path visits some
\(a\le B(\varepsilon)\): otherwise the uniform reciprocal packing bound
on simple segments gives \(-\log F(v)\le C B^{-\sigma}\).
Thus all such values belong to the finite union of \(F(a)E_a\) over
these ordinary \(a\) in the component. The same finite-cover argument
works for the closure strictly below \(1-\varepsilon\). Let
\(\varepsilon\downarrow0\) and add the point one. The dimension follows
from the positive mass and lower dimension of the component survival
measure in the [ordinary fibre result](ORDINARY_REAL_FIBRE_DIMENSION.md).

For either \(E=E_a\) or \(E=E_C\), write \(f=f_a\) or \(F\) respectively.
If \((u,v)\) is a bounded complementary interval with both endpoints in
\(E\), each \(t\in(u,v)\) has an exact finite crossing set
\[
               D_t=\{x\text{ odd}: f(x)<t<f(Ux)\}.
\]
For the rooted case restrict to \(x\in P_a\setminus\{a\}\). Every source
of mark below \(t\) enters exactly one of these vertices, since its mark
increases to one on the forward odd path. Conversely every ancestor of
a crossing vertex has mark below \(t\), with ancestry stopped at the first
visit to \(a\) in the rooted case. Thus \(D_t\) is an antichain in that
tree and the sublevel family is the finite union of its precursor cones.
Each crossing interval has length at least \(v-u\). Equation (1) gives
\(x\le1/[3(v-u)]\), also for \(F\). By taking actual marks approaching
\(u\) and following them to the cut, the finite maximum of \(f(x)\) over
\(D_t\) equals \(u\). In particular the left endpoint is attained by an
ordinary vertex; the right endpoint need not be used in this argument.

The full closed spectrum over *all* escaping components is also null.
Indeed the cutoff of the reciprocal packing argument is uniform in the
component and the source. At distance bounded away from one, only the
finitely many rooted spectra belonging to escaping integers below that
cutoff are needed, irrespective of the number of components. Add the
single value zero for eventually periodic sources. The resulting global
closed set has length zero. Its gaps have the same finite crossing cuts
among all escaping sources. In particular the survival distribution and
its [barrier profile](ORDINARY_SIGN_BARRIER_PROFILE.md) are locally
constant on dense open sets after their respective changes of coordinate.
The existence of an escaping component and the classification of
positive cycles remain undecided.
