# Mixing after survival in the shortcut Collatz map

**21 December 2026 · PROPOSED research for review. Collatz remains open.** The main statements are written proofs with ineffective thresholds. Seven Lean files cover finite steps only. Start with [the latest pass](LAST.md) for the full future word cutoff and first-passage results, and [Trace](TRACE.md) for the deterministic descent reductions. See [the preceding guide](GUIDE.md) for the low-bit editing threshold, prescribed destinations, approach to the critical order comparison and the joint real and ternary series. See [Late](LATE.md), [Residues](RESIDUES.md), [Packing](PACKING.md) or [Contact](CONTACT.md) for the earlier survival work. No priority or independent certification is claimed.

## Editing one high word

For a typical high word, with $k$ editable bits below it, there is a transition on the square root scale in the bit length $N+1$. When $k=o(\sqrt N)$, all completions typically have a common future by the merger theorem of PR 242. When $k/\sqrt N\to\infty$ and $k=o(N)$, [Switches](SWITCHES.md) proposes that just $k+1$ predetermined completions can reach any fixed finite collection of targets prime to three, choosing separately. [Slabs](SLABS.md) constructs whole intervals sharing a chosen destination and derives the consequence of a hypothetical isolated counterexample. [Order](ORDER.md) describes precisely where the direct attempt to exclude that possibility stops. For comparison, the next sections concern a random launch conditioned on survival.

## What becomes random?

Use the shortcut $T(2z)=z,\ T(2z+1)=3z+2$. A uniform $n$-bit input, allowing leading zeros, has exactly fair independent first $n$ departure parities by the parity bijection. These already specify the input completely. The question here concerns the **next** bits, after conditioning on rare survival and showing the observer much of the first word.

Use strict growth $G_n=\{0<x<2^n:T^i x>x,\ 1\le i\le n\}$. For $A_n$ also forbid every smaller positive start from reaching $T^n x$ at **any** time. Retain the first $n$ parities except for orientations of mixed pairs in the interval from about $n/3$ to $n/2$, keeping all pair sums. Add $K$ low trits of $x$ to form the record $R$. Let $C$ be the top $b$ input bits together with the next $s$ parities after date $n$.

For every fixed $A>0$, for $b+s+K\le\delta_A n$ with some $\delta_A>0$, under either survivor law we propose
$$
 \boxed{\qquad
   \sum_r\max_c
      |2^{b+s}\Pr(R=r,C=c)-\Pr(R=r)|\ll_A n^{-A}.
 \qquad}
$$
In particular this covers every sublinear total length to every fixed inverse power. A maximal coupling to independent uniform bits independent of $R$ fails with probability $O_A(n^{-A})$. The relative estimate controls even a rare word chosen from $R$. The joint test can also include the whole table of short incoming clocks and the unlimited ancestry flag, with the order of choices in [Late (1)](LATE.md). The trits retain their actual law. There is no assertion of fairness conditional on every single record. [Predict §4](PREDICT.md) illustrates how different these notions already are at 25 bits.

## Consequences

Write $H=h_2(\log_3 2)=0.94995552\ldots$, $M_n=2^{Hn}(1+n)^{-3/2}$ and $E(t;n)$ for $E=G,A$ tested to time $t$ below $2^n$.

| Question | Proposed answer | Main argument |
|---|---|---|
| How many survive $k$ extra steps? | At $t=n+k$, $k\le\delta_A t$, the count is $2^{-k}\lvert E_t\rvert(1+O_A(t^{-A}))$. Relative to $\lvert E_n\rvert$ the cost is $(1-H)k+O(1)$ bits. | [Ancestors](ANCESTORS.md), [Residues](RESIDUES.md) |
| Can the incoming paths all stay high? | For typical survivors, simultaneously at every incoming clock the minimum is at least the launch times any fixed power of the distance to the nearer time boundary, divided by a random factor with a tail bound. | [Floor](FLOOR.md) |
| Can a whole block of synchronous optimizers keep winning? | Yes on a positive proportion in **each** permitted residue modulo nine, even inside each prescribed leading and future cell in range. Requiring unlimited least ancestry at the same time leaves residues 1 and 7 and excludes 4 and 5. | [Share](SHARE.md), [Block](BLOCK.md), [Residues](RESIDUES.md) |
| What follows on a single trajectory? | On every simple segment, on one period or among distinct synchronized classes, the count below $X$ is $O(X^{H-\sigma})$ for some $\sigma>0$. | [Packing](PACKING.md) |
| When do the ordinary and weighted minima agree on an escape? | If the lower speed of the unit class minima exceeds $\log_2(9/8)/3$ bits per step, they agree on an odd start at positive lower density. There is a divergent sum without a speed assumption. | [Contact](CONTACT.md) |
| What happens if the observer actually toggles a bit? | On typical survivors all interior edits simultaneously yield fair empirical parity frequencies after the edit, jointly independent in fixed word frequencies of the original biased tape. | [Flip](FLIP.md) |

## Review order and boundaries

