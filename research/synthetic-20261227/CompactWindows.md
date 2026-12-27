# A short correction interval detects a missing Collatz basin

**PROPOSED.** This uses the positive scalar trace of
[PR 237, TRACE][TRACE] and its earlier analytic dependencies.
Those notes are unrefereed
proposed arguments. The arithmetic conclusions below are conditional
on the inputs listed in §1.
Sections 2–3 give an independent compact interpolation lemma,
inspired by [Artin holomorphy and positive interpolation, §6][ARTIN].
The numerical interval here uses the integer certificate in
[PR 237, BUDGET][BUDGET]. It does not use an external delay
record, an inverse-ray decoder or the BSD assertions.

## 1. Finite sums and statements

Write $T(2x)=x$, $T(2x+1)=3x+2$ and let $S$ take each positive
odd integer to the next odd state. Put

$$
 a_y=\log(1+1/(3y)),\quad a=a_1=\log(4/3),\quad
 \nu=a/2,\qquad t_k(x)=\sum_{i<k}a_{S^i x}.
$$

For $0\le b_y\le C a_y$ use the finite sum

$$
 W_k(b,t)=\frac1a\sum_{\substack{1\le x\le2^{20k},\ x\ {\rm odd}\\
                         t<t_k(x)\le t+a}}
                   \frac{b_{S^kx}}x ,
 \qquad W(b,t)=\lim_{k\to\infty} W_k(b,t).                   \tag{1}
$$

The limit at each fixed $t$ is an input from TRACE. Its §2
also computes these sums, up to exponentially small error,
using one coupled real and ternary grid of independent gaps.

Here are three results, with different inputs.

* **Unchanged log weights.** For $b_y=a_y$, it suffices for
  convergence that $W(b,t)\ge\nu$ at every rational $t$
  in the single interval $[1/2,1/2+0.272]$. Under convergence
  there is equality throughout. More generally any closed
  interval of length $0.272$ above $0.498$ works. For the
  necessity of a dip from extra cycles, §3 uses only the
  records in [PR 237, TAO §4][TAO]. No individual
  pole or nonzero Fourier coefficient has to be known.
* **One fixed test.** For $b_y=a/y$ and every single fixed
  $t>0.498$, a direct estimate works. Writing
  $d_1$ for the logarithmic density of the basin of 1,
  $$
       \nu d_1 \le W(b,t)\le
         \nu\big(d_1+0.88(1-d_1)\big).                       \tag{2}
  $$
  In particular $W(b,1/2)\ge\nu$ alone would prove Collatz.
* **Starting at zero.** Put $Y=2^{26}$. Modify the last
  weights to $b_y=a$ when $y<Y$, keeping $a/y$ otherwise.
  Then $W(b,t)\ge\nu$ at every $t\ge0$ under convergence.
  Conversely that lower bound on just $[0,1/2]$ suffices.
  Section 5 gives a positive test confined to $(0,a]$.

None of the needed arithmetic lower bounds is proved here.
The first result turns asymptotic oscillation into a statement
on **every fixed interval of the indicated length**. The second
result replaces integration against a slowly varying kernel
by a single sharp test.

### Input ledger

For a primitive cycle $C$ of $S$ let $d_C$ be the density of
the full basin, $p_C$ its odd period and $N_C$ its shortcut
period. Write

$$
       \sigma_C=\sum_{y\in C}a_y=N_C\log2-p_C\log3.
$$

By TRACE §§3–4 the limiting measure in (1) is a sum over odd
targets. Each nonperiodic target contributes the atomless
first-visit log-correction law $\lambda_y$ with multiplier
$b_y$. Each periodic one contributes that law translated by
$j\sigma_C$, $j\ge0$, with the same multiplier. The first
law at a cycle target has mass $\nu d_C$ and describes
$\nu$ times the unnormalized ordinary logarithmic law of
its first arrival. These results use [PR 237, FIRST][FIRST].
[PR 237, CURRENT §3][CURRENT] gives positive logarithmic
density to a nonempty invariant set. Thus $d_1=1$ would
settle every integer. We use only the nonnegative deficit
$d_\infty=1-\sum_C d_C$. Nonnegativity follows already from
finite partial sums of disjoint basin densities. Identifying
this deficit with the density of escapes is unnecessary.

