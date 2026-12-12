# Ordinary destinations of a coalescing system at the contraction time

**Proposed written theorem.** Let \(T(2w)=w,\ T(2w+1)=3w+2\),
let \(Q_j\) count odd departures through j steps, and put
\[
      \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad R v=\{v+\gamma\}.
\]
Take v uniform on \([0,1)\), real \(m\to\infty\), and finitely many
integers \(k_i=k_i(m)\) with \(k_i/\sqrt m\to u_i\). The inputs are
\[
             x_i=\lfloor 2^{m+R^{k_i}v}\rfloor .
\]
Let f be any finite-valued mark invariant under T above a fixed cutoff,
with natural probabilities \(p_a\) for all values. It may for example
record all visits to a fixed finite set of positive integers. The word
"visits" here means the indicators of ever visiting the specified
sites. For one fixed positive odd site b, let \(q_b(x)\) be the
number of odd departures strictly before first reaching b, defined
only on its predecessor set. We can and do include its hitting indicator
in f.

Start coalescing Brownian motions at \(u_i\), with variance rate
\(1/(4\mu^3)\), and observe their positions \(W_i\) at time 1.
Different particles have independent increments until they meet and
then run as one. Attach a mark of law p independently to each distinct
position, independently of the motions, using that one mark on every
particle there. Then jointly:

* The actual marks \(f(x_i)\) converge in distribution to these marks.
* For each i hitting b,
\[
       \frac{k_i+q_b(x_i)-m/(2\mu)}{\sqrt m}
                              \quad\text{converges to } W_i.          \tag{1}
\]
  Use a cemetery point on misses, in both laws.
* Include also **exact equality** between any two integers
  \(k_i+q_b(x_i), k_j+q_b(x_j)\) on the hit coordinates. The equality
  indicators converge to the equality indicators of the positions.
  This assertion does not follow from weak convergence in (1) alone.

In particular if \(d(b)\) is the natural density visiting b, then
\[
 \begin{split}
 &\Pr\{\text{all hit b with the same } k_i+q_b(x_i)\}\\
 &\hspace{30mm}\longrightarrow
   d(b)\operatorname{erfc}\!\left(
           \mu^{3/2}(\max_i u_i-\min_i u_i)\right).                   \tag{2}
 \end{split}
\]
Use order preservation and the reflection principle on the two
outer motions. The f-distribution also makes sense for countably
many colors whose natural probabilities sum to one, by truncation.
This gives a version for actual components, using the inputs of
[INDEPENDENCE §5](INDEPENDENCE.md).

The inputs are the monotone-map proof in [FLOW](../ramanujan/FLOW.md),
including its uniform prospective comparisons, the path tightness
argument of [JOINT](../ramanujan/JOINT.md), the short common-tape
coalescence proof of [PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md),
and the joining and angular arguments of [INDEPENDENCE](INDEPENDENCE.md).
In particular we use the indicated Subspace Theorem input. The proof
of (2) alone does not need the angular spectrum theorem. Only one
hit probability is then read in the limiting event.

## 1. Aligned grade paths before the contraction time

We may suppose \(\min k_i=0\) by rotating v, subtracting the minimum
from all indices and finally adding the deterministic common shift
to (1). Pass to subsequences on which all scaled differences have
limits. Write
\[
  x=2^{m+v},\quad j_i=\lfloor v+\gamma k_i\rfloor,\quad
  x_i=\lfloor 3^{k_i}2^{-j_i}x\rfloor .
\]
Thus arm i starts at **absolute date** \(j_i\) and with grade \(k_i\).
At integer dates \(t\ge j_i\) put \(G_i(t)=k_i+Q_{t-j_i}(x_i)\).
At time \(s=t/m\) use the centered path
\[
                      Z_i(s)= (G_i(t)-t/2)/\sqrt m
\]
with linear interpolation and constant continuation to the left.
For every fixed \(s_*<1/\mu,\ s_*>0\), these paths through \(s_*\)
converge jointly to coalescing Brownian motions of variance rate
\(1/4\) starting at \(\mu u_i\). Also for some fixed D, with
probability tending to one, at all relevant dates,
\[
         |T^{t-j_i}x_i-3^{G_i(t)}2^{-t}x|\le m^D.                    \tag{3}
\]

