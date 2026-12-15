# Amplifying extra cycles in a narrow band of odd counts

**PROPOSED written theorem, source-qualified.** At one date
in an ordinary octave, a strict majority of even departures
detects the total mass in cycles. A band **just inside**
that majority detects extra cycles with a uniform gain
proportional to their periods, however small their individual
densities. Both observations use only one odd count per
sample, without looking at the endpoint. We do not prove the
bounds on this histogram needed to exclude an extra cycle
or an escaping start.

We use [RECORD_CONES (1)–(3),(5) and §1][R] with its
research inputs. For related observations see the single
parity test of [UNWEIGHTED][U], the speed mixture of
[SLOPES](../coordinator/SLOPES.md), and the neighboring
endpoint formulas of [CROSSOVER](CROSSOVER.md).

## 1. Statistics

Let $T(2x)=x$, $T(2x+1)=3x+2$. For a uniform integer
a in $[2^n,2^{n+1})$, count the number $Q_L(a)$ of odd
departures in the first L steps. Set
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 L=\lfloor n/\mu\rfloor,\quad Z_n=L/2-Q_L(a).
$$
Take **any** $w_n\to\infty$ with $w_n=o(\sqrt n)$, for
instance $w_n=\lceil\log_2(n+1)\rceil$. Define
$$
      B_n=2\Pr\{Z_n>0\},\qquad
      J_n=\sqrt{\frac{\pi}{2\mu}}\,
                \frac{\sqrt n}{w_n}\Pr\{w_n<Z_n<2w_n\}.
$$
For a cyclic component C let $p_C$ be its ordinary
density, $d_C$ its shortcut period and $q_C$ its number
of odd departures in one period. Write
$$
          r_C=\frac{1-\gamma q_C/d_C}{\mu}.
$$
The standard cycle has $r_C=1$. On any other cycle
$0<r_C<1/2$ by the lap identity and $q_C/d_C>22/35$
in [RECORD_CONES §1][R]. Let e be the ordinary density
of escaping starts. We have
$$
 \boxed{\begin{aligned}
     B_n&\longrightarrow 1-e=\sum_{C\ \mathrm{cyclic}}p_C,\\
     J_n&\longrightarrow \sum_{C\ \mathrm{cyclic}} p_C/r_C,\\
     \lim_n(J_n-B_n)&\ \gg\
                      \sum_{C\ \mathrm{extra\ cycle}}d_C .
 \end{aligned}}                                                     \tag{1}
$$
Infinite limits are allowed. The constant is absolute under
the stated inputs. Thus the existence of even one extra
cycle forces a **uniform positive gap** in the third line.
In particular

* $\limsup B_n=1$ exactly when all trajectories are bounded.
* $\liminf J_n<\infty$ exactly when there are only finitely
  many cycles.
* $\liminf(J_n-B_n)\le0$ exactly when there is no extra
  cycle, even allowing escapes.

Also, with $\Phi$ the standard normal distribution function,
for every $b\ge0$ we have
$$
 \boxed{\displaystyle
  G(b)=\lim_n\Pr\{Z_n>b\sqrt n\}
         =\sum_{C\ \mathrm{cyclic}}p_C\,
                          \Phi(-2\sqrt\mu\,b/r_C).}                 \tag{2}
$$
Thus for any single fixed $b>0$, $G(b)\ge\Phi(-2\sqrt\mu\,b)$
would prove universal convergence. The difference from the
right hand benchmark in the presence of failure is at
least $(\Phi(-2\sqrt\mu\,b)-\Phi(-4\sqrt\mu\,b))$ times
the full failure density. The new feature of (1) is the
strength of the narrow-band response even for a tiny cycle
basin.

## 2. First-entry clocks

Write $S_t=t-\gamma Q_t$ and $D_t=22t-35Q_t$. On every
simple segment, including the path up to first entry to a
cycle,
$$
      S_t(a)=\log_2 a-\log_2 T^t a+
             \sum_{\substack{i<t\\T^i a\ \mathrm{odd}}}
                     \log_2(1+1/(3T^i a)) ,
