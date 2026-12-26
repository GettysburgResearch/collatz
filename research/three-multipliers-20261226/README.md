# Three multipliers and the limits of a queue

Research draft for the Gettysburg Collatz project, 26 December 2026. The starting point was a set of screenshots by deckard (@slimer48484). All new mathematical arguments are **proposals for independent review**. The notes do not assume that the screenshots contain a correct proof. The supplied constants were constructed independently. Status **PROPOSED**. No Lean verification or priority claim is made.

The accompanying [Collatz-Three-Multipliers.pdf](Collatz-Three-Multipliers.pdf) covers the first round. The follow-up proofs below are separate Markdown notes. Editable manuscript sources are under [paper](paper/). The source and notes in this archive are sufficient to reconstruct the report. The programs use Python 3.10 or later, with standard library only for the mathematical checks, and a C++17 compiler for the ordinary counts. Leave Python assertions on. Run the commands from this directory. Text from the completed checks is in [logs](logs/).

## Start with the follow-up

| Question | Recommended proof | Status |
|---|---|---|
| Does a new bound apply to the unmodified map? | [LateCrossings](LateCrossings.md) extends the stated power range in rStation 249 by combining its short paths with rStation 110. [SharpPassage](SharpPassage.md) ends with elementary two-sided peak estimates. | External inputs for the former. Both arguments are proposed. |
| Is hard prediction compatible with convergence from every start? | [Convergent](Convergent.md) constructs one globally convergent map with both P-complete deadlines and preserved predecessor counts. | Modified shortcut, bounded edits, high-digit selector |
| Can halting decide the density of convergence? | [DensitySwitch](DensitySwitch.md) gives a zero-or-one gap. [ThreeFormulas](ThreeFormulas.md) gives a smaller construction for orbit finiteness. | Two distinct families |
| Does the simulation transfer to ordinary Collatz? | [Terminal](Terminal.md) computes the ordinary comparison exactly on the same inputs. [PolynomialSupport](PolynomialSupport.md) gives a conditional bridge. | Ordinary P-hardness remains open. |

For the two new checks use `python3 -B check_late.py` and `python3 -B check_convergent.py`. Keep their companion scripts in the same directory. The first checks rational inequalities and finite cases. The second checks the background and both routes in a smaller schedule. Neither certifies a general proof.

## 1. Three multiplication formulas and a finite selector

See pages 2–12. The proposed undecidable periodic example uses a single fixed selector with period 979,665,099,423,756 and the three maps 2n, 3n and n/12. Division is used only where exact. See A10–A11 for the proof covering arbitrary coprime bases and all nonnegative division exponents.

```sh
python3 -B three_rules.py
python3 -B audit_three.py
```

