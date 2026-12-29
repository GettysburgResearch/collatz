# Entropy gain at half the height

**Explore · PROPOSED, written proof.** Use binary logarithms.
The input is [Windows](Windows.md), including its classical
finite-place Subspace Theorem dependency. For a set of states
of one ordinary orbit we can use the pair-energy bound of
[Energy §§1,4][energy]. High-order addition need not preserve
the entropy deficit of a single path. Here we use an implication
in the other direction. Too little entropy in three readings of
a **single** path forces large pair energy of its states.

### A consequence for ordinary trajectories

Let $x_i$ be $k$ consecutive **distinct** positive odd states
with $2^{g_i}x_{i+1}=3x_i+1$, $g_i\ge1$. Suppose they all lie
in $[2^N,2^{N+o(N)}]$, where $k\ge2^{\delta N}$ for a fixed
$\delta>0$. Let $i$ be uniform among these dates. Write $H_l$
for the entropy of $x_i\bmod2^l$, equivalently of the next $l$
ordinary shortcut parities including the current parity. The
equivalence uses the bijection for
$T(2x)=x,\ T(2x+1)=3x+2$ in [Columns §1][columns].
There is an absolute $\eta>0$ with
$$
                 \boxed{\displaystyle H_{\lceil N/2\rceil}
                    \ \ge\ (1/2+\eta)\log k .}                  \tag{1}
$$
This holds for all sufficiently large $N$. The upper and lower
entropy bounds need to be on a comparable linear scale as here.
If the input segment is one lap of a primitive cycle, all
readings can be cyclic. By distinctness, a complete reading of
$N+o(N)$ bits, taking enough bits for the upper height, has
entropy $\log k$. Thus a linear entropy profile all the way
from length zero to that length is impossible.

This does not exclude a cycle whose entropy is higher than
that line and saturates early. No upper height restriction
on all cycles is asserted.

## 1. A three-label inequality

Let $\mathcal X$ be a set of $K$ integers in a translated
interval of length $2^{N+o(N)}$, with $N\to\infty$. Its pair
energy is
$$
 E=E(\mathcal X)=\#\{(x_1,x_2,x_3,x_4)\in\mathcal X^4:
                                  x_1-x_2=x_3-x_4\}.
$$
Attach to $x\in\mathcal X$ three labels $A(x),B(x),C(x)$
in abelian groups. Use the following assumptions, with
$D=2^{o(N)}$ at least one.

1. For any two labels, the two label differences on a pair
   $(x,y)$ determine $x-y$ with at most $D$ possibilities.
2. Given $x-y$, each label difference has at most $D$
   possibilities.

A consequence of 1 is that two labels themselves determine $x$
up to $D$ choices, by subtracting a fixed member's labels.
Both assumptions persist on every subset.

For the support sizes $a,b,c$ of these labels we have
$$
               \boxed{\displaystyle
        E\ge \frac{K^{12}}{2^{o(N)}(abc)^6}.}                   \tag{2}
$$
If $X$ is uniform on $\mathcal X$ then
$$
  \boxed{\displaystyle
       H(A(X))+H(B(X))+H(C(X))
                          \ge 2\log K-\tfrac16\log E-o(N).}      \tag{3}
$$

For example, each label can consist of a fixed number of
scalar readings (1) in Windows with nonzero integer rows,
using any deterministic choices of the allowed errors.
It suffices that the union of intervals in **any two**
labels have length at least $N-o(N)$. Indeed subtracting
two readings gives (1) of Windows on the input difference,
at a factor of two in the error and in the length of the
input interval. The scalar formula gives 1. Directly
subtracting the real approximations in (1) of Windows gives
2. The same argument applies if some common readings were
frozen, giving differences zero, and it is only together with
these readings that any two labels cover the required length.

### Rectangles and differences

Reorder the labels to make $c=\max(a,b,c)$. Form a simple
bipartite graph of the pairs $(A(x),B(x))$. Keep one witness
$x$ per edge and mark it with its $C(x)$. Write $m$ for
the number of edges, so $m\ge K/D$. In each row or column
of this graph the multiplicity of any mark is at most $D$.

Count ordered rectangles, allowing equal opposite vertices.
Their number is at least $m^4/(a^2b^2)$. Indeed summing
common-neighbor counts for pairs of left vertices gives the
sum of squares of the right degrees, at least $m^2/b$.
Summing their squares counts the rectangles. Discard rectangles
whose two left vertices have fewer than
$L=m^2/(2a^2b)$ common neighbors, or whose two right vertices
have fewer than $R=m^2/(2ab^2)$ common neighbors. These two
losses are at most $a^2L^2$ and $b^2R^2$. At least half the
stated lower bound remains.

