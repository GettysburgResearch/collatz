# A finite-state obstruction allowing two-sided digit context

**PROPOSED.** Let $T$ be the shortcut $T(2n)=n$, $T(2n+1)=3n+2$.
Give a finite directed multigraph edges labeled by bits and carrying
arbitrary real costs. Every canonical positive binary string, read
low bits first, has a unique accepting path. The score $r(n)$ is
its sum of costs, optionally with initial and final state costs.
There is no assumption that a path is determined as it is read.
This includes either direction of deterministic reading and additive
scores depending jointly on states computed from both ends. For
the latter, guess the state from the far end and verify its updates
backwards with the specified final condition.

1. No such score tending to infinity, even with a bounded additive
   perturbation, can be nonincreasing under $T$ for all large $n$.
2. No such exact score bounded below can decrease strictly under $T$
   for all large $n$.

The proof makes a long rise while controlling the cost in three
different parts of the inputs. It uses ordinary integers throughout
the comparison. All logarithms are binary.

## 1. Paths on long blocks

Restrict the accepting language to inputs prime to three by a product
with a finite automaton. Trim to states and edges on accepting paths.
Between fixed endpoints each word has at most one path, since two
could be completed using the same entering and exiting paths.
Thus at most $O(2^l)$ paths have length $l$. Each strongly connected
component has adjacency spectral radius at most two, with equality
for at least one component since $\gg2^l$ words of length $l$
are accepted. Call the components with equality full.

In a full component take the stationary edge weights of maximal
entropy. Explicitly, with positive right Perron vector $v$, give
each edge from $i$ to $j$ probability $v_j/(2v_i)$ at $i$ and use
the stationary distribution of this finite irreducible chain.
Let $\mu$ be the largest mean cost over these full components.

Call a sequence of blocks with lengths tending to infinity fair
if every fixed word of length $d$ has limiting frequency $2^{-d}$.
On any paths spelling fair blocks the upper limit of mean cost is
at most $\mu$. Within a single full component the mean cost tends
to the specified stationary mean.

Indeed pass to a subsequence with limiting frequencies of all
finite paths. They are stationary, since endpoints have vanishing
weight. The entropy of any $l$ successive edges is at least $l$
by the bit projection. It is at most the entropy of the initial
state plus $l$ times the conditional entropy of a single outgoing
edge given its state, by the chain rule. Hence the latter entropy
is at least one. Stationary edge mass is supported on strongly
connected components and splits into a mixture on them. On each
component of radius $\rho$ the conditional entropy is at most
$\log\rho$, with equality only for the indicated Perron chain
using $\rho$ instead of two. Indeed compare the edge probabilities
at each state with $v_j/(\rho v_i)$ by nonnegativity of relative
entropy. The terms in $\log v$ telescope by stationarity.
This proves the assertions and excludes paths of fair blocks
entirely inside a component of smaller radius.

## 2. Many target words in one high ternary residue

Fix a full component with mean $\mu$, a state there and fixed paths
into and out of that state giving acceptance. We show the following.
For all sufficiently large $p$, there is a length
$l=3p\log 3+O(1)$ and a unit residue $r_p\bmod 3^d$, with $d\ge1$
fixed, such that for **every** $c\equiv r_p\pmod{3^d}$ there
are $\gg 2^l/3^p$ accepted words of length $l$ representing
integers $y\equiv c\pmod{3^p}$, using only this component apart
from the two fixed paths.

Take two distinct loops $A,B$ at the state of the same length
$h$ and let $\Delta$ be the difference of their represented
integers. They exist since, for all sufficiently large multiples
$n$ of the component period, the number of loops of length $n$
is $\gg 2^n$ by the finite Perron theorem. Their labels are
distinct. Put $d=\nu_3(\Delta)$. In fact every loop of length $h$
gives the same residue modulo three. Otherwise a concatenation
of sufficiently many such pairs of choices, with the two fixed
paths, would have all residues modulo three by independently
adding units, impossible for this accepting language.

