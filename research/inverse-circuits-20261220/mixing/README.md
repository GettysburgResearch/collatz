# Which representation makes the last Collatz decision easy?

**PROPOSED research, 20 December 2026.** Use the shortcut $T(2v)=v,\ T(2v+1)=3v+2$. Time is counted in shortcuts. A digit of the parity history is the parity *before* one step. This packet concerns ordinary positive integers at finite deadlines. The strongest results requiring review are the [restarting algorithm](SKIP.md) and [induction for native binary input](NATIVE.md).

## A test with two balanced answers

Take an n-bit launch, $l=n-1$, promise strict growth through l and fix the number of odd steps to $q=\lceil l/\log_2 3\rceil$. Use lengths for which $1<3^q/2^l<2$. There are infinitely many such lengths. First descent by n now asks whether $T^l X$ is even. Both answers have frequency $1/2+o(1)$ on this population. No associated promise is imposed on the **worst-case** Collatz problem.

| Data and computation | Proposed conclusion | Proof |
|---|---|---|
| Native launch X, polynomial-size constant-depth threshold circuits | Error tends to zero, including for the exact endpoint and odd count even without prescribing the count | [Decoder §§2–6](DECODER.md) |
| Native launch X, polynomial-size polylogarithmic-depth circuits | Error smaller than every inverse power. Endpoint recovery permits additional short simulations. | [Skip](SKIP.md) and [Compiler implication](COMPILERS.md) |
| Constantly many low digits and the high digits of one modular product with a known multiplier | For each fixed error tolerance there is a bounded number of digits achieving it. Some single cyclic character has nonvanishing correlation. | [Boundary](BOUNDARY.md) |
| Past parity letters with most revealed for free, $n^c$ adaptive $\mathbb F_2$ polynomial queries to the history, degree at most $c\log_2 n$ | Advantage smaller than every inverse power for a sufficiently small fixed $c>0$ | [Predictors](PREDICTORS.md), [Offsets](OFFSETS.md) and [Decoder §6](DECODER.md) |

The comparison is across access models. The input bits and departure history are related by a triangular permutation after fixing the leading bit. This does not imply a simple circuit translation in either direction.

**Where the speedup comes from.** A trajectory which stayed high has accumulated a small error when viewed at its next low score. The circuit guesses the first return to a score band. It tests many possible starting states in parallel. If a false one passes the short test, it almost always has already met the actual trajectory with the correct adjusted count by the end of the test. Restart there, keeping the exact answer. A typical surviving path seldom visits the low band. The probability calculation is conditional on the promised population. It cannot validate that promise.

On a different distribution, uniform n-bit inputs **without the promise**, consider the parity after n shortcuts. [Native](NATIVE.md) gives vanishing correlation against every fixed-degree polynomial phase of the actual binary digits, including a fixed-degree polynomial over $\mathbb F_2$ with unlimited monomials. It also treats any fixed nondegenerate independent bias in the departure tape. The auxiliary odd count makes the degree induction work. A fixed total count would remove that random multiplier.

## Dependence and overlap

1. [Trace](TRACE.md) encodes a loop-erased list of arithmetic centers in two directions. [Fourier](FOURIER.md) uses it for a small linear number of leading bits, future bits and low trits at **all fixed biases in the interior**. The Subspace Theorem makes thresholds ineffective. [Growth](GROWTH.md) and [Ancestors](ANCESTORS.md) give the leading-cell transfer at the critical bias. Growth count proofs use an elementary ballot estimate. The relative version for least ancestors uses the lower bound in PR 248 Tail.
2. The cost $1-h_2(\log_3 2)$ per additional shortcut also appears by other arguments on the concurrent branches [PR 252, Relative][rel] and [PR 248, Survive][sv]. PR 252 uses a backward scan for certain gaps. PR 248 uses a related encoding of sparse center changes. Their joint rare-continuation transfer for ancestors is stronger than the one needed here. We make no priority claim for the critical-bias count. PR 248 [Probes][probes] addresses contiguous native input probes. PR 252 [Block][blk] and PR 250 [Density][den] give additional finite tests passing on substantial populations.
3. The adaptive offset splitting adapts PR 248 Power. The arithmetic comparison used for the two algorithms builds on PR 252 Flip. The algorithms **on the full survivor population** can be read before the relative mixing and history-query results. They require the small-start separation, elementary tilt and ballot calculation from Growth §2, with the small-start separation justified there by the Subspace Theorem. The case of the actual top bit can also be restricted explicitly to positive score words.
4. The fixed-input convergence work of PR 248 [Micro][mi] and [Slope][sl] concerns a much later time on ordinary input octaves. It is not an input to this packet. The exceptional inputs here can still contain an entire putative obstruction to Collatz. Ordinary P-hardness also remains open.

## Replay and proof boundary

Run in this directory with Python 3.10+ and Lean 4.24.0 with Std.

~~~sh
python3 -B check_trace.py
python3 -B check_decoder.py
python3 -B boundary_phase.py
lean Trace.lean
lean Skip.lean
~~~

* [Trace.lean](Trace.lean) checks uniqueness and recovery at rounded exponents, including the slack used in the gap code, and that a quiet pair of dates has zero carry. [Skip.lean](Skip.lean) proves the integer error bound giving the candidate interval on a high segment, even when the guessed count is too small. All probability, efficiency and asymptotic claims are written proofs.
* [check_trace.py](check_trace.py) reconstructs the lists from encoded pivots, checks the phase arithmetic, and compares the growth and unrestricted least-ancestor counts on finite tables. It follows each small orbit into a previously processed continuation.
* [check_decoder.py](check_decoder.py) checks the finite cancellation in Native and tests the two algorithms at **deliberately compressed parameters**. The test distribution rotates words after a minimum. It is not the uniform survivor distribution. These are tests of arithmetic and failure mechanisms. For instance, on 220 small examples using just 12 comparison steps and band height 3 the restart rule misses all 220. On a separately selected 384-step example a false initial state at date 157 merges at date 181 and the prediction is correct. Both are retained. Neither run estimates performance at the theorem parameters, which are very large.

[rel]: https://github.com/GettysburgResearch/collatz/blob/632dc26e8712bc57c10a6dc225582aed2353e196/research/survival-mixing-20261220/RELATIVE.md
[sv]: https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/survive/README.md
[probes]: https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/survive/PROBES.md
[blk]: https://github.com/GettysburgResearch/collatz/blob/632dc26e8712bc57c10a6dc225582aed2353e196/research/survival-mixing-20261220/BLOCK.md
[den]: https://github.com/GettysburgResearch/collatz/blob/f1ea8b229fcedd8c88293a5a30dff4c848c1f7ed/research/tate-20261220/synchronous/DENSITY.md
[mi]: https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/micro/README.md
[sl]: https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/slope/README.md