By BUDGET (1) all first laws have support in $[0,0.498]$.
Its §5 verifies convergence below $Y$ and bounds correction
from below $Y$ until first hitting 1 by
$0.2257+2\cdot1026/(3\cdot2^{20})<0.2264$.
Its high-segment table bounds the log correction on every
simple segment above or at $Y$, and on the union of all extra
cycles, by $0.2711$. In particular

$$
                  B=\sum_{C\ne\{1\}}\sigma_C<0.2711<a .       \tag{3}
$$

At $t>0.498$ in (1), therefore, only periodized cycle laws
contribute, and one can sum over all $j\in\mathbb Z$. The
resulting function of $t$ extends to a continuous uniform
sum of periodic functions on the whole real line. Indeed the
atomless laws give continuity. Each cycle contributes at
most $C\nu d_C(1+\sigma_C/a)$ by counting periods. The
mean contribution of that cycle is
$\nu d_C\sum_{y\in C}b_y/\sigma_C$.

## 2. Compact interpolation for the actual periods

Here is the separate analysis behind the first test. Consider
a finite or countable list of positive periods $s_i$, with
$B=\sum_i s_i$ and $\#\{i:s_i\ge h\}=O(h^{-\alpha})$ for
$0<h\le1$, $0<\alpha<1$. This holds for the extra-cycle list
with $\alpha=0.99$, independently of BUDGET. In fact the
elementary octave bound of TRACE §3 gives
$O(X^{0.99})$ periodic states below $X$ and total log
correction $O(X^{-0.01})$ on periodic states above $X$.
A cycle has minimum below $1/h$, or its entire period
comes from the latter tail at $X=1/h$. Counting cycles of
period at least $h$ gives the claim.

For the following lemma choose $1<\gamma<1/\alpha$. Use
real compactly supported smooth tests $f$ satisfying
$\|f^{(j)}\|_\infty\le C A^j(j!)^\gamma$. These Gevrey
tests include nonnegative bumps in every open interval,
for example products of translates and reflections of
$\exp(-x^{-1/(\gamma-1)})$ on $x>0$, extended by zero.
For the derivative bound, on a complex disk of radius
$c_\gamma x$ the modulus is $\le\exp(-c'_\gamma
x^{-1/(\gamma-1)})$. Cauchy's estimate and optimization
in $x$ give the stated bound, and products preserve it.

**Compact interpolation lemma.** In any open interval $J$
of length $>B$ there is a signed smooth test $P$ of compact
support having the same integral as $f$ and its same Fourier
values at every nonzero $2\pi k/s_i$. Repeated lattice
nodes can be matched with all derivatives up to one less
than the number of occurrences. If the integral is allowed
to change, $P$ can be taken nonnegative. The list need not
obey any pairwise separation condition.

**Proof.** Let $U$ be the convolution of the probability
boxes on $[0,s_i]$. Equivalently it is the law of their
independent sum, supported on all of $[0,B]$. The tail of
this sum has arbitrarily small diameter, and every finite
partial sum has its full interval of support. The empty
convolution is a mass at zero. Write
$\widehat f(z)=\int e^{-zt} f(t)\,dt$ with Fourier values at
$z=i\xi$. Then

$$
      \widehat U(z)=\prod_i \frac{1-e^{-s_i z}}{s_i z}.
$$

The product converges on compact sets. On either line
$\Re z=\pm1$, with $R=2+|z|$, it has no zeros and

$$
                 \log|\widehat U(z)|^{-1}
                   \le O(R^\alpha\log R).                       \tag{4}
$$

Indeed for $s_i R<1/2$ each contribution is bounded above
by $O(Rs_i)$, and the sum of these lengths is
$O(R^{\alpha-1})$ by dyadic subdivision. For the other
$O(R^\alpha)$ factors, the denominator in the reciprocal
has modulus at least $|1-e^{\mp s_i}|\gg_B s_i$.