1. [The initial note](Collatz-Mixing-After-Survival.md) defines the parity bijection, tilted probability, scores, intercepts, ballot estimates and phase. The external arithmetic input is the [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2). The earlier [Scales](SCALES.md), [Log](LOG.md) and [Long](LONG.md) contain separate cancellation and conditioning arguments.
2. [Gaps](GAPS.md) pays for the logarithm of every zero-run length in a carry string. Check the backward exposure in §§4–5, especially skipped fragments. [Relative](RELATIVE.md) uses injective windows, each containing a nonzero carry, to sum all Fourier errors. Its short proof no longer needs separate frequency decay from Scales. It gives the result directly for growth.
3. Read the unnormalized parts of [Ancestors](ANCESTORS.md) and [Profile](PROFILE.md), then [Guess §2](GUESS.md) and [Late](LATE.md). Check the buffers before early cuts, where the bands for each error are hidden, and the congruences for the first late arrival. The mismatch estimates use [Flip §§2,5](FLIP.md), with a previous application in [Sandwich](SANDWICH.md). Full two-sided adaptive control uses the trit sieve in Late.
4. For normalization one may use the proposed lower bound from [PR 248, Tail](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md). A second proof is internal. Use Profile on $G_n$, then Floor, Share, Block and Residues, only then normalize on $A_n$. This route adapts the sieve of [PR 250](https://github.com/GettysburgResearch/collatz/blob/f1ea8b229fcedd8c88293a5a30dff4c848c1f7ed/research/tate-20261220/synchronous/LATE.md). The signed argument uses [Pairs §§2–3](PAIRS.md).
5. Packing §1 needs only the tilted binary estimate from Relative. Packing §2 states separately the extra record-cone hypothesis for ordinary basin counts. [Escape](ESCAPE.md) and Contact concern a single hypothetical escape. Contact can use the elementary summability in Escape, without the new power saving.
6. Other proofs of overlapping survival and mixing results are in [PR 248, Survive](https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/survive/README.md) and [PR 251, Mixing](https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/FOURIER.md). Their carry arguments cover other biases. The one here uses a centered walk. The notes pin the other sources at the relevant steps.

## Parallel results to compare

* [PR 248, Profile](https://github.com/GettysburgResearch/collatz/blob/b480e550aae8f0301d3641f968486f62ffb1a593/research/complexity-20261220/survive/PROFILE.md) proposes a more precise prefactor depending on the fractional part of $pt$ at the full horizon. Its proof is separate from this packet's rate. The similarly named Profile here concerns the table of incoming clocks.
* [PR 250, Bridge](https://github.com/GettysburgResearch/collatz/blob/d3de8de318deb9a23e81f8e14fc2d0fac2b5b83c/research/tate-20261220/synchronous/BRIDGE.md) uses an integer version of the signed criterion and [Mersenne](https://github.com/GettysburgResearch/collatz/blob/d3de8de318deb9a23e81f8e14fc2d0fac2b5b83c/research/tate-20261220/synchronous/MERSENNE.md) gives explicit finite witnesses. That branch reports Lean checks which are outside the local replays below.
* [PR 251, Skip](https://github.com/GettysburgResearch/collatz/blob/6f43f316b35cda245a57ebc2cb1d2d70dd3accc9/research/inverse-circuits-20261220/mixing/SKIP.md) studies endpoint recovery from the full ordinary input. The information supplied to that decoder is stronger than the record used here.

## What remains open

* Proving the leading-cell upper bound far beyond the short proportional range could exclude a least counterexample. The ideal uniform count falls below one at a horizon about $19.98$ times the available bit length. The proof here gives no useful value of the small fraction, much less that extrapolation. Conditioning repeatedly on earlier rare records is unsupported.
* Finite simultaneous winners need not give permanent winners. Conversely a permanent optimizer can be outside every set of typical survivors used for the estimates. The trit sieve gives a mass bound for each fixed delay cutoff, with the size limit taken afterward.
* In Contact the speed of the original orbit gives an upper bound on the speed of the class minima. A lower comparison, or a way to exploit the divergent sum when the speed vanishes, remains open. The single-path count in Packing permits an isolated escape.

## Earlier replays

The additional Lean check, enumeration scripts and numerical diagnostics for the new work are in [the guide](GUIDE.md).

Run from this directory, with assertions enabled. Lean 4.24.0 uses only Std here. Local runs used Python 3.12.16 and GCC 14.2.0.

```sh
lean Separation.lean
lean Incoming.lean
lean Signed.lean
lean Carry.lean
lean Block.lean
lean TritList.lean
python3 -B check_scales.py
python3 -B check_long.py
python3 -B check_pairs.py
python3 -B check_gaps.py
python3 -B check_block.py
python3 -B check_residues.py
python3 -B check_late.py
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
| [Carry.lean](Carry.lean) | Start classification, count recovery modulo powers of two and the window collision witness |
| [Block.lean](Block.lean) | Signed expansion at either sign, backward bound and the last four residue exclusions under the finite hypotheses |
| [TritList.lean](TritList.lean) | Quotient bound and unique launch residue in a bin of the first late arrival |
| [check_gaps.py](check_gaps.py) | 177,147 reverse scan strings, 29,791 window triples and 12,780 reverse histories |
| [check_block.py](check_block.py) | Exhaustive growth, deadlines and synchronous optimizers at five input and horizon pairs |
| [check_residues.py](check_residues.py) | Two exact mass certificates for the bounded late-arrival sieve |
| [check_late.py](check_late.py) | 273 first late rivals checked against the general trit restriction |
| [check_scales.py](check_scales.py) | 27,904 phase differences and 2,833,292 synthetic boundary comparisons |
| [check_long.py](check_long.py) | 51,200 carry records, 65 rational weighted tests and 6,957 aligned trials |
| [check_pairs.py](check_pairs.py) | 198 small optimizer checks and 337 qualifying pairs compared with a separate optimizer |
| [edit_sample.py](edit_sample.py) | Seeded fixed-count sample at 84, 569 and 1,054 bits. Reproduced [edit_sample.txt](edit_sample.txt) exactly |
| [survivor.cpp](survivor.cpp) | Exhaustive launches below $2^{25}$. Reproduced [census.txt](census.txt) exactly |

The printed Lean dependencies are subsets of propext, Classical.choice and Quot.sound. These finite steps and replays do not certify the analytic arguments, the proposed inputs on other branches, or an all-time solution.
