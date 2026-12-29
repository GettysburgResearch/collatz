# Distinct clocks for the same residue class

**Explore · PROPOSED, source-qualified.** All starts of the main
experiment and all the tested visits are ordinary positive integers.
Signed auxiliary trajectories will give positive mass
at each of **three different linear first-visit times** on a single
progression, for each fixed unit target. Here unit means prime
to three. This gives near-linear launch sizes for a family of
moduli beyond the fixed-prime-support case of
[Progressions][progress], and illustrates a limitation of
universal time predictions. It does not prove convergence of
any prescribed ray.

The inputs are [Separated][sep], with its path and arithmetic
inputs, and [Reference][ref], [Single][single], [Angular][angular]
and [Renewal][renew]. These are proposed research results. We give
the sign and joint-limit changes below. No hypothesis on which
cycles or escapes exist is needed.

## 1. Three late visits

Use binary logarithms, $\gamma=\log 3$, $\mu=1-\gamma/2$, and
$T(x)=(3^e x+e)/2$ with $e=x\bmod 2$ also on signed integers.
Write $Q_t$ for the odd departures before date $t$, and $\tau_y$
for first visit to $y$, with infinity on a miss. Let $p_y$ be
the natural density of visits to $y$ on the half-line of its sign,
ordered by absolute value.

Choose fixed $M>1/\mu$ and integers $m/n\to M$. Let $Z$ be
uniform on the integers in $[2^n,2^{n+1})$. For any bounded
integer $r$ put
$$
               X=(2^m-1)Z+r.
$$
For each of the following choices, let $C$ denote the event
$\tau_{-b}(r-Z)\le m$, and $\lambda$ the indicated odd fraction.

| $b$ | cycle of magnitudes | $\lambda$ |
|---|---|---|
| 1 | $1$ | $1$ |
| 5 | $5,7,10$ | $2/3$ |
| 17 | $17,25,37,55,82,41,61,91,136,68,34$ | $7/11$ |

For every fixed positive unit $y$, put
$$
 j=\frac{n}{2\mu}+\lambda(m-n/\mu),\qquad
 t=m+\frac{n+\gamma j}{\mu},\qquad
 c_\lambda=\frac{1-\gamma\lambda}{\mu}.
$$
Then
$$
 \begin{aligned}
 \Pr(C,\ \tau_y(X)<\infty)&\to p_{-b}p_y>0,\\
 \left.\frac{\tau_y(X)-t}{\sqrt n}\ \right|\
       C,\ \tau_y(X)<\infty
   &\Longrightarrow
        \mathcal N\left(0,\frac{\gamma^2}{4\mu^3}
          \left[c_\lambda^2+1+\gamma\lim j/n\right]\right).
 \end{aligned}                                                    \tag{1}
$$
The three events $C$ are disjoint. Their centers differ by
linear amounts since
$$
   t-\frac{n+m}{\mu}
        =\frac{\gamma}{\mu}(\lambda-1/2)(m-n/\mu)>0 .
$$
Other routes may contribute. Even the latest of these windows
alone rules out time tightness about $\log X/\mu$ at scale
$o(n)$ on arbitrary progressions with a polynomial number of
terms. Choosing $M$ sufficiently large gives, for every
$\epsilon>0$, positive starts
$X<(2^m-1)^{1+\epsilon}$ in the residue $r$ reaching **any
one fixed** positive unit $y$, for every sufficiently large
$m$. The three constructions work for the same $m,n,y,r$.

## 2. Signed single-arm inputs

For positive magnitudes the companion rule for negative inputs
is $S(x)=-T(-x)=(3^e x-e)/2$. For this rule use the following
changes to Renewal.

* In §§1–2 replace the intercept numerator $D(w)$ by $-D(w)$.
  This conjugates the nonconstant Fourier factor, preserving
  its estimates. The parity bijection and the cardinality bounds
  on the absolute correction do not change. In (5) the edge
  uncertainty is now at the lower end for the full block and
  within the same two-sided strip at a cut for a partial block.
  Nonnegative starts stay nonnegative. The sampler keeps the
  low trits of $-2^{-l}D(w)$.
