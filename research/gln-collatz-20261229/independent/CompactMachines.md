# A compact digit machine with finite-valued output collapses to finite states

**PROPOSED, written argument.** This applies to the infinite p-adic
machines of [constantterm/gln, PCurvature/Units/Defs.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Defs.lean).
Neither trace integrality nor the GL project's final conclusions enter.
The result is an obstruction and a proof criterion. No automatic
representation of the actual Collatz basin is assumed or obtained.

## Statement

Let $K=\mathbb C_p$, with its usual complete ultrametric norm.
Let $X$ be a Banach space over K, $v\in X$, $\ell\in X^*$ continuous,
and $A_d$ a finite alphabet of bounded linear maps. Use row action,
$A_{d_1\ldots d_k}=A_{d_1}\cdots A_{d_k}$.
Suppose each $A_d$ maps the unit ball into a **compactoid** set.
Here that just means a bounded set which, for every $\epsilon>0$,
lies within $\epsilon$ of some finite-dimensional subspace. Suppose
$$
                         \sup_w |v A_w\ell|<\infty.
$$
Then for every $\eta>0$ the scalar series $w\mapsto vA_w\ell$ is
uniformly approximated within $\eta$ by a finite-state output machine.
Consequently any decoding which is constant on distances below a
fixed positive threshold gives an ordinary finite-state function.
In particular a finite-valued series of this kind is itself finite-state.

There is **no** hypothesis that the operators are contractions or that
their products are uniformly bounded. There is also no assumption of
spherical completeness. One cannot use local compactness of $K$ here.

In the GL definition take $X=c_0(I,K)$, the row space with the sup norm.
The initial row tends to zero and the terminal column is bounded.
The bound $|(A_d)_{ij}|\le c_j$, where $c_j\to0$ outside finite sets,
ensures well-defined row actions by ultrametric summation. Their tails
on the unit ball are uniformly small. This gives precisely the required
compactoid property by cutting off the target coordinates.

## 1. Two Banach-space facts

A space of **countable type** has a sequence with dense linear span.
In such a space $Y$, any finite-dimensional subspace $F$ admits a
projection of norm at most 2. Start with the identity on $F$. Adjoin
vectors of a dense spanning sequence one by one. On adjoining a vector
$x$ outside the current finite-dimensional domain $D$, choose $y\in D$
with $\|x-y\|\le(1+\delta)\operatorname{dist}(x,D)$ and set the new
map to zero on $x-y$. For $d\in D$ and $c\in K$ we have
$$
 \|d\|\le\max(\|d+c(x-y)\|, |c|\|x-y\|)
          \le (1+\delta)\|d+c(x-y)\|.
$$
The norm grows by at most $1+\delta$ at this step. Choose the successive
factors with product at most 2 and extend by continuity. The same proof
extends a bounded scalar functional from a finite-dimensional domain
with factor 2. This uses only completeness of the target.

**Separation lemma.** In a Banach space $Y$ of countable type, let
$u_j$ be a compactoid sequence. Suppose a family of continuous linear
functionals separates the points, and $f(u_j)\to0$ for each member f.
Then $\|u_j\|\to0$.

For a proof, otherwise pass to a subsequence of norms at least $c>0$.
There are finite-rank maps $P_m$ with
$\sup_j\|u_j-P_mu_j\|\to0$ by the projection construction.
Taking a sufficiently accurate one and a coordinate in its finite
range, we have a bounded linear functional g with $|g(u_j)|$ bounded
away from zero on a further subsequence. Divide each vector by $g(u_j)$
so that $g(u_j)=1$. Uniform approximation by the $P_m$ is preserved.

Let $E$ be the closed span in $\ell^\infty(\mathbb N,K)/c_0$ of the
constant sequence 1 and the classes of all the scalar coordinates of
the sequences $(P_m u_j)_j$ in fixed finite bases, for all m.
This is of countable type. Extend the functional $1\mapsto1$ to E
with norm at most 2 as above. Denote it by $\Lambda$. Apply it
coordinatewise to $(P_m u_j)_j$, obtaining $y_m\in Y$.

To check convergence without dimension-dependent constants, for each
continuous linear form h on Y of norm at most one,
$$
 |h(y_m-y_k)|\le2\sup_j\|(P_m-P_k)u_j\|.
$$
Forms of norm at most 2 recover a fixed fraction of the norm of any
nonzero vector, by extending a functional on its line and using a
scalar of absolute value between half the line norm and the line norm.
Here the value group of $\mathbb C_p$ is dense. Hence the $y_m$
are Cauchy. Their limit y has $g(y)=1$. But every separating f has
$f(y)=0$, since $f(P_m u_j)$ converges uniformly in j to $f(u_j)$
as $m\to\infty$, and the latter sequence belongs to $c_0$.
This contradiction proves the lemma.

## 2. Bounding the observable part

Restrict to $Y=\overline{\operatorname{span}}\{vA_w\}$, and divide
by the closed invariant subspace $Z=\{x\in Y:xA_w\ell=0\ \forall w\}$.
The quotient $V=Y/Z$ is Banach of countable type and the observations
$x\mapsto x A_w\ell$ separate points there. All digit maps still have
compactoid images of their unit balls. For the restriction to Y, if an
image set in Y is approximated in X by a finite-dimensional space F,
approximate the part of F near Y from within Y as follows. In finite
dimension choose a basis of $F\cap Y$ and lift a basis of the image of F
in $X/Y$ that is 2-orthogonal, meaning that the norm of any linear
combination controls each weighted coordinate within factor 2.
Such a basis is obtained by successively subtracting near-best
approximations to the previous span, as in the projection argument.
Adjust each lift by an element of Y to have norm at most twice the
norm of its quotient. The differences between original and adjusted
lifts belong to Y. These differences together with $F\cap Y$ span a
finite-dimensional subspace of Y approximating each nearby point of Y
to within four times the original accuracy. For passing to V lift its
unit ball to the ball of radius 2 in Y and project the approximants.