$$
where the last sum is bounded by an **absolute** constant
by the packing estimate of [RECORD_CONES §1][R]. In
particular $S_t(a)\le n+O(1)$ on all simple paths.

Fix a cycle and let $\tau$ be the first visit time to it.
Write $\mathcal R_z$ for the strict record cone at $z\ge3$
from [RECORD_CONES][R], consisting of starts reaching z
with score $D_t$ strictly exceeding every earlier score.
Off the cycle, among dates **strictly before** $\tau$ take
the first maximum of $D_t$, with state z. This partitions
the basin off the cycle into full cones $\mathcal R_z$.
Indeed the available z are precisely the off-cycle states
leading to the cycle with $D_j(z)\le0$ for $0<j<\tau(z)$.
The trajectory reaching such a z cannot have visited
the cycle earlier, and the strict prefix then makes z
the selected maximum. All selected z are at least three.
Let $l_z=\tau(z)$. The entrance time on the cone is
$t+l_z$ for its strict duration t.

As in [CROSSOVER §2](CROSSOVER.md), for some absolute
$\xi<1$ there are $O_C(2^{\xi u})$ selected z in
$[2^u,2^{u+1})$. Indeed for $m=u-O_C(1)>0$ they cannot
enter the fixed cycle through date m by halving. Their
first m parities must have at least $22m/35$ ones and
each word fixes a residue modulo $2^m$. The binomial tail
gives the bound. By [RECORD_CONES (3)][R] each cone has
natural density $a_z=\lambda_z/(z\mu\ln 2)$ in its notation
and count through X bounded by $O(X/z)$. Thus
$\sum_z a_z=p_C$ with a summable majorant.

On this basin, in the sense of subprobabilities of mass
$p_C$, the law of
$$
                         (\tau-n/\mu)/\sqrt n
$$
converges to $p_C$ times the centered normal law of
standard deviation $\gamma/(2\mu^{3/2})$. Indeed on each
cone use the Gaussian assertion of [RECORD_CONES (3)][R]
at both ends of the octave. Each fixed $l_z$ and the
fixed shifts in the centering are harmless, and the
summable bound removes the truncation in z. The same
Gaussian limit, now multiplied by the visit-set density,
holds for first visits to a fixed site y on an escaping
ray by the identical first-maximum argument. There all pre-visit states are
at least three, the site never repeats, and each selected
cone again occurs in full.

## 3. The broad lower half of the histogram

At L observe the identity
$$
                     \gamma Z_n=S_L(a)-n+O(1).
$$
In a fixed cyclic component after first entry,
$$
                   S_L(a)-n=\mu r_C(L-\tau)+O_C(1)
                                      \qquad(L\ge\tau).            \tag{3}
$$
Indeed $S_\tau(a)-n=O_C(1)$ by the simple path estimate
and the bounded entry state. Then use full laps and a
bounded final segment. For $L<\tau$ the simple path
estimate applies all the way to L. Moreover if
$\tau-L\to\infty$ then $T^L a\to\infty$ since every
fixed finite set in the basin has bounded first-entry
times. In this case $S_L-n\to-\infty$. The probability
of $\tau$ in any fixed-width strip about L tends to
zero by §2. This proves the cyclic contribution in
(2), including $b=0$.

For an escaping component choose a fixed site on a ray
whose visit set covers all but arbitrarily small density
in the component as in [LAGS §3](LAGS.md). This selection
also follows by the tight finite list of failure roots
in [RECORD_CONES (3),(5)][R], advancing along the ray
beyond the meetings with the retained roots. On that
visit set the probability of the visit within a fixed
distance of L tends to zero by §2. A visit far after L
forces $T^L a$ large as before. A visit far before L
does the same by escape along the fixed ray. Hence
$S_L-n\to-\infty$ in probability there by simplicity.
Remove the omitted components using the summable
failure decomposition in [RECORD_CONES (5)][R]. This
proves (2) and the first line of (1).