The compiler uses the instruction table in [collatz_tag.py](collatz_tag.py), transcribed and fused from [Korec, Table 4, page 295](https://www.cs.cmu.edu/~cdm/resources/Korec1996-small-universal-RM.pdf#page=29). The second program checks every route through its actual integer-site paths, caching repeated local traversals. Its 642,885,179 moves are summed over separate tests. No execution of that many steps on a single input is claimed.

For a symbolic launch, set `layout = Layout(counter_program())` and take `x, y = layout.initial(i,j)` in three_rules.py. The represented integer is 2^x times 3^y. Its bit length grows very rapidly. The fixed selector on arbitrary integers is specified by `F(n,layout,FixedSelector())`. That definition uses an exhaustive finite lookup of up to 2^36 labels per step, so use the symbolic checks for practical evaluation. Do not try to generate an explicit modulus-sized table. The cited undecidability concerns unbounded time. Page 10 explains how little of the input a periodic pure-multiplication system can remember.

## 2. The unmodified shortcut

See pages 13–23 and 30–32. The new proof step most in need of review is the treatment of repeated landings on pages 18–20. To reproduce [counts.csv](counts.csv), run

```sh
g++ -std=c++17 -O3 crossings.cpp -o crossings
./crossings 28 > new-counts.csv
cmp counts.csv new-counts.csv
```

There are 342 rows with X = 2^n and Y = 2^a X. Each row counts excursions starting at their last departure from [1,X]. The columns paths and targets count excursions and distinct first landings. The suffix by_n imposes a deadline of n shortcut iterations. Quantiles and means use the earliest arrival for each distinct target. The final column is the normalized count RY/X². Every unresolved count is zero. At n ≤ 18 both sets of targets are also checked against direct simulation of every start. Floating-point output may vary in its final digit on a different platform.

These are finite enumerations. The fixed-ratio rows do not estimate an asymptotic constant in a regime requiring Y/X to tend to infinity. No numerical experiment proves convergence.

## 3. The two fixed binary tag maps

See pages 24–27. Each .bin file is the integer C as minimal unsigned little-endian bytes. Its length in bits is D s + 1. The encoded word runs from the least significant end. The highest one is a sentinel.

```sh
python3 -B collatz_tag.py --D 384 --s 674 --write replay384.bin
python3 -B collatz_tag.py --D 2048 --s 4096 --write replay2048.bin
cmp C384.bin replay384.bin
cmp C2048.bin replay2048.bin
python3 -B audit_tags.py
```

The generator refuses to overwrite an existing output. The independent byte check reads the bundled files, derives the production directly, and checks the sampled words including all padding, every admitted phase, and 3,923 adjacent block/phase pairs per constant. It uses the shared token and short-code definitions. The generator also checks 137,781 register examples and 1,496 short queue identities per size. Neither test simulates an unbounded run. Padding can make even a handful of logical steps prohibitively expensive.

## 4. Six complementary notes

| Proof | What it studies | Replay |
|---|---|---|
| [CommonBase.md](CommonBase.md) | Periodic affine branches with a common integer base, effective regularity, finite control, and the dependent-slope case | python3 -B check_common_base.py |
| [TwoAffine.md](TwoAffine.md) | Two affine formulas with very few exceptions per bit length | python3 -B check_two_affine.py |
| [PrefixSelector.md](PrefixSelector.md) | Fixed versus growing leading-digit precision for the same pair | python3 -B check_prefix_selector.py |
| [SparseMerger.md](SparseMerger.md) | Sparse swaps of ordinary odd predecessors, two deadline problems, and halting | python3 -B check_sparse_merger.py |
| [BoundedEdits.md](BoundedEdits.md) | Unbounded-time undecidability with pointwise change at most 18 | python3 -B check_bounded_edits.py |
| [LongPrefix.md](LongPrefix.md) | Near-full initial parity agreement on every sufficiently long input, using larger corrections | python3 -B check_long_prefix.py |

Read TwoAffine before PrefixSelector, and SparseMerger before BoundedEdits or LongPrefix. The sparsity and precision results have different hypotheses. The map in the bounded-correction result is a modification of the ordinary shortcut. Its exceptional inputs are chosen by examining digits at unbounded positions. No ordinary P-hardness or resolution of the Collatz conjecture follows.

## 5. Manuscript

The source uses XeLaTeX with Lato, Latin Modern Roman and DejaVu Sans Mono. The cover and folios use Python packages PyMuPDF and reportlab and a fontconfig installation with fc-match. The crossing diagram is included. From paper/ run XeLaTeX twice, then the finishing script.

```sh
cd paper
xelatex -halt-on-error paper.tex
xelatex -halt-on-error paper.tex
python3 -B finish.py
```

Page numbers in the cover assume the supplied fonts and margins. If you revise the text, adjust the section entries in finish.py. To regenerate the vector diagram, run python3 -B visuals.py before typesetting. It reads the same exact lattice path as the verifier.

## 6. Further work on bounded errors

- [ConstantCorrection.md](ConstantCorrection.md) gives a proposed simultaneous P-completeness result for both binary-length questions while preserving initial odd runs, even halving, odd image and predecessor counts, with a global additive bound below 2^28. Run `python3 -B check_constant.py`.
- [ThreeUnits.md](ThreeUnits.md) sharpens the parity construction to additive corrections in {−3,0,3}, the smallest nonzero difference compatible with the odd image. This version allows the initial odd run to change. Run `python3 -B check_three_units.py`.

These are fixed maps with selectors allowed to inspect high digits. The new idea is to recover the entire stored computation in parallel by rounding backwards along an expanding trajectory.

## 7. New reductions and sharp correction bound

All are **PROPOSED**. The PDF above describes the first packet. The following notes continue it.

| Note | What varies | Result and replay |
|---|---|---|
| [Broadcast](Broadcast.md) | Odd multiplier supplied with the input. Two formulas, parity selection, addend 1 | P-complete parity at the launch's exact binary length, even with a long low-digit agreement with multiplier 3. Run check_broadcast.py. |
| [LengthSelector](LengthSelector.md) | One fixed addend function of binary length, used only at 3 modulo 4 | Both deadline problems P-complete on the same inputs and both orbit questions halting-complete. Long initial agreement with ordinary parity words on every input. Run check_length.py. |
| [ThreeUnitReturn](ThreeUnitReturn.md) | Sparse swaps of adjacent odd arguments with additive effect at most 3 | Strengthens ThreeUnits to both P-complete problems for the same map. Run check_three_return.py. |

The first two notes credit and adapt [Mo Li's generalized-map construction](https://hexagonmath.org/pdf/2612.06924v1). The second note proves a separate input-parameter version with the addend constant along each simulated orbit. None of these results proves P-hardness for the ordinary shortcut. The large addends of the length selector and the sparse three-unit edits are different constructions.

## 8. One bounded rule and a conditional transfer

- [AllFour](AllFour.md) uses one sparse, bounded perturbation preserving each initial odd run, the predecessor counts and any fixed low-bit precision. Both deadline problems are P-complete and both orbit questions are halting-complete for this map. The bound depends on the precision and exceeds the three-unit bound above. Run `python3 -B check_all_four.py`.
- [PolynomialSupport](PolynomialSupport.md) gives projection reductions and shows how polynomially many edited sites would permit ordinary trajectory queries to replace the entire perturbed trajectory, using advice. The examples still have a larger support bound. The last step to one ordinary deadline query depends separately on PR #258. Run `python3 -B check_support.py`.


## 9. Comparing entire paths on the same launch

- [Terminal](Terminal.md) forces exact agreement with ordinary Collatz on the reduction launches until the last sublinear number of steps. Both ordinary answers are then always yes. The modified answers encode circuit value. The swaps are confined to explicit neighborhoods of rational progressions. Run `python3 -B check_terminal.py`.
- [SparsePassage](SparsePassage.md) bounds how many launches can see an edit before first descent. Combining a local count with [rStation 102, Theorem 1](https://rstation.ai/problems/collatz/papers/102) gives an unbounded-time comparison for any edit set of counting exponent less than one. It yields natural densities for invariant labels and for first hits of sparse sets. The uniform conclusions are **SOURCE-QUALIFIED**. Run `python3 -B check_passage.py` for the finite checks, which do not verify the external analytic theorem.

## 10. Opposite global outcomes and a sharp bound

For the shortest argument, start with [DensitySwitch §2](DensitySwitch.md) and [ThreeFormulas](ThreeFormulas.md). Choose between ordinary shortcut and adding 3 on selected odds. One fixed selector gives convergence from every launch, another gives escape from every nonpower. A third family makes the density of **finite orbits** a halting bit. Universal finiteness in the last family is as hard as machine totality. These selectors can use polynomial time. Run `python3 -B check_three_formulas.py`.

[DensitySwitch](DensitySwitch.md) uses more freedom. The density of actually **reaching 1** equals a halting bit, with a power-saving error. A separate program controls individual launches, so setting the first program to halt gives an example with provable density-one convergence and halting-complete individual exceptions. Both binary-length deadlines remain P-complete. The variants trade off sparsity and step cost. Run `python3 -B check_density_switch.py` for the simulators and two 169,088-bit examples.

[SharpPassage](SharpPassage.md) proves optimal exponents for encounters with sparse edits during one bit-length above a floor. Its examples match the unbounded-time power in [SparsePassage §6](SparsePassage.md) in the stated range, where the upper bound uses an external theorem. Run `python3 -B check_sharp.py`.

These are different maps. None of the ordinary conjecture, ordinary P-hardness, or an impossibility of ordinary P-hardness follows. All new proofs are proposed, with the external first-landing estimates explicitly identified.
