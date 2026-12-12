# Ordinary integer descent

**Open.** For positive integers use the shortcut map that halves an even x and sends an odd x to (3x+1)/2. The global question is whether every orbit reaches 1. Any argument for convergence must cover both simple infinite paths and nontrivial cycles.

[Arithmetic dependence along one path](path/RANK.md) studies how many block constants can be eliminated in one calculation. The bound uses the full time between the outer cuts, even when selected intervals touch. [Path.lean](path/Path.lean) checks the finite coefficient argument. The Subspace Theorem and the determinant estimates are outside Lean.

This exploratory branch starts at main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The written results are proposed for review. Each note specifies its dependencies and the scope of formal checks.

[Novelty in a parity prefix](path/NOVELTY.md) counts the union of all long factors that occurred before, allowing overlaps and copying from a small period. The proportion bound requires the stated growth conditions.

[Isolation of one affine branch](noether/ISOLATION.md) gives a deterministic merging argument, then uses an external separation theorem to deduce conditional rank statements for a hypothetical nonconstant coloring.
