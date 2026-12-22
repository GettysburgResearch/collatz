# Single-query reductions for ordinary Collatz prediction and descent

**PROPOSED · Explore · 22 December 2026.** Both P-hardness and convergence remain open. These notes contain mathematical arguments and finite replays. The replays check specific calculations. The arguments need independent review.

For the positive ordinary shortcut $T(2v)=v,\ T(2v+1)=3v+2$, let $\ell$ be binary length and $Q_s$ the number of odd departures through $s$ steps. The two decisions are
$$
 F(X)=T^{\ell(X)}(X)\bmod2,\qquad
 G(X)=[\exists i\in\{1,\ldots,\ell(X)\}:T^i(X)<X].
$$
Both belong to P by direct iteration. A question about computing $G$ on finite inputs is distinct from asking whether every positive integer eventually reaches 1.

## Main proposal

Given a **fixed polynomial list** of polynomial-horizon trajectories, let a polynomial-size deterministic branching program read bits of their iterates and raw input bits, in any adaptive order. Its one-bit answer can be compiled into **a single positive integer** for either decision. The output integers for the two targets can be different.

* With fixed advice, the reduction on supplied launch bits is nonuniform $\mathrm{TC}^0$ many-one. In particular $F$ and $G$ reduce to one another. The deadlines on both sides use actual binary length.
* With logspace-uniform source descriptions, a logarithmic-work-space constructor can reread a polynomial-length random string. With probability at least $1-n^{-c}$ over that string, for any fixed $c>0$, the reduction works simultaneously on **all** inputs of that size. The resulting orbit is deterministic. No deterministic uniform generator is provided.
* [ORACLE](historywork/ORACLE.md) covers a logspace machine with a single write-only query tape cleared after each answer. In that case the possible next launches can be listed using logspace preprocessing. This gives logspace many-one reductions with polynomial advice, or the reusable random string above. The stronger circuit bound on preprocessing needs its own hypothesis.

The advance sought over [PR 249, EQUIVALENCE][E] is to replace a batch of answers by one answer. Relative to [PR 254, FOLD][F] the first task is to handle arbitrary counts, with no promise that the original trajectory ends in a short list of records. The second is to use a computed answer as a switch in a program of polynomial width, going beyond the literal controls in [PR 248, PHYSICAL][P].

**Why this stops short of P-completeness.** Selecting a query from a list is different from assembling a new long launch using answers to many previous queries. A persistent buffer can encode exponentially many possible launches. Repeatedly applying a polynomial-overhead compiler at polynomial depth also need not have polynomial total cost. A useful next test would be an explicit construction for layered circuit evaluation with polynomial total clock, output length and description size, under a specified weak reduction.

## A short way into the proofs

Read [THREE](historywork/THREE.md) first. On an affine launch in three raw bits, a two-step count test for $ab$ selects a state, then $c$ selects another. At an intermediate cut all three base values are 2. Their distinct exponents 110, 116 and 115 decide how the next high digits act. At step 265 the endpoint is $206-abc$ to any prescribed finite precision, with exactly 132 odd departures. The final wrappers are separate. [OVERLAY](historywork/OVERLAY.md) illustrates the common reference trajectory construction on a smaller example.

| Stage | Argument | What to check first |
|---|---|---|
| Recover odd counts | [PROBES](historywork/PROBES.md), optional [RATES](historywork/RATES.md) | In PROBES §§4–6, throwing away samples with three or more terminal records must lose little **expected count range**. A small discard probability alone would be insufficient. |
| Turn two outcomes into one answer | [COMPILER](historywork/COMPILER.md), [NESTED](NESTED.md) | Normalize unequal slopes without merging the answers. Separate the short and long random samples so the generator need never enumerate all inputs. This already gives the mutual reduction. |
| Use the answer in a larger program | [XOR](historywork/XOR.md), [BRANCH](BRANCH.md) | Check the untouched slots. There can be exponentially many histories to merge. BRANCH §3 compresses them before summing pairwise error estimates. |
| Generate successive switches | [TILT](historywork/TILT.md), [GLOBAL](GLOBAL.md) | GLOBAL §§3–5 must restore **both value and absolute exponent** at each boundary, so the next switch can be planned from the original reference alone. Check denominator clearance and independence of the unread bits. [SYNTHESIS](historywork/SYNTHESIS.md) is an alternative with more workspace. |