We give the changes needed in FLOW, since a list of independent
multipliers as in JOINT would give an incorrect answer. First use
x uniform in a real interval of length comparable with \(2^m\)
inside this octave, splitting at the boundedly many changes of
\(j_i\). Pieces of negligible relative length can be dropped.
We will also use real intervals of length \(2^{\rho m+o(m)}\)
with \(\mu s_*<\rho\le1\), at arbitrary positions in the octave.
The proof works along every such sequence, splitting into pieces as
above and discarding pieces of vanishing relative mass. Smooth
bounded changes of the macroscopic density follow by subdivision.
In particular it applies to log-uniform x and to its conditional
law on any such interval.

For the first short interval let \(J=\max j_i=O(\sqrt m)\). Write
\(x=2^J(w+\theta)\), with w an integer and \(0\le\theta<1\).
Discard two incomplete periods of length \(2^J\). At J the states
are exactly \(3^{G_i(J)}w+c_i\), with intercepts of log size
\(O(1+J+\max k_i)\) determined by \(\theta\). Moreover
\[
          \frac{G_i(J)-J/2}{\sqrt m}
                    =\frac{k_i-j_i/2}{\sqrt m}+o_{\Pr}(1)
                    \longrightarrow\mu u_i .                       \tag{4}
\]
In fact the first \(J-j_i\) bits of each arm are marginally uniform:
the low residue is that of
\(\lfloor 3^{k_i}2^{J-j_i}\theta\rfloor\), and \(3^{k_i}\) is an
integer. Use the fair parity bijection and the maximal second-moment
inequality also for the whole initial piece. Conditional on \(\theta\),
w supplies the next short tape, uniform up to exponentially small
error by complete periods. The PR212 theorem on that tape applies
to the entire family by (4), uniformly on the typical parameters
by the subsequence criterion. It gives the asserted finite-dimensional
law on the first short interval. For (3) there each single input
has fair parity tape up to exponentially small error, as its real
interval before rounding has length comparable to the x interval.
The error from the original rounding is bounded initially by one.
The square-root moment contraction of FLOW §3, starting with this
bound, gives the simultaneous polynomial residual estimate. One
may use initial errors zero and minus one and interpolate, so no
independence of the original fractional part is needed.

For all later dates use exactly the prospective maps of FLOW (8)
with baseline x, grades centered at \(t/2\), and scaling \(\sqrt m\).
For a shorter population the time and space rescalings from its
natural logarithm of length are deterministic, with
\(\rho>\mu s_*\) precisely the required strict inequality. One can
work with \(\lfloor x\rfloor\) in those maps. For fixed positive
initial date the multiplier on the fractional part of x is
exponentially small on every fixed centered grade range, so the
offset allowances include this change. The record comparison gives
another description: at a common short-interval start, take the
least grade g among a finite collection and write
\(3^g2^{-t}\lfloor x\rfloor=w+\theta\). For the grade \(g+e\) the
state in the map is \(3^e w+\lfloor3^e\theta\rfloor\).
The finite fractional record through the largest e and the short
binary record of w have asymptotically independent uniform laws by
FLOW (3). Conditional on the former, PR212 applies to the latter,
since \(e=O(\sqrt m)\). Thus **each limit map sends any finite
ordered list to the corresponding coalescing transition**. This
identifies its joint evaluations, in addition to the one-point
marginal of FLOW.

Apply the independent-map argument of FLOW §§1,4 **only at
strictly positive starting times**. On any fixed time interval
beginning at a positive date all the hypotheses are unchanged:
small-total-length independence for separated intervals follows
from the records, and the simultaneous residual and order bounds
of FLOW (6),(7) imply the inward approximations and composition
identity by the same rational bracket proof. Thus the limiting
maps are independent on the full finite partition there.

