# An upper bound for one-bit disagreement, with a strict gap for failure

**PROPOSED written theorem, source-qualified.** We give a
one-sided scalar version of [ONE](ONE.md). The upper bound
holds unconditionally under the stated research inputs.
A matching **lower** bound would suffice for ordinary
convergence. We make no assumption that an escaping trajectory
has a limiting odd frequency.

The inputs are [ENTRANCE](ENTRANCE.md), [ONE](ONE.md),
[ANTIPHASE](ANTIPHASE.md), [RECORD_CONES][E] and their
dependencies. We use the [coalescing grade limit][G] on
short binary tapes and [AFFINE §§1–2][A] to refresh the
input between tapes. This lets us obtain a formula involving
arbitrarily large fixed multiples of an initial log size.

## 1. A fully specified observable

As in [ONE](ONE.md) take a uniform integer a on
$[2^n,2^{n+1})$. With the shortcut T write $Q_n$ for the
count of odd departures through n steps and $e_j$ for the
parity at date j. Put
$$
  R_{n,L}=\Pr\{e_L(a)\ne e_L(a+1)\mid
      (Q_n(a),T^n a)\ne(Q_n(a+1),T^n(a+1))\} .
$$
Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $r_*=\sqrt\mu/2$.
Define an average over dates, then one over scales,
$$
 \begin{split}
  K_n&=\{\lceil n^{2/3}\rceil,\ldots,n\},\qquad
      W_n=\sum_{k\in K_n}1/k,\\
  J_n&=\frac1{W_n}\sum_{k\in K_n}
             \frac{R_{n,\lfloor n/\mu\rfloor+k}}{k},\\
  B_N&=\int_0^1 J_{1+\lfloor (N-1)v\rfloor}\,
                       \frac{dv}{\pi\sqrt{v(1-v)}} .
 \end{split}                                                       \tag{1}
$$
The last integral is a finite average with weights given by
increments of $2\arcsin\sqrt v/\pi$. If p is the natural
density of ordinary starts failing to reach one, then
$$
 \boxed{\displaystyle
       \limsup_{N\to\infty}B_N
             \le r_*\left(1-\left(\frac{9p}{35}\right)^2\right).} \tag{2}
$$
Under universal convergence $J_n\to r_*$, so $B_N\to r_*$.
Since a single failure gives $p>0$ by [RECORD_CONES (5)][E],
the following is equivalent to universal convergence:
$$
                     \limsup_N B_N\ge r_*.                       \tag{3}
$$
Even $\liminf_n J_n\ge r_*$ would suffice. The proof gives
an upper bound for the aggregate. It leaves open whether
the finite frequency can attain the reference value.

The logarithmic weights in k absorb bounded multiplicative
changes of the log size and shifts of $O(\sqrt n)$ in the
clock. The arcsine weights in n turn a separation-biased
pair into two independent normal positions **on the same
input**. In particular we never conclude that observations
at different grades on one input are independent.

## 2. Clock stability and a bias on every fixed grade

Let $P_n$ denote the date law in (1) and take $L_n$ with
that law, independently of the starting input. If $n,m$
are comparable, going to infinity, and
$h=(n-m)/\mu+O(\sqrt n)$ is integral, then
$$
                   d_{\rm TV}(L_n-h,L_m)=o(1).                   \tag{4}
$$
Indeed each endpoint ratio of the two k ranges is bounded
above and below, so the unmatched tails of the harmonic sums
have total weight $O(1)$ before normalization. Also
$W_n=(\ln n)/3+O(1)$ and a translation by $O(\sqrt n)$ of
the weights on $K_n$ costs $O(\sqrt n/n^{2/3})$ in sum norm
before normalization, by monotonicity within the interval.

For a large integer M let y be uniform on the **real**
interval $[1,2)$, and independently take $L_M$ as above.
Set
$$
 \begin{split}
   S_M(u)&=2e_{L_M}(\lfloor2^M3^{\lfloor u\sqrt M\rfloor}y\rfloor)-1,\\
   D_M(u,v)&=\Pr\{S_M(u)\ne S_M(v)\}.
 \end{split}
$$
Use the same y and date throughout each pair. For each fixed u
we have
$$
                   \liminf_M\mathbb E S_M(u)\ge 9p/35.           \tag{5}
