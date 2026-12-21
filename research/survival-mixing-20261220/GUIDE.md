# A square root threshold for editing the low bits

**20 December 2026 · PROPOSED, source-qualified mathematical results.** Collatz remains open. Use $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. The exponent $N$ below counts the bits under the leading one. This pass begins from [the previous mixing packet](https://github.com/GettysburgResearch/collatz/tree/4087c9b7c79cfb89bce5daaad17f4f87fcf1dc07/research/survival-mixing-20261220). The new arguments are separate from its survival theorems.

## Main result to check first

Pick a uniform high word $W$ in $[2^{N-k},2^{N-k+1})$. You can edit the lowest $k$ bits of $2^kW$.

* With $k=o(\sqrt N)$, with probability tending to one **every** completion merges to the same state and odd count before reaching a fixed finite target. This side uses [PR 242, Block][block].
* With $k/\sqrt N\to\infty$ and $k=o(N)$, for almost every high word **any fixed finite list of positive targets prime to three is attainable**, choosing completions separately. Just $k+1$ candidates suffice. The candidate with $a$ leading ones and $k-a$ trailing zeros in its low word reaches $3^a(W+1)-1$ after $k$ steps. The fraction reaching each target converges in probability to its ordinary visit density. In particular one can choose between visiting 5 and visiting 85. A target divisible by three has only its even predecessors, so the coprimality restriction is essential.
* With the additional simultaneous merging result of [PR 242, Linear][linear], each prescribed destination can be attained by a whole interval of $2^{\lfloor c k\rfloor}$ consecutive completions, with the exact same first visit date and grade within each interval. The constant $c>0$ is absolute for the unrestricted first-visit request. [Switches §1](SWITCHES.md) gives additional control over the date.
* **If a single counterexample exists**, both a solid interval of successes and one of failures must then occur in almost every block. This includes $k=\lceil\sqrt N\log N\rceil$ once $N$ is large. An unconditional positive limsup proportion of all-success blocks on this scale would therefore resolve the conjecture. None of the estimates proves that limsup.

The important distinction is between random completions and deliberately chosen rare completions. For $\sqrt N\ll k=o(N)$, the conditional visit fraction on all $2^k$ completions approaches either zero or one, while on the $k+1$ selected completions it concentrates at the ordinary visit density. [Switches §3](SWITCHES.md) gives an exact asymptotic variance formula and a necessary and sufficient condition on any predetermined edit distribution. A proof treating only typical low words could entirely miss the switch.

## Proof routes

| Start here | Principal point to audit |
|---|---|
| [Switches](SWITCHES.md) and [Slabs](SLABS.md) | Independence when grades differ by much more than $\sqrt N$, second moment over a list with a single random high part, then the common low prefix making entire intervals agree. |
| [Separated](SEPARATED.md) | Linearly separated powers of three. The arithmetic step is the product bound on a minimal relation across different slopes. Take the initial time gap out **after** the short-interval budget is removed. This uses the rational Subspace Theorem and has ineffective thresholds. |
| [Threshold](THRESHOLD.md) | Transferring an affine joining probability to ordinary first visits, including exact clocks rather than a scaled tie alone. See in particular the use of unconditional bin errors with mean conditional probabilities in §4. |
| [Order](ORDER.md) | A limit for two grade paths in the square root arrival window. The curves contributed by an escaping trajectory are subsequential limits, with no assumption of an asymptotic speed. |
| [Rotation](ROTATION.md) and [Spectrum](SPECTRUM.md) | Aligning the two clocks after wrapping to the same octave, then the exact covariance and a joint arcsine and normal law for Fourier energy. |
| [Solenoid](SOLENOID.md), [Collisions](COLLISIONS.md) and [Fibres](FIBRES.md) | Almost-sure decoding in the joint real and ternary series, an exact collision integral and the resulting Maxwell law. The passage to a specified integer trit address uses first visits and averages over word length. |

The sources are pinned in the individual notes. In particular [PR 248][pair] supplies the pair bound reconstructed from the synchronization literature, the map comparison and crossing arguments in its audit folder supply probability inputs, and [PR 246][diag] supplies the fixed-address and correction identities. These are used as written research arguments. A local Lean check of the finite rows does not establish any of those inputs.

## What stopped the direct proof

On the measured joint affine system, the probability of grade crossing before coalescence has a Brownian description. On the ordinary interval, [Order (1)](ORDER.md) has vanishing reversal probability at every strictly earlier fixed fraction of the descent time. At the nominal time a trajectory that has already reached a small integer can have accumulated order $\sqrt N$ additional odd steps on its subsequent orbit. The final window law identifies the extra term. Dropping it would assume the part needing proof.

For a different finite test, [Slabs (6)](SLABS.md) uses only two count inequalities after $6N$ steps. The fraction of selected pairs satisfying both tends to $p(1-p)$ for the success density $p$. Thus a positive fraction of large reversals would be compulsory if any start fails. The marked collision calculation in Fibres also retains an unknown coefficient proportional to $p$. The normalized shapes alone cannot supply the missing mass.

## Verification and numerical scope

[Rows.lean](Rows.lean) uses Lean 4.24.0 and Std. It checks the lift identity, the explicit list, propagation of exact mergers and the growth inequality on a segment staying at least three. The printed dependencies are contained in propext, Classical.choice and Quot.sound. The other arguments are written.

From the packet directory, with assertions enabled:

```sh
lean Rows.lean
python3 -B check_collisions.py
python3 -B check_fibres.py
python3 -B check_rows.py --trials 18000
python3 -B check_spectrum.py --count 24000 --sizes 256 1024 4096
```

* [Collision check](check_collisions.py) compares exact real and trit cells to an independent binary absorption calculation for the first four factorial integrals through eight steps. [Fibre check](check_fibres.py) compares rank and cell formulas on eight addresses through 31 steps.
* [Row check](check_rows.py) exhausts 32,764 lifts, verifies the displayed list through $k=60$, and appends all nine grades of an eight-bit continuation to a concrete four-element block. The endpoints used in its [seeded sample](rows-sample.txt) have $n$ free high bits and $k$ free low bits. The scaled split is disagreement about visiting 5 divided by $2\hat p(1-\hat p)$ using the first sample mean. For $k=\sqrt n$ it measured 0.738, 0.622 and 0.565 at $n=256,1024,4096$, compared with a predicted limit of 0.481. The column for $k=n/2$ uses the linearly separated limit of one. These are finite estimates and can exceed one.
* [Spectral check](check_spectrum.py) samples a uniform ordinary high word with a 64-bit subcell and weights it to a uniform log phase. Keep the leading fraction of bits given by the cut, resample the rest, rotate by the indicated multiple of $\sqrt n$ rounded to the nearest integer and compare the visit labels. In [the sample](spectrum-diagnostic.txt), the observed column gives one minus the scaled split. The prediction is the integral of the cosine transform of (1) in Spectrum below the displayed exponent cutoff. For cut one there is no resampling. For the other cuts the projection estimate in Spectrum §4 also applies to the rotated function since absolute Fourier energies are unchanged. The predicted half-cut value at zero rotation is 0.5. The estimates 0.243, 0.304 and 0.373 are well below it. A fixed early deadline can further distort the comparison. Both scripts follow the target-5 experiment until 5 or 1 and assert that every sampled input was classified within the stated cap.

The experiments are diagnostics, with slow apparent convergence and no proved finite-size error. No numerical test here can decide the limiting success density.

[block]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/BLOCK.md
[linear]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/logspace_audit/PAIR.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
