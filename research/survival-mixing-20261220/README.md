# Mixing after survival in the shortcut Collatz map

**20 December 2026 · PROPOSED research for review. Collatz remains open.** Start with [Predict](PREDICT.md) for the probability statement, [Sandwich](SANDWICH.md) for the count, or [Pairs](PAIRS.md) for a deterministic test. The estimates below are written arguments. The three Lean files cover specific finite steps. No priority or independent review of this packet or the other research branches is claimed.

## Where the randomness is

Use $T(2z)=z,\ T(2z+1)=3z+2$ and count an odd departure by $T^i x\bmod2=1$. Work below $2^n$, with leading zeros allowed. The first $n$ successive shortcut parities already specify the entire launch. Knowing all of them makes the future deterministic.

Take a uniform launch from $G_n$, strict growth above the launch through dates $1,\ldots,n$, or from $A_n$, imposing in addition that no smaller positive integer ever reaches $T^n x$. Keep the parity tape except for orientations of mixed pairs in the interval between about $n/3$ and $n/2$, retaining every pair sum. Give this information to an observer. There are no additional input digits above the horizon.

| Question | Proposed answer | Place to review |
|---|---|---|
| Can we couple the next $s$ parities and the top $b$ input bits to fresh coins independently of the coarse record? | Yes with failure $O_A(n^{-A})$ for every fixed $A$ when $s,b=O(\log n)$. One may also retain logarithmically many low trits with their actual law. | [Log](LOG.md) and [Scales](SCALES.md) |
| How far does a coupling work if we allow a vanishing fraction of errors? | Every $s\to\infty$, $s=o(n)$. Even with feedback and extra log-sized leading and ternary records, optimal exact guessing has probability $2^{-s+o(s)}$. | [Predict](PREDICT.md) and [Long](LONG.md) |
| What if the observer actually toggles one bit in the middle of a survivor? | With overwhelming probability all interior edits simultaneously release a fair empirical parity tape after the edit, jointly independent in fixed word frequencies of the original biased tape. | [Flip](FLIP.md) |
| How many still survive after $k$ extra steps? | For sublinear diverging $k$ the extra cost relative to the bit horizon is between $0.05004447\ldots$ and $0.10128516\ldots$ bits per step up to $o(1)$. The lower cost is attained for logarithmic $k$. | [Sandwich](SANDWICH.md) |
| Can two adjacent inverse optimizers both keep winning this long? | Yes for exponentially many pairs, even with the larger mapping to the smaller by one odd return. Their optimization over odd depths is distinct from $A_n$. | [Pairs](PAIRS.md) |
| Is there a test on a single hypothetical escape? | There is a sufficient condition using the minima of equal-time classes and a convergent sum. Its simultaneous size and residue hypothesis is unproved. | [Escape](ESCAPE.md) |

The empirical product in Flip concerns uniformly scanned dates within one pair of finite trajectories. Predict concerns conditional distributions across launches. Neither assertion says that a specified positive integer emits independent bits.

## Proof dependencies and audit priorities

1. [The initial note](Collatz-Mixing-After-Survival.md) defines the score, parity coordinates, endpoint phase, record and tilted experiment. It is retained for its derivations and finite census. Its fixed-length statements are superseded by Log. In particular the original discussion of other branches is historical.
2. Scales compares two entry counts into the **same** frozen sequence of pair sums. The key step pins both the date and the count of a transition. Log uses this to find a window whose orientations can be hidden even when the smaller-ancestor test is retained. Check the separate cases in Log §3, especially the comparisons with a long first segment of low score.
3. Long uses disjoint windows of small integer carries to control Fourier mass. Check the order of conditioning in §§4–5. Predict takes an average of record-wise maxima and then constructs sequential coins. The estimate is insufficient for pointwise control at every record.
4. Sandwich uses the transfer to a fair reference suffix only on events that retain a **terminal** portion of the first word. Earlier aligned competitors are excluded before the binary horizon by positive mismatch drift. Section 7 passes to an actual least ancestor and removes the deadline. The proof for the longer range only needs the finite-valuation occupation and prediction argument in Flip §5, not its stationary entropy argument.
5. Pairs uses Sandwich with two input biases and a raised lower bound for short incoming histories. Check (10)–(11) there. On the arithmetic side the signed trajectory must reach $-1$ before its first $R$ steps are over or at their end. This forces another admissible deletion. The permanent application in Escape replaces the finite lower bound by a summable tail.

For the $A_n$ accuracy in Log, the external research inputs are the proposed bit-horizon count and tail bound of [PR 248, Tail](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md). The sublinear cost estimates of Sandwich (1) and the finite pair construction include their own counting arguments. The external arithmetic input to the mixing estimates is the [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2). Thresholds are ineffective. The individual notes pin the sources of the coupling, entropy, packing and winner arguments.

## What remains open

* Closing the difference between the two exponential costs requires a lower bound on favorable upward deviations of the continuation, or a different way of producing longer survivors. An upper bound on the best predictability of a random word gives no lower bound on any one rare favorable event.
* To exclude the smallest failing integer, one would want a strong bound on the probability of a very long all-zero input prefix under weak growth and least ancestry. Under the ideal uniform bound the required horizon is about $19.98$ times the available bit length. See [the initial note §5](Collatz-Mixing-After-Survival.md). The small-linear-fraction bound in Long is far from that range.
* The simultaneous bit-flip law says what a typical **rare survivor** looks like. A permanent exception can still lie inside the discarded set. For a component-sensitive comparison on ordinary unconditioned inputs see instead the proposed [PR 250 fixed-shift law](https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/ORDINARY.md) and [PR 251 local law](https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/LOCAL_LAW.md). Those leading constants still involve the unknown component masses.

## Replays

Run from this directory, with assertions enabled. Lean 4.24.0 uses only Std here. Local runs used Python 3.12.16 and GCC 14.2.0.

```sh
lean Separation.lean
lean Incoming.lean
lean Signed.lean
python3 -B check_scales.py
python3 -B check_long.py
python3 -B check_pairs.py
python3 -B edit_sample.py > /tmp/survival-edits.txt
cmp edit_sample.txt /tmp/survival-edits.txt
g++ -O3 -std=c++17 survivor.cpp -o /tmp/survival-census
/tmp/survival-census > /tmp/survival-census.txt
cmp census.txt /tmp/survival-census.txt
```

| File | Scope of the local check |
|---|---|
| [Separation.lean](Separation.lean) | Shared arithmetic centers and incompatible shifts in Scales |
| [Incoming.lean](Incoming.lean) | Strict growth of the selected minimum and the late-arrival reduction in Sandwich |
| [Signed.lean](Signed.lean) | Signed alignment and the forced visit to magnitude one given the cross-multiplied bound in Pairs and Escape |
| [check_scales.py](check_scales.py) | 27,904 phase differences and 2,833,292 synthetic boundary comparisons |
| [check_long.py](check_long.py) | 51,200 carry records, 65 rational weighted tests and 6,957 aligned trials |
| [check_pairs.py](check_pairs.py) | 198 small optimizer checks and 337 qualifying pairs compared with a separate optimizer |
| [edit_sample.py](edit_sample.py) | Seeded fixed-count sample at 84, 569 and 1,054 bits. Reproduced [edit_sample.txt](edit_sample.txt) exactly |
| [survivor.cpp](survivor.cpp) | Exhaustive launches below $2^{25}$. Reproduced [census.txt](census.txt) exactly |

The printed Lean dependencies are subsets of propext, Classical.choice and Quot.sound. These finite steps and replays do not certify the analytic arguments, the proposed inputs on other branches, or an all-time solution.
