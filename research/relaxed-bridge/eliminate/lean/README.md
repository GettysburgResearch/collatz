# Lean verification of the bounded two-edit theorem

The three main results are in [TwoData.lean](TwoData.lean) and
[Two.lean](Two.lean), in namespace `RelaxedBridge`.

* `two_edit_meeting` proves the uniform meeting with an ordinary
  trajectory starting at a smaller integer. Its predicate `Meeting`
  in [TwoCore.lean](TwoCore.lean) includes all size and clock bounds.
* `least_counterexample_repair` gives an actual forward path from a
  hypothetical least ordinary exception to 1, using exactly one
  or two violations. The prefix up to the start of the unedited
  final segment has at most 55 halvings.
* `collatz_iff_first_even` is the equivalence with the test
  $G(9n+4)\Rightarrow G(n)$ at odd $n$. The test itself is open.

The `Walk` relation uses shortcuts. Its constructors count both halvings
and extra moves. `Walk.raw` proves the conversion to individual legal
multiplications and divisions. The definition of `Good` uses the
ordinary shortcut exclusively.

## Replay

With Lean 4.29.0 on PATH and Python 3, from this directory run

```sh
python -B verify.py
```

This builds into a temporary directory using only Lean's Init library.
The script checks modules sequentially to limit memory. All three
axiom audits printed only `propext`, `Classical.choice`, `Quot.sound`
in the development run. The leaf proofs use `decide +kernel`. No
native evaluation is needed for proof checking.

The optional `python -B make_data.py` regenerates the 14 row modules
and the join module using [the Python search](../check_two.py).
The search is outside the trusted argument. The Lean proof checks
the explicit finite tree and all its affine moves, including the
ordinary arm, positive comparator and bound on its odd inputs.
No Python certificate needs to be accepted on trust.

The verification concerns [Two](../Two.md). The analytic and
signed arguments in other notes have separate evidence.
