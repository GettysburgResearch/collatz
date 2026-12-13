# A single random series in two absolute values

**PROPOSED written results.** We study a binary random series
simultaneously on the real line and over the 3-adic integers.
The test in (1) below reads **one** ternary address. Its
other observation is a short real interval. The missing step
is a lower bound for the mass of this interval.

**Prior work.** The finite annulus test at one in (1) was
already obtained in [PR 229, ANNULUS](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md),
including a finer nonconstant real profile.
Here we give another proof using summed variation
with the real mark, extend the formula to other periodic
addresses and study the Mellin transform. Compare also
[DIAGONAL](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md)
and [SIDES](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SIDES.md)
for the stationary series at very small scales and tests
that sum over odd addresses.

Let the independent positive integer gaps $G_i$ have
$\Pr(G_i=g)=2^{-g}$. Use the same gaps to define
$$
   S_j=\sum_{i\le j}G_i,\qquad R_k=\sum_{j=1}^k3^{j-1}2^{-S_j},
   \qquad R=\lim_{\mathbb R}R_k,\qquad Z=\lim_{\mathbb Z_3}R_k.
$$
The series converges over the reals by $S_j/j\to2$, and over
the 3-adic integers by divisibility. Its first k trits there
are exactly those of the dyadic rational $R_k$, by inverting
two. Expectations use the original probability on the gaps,
without any conditioning normalization.

## 1. A criterion on one annulus

Use $T(2x)=x,\ T(2x+1)=3x+2$, $d_1$ the logarithmic density
of starts reaching one, $v=3/4$ and $\nu=\frac12\log(4/3)$.
For **any** sequence of integers $j=j(k)$ with
$j\to\infty,\ k-j\to\infty$ put
$$
 \boxed{\displaystyle
    3^k\,\mathbb E\left[
      \frac{\mathbf1_{\{v^{j+1}<1-R_k\le v^j\}}}{1-R_k}
            \mathbf1_{\{Z\equiv1\bmod 3^k\}}
                        \right]\longrightarrow \nu d_1 .}         \tag{1}
$$
An expression with an indicator is taken to be zero off
its indicated set. The claim allows multiplying both radii
by an arbitrary common factor in $[v,1]$. One can take
$j=\lfloor k/2\rfloor$. The sum can be made finite by keeping
only $S_k\le 20k$. Indeed the exponential moment
$\mathbb E(3/2)^{G_i}=3$ makes the omitted expectation
after scaling at most
$3^{2k}v^{-k-2}(3/2)^{-20k}=o(1)$.