$$
In the record-site argument of [ONE §6](ONE.md) the time to
a fixed retained site is $M/\mu+O_{\Pr}(\sqrt M)$. Indeed
use the Gaussian version of [RECORD_CONES (3)][E], including
on the fixed sites selected on success in
[SURVIVORS §4](SURVIVORS.md). An octave of log size
$M+O_u(\sqrt M)$ has the stated centering up to the permitted
error. The estimate on a selected subcollection of inputs
uses the upper bound on the exceptional part of the whole
record cone, which suffices since we work with finitely many
sites up to arbitrarily small probability. The same argument
on either side of a fixed octave follows by taking differences
of the summatory counts. The record sites of failures are
tight by [RECORD_CONES (3),(5)][E]. On successes the sites
are tight by the binomial bound of SURVIVORS.

Thus the residual date at the site can be taken with the
$1/k$ weights on $K_M$ by the shift bound in (4), first
bounding the clock error by a large constant times $\sqrt M$.
The signed average is $o(1)$ on a fixed successful site by
eventual alternation. On a failing site the signed sums through
k have lower limit after division by k at least $9/35$ by
[RECORD_CONES §1][E]. Partial summation gives that same
lower bound for the limiting lower weighted average. Indeed
the two endpoint terms in summation by parts are bounded
before division by $W_M$, and the inner sum uses the partial
sums with weights $1/(k(k+1))$. This proves (5) on restoring
the discarded sites.

As in [ONE §2](ONE.md), $D_M$ are precompact for locally
uniform convergence, with continuous symmetric limits D
zero on the diagonal and $0\le D\le1$. The argument there
uses fusion by $\lfloor M/4\rfloor$ on each compact grade
range, so it also applies here. Along **any** subsequence
with such a limit and for any fixed probability law $\xi$
on $\mathbb R$,
$$
            \iint D(u,v)\,d\xi(u)d\xi(v)
                         \le \frac12(1-(9p/35)^2).                \tag{6}
$$
Indeed $1-2D_M(u,v)=\mathbb E[S_M(u)S_M(v)]$. After integrating
this is the expected square of $\int S_M(u)\,d\xi(u)$.
Apply Jensen, (5) and Fatou, and use bounded convergence
on the left. At finite M assign any sign if a floor in
the far tail would give zero. Such a convention has no
effect on the limit.

## 3. Changing the size of the input octave

Fix a subsequence with $D_M\to D$. For every fixed $t>0$
and $b\in\mathbb R$ we claim, with $n/M\to1+\mu t$, that
$$
 \boxed{\displaystyle
           J_n\ \longrightarrow\
                \frac{\sqrt{\pi(1+\mu t)}}2\,\Lambda_t(D;b),}      \tag{7}
$$
where
$$
   \Lambda_t(D;b)=\frac4t\int_{u<v}(v-u)\phi_t(u-b)\phi_t(v-b)
                          D(u,v)\,du\,dv
$$
and $\phi_t$ is the centered normal density of variance
$t/4$. In particular the right side of (7) does not depend
on b. No regularity in the sequence of the $J_n$ is required.

### One short step

For integer m comparable to M write $D_{m;M}$ for the
analogue of $D_M$ with base $2^m$ and date law $P_m$, still
using exponents $\lfloor u\sqrt M\rfloor$.
Suppose $m/M\to A\ge1$, $n/M\to A+\mu r$ with fixed
$0<r<1/10$, and $D_{m;M}\to D_0$ locally uniformly.
As in [ONE §5](ONE.md), choose integer grades j with
$$
       j=\frac{n-m}{2\mu}-\frac{b\sqrt M}{\mu}+o(\sqrt M),
       \qquad \|\gamma j\|_{\mathbb R/\mathbb Z}=o(1),
       \qquad s=n-m+\operatorname{nint}(\gamma j).
$$
Use irrational rotation on a growing interval of length
$O(M^{1/4})$ for the choice. Then
$$
  s/M\to r,\quad n-s+\gamma j=m+o(1),\quad
     (s/2-j)/\sqrt M\to b,\quad s=(n-m)/\mu+O(\sqrt M).
