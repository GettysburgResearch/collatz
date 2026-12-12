# Which results survived the interrupted work?

All references below are frozen at the initial survey. Branches with
additional work in progress can subsequently move. The survey covered
215 remote references including main after discarding the symbolic HEAD.
There were 17,651 distinct file blobs across their trees. A text index
for locating prior results included 8,006 Markdown files and 2,101 Lean
files. This is an inventory, not a claim to review every proof.

## Arithmetic recovery

The [ordinary descent packet](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212)
on PR 231 contains the 190-bit dimer search transcript and the combined
PowerOrbit Lean proof. The separate pieces of the latter in the earlier
workspace are intermediate versions. The search transcript matched on
the two sides. This comparison does not rerun the search.

The following files from past work were already saved in PR 232 by
the time of this survey.

* [Nine proposed written notes](https://github.com/GettysburgResearch/collatz/tree/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/recovered)
  include seven on the tilted real intercept. DOUBLING and FORECAST
  are from the related work on [PR 230](https://github.com/GettysburgResearch/collatz/tree/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212).
  Marginal absolute continuity on the real line alone does not select
  the fibre of an ordinary integer.
* [Marked, Uniform and Window](https://github.com/GettysburgResearch/collatz/tree/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/marked)
  form a separate import root. The theorem bounds local counts of
  prefix minima before arrival near a forward-invariant injective set.
  Removing the minimum condition changes its meaning.

The December 11 [pursuit packet](https://github.com/GettysburgResearch/collatz/tree/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211)
also contains the argument on jumps in every large octave in JUMPS.md.
Loose probes and ongoing work were not imported. Files never written
to disk or Git cannot be accounted for by a comparison.

## Independent Lean replay on December 12

Two separate clean source directories from the pinned Git trees,
Lean 4.36.0 and Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
The current directory and Mathlib dependencies were on LEAN_PATH.
Each module was compiled with warnings treated as errors.

1. PR 232 above, marked directory in order Marked, Uniform, Window.
   The printed axiom lists, including Kepler.Marked.uniform_near, used
   only propext, Classical.choice and Quot.sound or subsets of them.
2. [PR 233 horizon](https://github.com/GettysburgResearch/collatz/tree/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/horizon)
   in order Samples, Scale, Lattice, Compression, EvenSquare, Weight.
   The two square theorems both used the same three standard axioms.
   In particular the shortcut even count is at least $m^2$ for
   $m\ge10$, $x+1\le 2^{2^{20m}}$, $n\ge 2^{40m}$.
   The count can still be sublinear under this bound.

For the second replay the additional audit file was

~~~lean
import EvenSquare
import Weight
#print axioms Horizon.EvenSquare.square
#print axioms Horizon.Weight.square
~~~

Neither replay validates neighboring analytic proposals.
