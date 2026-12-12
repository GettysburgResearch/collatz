# Two nearby observations of the counted endpoint

**PROPOSED, source-qualified.** We give a limit in total variation, including
a limit on shrinking intervals. A fixed shift of the two counters detects
both types of possible failure of the positive-integer conjecture. The
estimate that would force its variation to vanish remains **OPEN**.

Use the shortcut map
\(T(2x)=x,\ T(2x+1)=3x+2\) on the positive integers.
Put \(Q_t(x)=\sum_{r<t}1_{T^r x\text{ odd}}\) and use natural logarithms.
Set
\[
 a=\log 2,\quad b=\log 3,\quad h(i,j)=ai-bj,\quad
 \nu=a-b/2,\quad \sigma=b/(2\nu^{3/2}),\quad L=\log X.
\]
The base time is any integer \(t\to\infty\) with
\[
      (t-L/\nu)/(\sigma\sqrt L)\longrightarrow z\in[-\infty,\infty].
\]
Write \(p=\Phi(z)\), with \(\Phi\) the standard normal distribution function.
For \(s=(k,\ell)\in\mathbb Z^2\) let
\[
              D^s_t(x)=(Q_{t+k}(x)-\ell, T^{t+k}x).
\]
Only nonnegative observation times are used. In particular,
\(D^0_t\) and \(D^{(2,1)}_t\) are available from a computation of length
\(t+2\), with no decision about the subsequent trajectory.

## Shrinking intervals

Let \(x\) be uniform among the integers in \((X,(1+\epsilon_X)X]\), with
\(\epsilon_X\to0\) and \(\epsilon_X\ge L^{-1/9}\). For any
fixed nonzero \(s\),
\[
 \lim_{X\to\infty} d_{\rm TV}(\mathcal L(D^s_t(x)),\mathcal L(D^0_t(x)))
      = 1-p\sum_{C:\ s\in\Lambda_C} d_C .                         \tag{1}
\]
Here \(d_{\rm TV}\) is half the sum norm. A component \(C\) is an
equivalence class under eventual meeting, allowing two different dates.
Its natural density is \(d_C\). For an eventually periodic component with
primitive shortcut period \(P\) and \(R\) odd departures per period,
\(\Lambda_C=\mathbb Z(P,R)\). For an escaping component
\(\Lambda_C=\{0\}\).

For \(s=(2,1)\) the sum in (1) is exactly the natural density of the
basin of 1. Indeed \(T^2 y=y\) for positive y forces \(y=1\) or \(2\),
and each has one odd departure in two steps. Thus at
\(t=\lfloor 7\log X\rfloor\) the limit is the natural density of
**all** failures. Here \(7>1/\nu\). Under the fixed-target positivity
input below, even a subsequence converging to zero would suffice to prove
the conjecture. The limit concerns the overlap of two endpoint histograms.
Replacing this overlap by the pointwise common-source success fraction
would require justification. In fact (1) shows that the advantage of
arbitrary matching over using the same source tends to zero.

## Fixed source shapes

There is a probability \(\eta\) on the disjoint union of the groups
\[
               A_C=\mathbb R/h(\Lambda_C)
\]
with component masses \(d_C\). The periodic groups are circles of length
\(\chi_C=Pa-Rb>0\), since a positive cycle obeys
\(2^P=3^R\prod_{y\text{ odd on cycle}}(1+1/(3y))\), with \(R>0\).
The other groups are lines. Translations act on all groups simultaneously.
Use \(\mathcal T_w\) for pushforward by addition of w.

For any signed density \(g\in L^1(\mathbb R)\), write
\(P^s_{X,t}(g)\) for the signed measure of \(D^s_t(\lceil Xe^u\rceil)\)
under \(g(u)\,du\). The following limit uses the **full variation norm**
\(\|\cdot\|\), equal to the sum norm for discrete measures. For a
fixed finite family of shifts and shapes, put
\[
                G=\sum_s \mathcal T_{-h(s)}(g_s\,du).
\]
Then
\[
       \lim_{X\to\infty}\left\|\sum_s P^s_{X,t}(g_s)\right\|
                  =(1-p)\|G\|+p\|G*\eta\|.                        \tag{2}
\]
Convolution means integrating translations on each \(A_C\). For instance
\(g(u)=e^u 1_{0<u\le\log c}/(c-1)\) gives the uniform source shell
\((X,cX]\) up to \(O_c(X^{-1})\) in norm. Signed coefficients may be
included in the shapes.

