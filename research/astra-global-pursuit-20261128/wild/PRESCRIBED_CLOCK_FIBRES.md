# Separated ordinary inverse trees at a prescribed clock and source residue

Fix any positive odd target $a$ prime to three. For every large
integer $k$, choose **one** total $d$ with $|d-2k|\le\sqrt{k}$.
Fix a positive integer $h$ and a unit residue $v\bmod 3^h$, and put
$A=3^k/2^d$. At every successive block of $k$ ordinary odd inverse
steps require the **same exact division total** $d$ and the **same
terminal source residue** $v\bmod3^h$. Then the set of attainable
limiting real offsets contains a separated compact set of dimension at
least

$$
  1-\frac{\tfrac12\log k+h\log 3+O(1)}
                {d\log2-k\log3}.                                       \tag{1}
$$

The constant is absolute. The bound holds uniformly also for $h$ varying
with $k$ provided $1\le h\le\delta k$ and the resulting branching
lower bound below is at least two. The contained compact set lies
in an absolute bounded interval independent of the root. Every finite
prefix in its construction is the actual inverse itinerary of a positive
odd integer, recoverable by forward iteration. At a nonperiodic root
all prefixes first hit the root at the indicated odd depth. At a
periodic root the result includes a cylinder consisting of first-hit
rays, by taking one initial off-cycle parent; its initial clock and
its initial residue are then accounted for separately.

**Prior context.** [Weaver 175 v1, Theorems 1–3](https://rstation.ai/problems/collatz/papers/175/v1)
already gives singular continuous, exact-dimensional-one natural
correction laws on positive-mass minimum cells, and stringent
necessary conditions for positive length of the closed support at
a specified integer. The point here is the uniform **exact calendar
and repeated arithmetic restrictions** on a separated subset, including
targets outside a positive-mass minimum cell. This construction makes
no lower bound on the Lebesgue measure of that subset or of the full
fibre, and makes no claim that the canonical ray law selects it with
positive probability.

## Construction

The input is the uniform bounded-offset fixed-total floor from
[Weaver 202 v1, input 2](https://rstation.ai/problems/collatz/papers/202/v1).
In that notation, a length-$k$ word with total $d$, read outwards
from a target $y$, gives offset $\beta$ and source $x=(y-\beta)/A$.
For a prescribed unit endpoint $y$, apply the floor at class
$\beta\equiv y-A v\bmod3^{k+h}$. This is a unit class. It supplies
at least
$$
                   c A^{-1}3^{-h}/\sqrt k                                \tag{2}
$$
words with $0<\beta\le F$. The resulting $x$ has the prescribed
residue modulo $3^h$. The ternary congruence gives positive odd
ordinary integer states at every inverse step. The source $x$
determines the entire word by its forward valuations and $y=\beta+Ax$.
Consequently the offsets of distinct words at the node are separated
by at least $2A$ (in fact at least $2\cdot3^h A$).

For $k$ large we have $A<1/2$. Put $L=2F+1$.
Every possible block map $r\mapsto\beta+Ar$ sends $[0,L]$ into
$[0,L]$. Greedily select a subfamily of its offsets whose successive
distances exceed $(L+1)A$. Since the original offsets are $2A$-separated,
this loses at most a constant factor depending only on the absolute
$F$. Choose exactly
$$
                 m=\lfloor c' A^{-1}3^{-h}/\sqrt k\rfloor
$$
such words at every node, using a sufficiently small absolute $c'$.
All the child intervals $\beta+A[0,L]$ have gaps at least $A$.
Repeat at their actual integer endpoints. At the $j$th generation
the cylinder intervals have length $L A^j$, two distinct ones have
distance at least $A^j$, and the uniform tree probability gives each
mass $m^{-j}$. A test interval of radius $r$ with
$A^{j+1}<r\le A^j$ meets at most three generation-$j$ cylinders.
The elementary mass distribution bound therefore gives Hausdorff
dimension at least $\log m/\log(1/A)$, proving (1).

Each infinite itinerary gives the convergent sum of its successive
block shifts, with remainder bounded by $L A^j$ at its $j$th
generation. These points also belong to the support of the
canonical real integer fibre of [Weaver 19 v2, §9.2](https://rstation.ai/problems/collatz/papers/19/v2).
For clarity, positivity of the cylinder probability alone would
not show that its *unrestricted* real suffix is bounded by $L$.
We instead verify that zero is a support point at every possible
terminal state.

For any state $z$ the support of its canonical fibre lies in $[0,z]$.
On distinct-state inverse paths all of whose entries exceed $M$, the
sum of reciprocal entries is at most $T(M)\to0$ by the uniform
ordinary orbit packing estimate. Thus its infinite relative real
offset is at most $T(M)/3$ times the root height. To realize a
small endpoint offset at an arbitrary fixed odd unit root $x$, choose
a very large legal unit parent $y$ outside the future odd orbit of
every positive odd integer $\le M$, and outside any cycle of $x$.
Such a parent exists: each of the finitely many orbits has at most
one edge entering the nonperiodic root $x$; at a periodic root it has
at most one off-cycle entrance to that root. The infinite set of
unit parents thus loses only finitely many. Every inverse suffix from
$y$ then has distinct states exceeding $M$ and so has real offset at
most $y T(M)/3$. The real offset from $x$ through this edge is at most
$2^{-e}+3\cdot 2^{-e}y T(M)/3\le 2^{-e}+x T(M)/3$.
This cylinder has positive canonical probability. Letting $M$ and
then $e$ grow proves $0\in\operatorname{supp}\mu_x$.

Every finite chosen prefix offset is therefore in the support at $a$,
by positivity of its canonical edge probabilities and the affine suffix
rule. The compact limiting set lies there by closure. The direct geometric
construction of (1) itself uses only the bounded-offset word floor.

## A physical interval consequence of the same floor

For any actual interval $[X,X+H]$ and every odd ternary unit
$$
                     A X+F\le y\le A(X+H),                              \tag{3}
$$
at least the count (2) of distinct odd starts in that interval, each
congruent to $v\bmod3^h$, have $y$ as their $k$th odd iterate and
have total division clock exactly $d$. Indeed each source is
$(y-\beta)/A$, and (3) puts every word from the floor inside the
specified interval. For a set of targets the rows are disjoint.
For a fixed $k$, distinct division totals also correspond to disjoint
source rows, permitting simultaneous counting for the whole central
band. The endpoint interval can be nonempty once $H$ is a large
multiple of $A^{-1}$, even when $2^d$ is much larger than $H$.
The absolute $F$ has to be retained when the requested output width
is small.

Neither the large dimension of a fixed-clock fibre nor (3) guarantees
an inverse source in every interval of subpolynomial additive length
at an arbitrarily prescribed high height. The critical issue is a hit
in a specified shrinking range of offsets or a comparison between
different physical calendars.
