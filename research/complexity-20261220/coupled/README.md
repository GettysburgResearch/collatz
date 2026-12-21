# A one-bit change, a possible meeting and what short descent remembers

**PROPOSED research notes.** We sought a strict improvement over the predicted middle-bit change probability for the actual hit-1 label. We found a lag criterion for the shortcut map and a distinction between finite and exact parity constraints on related maps. We did **not** prove the improvement or settle Collatz.

## What the actual map would need

* [LAGS](LAGS.md) gives a test that does not ask whether either input reaches 1. Flip a uniform middle-third bit of a uniform launch in $[2^n,2^{n+1})$. By date $5n$, do the two trajectories meet at some dates, yet **never** at dates within one step of one another? Under the analytic inputs of FLIPS, CLOCKS and PHASE, even subsequential vanishing of this probability is equivalent to Collatz. A positive contribution comes from each other component, including an escape. The ordinary synchronous meeting probability alone need not approach one.
* [ANCESTORS](ANCESTORS.md) studies the full incoming trees at the two initial integers. The bit flip changes the answer to “is there any smaller ancestor?” with limiting probability $2/3$, at every position. Its squared Walsh coefficients have a two-point limiting degree law. Yet even restricting to two launches both having **no** smaller ancestor leaves the generic middle-bit rate and the lag criterion unchanged under the named inputs.
* [LIFTS](LIFTS.md) extends the independence to the complete pair of high-word response tables. [ROWS](ROWS.md) counts endpoints of long paths staying above their launch, with an arbitrary low binary word fixed. The sharp exponential count for linear deadlines uses the rational Subspace Theorem.

## What the descent oracle determines

For each positive integer, the oracle reports whether a strict drop occurs within its binary length. The distinction below concerns the **full table**, including very rare negative answers.

* [THREE](THREE.md) permutes only three odd images. At $1915,1819,1787$ there is an elementary example preserving **every** answer and every indegree while adding a cycle through 1819. Exactly one first-drop record changes. The general construction, conditional on the cited results, also preserves all answers with deadline multipliers from 1 up to any fixed $\Lambda<3.81884\ldots$, all iterate congruences up to any prescribed finite depth and modulus, and all old transitions below any prescribed bound. A positive but arbitrarily small fraction of successes is lost. [SWAP](SWAP.md) gives complementary examples preserving even first-drop records with different tradeoffs.
* [RIGIDITY](RIGIDITY.md) proves an elementary converse under the exact parity permutation property at **all** lengths, unchanged halving on evens and $\limsup |U(v)-T(v)|/v<1/2$. Every different rule U must change at least $c_U n^{-3/2}2^{h_2(1/\log_2 3)n}$ answers in one specified direction on **each** sufficiently large n-bit octave. For bounded perturbations the proof gives explicit scale restrictions and a polynomial construction of one separating launch from a supplied differing transition.

The finite modifications violate exact parity copying. They are counterexamples to inferring a terminal deficit from the preserved properties alone. They are different maps, and rigidity by itself does not bound the terminal disagreement for the original rule.

## Finite replays

Run from this directory using Python 3.

```sh
python -B check_lags.py
python -B check_ancestors.py
python -B check_swap.py
python -B check_rigidity.py
```

These check finite identities, small examples and separating queries. They do not verify the cited analytic hypotheses or prove any asymptotic.