Integration by parts on these lines gives
$|\widehat f(z)|\le C'\exp(-cR^{1/\gamma})$, using
$j=\lfloor c_1 R^{1/\gamma}\rfloor$ for sufficiently
small $c_1$. Thus the two inverses

$$
 g_\pm(t)=\frac1{2\pi}\int_{\mathbb R}
     e^{(\pm1+i\xi)t}
     \frac{\widehat f(\pm1+i\xi)}{\widehat U(\pm1+i\xi)}
            \,d\xi
$$

exist with all derivatives, satisfy $U*g_\pm=f$ by Fourier
inversion, and have $g_\pm^{(j)}(t)=O_j(e^{\pm t})$.
The functions are real by conjugate symmetry.

Choose $[b,b+\epsilon+B]$ strictly inside $J$. Let $\chi$
be a smooth cutoff equal to 1 on $(-\infty,b]$ and 0 on
$[b+\epsilon,\infty)$. Then $g=\chi g_++(1-\chi)g_-$
has exponential decay at both ends. The function
$P_0=f-U*g$ vanishes outside $[b,b+\epsilon+B]$
and has the required nonzero jets, since $\widehat g$
is holomorphic in a strip and each box has a simple zero
at each of its nonzero harmonics.

To preserve the integral add $(\int g) U*\psi$ with
$\psi$ a smooth probability bump supported in
$(b,b+\epsilon)$. Alternatively choose a nonnegative
smooth bump positive throughout $[b,b+\epsilon]$ with
slightly larger support, keeping the convolution inside
$J$. Then $U*\psi$ is strictly positive on
$[b,b+\epsilon+B]$, so a large positive multiple added
to $P_0$ gives nonnegativity. These changes preserve all the
required nonzero jets. This proves the lemma.

The width is sharp for this **multiplicity convention**.
If $|J|<B$, take a nonzero $f$ just outside $J$ so that
the convex hull of its support and $J$ has length $L<B$.
The nonzero entire transform of $f-P$ would vanish at the
listed nonzero nodes with total count
$2\sum_i\lfloor R s_i/(2\pi)\rfloor\sim BR/\pi$
inside radius $R$ by dominated convergence. Centering the
support bounds the transform on $|z|=R$ by
$O(e^{LR|\cos(\arg z)|/2})$. Jensen's formula, after
removing a possible zero at the origin, gives integrated
zero count at most $LR/\pi+O(\log R)$ instead of
$BR/\pi+o(R)$. This sharpness does not assert a minimum
width for detecting Collatz itself.

## 3. A nonnegative average and the equality case

Take $b_y=a_y$. Use the extension in §1 and write
$w(t)=W(b,t)-\nu$. The standard contribution to $W$ is
constant, since its period is exactly $a$. With $U$ from
§2 using only the extra periods,

$$
                     U*w=-\nu d_\infty                         \tag{5}
$$

everywhere. One box averages each periodic summand to its
mean and all other boxes preserve that constant. Uniform
convergence justifies this even for infinitely many cycles.

Suppose $w\ge0$ on an open interval $J$ of length greater
than $B$, as follows already from the lower bound on
rational points by continuity. Equation (5) first forces
$d_\infty=0$, by fitting a translate of the reflected support
of $U$ inside $J$. If $B=0$ there are no extra cycles and
we are done. Otherwise $w=0$ throughout $J$, since every
point lies in the interior of such a translated support
and every nonempty relatively open part has positive mass.
The signed interpolation lemma now gives $w=0$ everywhere.
Indeed for a Gevrey test $f$ as in §2 choose $P$ inside
$J$ with matching integral and nonzero values. Integration
against a periodic continuous function of any listed period
gives the same answer for $P$ and $f$, by uniform approximation
by trigonometric polynomials. Sum over the periods and include
the constant. Hence $\int fw=\int Pw=0$. Local nonnegative
Gevrey bumps detect every nonzero continuous value.

### Shorter uniqueness proof for these periods