## 4. A local clock estimate for intervals of arbitrary diverging length

For fixed C and any interval $I_n$ of length $M_n\to\infty$
lying within $o(\sqrt n)$ of $n/\mu$, we claim
$$
 \Pr\{a\in C,\ \tau\in I_n\}
     =\frac{M_n}{\sqrt n}
         \left(\frac{\mu}{\gamma}\sqrt{\frac{2\mu}{\pi}}\,p_C
                                                        +o(1)\right).
                                                                    \tag{4}
$$
A central limit theorem by itself would be insufficient.

Fix a selected z. With j odds in t strict steps put
$$
    s=t-\gamma j+\log_2 z-n,\qquad
    u=\frac{a}{z2^t3^{-j}},\qquad
    F(s,u)=2^s u\,\mathbf1_{\{1\le 2^s u<2\}} .
$$
The contribution to the octave probability at duration t
is precisely
$$
       \frac1z\sum_j V_z(t,j;F(s,\cdot)),                           \tag{5}
$$
where $V_z$ gives each source weight $z/a$ as in
[RECORD_CONES (2)][R]. Here $c_0\le u\le1$ uniformly by
its §1. Only a bounded range of s matters, with absolutely
boundedly many j per t.

For $t\in I_n-l_z$ and bounded s, Stirling's formula
gives $\sqrt n\,2^{-t}\binom tj\to\sqrt{2\mu/\pi}$
uniformly since $j-t/2=o(\sqrt n)$. Sandwich F by
continuous nonnegative envelopes, uniformly Lipschitz
for each fixed smoothing width, supported on a common
bounded range of s. For example sandwich the indicator
of $[1,2)$ by linear ramps of width $\epsilon$ in
$2^su$ and keep the prefactor. Use the uniform error
$O_\epsilon(t^{-1})$ of [RECORD_CONES (2)][R] with
these envelopes, extending them from $[c_0,1]$ in the
u variable. Thus after multiplication by $\sqrt n$ we
use the limiting measure $\eta_z$ there in (5) with
the Stirling factor. For each envelope its sum over
integer j is a continuous $\gamma$-periodic function
of $t+\log_2 z-n$, after integration against $\eta_z$.
The relevant j are inside $[0,t]$ for large n. By
irrationality of $\gamma$ this function averages to
its period mean over the consecutive dates of
$I_n-l_z$, uniformly in the starting phase. This
follows at once by trigonometric approximation and
the finite geometric sum.

Let the envelope width decrease. The limiting mean of
the periodization for each u is
$$
        \gamma^{-1}\int_{\mathbb R}F(s,u)\,ds
                                        =\frac1{\gamma\ln 2}.
$$
This change of variable also shows directly that the
envelope gap tends to zero uniformly in u. Since the
mass of $\eta_z$ is $\lambda_z$, the single-cone
coefficient in (4) is
$$
             \frac{\lambda_z}{z\gamma\ln 2}
                 \sqrt{\frac{2\mu}{\pi}}
           = a_z\frac{\mu}{\gamma}\sqrt{\frac{2\mu}{\pi}} .
$$

To sum uniformly even over roots with arbitrarily large
$l_z$, split at $z=2^{n/2}$. The larger roots cost
$O_C(2^{-(1-\xi)n/2})$ by §2. Below this cutoff
$t\ge n/2$ for any actual arrival at z from our octave, by
halving. Bounding the mark by two in (5) on its bounded
s range and applying [RECORD_CONES (2)][R] with the
constant test gives a bound $O(1/(z\sqrt n))$ at each
such t. There are at most $M_n+2$ dates whatever the
shift. The summable majorant proves (4).

## 5. Period amplification