Put $q=3^p$. Choose a multiple $n$ of $h$ with
$\log q\le n<\log q+h$. Restrict the length-$n$ loops to a
largest single class modulo $3^d$. Their number is $\gg2^n$.
For the integer $X$ of a uniform such loop put
$S(t)=\mathbb E\exp(2\pi i tX/q)$. By orthogonality
$$
               \sum_{t\bmod q}|S(t)|^2\le C
$$
with fixed $C$, since each class occurs at most $2^h+1$ times.

Concatenate two independent such loops and a third one padded
with $j$ copies of a fixed loop on the low side and $s-j$ copies
on the high side. Here $s$ is a large fixed integer, $j$ uniform
from zero to $s-1$, and the fixed loop length $a$ is a multiple
of $h$ with $2^a\equiv1\pmod{3^d}$. All choices have the same
residue modulo $3^d$ since even the third loop length $n$ is a
multiple of $h$, and a length-$a$ loop made of repetitions of $A$
can be chosen with represented integer zero modulo $3^d$ by
further tripling the length sufficiently many times.

For characters of order greater than $2^{as}$, the third
coefficient has magnitude at most
$$
         s^{-1}\sum_{j=0}^{s-1}|S(2^{aj}t)|\le\sqrt{C/s}
$$
by distinctness of the arguments. The first two coefficients
have product with sum of magnitudes at most $C$ by
Cauchy–Schwarz. Concatenation only multiplies arguments by
fixed units. Choose $s$ so $C\sqrt{C/s}<1/2$.

Append a bounded number of independent slots for $A$ or $B$.
For a fixed $D>d$ with $3^D>2^{as}$ these choices allow every
residue modulo $3^D$ in one class modulo $3^d$, since changing
a slot adds $\Delta$ times a power of two. After dividing by
$3^d$ each change is a unit modulo $3^{D-d}$. Adjoining the
translate by a unit strictly enlarges any nonempty proper
residue set, so $3^{D-d}-1$ slots suffice. Choose one realization
of each residue, uniformly among the residues, independently of
the preceding loops. This kills every Fourier coefficient of
order greater than $3^d$ and at most $3^D$.

With the fixed entering and exiting paths included, the complete
integer still has fixed residue $r_p$ modulo $3^d$, necessarily
a unit. Fourier inversion gives probability at least
$(3^d-1/2)/q$ at every compatible residue, since characters of
order at most $3^d$ all contribute positively there. Each
individual word has probability $O(2^{-3n})$ by conditioning
on the padding and final slots. This proves the claim.

## 3. A tunable rise

Take $m$ a sufficiently large fixed integer and let $k$ tend
to infinity. Prescribe the chronological **parity** word
$$
                     1^m\,0\,1^k\,0^B.
$$
The first $m+1$ steps take the negative rational
$c_*=-1-(2/3)^m$ to $-1$, and the next $k$ fix $-1$.
Thus the first $m+1+k$ ordinary low input digits agree with
the 2-adic digits of $c_*$ by parity uniqueness. Write
$p=m+k+1$ and choose bounded $B\ge0$ so
$-2^{-B}\equiv r_p\pmod{3^d}$. This is possible since two
generates the units modulo $3^d$, by squaring modulo three
and then noting each cubing increases by one the valuation
of the difference from one.

For this word of length $H=m+1+k+B$, write the affine map as
$y=(3^{p-1}x+C_W)/2^H$. Choose its target residue
$$
                   y\equiv (3^{p-1}+C_W)2^{-H}\pmod{3^p}.
$$
It is $-2^{-B}\bmod 3^d$ for $k\ge d$, by the final $k$ odd
steps followed by $B$ halvings. Thus §2 supplies
$\gg2^l/3^p$ targets. Each gives an integer
$x=(2^H y-C_W)/3^{p-1}\equiv1\pmod3$.
The endpoint identity forces actual parity by reduction
modulo two and iteration. All these starts are positive for
large $k$, of length
$$
              l-(\log 3-1)k+O(1),
$$
since $C_W\le3^H$, $l=3p\log3+O(1)$. The whole segment stays
above any fixed floor, already by allowing $H$ successive
halvings as a lower bound.

