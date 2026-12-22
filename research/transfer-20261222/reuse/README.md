# Ordinary prediction, descent, and reuse of computed bits

These are proposed finite constructions and restricted lower bounds. They do not settle convergence or P-completeness. Throughout, $T(2x)=x$ and $T(2x+1)=3x+2$.

| Question | Result and dependencies |
|---|---|
| Can one launch compute the same formula by parity and by first descent? | [Launch](LAUNCH.md) gives a positive integer-affine launch with nonnegative coefficients and polynomial length at logarithmic formula depth. The extrapolation to general circuits of size $t$ uses Anthropic note 160 and costs $2^{O(t^{3/4}\log^2(t+2))}$ digits. |
| What about polynomial-width branching programs? | [Switch](SWITCH.md) gives the same strong launch form assuming the physical switch construction of PR 248. [Head §4](HEAD.md) reduces the slot count for precision $h$ from exponential to linear in $h$ by an even-subset collision. |
| Which raw digits can be controlled? | [Tags](TAGS.md) includes recoverable copies of all input bits. [Head](HEAD.md) prescribes logarithmically many digits at each end, subject to the ascent condition on the low digits, or polynomially many common leading digits if their value is free. These are separate refinements. |
| Can a row stream simply discard earlier data? | [Bound](BOUND.md) forces exponentially many possible physical offsets for a single logical state in the stated variable-clock and common-count model. It allows extra history and does not exclude general reductions. |
| Does the random-access lower bound method in note 164 apply? | [Sparse](SPARSE.md) obtains an $\Omega(n\log n)$ read lower bound for a Boolean test of sparse trajectory digits using [Rows](../ROWS.md). [Barrier](BARRIER.md) identifies the large fourth derivatives that impede the direct estimate for the ordinary decision bits. |

The Python checks use only the standard library. From this directory run

```sh
for script in launch.py switches.py heads.py tags.py tiles.py sparse.py
do
    python3 -B "$script" || exit 1
done
```

The launch checks follow ordinary trajectories on every assignment of five small formulas. The other scripts verify finite tables and selected examples. No script verifies the general switch compiler, asymptotic arithmetic estimates, or the external size-to-depth theorem.