$$
For two coalescing Brownian motions of variance rate $1/4$
write $\mathcal K_r D_0(u,v)$ for the expected terminal
value of $D_0$ at time r starting at $(u,v)$. We have
$$
 \begin{aligned}
       D_{n;M}(u,v)&\longrightarrow
                       (\mathcal K_r D_0)(u+b,v+b),\\
       J_n&\longrightarrow
               \tfrac12\sqrt{\pi(A+\mu r)}\,\Lambda_r(D_0;b).
 \end{aligned}                                                     \tag{8}
$$

To check the first assertion, take $u\le v$ and
$k_1=\lfloor u\sqrt M\rfloor$, $k_2=\lfloor v\sqrt M\rfloor$.
Condition on the fractional part of $2^n3^{k_1}y$. The
inputs are $X,3^{k_2-k_1}X+c$, with X uniform on the lower
integer octave up to bounded endpoints and $0\le c<3^{k_2-k_1}$.
The first s binary digits of X are fair up to exponentially
small error. Starting at grades $k_1,k_2$, center at $s/2$
and divide by $\sqrt M$ at the cut. The two grades converge
to the stated coalescing Brownian coordinates by [G][G],
using $k_1$ as a deterministic common shift. Except for a
set of probability $o(1)$ both residuals after s steps
are bounded by $M^{12}$ relative to their respective
predictions in X. For example, the initial offset has log
size $O(\sqrt M)$, and the residuals satisfy the contracting
half-moment recursion of [MIXED (1)][B] for s steps.

Write $g_i$ for the two uncentered grades at s. With
$X=2^s w+c_0$, the states have slopes $3^{g_i-k_1}$ in w,
with intercepts differing from $3^{g_i-k_1}c_0/2^s$ by at
most the residual bound. Conditional on the prefix, w is
uniform on the octave at $2^{n-s}3^{k_1}$ up to bounded
endpoints. Use the comparison of [ONE §2](ONE.md) from
[ENTRANCE §2](ENTRANCE.md), first on bounded normalized
grade ranges. With remaining date law $L_n-s$ it replaces
the pair in tests of the terminal parities by
$$
               \lfloor 2^{n-s}3^{g_i}y'\rfloor,\quad i=1,2,
$$
with a common fresh uniform $1\le y'<2$. To check the
time margin, the log cofactor length is
$n-s+\gamma k_1$ and the smaller log spacing is
$\gamma(\min_i g_i-k_1)$. In units of M the time needed
in the comparison is
$$
    \frac{\gamma r/2+(A+(\mu-1)r)/2}{\mu}
                        +\frac{A+(\mu-1)r}{5}+o(1),
$$
strictly below the earliest remaining time divided by M,
which tends to $A/\mu$. The rounding argument and spacing
removal are uniform in the terminal test. Use (4) to change
the remaining date law to $P_m$. Rescaling the **common**
$y'$ replaces $2^{n-s}3^j$ by $2^m$ at $o(1)$ cost by
the interval comparison in ONE. Thus the conditional
difference probability is
$$
       D_{m;M}\big((g_1-j)/\sqrt M,(g_2-j)/\sqrt M\big)+o(1).
$$
Bounded convergence on compact ranges, then tightness of
the two normalized grades, prove the first line of (8).
The convergence is locally uniform by the sequential
modulus, including for moving u and v on compacts.

For the second line, use the adjacent pair and exactly the
argument of [ONE (4)](ONE.md) with the middle cut s here.
On the retained unjoined prefixes the same comparison, with
$k_1=0$, again gives the displayed expression for the
conditional difference probability. In particular the date
replacement (4) costs $o(1)$ **on each such prefix**, after
which one multiplies by the $O_r(M^{-1/2})$ nonfusion cost.
On joined prefixes all differences vanish. The early-cut
Brownian calculation in ONE therefore gives
$\sqrt M$ times the raw disagreement tending to
$h\Lambda_r(D_0;b)$, with h the adjacent potential of ONE.
Divide by the nonfusion probability
$(2h/\sqrt\pi+o(1))/\sqrt n$ to obtain the second line.

### Iteration

Split t into a fixed number l of equal parts $r=t/l<1/10$.
Use intermediate log sizes $\lfloor M(1+\mu i r)\rfloor$
for $0\le i<l$, then the specified n. Apply (8), with b
in the **first** step, zero in all others. Each short
step uses its own comparison on a full population. No
conditional independence of the several original tapes
is asserted. On kernels vanishing on the diagonal the
operators $\mathcal K$ form the absorbing heat semigroup
in the half-plane, commuting with simultaneous translations.
Its derivative in the initial gap at $(b,b)$ equals
$\Lambda_t(D;b)$ by the reflection formula in
[ENTRANCE §3](ENTRANCE.md). The first line of (8) on the
first $l-1$ steps, followed by its second line on the last
step, gives (7) by composition, also for $l=1$.