The band $w_n<Z_n<2w_n$ forces a cycle entry by L for
all sufficiently large n, **uniformly over all starts**,
by the absolute bound on $S_L-n$ for simple paths.
On each fixed cycle (3) sandwiches its condition between
intervals in the variable $L-\tau$ with endpoints
$$
              \frac{\gamma w_n}{\mu r_C}+O_C(1),
                  \qquad \frac{2\gamma w_n}{\mu r_C}+O_C(1).
$$
Equation (4) therefore gives contribution $p_C/r_C$
to the limit of $J_n$ from this component.

For any extra cycle the exact lap correction gives
$$
    \mu d_C r_C
         =\sum_{x\ \mathrm{odd\ on\ cycle}}\log_2(1+1/(3x))
                       \asymp\sum_{x\ \mathrm{odd\ on\ cycle}}1/x .
$$
For each such x there is an odd unit y **off the cycle**
with
$$
           y=(2^k x-1)/3,\qquad 1\le k\le6.
$$
Indeed x is prime to three since an odd update enters
the units and every later update stays there. The six
powers give all six units modulo nine after multiplication
by x. Two give residues four and seven, hence odd unit
predecessors y. Both have next odd state x, and only
one odd predecessor can belong to the cycle. The chosen
y is at least three since the cycle is nonstandard.

The strict cones at the chosen y for distinct x are
disjoint. After visiting one such y the next odd state
is already on the cycle, so a second off-cycle odd
choice is impossible. By the uniform lower bound
in [RECORD_CONES (1),(3)][R] we obtain
$$
                p_C\gg\sum_y 1/y\gg
                    \sum_{x\ \mathrm{odd\ on\ cycle}}1/x
                         \asymp d_C r_C .                         \tag{6}
$$
All constants are independent of the cycle. Consequently
$p_C(1/r_C-1)\gg d_C$ since $r_C<1/2$.

For finitely many cycles, the individual limits sum
directly since escaping paths cannot contribute to the
band. For infinitely many cycles, any finite collection
gives a lower bound for the lower limit. By (6) those
bounds diverge. This proves all of (1).

## 6. Recovering the speed distribution

The lower tail (2) identifies the mass at each distinct
$r_C$ even if several cycles have the same speed. Indeed
for any positive integer j,
$$
 \frac{\int_0^\infty b^{j-1}G(b)\,db}
      {\int_0^\infty b^{j-1}\Phi(-2\sqrt\mu\,b)\,db}
                   =\sum_{C\ \mathrm{cyclic}}p_C r_C^j .
$$
This follows by nonnegativity and scaling. Assign escapes
speed zero and take the zeroth moment to be one. The
moments determine the probability measure on $[0,1]$
by polynomial approximation, with the speed-one mass
given directly by the limit as j increases. None of
these deductions requires an odd frequency on a divergent
trajectory.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[U]: https://github.com/GettysburgResearch/collatz/blob/174d09eee6a73d09ee99c0317519acf9d4cb7086/research/delayed-parity-20261212/local/UNWEIGHTED.md


## 7. Even one exact count detects infinitely many cycles

Let $k_n\to\infty$ be integers with $k_n=o(\sqrt n)$.
For a concrete example take $k_n=\lceil\log_2(n+1)\rceil$.
Then the single number
$$
        P_n=\sqrt n\,\Pr\{Q_L(a)=\lfloor L/2\rfloor-k_n\}
$$
is bounded if there are only finitely many cycles, and
**tends to infinity** if there are infinitely many. This
also holds with a sufficiently large fixed integer k in
place of $k_n$. The argument for the band in §4 used
averaging of a phase over consecutive dates. Here the
phase is sampled at a spacing equal to the **correction
in one lap**, which is small for all but finitely many
cycles.

Let $P_{n,C}$ restrict this statistic to a fixed cycle
basin C, without renormalizing. Set
$$
           h_C=d_C-\gamma q_C=\mu r_C d_C .