Even with this **fixed** shell for any \(c>1\), the limit of the
distance in (1) at \(z=+\infty\) is zero exactly when every
positive-mass component supports s. Indeed the Fourier transform of this g
is \((c^{1-i\xi}-1)/((c-1)(1-i\xi))\), nowhere zero for real
\(\xi\). On each line or circle, invariance of \(g*\eta_C\) under
\(h(s)\) forces invariance of \(\eta_C\), by uniqueness of Fourier
transforms. The separation result below makes this impossible on a
positive-mass component with \(s\notin\Lambda_C\).

## Inputs and scope

1. For (2) we use the true signed source-trit bound and population
   recursion of [PR215, equations (3)–(5)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md),
   including their [PR195 signed odd-source input](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/MARKED_FIBRES.md)
   and the dependencies specified there. The construction of \(\eta\)
   in (2) needs no separation or target-density theorem.
2. For (1) and the fixed-shell detection statement we additionally use
   the natural first-minimum laws of [Weaver 175](https://rstation.ai/problems/collatz/papers/175)
   and the calibrated separation of these laws under powers of two
   and three, [PR226, first two sections](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_c/WANDERING_CLOCK_PHASE_AND_PROFILE_INVERSION.md),
   including the [calibrated joining proof and its stated inputs](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md).
   For the explicit shrinking exponent we use the two-logarithm bound
   as stated in [PR213, equation (6) and its proof](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/linear/renewal_landing.md).
   Converting zero exceptional mass into an assertion for every
   integer uses [positive lower density of predecessors](https://www.proofatlas.ai/papers/positive-lower-density-collatz-predecessors/paper-v1.pdf)
   for a fixed odd target prime to three. Every component contains
   such a target, by following the shortcut orbit through an odd departure
   and stripping any powers of two.
3. These are written source-qualified deductions. Previous results include
   [PR215's dilation test on escaping endpoint profiles](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase3/ESCAPE_DILATION_VARIATION.md).
   Keeping the unscaled integer count and the exact endpoint together
   allows a finite shift to test primitive laps, including the possible
   presence of a nonstandard bounded component.

## Relative times and odd counts

Choose a reference \(r_C\) in each component, on the cycle when there
is one. For \(x\in C\) choose any \(u,v\ge0\) with
\(T^u x=T^v r_C\). Put
\[
         c(x)=(u-v,Q_u(x)-Q_v(r_C))\pmod {\Lambda_C}.
\]
Meeting differences add by extending both meetings until their middle
paths are at the same date. A self-meeting gives a return at some
vertex, hence exactly an element of \(\Lambda_C\), and every such
element occurs. This proves well-definedness and also gives
\[
  c(x)=(w,Q_w(x))+c(T^w x),\qquad
  h:\mathbb Z^2/\Lambda_C\hookrightarrow A_C .                   \tag{3}
\]
Injectivity follows from multiplicative independence of 2 and 3.
For any observed \((q,y)=D^s_t(x)\) the label \((t,q)+c(y)\)
equals \(c(x)-s\). In particular
\[
             h((t,q)+c(y))-L=h(c(x))-L-h(s)\quad\text{in }A_C.     \tag{4}
\]
This label is used for estimates. Computing the two observations
themselves requires no knowledge of the component or its reference.
[Shift.lean](Shift.lean) checks the finite meeting identities and the
positive two-step return test.

## Reduction to a fair walk with a true final segment

By approximation in \(L^1\), start with a finite number of real
multiples of shapes
\[
       g(u)= e^u 1_{\alpha<u\le\beta}/w,\quad
       w=e^\beta-e^\alpha>0 .
\]
All endpoints \(\alpha,\beta\) stay in a fixed compact interval.
For independent fair bits let \(B_i\) count the first i ones and
\(H_i=h(i,B_i)\). Choose large H and integer \(d\ge2\), initially
fixed. Stop at
\[
           \tau=\min\{i:H_i\ge L-H\},\quad
           n_s=t+k-d,\quad J_s=\tau\wedge n_s .
\]
For large X all \(n_s\) are nonnegative. Given the stopped path draw a
fresh \(m=\lceil Y e^u\rceil\) with the indicated law g, where
\(Y=X e^{-H_{J_s}}\). The distribution of
\[
         (B_{J_s}-\ell+Q_{t+k-J_s}(m),T^{t+k-J_s}m)                \tag{5}
\]
differs from \(P^s_{X,t}(g)\) in norm by
\[
                      O_A((H^{-A}+d^{-A})/w)                       \tag{6}
\]
for every fixed \(A>0\).

Indeed use PR215's recursion at both upper cutoffs
\(e^\alpha X,e^\beta X\), with this **same** stopping line.
Uniform continuous-cutoff sampling followed by ceiling differs from
discrete cutoff sampling by \(O(1/Y)\) at scale Y, absorbed in the
recursion. At either endpoint the one-step signed error at remaining time
r and scale \(Y'\) has norm
\(\ll_B (1+\log Y')^{-B}+(1+r)^{-B}\). Each fixed-width strip is
visited a bounded expected number of times by the fair walk, by PR215
(5), and each remaining time occurs at most once. Summing with
\(B>A+2\) and subtracting the two cutoff formulas with factors
\(e^\beta/w,e^\alpha/w\) gives (6) by linearity. No assertion is
made about the actual leading bits of x conditional on this construction.

## A local description of the crossing

Let \(K(i,j)=2^{-i}\binom ij\) on its support, zero elsewhere. Define
\[
 F(\theta)=\Pr(H_v>\theta\ \forall v\ge1),\qquad 0\le\theta<a ,
\]
and extend by zero elsewhere. It has bounded variation. At a crossing
cell \(\theta=h(i,j)-L+H\) belongs to \([0,a)\). Uniformly for
\(|i-L/\nu|\le M\sqrt L\), for any fixed M, and \(H=o(\sqrt L)\),
\[
      \Pr(\tau=i,B_i=j)=K(i,j)(F(\theta)+o(1))                    \tag{7}
\]
on these cells. Reverse the bridge with exactly j ones. A first crossing
is exactly the strict inequality in F at all reversed lengths through i.
Here \(j/i\to1/2\) uniformly. At any fixed initial number of steps the
bridge differs from fair bits by \(o(1)\) in variation. Failure of a
late inequality at length v has probability \(O(e^{-c v})\) uniformly
for large v, since the required fraction of ones is at least
\(a/b-O(1/v)>1/2\) and one may use the hypergeometric Hoeffding
inequality. This also bounds the unconditioned tail. Truncation proves
(7), including at jumps of F.

We record the strip calculation used to sum these cells. For bounded
Riemann integrable f of fixed compact support, \(H=o(\sqrt L)\),
and cutoff \(t'=t+o(\sqrt L)\),
\[
   \sum_{i\le t',j} K(i,j) f(h(i,j)-L+H)
                         \longrightarrow \frac p\nu\int f.          \tag{8}
\]
For fixed M on the central range, put
\(z_i=(i-L/\nu)/(\sigma\sqrt L)\). Stirling gives uniformly there
\[
         K(i,j)=2\sqrt{\nu/L}\,\phi(z_i)+o(L^{-1/2})
\]
on the indicated strip, with \(\phi=\Phi'\). The sum over j samples the
periodization of f modulo b at the irrational rotation by a. Equidistribution
uniform in the starting angle and partial summation against the Gaussian
give (8) on the central range with the corresponding truncated Gaussian
integral, using \(2\sqrt\nu\sigma/b=1/\nu\). The binomial local bound
\(C i^{-1/2}\exp(-c(i-(L-H)/\nu)^2/i)\) after summing the bounded
number of cells per date makes the omitted tails uniformly negligible
as M grows. This bound also implies that changing the time cutoff by
\(o(\sqrt L)\) on such a strip costs \(o(1)\) for bounded f.
Taking all times in (7) and (8) gives \(\int F=\nu\), since \(\tau\)
is almost surely finite by the positive drift. The crossing mass through
\(n_s\) tends to p.

For later use, (8) remains valid with an additive \(o(1)\) error for a
moving f of uniformly bounded supremum, fixed compact support and
variation \(O(L^{1/9})\). Here we use
\(\|q a/b\|_{\mathbb R/\mathbb Z}\gg q^{-4.25}\) from input 2.
Over N consecutive indices choose a reduced Dirichlet approximant
\(p'/q\) with \(q\le N\) and \(|q a/b-p'|\le1/N\). Then
\(q\gg N^{1/4.25}\), and a complete block of q angles has interval
count error \(O(1)\), by matching to the rational grid within \(1/N\).
The remainder after full blocks is less than \(N/2\) or at most that
value. Iteration gives discrepancy in **counts**
\(O(N^{1-1/4.25})\), uniform in the starting angle. Integrating interval
errors against a function of bounded variation and taking partial sums
with Gaussian weights costs \(O_M(L^{1/9-1/8.5})=o(1)\) on the central
range. The other errors above use only the supremum.

## The part before crossing

Write \(n=t-d\). For the fixed-shape argument keep H,d fixed. On
\(\tau>n_s\), after replacing \(B_{n_s}-\ell\) by a common grade
variable j, the grade subprobability may be replaced in sum norm by
\[
       K(n,j)1_{L-h(n,j)>L^{2/5}} .                               \tag{9}
\]
In fact the difference between \(\max_{0\le i\le m}H_i\)
and \(H_m\) is tight uniformly in m. Reverse the increments to bound it
in law by the all-time maximum of a negative-drift walk. Hence replacing
no crossing by a test of the final height costs \(o(1)\), using the
binomial atom bound in a strip of width \(O(L^{2/5})\) when
\(m\asymp L\). For \(m\ll L\) with \(m/L\to0\) the strip is
out of reach, and for \(m/L\to\infty\) the no-crossing probability
tends to zero. This reasoning applies to \(m=n_s\) with the fixed
shift \(h(s)\) in the threshold. Finally
\(\sum_j|K(n+k,j+\ell)-K(n,j)|=o(1)\) by the local binomial formula
or unimodality and the finite extra convolutions. The mass in (9) tends to
\(1-p\).

At this j the remaining d actual updates in (5) start at
\(\lceil X e^{-h(n,j)}e^{u-h(s)}\rceil\). All signed terms with this
grade thus pass through a common map from \(u-h(s)\). This proves the
upper bound \((1-p)\|G\|+o(1)\) on their combined norm. For the lower
bound project the final observed pair \((q,y)\) to
\(\log y+h(t,q)-L\). The result is \(u-h(s)+o(1)\) uniformly on
(9), since throughout the final d steps all integers exceed
\(\exp(L^{2/5}-O(d+1))\). Each odd update contributes only
\(\log(1+1/(3x))\) to the error and ceiling gives a vanishing initial
error. Lower semicontinuity of variation under weak convergence yields
the matching bound.

This contribution separates in norm from that on \(\tau\le n_s\).
If \(0<p<1\), then \(t=O(L)\). All endpoints on the latter part lie
in the first \(O(L)\) future dates of \(O(e^H)\) actual starting
integers. At a given j in (9), each such endpoint has at most \(2^d\)
preimages in d steps, and each m has conditional mass at most
\(O(w^{-1}\exp(-L^{2/5}))\). Thus the two parts have overlap
\(o(1)\) even after taking the union over the finitely many shifts.
If \(p=0\) or \(1\) one of the parts already has vanishing norm.
All these conclusions concerning the grade replacement, height error and
separation of endpoint supports continue to hold when
\(H=d=\lfloor L^{1/10}\rfloor\) and \(w\ge L^{-1/9}\).
In particular for two distinct shifts and a common shrinking shell,
the two parts before crossing have asymptotically disjoint observed
supports in the sense of vanishing overlap, by the distinct limits
\(-h(s)\) of the height statistic.

## Exact count and endpoint after crossing

At fixed H define a probability \(M_H^g\) on \(\coprod_C A_C\) for
each normalized shape by the following sampling rule.

* Draw \(\theta\in[0,a)\) with density \(F/\nu\).
* Draw \(u\) with density g, independently, put
  \(m=\lceil e^{H-\theta+u}\rceil\), and report
  \[
              \theta-H+h(c(m))\in A_{C(m)} .                      \tag{10}
  \]

Extend linearly to signed shapes. The density in (10) is integrable on
each component with respect to ordinary length on the line or circle.
For the shapes under consideration only finitely many m occur. Write
\(w_m(\theta)\) for their conditional probabilities. These are
Riemann integrable by the elementary formula
\[
 w_m(\theta)=\frac{|(m-1,m]\cap
        (e^{H-\theta+\alpha},e^{H-\theta+\beta}]|}
            {e^{H-\theta} w} .                                     \tag{11}
\]

The norm of the combined crossing parts of (5) tends to
\[
             p\left\|\sum_s\mathcal T_{-h(s)}M_H^{g_s}\right\|.   \tag{12}
\]
To see why this is an equality, fix representatives \(c_m=(u_m-v_m,
Q_{u_m}(m)-Q_{v_m}(r_C))\) using actual meetings. For fixed H discard
a fixed-width set of dates at the end of the crossing range so that all
remaining continuations from m have passed their chosen meeting. The cost
is \(o(1)\) by (8). At a crossing \((i,j)\) the two observed
coordinates in (5) are now exactly
\[
       (B+Q_{t-A}(r_C),T^{t-A}r_C),\qquad
       (A,B)=(i,j)+c_m-s .                                        \tag{13}
\]
Two such outputs agree exactly when C and the class of \((A,B)\) modulo
\(\Lambda_C\) agree. Necessity follows from (4). For sufficiency,
on an escaping component the representatives agree literally. On a
cycle a whole number of periods accounts for precisely the difference
of odd counts.

In each periodic component choose the lift of every class with
\(h(A,B)-L\in[0,\chi_C)\). In the other components keep the original
pairs. Since H is fixed and m and s run over finite sets, only finitely
many shifts of the pair by periods are needed, uniformly in X. With
\(v=h(A,B)-L\), the weights of all contributions to a given lift
are, up to combined sum-norm error \(o(1)\), of the form
\[
      K(A,B)\ F(\theta) w_m(\theta),\qquad
      \theta=v+H-h(c_m)+h(s)+r\chi_C .                            \tag{14}
\]
The integer r enumerates the necessary lifts on the circle and is zero on
the line. This follows from (7), since every fixed shift of \(K\) has
ratio \(1+o(1)\) on the central range and the tails cost arbitrarily
little. The upper cutoffs on A may be taken to be t for every term,
again by (8). Adding the signed weights in (14) first and taking the
absolute value then gives \(K(A,B)\) times \(\nu\) times the absolute
value of the density in (12) at v, before its factor p. Apply (8) to this
compactly supported Riemann integrable function, restricting to the chosen
fundamental interval on a circle. This proves (12).

## A common limiting mark

Formula (10) also describes the weak limit of the projection in (4)
of the crossing part of (5), translated by \(-h(s)\) and multiplied by
p. Indeed (3) gives this projection at any remaining time, even before
the chosen meeting, so summing (7) by (8) against a bounded continuous
test suffices. Take \(s=0\), \(t=\lfloor7L\rfloor\) and
\(d=\lceil H\rceil\). Then \(p=1\). The exact projected law is the
law of \(h(c(x))-L\), independent of the observation time. The triangle
inequality and (6) therefore give
\[
            \|M_H^g-M_{H'}^g\|
              \ll_A (H^{-A}+{H'}^{-A})/w .                         \tag{15}
\]
Here tests of supremum norm at most one can be taken continuous, since
the two limiting measures are finite regular Borel measures. In particular
the constant is uniform in the shell endpoints in a fixed compact range.
Take \(H'\to\infty\) to obtain \(M^g\) and the same error bound with
the first term alone. The true projected laws tend weakly to \(M^g\).
By contraction and density these limits define a positive linear
contraction on \(L^1\), preserving the mass of nonnegative shapes.

Dilation covariance of the projected law gives
\(M^{\mathcal T_r g}=\mathcal T_r M^g\), since multiplying X by
\(e^r\) moves the centering L by r. By integrating the translates,
\[
                     f*M^g=M^{f*g}=g*M^f .
\]
For compactly supported probability densities \(g_j\) on
\([-1/j,1/j]\), the sequence \(M^{g_j}\) is tight. Indeed for any
fixed probability density f supported on \([-1,1]\), its convolution
with this sequence equals \(g_j*M^f\), a tight sequence. Enlarging a
compact set by translations in \([-1,1]\) preserves compactness and
bounds the original tails. Extract a weak limit \(\eta\).
Then \(f*\eta=M^f\) for every probability density f, and hence for all
signed shapes. This identity determines \(\eta\) uniquely by another
approximate identity. Its component masses are the natural densities:
take \(g=e^u 1_{u\le0}\), which samples the ordinary initial segment
with error \(O(1/X)\), and project to the countable set of components.

Combining (6), (9), (12), (15), and then sending H and d to infinity
proves (2) for the finite family of interval shapes. Each side is a
contraction in the sum of the input norms, giving (2) for every indicated
family by approximation. In particular, (15) is a rapid approximation
to a smoothed component law with a cost explicit in the shell width.
It makes no assertion of a uniform rate for reaching a prescribed low
endpoint from all integers below \(e^H\).

## Identifying the mark and its disjoint translates

Let \(m_*\) be the minimum of the entire future of x and \((i,j)\)
the time and odd count at the first appearance of \(m_*\).
Set \(L_*=x3^j/2^i\). By (3),
\[
              h(c(x))-\log x = h(c(m_*))-\log L_*
                                    \quad\text{in }A_C.           \tag{16}
\]
The natural law of the left side converges weakly to \(\eta\).
For example (15) and the convolution identity give the joint weak limit
of \((u,h(c(x))-L)\) as \((u,u+V)\), with V of law \(\eta\)
independent of the source u. Test products by absorbing any bounded
continuous function of u into g. Tightness follows from convergence of
both marginals. Ceiling changes \(\log x-L-u\) by \(o(1)\) in
probability. Use again \(g=e^u 1_{u\le0}\).

Input 2 identifies the right side of (16) by mixing the natural
first-minimum residual laws over the tight countable minimum cells.
For each component and every fixed shift s,
\[
  s\notin\Lambda_C\quad\Longrightarrow\quad
      \eta_C\perp\mathcal T_{-h(s)}\eta_C .                         \tag{17}
\]
Indeed, any nonzero common submeasure could be lifted, by disintegration
over the observed mark, to a joining absolutely continuous in each
marginal with the corresponding natural ray law. Fix both minima and
the integer lift on a positive-mass piece. Then the two residuals have
ratio \(2^u3^v\) for fixed integers \(u,v\). The calibrated joining
result in input 2 forces the two first-minimum roots to be the same and
\(u=v=0\). Specifically, its aligned paths agree after extension by
their deterministic futures, so their global minima and the first dates
of these minima agree. With the roots equal, (16) then forces
\(h(s)\in h(\Lambda_C)\), a contradiction to (3).
This proves (17). It also explains why a statement just about atomlessness
of the individual laws would be insufficient for (1).

## Passing to shrinking intervals

Now \(\alpha=0\), \(e^\beta=1+\epsilon_X\), \(w=\epsilon_X\), and
\(H=d=\lfloor L^{1/10}\rfloor\). The transfer error (6) tends to
zero. We use (7) and the moving version of (8) to show that the **crossing
part** of each simulated observation (5) has projection (4) converging
weakly to
\[
                         p\mathcal T_{-h(s)}\eta .                 \tag{18}
\]
For this step one must avoid any bound on the merger clocks from the
many possible m. By (3) the test of the projection is a test of (10)
regardless of the length of the final true piece. Take a bounded
Lipschitz test on the union, with each circle or line given its usual
metric truncated at one and different components at distance one.
The function of \(\theta\) after averaging over m and multiplying by F
has bounded supremum and variation \(O(1+1/w)\), for unit test norms.
Indeed \(w_m(\theta)\) in (11) has supremum and variation
\(O(e^{-H}/w)\) on \([0,a]\). Each moving endpoint of the interval
is monotone, so its contribution to the variation of the length within
a fixed unit cell is at most one. Summing over \(O(e^H)\) possible m
gives the claim. Thus the projected integral differs from the translated
\(pM_H^g\) integral by \(o(1)\), by (7) and (8). Bound (15) replaces
this by \(p M^g\), which tends after translation to (18). This use of
(15) first fixes the shape and H when passing to the auxiliary scale
limit there, then uses the resulting uniform bound for the moving
parameters here.

By (17) and lower semicontinuity of variation, the crossing parts of
the s and zero simulations have asymptotic distance at least
\(p\sum_{C:s\notin\Lambda_C}d_C\), using the half norm. Before
crossing their distance tends to \(1-p\), and the endpoint separation
following (9) allows the two bounds to add. This proves the lower bound
in (1).

For the upper bound we verify ample time on each supported lap. Fix any
periodic component C and a specified vertex on its cycle. For ordinary
uniform sources through Y in this component, the mass not yet reaching
that vertex by \(10\log Y\) tends to zero. This follows from (5)
with fixed H,d, followed by their increase: crossing has probability
tending to one, the residual m take only finitely many values, and after
crossing the available time tends to infinity in probability. One may
first take sources on \((Y/2,Y]\) and then sum finitely many such shells
and bound the tail. The event of being on the cycle by the stated time
is a test of the endpoint. To test the specified vertex it suffices to
allow one additional period, or to run the preceding argument at
\(9\log Y\).

Return to the moving shell. With \(t'=t+\min(0,k)\), apply (5) at
\(t'\) and restrict to \(\tau\le t'-L^{1/3}\), which still has
mass tending to p. By (7) and (8), the mass on this event with
\(m\in C\) tends to \(p d_C\), as in (18). The mass of such m failing
to reach the chosen vertex in \(L^{1/3}\) further steps is \(o(1)\).
Indeed the same variation bound for the averaged test holds for every
moving indicator on m alone. The integrated weight of any m against
\(F(\theta)d\theta/\nu\) is \(O(e^{-H})\): it is bounded by
\(O(e^{-H}/w)\) times a support length \(O(w+e^{-H})\).
There are \(o(e^H)\) offending integers through \(2e^H+1\) by the
ordinary-source assertion and \(H=o(L^{1/3})\). Thus in the true
moving population the probability of being on this cycle by \(t'\)
has lower limit at least \(p d_C\).

For each component with \(s\in\Lambda_C\), the two observations on
the *same* x coincide whenever it has reached the cycle by \(t'\).
Sum over finitely many such components and then pass to all of them.
The coupling inequality proves the opposite bound in (1). The discrepancy
between continuous sampling with ceiling and the uniform integers in
the stated shell is \(O(1/(X\epsilon_X))\), completing the proof.

## What the calculation leaves open

A deterministic continuation of one step sends every counted pair
\((q,y)\) to \((q+1_{y\text{ odd}},Ty)\). It acts on the two
histograms in the same way, so their distance is nonincreasing in t.
At fixed X its limit is the variation after quotienting by the exact
meeting differences of (3), by eventual matching for a finite source
set. Monotonicity alone gives no decay to zero. The missing assertion
is such decay on a growing population at the specified postcritical
times, or another reason ruling out every component without the
\((2,1)\) lap. Neither the trit cancellation nor the local limit
calculation here supplies that assertion.
