# Exact diagonal slopes at ordinary integer addresses

**PROPOSED written theorem.** We use the joint real and ternary
law from [Ternary trace][trace] and the notation of
[Transfer](TRANSFER.md). We give the required fibre construction
below to keep the source dependence to Transfer. The diagonal
here means the same positive integer as real endpoint and
ternary address. No prefix restriction is imposed.

## 1. Result

For independent positive gaps $G_i$ with probabilities $2^{-G_i}$,
put $S_j=\sum_{i\le j}G_i$, $A_j=3^j2^{-S_j}$ and
$Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}$. The sums converge in the
real and ternary metrics almost surely to $Z$ and $Z^{(3)}$,
respectively. This follows from the strong law and the powers
of three. For each positive integer $y$, let
$$
   \mathcal F^y=\lim_{n\to\infty}
           3^n\Pr(Z\in\cdot,\ Z^{(3)}\equiv y\bmod3^n)
$$
in the weak topology of finite measures on the real line. There
is an absolute $0<\eta<1$ such that the following hold.

* If $y$ is nonperiodic, $\mathcal F^y$ is supported on
  $[0,(1-\eta)y]$.
* If $y$ is on a positive shortcut cycle of period $p$ and
  grade $q$, write $P=p\log2-q\log3>0$ and let $C$ be the
  whole basin of that cycle. Put $a=\log2$, $b=\log3$,
  $\nu=a-b/2$. On reaching $y$ at any time $t$, define
  $$
      \theta_y(x)=\log y+at-bQ_t(x)-\log x\pmod P.
  $$
  Let $\mu_y$ be its limiting measure in natural density, with
  zero contribution outside $C$, of total mass $d_C$. This is
  [Gauge §1](GAUGE.md). For **every** $0<\delta<\eta y$, put
  $r=\log(y/\delta)$. Then
  $$
    \boxed{\quad
    \frac{\mathcal F^y([y-\delta,y])}{\delta}
       = g_y(r)
       = \frac{\nu}{1-e^{-P}}
            \int e^{-((\theta-r)\bmod P)}\,d\mu_y(\theta).
            \quad}                                                \tag{1}
  $$
  The remainder is chosen in $[0,P)$. The slope is continuous,
  positive and periodic in $r$, with
  $$
       \frac{\nu d_C}{e^P-1}\le g_y(r)\le
       \frac{\nu d_C}{1-e^{-P}},\qquad
       \frac1P\int_0^P g_y(r)\,dr=\frac{\nu d_C}{P}.             \tag{2}
  $$

Thus the upper estimate at each ordinary diagonal point is
$O_y(\delta)$, with a gap at every nonperiodic point. The constant
in (2) permits dependence on the cycle. In particular for
$y=1,2$ the slope has logarithmic mean $d_1/2\le1/2$, where
$d_1$ is the natural density of the basin of 1. Its oscillation
is genuine. In distributions on the circle,
$$
               g_y'=g_y-\nu\mu_y.                                \tag{3}
$$
The measure $\mu_y$ is singular and nonzero by
[Gauge](GAUGE.md), so $g_y$ is nonconstant and
$g_y'=g_y$ almost everywhere for arc length.

There is also a scalar form of the sharp question,
$$
         \int\frac{d\mathcal F^4(B)}{4-B}=\nu d_1\le\nu.         \tag{4}
$$
Equality is equivalent to the sharp upper bound of [Nine][nine]
by [Center (4)](CENTER.md). The missing lower bound in (4) is
not proved here.

## 2. A construction at positive integer addresses

Use the finite measures
$$
    M_n^y=3^n\Pr(Z_n\in\cdot,\ Z_n\equiv y\bmod 3^n).
$$
Each legal gap word has mass $A_n$. Its starting integer is
$x=(y-Z_n)/A_n$, positive and odd for $n\ge1$. Indeed each
inverse step $v\mapsto(2^g v-1)/3$ is integral by the successive
prefix congruences, and on positive integers an integral result
is positive and odd. Forward from $x$ the steps for a reversed
gap $g$ are one odd departure and $g-1$ even departures. Thus
$T^{S_n}x=y$ with grade $n$. Conversely every such visit from an
odd start occurs exactly once in this representation, by reading
the parities, including all terminal even departures.

Cut at the **first** minimum of $S_j-\sigma j$ on $0\le j\le n$,
where $\sigma=7/4$. A prefix of length $d$ must have its final
value strictly below every earlier one, and the fresh tail obeys
$E_{n-d}$ of Transfer §2. Call the legal prefixes $w$ with this
strict property records, including the empty word. Write
$x_w=(y-Z_d(w))/A_d(w)$ and $f_w(B)=Z_d(w)+A_d(w)B$. If
$H^v$ denotes the leading real measure $H_0(v,\cdot)$ of
Transfer §3, the limit is
$$
        \mathcal F^y=\sum_{w\ \mathrm{record}}
                     A_d(w)\,(f_w)_*H^{x_w}.                      \tag{5}