* In §§3–3.1 the block lengths, counts, and heights have the
  same estimates. For the lower bound on a first-visit time,
  replace the use of nonnegative corrections. On the event
  $\max_{i\le n/\mu}|Q_i-i/2|\le L\sqrt n$ from (7a), the
  absolute correction at any of those dates is at most
  $(1+n/\mu)2^{2\gamma L\sqrt n}$, by summing the suffix
  multipliers. For times at most $n/\mu-K\sqrt n$ and starts
  in the octave the linear term is at least
  $2^{(\mu K-\gamma L)\sqrt n}$. Choose $K$ sufficiently
  large after $L$. The upper bound on the first visit on hits
  still follows from finite-set arrival. This proves the same
  two-sided tightness of time and grade at scale $\sqrt n$.
* In §§4–6 reflect the low-trit law. Its comparisons, the
  binomial inputs, and the height alignment are unchanged.
  The use of invariance before a short block works because
  $S(x)\ge x/2$ for positive $x$. Thus the ordinary means
  exist. [Angular §5][angular] supplies [Single (3)][single]
  for the negative rule.

* In §7 use the translated estimate (14) for $S$, as derived
  in Angular §5, with weight $3\,1_{\{x=1\bmod3\}}-1$.
  The odd predecessor is $(2x+1)/3$. In the record row ending
  at $v>0$ with weight $1/R$, $R=2^t3^{-q}$, the enclosing
  interval is $[Rv,R(v+C_0)]$ by the same absolute suffix
  bound. Its length suffices for the low-score and complete-block
  estimates. Thus the same uniform row convergence holds.
  The validity of each word still prescribes exactly one class
  of $v$ modulo $3^q$, by the reflected numerator, and all
  integral inverse steps preserve positivity. To reach the
  fixed good trit class backwards, take
  $(2^e v+1)/3$ with bounded $e\ge2$ chosen by the order of
  two modulo powers of three. A repeated start in different
  rows would give a return with odd fraction below $11/20$,
  impossible even at $v=1$ since $S^t v\le 3^{Q_t}2^{-t}v$.
  The lower harmonic weight per record start is now
  $1/(R(v+C_0))$, sufficient in the final summation. This
  proves $p_{-v}>0$ for every unit $v$.

On the positive side Renewal §§3,6,7 give the corresponding
inputs, including positivity for units at least three. Visits
to $5$ imply visits to $1,2$, treating the two smaller targets.

## 3. Independent signed arms with fluctuations retained

Here is the form of [Separated][sep] needed below. Use finitely
many arms
$$
 U_i=\sigma_i 3^{a_i} Z+b_i,\qquad
 \sigma_i\in\{-1,1\},\quad a_i\ge0,\quad
 |b_i|\le C3^{a_i},\quad a_i/n\to A_i<\infty
$$
with distinct $A_i$. Use fixed targets $v_i$ of signs
$\sigma_i$. Set $\ell_i=n+\gamma a_i$, $L_i=1+\gamma A_i$.

Restrict to simultaneous visits, with $u_i=\tau_{v_i}(U_i)$,
$q_i=Q_{u_i}(U_i)$. As a subprobability law, jointly in $i$,
$$
 \left(\frac{u_i-\ell_i/\mu}{\sqrt n},
       \frac{q_i-\ell_i/(2\mu)}{\sqrt n}\right)_i
 \Longrightarrow
     \left(\prod_i p_{v_i}\right)
       \operatorname{Law}\left(
            \frac{\gamma}{\mu}W_i,\frac1\mu W_i
                            \right)_i,\qquad
 W_i\ \text{independent}\ \mathcal N(0,L_i/(4\mu)).
                                                                  \tag{2}
$$

### Changes to the path comparison