The preceding vanishing step also works with summability of
periods alone, even if the counting bound for §2 is unavailable.
Fix any nonzero frequency $\xi$ occurring on a listed lattice.
Omit from $U$ the boxes with $s_i\xi\in2\pi\mathbb Z$, a
finite set of indices of total length $L$. Convolve $w$ with
the remaining boxes. The result vanishes on the subinterval
of $J$ obtained by losing $B-L$ at its left end, hence for
length greater than $L$. It is a constant plus the sum of
the finitely many surviving periodic functions after this
convolution. The product of their differences
$\prod_{i\text{ omitted}}(D_{s_i}-1)$ annihilates that sum
and the constant, where $D_h$ shifts the argument by $h$.
The extreme shifts $0,L$ each occur with coefficient of
absolute value one. All intervening shifts are at least
$\min_{i\text{ omitted}} s_i$ from either end. Therefore the
zero interval extends in both directions in steps of this
size, proving identical vanishing.

The Fourier multiplier at $\xi$ of the retained boxes is
nonzero. Every factor is nonzero and its difference from
one is at most $|\xi|s_i$, a summable bound. Thus the Fourier
mean of $w$ at $\xi$ vanishes. All other nonzero frequencies
vanish already by periodicity of each summand and uniform
summation. The zero mean is (5) with $d_\infty=0$.
For completeness a uniform limit of trigonometric polynomials
with every mean zero is zero. Approximate its conjugate
uniformly by polynomials, yielding mean square zero. Any
nonzero continuous value would recur on whole intervals of
fixed width with bounded gaps. This last fact follows for
one sufficiently close approximating polynomial by compactness
of the closure of its phase orbit on a finite torus. Cover
the closure by finitely many small balls centered at orbit
points, then subtract those finitely many dates to get
returns close to the identity with bounded gaps. Such
recurrent intervals contradict mean square zero.

### A way to exclude the constant case using only records

The singularity input in [LATTICES §3][LATTICES] would
suffice here. We give a shorter dependency chain. We need
only that at each fixed odd target $y$ prime to three,

$$
           \sup_{I\text{ interval}}\frac{\lambda_y(I)}{|I|}
                               =+\infty .
$$

This is much weaker than the earlier singularity results.
The proof combines the finite family from
[PR 230, DENSITY §§3–4][DENSITY] with the counted pair
from [PR 231, PAIR §§1–2][PAIR]. We need just one binary
residue class for each fixed family, and no rate of random
synchronization.

For an arbitrary integer $K\ge2$ take $x$ and the finite list

$$
     w=3^j x+c,\qquad 2\le j\le K,\quad 0\le c<3^j.
$$