$$

We verify absolute convergence. On a record, the sum of the
first $j$ forward gaps is $<\sigma j$ for $1\le j\le d$.
Consequently among the first $m$ forward bits there are at least
$\lfloor m/\sigma\rfloor$ odd departures whenever $m\le S_d$.
For $x_w\in [X,2X)$ take $m=\lfloor\log_2(X/y)\rfloor$ for
large $X$ at fixed $y$. Then $m\le S_d$ since $T^s x\ge2^{-s}x$.
By the parity bijection and binomial tails the number of
**distinct** such integers is $O_y(X^{1-c})$ for some $c>0$.
Indeed each full period of size $2^m$ allows a fraction
$O(e^{-c' m})$, and one may cover the final incomplete period
by another full one. The bound uses $1/\sigma>1/2$.

Each integer gives at most one visit if $y$ is nonperiodic.
For periodic $y$, successive visits differ by a full lap of
multiplier $e^{-P}$, where $P>0$ by the positive correction on
a lap, as in Center §4. Since each weight is at most $y/x_w$,
the sum of record weights over visits from any one integer is
$O_y(1/x_w)$. Dyadic summation proves finiteness.

For $M_n^y$ the exact counterpart of (5) truncates to $d\le n$
and uses the restricted measures $\sum_s U_{n-d}(s,x_w,\cdot)$
of Transfer §2 in place of $H^{x_w}$. They have uniformly bounded
mass and converge on all intervals by Transfer §§3–4. Thus (5)
gives the weak limit by domination. The infinite real sum gives
the same limit. Conditional on each word it replaces $Z_n$ by
$Z_n+A_n Z'$ with an independent copy $Z'$. At each fixed
record cut $d$, the multiplier on the restricted tail satisfies
$A_n\le A_d e^{-\gamma(n-d)}$, $\gamma=\sigma a-b>0$.
The change tends to zero on bounded Lipschitz tests by
$\mathbb E\sqrt{Z'}<\infty$ from Transfer §1. Apply domination
again. This proves the asserted limit and finiteness.
There are no atoms by (5) and Transfer (7).

## 3. A gap and a reciprocal identity off cycles

Every path to a nonperiodic $y$ is simple. By the reciprocal
packing bound of Center §4, for some absolute $H<\infty$,
$$
   \log\frac y{y-Z_n}
      =\log y+aS_n-bn-\log x
      =\sum_{\substack{i<S_n\\T^i x\ \mathrm{odd}}}
           \log\left(1+\frac1{3T^i x}\right)\le H.               \tag{6}
$$
Take $\eta=e^{-H}$, increasing $H$ to be positive if necessary.
This proves the support bound by weak convergence of $M_n^y$.

For a nonperiodic $y$ take $C_y$ to consist of all starts
visiting $y$, and use the angle of §1 at its unique visit,
now reduced modulo any fixed $P>0$. Again let $\mu_y$ be the
limiting subprobability from Gauge §1, now for $C_y$.
For every continuous test $f$ on this circle we claim
$$
      \int f\!\left(\log\frac y{y-B}\right)
                         \frac{d\mathcal F^y(B)}{y-B}
             =\nu\int f\,d\mu_y.                                 \tag{7}
$$

Here is a grade cutoff argument proving the normalization.
Write $q(x)$ for the grade at the visit. On $[X,4X)$,
outside a proportion $o(1)$ of all integers,
$$
         x\in C_y\quad\Longrightarrow\quad
         |q(x)-\log X/(2\nu)|\le\epsilon\log X                  \tag{8}
$$
for each fixed $\epsilon>0$. Indeed substitute fair steps until
the first crossing of a fixed large log scale $B_0$ as in Center
§§2–3, now testing membership and the *whole* grade to $y$.
For $z>y$, membership agrees with that at $Tz$ and the grade on
membership increases by $z\bmod2$ when passing backwards through
that step. Thus, taking $B_0$ sufficiently large in terms of $y$,
the one-step class comparison determines this mark via the grade
and endpoint after $\lfloor w/1000\rfloor$ further steps at
scale $w>B_0$, all genuine states staying above $y$ during
the comparison. Its accumulated error is $O_A(B_0^{-A})$ for
every $A$, as in Center (5). At the crossing, all possible fresh
integers form a fixed finite set, so their grades on membership
are bounded. The fair duration divided by $\log X$ tends to
$1/\nu$ and its grade divided by duration to $1/2$ by the strong
law. Let $B_0$ grow after $X\to\infty$ to obtain (8).

The left side of (7) is the limit of the Cesàro average of
the same integrals with $M_n^y$, $1\le n\le N$, by (6).
By the word representation this average is exactly
$$
       \frac1N\sum_{\substack{x\in C_y,\ x\ \mathrm{odd}\\
                              1\le q(x)\le N}}
                      \frac{f(\theta_y(x))}{x}.                   \tag{9}
$$
We may replace the grade cutoff by $x\le e^{2\nu N}$ with error
$o(1)$, including or excluding $x=y$. First, $x>ye^{8aN}$
requires $S_n>8N$. The mass of all such words per $n\le N$ is at
most $3^n\Pr(S_n>8N)\le9^N(2/3)^{8N}$ by exponential Markov,
and (6) controls the denominator. Up to this height, apply (8)
on adjacent factor-four bands. Exceptional integers have total
harmonic weight $o(N)$ by summing their $o(1)$ bound per band.
The two cutoffs agree on the remaining integers apart from a
log interval of width $O(\epsilon N+1)$ around $2\nu N$, by
(8), for small $\epsilon$. Let $\epsilon$ tend to zero.

By partial summation the full harmonic sum to $e^{2\nu N}$,
including all parities, is $2\nu N\int f\,d\mu_y+o(N)$.
The even part is half of this up to $O_y(1)$ for fixed $f$,
since $2x\in C_y$ agrees with $x\in C_y$ and the two angles
coincide for $2x>y$. Thus (9) tends to $\nu\int f\,d\mu_y$.
This proves (7). For $y=4$ the set $C_4$ is the basin of 1
apart from 1 and 2, since 4 is the only off-cycle predecessor
of that cycle. This gives (4).

## 4. One lap, including all first entries

Let $f_0(B)=B/2$ and $f_1(B)=(3B+1)/2$. The first gap split
$G_1>1$ or $G_1=1$ gives
$$
 \mathcal F^v=\tfrac12(f_0)_*\mathcal F^{2v}
     +\tfrac32\mathbf1_{v\equiv2\ (3)}
                     (f_1)_*\mathcal F^{(2v-1)/3},                \tag{10}
$$
omitting the second term unless indicated. Indeed for $M_n^v$,
the first case reduces the first gap by one at the same depth
$n$, and the second removes it, giving depth $n-1$. Now take
limits.

For periodic $y$, follow (10) around one reverse lap, continuing
along the unique cycle predecessor each time. Denote by $z$ the
off-cycle predecessors encountered along the way. Each is
nonperiodic, with a path of length at most $p$ to $y$. Write
$f_z(B)=Z_z+A_z B$ for its composition of shortcut branches,
so $f_z(z)=y$. This gives
$$
    \mathcal F^y=E_y+e^{-P}(f_{\rm lap})_*\mathcal F^y,
    \quad E_y=\sum_z A_z(f_z)_*\mathcal F^z,
    \quad f_{\rm lap}(B)=y-e^{-P}(y-B).                           \tag{11}
$$
Every finite incoming word to $z$ followed by its path to $y$
is simple, since no earlier state can already be on the cycle.
Thus the support of $E_y$ also lies in $[0,(1-\eta)y]$ by (6)
applied to those finite words before taking limits.

The same side branches partition $C$ up to its cycle. From (7),
$$
       \left(B\mapsto\log\frac y{y-B}\bmod P\right)_*
                       \frac{dE_y(B)}{y-B}=\nu\mu_y.              \tag{12}
$$
Indeed $y-f_z(B)=A_z(z-B)$, and the angle of any start reaching
$z$ increases by $\log(y/(A_z z))$ when its target is changed
to $y$ along that path. Each side contributes its own share
of the limiting angle measure, since there are only finitely
many sides.

Expand (11) geometrically in finite measures. For $B$ in the
support of $E_y$ let $\alpha=\log(y/(y-B))\le H$. At
$0<\delta<\eta y$ we have $r>H$. The contribution to the
slope, relative to $dE_y(B)/(y-B)$, is
$$
        \sum_{m\ge0:\,\alpha+mP\ge r} e^{r-\alpha-mP}
             =\frac{e^{-((\alpha-r)\bmod P)}}{1-e^{-P}}.
$$
Apply (12) to obtain (1). Continuity follows from absence of
atoms, also clear from (12) and (5), and (2) by direct integration.
The kernel as a function of $r$ has derivative equal to itself
between jumps, with a downward jump of size one at $\theta$.
This proves (3). The positivity of $d_C$ follows from the
central arrivals of Transfer (8) as in Center §3. This finishes
the proof.

## Checks and scope

[check_diagonal.py](check_diagonal.py) checks finite incoming words,
the first-minimum partition, (10) at finite depth, and the lap
kernel. The analytic and limiting assertions are written arguments,
without a formalization. The sharp lower bound in (4), and
uniform control as periodic targets or their periods vary, are
separate questions.

[trace]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[nine]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/NINE.md