Work with magnitudes, using $S$ on negative arms. The slopes
in Separated §2 are unchanged. Arbitrary bounded normalized
translations give fixed phases as there. In §3 the marginal
fair-tape law on each short piece is the same for either sign.
For precision, use the same prospective states as in
[Reference §2][ref] for magnitudes. Trajectory errors add
$\sigma_i e/2$ at each step with the same absolute bounds.
For the simultaneous merger within one arm, reflect all
residuals and the common unread binary coordinate if
$\sigma_i=-1$. This gives exactly the positive rule on
signed integers with the same joining cost, as in Angular §5.
Haar measure of the unread coordinate is preserved. Thus the
map comparison within each arm is unchanged. Different arms
use independent limiting records by Separated §2, so no
mixed-sign merger is required. The same argument works on
the shorter intervals allowed in Separated (3). This gives
the joint path theorem, the polynomial additive residuals
and the mean conditional comparison used in Separated §4.
The bound on earlier small states in that section holds
also for negative arms because the polynomial residuals are
negligible compared with the crossing scale below.

### Retaining the centered counts at landing

Take $B=\lfloor\kappa n\rfloor$, $0<\kappa\ll1$. As in
Separated §4, cross just below $2^{B+1}$ using the predictor
$3^{a_i+Q_s}2^{-s}Z$. At crossing date $s$ put $h=Q_s$.
With $v=\log(Z/2^n)$ the date and predicted magnitude are
$$
 s=\lfloor \ell_i+v+\gamma h-B-1\rfloor+1,\qquad
 Y=2^{B+\{v+\gamma(a_i+h)\}}.
$$
Uniformly up to this crossing the predictor differs from the
true linear term by relative $O(2^{-n})$ and at crossing by
$o(1)$ in absolute value. At any earlier date the predictor
was at least $2^{B+1}$. The joint path result therefore gives
on events of arbitrarily high limiting probability the absence
of earlier hits and polynomial errors from $Y$ at crossing.
The centered counts
$$
                         D_i=(h-s/2)/\sqrt n
$$
at the respective crossings tend jointly to independent
normals of variance $(L_i-\kappa)/(4\mu)$, by tightness and
$s/n\to(L_i-\kappa)/\mu$. The same convergence is in mean
conditional distance over the cells in Separated §4. Also,
directly from the crossing formula,
$$
 h=(\ell_i-B)/(2\mu)+\sqrt n D_i/\mu+O(1),
 \qquad s=(\ell_i-B)/\mu+\gamma\sqrt n D_i/\mu+O(1).
                                                                  \tag{3}
$$

We detail why the joint convergence with the mark in (2)
keeps these fluctuations. Truncate standardized counts to a
fixed bounded range and use bins of width $\xi$ there.
Use the entire cell and bin construction of Single §3
separately on each arm. The bounds there are unchanged with
$3^{a_i}$ included in the anchor and the new crossing clock.

More explicitly use the smallest padded $h_0$ of the bin and
the largest prospective $s_0$ over that bin and octave.
The anchor $\lfloor 3^{a_i+h_0}2^{-s_0} Z\rfloor$ has real
span $2^{B-O(\xi\sqrt n+1)}$ up to constants. For a bin the
integer interval in $h$ can be taken directly by (3), with
a bounded padding. Changing to these bins changes assignment
with probability $o(1)$ by the continuous limits. Include
every candidate magnitude within a fixed polynomial error of
$Y$ and the rounded representatives $\lfloor Y\rfloor$.
The first $s_0-s$ steps synchronize their dates by Single
(6). The simultaneous joining in Single (7) gives equality
of states and of **total counts from date zero**, initialized
at $h$, after another $\lfloor B/3\rfloor$ dates. In fact the
adjusted grade in that test is exactly the grade since
launch less $h_0$. The magnitudes remain above the target
through these steps by halving. Thus all candidates in one
good cell and bin agree on the visit mark and, on hits, on
the total first-visit time and count including their
respective $s,h$.

A bad cell costs $O(\xi/\sqrt\kappa)+o(1)$ per bin. Charge it
using the limiting bin probabilities by the mean conditional
comparison, so there is no inverse bin-width loss. With fixed
bins this allows the following replacement in bounded
continuous tests of the marks and scaled first-visit data,
at that error cost plus the discarded tails. Draw independent
normal crossing positions of the stated variances, independent
of $Z$, and round $h$ using (3). Use this $h$ in the exact
crossing formulas to obtain $s$ and $\lfloor Y\rfloor$. For a
cell and bin tuple use its common test value wherever all
its cells are good. Normal draws selecting the same bins give
that value too. The bounded rounding and padding affect
vanishing bin-boundary probabilities.

