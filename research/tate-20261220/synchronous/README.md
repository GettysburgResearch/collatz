# Permanent minima and long finite survival

**20 December 2026. PROPOSED research for review. Collatz remains open.**
Use $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd ones.
Write $E_t=T^t$ and $Q_t$ for the number of odd departures.

## Main results

**[Explicit long blocks](MERSENNE.md).** For every $m\ge3$ an explicitly
selected $k\in[3m,4m]$ gives a $k$-bit start $2^k-1$ passing all three
tests below through $t=k+m\ge5k/4$. Varying the odd part of $y+1$
gives exponentially many distinct starts passing at least $10/9$ of
their own bit length. Both constructions are checked in Lean, with
no mixing assumption.

* Every step stays strictly above the launch $y$.
* No smaller positive integer reaches $E_t(y)$ by the same deadline.
* At that endpoint, $y$, the intervening doublings and its first unit
  odd predecessor each minimize the score on their respective clocks.

**[Why those minima matter](RUN.md).** A unit is a positive integer
coprime to three. For a given endpoint and time minimize
$L_t(x)=3^{Q_t(x)}x$ over all unit launches reaching it at that time.
The competitor may use arbitrarily many odd steps within the clock.
A permanent start wins at every date on its own path. The following
two statements are equivalent, as checked in [Neighbors.lean](Neighbors.lean).

1. Some positive integer never reaches 1.
2. There are an odd $y>2$ and a gap $b\in\{2,3,4\}$ for which
   $y,2y,\ldots,2^{b-1}y,(2^by-1)/3$ are all permanent, with the
   last launch odd and greater than $y$.

The equivalence concerns the third test alone. It does not assert that
a least permanent exception also has every property of the least
ordinary counterexample. The finite family passes the first two tests
in addition to the third.

**[Conditional population result](DENSITY.md).** With the proposed
estimates from #248 and #252, a positive fraction of strict growth
survivors pass the simultaneous comparison and ordinary least ancestry
with **unlimited** incoming time. This holds in each prescribed input
leading cell and continuation word of sufficiently small combined
linear length. This is a separate written argument. The conjecture
is not used as an input. The main external dependencies for review
are the reciprocal floor estimate, the localization of the deletion,
the relative mixing for the incoming table and the long survivor tail.

## Proof guide

| Read | What to check |
|---|---|
| [Clock](CLOCK.md) | Exact incoming optimizer and a restriction on skips. This continues [alignment](../winners/ALIGN.md) after removing its count cap. |
| [Tail](TAIL.md) and [Existence](EXISTENCE.md) | Uniform summable tail on simple segments, stabilization in each synchronous class and the exact reduction to 1 and 2. |
| [Run](RUN.md) and [Lift](LIFT.md) | Adjacent permanent optimizers under failure and the four-launch promotion for residue 5. |
| [Bridge](BRIDGE.md) | Signed suffix criterion, imported signed lemma from #252 and a deterministic trit obstruction to later arrivals. |
| [Late](LATE.md) | Least ancestry through the clock and a computer-assisted trit sieve for every fixed extra cutoff. |
| [Mersenne](MERSENNE.md) | Explicit family without the population estimates. The last section separates the tests on a 15-bit example. |
| [Density](DENSITY.md) | Conditional count with the unlimited ancestry flag and prescribed bits. |

## Reproduce

Use Lean 4.24.0 and a compiled [mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7)
at that revision. From the parent directory of this note with the
matching Lean executable on PATH, run the following with MATHLIB
set to that checkout's absolute path. Python needs only its standard
library. Keep assertions enabled.

```bash
export LEAN_PATH="$(cd "$MATHLIB" && lake env printenv LEAN_PATH)"
bash synchronous/check.sh
```

The script compiles the prior alignment file and all twelve Lean
files here into a fresh temporary directory, then runs four finite
replays. The main declarations are *existsPermanent*, *failureIffRun*,
*isolate*, *extraOdds*, *longBlocks* and *manyBlocks*. Check the printed
axiom lists. The proofs use standard Lean axioms. The population
estimates and the sieve count are outside those declarations.

## What remains

The open implication is to force the loss of at least one member of
every candidate run at **some** finite time. A fixed short multiple
of the input length is a constrained way to try to force loss.
The construction gives specific cases where such a bound fails.
A concrete alternative is to control the first change of optimizer
*after* the initial odd run, when the normalized suffix error in
[Bridge](BRIDGE.md) can grow. Any argument relying on a uniformly
short incoming deadline also has to handle the later rivals in
[Late](LATE.md).