Take a surviving pair of left vertices $u,u'$. For every
common neighbor, subtract the two witnesses in those rows
at that column. The two label differences are $u-u'$ and zero.
Thus there are at most $D$ witness differences and at most
$D^2$ mark differences. Some mark difference occurs at least
$L/D^2$ times, giving at least $L/D^3$ distinct ordered pairs
of marks by the multiplicity bound in one row.
There are at most $c^2D^3/L$ such popular differences of marks.
Using the mark difference and the zero column difference,
assumptions 1 and 2 bound the number of possible $u-u'$ by
$c^2 D^5/L$. Similarly the number of right differences is
at most $c^2 D^5/R$.

An ordered rectangle gives its ordered pair of diagonally
opposite witnesses, which in turn identifies the rectangle.
The number of possible differences on these witness pairs
is at most $c^4 D^{11}/(LR)$ by 1. Cauchy–Schwarz gives
$$
 E\ge \left(\frac{m^4}{2a^2b^2}\right)^2
                  \frac{LR}{c^4D^{11}}
    = \frac{m^{12}}{16 a^7b^7 c^4 D^{11}}
    \ge\frac{K^{12}}{16(abc)^6D^{23}},
$$
where $c^2\ge ab$. This proves (2). The argument counts
actual rectangles in the joint support, so it requires no
independence of any two labels.

### Entropy

Partition $\mathcal X$ by the integer parts of the three
self-informations $-\log\Pr(A=A(x))$, etc., under the
**original** uniform law on $\mathcal X$. There are
$O((N+1)^3)$ classes. The union of classes of size less
than $K2^{-\sqrt N}$ has negligible mass. On a remaining
class, use (2) with the restricted graph and bound its
energy by $E$ from above. The log size of each label set
on the class is at most one plus the corresponding integer
part. Hence the sum of the three self-informations at every
point of the class is at least
$2\log K-\tfrac16\log E-o(N)$. Average to obtain (3).

## 2. Applying the inequality

Take $\ell=\lceil N/2\rceil$, $q=\lceil\ell/\gamma\rceil$
with $\gamma=\log 3$, and start dates $0\le i<k-2q$.
Use $X_i=2^C x_i$ and the aligned integers $Y_{i,t}$ of
[Application §1](Application.md). These use a common $C=o(N)$,
and $Y_{i,t}=c_t X_i+O(2^{o(N)})$.
Use as the three labels
$$
                  Y_{i,t}\bmod2^\ell,\qquad t=0,q,2q .
$$
The three intervals $[\gamma t,\gamma t+\ell)$ are disjoint.
Each pair has total length $2\ell\ge N$, so §1 applies.

For each of the three **fixed** shifts $t$, the distribution
of $x_{i+t}$ uses all but $2q$ of the original starts
uniformly. Its residue entropy differs from $H_\ell$ by $o(1)$,
by conditioning on the omitted-set flag and using
$q\log k/k=o(1)$. To recover the aligned reading given the
residue of $x_{i+t}$ it suffices to specify a nonnegative
integer exponent bounded by $o(N)$. Hence each entropy in
(3) is at most $H_\ell+o(N)$.

Multiplication by a common power of two preserves pair energy.
By [Energy §§1,4][energy] there is an absolute $\tau>0$ for
which the entire segment has pair energy $O(k^{3-\tau})$,
hence so does the restricted set of $X_i$. Indeed choose a
single fixed $\beta$ strictly between one and $125/117$
there and a sufficiently large fixed even order. The
interpolation gives a strictly positive power saving at order
four. Equation (3) now gives
$$
               H_\ell\ge (1/2+\tau/18)\log k-o(N).
$$
Since $\log k\ge\delta N$, we may use $\eta=\tau/36$ in (1).
In the cyclic case all starts may instead be retained, using
the same three fixed shifts.

**Scope.** Assumptions 1 and 2 in §1 concern differences at
the integer scale. Separate recoverability of $x$ from two
labels would not give the required control of the possible
differences when both labels of a pair vary.

[energy]: ../orbit-sums/Energy.md
[columns]: ../orbit-sums/Columns.md

### Local checks and conditioning

[Hereditary](Hereditary.md) proves a pair-energy estimate
on arbitrary subsets of a fixed ratio strip and applies
(3) conditionally. Run `python3 -B check_curvature.py` in
this directory with Python 3.9 or later and assertions
enabled. It checks the two rectangle counts and energy
inequalities on all 511 nonempty subsets of a three-by-three
grid with labels $x,y,x+y$, and the implication from
forbidden parity blocks to missing binary choices on
512 paths at depth nine. No asymptotic conclusion is
verified by these examples.