$$
We prove
$$
 \begin{split}
       \limsup_n P_{n,C}&\ll p_C/r_C
                                    &&\text{for all C},\\
       \liminf_n P_{n,C}&\gg p_C/r_C
                                    &&\text{when }h_C\le 1/4.
 \end{split}                                                       \tag{7}
$$
The constants are absolute. First $h_C$ is uniformly
bounded, and $h_C\to0$ as the cycle minimum tends to
infinity. Indeed use the single-lap identity of §5 and
the simple-path packing in [RECORD_CONES §1][R]. On the
distinct cycle sites there are $O(Y^\xi)$ visits below
Y for some $\xi<1$. Summing reciprocals dyadically from
the minimum m gives $O(m^{\xi-1})$. Thus only finitely
many cycles can miss the lower estimate of (7).

Put $q=\lfloor L/2\rfloor-k_n$ and $b=L-\gamma q-n$,
so $b=\gamma k_n+O(1)$. As in §5 the event forces cycle
entry by L. Fix a cone at z in §2 and write the time
spent after entry as $r d_C+\phi$ with $r\ge0$ and
$0\le\phi<d_C$ both integral. The record duration t and
grade j at z are forced by
$$
         t=L-l_z-\phi-rd_C,\qquad
         j=q-Q_{l_z+\phi}(z)-r q_C.
$$
Conversely these cells for possible t and j contribute
in full to the octave statistic after the octave cut.
Each admissible pair $(r,\phi)$ gives a different t.
The parameter from (5) obeys
$$
 \boxed{\displaystyle
        s=b+\log_2 z-S_{l_z+\phi}(z)-r h_C .}                      \tag{8}
$$
The path up to $l_z+\phi$ is simple. Consequently
$\log_2 z-S_{l_z+\phi}(z)$ is the log of a cycle site
less a uniformly bounded nonnegative correction. In
particular it has an **absolute** lower bound.

Fix z and $\phi$. All r yielding s in the support range
of (5) have $r=o(\sqrt n)$, so their t and j are valid
and the Stirling estimate of §4 applies for large n.
The number of r involved is $O(1/h_C)$ since $h_C$ is
bounded above. As in §4, in the sum (5) restricted to
these specified cells one may sandwich the cutoff by
Lipschitz envelopes. After scaling by $\sqrt n$, integrate
against $\eta_z$ with prefactor $\sqrt{2\mu/\pi}/z$
and a total $o(1)$ error for fixed z and C.

For the upper bound take a bounded upper envelope
supported on a fixed enlargement of the s range. This
bounds the upper limit for one phase by $O(a_z/h_C)$.
For the lower bound use a continuous Lipschitz minorant
of F equal to one on
$$
                     1/8\le s+\log_2 u\le7/8
$$
and zero off $0<s+\log_2 u<1$, with values in $[0,1]$.
For each $c_0\le u\le1$, (8) starts above this interval
at $r=0$ for large n and advances downwards by $h_C$
per lap. If $h_C\le1/4$, at least a constant times
$1/h_C$ values of r lie in the interval, uniformly in
the initial phase and u. This proves the corresponding
lower limit $\gg a_z/h_C$. The same reasoning holds for
constant k large enough to put the initial value above
the interval by the absolute lower bound following (8)
and to force cycle entry.

Sum over $d_C$ phases. For the upper bound the truncation
in z is justified exactly as in §4. Above $2^{n/2}$ the
tail is exponentially small. Below that cutoff, at most
$O(d_C/h_C)$ cells per z can contribute, each at most
$O(1/(z\sqrt n))$ before scaling. For the lower bound
exhaust finite collections of cones. This proves (7).
For finitely many cycles the first bound suffices since
there is no contribution from escaping trajectories.
For infinitely many cycles combine the lower estimate
with (6) on finite collections, then let their total
period grow without bound. No averaging in n or in
the measured grade was needed.

