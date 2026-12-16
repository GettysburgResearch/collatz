# Arithmetic tests for a single positive Collatz orbit

**Exploratory research. Collatz remains OPEN.** We use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\) and the odd return map \(2^{a_i}x_{i+1}=3x_i+1\) with odd positive states. Results in these notes are proposed deductions. The external statements in [the MIT report](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html) are treated as inputs, with their hypotheses identified in each argument. We have not rerun the external Lean projects.

## The strongest square-class result

For each fixed positive odd launch X, the [product of any one, two or three prefix offsets](offsets/TRIPLES.md) at distinct positive dates through a latest date N has squarefree part at least \(2^{\eta_X N}\) once N is large, for some \(\eta_X>0\). There is no growth restriction. The proposed proof combines the pair estimate below with truncated Vojta. On an exceptional curve it finds polynomials vanishing together at a rational parameter. At that parameter the triple product after normalization is negative, yet on the actual points it is positive. This rules out a constant times a polynomial square.

For a related estimate on two sampled dates see [Regular](offsets/REGULAR.md). That argument uses the real limit of the normalized states of an escape. It controls repeated prime factors in a larger set of labels, with a condition on the sampled dates.

## A test on every pair of offsets

Let \(2^{A_j}x_j=3^j X+C_j\), where \(X=x_0\) and \(A_j\) counts the halvings through j odd steps. Our [strongest pair estimate](offsets/DISTANCE.md) gives, with an absolute \(\delta>0\),
\[
 \sum_{p:\ v_p(C_j)\not\equiv v_p(C_l)\ (\mathrm{mod}\ k)}\log_2 p
       \ge \delta l
 \quad(1\le j<l,\ 1+\log_2 X\le\delta l,\ k\ge2).
\]
This uses rational abc and the effective Subspace Theorem in degree at most two. For squares it means that the squarefree part of \(C_jC_l\) is exponentially large. A [rational variant](words/REFINEMENT.md) gives an explicit cutoff for exact equality of classes. Both are written proofs. [Frames.lean](offsets/Frames.lean) verifies the numerical margins and local polynomial identities in the first proof.

[Power classes of the offset](offsets/CLASSES.md) uses rational abc twice, once on an individual prefix and again on the interval between two matching classes. At all sufficiently late dates from each fixed launch a square class occurs at most twice. For every higher power a class occurs at most once. The proof permits unbounded individual valuations. [The Lean proof](offsets/Conclusion.lean) takes the classical abc statement as a hypothesis and proves the eventual multiplicity bounds from the path equations. No step yet forces a repeated class on a hypothetical escaping trajectory or nontrivial cycle.

## Other tests on an individual orbit

[Parity word complexity](words/SIMPLEX.md) uses EffectiveSubspace from the [parent project](https://math.mit.edu/~drew/alpoge-anon-claude/index.html). An ordinary escape would require at least a constant times \(n\log\log\log n\) different binary blocks of length \(n\) for every sufficiently large \(n\). The argument uses a finite prefix, with an explicit though impractical threshold. High complexity is compatible with a bias toward odd steps. The proof is written mathematics.

[Private primes](offsets/PRIVATE.md) addresses larger products. Assuming rational abc, for any fixed number of tested dates with subexponential endpoint heights, the last offset has a prime occurring exactly once and missing from all the other offsets. The argument separates small rational approximations to ratios of dates from exact rational powers. The finite inequality (1) is elementary.

[Power classes of actual states](states/INCIDENCES.md) uses uniform bounds on rational points. On any positive-density sample of a simple odd trajectory of length N and linear total clock, the number of square classes is at least a constant times \(N^{4/7}\). The estimate also holds on one primitive period. See [elliptic twists](states/TWISTS.md) for the product of three states and [prime coordinates](states/CODES.md) for elementary bounds. These are written proofs. None gives an incompatible upper bound on the number of classes.

[Longer walks](states/HIGH_POWERS.md) use a [higher abc argument](states/HIGHER_ABC.md) to give almost linear growth in the number of classes for large exponents. [The floor argument](states/FLOORS.md) treats all exponents when the log heights of the sampled states are bounded by a fixed multiple of the log of N times the minimum of the segment.

## What transfers between launches

[Matching finite prime records](sieve/TARGETS.md) combines a [large-prime argument](sieve/CLUSTERS.md) using truncated Vojta with earlier local mixing and first-arrival inputs. Even extensive agreement of prime data and initial parities can be arranged on paths to different prescribed targets. The conclusion is about existence of other launches. [Joint trajectory estimates](sieve/TRAJECTORIES.md) track divisibility at many dates.

[Separated powers of three](bands/BANDS.md) uses the rational effective Subspace Theorem for a mean-square bound on terminal parity correlations under several translations. An average over translations leaves the statistic at one specified translation open.

[Specified translations](bands/OFFSETS.md) gives a separate proposed proof for fixed numbers of affine images using a full binary period. A critical unresolved issue is replacing the uniform input over that period by a much shorter interval of ordinary starts.

[Exact intercepts](inverse/CONTACTS.md) gives an elementary necessary condition for escape. In every sufficiently large octave there would have to be a target with many inverse words sharing exactly the same large dyadic intercept. A stronger quantitative version uses a prescribed-target merger estimate. The matching upper estimate that could exclude escape is open.

## Reproduction

Use Lean 4.26.0 and mathlib at `2df2f0150c275ad53cb3c90f7c98ec15a56a1a67`. With that project's Lean environment active, run these commands in this directory.

```bash
sh offsets/check.sh
lean -DwarningAsError=true bands/Bands.lean
lean -DwarningAsError=true sieve/Replay.lean
python -B bands/check_bands.py
python -B bands/check_offsets.py
python -B inverse/check_contacts.py --max-y 2000000 --forward-y 10000 --arms 20
python -B sieve/examples.py
```

The auxiliary Lean files check the indicated finite reductions. The Python scripts replay bounded examples and include floating-point comparisons where indicated. These checks do not verify the written asymptotic results or the external theorems.
