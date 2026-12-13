# Waiting for independent trajectories to agree

**PROPOSED written theorem.** For the shortcut map T and an
integer $r\ge2$, choose independently $x_1,\ldots,x_r$ uniform
on $1,\ldots,X$. Allow any fixed or X-dependent nonnegative
integer delays $h_i$. Put
$$
   \tau=\inf\{t\ge0:T^{t+h_1}x_1=\dots=T^{t+h_r}x_r\},
$$
using $\infty$ for no agreement. In [LATE](LATE.md) notation let
$$
      t_*=\frac{L}{\mu},\qquad
      s_*=\frac{\gamma}{2\mu}\sqrt{t_*},\qquad
      D_r=\sum_{C\ {\rm periodic}} d_C^r p_C^{1-r}.
$$
Then, uniformly over every finite integer $t\ge0$ and every
choice of delays,
$$
 \boxed{\displaystyle
   \Pr(\tau\le t)=D_r\prod_{i=1}^r
                \Phi\left(\frac{t+h_i-t_*}{s_*}\right)+o(1).}    \tag{1}
$$
In particular $\Pr(\tau<\infty)=D_r+o(1)$, even if some or
all of the delays diverge. Without delays, conditional on
ever agreeing, $(\tau-t_*)/s_*$ tends in law to the maximum
of r independent standard Gaussians. The conditional law is
defined for large X since $d_{\{1,2\}}>0$, writing this index
for the component of that cycle.

* At $r=2$ the limiting probability of ever agreeing
  is at most $1/2$. It is exactly $1/2$ if and only if
  every positive start reaches one.
* If the clocks can be chosen freely **after** seeing
  the inputs, the limiting probability of a common integer
  anywhere on all r paths is instead $\sum_C d_C^r$,
  including escapes.
* A single random start has an asymptotic distribution on
  eventual phases of cycles. Every phase of every cycle in
  component C receives ordinary density $d_C/p_C$.
  On escaping components every individual synchronized
  class has density zero, even uniformly over the classes.

These statements concern independent starts. In particular
they do not describe joint sampling in which the differences
of the inputs are prescribed. Compare [FUSION](../probe/FUSION.md)
and [Paper 124](https://rstation.ai/problems/collatz/papers/124)
for translated starts with a shared binary input.

## Proof

Write $U=\sum_{C\ {\rm periodic}}d_C U_C$ with $U_C$ uniform
on the cycle. By LATE §§2–4, at every date $n\ge L$,
$$
  \sup_y\left|\Pr(T^nx=y)-
                 \Phi\left(\frac{n-t_*}{s_*}\right)U(y)\right|
                          \longrightarrow0                       \tag{2}
$$
uniformly in n. Indeed (11) there treats periodic components.
The signed error on each escaping atom and the maximum
entry of the shorter run both tend uniformly to zero.
Replacing the argument of the normal distribution there
costs $o(1)$, since the two arguments have the same sign
and their ratio tends to one in bounded windows about $t_*$
of width $O(\sqrt L)$. For $0\le n<L$ every point mass is
bounded by the maximum point mass at $\lceil L\rceil$,
by deterministic pushforward. This proves (2) at every date.

Agreement persists at all later dates. For (1) sum the product
of the r independent masses at the dates $t+h_i$. Replace
them one at a time by (2), using one of the other factors
in sum norm, bounded by one, and all the rest in supremum
norm. This gives (1) since $\sum_y U(y)^r=D_r$. At each X
let t tend to infinity, using uniformity. No interchange
with an assumed convergence time bound is required.

There is no positive fixed point, so $p_C\ge2$ for every
cycle. By [TERMINALS §5](../local/TERMINALS.md) the positive
densities $d_C$ sum to one. The standard cycle has positive
density. Thus $D_2\le\tfrac12\sum_C d_C^2\le\tfrac12$ with
equality precisely when there is just the standard
component. No lower bound proving this equality is known.

At $n=\lceil6L\rceil$, LATE §3 gives component probabilities
tending to $(d_C)_C$ in sum norm, including on escaping
components. To spell out the latter point, group (10) there
by C, use the unmarked phase averages, then use the sum-norm
error in (9) and convergence of the grouped coefficients.
The shorter run has exponentially small mass. Since the
component does not change on advancing, this proves the
ordinary component densities, hence the probability with
free clocks by the meeting definition of a component.

On periodic components the probability of being off-cycle
at the same date tends to zero by LATE (11). Label a cycle
by its successive indices modulo its period p. The eventual
phase of a trajectory reaching it is the occupied index
minus the date modulo p. Subtraction rotates the uniform
measure, so the assertion on phases follows. A synchronized
class means equivalence under agreement at some common
date. At fixed X all members in $[1,X]$ of any such class
are at the same point by a sufficiently large common date
depending on the class and X. On escaping components that
point has probability $o(1)$ by the uniformity of (2).
This gives the final density assertion.