To avoid needing independence from the initial vector, take a
small fixed positive time h. With probability tending to one as
first m grows and then h decreases, the actual normalized grades
at h are within \(h^{1/4}\) of the deterministic starting positions
by the short-tape estimate above. Their offsets are polynomial.
Start the limit maps at h from two deterministic brackets about
each initial position, at distances between \(2h^{1/4}\) and
\(3h^{1/4}\). On a fixed subsequent partition the actual grades
are squeezed between the resulting paths in the limit. Indeed
include h and all cuts in the countable coupling of FLOW §4.
With the initial short piece chosen longer than h, the residual
bound holds at h. At each later cut the actual outputs admit
subsequential limits by the uniform order estimate on slightly
larger brackets, and have polynomial offsets by the simultaneous
residual bound. To propagate a lower or upper inequality, use
rational comparison points strictly outside the respective
limiting bracket, apply FLOW (7) with positive macroscopic
separation, and take one-sided limits. The next monotone map
is almost surely continuous at the bracket value since that
value depends only on preceding maps and the map is almost
surely continuous at each deterministic input. No independence
from the unknown grade inside the bracket is required.

At each prescribed observation time the expected distance between
the two limiting brackets is at most \(6h^{1/4}\) by the transition
means. Include the exact deterministic starting positions in the
same maps at h. Their finite-dimensional laws converge as h decreases
to those claimed, by continuity of the coalescing motions in time.
This proves the finite-dimensional assertion. For (3) the polynomial
exponent can be kept fixed: use one fixed short partition from
time zero, the tight grades already obtained and the simultaneous
estimates of FLOW at all positive cuts. Tightness of paths follows
marginally by applying JOINT §3 to each rounded input on its own
real interval and using (4) for the time shift.

One further detail will be useful below. The same limit holds in
**mean conditional bounded-Lipschitz distance** over cells of x
of length \(2^{\mu s_*m-o(m)}\). Indeed on each such cell the
argument just given works up to \(s_*-\epsilon\), uniformly by
the subsequence criterion. Extend those paths constantly. The
mean conditional cost of this change is bounded by the unconditional
modulus of continuity in probability, using truncation at two.
Let \(\epsilon\downarrow0\), as in JOINT §4. This observation also
holds with bounded fixed factors in the cell lengths and a final
discarded piece of vanishing probability.

## 2. Absolute landings preserve a cluster exactly

Take small fixed \(0<\kappa<1/4\), \(N=\lfloor\kappa m\rfloor\).
For each i stop at the first t from \(j_i\) such that
\(3^{G_i(t)}2^{-t}x<2^N\). Denote the crossing grade by \(g_i\).
All failures are negligible. Indeed the preceding path theorem on
a slightly larger precritical horizon gives crossing time divided by
m tending to \(s_*=(1-\kappa)/\mu\) uniformly over this finite list.
The linear part stays high until crossing and so do the states by
(3). The crossing step must be even and for any selected g
\[
    t(g,v)=\lfloor m+v+\gamma g-N\rfloor+1,\qquad
    Y(g,v)=2^{N-1+\{m+v+\gamma g\}} .
\]
The same identity at the previous date proves the exact time formula,
including the strict-boundary convention. In particular,
\[
    w_i=\frac{g_i-(m-N)/(2\mu)}{\sqrt m}
            =\frac{Z_i(s_*)}{\mu}+o_{\Pr}(1).                       \tag{5}
\]
Use tightness and substitute \(t=m-N+\gamma g_i+O(1)\).
By §1, the joint limiting vector is the system in the statement
observed at time \(1-\kappa\). The convergence holds in mean
conditional distance on x-cells of length
\(2^{m-N-\sqrt m}\). For (5) the conditional error truncated at two
has vanishing expectation by the unconditional estimate.

