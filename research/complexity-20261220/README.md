# Computation, first descent and the smallest ancestor

**Exploratory research · 20 December 2026. Collatz remains open.** The claims below are proposed written proofs for review. The six Lean files listed under [verification](#verification) certify specific parts of the work. No change to the project's accepted results is requested.

The shortcut map is $T(2a)=a,\ T(2a+1)=3a+2$. Unless stated otherwise clocks count shortcuts, $n$ is a bit length and the first descent is the first positive time strictly below the launch. The ordinary clock counts an odd operation and its first halving separately. Prediction, first descent and first arrival at 1 ask different questions.

## Final pass

**[Exact transition laws and obstructions](last/README.md)** · [Sharp trit threshold](last/SHARP.md) · [Sampled path cutoff](last/CUTOFF.md) · [Single orbit tests](last/flux/MANTISSA.md) · [Computing first-arrival rows](last/balance/ROWS.md) · [Moving circuit memory](last/memory/MASKS.md)

## Incoming weights

**[Incoming weights, predictions and individual trajectories](strike/README.md)** · [All-depth tail on positive odds](strike/ORDINARY.md) · [Coupling the whole path](strike/STOP.md) · [Power-size trit classes](strike/ERASE.md) · [What an escape would contribute](strike/EXTREMES.md) · [Quantitative parity complexity](strike/ESCAPE.md)

The preceding pass compares large inverse weights with the entire later trajectory. The conditional laws still allow contributions of order the square of the endpoint from a fixed source. The individual-orbit arguments impose additional restrictions on repetitions. All new analytic arguments are proposed written proofs.

## Balanced words

**[Guide to balanced words and trajectory lengths](MOMENTS.md)** · [Full convergence target](signed/BRIDGE.md) · [Census to 80](signed/CENSUS.md) · [Worst-case length on successes](signed/TIME.md) · [Single-bin cycle test](signed/CYCLES.md) · [Prediction](logic/README.md)

The proposed full-convergence test asks for a lower bound along any subsequence for a weighted count of balanced words in a single residue class. A fast rate for all indices would also bound individual stopping times. The census overshoots the target, so its finite values cannot be read as density lower bounds.

## One-bit pass

**[Guide to the one-bit question](ONE_BIT.md)** · [A single-count test for cycles and escape](response/SPECTRUM.md) · [Exact deadline from two counts](response/EXACT.md) · [Conditional and unconditional Lean certificates](lean/TwoCounts.lean) · [Single-toggle audit](flip_audit/AUDIT.md) · [Nonlinear gates](collective/README.md)

The proposed leading target compares the normalized effect of the same middle-bit change at two dates on ordinary launches. A proof that the later effect does not exceed the earlier one asymptotically would settle convergence under the stated analytic inputs. The finite two-count certificate and the asymptotic claim have different dependencies.

## Continuation

**[Guide to the second pass](CONTINUATION.md)** · [Fixed-source theorem in Lean](oracle/SIGNAL.md) · [Exact two-question test](residue/CLOCK.md) · [Residue estimate](residue/BALANCE.md) · [Prediction](prediction/README.md) · [Trajectory algorithms](time/README.md) · [Critical inputs](critical/README.md)

The continuation treats new work from PRs 249 and 250. It gives a proposed linear average query lower bound under additional comparison estimates. The earlier polynomial argument below has different dependencies.

## Three starting points from the first pass

### 1. Can an algorithm skip the calculation?

[Polynomial prediction bounds](feedback/INTERVALS.md) and [the carry argument](programs/CARRIES.md) study a uniform positive $n$-bit input $X$. To predict the parity of $T^n X$ with **any fixed advantage over a fair guess**, even a quantum algorithm needs $\Omega(n^{3/20})$ expected input bit queries. This many queries to the highest $\lceil\sqrt n\rceil-1$ free digits are needed even if the other digits are given away. Polynomial-size constant-depth AND/OR circuits with negations have advantage at most $O(n^{-3/40}\operatorname{polylog}n)$.

The proof uses the fact that the number of odd steps on a uniform low word is binomial. Each possible count multiplies the relevant Fourier frequencies by a power of three. Splitting the signed binary digits into separated groups bounds the time these frequencies can spend with very few digit changes. This is an average-case argument on the actual input distribution. It does not require the proposed logspace construction.

A different lower bound in [One tape](incoming/TAPE.md) matches direct iteration's $\Theta(n^2)$ time for computing $T^{n-1}X$ on a deterministic one-head one-tape machine. It uses [an equality test](incoming/STREAM.md) and the indicated pair estimate. The tape restriction matters. Neither result says a general arithmetic algorithm must execute every step.

### 2. Can every hard case merge into a smaller start early?

For $0<x<2^n$ observe $x$ through step $n$ and allow **every** positive $m<x$ **unlimited** incoming time. Exclude $x$ if any such $m$ reaches any observed state, even at a different date. Equivalently, exclude it if $x$ is not the least positive ancestor of $T^n x$. Write
$$
       H=h_2(\log_3 2)=0.9499555\ldots,\qquad
       M_n=2^{Hn}(1+n)^{-3/2},
$$
where $h_2$ is binary entropy. The proposed [sharp count](growth/TAIL.md) leaves $\Theta(M_n)$ launches strictly above their start throughout, the same order as growth alone. This is a **cumulative** statement below $2^n$, including a fixed number of top octaves. It does not settle the exact top octave with no reserve. [Fixed reserve](growth/FIXED_RESERVE.md) treats every large bit length and long subintervals with spare digits.

[Transition](growth/TRANSITION.md) shows how the exponent changes if the target runs longer. It stays $H$ at $n+o(n)$ and loses order $c$ for sufficiently small fixed fractional extensions $n+\lfloor cn\rfloor$. [Conditional XOR](growth/XOR.md) gives a related bound of $O(Y^{0.93647})$ visits at or below $Y$ on any segment of distinct states, allowing arbitrary excursions. This revisits [PR 246](https://github.com/GettysburgResearch/collatz/pull/246)'s $0.9408$ visit bound. The two proofs use different finite tests. Both have ineffective thresholds.

The connection to complexity is direct in [Survivors](space/SURVIVORS.md). For each fixed $0<\delta<1/4$, first descent remains hard on inputs excluding **every** smaller partner through $\lfloor(1-\delta)n\rfloor$ on the target side and at any competitor date. Section 9 gives two finite descent windows beyond $n$. The proposed bit-query and communication bounds are linear at worst case, with constants depending on $\delta$. These statements concern selected instances, not a typical survivor.

### 3. What would actually settle convergence?

[Incoming paths](incoming/README.md) and [the rational product](incoming/PRODUCT.md) give a finite sequence whose limiting value includes contributions from every positive cycle and every escaping component. The proposed equivalence asks for an upper bound of $4/3$ on the limit. The known cycle already gives that factor. The upper bound remains missing.

A second possibility is to force eventual descent or a smaller ancestor on the **same** launch. The sharp count shows why proving this by a universal target deadline of one bit length fails. The visit bound still permits an individual sparse escape. A construction encoding larger and larger programs in different starts does not give one infinite trajectory.

## Where the proofs live

| Question | Reading order |
|---|---|
| Why does average prediction become hard? | [Signed digits](programs/SENSITIVITY.md) → [cyclic spectrum](programs/CORRELATION.md) → [reciprocal counts](feedback/POWER.md) → [interval induction](feedback/INTERVALS.md) → [carry energy](programs/CARRIES.md). [Uniform probes](space/UNIFORM_PROBES.md) also gives a weaker direct bound. |
| Why can first descent remain hard after step $n$? | [Inner product](space/IP.md) → [a cut in the binary input](space/CUT.md) → [two finite windows](space/AFTER.md) → [unlimited smaller competitors](space/SURVIVORS.md). [First](space/FIRST.md) and [Late gap](space/LATEGAP.md) offer alternatives without the Subspace Theorem. [Stream](space/STREAM.md) defines the machine models. |
| How many starts evade merger? | [Early arrivals](logspace_audit/SHARP.md) → [sliding the blocks](logspace_audit/SLIDE.md) → [uniform tail and unrestricted incoming time](growth/TAIL.md). For alternative proofs see [bounded clocks](growth/FULL_CLOCKS.md) and [disjoint chains](logspace_audit/INJECTION.md). |
| What pays for extra steps? | [Synchronous](growth/SYNCHRONOUS.md) → [records](growth/RECORDS.md) → [first failure](growth/BEYOND.md) → [bias estimates](growth/QUADRATIC.md) → [a higher-bias suffix](growth/LINEAR.md) → [transition](growth/TRANSITION.md). [Biased starts](logspace_audit/BEYOND.md) gives explicit examples without a merger test. |
| Which results rely on a logspace simulation? | [Pair](logspace_audit/PAIR.md) → [steering](logspace_audit/STEERING.md) → [switches](programs/PHYSICAL.md) → [first descent](programs/REDUCTION.md). The reductions are **nonuniform TC⁰**. See [the program guide](programs/README.md), [randomized](logspace_audit/SYNTHESIS.md) and [deterministic](programs/DERANDOMIZATION.md) generation. The [three-row NC¹ argument](descent/Collatz_first_descent.md) stands separately. |
| Can ordinary-looking fluctuations hide a program? | [Logspace upper bound](space/RECORDS.md) → [balanced windows](programs/BALANCED.md) → [square-root fluctuations](programs/GAUSSIAN.md) → [coarse heights](programs/READOUTS.md). The uniform upper bound can flag rare failures. The hardness part needs the proposed switch arguments. |
| How much does the future tell us? | [Common future](programs/RESET.md), [first hit of one](feedback/FIRST_HIT.md), and [grammars and feedback](feedback/README.md). The fast first-hit guarantees use explicitly listed additional external inputs. |
| Can the program repeat? | [Streams](programs/STREAMS.md) → [rational cycles](programs/CYCLIC.md) → [least period](programs/PERIOD_MACHINES.md) and [closed switches](programs/CLOSE.md). Varying $3x+d$ or using rational seeds changes the period problem. |
| How can one test incoming paths? | [Signed competitors](incoming/SIGNED.md), [savings](incoming/SAVINGS.md), [chronological reading](incoming/STREAM.md) and [one-tape time](incoming/TAPE.md). |

## Sources imported first

The [initial import](https://github.com/GettysburgResearch/collatz/commit/ce4dba4a2a597c3476e252a8d95fa165d19f12a6) contains source reviews, pinned links, an earlier first-descent construction and independent replays. Linked primary material remains upstream.

* [Computation](sources/computation.md) distinguishes Stérin's five-label construction from the pending 19 December logspace draft. Only the finite table was directly replayed here. The new switch proof is a separate reconstruction requiring review.
* [Mergers](sources/mergers.md) compares prior repo arguments. [Machine descriptions](sources/machines.md) covers the Principia archive, Busy Beaver examples and what a binary-time hardness result would require. The live Principia human discussion was inaccessible.
* [Cycle lengths](sources/cycles/README.md) separates Banthia's stated ordinary lower bound of 11,115,567,857,750,527 from its computational inputs. The independent replay checks the rational enumeration and checksum. It does not repeat the large verification runs or certify those inputs.

## Verification

From this directory with Python 3.10 or later, the following command runs the 117 self-contained finite checks. It uses no network.

~~~sh
python3 -B verify.py
~~~

With the [pinned Stérin table](sources/computation.md) downloaded locally, and Lean 4.24.0 with the [specified Mathlib environment](lean/README.md) on the search path, the extended command runs 124 checks.

~~~sh
python3 -B verify.py --table /path/to/a5-constants.csv --lean
~~~

[Readout.lean](lean/Readout.lean) verifies the numerical gap from stated program hypotheses. [LastEntrance.lean](lean/LastEntrance.lean) verifies the finite injection compressing an unbounded incoming clock. [Signal.lean](lean/Signal.lean) proves the fixed-source encoding and its gap. [Dip.lean](critical/Dip.lean) verifies the finite exceptional dip and a forced smaller partner. [TwoCounts.lean](lean/TwoCounts.lean) proves the unconditional later certificate, the exact deadline and single-bin period test under explicit correction bounds, and the unconditional correspondence between the word congruence and first arrival. [Gate.lean](collective/Gate.lean) checks nonlinear readout on ordinary trajectories. The analytic comparisons and the earlier exact two-question descent reduction are outside those formal proofs. The scripts check finite identities, direct examples and specified numerical bounds. For example [check_after.py](space/check_after.py) uses the same low input word at 38,400 bits and observes actual first drops at 43,035 versus 48,475–48,996. The finite trajectory examples alone provide no asymptotic guarantee.

The recommended review order is [the signed-digit induction](feedback/INTERVALS.md), [conditional entropy](growth/XOR.md), [the backwards block choice](growth/TAIL.md) and [the combined promise](space/SURVIVORS.md). In particular check which bits and counts are exposed before a choice. These are the places where an unjustified independence assumption would change the conclusions.