We may choose the targets with fair digit strings and with fair
remaining high digits of $x$ after its fixed low $p$ digits.
Indeed for each of the boundedly many possible input lengths
the free high strings have length $l-p\log 3+O(1)$, and all
selected inputs are distinct. For the targets, split their low
$\lfloor\log q\rfloor$ digits and the remaining high digits,
$q=3^p$. Each high string occurs at most once within the residue
class because the low interval has length at most $q$. Each low
string occurs $O(2^l/q^2)$ times since $q$ is odd. Thus in each
of these three blocks a vanishing fraction of exceptional binary
strings excludes only $o(2^l/q)$ choices. Uniform long strings
have the required limiting frequencies by the elementary law of
large numbers on nonoverlapping positions for each fixed test.
One may impose increasingly many tests by diagonal selection.

## 4. The cost contradiction

The periodic 2-adic digits of $c_*$ become fair as $m$ increases.
Indeed the rational has denominator $3^m$ and lies in $(-2,-1)$.
After deleting its $m$ initial ones in base two, its ordinary
real value becomes $-1-3^{-m}$. The next digit is zero,
placing the real value in $[-1,0]$. There the negated
values follow ordinary doubling in reverse, since deleting bit
$a$ sends $z$ to $(z-a)/2$. The resulting periodic phases run
through the unit fractions modulo $3^m$ by the order of two.
Their frequencies in each fixed dyadic interval tend to the
length of that interval, which proves the claim after reversing
the bits.

Consequently, given $\epsilon>0$, take $m$ sufficiently large
that every path on long initial segments of these digits has
mean score at most $\mu+\epsilon$. Otherwise select $m$ tending
to infinity and lengths sufficiently long compared with each
period to contradict §1. The same reasoning ensures no component
of smaller radius admits arbitrarily long portions of this periodic
tail, by considering the finitely many starting phases for fixed $m$.

If $\mu>0$, §1 now gives
$$
       r(y)=\mu l+o(k),\qquad
       r(x)\le\mu(l-(\log3-1)k)+\epsilon k+o(k).
$$
Taking $\epsilon<\mu(\log3-1)$ contradicts nonincrease, even
with a bounded perturbation. For a proper unperturbed score
every cycle has positive total cost by pumping an accepting
path, so $\mu>0$ is automatic if the perturbed score tends to
infinity.

For the strict case suppose the exact rank is bounded below.
Every cycle has nonnegative cost, so $\mu\ge0$. If $\mu=0$,
all cycles in full components have zero cost, by subtracting
a small positive multiple of each cycle from the positive
stationary circulation and decomposing the remainder into cycles.
For the high digits of $x$ we may also exclude strings containing
a subblock of length $A\log k$ read entirely in a smaller-radius
component. This costs a vanishing fraction by the exponential
bound on their word counts and a union bound with $A$ large.
The fixed low block allows only bounded portions in such
components as above. After cycle deletion this gives
$r(x)=O(\log k)$.

The number of distinct ranks below $O(\log k)$ is polynomial
in $\log k$. Indeed remove simple cycles until a simple path
remains. Only finitely many simple cycle costs occur, and every
positive one has a fixed positive lower bound. This contradicts
$H$ strict decreases for the actual orbit, all of whose members
are prime to three. This proves both assertions.
## Scope and related work

For other finite descriptions of rankings see
[Nashida's matrix interpretation barriers](https://doi.org/10.5281/zenodo.23397105),
[normal witnesses, rStation 40](https://rstation.ai/problems/collatz/papers/40)
and [rStation 45](https://rstation.ai/problems/collatz/papers/45).
Here the comparison is directly on positive integers and requires
a single accepting path. The argument does not assume a matrix
interpretation of rewriting rules. No priority or subsumption
claim is intended. The Fourier step is related to
[PR 241, RESIDUES](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/peers/RESIDUES.md).

The [automatic comparison obstruction](CLIQUE.md) is a different
test. Comparing two total costs on long digit strings may require an
unbounded counter. Neither obstruction rules out arbitrary rankings,
nor do the long finite rises produce a nonconvergent integer.
