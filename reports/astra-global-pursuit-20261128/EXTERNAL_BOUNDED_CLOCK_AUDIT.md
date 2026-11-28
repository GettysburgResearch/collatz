# An exact counterexample to an outside bounded-clock axiom

## Result and source pin

The claimed universal bounded-clock input `odd_steps_certificate` in
[AIDoctrine/CollatzLayerA](https://github.com/AIDoctrine/CollatzLayerA/blob/5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd/CollatzLayerA_v8_1_FINAL.lean)
is false. The coordinator read that complete source as data, at commit
`5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd`, blob
`09c4f01648d9fecc734c3905fb0e9c3fc658e1c7`. Its displayed main theorem
depends on this axiom and a second axiom asserting convergence below
`2^109`. The outside compilation claim was not replayed locally.
No rejection here depends on whether that file compiles: the specified
extra bounded-clock premise has an explicit counterexample.

The source uses the **unaccelerated** map: an odd step sends `n` to
`3n+1`, and an even step sends it to `n/2`. Its `odd_steps k n`
counts odd inputs among these first `k` steps. The disputed axiom
asserts that every odd `n>=2^71` with `n=3 mod 4` admits a positive
clock at most 200 with at most 44 odd inputs and at least 71 even
inputs. This is stronger than a generic eventual-descent assertion.

## Counterexample

Take

    n = 2^101 - 1 = 2535301200456458802993406410751.

It satisfies all the source premises. For `0<=j<=100`, its actual
even-date iterate is

    T^(2j)(n) = 3^j * 2^(101-j) - 1,

which is odd. At the intervening date the value is

    T^(2j+1)(n) = 3^(j+1) * 2^(101-j) - 2.

This is even. The identities follow immediately by applying the two
displayed branches and inducting on `j`. Thus for every `k<=200`
the number of odd inputs is `ceil(k/2)` and the number of even
inputs is `floor(k/2)`. If the first is at most 44, the second is
also at most 44, and cannot be at least 71. At date 200 both counts
are 100.

The counterexample is to that outside axiom, **not to the Collatz
conjecture**. No assertion about this integer's full stopping time
is needed. Nor does this refute each independent finite algebraic
lemma in the outside file.

## Independent local verification

[ExternalBoundedClockCounterexample.lean](../../research/astra-global-pursuit-20261128/ExternalBoundedClockCounterexample.lean)
reproduces the source map and counter definitions using `Std`, without
importing any outside theorem or axiom. It proves the witness premises,
excludes all 201 clocks from 0 through 200, and negates the exact
universal bounded-clock statement. All finite arithmetic uses kernel
reduction with `decide`; there is no `native_decide`, `sorry`, or
custom axiom.

The coordinator compiled it locally with Lean 4.34.1 and
`-DwarningAsError=true`. The first two displayed roots have no axioms;
the final logical refutation uses only `propext` and `Quot.sound`.
This local check is separate from the unrebuilt outside compilation
claim. It adds three displayed formal roots to the thirteen earlier
local roots in this pass.

[check_external_clock_claim.py](check_external_clock_claim.py)
independently iterates the integer map, compares every state against
the explicit formulas, and checks the claimed conjunction at all
201 clocks. Normal and optimized Python produce the same receipt.
The native trace hash is
`d6db0d64c543adff97927a7d8a47371336ed287cbf6180ec5aea13b5ea4967e8`.
Exact file hashes, compiler output and commands are recorded in
[EXTERNAL_BOUNDED_CLOCK_EVIDENCE.json](EXTERNAL_BOUNDED_CLOCK_EVIDENCE.json).

## A second outside report checked for scope

The [SergioTheory formalization report](https://github.com/SergioTheory/Collatz-new-math/blob/main/papers/formalization_report.md)
was also read. Despite its broad title, it explicitly leaves the
pointwise conjecture open and identifies external axioms in its cycle
modules. It supplies no completed proof for import into this pass.
Its build was not replayed, and no assessment of every individual
module is claimed here.

The active research continues. This audit removes an unusable outside
input; it is not the outcome of the nine-hour pursuit.
