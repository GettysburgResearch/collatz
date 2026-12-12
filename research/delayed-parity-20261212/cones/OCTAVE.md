# One octave and a finite test with a strict majority at every prefix

**PROPOSED, source-qualified written theorem.** We obtain a local version
of [the integrated harmonic law](FINITE_CLOCK.md). It gives a sharp
ordinary count on **each** large octave, with no summation over source
heights. The limiting coefficient that would establish Collatz remains
**OPEN**.

Use \(T(2x)=x,\ T(2x+1)=3x+2\) on positive integers,
\(Q_j(x)=\#\{0\le i<j:T^i x\ {\rm odd}\}\), \(R_j=2Q_j-j\), and
\[
      \nu=\tfrac12\log(4/3),\qquad n=\log X/\nu .
\]
Write E for the set of starts never reaching 1 and \(d_E,d_1\) for
the ordinary natural densities of E and its complement. Requirement
of a strict majority at every prefix refers to the **departure bits**
and makes no assertion about the parity at the terminal date.

## 1. The finite test

Set \(X=2^m\) and let
\[
 {\cal D}_m=\{2^m\le x<2^{m+1}:
                     R_j(x)>0\ (1\le j\le 10m),\
                     R_{10m}(x)\ge m\}.
\]
Then
\[
       \boxed{\displaystyle
       \frac{\sqrt m}{2^m}|{\cal D}_m|
          \longrightarrow \sqrt{\frac{\nu}{2\pi\log 2}}\,d_E .}     \tag{1}
\]
The coefficient multiplying \(d_E\) is about 0.181735.
Even a subsequence with \(o(2^m/\sqrt m)\) such starts would
therefore imply universal convergence. The output threshold by itself
is a different test. The all-prefix requirement leaves only a
fraction \(O(1/\sqrt m)\) of the octave even before the final
condition is checked.

The proof uses the following proposed inputs with their dependencies.

* [PR 231, RC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
  gives the coarse strict-record counts, signed arrays, duration
  bound and positive cone densities. In particular each nonempty
  component has positive density. For a failure take a unit on its
  forward orbit and use the positive cone at that unit.
* [PR 225, LP (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
  compares a prescribed odd progression to its ambient interval on the
  actual endpoint and grade pair.
* Locally only [SMALL_DRIFT §§1–2](SMALL_DRIFT.md) for the chain and
  its moments, [FINITE_CLOCK §§1 and 3](FINITE_CLOCK.md) for the
  coarse partition and functional limit, and the elementary gap
  choices of [PARITY_GAP §§1–3](PARITY_GAP.md) are needed. In
  particular the small-drift expansion of a cone and the Brownian
  minimum formula do not enter this proof.

## 2. Statement with a moving barrier

Let \(\mathbb P_X\) be uniform on the integers in \([X,2X)\).
It may instead be uniform on **any one residue class** modulo any
odd \(q=X^{o(1)}\) on this interval. Take horizon \(h_n\) with
\(h_n/n\to c>1\) finite and nonnegative slopes \(\alpha_n\)
with \(\sqrt n\,\alpha_n\to\theta\in[0,\infty)\). Let
\[
 B_n=\{x:R_j(x)\ge\alpha_n j\quad\text{for }1\le j\le h_n\}.
\]
Allow either the displayed inequality or its strict version at
positive slopes. At zero slope use **only strict** \(R_j>0\).
Define, for \(w\ge\theta\),
\[
 F_\theta(w)=\int_w^\infty(u-\theta)\varphi(u)\,du
             =\varphi(w)-\theta\overline\Phi(w),
\quad
 \varphi(u)=(2\pi)^{-1/2}e^{-u^2/2},\quad
 \overline\Phi(w)=\int_w^\infty\varphi(u)\,du .
\]
Then
\[
 \begin{aligned}
   \sqrt n\,\mathbb P_X(B_n\cap E)&\to d_E F_\theta(\theta),\\
   \sqrt n\,\mathbb P_X(B_n\cap E^c)&\to d_1 F_\theta(c\theta).
 \end{aligned}                                                       \tag{2}
\]
For any fixed \(0<\delta<(9/35)(c-1)\), on \(B_n\) the test
\(R_{h_n}\ge\delta n\) differs from membership in E with probability
\(o(n^{-1/2})\). For strictly positive \(\alpha_n\) the first line
holds also for the **infinite** ballot test with no membership
condition at all. Indeed standard starts cannot satisfy that test.
At slope zero a convergent trajectory can have a permanent strict
majority because \(R_j\) stays within a bounded range after arrival
at 4. The strict-majority test alone in that case does not isolate
failures.

For (1) take \(h_n=10m,\ \alpha_n=0\) and
\(\delta=\nu/\log2\). We have
\((9/35)(10-\log 2/\nu)>1\), directly from
\(\log2/\nu<5\) or \(4^5>4\cdot3^5\). This checks the required
strict margin.

## 3. Brownian paths through the terminal coarse record

We first prove a **non-rare**, unconditioned limit on full octaves.
For \(x\ge3\), stop at the first visit to 4 if finite, otherwise
use all dates. Let s be the first maximum date of
\[
             D_j=22j-35Q_j=(9j-35R_j)/2
\]
on this range, and \(z=T^s x\). Recall the coarse terminal set C
of FINITE_CLOCK §1. Then \(z\in C,\ x\in A_z\) and conversely.
For a uniform x on \([X,2X)\),
\[
  \left(z,\ \frac{s}{n},\
            \left(\frac{R_{\min(j,s)}}{\sqrt n}\right)_{j/n\ge0}\right)
        \Longrightarrow (Z,1,(G_{u\wedge1})_{u\ge0}),              \tag{3}
\]
where linear interpolation is used, G is standard Brownian motion,
and the independent discrete Z has
\(\Pr(Z=z)=\mathbf1_{z\in C}\lambda_z/(\nu z)\).
It suffices to use compact time intervals. Only the paths through s
are in (3).

Here is the transfer from the backward chain to the ordinary
sampling law. Restrict to any fixed unit \(z\in C\). The RC count gives
the displayed limiting weight at z and the weights sum to one by
the coarse partition. Put \(0<\epsilon<1/4\), eventually arbitrarily
small. In the chain from z run to the first k with
\(L_k\ge(1-\epsilon)n\). With probability tending to one,
\[
 L_k=(1-\epsilon)n+o(n),\quad W_k=o(n),\quad
              \log Y_k=(1-\epsilon)\log X+o(n).
\]
Indeed \(k\le n+1\), so the overshoot is controlled by the maximum
duration, the W estimate follows from the martingale bounds, and
the last identity follows from the strict-record affine bound
\(\log Y_k=\log z+\nu L_k+(\log3)W_k/2+O(1)\).
For precision the first two little-o bounds can use \(n^{2/3}\).

Each such stopped chain prefix ending at y gives the entire cone
\(A_y\) as the possible ordinary x. Forward determinism and the
first-crossing rule on L make these cones disjoint. The uniform
count of that cone in the octave, divided by the count of \(A_z\),
is
\[
          (1+o(1))\,\frac{z\lambda_y}{y\lambda_z},
\]
uniformly on these prefixes since \(X/y\to\infty\) uniformly
there and the unit masses have a common positive lower bound.
This is exactly the backward prefix probability up to relative
\(o(1)\). The good prefixes already exhaust probability \(1-o(1)\).
No uniform estimate on the count of all the other prefixes is
required. Along these prefixes, in reversed elapsed time the
partial sums \(W_i/\sqrt n\) converge to Brownian motion up to
\(1-\epsilon\) by FINITE_CLOCK §3 with scale \(1/\sqrt n\).
Between record edges the missing raw path differs from the linear
interpolant by at most twice the maximum duration, which is
\(o_{\mathbb P}(\sqrt n)\).

For the remaining initial segment from x to y the elapsed length
\(s-L_k\) is at most \(C\epsilon n\) for large n, with an absolute
C. Indeed it too is a strict D record, so
\(x\ge c_0 y e^{\gamma(s-L_k)}\) with
\(\gamma=\log2-(22/35)\log3>0\) by RC §1. For sufficiently
small \(\epsilon\) the first \(\lceil C\epsilon n\rceil\) raw
parities on the original octave are within exponentially small
variation of fair bits. The probability that their maximum absolute
sum exceeds \(\eta\sqrt n\) is \(O(\epsilon/\eta^2)+o(1)\)
by the walk maximal inequality. At fixed z the
conditional probability is at most the unconditional bound divided
by the probability of that label, which remains bounded away from zero.
Thus the missing segment has vanishing scaled duration and
oscillation as \(\epsilon\downarrow0\).

In the forward order the covered part of R is the negative
time reversal of the covered W increments, which has the
Brownian law in the limit. More explicitly, start the reversed
interpolated covered path at zero, keep it constant after its
duration, and compare it to the actual scaled path. Their time
shift is at most \(C\epsilon\), their vertical offset is bounded
by the initial maximum just estimated, and the moduli of continuity
of the covered paths are tight by their compact functional limit.
Letting n grow and then \(\epsilon\) decrease proves (3)
conditionally at each z, hence jointly by finite truncation.
No conditioning independence of the uncovered bits is needed.

## 4. Comparison with a fair walk on the rare scale

A simple random walk S starting at zero will serve as a reference.
Put \(N=\lfloor n\rfloor\). For \(w\ge\theta\), let \(P_n(w)\)
be its probability of passing the same barrier through N, with
the same strictness convention, and ending at \(S_N\ge w\sqrt n\).
We will show
\[
 \begin{aligned}
       \mathbb P_X(B_n\cap E)&=d_E P_n(\theta)+o(n^{-1/2}),\\
       \mathbb P_X(B_n\cap E^c)&=d_1 P_n(c\theta)+o(n^{-1/2}).
 \end{aligned}                                                       \tag{4}
\]
The comparison does not replace the actual trajectory after its
terminal coarse record by fair bits.

**Selection.** Choose a small absolute \(\kappa>0\) such that
\(\kappa<1/4,\ 2\kappa\log2<\nu\). Up to \(\lfloor\kappa n\rfloor\)
real parities are fair with exponentially small error, also under
the prescribed odd progression by the parity dictionary.
Choose a fixed large integer K as in the next paragraph. Choose
\(A\ge2\), a sufficiently small fixed \(\epsilon>0\), and a
positive integer J. Use doubling dates \(r_i=2^i\lfloor
\epsilon 2^{-J} n\rfloor\), \(0\le i\le J\). Select the first
one with \(R_{r_i}\ge A\sqrt{r_i}\). Use the same rule for S.
Require the true barrier through the selected date r, impose
no test inside the gap of length \(m'=Kr\), and resume the test
at the end of the gap. Give zero weight to missing selections.
Take \((K+1)\epsilon<\kappa/2\) and
\((\theta+1)(K+1)\sqrt\epsilon<A/2\).

By the stopped-weight argument of PARITY_GAP §§1–2, each such
modification changes probabilities by at most
\[
    n^{-1/2}\big[C_\kappa(1-c_A)^J+
                    C_{\kappa,K}e^{-c_K A^2}\big]+o(n^{-1/2}).     \tag{5}
\]
Indeed one needs only survival through \(\lfloor\kappa n\rfloor\)
in that proof, and the chosen margin guarantees
\(\alpha_n(r+m')<A\sqrt r/2\) for large n. Both populations have
the same bound, regardless of the later endpoint or component
test. The total probability of the accepted selection prefixes
is \(O_{\epsilon,J}(n^{-1/2})\) by the zero-barrier reflection
bound through the earliest selection date.

**Restart.** For any accepted prefix of length r and grade j,
write \(b=2j-r\). The true state at r under the source progression
lies in a specified class of step \(3^j q\) in an interval with
left endpoint \(Y+O(3^j)\) and length \(Y+O(3^j)\), where
\[
                  Y=3^j2^{-r}X,\qquad
                  \log Y/\nu=n-r+\frac{\log3}{2\nu}b.
\]
For this description use the entire class of step \(2^r\) on the
octave first, then restrict its index modulo q. The affine
intercept at r is at most \(3^j\). To apply LP, partition the
interval into blocks of length \(2^{4m'}\) as in PARITY_GAP §3.
Fix K large enough that \(3^j q\le(2^{4m'})^{\min(c_2,1/2)}\)
for all large n, with the LP exponent for power 2.
This works since \(r\gg_{\epsilon,J}n\) and \(\log q=o(n)\).
Further reduce \(\epsilon\) so that
\(4K\epsilon\log2<\nu-\epsilon\log2\), making the final incomplete
block negligible exponentially. LP therefore replaces the entire
**post-gap** test by its version from an unrestricted uniform
integer u in \([Y,2Y)\), with error \(o(1)\) conditionally, uniformly.
The pair \(T^{m'}u,Q_{m'}(u)\) gives the gap endpoint, total grade,
all later tests and component membership. The arithmetic
\(O(3^j)\) endpoint adjustments cost \(o(1)\) since \(2^r/X\to0\).

**Limit of the conditional test.** First take \(b\le H\sqrt n\)
for fixed H and pass to any subsequence with
\(r/n\to a>0,\ b/\sqrt n\to v\). Then \(\log Y/(\nu n)\to1-a\).
By (3), through its own first maximal D record the unrestricted
restart contributes a Brownian increment path on \([a,1]\)
in the original time scale starting at v. It is tested only
from time \((K+1)a<1\) onward. The terminal coarse label is
independent of this limit. Thus through the record the limiting test
is
\[
                  v+G_{u-a}\ge\theta u
                       \quad((K+1)a\le u\le1).                    \tag{6}
\]
The random end time tends to 1. The minimum relative to this line
has no atom at zero because of the independent Gaussian position
at the end of the gap. Consequently the strictness convention and
the rounded endpoints make no difference here.

After that record and up to the first visit to 4, or forever on
failure, each additional length l contributes at least \(9l/35\)
to R by the definition of the coarse terminal label. The moving
barrier therefore cannot be newly violated there. On failure
the original horizon \(h_n\) includes this record with probability
tending to one, and the last R value is at least
\(((9/35)(c-1)+o_{\mathbb P}(1))n\) on that component, in the sense
of a lower bound. On each fixed convergent label the remaining
duration to 4 is fixed, and the R values from there vary by a
bounded amount. The scaled final R value is thus the endpoint of
(6) up to \(o_{\mathbb P}(1)\). The additional survival condition
for the convergent label is exactly the limiting test
\(v+G_{1-a}\ge c\theta\) up to a null boundary. Indeed R throughout
this post-record range differs from the record value by \(O_z(1)\)
for fixed convergent z. The remaining labels can be discarded
by tightness of the discrete label in (3).

For the fair continuation after the same prefix, ordinary walk
convergence gives exactly (6) and the corresponding endpoint
condition in \(P_n(w)\). The comparison for each prefix therefore
holds up to \(o(1)\) times its probability, uniformly for bounded H
by the sequential compactness just used. The conditional probability
of a wrong finite terminal classification also tends to zero.
For the infinite positive-slope test take only the failure part of
(6), since every standard trajectory eventually violates the
barrier.

Finally the discarded prefixes \(b>H\sqrt n\) have total probability
\(O_{\epsilon,J}(n^{-1/2}e^{-cH^2})\) by the reflection estimate
through each selection date. Let n grow, then H grow for fixed
parameters. The bounded-prefix errors vanish on the \(n^{-1/2}\)
scale. In (5) take A arbitrarily large, choose \(\epsilon\)
sufficiently small for that A and then take J arbitrarily large.
This proves (4) and the asserted classification error.

## 5. The fair reference constant

For completeness
\[
                    \sqrt n\,P_n(w)\longrightarrow F_\theta(w).   \tag{7}
\]
Here we avoid a continuity assertion at the initial point of a
Brownian path conditioned to stay positive. First impose only
strict positivity up to \(r=\lfloor\eta n\rfloor\) with
\(0<\eta<1/4\). Use the given barrier on the remaining interval.
The error compared with \(P_n(w)\) is
\(O_\theta(\sqrt\eta/\sqrt n)\) uniformly for large n.
Indeed group the first earlier violation while strictly positive
into dyadic intervals \([l,2l)\) through r. The chance of surviving
to l is \(O(l^{-1/2})\). At such a violation the height h is a
positive integer at most \(2(\theta+1)l/\sqrt n\), and conditional
strict survival to N has probability \(O(h/\sqrt n)\) by reflection.
Use the strong Markov property at the violation and sum the resulting
\(O_\theta(\sqrt l/n)\) over the dyadic intervals.

By the strict ballot formula, the probability of strict survival
through r and endpoint \(b>0\) is \(b p_r(b)/r\), with \(p_r\)
the fair time-r mass. This also follows by reflecting after the
first positive step. After multiplication by \(\sqrt n\), the
limiting prefix measure in \(\xi=b/\sqrt r\) is
\(\eta^{-1/2}\xi\varphi(\xi)\,d\xi\) on \(\xi>0\), by the central
limit theorem with a uniformly bounded second moment.
From this position the walk converges to Brownian motion with
starting height \(\xi\sqrt\eta\) at time \(\eta\). Conditional
survival through 1 with endpoint \(u\ge w\) has limiting density,
writing \(l=1-\eta,\ z=\xi\sqrt\eta-\theta\eta,\ y=u-\theta\),
\[
 \mathbf1_{z>0}\,e^{-\theta(y-z)-\theta^2l/2}
                [p_l^{\rm G}(y-z)-p_l^{\rm G}(y+z)]\,du,          \tag{8}
\]
where \(p_l^{\rm G}\) is the centered normal density of variance l.
This is reflection at zero after the Gaussian change of drift.
Convergence holds along every sequence tending to a positive
\(\xi\) with \(z\ne0\), by the continuous path limit and the
zero probability of a boundary touch without a crossing. The
exceptional value has zero limiting prefix mass.

As \(\eta\downarrow0\), the density in (8) divided by \(\sqrt\eta\)
tends to \(2\xi (u-\theta)\varphi(u)\).
For a fixed \(\xi\) the Gaussian derivatives give integrable
domination on \(u\ge w\). For integration over \(\xi\), the total
surviving mass in (8) is bounded by \(C z_+\) by dropping the
negative drift and using reflection. This dominates after division
by \(\sqrt\eta\) by \(C\xi\). Hence multiplication by the prefix
measure gives the factor \(2\int_0^\infty \xi^2\varphi(\xi)d\xi=1\).
Sending \(\eta\) to zero proves (7), and completes (1)–(2).

## 6. Checks and limitations

The formula recovers (1) of FINITE_CLOCK by integrating octaves
at slope \(\alpha_n=\phi\). On the scale
\(\theta=\phi\sqrt{\log X/\nu}\), the normalized contribution is
\(4 F_\theta(c\theta)d\theta\) on the standard component, times
its density, since \(2\phi\,dn/\sqrt n=4\,d\theta\). Indeed
\[
              4\int_0^\infty F_\theta(c\theta)\,d\theta
                       =2/c-1/c^2.
\]
The Gaussian tail from
the initial ballot bound justifies cutting off large \(\theta\).
A precise way to pass to harmonic weights is to use the same proof
on each fixed relative subinterval \([aX,bX)\) with
\(1\le a<b\le2\). The RC count follows there by differencing and
the progression and parity arguments retain the same margins.
Approximate the factor \(X/x\) by finite step functions, controlling
the error by the initial ballot estimate.

The constants in this note are obtained by distinguishing what
happens after the coarse record. Standard paths have a bounded
remaining odd excess for each fixed terminal label. A failing
path keeps gaining odd excess at a definite rate. Giving a new
upper bound that removes the second population is the open part.