Start the reference count at zero, the count for $w$ at $j$,
and add one on every odd departure. We may prescribe a
residue class of $x$ modulo $2^m$ on which **all** paths have
the same state and count at step $m$. Here is a direct check.
On a class modulo $2^i$ each arm after $i$ steps is an integer
affine function of the free quotient with slope $3$ to its
current count. One more bit therefore prescribes the parity
of either member of a chosen pair. Write their states as
$X,Y=3^D X+z$ with count difference $D\ge0$, interchanging
as needed. While $D>0$ prescribe $Y$ even. If $z$ is nonzero
even this halves $z$. If $z$ is odd it decreases $D$ by one
and replaces $z$ by $(z-3^{D-1})/2$, using the old $D$.
When $z=0$ instead prescribe both odd, making
$z=(1-3^D)/2\ne0$. Thus equal counts can be forced in finite
time. Now use PAIR §2. Order the states to have $z\ge0$.
An even positive $z$ can be halved. For odd $z$ take $X$
even and $Y$ odd, giving $D=1$ and $z'=(3z+1)/2$.
Use both even until $z'$ is odd after division by powers of
two, then $X$ odd and $Y$ even. At equal counts the new
separation $(\operatorname{oddpart}(z')-1)/2$ is below $z$.
Repeat to zero. Already fused arms stay fused, so one pair
at a time suffices.

Let $Q$ be the final common count, so $Q\ge K$.
The common state takes all sufficiently large values in a
unit class modulo $3^Q$. It is a unit because the reference
path has had an odd step. Choose this state equal to $2^r y$
with arbitrarily large $r$, since 2 generates the units
modulo $3^Q$ (or use $v_3(4^{3^i}-1)=i+1$). Thus $x$ can
be arbitrarily large. None of the paths has hit $y$ through
step $m$ once $x$ is large, because each step satisfies
$T(v)\ge v/2$.
All have first hitting date $m+r$, and $w$ uses $Q-j$ odd
steps. Choose the odd $w$ prime to three at each $j$,
numbering $3^{j-1}$ because in each triple $3b,3b+1,3b+2$
only the last two values of $c$ give units, and exactly one
of those gives odd $w$. They are distinct for large $x$.

We use the **record rows** in [PR 237, TAO §4][TAO],
which already enter the density inputs in §1. At any fixed
unit $w\ge3$ they supply distinct starts $v$ arriving at $w$
in $s$ steps with $q$ odd departures, such that

$$
    0\le w-3^q2^{-s}v\le C_0,
    \qquad
    \liminf_{H\to\infty}\frac{1}{\log H}
      \sum_{v\le H\text{ retained}}\frac1v\gg \frac1w .
$$

Both constants are absolute. For precision, these records
have odd fraction below $11/20$ on every nonempty suffix,
so $C_0$ comes from a convergent geometric series of affine
corrections. The retained sum of $3^q 2^{-s}$ at date $s$
tends to a number uniformly bounded below by a positive
constant by TAO §4. Use $v\le 2^s w$ and
$1/v\ge 3^q2^{-s}/w$ and sum through
$s\le\log_2(H/w)$. No start is retained twice, since a cycle
through $w\ge3$ has odd fraction above $11/20$.

For these starts the visit to $y$ at date $s+m+r$ is the
first. Any earlier visit before arrival at $w$ would put
$w$ on a cycle through $y$, excluded by choosing $x$ large.
The sets of starts for different chosen $w$ are disjoint,
since the first date at $y$ determines $s$ and hence $w$.
Writing $A=3^Q/(2^{m+r}y)\le1/x$, their multiplicative
corrections to $y$ satisfy

$$
  \frac{3^{q+Q-j}v}{2^{s+m+r} y}
     =A\big(x+3^{-j}(c-E)\big),\qquad 0\le E\le C_0.
$$

All lie in an interval of length $O(1/x)$. They are bounded
below by a fixed positive constant by TRACE (4), so the same
length bound applies after taking negative logarithms. By
FIRST (2) the corresponding interval of log correction has
$\lambda_y$ mass at least a constant times
$\sum_w1/w\gg(K-1)/x$. Let $K$ grow. This proves the claim.

Now let $\Lambda$ be the two-sided periodized sum with
weights $a_y$. Constancy of $\Lambda((t,t+a])$ forces
$a$-periodicity of $\Lambda$ by subtracting windows.
For an extra cycle $C$ its part $\Lambda_C$ has period
$\sigma_C$ with $\sigma_C/a$ irrational. Indeed rationality
would force $N_C=2p_C$ by independence of $\log2,\log3$,
impossible since every $a_y<a$ on $C$. For every bounded
interval $I$ and real $s$,

$$
 \Lambda(I+s)=\Lambda(I+s+ja)\ge\Lambda_C(I+s+ja)
                           \qquad(j\in\mathbb Z).
$$

The right side has supremum at least $\Lambda_C(I)$ by
irrational rotation and atomlessness. Average the left side
over $0\le s\le a$. We obtain $\nu|I|\ge\Lambda_C(I)$.
But $\Lambda_C\ge a_y\lambda_y$ for $y\in C$, contradicting
the unbounded ratios above. This treats total periodic density
one without selecting a nonzero spectral residue. Without the
numerical certificate the same proof works on any interval
of length $1000$ above $1000$ by TRACE.

### One preassigned scalar per depth

Take $m=\lfloor\sqrt k\rfloor$ and

$$
   s_k=\log\left(\frac53\left(1+\frac{k-m^2}{6m}\right)\right).
$$

The exponentials are rational, so the window endpoints in
(1) can be compared exactly. The limit points fill
$[\log(5/3),\log(20/9)]$, an interval of length $a>0.272$
starting above $0.498$. On compact intervals $W_k\to W$
uniformly because the limiting measure is atomless. To see
this subdivide into finitely many intervals of arbitrarily
small limiting mass and bracket each moving endpoint between
its two grid neighbors. Therefore with $b_y=a_y$,

$$
  \boxed{\qquad \liminf_k W_k(b,s_k)\ge\nu
      \quad\Longleftrightarrow\quad
     \text{every positive integer reaches 1}.\qquad}
$$

One may even blur this single sample by one fixed smooth
positive kernel $h$ of integral one, supported in $(-0.005,
0.005)$ with no real Fourier zero. For such a kernel use the
construction in [Synthetic arithmetic cohomology I,
Corollary 13.13]## 6. Finite replay

Run `python3 check_compact.py`. This checks the schedule and
constructs the binary fusion cylinders in §3 up to $K=5$.
At $K=5$ the 361 paths agree after 884 steps with common
adjusted count 410. There are 120 selected odd units. The
replay picks a target in the image class and checks the first
arrival and correction identities for that lift. It does not
verify the density estimates, the asymptotic equivalences or
the missing lower bound.

[SAC]: integrate $b_r*\check b_r$ over
$1\le r\le2$, where $b_r(t)=b(t/r)/r$ for a nonnegative
smooth probability bump near zero and $\check b_r(t)=b_r(-t)$.
Its transform is $\int_1^2|\widehat b(r\xi)|^2dr>0$,
since the entire transform cannot vanish on an interval.
Here the bump is unrelated to the endpoint weights.

Indeed the blurred test $(h*W_k)(s_k)$ again has limit
inferior equal to the minimum of the correspondingly blurred
periodic sum. Its arguments stay above $0.498$. The same
proof using (5) and §2 shows that a lower bound of $\nu$
forces $h*w=0$ identically. Hence $w=0$, since the Fourier
transform of this bounded function as a tempered distribution
is killed by a smooth multiplier with no zeros. Divide compact
test functions by that multiplier to check the implication.
The preceding exclusion of extra cycles applies unchanged.

### What is missing

The interpolation argument cannot by itself force the needed
lower bound. At the level of these high-correction measures,
retaining only the standard period with mass
$\nu(1-\delta)$ per lap gives $W=\nu(1-\delta)$ for
any $0<\delta<1$. This formal example satisfies positivity,
the support constraint and (5), and can have an atomless
singular first law. It need not arise from a Collatz grid.
The equality case has a separate danger. Without the local density constraint,
uniform laws on one lap of each extra cycle would also give
a constant sum when the total basin mass is one. An approach
to the needed estimate has to use additional arithmetic,
for instance a lower bound from the coupled real and ternary
grid before passage to first visits. No such estimate follows
from convolution positivity in this argument.

## 4. A sharp single window by tiling

List the odd sites of $C$ in forward order as $y_0,\ldots,
y_{p_C-1}$, and put $h_i=\sum_{j<i}a_{y_j}$. For every
ordinary start reaching $C$, the first-visit corrections to
these sites, **modulo** $\sigma_C$, differ from the first
correction to $y_0$ by $h_i$. This includes a start entering
at another site, since one lap adds exactly $\sigma_C$.
The logarithmic first-visit law therefore shows that the
two-sided periodized rows are translates by $h_i$ of the
same row. Equivalently the cycle's measure is the integral,
against $\lambda_{y_0}$ of mass $\nu d_C$, of the point masses
at $s+h_i+j\sigma_C$ of weight $b_{y_i}$, for $s$ in this
first law and $j\in\mathbb Z$.

Each point of this pattern is followed by a gap of length
$a_{y_i}$. The successive intervals tile the whole real
line for each $s$. Hence for points in $(t,t+a]$ their
following lengths sum to at most $a+\max_i a_{y_i}$.
For an extra cycle every site is at least $Y$, and

$$
 \frac{a/y}{a_y}\le a(3+1/Y),\qquad
 a(3+1/Y)\left(1+\frac{1}{3Ya}\right)<0.88 .
$$

Here use $\log(1+v)\ge v/(1+v)$ and $a<0.288$.
The contribution to $W(a/y,t)$ is thus at most
$0.88\nu d_C$. The standard one is exactly $\nu d_1$.
This proves (2). With no small-state computation at all,
the same reasoning at $t>1000$ with $b_y=a/y^2$ works:
for $y\ge3$, $(a/y^2)/a_y\le10a/9$ and every gap is
at most $1/9$, giving a multiplier below $0.45$.

For the modified weights of §1, fix $t\ge0$. Along every
terminating trajectory the first odd state below $Y$ has
correction time below $0.2711$. If that state occurs after
$t$, it lies in $(t,t+a]$. If it occurs by $t$ but the first
visit to 1 is later, that visit occurs less than $0.2264$
after the low state, again inside the window. Otherwise
the repeated visits to 1 contribute once in the window.
Thus every such trajectory contributes at least one
low-state pulse. There is a uniform finite bound on the
number of low-state pulses in a bounded interval since
each has a following gap at least $a_Y$. The logarithmic
first-visit laws and the extra laps therefore give at least
$\nu d_1$ in (1) from those finitely many sites. At $t=1/2$
only periodic rows contribute, exactly as for (2).

For the original weights $a_y$, convergence would likewise
give $W\ge\nu$ on $[0.498-a,\infty)$, since such a window
contains a visit to 1 whenever the path terminates. Extending
this last argument to all $t\ge0$ would follow if every
terminating path had first-arrival correction below $a$.
[PR 237, CEILING §5][CEILING] obtains that bound with a
separate external delay assumption. We do not assume it here.

## 5. A positive test in the first interval

For a finite lookup define
$G=\{S^j v: v<Y\text{ positive odd},\ j\ge0\}$,
a finite computable set by BUDGET §5. Every member
terminates. Take $b_y=1$ for $y\in G$ and $b_y=1/y$
otherwise. Form

$$
   Q_k=\sum_{\substack{1\le x\le 2^{20k},\ x\ {\rm odd}\\
                  0<t_k(x)\le a<t_{k+1}(x)}}
                 \frac{b_{S^kx}}x .
$$

This test uses only rational comparisons and data through
depth $k+1$. The weights are bounded by a constant times
$a_y$ since $G$ is finite. The interval condition at a fixed
endpoint $y$ is $a-a_y<t_k\le a$, so TRACE §§3–4 give
convergence by summable domination. We claim

$$
     \nu d_1\ \le\ \lim_k Q_k\ \le\
            \nu\big(d_1+(1-d_1)/Y\big).                       \tag{6}
$$

Indeed every periodic trajectory crosses $a$ exactly once,
in the sense $t_j\le a<t_{j+1}$. Its crossing has $t_j>0$
since a single step adds at most $a$. A terminating one
has already visited an odd state below $Y$, by the
$0.2711$ bound. Thus its crossing state is in $G$.
Every nonterminating start avoids $G$ and all states
below $Y$. An escape does not cross at all because the
high simple path bound also applies to every prefix.
For each fixed crossing state the limiting unweighted row
on the indicated interval is $\nu$ times the logarithmic
density crossing there. This follows by summing the first
law over the finitely many possible lap shifts at a fixed
site. The finitely many rows in $G$ therefore give exactly
$\nu d_1$. For all others the weights are at most $1/Y$.
Crossing events are disjoint, so their summed density is
at most $1-d_1$ by first taking finite partial sums.
This proves (6). The finite lookup explicitly recognizes
a known terminating region. The harder two-sided question
about the unmodified trace starting at zero is separate.

[SAC]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
[ARTIN]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf
[TRACE]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/TRACE.md
[LATTICES]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/LATTICES.md
[CURRENT]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md
[FIRST]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/FIRST.md
[CEILING]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CEILING.md
[BUDGET]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/BUDGET.md

[TAO]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[PAIR]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[DENSITY]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md