Given any drawn $h$, the representative $\lfloor Y\rfloor$
has bounded density relative to the ordinary octave of size
$2^B$. Indeed the physical phase $v$ has bounded density for
the real uniform variable, and the discrete version contributes
at most a constant times $2^{-n}$ additional probability per
integer. By §2, on visits the remaining time and grade thus
differ from $B/\mu,B/(2\mu)$ by $O_{\Pr}(\sqrt B)$ in the
unconditional exceptional-probability sense. This error
divided by $\sqrt n$ vanishes as $\kappa\downarrow0$ after
$n\to\infty$.

To retain marks, first test the drawn normals on fixed
rectangles. Approximate the truncated normal densities times
interval indicators by step functions in $L^1$. Each
representative mark is then averaged over an integer
$h$-interval of length comparable to $\sqrt n$, independently
given $v$. By Single (3) these averages converge in circle
$L^2$ to the means in the successive limits $n\to\infty$,
$\kappa\downarrow0$. The estimate is uniform in the shifts
$a_i$ and permits the bounded phase density. Replacing the real
sample by the integer sample costs $O(2^{B-n})$ by counting
jumps for each tuple of rotations. Thus the limits factor with
the restrictions on the drawn normals retained. Taking bin
widths to zero first at fixed $\kappa$ and taking the discarded
tail costs arbitrarily small proves (2) by (3).

## 4. A finite sequence of stages

This general form explains the mechanism in (1). It also
allows any fixed number of successive delays. Fix $d\ge1$,
$0=m_0<m_1<\cdots<m_d$, and integer $h_i\ge0$. The
$m_i/n,h_i/n$ have finite limits. Choose signs $\sigma_i$ with
$\sigma_d=1$, and integer $b_i$ with $|b_i|\le C3^{h_i}$.
Use
$$
        V_i=\sigma_i3^{h_i}Z+b_i,\qquad
        X=\sum_{i=0}^d 2^{m_i} V_i .
$$

For $i<d$ fix a state $v_i$ of sign $\sigma_i$ on a cycle
of odd fraction $\lambda_i$. Let $v_d=y$ be the final fixed
positive unit. Write $\Delta_i=m_{i+1}-m_i$. Define deterministic
real centers in order, starting at $j_0=0$,
$$
 l_i=n+\gamma(h_i+j_i),\qquad
 j_{i+1}=j_i+\frac{l_i}{2\mu}+
                       \lambda_i(\Delta_i-l_i/\mu),\quad i<d .
$$
Use $l_d$ as well. Assume the strict spacing
$$
                 \lim (\Delta_i-l_i/\mu)/n>0
                               \quad\text{for every }i<d .       \tag{4}
$$
In particular $L_i=\lim l_i/n$ are positive. Successive
$h_i+j_i$ increase by at least $l_i/(2\mu)-h_i\ge n/(2\mu)$
for large $n$. The terms $2^{m_i}V_i$ are also strictly
ordered in absolute size by exponential factors. Hence $X$
is positive and stays above the final target through date
$m_d$, by $T^t X\ge2^{-t}X$.

Use $J_i=Q_{m_i}(X)$ and $e_0=0$. At stage $i$ the auxiliary
start is
$$
             U_i=3^{J_i}V_i+e_i .
$$
Require a visit from $U_i$ to $v_i$ by $\Delta_i$ for
$i<d$ and set $e_{i+1}=T^{\Delta_i}U_i$. Finally require
a visit from $U_d$ to $y$. Call this event $E$. The exact
recursion, even before imposing the visit at a stage, is
$$
 T^{m_i}X=e_i+3^{J_i}\sum_{k=i}^d 2^{m_k-m_i}V_k,\qquad
 J_{i+1}=J_i+Q_{\Delta_i}(U_i) .                                \tag{5}
$$

Indeed the later terms preserve the first $\Delta_i$ parity
bits, then are multiplied by $3^{Q_{\Delta_i}}2^{-\Delta_i}$.
On prior successes $e_i$ belongs to a fixed finite set.
In particular $\tau_y(X)=m_d+\tau_y(U_d)$ on $E$.