Continue to write v for its image. The quotient orbit $x_w=v A_w$
is bounded. Otherwise choose words w giving unbounded successive record
norms among all words of length at most $|w|$. Write $w=u d$, passing
to a subsequence with fixed d. Multiply $x_w$ by scalars bringing
its norm between $1/2$ and 1. The rescaled $x_u$ are bounded by 1.
Therefore the rescaled $x_w$ form a compactoid sequence. Each fixed
observation tends to zero by the scalar hypothesis and rescaling.
The separation lemma gives a contradiction.

In fact $\sup_w\|A_w\|_V$ is finite. Uniformly in d, approximate
$x A_d$ for $\|x\|\le1$ within $1/2$ by linear combinations of a
fixed finite set of $x_u$ with bounded coefficients. This follows from
the compactoid property, bounded coordinates in a fixed finite basis,
and density of the span of the $x_u$. Applying a further word of
length at most n to these combinations leaves them bounded by a
constant C independent of n, by the orbit bound just proved. Thus
$B_n=\max_{|w|\le n}\|A_w\|$ satisfies
$$
                    B_{n+1}\le\max(1,C,B_n/2).
$$
The value group is dense, so one may compute operator norms by the
supremum on the unit ball. This proves the assertion. Use the
equivalent ultrametric norm
$\|x\|_* = \sup_w\|x A_w\|$ in which all digit maps are contractions.

## 3. Uniform approximation for unbounded word lengths

Work in this new norm. Project the compactoid images of the unit balls
onto a common finite-dimensional F containing v, with arbitrarily
small operator error $\delta<1$, by the projection construction.
The maps $B_d$ obtained by applying $A_d$ then projecting have norm
at most one by the ultrametric inequality. Consequently
$\|v A_w-v B_w\|_*\le\delta\|v\|_*$ **for every word**, by induction.
There is no word-length factor.

On F approximate all the finitely many matrix entries and those of the
initial vector and output functional by elements of
$\overline{\mathbb Q}_p$ inside $\mathbb C_p$. Finite-dimensional norm
equivalence allows arbitrarily accurate operator approximation.
The new maps still have norm at most one, and the same induction gives
uniform scalar output accuracy. All the approximating data belong to
one finite extension of $\mathbb Q_p$. Inside its finite-dimensional
coordinate space, a bounded set is totally bounded. The reachable
vectors therefore have finitely many classes modulo any fixed
small norm ball. The maps are contractions, so these classes support
deterministic digit transitions. Choosing any reachable representative
for each output gives the required finite-state approximation.

For a threshold decoding of the original series, choose accuracy less
than the threshold and assign to each final state the decoding of any
actual word reaching it. All such words agree by the ultrametric
inequality.

## 4. The Collatz consequence, including the ordinary-source issue

Use $T(2n)=n$ and $T(2n+1)=3n+2$. Suppose a binary function h on
the positive integers satisfies $h(Tn)=h(n)$ and is decoded with a
fixed positive separation margin from a bounded scalar machine as
above, reading ordinary base-b digits in either order. Require the
boundedness on all digit words, for example through the usual convention
that padding does not alter the scalar output. Then **h is constant**.

Indeed the machine theorem makes h automatic. Here is a short proof
of the needed obstruction, also giving an independent connection to
[PR 200](https://github.com/GettysburgResearch/collatz/blob/eb91086951b66923787f696801f0c3ca52a0077d/research/regularity-rigidity-20261124/AUTOMATA.md).
For each nonempty color choose an odd unit q modulo 3 of that color
by taking an odd shortcut and removing powers of two. Its color occurs
on arbitrarily long intervals by [the elementary merging argument](../first-pass/Inertia.md)
for this map. Each color also intersects every interval $[aX,b'X]$
with $0<a<b'$ for all sufficiently large X. To see this, in the
ancestry of q take j inverse odd steps $y\mapsto(2^e y-1)/3$, each
time choosing arbitrarily large e with $2^e y=4\pmod9$. These
predecessors remain odd units. Their binary logarithms modulo one
approximate $\log_2 q-j\log_2 3$ as closely as desired for each fixed
j by making all e sufficiently large. Irrationality of $\log_2 3$
gives a finite collection of such ancestors whose logarithms meet
every open arc of length $\min(1,\log_2(b'/a))$. Doubling preserves
color, so the desired intersection follows for all large X.

An automatic classifier can be read most-significant digit first,
using reversal of regular languages if needed. Arbitrarily long
monochromatic intervals contain whole aligned base-b blocks with
arbitrarily many free suffix digits. Among the finitely many prefix
states preceding these blocks, one occurs for unbounded suffix
lengths k. Fix one positive canonical prefix t leading to that state.
The intervals $[t b^k,(t+1)b^k)$ have that one color for those k,
contradicting the other color's macroscopic intersections.

Thus a separated, uniformly bounded p-adic digit-machine construction
for membership in the basin of 1 would settle both cycles and escape.
The converse is trivial under convergence. No such construction for
that label follows from finite-time simulations, individual legal
inverse words, or the GL theorem on differential equations.
