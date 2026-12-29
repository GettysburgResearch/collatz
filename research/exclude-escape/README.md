# Ordinary Collatz corrections and the escape question

**Explore · PROPOSED written results, with source-qualified
dependencies. The conjecture remains open.** The shortcut is
$T(2v)=v$, $T(2v+1)=3v+2$ on positive integers. A component
consists of starts eventually meeting the same trajectory,
possibly at different dates. An escaping component has a
nonrepeating common future tending to infinity. None of
these arguments excludes such a component or a new cycle.

For any fixed odd target b prime to three, count the steps
$\ell_b(x)$ and odd departures $q_b(x)$ up to its first
visit. On those visits take the base-two log residual
$$
    z_b(x)=\log_2 x+(\log_2 3)q_b(x)-\ell_b(x).
$$
Write $\lambda_b$ for its natural limiting measure without
normalizing the mass of visits. The closed set $K_b$ uses
**all** such starts, including exceptional ones. For
escaping x put
$$
   U(x)=\prod_{y\ {\rm odd\ on\ trajectory\ of}\ x}
                   \frac{3y}{3y+1},\qquad P(x)=x/U(x).
$$
On a visit to an escaping b,
$\log_2 U(x)=z_b(x)-\log_2 P(b)$. The notes on real laws
apply in particular to the ordinary basin of 1, whether
or not it exhausts the positive integers.

## Where to start

* [Envelope](Envelope.md) gives an integral test on all
  small scales. With $n=\log_2(1/r)$ the lower limit
  of $\lambda(B(z,r))/(r\sqrt n\,\psi(n))$ is zero or
  infinity almost surely according as $\sum_k\psi(2^k)$
  diverges or converges, for positive nonincreasing $\psi$.
  At almost every point all tangents are multiples of
  Lebesgue measure, although the law is singular.
  Section 6 also bounds the largest gaps inside a typical
  ball. [Packing](Packing.md) gives the resulting exact
  zero or infinity test for packing measure of the **whole**
  closed set.
* [Radial](Radial.md) identifies the process of ordinary
  local masses over changing resolutions with a common
  three-dimensional Bessel limit. The envelope proof does
  not infer shrinking-amplitude events from this limit.
* [Shape](Shape.md) and [Endset](Endset.md) identify the
  real neighborhood overlap uniformly over moving shifts.
  Moving a single target set by $r^\alpha$ for fixed
  $0<\alpha<1$ retains the limiting fraction
  $(4/\pi)\arctan\sqrt\alpha$. The component version
  allows both unions of escaping components to vary.
* [Differentials](Differentials.md) gives a necessary
  derivative condition for a smooth map of the positive
  coordinates $2^{z_b}$ to land in another closed residual
  set on positive ordinary mass. Only slopes in
  $G=2^{\mathbb Z}3^{\mathbb Z}$ or zero are possible
  almost everywhere on that overlap.
* [Constant](Constant.md) identifies a scalar term
  sensitive to every escaping component. [Intervals](Intervals.md)
  and [Rounding](Rounding.md) impose constraints on the
  exceptional endpoint $U=1$, where a typical-point
  assertion need not apply.

## Dependencies and independent entry points

Each manuscript specifies its source inputs and their
scope. Relative references to [Inverse](../adversarial/Inverse.md)
and [Resonance](../adversarial/Resonance.md) are to the
companion work in this pass. Earlier source files are linked
by commit in the individual notes.

### Ternary probabilities and ordinary representatives

1. [Crossings](Crossings.md) is a direct first-passage
   comparison on each trit cylinder with simultaneous
   time and odd-count deadlines. It defines the backward
   gap notation. Its auxiliary probabilities are not
   natural densities of counterexamples.
2. [Intervals](Intervals.md) uses the restricted inverse
   mass bounds and ordinary diagonal identities from
   Transfer, Profile, Diagonal and Flux. It assigns a
   definite amount of input mass in each correction
   interval on an actual path.
3. [Rounding](Rounding.md) needs the incoming flow of
   Flux. Either of two weighted parity statistics converges
   precisely when $P(x)-x\to\infty$ along the odd states
   of the escaping ray. It does not require an exponential
   growth assumption.
