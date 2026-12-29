# Replaying the December 29 results

**Finite evidence.** Five standalone Lean files, 33 Python
programs and two C++ programs were run during this pass.
The shell example below collects the bounded checks and the two
repository validations. The large two-block runs were performed
separately. Use a complete git checkout. The [reading guide](Guide.md)
identifies which arguments rely on external mathematical inputs.

## Scope

| Item | Evidence |
|---|---|
| [Grid.lean](../excursions/Grid.lean) | Odd grid parity uniqueness, the two alternating words, the inverse at a specified wait and the overlap carry test. |
| [Blocks.lean](../two-block/Blocks.lean) | Equivalence of the aligned pair restrictions and the floor recurrence, with divergence if maintained forever. |
| [Closing.lean](../cycle-count-dec29/Closing.lean) | Residue bound at closing divisors. |
| [Bits.lean](../bulk-digits/Bits.lean) | Finite permutation with a different odd affine map at each bit. |
| [Paths.lean](../one-even/Paths.lean) | Exact raw path identities and counting applications at even inputs. |
| [Sixteen](../tilted-compression/Sixteen.md) | Integer check on 77,203 boxes. The saving in the numerical calculation exceeds .0911019. |
| [Width](../escape-dec29/Width.md) | The rational upper bound on the calculated coefficient is 48633306513547 / 97380065280000. |
| [Peak](../excursions/Peak.md) | The endpoints from the finite walk calculation agree through 0.3161404474102785832. The renewal theorem and transfer estimates are written arguments. |
| [Overlaps](../excursions/Overlaps.md) and [Scan](../excursions/Scan.md) | 294,840 small-period overlap cases and 1,080 constructed tests. The two-sided scan checked 23,486 cases plus 18,200 inverse identities. |
| [Local](../tilted-compression/Local.md) | Exact C++17 inequalities on 393,216 half-cells. |
| [Search](../two-block/Search.md) | 160- and 180-bit run logs, direct ordinary witness replay, independent comparisons on smaller boxes. There is no second independent exhaustion of the 180-bit box. |

All five Lean files use Std with Lean 4.24.0. Their printed
axiom dependencies contain no placeholder proofs. These files
cover the specific statements in the table. No asymptotic paper
or general Collatz claim is certified by those checks. The
repository validators concern checkout integrity and specified
regressions.

## Bounded checks

Run from the repository root with Lean 4.24.0 on PATH, Python 3,
GMP with its C++ bindings, and a C++ compiler with OpenMP.
The path generator uses a sibling checkout at
[the pinned relaxed revision](https://github.com/Leeham06972452/relaxed-collatz-conjecture/tree/a6790f95a53b4ff213d022bc57b35788e68a719a)
named `../relaxed`. We also ran the cited Python window checks
from that revision during the investigation. We did not rebuild
that project's Lean proof or the external prime-log formalization.
The path generator replays 106 relaxed paths here.

```bash
set -eu
export OMP_NUM_THREADS=2
out=$(mktemp -d)
g++ -O3 -std=c++20 -fopenmp research/two-block/binary.cpp -lgmpxx -lgmp -o "$out/binary"
g++ -O3 -std=c++17 research/tilted-compression/lower.cpp -o "$out/lower"
"$out/lower"

while IFS= read -r f; do
  echo "Checking $f"
  case "$f" in
    *.lean) lean "$f" ;;
    */check_search.py) python -X utf8 -B "$f" "$out/binary" ;;
    */check_prefix.py) python -X utf8 -B "$f" --steps 21 --cross 13 ;;
    */paths.py) python -X utf8 -B "$f" ../relaxed --test ;;
    */shadow.py) python -X utf8 -B "$f" --budget 7 ;;
    *) python -X utf8 -B "$f" ;;
  esac
done <<'FILES'
research/bulk-digits/Bits.lean
research/bulk-digits/check.py
research/compression/check.py
research/compression/hybrid.py
research/cycle-count-dec29/Closing.lean
research/cycle-count-dec29/check.py
research/cycle-count-dec29/check_factors.py
research/cycle-pressure/bounds.py
research/cycle-pressure/channel.py
research/escape-dec29/check_balanced.py
research/escape-dec29/check_boxes.py
research/escape-dec29/check_cubes.py
research/escape-dec29/check_decoder.py
research/escape-dec29/check_denominators.py
research/escape-dec29/check_levels.py
research/escape-dec29/check_period.py
research/escape-dec29/check_ramp.py
research/escape-dec29/check_sides.py
research/escape-dec29/check_trit.py
research/escape-dec29/check_width.py
research/excursions/Grid.lean
research/excursions/alternation.py
research/excursions/constants.py
research/excursions/overlaps.py
research/excursions/scan.py
research/nearby/check_prefix.py
research/one-even/Paths.lean
research/one-even/paths.py
research/one-even/shadow.py
research/scattered/check.py
research/tilted-compression/check.py
research/tilted-compression/hexadec.py
research/tilted-compression/octet.py
research/tilted-compression/program.py
research/two-block/Blocks.lean
research/two-block/check_search.py
research/two-block/witness.py
research/weighted-rank/check.py
FILES
python -X utf8 -B tools/validate.py
python -X utf8 -B tools/validate.py --regressions
```

## Large search

For command lines and algorithm details see [Search](../two-block/Search.md).
The separate [180-bit log](../two-block/H180.txt) gives exact
durations. Sum rows at or above a threshold for cumulative counts.
The witness test reads the ordinary parity words, which is
independent of the list enumeration. The search box is in the
translated coordinate used by the paper.
