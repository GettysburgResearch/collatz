# Prime polynomial sampling and trace tests for ordinary orbits

**PROPOSED research, open conjecture.** All four directories use the
shortcut map $T(2u)=u,\ T(2u+1)=3u+2$ on positive integers.
Some calculations pass to the successive odd states. A date in
shortcut time and the index of an odd state are different.

## Three tests for the same obstruction

1. **A single ordinary start.** Take a random date before n and a
   random field element z of degree k over the binary field.
   [Point, §§1–2](Point.md) gives a lower bound for the probability
   that the absolute trace of $z^{T^i x}+z$ is one. For any
   $k=k_n\to\infty$ the probability tends to zero on every orbit
   reaching 1 and has lower limit at least
   $(2\log_3 2-1)/6>0.0436$ on every other orbit. The proof combines
   the separation of short returns and a three-input test of
   additivity. An upper bound strictly below this threshold along a
   subsequence **for each x** would suffice. None is known here.
2. **All words, no launch parameter.** For every binary word of
   length n containing k ones, start at zero and apply the affine
   steps for its prescribed parities modulo $3^k$, using inverse
   two. Let r be the least positive final representative. Maximize
   $k-\lfloor\log_3 r\rfloor$ over these words to give $D_n$.
   [Radial, §§5–6](../lichtman-orbit/RADIAL.md) shows that an
   upper density of at least $10^{-4}$ for the dates with
   $D_{n+8}-D_n\le4$ would imply full convergence. The finite
   verification through $2^{20}$ is used. Establishing that
   density is open. The same extremal sequence gives a natural
   boundary if one orbit escapes.
3. **A positive inverse moment.** [Short words](../lichtman-sieve/SHORT_WORDS.md)
   uses two clocks on the same list of gap words. The longer
   cutoff tends to the sum of inverse powers over failing odd
   starts. An additional comparison separates escape from extra
   cycles and gives a finite sufficient test for an actual extra
   cycle. No word certifying one is known. The upper error bounds
   are one-sided. They do not show that the mass tends to zero.

## Where the twin-prime result enters

[Twins, §§1–2](Twins.md) uses the actual large odd-field asymptotic
from [Lichtman, Theorem 1](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
A fourth moment over all shifts equals a difference of two averages
of *squared pair counts*. Thus no four-prime asymptotic is needed.
This transfers [an odd-count test](NoEndpoints.md) on ordinary
integers to irreducible pairs with $O(N^{-2})$ mean squared error
on the square roots. The odd-count test uses the signed-source
bounds of PR 237. It removes the terminal value and permits an
arbitrarily slowly increasing modulus.

[Twins, §3](Twins.md) and [Masks](Masks.md) keep all the digits in
ordinary place value. They also use the digital sieve and counted
merger inputs in PR 238. Multiplication by powers of two generates
carries which separate arbitrary ternary digit characters. For most
specified shifts the two component labels then have asymptotically
product law under twin sampling. Three points on the same affine
line have this property after averaging the shift. The conditional
meeting probability at the critical time is asymptotically
$\frac14\sum_C d_C^2/p_C$ over periodic components, with $d_C$
their densities and $p_C$ their primitive shortcut periods.
The estimate does not supply the required value $1/8$.

## How the binary experiments compare different paths

* [Short](Short.md) and [Three](Three.md) pass from modular rotations
  to rational identities. [Contacts](Contacts.md) turns a lifted
  relation into a genuine ordinary descent. It does not force the
  comparisons needed for the lift.
* [Systems](../lichtman-tensor/Systems.md) handles arbitrarily many
  polynomial equations in fixed dimension, including the obstruction
  from fractional powers. [Coincidences](../lichtman-tensor/Coincidences.md)
  removes launch heights by using three consecutive shifts. With
  [Point, §3](Point.md) even one common random shift and one random
  field point give a constant detection probability at two parity
  disagreements. No inconsistency follows from one disagreement.
* [Tail](../lichtman-tensor/TAIL.md) gives constraints on cycles
  concentrated near their least state. The conclusion forcing a
  positive fraction above 3.516 times the minimum uses a lower bound
  on the period exponent. The bound on the **combined** period defect
  in [Short words, §7](../lichtman-sieve/SHORT_WORDS.md) is independent
  of this assumption and applies above its explicit height floor.

## Verification boundary

The Lean files formalize the specific finite lemmas named near them.
The lifting, spectral limits, estimates from other PRs and all
applications of the external asymptotic require mathematical review.
No argument infers a statement about all positive starts from
an experiment on a finite box. The [source and replay record](../../reports/lichtman-dec13/INTAKE.md)
identifies the inputs and the tested tree.