Take independent normals $W_i$ of variance $L_i/(4\mu)$ and
mean zero. Set $D_0=0$ and
$$
   D_{i+1}=\frac{1-\gamma\lambda_i}{\mu}(D_i+W_i),\quad i<d.
$$
Then
$$
 \begin{aligned}
 \Pr(E)&\to\prod_{i=0}^d p_{v_i}>0,\\
 \left.\left(
    \left(\frac{J_i-j_i}{\sqrt n}\right)_{i=0}^d,\
    \frac{\tau_y(X)-m_d-l_d/\mu}{\sqrt n},\
    \frac{Q_{\tau_y(X)}(X)-j_d-l_d/(2\mu)}{\sqrt n}
                              \right)\right| E
 &\Longrightarrow
   \left((D_i)_{i=0}^d,\frac{\gamma}{\mu}(D_d+W_d),
                                \frac1\mu(D_d+W_d)\right).
 \end{aligned}                                                    \tag{6}
$$
Cycle states are units since any period contains an odd step
and both the odd output and its subsequent halvings are
units. Taking $d=1$, $V_0=r-Z$, $V_1=Z$ gives (1).

## 5. Removing the dependence of a stage on prior grades

The difficulty in applying (2) directly is that the selected
exponents $J_i$ are random and use the **same** $Z$.
Partition each $(J_i-j_i)/\sqrt n$, $i\ge1$, up to a fixed
bound $K$, into finitely many intervals of width at most
$\xi$, with $O_K(1/\xi)$ intervals. In one history fix the
chosen bin at each stage. Write $g_i$ for a representative
integer grade in that bin and $g_0=0$. We may use the least
possible nonnegative integer in the bin, omitting empty bins.

Use the fixed representatives
$$
             \widehat U_i=3^{g_i} V_i .
$$
For each $i<d$ which hits its assigned cycle in time,
the proposed grade at the next stage is
$\widehat J_{i+1}=g_i+Q_{\Delta_i}(\widehat U_i)$.
The proposed terminal clock is $m_d+\tau_y(\widehat U_d)$
and the grade is $g_d+Q_{\tau_y(\widehat U_d)}(\widehat U_d)$.
Only histories where the proposed next grades select precisely
their named bins are counted. This is a sequential procedure,
with one representative selected at each step.

### When all starts in a bin agree

Take $H=\lfloor n/3\rfloor$. Given a stage bin, allow all
its grades $J$ and all the finitely many incoming offsets on
prior successes, together with zero. All these signed starts
are
$$
           3^{J-g_i} Z'+e,\qquad Z'=3^{g_i} V_i .
$$
Here $Z'\bmod 2^H$ is uniform since its slope is odd and
the sample covers complete periods. By the simultaneous
joining estimate of Single (7), with the argument there
applied directly to this affine list, except on an event of
probability $O(\xi)+o(1)$ **every one** joins in state and
adjusted count $J+Q_H$ by $H$. The event depends only on
$Z\bmod 2^H$. The initial grade range is at most
$\xi\sqrt n+1$, residuals are bounded and the list length is
$O(1+\xi\sqrt n)$. Reflection is available as in §3.
No start can visit the assigned state by $H$ because the
magnitudes are $\gg2^n$ and decrease by at most a factor
two per date. Also $H<\Delta_i$ by (4). Agreement therefore
implies equality of the success tests, outputs to the next
stage and final clocks with their representative versions.

### Charging a bad bin only on its selected histories

For each fixed earlier history through the choice of the
stage $i$ bin, the probability of following that history on
successful representatives, conditional on **any**
$Z\bmod 2^H$, is at most
$$
                       C_i\xi^i+o(1).                            \tag{7}
$$
The constant is uniform in the history and $\xi$, with the
limit taken for fixed $K,\xi$. To see this, put
$Z=2^H Z_1+z_0$ for fixed $0\le z_0<2^H$.
On the earlier representatives, the grades $r_a$ through
$H$ are then fixed, and
$$
 T^H\widehat U_a
    =\sigma_a3^{h_a+g_a+r_a} Z_1
          + T^H\!\left(3^{g_a}(\sigma_a3^{h_a}z_0+b_a)\right)
                      \qquad(a<i).
