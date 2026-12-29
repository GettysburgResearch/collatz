# Price losses at inversions in a cycle of ratio at most 27/2

**Explore · PROPOSED.** This combines the sorting in
[Sheets][s] with the winner question of [Corners][c].
The direct count and the obstruction to a chain of permanent
winners are elementary. The assertion about the two limiting
tests of Corners uses its additional hypotheses.

Use a positive ordinary odd cycle of least period $k$ with odd
states $x_i$, $2^{g_i}x_{i+1}=3x_i+1$. Put $n=\sum g_i$,
$M=\min_i x_i$, $X=\max_i x_i$. Every state is a unit
modulo three by the recurrence. One **inversion** is an ordered
pair of states $x,y$ with
$$
                 y=2^d x+v,\qquad 0<3v+1<2^d,
                 \qquad d\ge1,\quad v>0 .
$$
Here $d,v$ are integers. This compares states before and
after multiplication by three and addition of one, up to
a power of two.

## 1. Statements

Suppose $X\le 27M/2$. Let $J$ be the number of inversions.
Then

* $J\ge\gcd(n,k)-1$.
* There are at least $J$ **distinct sites of this cycle**
  at which the actual unit predecessor loses the one-step
  price comparison to a positive odd unit **below $M$**.
  All $J$ competitors may be taken distinct.
* If $J>0$, then the permanent winners of the component
  cannot themselves follow one forward trajectory. In the
  notation of Corners §5 both limiting sums are positive
  under its inputs.

For a unit endpoint $x$, write $m(x)$ for the least gap
of a positive odd unit predecessor. It exists among
$1,2,3,4$ by testing $\bmod9$. For input $u$ of gap $a$
to $x$ the one-step price is $3u/2^a=x-2^{-a}$.
In natural logarithms the total loss satisfies
$$
  \sum_{i=0}^{k-1}
       \log\frac{x_i-2^{-g_{i-1}}}{x_i-2^{-m(x_i)}}
                 \ \ge\ \frac{3J}{8X}.                           \tag{1}
$$
In particular a cycle consisting entirely of its own
winners must have coprime clocks or $X>27M/2$.
We do not exclude coprime clocks without inversions,
cycles with a change of winner, or larger ratios.

## 2. The unit test one step before a crossing

Take an inversion as above. Since $v$ is odd, $d\ge3$.
The height restriction forces $d=3$ and $v=1$.
The next two odd states from $y=8x+1$ are
$6x+1$ and $9x+2$, so $x<3M/2$. Both $x,y$ are units,
and $y\equiv1-x\bmod3$, hence $x\equiv y\equiv2\bmod3$.
The possible incoming exponents are odd for both.

The incoming exponent to $y$ is one, since an exponent
at least three would require the predecessor to be at least
$(8y-1)/3>27M/2$. Its unit predecessor is $(2y-1)/3$.
Now $2y-1=16x+1\equiv -(2x-1)\bmod9$.
Thus $(2x-1)/3$ is a unit too. This is an odd positive
predecessor below $M$, and therefore cannot be the actual
cyclic predecessor. The latter has exponent at least three.
No two inversions use the same $x$ because $y=8x+1$.
For this endpoint the log loss is at least
$$
             \log\frac{x-1/8}{x-1/2}
                     \ge \frac{3}{8(x-1/8)}>\frac{3}{8X}.
$$
All other terms are nonnegative. This proves (1) and
the distinctness assertions.

A cheaper one-step predecessor also gives a cheaper input
at every depth obtained by continuing forward from the
common endpoint. Indeed the further steps multiply the
two prices by the same positive factor. Thus the displaced
cycle member cannot be a permanent winner. As explained
in Corners, if the permanent winners in the component
followed a single trajectory they would be periodic of
period dividing $k$, hence precisely this cycle.
This proves the switch assertion and permits the application
of the two tests there.

## 3. Counting distinct inversions

Here is a direct count in the sorting argument of Sheets,
without a height restriction. Write $b=\gcd(n,k)$,
$P=k/b$, $B=n/b$, $E_j=\sum_{i<j}g_i$ for $j\ge0$.
In row $r$ sort the $b$ labels
$$
      2^{E_{r+jP}-jB} x_{r+jP},
                     \qquad j=0,\ldots,b-1,
                      \qquad r=0,\ldots,P .
$$
There are no ties by oddness and distinctness. Each label
$2^a x$ advances to $2^a(3x+1)$ in the next row.
The last sorted row is the first multiplied by $2^B$,
with the attached indices shifted by one sheet.
Consequently the permutations on the ranks of successive
sorted rows compose to a single $b$-cycle. Their total
inversion count is at least $b-1$, since each permutation
can be written as a product of as many adjacent swaps as
inversions, and a transposition can reduce the number of
cycles of a permutation by at most one.

If two labels $2^a x<2^{a'}y$ reverse order, subtraction
gives $a>a'$ and
$0<3(y-2^{a-a'}x)+1<2^{a-a'}$. They give exactly an
inversion in §1. Each attached state occurs once in the
rows $0,\ldots,P-1$, so the pairs are distinct across
the comparisons. This proves the first assertion.

[s]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/SHEETS.md
[c]: ../adversarial/Corners.md