4. [Representatives](Representatives.md) uses Transfer,
   Profile and Diagonal to compare the ordinary incoming
   trit density with its periodic truncations off a
   power-sparse set. [Constant](Constant.md) applies this
   and the earlier nonlinear flux law. The full ordinary
   sum satisfies $J(t)-\nu t\to-1/9$ minus the number of
   escaping components, allowing $-\infty$, with
   $\nu=\log 2-\frac12\log 3$ in natural logs.

### Slopes and exact overlaps

1. [Spectral](Spectral.md) analyzes the orthogonal
   expansion of a terminal grade test over short time
   intervals of a coalescing Brownian system.
   [Separation](Separation.md) supplies the arithmetic
   comparison using the Subspace Theorem.
   [Slopes](Slopes.md) combines the two with the earlier
   Flow, Curves, short paths and ordinary mark results.
   It gives independence at irrational slopes of finite
   irrationality exponent, and a subsequence at each
   irrational slope. Full moving positive slopes are
   treated in the companion Inverse and Resonance.
2. [Mutual](Mutual.md) uses Slopes, Maxwell, Coalescence
   and Gauge to describe the common part of any two
   translated first-hit measures by the **actual** visits
   to both with the given displacement. Flux gives the
   component extension.
3. [Fans](Fans.md) extends Resonance to finite lists on
   two arms. [Shape](Shape.md) uses these comparisons,
   Mutual, Content, Octave, Maxwell and the two-point
   inverse calculation of Spectral §2. [Endset](Endset.md)
   adds Moving and Flux for the entire escaping set.
4. [Localized](Localized.md) adapts ordinary clock
   comparison and reciprocal multiplicity bounds to disjoint
   buffered sets. [Differentials](Differentials.md) uses
   those estimates with Slopes, Inverse and Resonance.
   A scale may depend on the source point, so a fixed-scale
   asymptotic by itself is insufficient.

### Local geometry

1. [Radial](Radial.md) gives an alternative proof in the
   unwrapped coordinate, jointly with the sampled point,
   by inserting particles at different dates on one
   calendar. It uses Coalescence and Maxwell, the common
   bin argument of Fans §4 for one family, and the inverse
   pair calculation of Spectral §2. [Palm][palm] and
   [Track][track] already give the process at ordinary
   targets modulo one, including a tightness proof without
   high moments and the packing conclusion at
   $\psi=1$. The earlier stationary random-point results
   are also cited in Radial.
2. [Envelope](Envelope.md) uses Content and Maxwell, the
   Gauge and Transfer substitutions on successive height
   levels, and the Mixed families merger estimate. Read
   §2 for the simultaneous approximation, §3 for exiting
   dyadic children and §6 for tiny intervals. The proof
   allows arbitrary delays after a visit to a fixed finite
   floor. Flux and Mutual are used for component statements.
3. [Packing](Packing.md) takes the lower-envelope test from
   Envelope and the uniform neighborhood upper bound from
   Content or Endset. Its summable half controls the whole
   compact set, and its divergent half applies to every
   subset of positive outer measure.

## Limits of the arguments

An escaping ray has $U\to1$. High precision at an ordinary
sampled correction leaves out the possibility of a
prescribed exceptional endpoint, even if the observations
are simultaneous on all scales almost everywhere. Uniform
content of the entire closed set counts escaping density
but does not determine it independently.
 Likewise,
the periodic tables of Constant have the formal constant
$-1/9$, but that calculation cannot yet control the
ordinary sum at the needed accuracy. A direct estimate
$J(t)\ge\nu t-1/9-o(1)$ independent of the nonlinear flux
balance would suffice to exclude every escaping component.

## Finite controls

From this directory run each of the eight
`check_*.py` scripts with Python 3.9 or later, assertions
enabled. The checks cover specific inverse lists, replacement
intervals, rounded moment identities, periodic tables,
clock matches, overlap integrals, delayed launches, binary
records, mergers and disjoint arrival tests. The quadratures
and floating evaluations are numerical. The associated
notes specify the evidence and bounds of each test.
Neither these checks nor repository validation verify the
asymptotic arguments.

[palm]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/PALM.md
[track]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/TRACK.md