It would suffice for convergence to prove the left side
is at least $\nu-o(1)$ on **any subsequence**. The matching
upper bound follows from (1). Positivity of the density
of failures in the event of a single counterexample follows
from [TAO (2)](../harmonic/TAO.md), applied after an odd step
of that trajectory. The input for (1) is
[the marked first-visit theorem](FIRST.md) using
[Tao's Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The open lower bound might equivalently be attacked by
the transform in §4.

## 2. Positive addresses and the limiting measure

Fix an odd integer $y\ge1$. Use natural logs and define
$$
   \mu_{k,y}(A)=3^k\Pr(Z\equiv y\bmod3^k,\ (y-R_k)/y\in A).
$$
Its unmarked mass is the trit row $W_k(y)$ of
[VARIATION](../harmonic/VARIATION.md). If y is periodic
under T write L for the period, p for the odd count in it
and $v=3^p2^{-L}<1$. For a measure $\lambda$ let $D_a\lambda$
denote its pushforward under $t\mapsto at$, and let
$t\,C$ denote the measure with density t against C. Then
$$
 \begin{split}
     \mu_{k,y}&=y\sum_{0\le i\le k/p}
                v^i D_{v^i}\big(t\,C_{k-ip,y}\big),\\
     \mu_y&=y\sum_{i\ge0}v^i D_{v^i}\big(t\,C_y\big).             \tag{2}
 \end{split}
$$
For nonperiodic y retain just the $i=0$ terms. Here $C_{k,y}$
and $C_y$ are the first-visit measures of [FIRST](FIRST.md).
The first line is exact. The second is the interval-norm
limit. The measure $\mu_y$ is atomless, supported on $[0,1]$,
and the same limit holds with **R itself** in place of $R_k$
in the definition of $\mu_{k,y}$. In particular (2) gives
a pointwise version of a conditional real law at an individual
positive ternary address, with the address density left in
the measure. The statement about full R here concerns convergence
in interval norm, without division by a shrinking radius.

For the proof note that $u\mapsto(3u+1)/2^g$ is an odd
departure followed by $g-1$ halvings on its ordinary branch.
On the address event the k gaps read back from y specify
a unique positive odd precursor
$$
                 x=(y-R_k)2^{S_k}/3^k .
$$
Indeed $2^{G_1}y\equiv1\bmod3$, so its predecessor
$(2^{G_1}y-1)/3$ is positive and odd, and the remaining
congruence has one fewer trit at that predecessor. The
intermediate steps are actual integers, and the gaps give
the successive odd dates exactly. Conversely every odd x
arriving at y after k such gaps specifies one term. Its
weight $3^k2^{-S_k}$ is $(y-R_k)/x$. Splitting off all
laps at y gives the first identity in (2). In particular
$R_k<y$ on the address event. By FIRST (1), the measures
$C_{k,y}$ are uniformly bounded, and converge uniformly
on intervals for fixed y. Multiplication by t on $[0,1]$
preserves convergence by partial summation. Sum the
geometric tail to obtain (2) and atomlessness.

For R the extra term in the series is $3^k2^{-S_k}R'$
with $R'$ independent of the first k gaps and distributed
as R. For fixed y the maximum of $3^k2^{-S_k}$ on its
address event tends to zero. For $x>M$ the weight is
$\le y/M$, and for the finitely many other x there is
either no arrival for large k or the weight tends to zero
by repeated laps. Thus the extra term tends to zero in
measure even after weighting by $3^k$ on the address
event, since the total mass there stays bounded. The
limit has no atoms, which implies uniform convergence
on intervals by a finite partition.

## 3. Exact repetition at a periodic address

For any periodic odd y and $0<r<c_0$ with the absolute
constant of FIRST,
$$
                 \int_{(vr,r]} \frac{d\mu_y(t)}{yt}=\nu d_y .     \tag{3}
$$
In fact for each $u\in[c_0,1]$ exactly one $i\ge0$ satisfies
$vr<v^i u\le r$. In (2) the factor $v^i u$ cancels and
the sum is the full mass $C_y(\mathbb R)$, equal to $\nu d_y$
by FIRST (2). Here $d_y$ is the logarithmic density reaching y.
For a nonperiodic address the measure is zero below $c_0$.

For the first line of (2) take $r=v^j b$, $v\le b\le1$.
If $j\to\infty$ and $k-pj\to\infty$, the integral in (3)
still tends to $\nu d_y$ with $\mu_{k,y}$ replacing $\mu_y$.
Only boundedly many indices $i=j+O_y(1)$ can contribute,
and every $k-ip$ in this range tends to infinity.
Use interval-norm convergence of $C_{k-ip,y}$ before
applying the same partition. This proves (1) since $y=1$
has $p=1,\ v=3/4$. No rate of convergence in FIRST was
needed even at this exponentially small real resolution.

## 4. A transform with a pole at each periodic point

For $\operatorname{Re}s<1$ form
$$
  H_y(s)=\frac1y\int t^{-s}\,d\mu_y(t),\qquad
  L_y(s)=\int t^{1-s}\,dC_y(t).
$$
The latter is entire since the support stays in $[c_0,1]$.
For nonperiodic y these transforms coincide. For periodic y,
summing (2) gives a meromorphic continuation
$$
     H_y(s)=\frac{L_y(s)}{1-v^{1-s}},\qquad
       \lim_{s\to1}(1-s)H_y(s)
                   =\frac{\nu d_y}{\log(1/v)}.                   \tag{4}
$$
This limit is strictly positive by [TAO (2)](../harmonic/TAO.md)
for $y\ge3$ on a cycle, since such a y must be coprime to
three. At $y=1$ use the target 4 instead and the limit is
$d_1/2$. Consequently a lower bound of $1/2$ on the
limsup in (4) at one, even along the real axis, would settle
convergence. The denominator has no zeros off
$1+2\pi i\mathbb Z/\log(1/v)$. Its nonreal zeros need not
all be poles by this argument.

One additional input gives infinitely many genuine poles
at every periodic odd y. Use the nullity of the closed set of
logarithmic corrections in
[PR 234, CONTENT (1)](https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/CONTENT.md)
with the dependencies specified there. This set differs
from the closure of the values of $\log_2 V$ at first hits
only by translation, with V as in FIRST. It thus supports
the corresponding translate of $(\log_2)_* C_y$. In particular
the pushforward of $C_y$ by
$t\mapsto\log t/\log(1/v)\bmod 1$ is a nonzero singular
measure. If only finitely many poles remained in (4), the
Fourier coefficients of this last measure would vanish
outside a finite set. Uniqueness of Fourier coefficients
would then make it a measure with trigonometric polynomial
density, a contradiction.

The finite-k transform has another expression right at
$s=1$. Formula (2) and convergence in FIRST give
$$
  \lim_{k\to\infty}\frac1{ky}
               \int t^{-1}\,d\mu_{k,y}(t)
       =
        \begin{cases}\nu d_y/p& y\text{ periodic},\\
                       0& y\text{ nonperiodic} .
        \end{cases}                                               \tag{5}
$$
This is just Cesàro convergence on each residue class
of k modulo p. The singular test in (5) uses $R_k$.
It does not follow from weak convergence against continuous
functions of R.

[The full series](BOUNDED.md) gives (1) even with R in place of
$R_k$, using the bounded real density of PR 229. The argument
includes a quantitative bound for real averages on each side
of an integer. [A weaker input](REAL.md) gives agreement
outside a set of trit depths of upper density zero for
$j=\lfloor\sqrt k\rfloor$, among other ranges.

[The finite checks](check_trace.py) compare the gap recursion
with the first hits, including lap summation and the boundary
conventions in (3). They do not address the open lower bound.

[Real Fourier decay](FOURIER.md) gives a square-integrable
density and all finite density moments for R, via geometric
renewal and orthogonality within each grade.

[Mixed Fourier decay](JOINT.md) bounds every primitive ternary
coefficient at conductor $3^k$ by $O(1/k)$ in the presence of
an arbitrary real frequency on R. Outside the central range of
the two frequencies it also gives arbitrary polynomial savings.
The bound does not by itself control the full sum at a fixed
address.

[Two sides of one Fourier series](SIGNED.md) proposes a proof that
this order is sharp. Contrasting odd and even representatives turns
the Fourier question into a sum of terminal parity biases. One side
of a narrow test detects positive Collatz. The other side has
strictly positive normalized growth using negative inputs.

[Tripling separation](SEPARATION.md) shows that two masked
terminal parity Fourier coefficients related by $3^D$, for
D on any fixed positive proportional scale in the word length,
cannot both have polynomial size. It uses the classical
Subspace Theorem and a fair-bit run estimate.

[The profile energy](PROFILE_ENERGY.md) combines tripling
separation with a two-orbit comparison to propose the
asymptotic $\sqrt{N/\pi}$ for the sum of squared absolute
[Paper 95](https://rstation.ai/problems/collatz/papers/95)
constants on positive indices prime to six through $2^N$.
This sharpens the upper bound of PR 229.

[Sharp logarithmic decay](PRIMITIVE.md) bounds each constant
at a positive primitive index h by $O(1/\log h)$ for $h>1$
and gives a product formula along sequences attaining this
order. The contributing scale is localized to bounded width.

[All large profiles](INVERSE.md) gives a converse. For every
fixed positive threshold, all primitive h with $(\log_2 h)|G_h|$
above it have a two-term form with bounded coefficients.
It also gives exact extremal constants for the mixed estimates,
in terms of the maximum single profile.

[Terminal parity](TERMINAL.md) uses the same separation to
give a uniform converse to the fixed-frequency profile law
of Wren and Weaver. Every coefficient of size at least
$\epsilon/\sqrt n$ is at a frequency $c3^k$ with bounded
signed c and $k=n/2+O_\epsilon(\sqrt n)$, modulo $2^{n+1}$.
The upper bound works even with absolute values at each grade.

[Energy of large coefficients](MASS.md) estimates their
combined squared mass even when the threshold is as small
as an arbitrary fixed inverse power of the number of steps.
The key is a consistent squared-mass distribution in
a frequency coordinate adapted to each grade.

[Moments](MOMENTS.md) then gives asymptotic formulas for
all real Fourier moments above two, the exact limiting
count above each positive scaled threshold and the
$U^2$ norm of the terminal parity sign.

[Random shifts](SHIFTS.md) applies the fourth moment and
the arithmetic of the large frequencies to agreement of
the terminal parity at two inputs. This gives a Gaussian
law under a random translation and a fluctuation formula
for expected Hamming distance.

[Averaging width](WIDTH.md) gives a Brownian limit for
the agreement function as a translation interval crosses
the critical width.

[Conditional laws](CONDITIONAL.md) allow all except a
slowly growing number of top bits of the translation to
be fixed at a typical value. For a random interval of
translations at critical width they identify the centered
distribution inside the interval.

The [finite controls](check_profiles.py) work in the exact
dyadic cyclotomic rings through n = 7. They check 3,586
masked coefficients, 11,260 splits at full precision,
1,757 splits of a higher-digit phase, 3,550 squared-mass
projections, 510 translation identities and 14 orders of three.

**Correction to the early draft through 4ff900eb.**
[TERMINAL (5)](TERMINAL.md) requires the full denominator
on the prefix. The two-step control already detects the
shorter denominator. The proof uses only the binomial bound
on this prefix. In (9) the higher-digit phase really has
the shorter denominator, giving the separate signed check.

[Fourier entropy](ENTROPY.md) gives matching square-root
bounds for the entropy of the squared transform, uniformly
over arbitrary phases on the grades. A code using intervals
of dates captures all but a fixed small mass on a common
list of $2^{O(\sqrt n)}$ frequencies.

**[Arbitrary intervals](INTERVAL.md)** extends Fourier
compression to every translated interval of $2^L$ consecutive
starts, even at the critical date and later. One common
list of $2^{O_\epsilon(L^{1/2+\epsilon})}$ frequencies gives
any fixed positive accuracy in mean square. This still
allows a bias at frequency zero.

[Recovering the leading bits](RECOVERY.md) determines the
optimal probability of decoding a prefix of the starting
address from the terminal integer and grade. The information
in the terminal integer alone has the same limiting law
after normalization.

[With the state alone](STATE.md), the best probability of
recovering the prefix loses a factor $2/3$ on the first
interval and no factor on the next octave. The formula
also allows a short list of guesses and a count residue.

[Tensor cost for input bits](INPUT_BITS.md) gives the exact
leading log rank of the input-to-output matrix at each
fixed error in the critical window. It also uses the
arithmetic tensor preprint conditionally to treat variable
placements and a simultaneous divisible error.

[Width.lean](Width.lean) checks the affine width identity,
a finite prefix-decoding implication, and the diameter
bound at the first width crossing. The [exact controls](check_width.py)
check 10,194 one-step density identities, 29,328 padded
branch weights, 104,832 phase conditions, 95,244 width
identities, 724 sufficient prefix tests, 2,265 crossing
diameters and 83,328 list boundaries. These are finite
checks of the written arguments.

[Two scales of terminal entropy](LATE.md) gives a proposed
second term for uniform starts from 1 through X. At the
critical date the coefficient of $\log_2\log_2 X$ is
$(1+d_\infty)/4$, where $d_\infty$ is the density of
escaping starts. [First simultaneous meeting](MEET.md)
gives the distribution for independent starts, including
the probability of never agreeing. The time laws allow
arbitrary deterministic offsets on the individual clocks.

[Stopping the transport](EXITS.md) gives an $O_C(\sqrt L)$
expected bit cost for the last frequency when
$n\ge L/\mu-C\sqrt L$ or the test uses a terminal sign.
It allows a different last date on each path.

[Polynomial phases](WEYL.md) gives a quantitative extension
of PR 232's cancellation theorem for component labels. It
allows any bounded label unchanged on each step above a
moving threshold Y, with a negative power of $\log(X/Y)$
as the error on the first X starts.

[First passage on two clocks](CLOCK.md) gives a local law
in sum norm at a moving floor. [Finite quotients](QUOTIENT.md)
classifies all joint modular observations of time and
odd count that become uniform, even with the arrival state
and a polynomial phase retained. Time alone can fail
uniformity at a modulus of order the fourth root of
the log ratio between the input scale and the floor.

[First visit to one](TARGET.md) extends that same equivalence
to every fixed target prime to three, conditional on hitting
it. The argument uses singularity of the correction measure
via Weaver's interval inclusion, combined with a comparison
for Lipschitz tests at growing precision.
