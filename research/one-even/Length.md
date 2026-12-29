# Subpolynomial directed distances in the relaxed graph

**Explore · PROPOSED, SOURCE-QUALIFIED.** In the [December relaxed graph][paper],
$D$ halves an even value and $U$ sends **any** value to $3x+1$.
This note allows arbitrarily many uses of $U$ on even inputs.
In contrast [Threshold](Threshold.md) allows just one, with
a density-one conclusion.

**Claim.** For every positive pair $n,w$ with $3\nmid w$,
put $M=\max(3,n,w)$. There is a path from $n$ to $w$ of length
$$
                  \le \exp\big(O((\log M)^{2/3})\big).              \tag{1}
$$
It can be found deterministically in the same bit complexity,
with a different implied constant and the fixed certificate
available. The bound is subexponential in the **bit length**
and subpolynomial in the **value**. No restriction on the peak
is imposed. In particular this is not a polynomial time bound
in the bit length.

## Input

Use the reachability criterion (identified here
by its statement) of the [pinned paper][paper]. Write
$$
     r=2^b/3^a,\qquad d=ry-x-1/2 .
$$
With $x,y>0$ integral and $3\nmid y$, $a\ge2,b\ge0$ integral,
$r\ge133/200$ and $d\in W_x$, there is a path $x\to y$
using exactly $a$ multiplications and $b$ divisions.
The [windows][windows] depend only on $x\bmod128$.
We used the published Python checks at this revision, which
passed the 71,958 pairs, 15,189 cover nodes, and the independent
21,671,439 small-case comparisons. We did not rebuild the
authors' Lean certificate. This result and the exponential sum
input in [Short](../bulk-digits/Short.md) are external to the
path construction.

For a direct connection the interval of possible $r$ can have
relative width of order $1/x$. Instead we use variable intermediate
endpoints at a fixed geometric contraction. This gives a **fixed**
rectangle target for a two-dimensional oscillating sequence.

## Forward descent

For each sufficiently large source $x$ choose an open interval
$(l,h)\subset W_x$ in $(0,2)$, one choice for each residue.
Put $t=\{a\log_2 3\}$ and $b=\lfloor a\log_2 3\rfloor+1$.
For $1/8<t<1/4$ the ratio is $r=2^{1-t}$.
We seek $y=3k+1$ such that
$$
             \frac{x2^t}6+\frac{(1/2+l)2^t}6
         < k+\frac13 <
             \frac{x2^t}6+\frac{(1/2+h)2^t}6 .                    \tag{2}
$$
The open subset of $(t,\{x2^t/6\})$ defined by this condition for
some translated integer contains a rectangle of fixed positive area.
For instance fix any interior $t$, place the point $1/3$ at the
midpoint of the translated interval modulo one, then use continuity
and if necessary move off the wrap. There are only 128 rows.
By [Short (1)](../bulk-digits/Short.md) and its fixed-tolerance
consequence we can hit the rectangle with
$$
              2\le a\le\lceil\exp(A(\log x)^{2/3})\rceil
$$
for a fixed $A$ large enough for all rows. Omitting two dates
costs a vanishing fraction. Equation (2) gives precisely the
input criterion and $1\le y\le 3x/4$ for large $x$.

## Backward descent

For a large unit target $y$, take instead $b=\lfloor a\log_2 3\rfloor$
and $1/3<t<2/5$. Then $r=2^{-t}>133/200$. Require
$$
                 \{y2^{-t}/24\}\in(3.11/24,3.70/24).
$$
This is a fixed rectangle again, giving the same bound on $a$
with $y$ in place of $x$. Put $x=24\lfloor y2^{-t}/24\rfloor+2$.
Then $x$ is a positive unit with $x\equiv 2\bmod8$ and
$d\in(.61,1.20)\subset W_x$. The criterion supplies $x\to y$,
with $x\le 17y/20$. This time the new smaller integer is a
**predecessor** and can be used recursively as a target.

## Assembly, effectivity and checks

Descend from the two ends to bounded size, then use the pinned
all-pairs theorem only on the finitely many bounded pairs.
There are $O(\log M)$ segments and each costs $O(1+a)$
steps, proving (1). Only existence of a finite threshold was used.

Here is a uniform procedure requiring no choice of that threshold.
Try budgets $B=2,4,8,\ldots$. For each current endpoint try all
$a\le B$ in increasing order, the prescribed $b$ being available
by the bit length of $3^a$. Test exact rational window membership,
the unit condition and the appropriate contraction, allowing also
$x\to 1$ or $1\to y$ when guaranteed by the criterion. When no
contracting choice exists on a side, stop that side. Try a direct
connection of the two residual endpoints with $a\le B$, allowing
an initial run of at most $B$ multiplications to raise the source,
and $b\le 4B+4\lceil\log_2 M\rceil+10$. If unsuccessful restart
with doubled budget. For $B$ at least the bound above and a fixed
constant, the two residual endpoints are bounded and every such
pair admits the direct construction by the rotation argument in
the paper. This includes the case of equality by taking zero steps.
At a fixed $a$ the window inequalities give intervals for the
unknown integer endpoint. For forward contraction $r\ge1$ and for
backward contraction $r<1$ so at most a bounded number of candidates
need be tested. Each chosen link can be expanded by scanning the
fixed list of cuts, normalizing $r$ by terminal divisions and
reducing $a$ by at least one at each proper recursive step. A
bounded final table or bounded finite search finishes the word.
All operations cost polynomial time in $B+\log M$, including
intermediate states of bit length $O(B\log M+\log M)$.
Absorb these polynomial factors in the constant of (1).

[paths.py](paths.py) implements this procedure (using the
contracting choices and a direct residual connection).
Its inputs are just the two data files in the pinned repository.
Every successful construction is verified again from its raw
steps, independently of all estimates.

## A lower bound and a limitation of the method

Suppose $n>0$ and $2^k\mid n+1$, for instance $n=2^k-1$.
**Every** relaxed path to a smaller value needs more than $k$
divisions and must have peak strictly above $nk/\log_2 3$.
The integer version is checked in [Paths.lean](Paths.lean),
theorem `descent`. The same file checks the decomposition
and splice used in [One](One.md).

Indeed shadow the same word from $-1$ up through $k$ divisions.
After $a$ multiplications and $b\le k$ divisions the two values
differ by $(n+1)R$, $R=3^a/2^b$. The shadow remains a negative
integer, since this difference is even before any such division.
Write the states as $x,-z$ with $z\ge1$. Then $R\ge z$ by induction
and $x\ge nz\ge n$. In particular the path must reach its $k$-th
division and by then $a\ge k/\log_2 3$. Up to that point the
ratio $z/x$ starts at $1/n$, is unchanged at divisions, and drops by
$$
       \frac zx-\frac{3z-1}{3x+1}=\frac{x+z}{x(3x+1)}
                                      \ge\frac1P
$$
at a multiplication, where $P$ is the peak. The ratio stays
positive so $a/P<1/n$.

More generally, any single link using the window criterion
has $\sum_U 1/(3R)=1/2+d<5/2$ for its own prefix slopes.
This follows by evaluating the word at zero and dividing by
the terminal slope. Its peak is therefore at least $2ax/15$.
Small path length by this argument does not give linear height.

[paper]: https://github.com/Leeham06972452/relaxed-collatz-conjecture/blob/a6790f95a53b4ff213d022bc57b35788e68a719a/paper.tex
[windows]: https://github.com/Leeham06972452/relaxed-collatz-conjecture/blob/a6790f95a53b4ff213d022bc57b35788e68a719a/windows.txt