## 4. Removing the separation weight

Define
$$
           V_t(b)=\tfrac12\sqrt{\pi t}\,\Lambda_t(D;b).
$$
In (2) of ONE change variables to
$z=(u+v)/2,\ d=v-u>0$. Then $V_t(b)$ is the expectation
of $D(z-d/2,z+d/2)$ with **independent**
$$
      z\sim N(b,t/8),\qquad
      d\text{ of density }\frac{2d}{t}e^{-d^2/t}
                                     \quad(d>0).
$$
In particular $0\le V_t(b)\le1$. By (7) it is independent
of b. Fix $T>0$, take $t=Tx$ where x has arcsine law on
$(0,1)$, and given t take b centered normal of variance
$(T-t)/8$. After averaging over b, z has law $N(0,T/8)$,
independent of d and t. The unconditional d has the law
of the absolute value of $N(0,T/2)$. Indeed $d^2/T$ is
the product of an arcsine variable and an independent
mean-one exponential. This has the law of the square of
a standard normal divided by two, as is seen by using the
squared cosine of the angle and half the squared radius
of a standard planar normal.

Thus $z-d/2,z+d/2$ are the ordered values of two independent
$N(0,T/4)$ variables. By symmetry and (6),
$$
                  \mathbb E_{t,b} V_t(b)
                            \le \tfrac12(1-(9p/35)^2).             \tag{9}
$$
This is the step that requires a mixture of log sizes.
At one fixed t the separation density vanishes on the
diagonal and the two positions do not have a product law.

Take $n=\lfloor M(1+\mu Tx)\rfloor$. By (7), for each
$x\in(0,1)$ the limit of $J_n$ is
$\sqrt{\mu+1/t}\,V_t(0)$ on the selected subsequence.
It is bounded by one. Its excess over $\sqrt\mu V_t(0)$
is bounded above by
$\min(1,\sqrt{\mu+1/t}-\sqrt\mu)$, whose arcsine average
is $o_{T\to\infty}(1)$ by dominated convergence, independently
of the selected limit D. Using (9), bounded convergence
and subsequence compactness proves
$$
 \limsup_M\int_0^1 J_{\lfloor M(1+\mu Tx)\rfloor}\,
                         \frac{dx}{\pi\sqrt{x(1-x)}}
      \le r_*(1-(9p/35)^2)+o_{T\to\infty}(1).                     \tag{10}
$$

For each N now set $M=\lfloor N/(1+\mu T)\rfloor$,
holding T fixed first. In the log-size variable divided
by N, the law of $M(1+\mu Tx)/N$ converges in total
variation as $N\to\infty$ to the arcsine density transported
affinely to $[1/(1+\mu T),1]$. The law of
$(1+(N-1)x)/N$ converges the same way to the original
arcsine density. This is continuity of translations and
positive dilations in $L^1$, by approximation with continuous
compact functions. The two limit laws approach each other in
total variation as $T\to\infty$ by the same continuity.
Applying the floor after multiplying back by N cannot
increase this distance. Therefore (10) implies (2).

## 5. The reference value under convergence

The proof in [ONE §4](ONE.md) applies uniformly to every
date in (1). To check the only change, at the middle cut
$s=\lfloor n/2\rfloor$ the full integer octave for a fixed
normalized grade u has log size
$N_u=n-\mu s+O_u(\sqrt n)$. The earliest remaining horizon
in (1) exceeds $N_u/\mu$ by $n^{2/3}+O_u(\sqrt n)$.
The Gaussian tightness argument of §2 puts the trajectory on
the standard cycle by this time with probability tending to
one, assuming universal convergence. The spacing-removal
margin in ENTRANCE holds for $c=1/\mu$ with the extra k
steps put into the bounded terminal test. Thus the same
[ANTIPHASE (1)](ANTIPHASE.md) calculation in ONE gives
$R_{n,\lfloor n/\mu\rfloor+k}\to r_*$ for any choice of
$k\in K_n$. This proves the assertions after (2).

[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md

