# Stress tests for a proof from the two overlaps

**Explore · Countermodels and scope.** Use the ordinary shortcut
$T(2u)=u,\ T(2u+1)=3u+2$. The aim was to prove that the fine
overlap in [Overlaps](../excursions/Overlaps.md) attains its trivial
upper bound one. Three ways of trying to supply that proof fail
the following tests.

## 1. How much randomness is left at a mark?

Use a complete binary period as there, $m=2r$. Write
$$
  L_j=3^{J_j}X/2^j,\qquad R_j=T^jX-L_j,\qquad Y_j=\lceil R_j\rceil .
$$
Let $M$ be the first mark, namely $0\le L_j\bmod 2^m<1$.
It has probability $2^{-m}$ independently of the prefix. But
conditional on $M$ the **entire next $m$-letter word** has Shannon
entropy bounded by an absolute constant. Its total variation
distance to the fair word is at least $1-O(2^{-m/3})$.

Indeed this word is a function of $Y_j$ alone, including a
zero state at the all-even prefix. The marginal law of $Y_j$
is unchanged. Iterating the two affine maps at fair bits gives
$\sup_j \mathbb E\sqrt{Y_j}<\infty$ since
$(1+\sqrt3)/(2\sqrt2)<1$. Comparing the entropy to the
cross-entropy against mass proportional to $(1+y)^{-2}$
bounds it uniformly. The words from $y\le 2^{2m/3}$ have
conditional probability at least $1-O(2^{-m/3})$ by Markov
and fair probability $O(2^{-m/3})$ by counting.

This remains true if every integer reaches 1. An approximation
by a fresh unconditioned word loses essentially all of the law
on which the conclusion depends.

## 2. A small change of map that preserves the proposed inputs

For fixed positive odd $c$ use $T_c(x)=(3^e x+ce)/2$ with
$e=x\bmod 2$. The successive bits are again uniform on every
complete period. The entire law of the real correction is now
that of $cR_j$ under fair bits. All unit-window mark probabilities, the exact
carry test and the predictable-weight variance estimate in
Overlaps §2 hold as written, using $T_c$ in the shadow.

For $c=5$, the ordinary positive integer 19 follows
$$
              19\to31\to49\to76\to38\to19.
$$
Consequently the fine bound fails by a fixed positive amount.
On $\lceil 5R_j\rceil=19$ the odd count in the next $r$ steps
from the shadow is $3r/5+O(1)$. Its slope beats $2^{-r/8}$
by an exponentially growing factor. Restrict, for instance, to
$18.1<5R_j<18.9$ so the fractional part in the test is at least
$.1$. These dates have a limiting positive fraction by the
elementary full-support and empirical arguments of
[Shadow](../tilted-compression/Shadow.md) and
[Marks](../tilted-compression/Marks.md). They are lost from
the fine overlap. Thus the local untwisted bit laws and the
mere regularity or full support of the affine marginal do not
force the desired lower bound.

## 3. Keeping the original map but losing one equation

A Boolean invariant of $T$ satisfies
$$
     f(2n)=f(n),\qquad f(2n+1)=f(3n+2).
$$
Suppose only the second identity at $n=2$ is omitted. The
indicator of ever visiting 5 is then an exact solution with
$f(1)=0$. Indeed it has the required identity at every argument
other than 5, which maps to 8 and never returns. Both colors
occur indefinitely by doubling, and both have positive lower
density under the supply input in [One §2](../one-even/One.md)
using the disjoint targets 5 and 85. There are versions above
any inspection floor as already shown in [FS-007][fs].

A related finite test applies even with the exact equations
at every low argument. Keep all edges $x\to T x$ for $x\le B$
and none above it. For $n=2^k-1$ we have
$T^j n=3^j2^{k-j}-1$ for $0\le j\le k$. For $k\ge2$ and
$n\le B<3^k-1$ this component exits, whereas 1 stays on its
cycle. They are disconnected even as an undirected graph since
a deterministic partial map cannot have both a sink and a cycle
in one component. Thus exact coloring on every such finite
window permits $f(n)=1$.

A proposed variation estimate must account for the missing
edge in the first example and for the returning boundary
condition in the second. A bound stable under finitely many
equation changes cannot prove constancy. An exact identity
with an error that includes one such change has the same
limitation unless its sign or coefficient is controlled.

[fs]: https://github.com/GettysburgResearch/collatz/blob/05d5e5618b4006db6f617efba6e2fe858e043da5/research/fixed-floor-shells/OBSTRUCTION.md
