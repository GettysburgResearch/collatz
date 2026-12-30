# A unimodular minor for every finite clock labeling

**Proposed refinement of [CycleRanks](CycleRanks.md).** Here one can obtain a determinant of absolute value one on actual rows for any finite labeling invariant under an iterate, without a quantitative cutoff. The analytic estimates of [Windows §3](Windows.md) give bit-length control in the binary single-step setting. The present qualitative result uses only the predecessor-density input to [ClockLabels](ClockLabels.md) and elementary finite control. The stronger finite merger in [Forbidden §1](Forbidden.md) makes the proof short.

Fix $m\ge1$ and a surjective labeling $f$ of positive integers by $s\ge2$ letters with $f(T^m x)=f(x)$. Let $L_1,\ldots,L_r$ be distinct affine functions $3^{a_i}n+c_i$ with integral offsets, ordered by nondecreasing $a_i\ge0$. Take the constant column and all but one letter indicator per arm, omitting the same letter each time. **Every tail** of the resulting matrix contains a square submatrix of order $1+(s-1)r$ with determinant $\pm1$.

For any letter $y$, a row with all letters equal to $y$ occurs arbitrarily late. Indeed merge all arms by [Mergers §2](Mergers.md). If this uses $h$ bits, all original labels equal the new common label read using $g=f\circ T^{(-h\bmod m)}$. This function still has all letters by surjectivity of $T$. Apply [ClockLabels §1](ClockLabels.md).

For every $i<r$, isolate $L_i$ from all later arms using [Forbidden §1](Forbidden.md) on this suffix. The grade of $L_i$ is weakly lowest there. After the restriction, all later arms are one common arm $B$ and the designated arm $A$ is distinct. As above read the labels using $g$. Make an undirected graph on the letters, including an edge for every unequal pair $g(A(z)),g(B(z))$ which occurs arbitrarily late on this restriction. The graph is connected. Otherwise a nontrivial connected component defines a nonconstant binary labeling invariant under $T^m$ by testing membership of $g$ in that component. The two arms would agree on this binary test eventually, contrary to [ClockLabels §3](ClockLabels.md). Select one row for each edge of a spanning tree.

Write $v_i$ for the vector of retained indicators on arm $L_i$. Replace the columns unimodularly by the blocks
$$
     1,\quad v_r,\quad v_{r-1}-v_r,\quad\ldots,\quad v_1-v_2.
$$
Take first the $s$ constant-letter rows, then the tree rows for $i=r-1,r-2,\ldots,1$. This is block lower triangular. The first block, consisting of the constant and $v_r$, has determinant $\pm1$. Every other diagonal block is an oriented incidence matrix of a tree with one vertex column deleted. Its determinant is $\pm1$ by successively removing a leaf different from the deleted vertex. This proves the assertion.

In particular this applies to the actual phase rows of [CycleRanks](CycleRanks.md), with one representative of each binary profile. A depth-$k$ prefix merely replaces $f$ by $f\circ T^{(-k\bmod m)}$ on the endpoint. The conclusion also holds for an arbitrary finite labeling invariant under $T^m$, even when the one-step action on its letter classes is unspecified. The tree argument only requires connectedness. It does not decide whether a labeling with three or more letters attains every prescribed pair of different letters on a given pair of arms.

One can also recover the linear-independence theorem for abelian-group-valued functions by this isolation. In a putative relation discard constants, then isolate a lowest-grade term among the surviving arms and merge all the others. This leads directly to the one- or two-term argument of [Mergers §5](Mergers.md), with no need to iterate partial mergers. The separate partial-merger statement there concerns the stronger requirement of preserving a singleton at the **first** collision.

## A direct consequence for the full first-hit clock

For each fixed $m\ge1$, label $x$ by the first hitting time of one modulo $m$, with an extra letter for a miss if one exists. Then for the constant column and the $m$ hit-residue indicators at every depth-$k$ low prefix, the rank is
$$
        1+\big(m-1+\mathbf1_{\{\text{positive Collatz fails}\}}\big)N(k).
$$
After omitting one redundant hit letter when there are no misses, and keeping one representative per profile, every tail has a minor of determinant $\pm1$. This statement concerns the shortcut clock and the eventual answer. It gives neither an effective cutoff nor a uniform bound on the test time.

Here is why finite exceptional edges cause no problem in this application. The hit-residue labeling is invariant under $T^m$ except at starts arriving before time $m$, a finite set by the worst-case halving bound. Every hit residue has positive lower density. Take the positive density of predecessors of one used in [ClockLabels §1](ClockLabels.md), and multiply each by a suitable power of two from $1$ through $2^{m-1}$ to achieve the prescribed clock residue. This has bounded loss of scale and multiplicity. A nonempty miss class has positive lower density by the same section for the exact basin invariant.

The argument of [ClockLabels](ClockLabels.md) works for $T^m$-invariance outside a finite set if each letter has positive lower density. In §1 start directly with that density. Each of the finitely many forward and inverse paths for the residue adjustment avoids the exceptional set on all sufficiently large inputs. In §2 all ordinary paths between translations have bounded block length and stay above any fixed exceptions on the dyadic shells in use, since the entire path length is $O(\log j)$ at input height $2^j$. The two identities for $f_t$ in the limit argument need hold only eventually, which suffices on each compact interval away from zero. In §3 each shifted labeling $f\circ T^a$ still has the required densities, using the inputs $2^a x$, and is invariant off a finite set. This proves the required binary separation and the same tree argument applies. For a depth-$k$ prefix the initial $k$ steps simply shift the clock by $k$, since for $x\ge2^k$ no earlier hit is possible. This proves the formula, including the immediate one-letter case.