Fix a finite real box and partition it into bins of width at most
\(\eta\) in each individual coordinate. The bin probabilities for
the full vector, conditional on the cells, have vanishing mean
absolute errors from their limiting values. Every marginal law is
continuous. Use the same one-dimensional bins on each arm. For
a cell and a bin, consider all possible landing states within
\(2m^D\) of \(Y(g,v')\) for any \(v'\) in that cell and any grade
in the bin. Except on a set of cells of probability
\[
                         O(\eta/\sqrt\kappa)+o(1)                     \tag{6}
\]
for that bin, all give the same f and the same hit status, and on
a hit give the **same** \(g+q_b(\text{landing state})\).

Here the state is indexed together with its g, even if a state appears
more than once. Apply [INDEPENDENCE §2](INDEPENDENCE.md) with first
grade \(g_0\) in the bin and latest time \(t_0\) among the candidates.
For the sampled v let \(z=\lfloor3^{g_0}2^{-t_0}x\rfloor\).
The cell-scale variation in this expression is \(o(1)\).
Each candidate is
\(2^e3^{g-g_0}z+c\), where \(e=t_0-t(g,v')\ge0\),
\(e\le2\eta\sqrt m+O(1)\), and
\(\log(2+|c|)=O(\eta\sqrt m+\log m)\). Take e steps on each;
their subsequent affine grades equal the original \(g-g_0\)
plus the odd counts just used. The mixed family joins by
\(\lfloor N/3\rfloor\) further dates with the claimed error,
with **equal effective grades**, and without encountering b or the
cutoff en route. This gives (6), and proves that same-bin arms hit
with equal original \(k_i+q_b(x_i)\) on success. The distribution
of each candidate anchor z is bounded by a constant times uniform
on an interval of comparable size, as in that proof. Log-uniform
sampling simply has bounded density relative to uniform sampling.
There are only boundedly many possible \(t_0\) on the octave.
The bad event refers to the whole cell and bin: failure of their
stated common property implies failure of the joining test for
**every** sampled member of the cell. As in INDEPENDENCE, (6)
costs \(O(\eta/\sqrt\kappa)+o(1)\) for a selected bin, by the
conditional bin comparison and summing with the bin probabilities.
This also applies arm by arm to finitely many arms.

## 3. How many odd steps remain?

We need just this fixed-site tightness at a high octave of size Y:
\[
 \lim_{A\to\infty}\limsup_{Y\to\infty}
 \frac1Y\#\{y\in[Y,2Y):y\to b,\
 |q_b(y)-(\log_2 Y)/(2\mu)|>A\sqrt{\log_2 Y}\}=0.                   \tag{7}
\]
One input giving (7) is [PR215, timed floors (3)–(4)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/TIMED_FLOOR_AND_CLOCK_CENTRES.md).
Take a fixed large floor at least b, with exceptional fraction
arbitrarily small. The first-hit raw time on hits then differs from
the first-floor time by one of finitely many fixed values. The raw
time is centered at \((\log_2 Y)/\mu\) with tight fluctuations on the
stated scale. For raw first-hit time l,
\[
                   l=\log_2(y/b)+\gamma q_b(y)+O(1),
\]
by the [simple-segment correction bound](../altitude/SIMPLE.md).
This proves (7).

In each cell and bin choose the representative
\(\lfloor Y(g,v')\rfloor\) at its first grade and the left endpoint
of the cell. Its law for a fixed grade transfers (7) with a bounded
factor: the ideal phase on the full octave is uniform, and evaluation
at the cell endpoint perturbs the real state by \(o(1)\) away from
a seam set of vanishing probability. For example the new integer
probabilities are \(O(2^{-N})\) by counting cells in each of the
boundedly many inverse intervals. Use conditional bin convergence
again, then (6), and enlarge the limiting box. It follows, on the
hit coordinates, that
\[
  \frac{k_i+q_b(x_i)-m/(2\mu)}{\sqrt m}
                         = w_i+o_{\Pr}(1)                            \tag{8}
\]
in the successive limits m growing, \(\eta\) decreasing, then
\(\kappa\) decreasing. More precisely the error outside a set of
arbitrarily small limiting probability is at most
\(2\eta+C A\sqrt\kappa+o(1)\) with A fixed sufficiently large.
The representative has a grade within \(\eta\sqrt m+1\) of the
selected grade. We do not presume an a priori joint clock theorem
conditional on neighboring hits.

## 4. Coloring the surviving particles

For fixed \(\kappa\), first replace all selected marks by bin
representatives as above. Then replace the vector of bin choices by
that of a coalescing system at time \(1-\kappa\) independent of v.
This uses conditional convergence against arbitrary bounded tests
of the cell and joint bin, also allowing continuous tests of the
positions after approximation on a large compact set. Round these
Brownian positions w to grades
\[
             g(w)=\lfloor(m-N)/(2\mu)+\sqrt m\,w\rfloor .
\]
Changes of bins at boundaries under this rounding have negligible
probability. By (6) again the marks can be read as
\[
       f\left(\left\lfloor 2^{N-1+\{m+v+\gamma g(w)\}}\right\rfloor\right).
                                                                         \tag{9}
\]
In particular a cluster has only one such mark. All comparisons here
are in bounded tests, with error tending to zero upon first taking m
large and then taking \(\eta\) small. If we use only the event of a
single cluster and its label, the conditional mean in (9) over v
converges to p uniformly in its grade by ordinary density and partial
summation. This suffices for the labeling step of (2).

For the full assertion fix any partition of the arms into clusters.
On this event the distinct positions have a joint Lebesgue density
on their space of representatives. Moreover these subprobability
densities converge in total variation as \(\kappa\downarrow0\) to
their time-one versions. To see this, stop at time \(1-\delta\).
Outside the event of any new collision in the remaining time, use
independent Gaussian continuations of the surviving representatives.
The event of a new collision costs \(o(1)\) as \(\delta\downarrow0\),
by the pairwise continuous hitting-time laws at 1. For fixed \(\delta\)
the Gaussian continuations have densities continuous in time in
\(L^1\) away from their start. This proves both assertions by taking
\(\kappa<\delta/2\). The same reasoning covers any deterministic
initial ties.

Approximate the limiting density, multiplied by any fixed bounded
continuous position test, in \(L^1\) by finite linear combinations
of indicators of bounded boxes with positive side lengths. This
costs arbitrarily little in all sufficiently late laws. For each
box the integrals in the distinct w coordinates of the product of
the prescribed color indicators in (9) separate, before integrating
over v. For a fixed interval of positive length in w, the corresponding
grade average has weights of total mass one after normalization and
total variation \(O(1/\sqrt m)\). As \(\kappa\downarrow0\) its
width in units of \(\sqrt{N-1}\) tends to infinity. By
[SPECTRUM (1)](SPECTRUM.md) this average as a function of v converges
in \(L^2\) to the assigned color probability in the successive limits.
Indeed the multiplier away from the window
\(\|\ell\gamma\|\le1/(B\sqrt{N-1})\) is \(O(B\sqrt\kappa)\) at fixed B,
and the nonconstant energy in the window is \(O(1/B)\) in limsup.
Use boundedness and telescope the product. The resulting coloring
is precisely the independent assignment in the theorem.

Finally on the approximating system each pair in one cluster has
identical w, hence identical bin, and (6) ensures exact common
grade on a hit. The chance of distinct Brownian positions within
a shrinking distance tends to zero, uniformly in the last limit
by the density argument. By (8) no distinct clusters can then have
equal hit grades except with vanishing probability. The partition
and positions at \(1-\kappa\) tend jointly to those at 1, since
there is almost surely no first collision at exactly 1. This proves
all the asserted joint limits.

The conclusions concern samples from long intervals. The proof
does not cover a prescribed single v. In particular it allows
several positive components with independent labels on the
surviving particles.

## 5. Simultaneous equality of both clocks

In (2) one may also require
\[
       \lfloor v+\gamma k_i\rfloor + l_b(x_i)
                       \quad\text{independent of i},                 \tag{10}
\]
where \(l_b\) is the raw first-hit time. Indeed §2 advances every
landing to the **same absolute date** \(t_0\) before using one
synchronous counted joining test. On the single-cluster event all
arms are in the same bin, no b is visited in the preparation or
test, and both absolute clocks then agree at the first hit.
In reversing the initial change of origin by the minimum grade,
the added date \(\lfloor v+\gamma\min k_i\rfloor\) is the same
for all arms, by the floor addition identity. This proves (10)
at the same limiting probability. The strengthened version is
useful for real corrections without passing to a circle.

[Partners.lean](Partners.lean) formalizes this step. Given a menu
description with absolute date, initial grade credit, the early
nonvisit bounds, and a successful common counted test, it proves
the exact first-visit equivalence and simultaneous equality of both
clocks for every pair of members. The maps, analytic probability
bounds, and asymptotic conclusions are written arguments.