The internal arithmetic in $\mathbb Z[1/3]$ records how lifting the launch by $2^s z$ changes an endpoint by $3^{Q_s}z$. Each finite program is realized by positive integer lifts. No infinite path on a completion is used as an ordinary witness.

## Independent results and limits

| Question | Where to read | Scope |
|---|---|---|
| What if the ordinary input is uniformly random? | [UNIFORM](UNIFORM.md) | For a balanced split of the raw bits, prediction with fixed advantage requires real rank $\Omega(\sqrt n)$ and at least $\tfrac12\log_2 n-O(1)$ bits of worst-case communication. This uses the pair estimate from PROBES. |
| How hard are the two decisions on blocks of actual digits? | [BLOCKS](BLOCKS.md) | For each fixed $r\ge2$, a suitable partition into $r$ contiguous blocks and a product law give linear number-on-the-forehead communication, external information and approximate one-hot analytic rank for each decision. This uses the classical $p$-adic Subspace Theorem with ineffective onset. |
| Can both bits remain jointly unpredictable on the same inputs? | [JOINT](JOINT.md), [DYADIC](rankwork/DYADIC.md) | With a prescribed low run and independent odd factors, $(F,G)$ tends jointly to uniform, even given one factor and a transcript of sublinear external information. DYADIC studies a whole block of earlier parity bits of an ordinary product. Neither result concerns unrestricted circuit size. |
| Can a stationary encoding stream Rule 110? | [Two generations](Collatz-Rule110.md), [History](barrierwork/History.md), [Positions](barrierwork/Positions.md), [Horizons](barrierwork/Horizons.md), [Final](barrierwork/Final.md) | The exact two-generation construction scales to arbitrary width. The growing-depth lower bounds require the stated offset model. Final also embeds one-way INDEX in one terminal Rule 110 bit. [Delay](barrierwork/Delay.md) and [Even](barrierwork/Even.md) treat restricted parity patterns. |
| Does the rank idea lead to convergence? | [Original motivation](Collatz-Analytic-Rank.md), [BIAS](rankwork/BIAS.md), [full index](rankwork/README.md) | The translation identity in BIAS bypasses the partition-rank comparison that originally motivated this direction. The convergence transfer still depends on source-qualified analytic inputs. [SPARSE](rankwork/SPARSE.md) still lacks a positive-mass, low-rank selector with vanishing false positives on the specified family. |

The communication arguments do not require the compilation theorem or the conjectural convergence mechanism. The original notes identify the external inspirations. No result here depends on any cryptographic hardness assumption.

## Finite checks

From this directory, with Python 3.11 or later and assertions enabled, a short first run is

~~~sh
python3 -B historywork/three.py
python3 -B historywork/overlay.py
python3 -B historywork/thresholds.py
~~~

The third script recovers $Q_4$ by four two-outcome experiments on all 16 low words and checks a composed decision at both deadlines. For the full Python and C++ replays use Bash from the same directory.

~~~sh
set -eo pipefail
for f in collatz_rule110.py blocks.py joint.py uniform.py barrierwork/check_*.py historywork/*.py; do
    python3 -B "$f"
done
(cd rankwork
 for f in checks adaptive dyadic; do
    python3 -B "$f.py" | diff -u "$f.txt" -
    python3 -BO "$f.py" | diff -u "$f.txt" -
 done)
tmp=$(mktemp -d)
g++ -std=c++17 -O3 -march=native barrierwork/check_train.cpp -o "$tmp/train"
"$tmp/train"
"$tmp/train" --two
~~~

The large finite Rule 110 tests run the automaton itself. They do not claim a Collatz simulation at those depths. The asymptotic existence proofs have exceptionally large exponents. The examples were found separately and do not constitute an implementation of the full asymptotic reduction.

[E]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
[P]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/PHYSICAL.md