$$
The translation has absolute value $O(3^{h_a+g_a+r_a})$
since the first $H$ parities of its argument are those on
the full arm and the additive correction is at most $3^{r_a}$
in absolute value. The new inputs use $n-H$ free bits. The
adjusted exponents are still linearly separated since
$0\le r_a\le H$ and the original gaps were at least
$n/(2\mu)-O_K(\sqrt n)$.

Apply (2) to the shorter sample, passing to subsequences for
all scaled parameters. On an earlier visit by the deadline,
write $u,q$ for the first-visit time and count **after** $H$.
Then
$$
 \widehat J_{a+1}
     =g_a+r_a+q+\lambda_a(\Delta_a-H-u)+O(1)
$$
by periodicity. Any selected bin forces $q-\lambda_a u$
into an interval of width at most $\xi\sqrt n+O(1)$. We may
discard the deadline restriction for this upper estimate
while retaining the visits and the necessary intervals.

On the visit subprobabilities, the limiting centered variables
at $\sqrt n$ scale are independent normals of positive
variance bounded below uniformly. Indeed
$1-\gamma\lambda_a\ne0$ by irrationality and the new
free-bit ratio is bounded below. Their bounded densities give
(7), even for moving intervals, by taking further subsequences
of the centered interval endpoints in the extended real
line. This proves the claimed uniform estimate.

A first failure of agreement occurs on a history of successful
prior representatives. For one history the bad-bin event at
stage $i$ is measurable on the low bits, so multiply the
bound (7) by its probability $O(\xi)+o(1)$. Summing over
$O_K(\xi^{-i})$ histories gives $O_K(\xi)+o(1)$.
The initial stage already agrees identically. This controls
the total error through all stages before exiting the bounded
ranges. In particular we never condition a simultaneous
merger estimate on a rare grade.

### The limit on fixed histories

Apply (2) on each fixed representative history without low-bit
conditioning. By (4) the earlier deadlines discard vanishing
probability on visits. Write $d_i^*=\lim(g_i-j_i)/\sqrt n$,
taking a subsequence if necessary. On simultaneous visits
the centered proposed grade at the next stage has limit
$$
         \frac{1-\gamma\lambda_i}{\mu}(d_i^*+W_i).
$$
Indeed the proposed grade is
$g_i+q_i+\lambda_i(\Delta_i-u_i)+O(1)$ and the log size
used in (2) is $l_i+\gamma(g_i-j_i)$. The limit of the two
terminal data is given by (6) with $D_d$ replaced by $d_d^*$.
The handling of possibly moving interval endpoints is again
legitimate because the Gaussian innovations have positive
variance.

Each history now has exactly its limit under the recursion
using the chosen bin representatives instead of the incoming
real values, multiplied by the product of the visit densities.
This follows by imposing each bin on the preceding proposed
grade in the independent joint limit. Sum the finite list of
histories. For fixed $K$, the accumulated error between this
rounded recursion and the real recursion driven by the same
normals is $O_d(\xi)$ before truncation, by the fixed affine
coefficients.

Each real noninitial grade has a continuous law. Thus crossing
a truncation boundary merely because of rounding costs $o(1)$
as $\xi\downarrow0$. To bound actual exits, apply the same
history summation through each **first** exit, requiring only
prior successes and the proposal outside the range, and add
the agreement errors already proved. The real Gaussian exit
bound tends to zero as $K\to\infty$. Taking $n\to\infty$,
then $\xi\downarrow0$ and $K\to\infty$ proves (6), and
hence (1).

## 6. Exact checks

Run [check_routes.py](check_routes.py) with Python and assertions
enabled. It checks the cycles, parity and affine stages against
ordinary iteration and first visits to one including exact grades.
For $n=10,m=124,r=-1,0,5$ it checks 989, 991 and 1,092 completed
visits through $-1,-5,-17$ respectively. A three-stage example
checks 32 more. These diagnostics do not test convergence in law.

[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/SINGLE.md
[angular]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[progress]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/excursions/Progressions.md
