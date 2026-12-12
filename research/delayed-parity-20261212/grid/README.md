# Ordinary binary runs, delayed parity disagreements and moving dyadic supports

## Ordinary positive odd trajectories

**PROPOSED written results.** Here \(2^{a_i}x_{i+1}=3x_i+1\)
on odd states and \(\gamma=\log_2 3\).

* [G23](FULL_DIGITS.md) bounds the number of all maximal
  binary runs of length at least \(\delta\log_2 x_i\) on a
  simple path of N odd states by
  \[
   (1-\delta)\left(\log_3 x_0+
        (1-1/\gamma)\#\{i<N-1:a_i=1\}\right)+o_\delta(N).
  \]
  This uses the full digits with no growth-rate hypothesis.
  In particular, on any fixed nonrepeating positive odd orbit,
  at least \(1/\gamma\) of the dates in lower density have no
  such run for each fixed \(0<\delta<1\). The proof tracks
  real rational centers across components of the orbit above
  varying height levels.
* [G24](RATIONAL_BLOCKS.md) treats both bases 2 and 3. On every
  nonrepeating positive odd orbit, for fixed \(\delta>0\) and
  arbitrarily small \(\epsilon>0\), some \(\eta>0\) gives lower
  density at least
  \(1-(1-\delta)(\gamma-1/\gamma)-\epsilon\) of dates on which
  **every** contiguous block of length \(l\ge\delta\log_b x_i\)
  in **either** base \(b=2,3\) has no rational approximation of
  denominator at most \(x_i^\eta\) within \(b^{-l}\), reading
  the block as fractional digits. This includes avoiding small
  periods throughout both entire expansions.
* [G25](SUSTAINED.md) strengthens G23 and G24 by charging only
  the positive variation of \(\log_3 x_i\) sampled at suitable
  intervals. It also bounds the frequency by the positive
  growth rates of components of any limiting empirical law
  of the halving exponents. If \(\log x_i\) is asymptotic to
  a nondecreasing sublinear function, long blocks matching
  rational digits with denominators \(x_i^{o(1)}\) have zero
  density in both bases.
* [G21 and G22](RECTANGLE.md) give the sharp bound
  \((1-\delta)L/\gamma+o(L)\) on the total number of runs
  of length at least \(\delta L\) in the first L binary digits
  of each of at most CL odd states above \(2^L\), for any
  fixed C. On every nonrepeating trajectory the longest run
  in the first \(\lfloor\log_2 i\rfloor\) digits is \(o(\log i)\)
  in density. The note gives sharp exponential counts when the
  starting octave leaves L spare bits after fixing the halving
  word.
* [G19 and G20](LONG_RUNS.md) use a triangular board with
  roughly \(\gamma i\) leading digits on row i of m.
  Up to the date when the accumulated halving exponents exceed
  \(\lfloor\log_2 x_0\rfloor\), runs of length at least
  \(\delta\gamma m\) cover at most half the board asymptotically.
  The note gives the sharp curve and a real analogue of the
  arithmetic realization and counting theorem below.

These proofs use the classical rational S-adic Subspace Theorem.
Their thresholds are ineffective. They restrict possible escapes
and finite ordinary paths without excluding either an escape or
a nontrivial cycle.

Run `python -OB check_runs.py` here to check exact corrected
mantissas for prescribed halving words, rational block witnesses
and separation of neighboring centers. The bounded replay includes
four-step words with exponents from one through four and the first
eight odd states from each odd start below 128. One run gave

~~~text
prescribed-clock rows 3840
binary block witnesses 21452 ternary 2830 neighboring distinct centers 3496
~~~

This checks finite identities only. The rank and asymptotic
arguments are written proofs.

## Simultaneous equations on two ordinary paths

**[G26](SHORT_PERIODS.md), PROPOSED.** Take any two positive
odd paths of \(N\ge s^\epsilon\) states all at least s.
For any single complex polynomial of bounded degree without
linear factors, chosen even after seeing both paths, the number
of paired dates in \([s,Cs]^2\) on that curve is
\(O(Ns^{-\xi})\) for some \(\xi>0\) at fixed degree,
\(\epsilon>0\) and \(C>1\). A power saving also holds for
the union of the nonlinear irreducible integer equations with
coefficients at most \(s^\kappa\) for sufficiently small
\(\kappa>0\). On a primitive cycle with minimum s this holds
for every shift with no restriction on period or spread.
Section 5 widens the range in both estimates to
\(X_iY_i\le s^{3-\tau}\) for any fixed \(0<\tau<1\).
The proof uses finite Diophantine type of \(\log_2 3\),
Hermite interpolation and integer determinants. Its large-gcd
corollary retains the additional inputs of
[THIN_CURVES](../cycles/THIN_CURVES.md).

## Pairs of Haar parity tapes

**PROPOSED written results.** Use \(T(2u)=u,\ T(2u+1)=3u+2\),
and draw \(x\) with Haar binary law. For an integer displacement
\(h=2^a g>0\), \(g\) odd, let \(H_n\) be the expected absolute
difference of the two odd counts from \(x,x+h\) in \(n\) steps,
and \(V_n\) their expected Hamming distance. They first disagree
at date \(a\), counting dates from zero.

* [G12 and G13](CROSSOVER.md) identify the exact limiting minima
  of \(H_{a+k}/\sqrt{k/\pi}\) and \(V_{a+k}/(k/2)\) over odd g
  when \(k/\sqrt a\to c\in(0,\infty)\).
  Write \(Z\sim N(0,1/(4c^2)),\ \gamma=\log_2 3\).
  Each minimum tends to
  \[
   1-\max_Q\int_0^1 w(t)
        \Pr(Q-t/2<Z<Q+(1/\gamma-1/2)t)\,dt ,
  \]
  with \(w_H(t)=1/(2\sqrt t)\) and
  \(w_V(t)=(2/\pi)\sqrt{(1-t)/t}\).
  The extremizers require \(g3^q\) to have a signed residue
  of subexponential size modulo \(2^{k-o(k)}\), for
  \(q=a/2+kQ+o(k)\) near the unique optimizing center.
  The two centers satisfy \(0<Q_{w_V}<Q_{w_H}\).
  The proof combines a cumulative budget for dyadic residues,
  a heat equation bound on the limiting martingale, and a
  Gaussian interval inequality.
* [G14 and G15](ABSORPTION.md) give the full joint process at
  this crossover. The normalized count gap follows Brownian
  motion of variance rate one half. On certain intervals
  determined by the limiting shared grade and the narrow
  dyadic residues of \(g3^q\), it freezes on first hitting
  zero until the end of the interval. Only finitely many such
  intervals occur almost surely. G15 computes them explicitly
  for sparse sums of rational powers of two and three with
  fixed-prime or small coefficients. An extension to
  coefficients of small radical uses the conditional tangent
  input. [REALIZATION](../gates/REALIZATION.md) characterizes
  all attainable patterns and counts the shifts giving each.
* [G18](DEVIATIONS.md) and [VARIANCE](../gates/VARIANCE.md)
  give exact exponential counts for fixed deficits in the two
  ratios. Among families of \(2^{(1-m+o(1))k}\) odd shifts
  modulo \(2^k\), the sharp absolute-gap deficit requires a
  single triangle occupying the final fraction m of the
  time range. The sharp Hamming deficit requires one occupying
  the initial fraction m. For \(0<m<1\) simultaneous deficits
  at these thresholds cost strictly more in the exponent.
* [G16 and G17](EFFECTIVE.md) give a quantitative clock estimate
  and a separate conditional effectivity result. At dates with
  unequal counts the empirical distribution of paired d-letter
  words, with mass normalized by the full length N, differs
  from uniform of the same mass by expected total variation
  \(O(\sqrt{d\log\log N/\log N})\). Assuming the effective
  logarithmic tangent input of [TANGENT](../cycles/TANGENT.md)
  gives algorithms for constants in G1 and convergence
  thresholds in the G3 moment estimates and G12 minima.
* [G3 and G4](RELEASE.md) give the sharp uniform time scale for
  independent Brownian fluctuations after the common prefix.
  At every growing \(k=o(\sqrt a)\), uniformly in the odd part,
  \(H_{a+k}\sim\sqrt{k/\pi}\) and \(V_{a+k}\sim k/2\).
  At any fixed positive multiple of \(\sqrt a\), suitable choices
  of the odd part give strict deficits. Above this scale the ratios
  can even tend to zero. The arithmetic step bounds how often
  \(g3^q\) lies near a multiple of \(2^p\) over long intervals of
  exponents, uniformly in \(g\).
* [G1 and G2](DEFECT_CAPACITY.md) give two-sided order for both
  statistics at **every** \(n,h\) from the carry dates of the
  rounded sequence \(h(3/4)^j\). The capacity formula for the
  infinite-horizon \(H\) is already in PR 232 CARRIES. Here each
  interval has a precise start and is cut at the observation date.
  In particular the finite first steps and the entire Hamming sum
  are included. G2 bounds the remaining launch mass deep in a
  carry-free interval.
* [G5](ORIENTATION.md) bounds the simultaneous count fluctuation
  weighted by the absolute gap. This removes the logarithmic factor
  even for the full two-count lattice in [FUSION](../probe/FUSION.md)
  via the ineffective input of G1.

The proofs cite proposed inputs at the exact pins in the notes.
There is no Lean formalization here. The classical lower and
diffusion estimates invoke the p-adic Subspace Theorem and are
ineffective. G12–G14, G16 and G18 require no December 11 preprint.
The first pointwise obstacle is that the common low prefix is
sampled, making its grade binomial. No analogous averaging over
the prescribed prefix of a fixed ordinary input has been established.
These estimates do not rule out ordinary escape or cycles.

### Other input laws

[G10 and G11](BIASED_RELEASE.md) concern random shortcut parity
tapes. For iid input of any fixed nondegenerate bias other than
one half, the two tapes after the shared prefix have the empirical
joint word law of the given input and a fresh independent fair tape
as a and k both tend to infinity, with no relative size restriction.
For stationary ergodic positive-entropy sources with conditional
bias uniformly on one side of one half, the note classifies aligned
polynomial observations. Actual meetings give copies. Other classes
are independent fair tapes. The inputs include proposed results of
PRs 233 and 234 at the specified pins.

### Finite diagnostics

Run `python -OB check_cone.py` for the exact rational certificate
in CROSSOVER §5. All 31 intervals passed, with minimum squared
ratio rounded down to three decimals equal to 1.190.

Run from this directory with Python 3.11 or later using
`python -OB check_capacity.py`. The script checks integer carry identities
and the drift and Hamming identities on small complete binary
cubes. It computes the deterministic capacities in floating
point with a checked equilibrium residual. For long isolated
carries it checks the arithmetic of the vertical line used in
the finite lower bound. One run gave the following results.

~~~text
horizon-shift pairs 20480 active 18434
sample H/capacity range 0.853553 1.466797
sample V/Abel range 0.63481 1.0
isolated lines 85 odd release dates 34 grade checks 3805
~~~

These sample ranges do not bound the asymptotic constants.

## Moving dyadic supports

For these results apply arbitrary words of affine branches
\(F_b(x)=(3^b x+b)/2\). Write \(C_w\) for the slope,
\(D(y)=\sup\{C_w:y\in F_w\mathbb Z_3\}\), and \(D_k\) for
the same maximum up to length k. Put
\(\rho=\tfrac34\log3-\log2\), with natural logs.

* [G6](MAXIMAL_GAIN.md) gives an exact \(c_*A^{-2}\) tail
  equivalent for D in ternary Haar measure and a Gaussian
  transition for \(D_k\) on odd dyadic labels \(y=m/2^k\)
  in \([Y,8Y)\). The count with \(D_k(y)>bY\) is
  \(O_b(2^k/Y)\) for every \(b>0\). With **unrestricted** D,
  this bound for positive labels and every b is equivalent to
  boundedness of all positive orbits. Even \(Y=k\) suffices.
  No negative-orbit hypothesis is needed for this criterion.
* [G7](MOVING_TAIL.md) and [G9](FASTER_TAIL.md) count distinct
  outputs of exact denominator \(2^n\) above \(e^{\alpha n}\)
  from any fixed finite set of nonnegative seeds in exactly
  n steps. This is also the count for arbitrary lengths from
  an ordinary start with bounded orbit, using the whole finite
  orbit as seed set. For \(0<\alpha<\rho\) the equivalent is
  \[
       \frac{2^ne^{-\alpha n}}
           {4\rho\sqrt{\pi n(1-\alpha/\rho)}}.
  \]
  At \(\alpha=\rho\) the factor \(n^{-1/2}\) changes to
  \(n^{-1/4}\) with an explicit constant. Above it the count
  has a binomial large-deviation rate with a periodic profile
  up to the fastest possible exponential rate. The new input
  is a stretched exponential estimate for collisions of
  histories with distinct final bits at high output.
  G7 invokes PR 232 DYADIC_CORES with its dependencies.
* [G8](TENSOR_GRID.md), conditional on the pinned OpenAI
  preprint #0, gives a sharp asymptotic cost for representing
  equality of outputs on this grid, allowing simultaneous
  norm and divisibility errors. It also explains why the
  adelic comparison in #1 holds for every arbitrary partition
  of the history registers on this encoding. No part of G1–G7
  or G9 requires either preprint.

The first unresolved step here is a positive-label upper bound
once inverse words go beyond the denominator depth, equivalently
controlling ordinary sources beyond a fixed finite set.

Run `python -OB check_moving.py` for exact integer and rational
diagnostics. It compares inverse recursion with enumeration of
ternary cylinders and checks discrepancy bounds on finite signed
grids. It also checks the least-representative rule for distinct
outputs and affine comparison identities on actual collisions.
A run gave the following counts.

~~~text
maximal-gain residue tests 88572 signed grid tests 60
canonical prefix tests 30800 primitive collision pairs 267 unequal lengths 103 zero K tests 357
~~~

All are finite checks. In particular the small examples exercise
the identities in the collision proof at smaller cutoffs than the
asymptotic argument uses.
