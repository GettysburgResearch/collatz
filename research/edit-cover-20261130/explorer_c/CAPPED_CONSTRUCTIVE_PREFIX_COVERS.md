# Constructive covers of every prefix using a finite physical basin

For an integer `B≥2`, form the finite set of all positive vertices that reach 1 without ever exceeding `B` before that first hit. Keep their actual shortcut edges, including the standard cycle. Every word tracing a path in this graph to 1 is an admissible ordinary comparator at any depth. Thus the exact capped distance `d_B(w)` is a constructive upper bound for the unrestricted distance. The starting height is free within the finite graph. Increasing `B` can only improve this upper bound.

## A closed form at the two-state cap

Write a nonempty binary word as its maximal monochromatic runs of lengths `r₁,…,r_k`. Let `e(w)=1` when its final bit is 1 and its final run has odd length, and `e(w)=0` otherwise. Then

\[
 d_2(w)=\sum_{i=1}^k\lfloor r_i/2\rfloor+e(w),\qquad d_2(\emptyset)=0.\tag{1}
\]

Indeed the comparison words form precisely the alternations ending in zero together with the empty word. In a maximal run, pair its first two symbols, then its next two, and so on. Each such disjoint equal-letter pair requires a charged column on one of its letters or an insertion between them. Otherwise it would match two consecutive equal letters of an alternating comparator. If the final run of ones has odd length, its last unpaired 1 additionally requires an edit touching it or following it, since a nonempty accepted comparator ends in zero. For the converse, flip every second bit of an odd run, retaining its first and last bit. For an even run delete one letter and alternate the rest as an odd run. This preserves the native boundary alternations between runs with exactly the paired cost. For a final even run of ones flip every second bit including the last instead of deleting a bit, so it now ends in zero. For a final odd run of ones append a single zero. These instructions also cover singleton and constant words.

The formula gives the cost of an explicitly constructible standard-cycle comparison without knowing whether the native trajectory terminates. It also applies at an arbitrary horizon before a known first hit. It does not give a uniform logarithmic bound by itself.

## Updating every prefix in one pass

Generate the finite set from root 1 by reverse breadth-first search using legal positive predecessors `2z` and `(2z−1)/3` when integral, discarding heights above `B`. Store it in nondecreasing first-hit distance so every successor edge except `1→2` goes to an earlier vertex. Write `c_i(z)` for the minimum distance from the first `i` input letters to any capped path ending at `z`, with arbitrary starting vertex. Initialize `c_0(z)=0` throughout.

For the next native bit `b`, first initialize `u(z)=c_i(z)+1` for deletion. At every vertex `y` relax `u(Ty)` against `c_i(y)+1_{b≠y mod2}`. Then in **decreasing** first-hit distance relax `u(Ty)` against `u(y)+1`. The result is `c_{i+1}`. Each nonempty alignment's last native column deletes or emits once; the rest of the comparison path after it consists of zero or more inserted letters. The first two relaxations cover the native column, and the ordered pass computes every following insertion chain. Repeated traversal of the positive-cost `1,2` cycle cannot improve a minimum. Processing `1→2` last suffices, since using `2→1` again after this only adds two. Thus `c_i(1)=d_B(w_i)`, including arbitrarily long accepted paths, in `O(V_B)` integer operations per input bit and `O(V_B)` active space after graph construction. Here `V_B` is the number of retained vertices, which can be substantially smaller than `B`.

For a supplied ordinary seed with verified first hit `τ`, the unrestricted all-date potential satisfies the finite certificate

\[
 F(x)\le\max\left(1,\max_{0\le N\le\tau}\min\{d_B(w_N(x)),\tau-N\}\right).\tag{2}
\]

The second comparator follows the same native seed to 1. After that first hit one edit always suffices, even when the original native path exceeds the comparison cap. The cap affects only the first term inside the displayed minimum. Formula (2) produces actual upper bounds on the full integer inverse tree from finite positive comparison paths rather than a reinterpretation of a capped negative answer. On seeds with no observed visit to 1, each single prefix bound `D≤d_B` is still valid.

[Executable C++ implementation](capped_prefix_covers.cpp) · [Independent finite inverse-tree checker](check_capped_prefix_covers.py) · [All-prefix finite results](../../../reports/edit-cover-20261130/explorer_c/CAPPED_PREFIX_CHECK.md).
