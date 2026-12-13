# A conditional computable threshold for parity complexity

**PROPOSED, CONDITIONAL.** Assume the effective rational
Subspace Theorem, in the precise form of
[TANGENT (1)](../cycles/TANGENT.md) for rational forms.
We use the proposed proof there at
[PR 237, d9b487bf](https://github.com/GettysburgResearch/collatz/blob/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/cycles/TANGENT.md)
as an input. In particular this route assumes the separate
**Short logarithmic tangent vectors** statement of the
December 11 OpenAI Vojta preprint, with the effectiveness,
Euler-vector property and norm conventions listed in TANGENT.
We have not verified those inputs. The asymptotic theorems
in [HEIGHT_COST](HEIGHT_COST.md) and [FULL_LIMIT](FULL_LIMIT.md)
use only classical results without this effectiveness assumption.

## 1. Claim and the main issue

For the positive shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$,
take rational $B,D\ge0$ and $\epsilon>0$. Under the input above,
we can compute $n_0(B,D,\epsilon)$ such that (1) of HEIGHT_COST
holds for all $n\ge n_0$ with error at most $\epsilon$.
In particular if a fixed positive integer x escapes, its
parity complexity satisfies
$$
                          p(n)>D n
$$
for every $n\ge\max(n_0(1,D,1),\lceil\log_2 x\rceil)$.
One can then compute an unbounded lower rate for $p(n)/n$,
for example by using the positive integers D successively
and taking increasing thresholds. This makes no assertion
about practicality or the existence of an escape.

A direct appeal to an effective Subspace Theorem at every
line of HEIGHT_COST would leave many nonconstructive choices,
including the field of constant monomial ratios, degrees of
polynomial relations, and the sizes of the translated boxes.
Instead we enumerate finite lists of inequalities and exact
equalities. A finite list that is already impossible will
suffice. We give the details because the distinction between
an exceptional-set algorithm and a threshold is important here.

## 2. A finite arithmetic obstruction

Write $S=\{\infty,2,3\}$ and use binary logs. Fix the following
data, all finite.

* A bound A for log heights divided by n, a list of positive
  rational S-unit variables U and a list of nonzero rational
  labels integral outside S. Among the labels take a dictionary
  $b_1,\ldots,b_r$ and two labels z and Z. Require z integral.
* A prescribed identity
  $$
                  Z-z=\sum_{i=1}^r P_i(U)b_i,                     \tag{1}
  $$
  with fixed rational Laurent polynomials $P_i$. The left side
  can be zero, or a further nonzero S-integral label.
* A nonnegative rational H and positive rational slack t.
  Put $\ell_v(y)=n^{-1}\log_2|y|_v$ at this finite scale.
  Require
  $$
  \begin{split}
     \sum_{i=1}^r\sum_{v\in S}\ell_v(b_i)&\le H,\\
     \ell_\infty(Z-z)+H+t&\le\ell_\infty(z)
                                      \quad\text{if }Z\ne z,\\
             -\ell_2(Z)&\ge \ell_\infty(z)+H+t .
  \end{split}                                                       \tag{2}
  $$

We claim a **computable** bound on n for every such system,
using the conditional input. There is no a priori bound on
the size of the Laurent box used to obtain this claim.

### A finite list of possible constant ratios

For every fixed equation
$\sum_{i=1}^s c_i u_i=0$ with nonzero rational coefficients
and positive rational S-units, one can compute a finite list
of triples $(i,j,q)$, $i\ne j$, such that at least one
$u_i/u_j=q$ holds in every solution. Here $s\ge2$.
For two terms this is immediate. For more terms, scale all
coordinates by a common S-unit to make them primitive positive
integers. The product over S of their maximum norms is then
their maximum ordinary size M. On the hyperplane of the equation
use the first $s-1$ coordinates as variables. At each place
delete a largest coordinate and take the other coordinates
as forms. These form a basis by the nonzero coefficients.
Their product over S is $1/M$, since all the coordinates are
S-units. For $M>1$ this is strictly smaller than the
$-1/2$ power of the max norm of the first $s-1$ coordinates.
The effective input supplies finitely many proper rational
subspaces for the finitely many choices of deleted columns.
On each, take any nonzero linear equation among the first
$s-1$ variables and recurse on its nonzero terms. A one-term
equation permits no solution. Include the ratios at $M=1$.
This proves the claim even for equations with vanishing
proper subsums.

## 3. A computable collection of closed tests

Use formal expressions F that are finite rational linear
combinations of Laurent monomials in U times a single label
or 1. This includes the Laurent polynomials. For each expression
use a Boolean flag for being zero and real variables $L_v(F)$
for $v\in S$. When nonzero, these will represent normalized
log absolute values. All variables can be confined to fixed
compact sets. For instance a computable $A_F$ bounds the log
height of F divided by n by the elementary inequalities
$h(xy)\le h(x)+h(y)$ and $h(x+y)\le h(x)+h(y)+1$ on rationals.
Here h denotes ordinary log height. Take integer upper bounds
on the constants from coefficient sizes. Use intervals
$[-A_F,A_F]$, setting the logs of zero expressions to zero as
a dummy convention. No logarithm of zero will be used in
a comparison.

We enumerate the following tests. Each is a finite Boolean
combination using **only weak inequalities and equalities**
for the real variables, with alternatives joined by disjunctions.
Conditions on flags are finite discrete tests. Every test
has a computable threshold beyond which it holds on any
actual data in §2. Where a log inequality has a bounded
error before normalization, use all positive rational
relaxations in the enumeration.

* Encode the identity, flags and inequalities (1)–(2).
  Mark U-monomials, nonzero constants and designated nonzero
  labels nonzero. Nonzero constants have limiting logs zero,
  encoded using all rational tolerances. Require the sum
  over S of logs of any monomial to vanish. Require each
  S-integral label to have nonnegative log sum over S and
  z to have nonpositive finite-place logs.
* Encode exact equality by the zero flag on differences.
  Require its compatibility with addition, rational scalars
  and multiplication by Laurent polynomials. Equal expressions
  have the same flags and logs. For every polynomial P and
  expression F require $PF$ to vanish exactly when at least
  one factor does, and on the nonzero branch impose
  $L_v(PF)=L_v(P)+L_v(F)$. For nonzero $F,G,F+G$ impose
  $L_v(F+G)\le\max(L_v(F),L_v(G))$ with all positive rational
  relaxations, valid by the triangle inequality with error
  at most $1/n$. These requirements are enumerated for all
  expressions and pairings.
* Require the finite-ratio disjunction of §2 whenever a
  rational monomial relation with all coefficients nonzero
  has its zero flag set. Also require the implications
  $U^{k a}=q\Rightarrow U^a=q^{1/k}$ for each $k\ge1$,
  positive rational q and integral exponent vector a.
  If the indicated positive root is irrational forbid the
  antecedent. Negative and zero constant values of a monomial
  are forbidden.
* For every finite vector $\mathbf F$ of expressions, every
  system of rational bases of forms $M_{v,i}$ and every
  rational $\delta>0$ use the following test on the branch
  where all forms are nonzero. Require
  $$
              \sum_{v\in S,i} L_v(M_{v,i}(\mathbf F))
                       \ge -\delta                                \tag{3}
  $$
  **or** one of finitely many prescribed nonzero rational
  linear forms on $\mathbf F$ to have its zero flag set.
  The list and threshold are computed as follows.

For the last test, a fixed positive integer d clears all
outside denominators in the finite formulas for $\mathbf F$.
Multiply also by a common S-unit so the resulting vector is
integral, with max norm at most $2^{A' n}$ for a computable
$A'\ge1$ by the height bounds. The S-product of absolute
values of the tested forms increases by at most
$d^{\dim\mathbf F}$. A violation of (3) therefore gives
product strictly below the $-\delta/(2A')$ power of the
max norm for all sufficiently large n, effectively. Use the
effective input, recording one equation of each exceptional
subspace. Scaling back preserves the equations. In dimension
one the product formula for the resulting integer and the
fixed rational coefficients give (3) directly for all
sufficiently large n.

## 4. Why no assignment satisfies all tests

The flags give a rational vector space of expressions modulo
the indicated equalities. Its Laurent polynomials form a domain
acting without torsion on this space, by the product tests.
Localize at all nonzero Laurent polynomials to use their
fraction field K. No original element is lost in this step.

Monomials modulo fixed nonzero rational multiples form a
finitely generated torsion-free abelian group by the root
tests. Monomials from distinct classes are rationally
independent by the finite-ratio tests. Thus after choosing
lifts of a group basis we have precisely the Laurent ring
and fraction field used in HEIGHT_COST. The weights of
monomials are additive because constants have log zero.
Every fixed rationally independent tuple of expressions
satisfies
$$
                \sum_{v\in S,i}L_v(M_{v,i}(\mathbf F))\ge0
$$
for every system of rational bases. Indeed the alternatives
in (3) are impossible for such a tuple, and we can decrease
$\delta$ to zero. This also proves that $L_v(P)$ of any
nonzero Laurent polynomial equals the largest monomial weight
at v after collection. Use the monomials in its support
as independent coordinates, replacing one of largest weight
by P at v, and retaining the other forms everywhere. The
monomial sums vanish, so the replacement cannot decrease the
log. The converse follows by the triangle tests.

These facts give the entire proof of HEIGHT_COST §§2–3
inside this assignment. More explicitly, the translated
relation argument uses unique factorization of the Laurent
ring and the preceding basis inequality on a rational basis
of each finite box span. Weight upper bounds on the real
sizes of sums use only the triangle tests. The exchange step
uses the just-proved evaluation of polynomial weights and
exact coefficient comparison after clearing denominators.
Select a maximal K-independent sublist of the dictionary.
Its total h cost in the notation of HEIGHT_COST is at most H
by (2) and nonnegativity. Its span contains $Z-z$ by (1).
Therefore HEIGHT_COST (6) gives
$-L_2(Z)\le L_\infty(z)+H$, contradicting (2).
If the dictionary span is zero one can add the label 1 at
zero cost.

All tests define closed subsets of a countable product of
compact intervals and finite flag sets. By compactness a
finite initial list is already impossible. Search successive
lists, deciding feasibility at each step by enumerating the
flags and alternatives and testing rational linear feasibility.
This search terminates by the preceding contradiction. The
largest computed threshold in the impossible list bounds
all actual solutions, proving §2. In particular choosing
a maximal independent list or a primitive relation is needed
only to prove termination, never as an effective subroutine.

## 5. Turning the height proof into finitely many systems

Here are details ensuring that the other extractions in
HEIGHT_COST do not introduce an ineffective bound. We can
assume $D>0$, since no n-blocks for $N\ge n$ is impossible.
Choose small rational $\theta>0$ and rational H with
$$
        \gamma(D+\theta)<H<\gamma(D+\theta)+\theta,\qquad
        m=\max(B,H)+5\theta,\qquad K=m+H+3\theta .
$$
Here $\gamma=\log_2 3$. Require $\theta<1/8$ and
$$
      m+\theta+(\gamma-1)(K+2\theta)
          <\gamma\max(B,\gamma D)+\gamma(\gamma-1)D+\epsilon .
$$
Such choices can be found by approximation of the constants
with strict inequalities.

Use the graph in HEIGHT_COST §4, with k in
$[\lceil(1-\theta)n\rceil,n)$. All graph and list bounds
there can be computed. For example, for large n the positive
excess degree sums on each side are at most $1+2D/\theta$
each, since the degree count telescopes up to bounded terminal
exceptions. Thus $R=\lceil20(1+D/\theta)\rceil$ suffices
for the numbers of distinguished vertices and of roads.
The list of possible words raised to powers is contained
in the concatenations of at most $R+1$ roads. Each individual
road has a fixed subdivision into at most
$2+2(D+\theta)/\theta$ words of length at most $\theta n$.
Bound the number r of all possible labels, including all
subdivided roads, all potential short fixed points and 1,
using just these counts. This bound is independent of the
next choice.

In place of passing to length limits, take a small rational
cutoff $0<\lambda<\theta/2$. Treat a word raised to a power
as short when the word has length at most $\lambda n$. The
denominator-clearing factor $D_n$ in HEIGHT_COST then has
$n^{-1}\log_2 D_n\le\gamma r\lambda$. Powers of other words
in compressed short chunks have bounded exponent at most
$1/\lambda$ and can be expanded into their subdivided roads.
Short-word powers split at whole copies into pieces of length
at most $\theta n$, using boundedly many pieces per chunk as
in HEIGHT_COST. The original graph has at most $3R+1$
compressed pieces per chunk. Every two consecutive chunks
have total length at least $n/8$ for large n. Thus numbers
of refined pieces on an interval of length $(K+2)n$ are
bounded computably by the indicated counts.

The sum of normalized outside costs of the dictionary is
at most
$$
              \gamma(D+\theta)+\gamma(r^2+r)\lambda .
$$
Indeed the road contributions before clearing denominators
are bounded by the total length estimate. Each common clearing
factor adds at most $\gamma r\lambda$, and each short-word
numerator contributes at most $\gamma\lambda$. Likewise each
real weight is at most
$\gamma\theta+\gamma(r+1)\lambda$. Choose $\lambda$ small
enough to make the two bounds strictly below H and $2\theta$
respectively, and the clearing cost below $\theta/2$.
Zeros may be omitted.

If the asserted height bound fails, start and stop at refined
boundaries as in HEIGHT_COST §5, from the last upward crossing
of $mn$ through a length between $K n$ and $(K+\theta)n$
steps. The strict parameter inequality above ensures this
for all sufficiently large n effectively. The per-step excess
above the growth bound $\gamma-1$ on the high part is at most
$2^{-mn}$, using the odd correction. Take z, Z and all
prefix multipliers as there. We have
$$
     m\le\ell_\infty(z)\le m+2\theta,\qquad
     -\ell_2(Z)\ge K,\qquad
     \ell_\infty(Z-z)\le4\theta\quad\text{if }Z\ne z .
$$
For the last estimate the log size of each multiplier divided
by n is at most $\theta+o(1)$ by the floor and initial height,
with effective error bounded by
$(1+(K+\theta)n2^{-mn})/n$. Multiply by the labels and sum
the computably bounded number of terms. The other two
estimates use the initial height, clearing bound and endpoint
integrality. Hence (2) holds with $t=\theta$.

All log heights of the variables are at most a computable
multiple of n by the length bounds and elementary rational
arithmetic. The choices of correction labels, piece types
and number of pieces give a finite computable list of
identities of form (1). Apply §2 to each. The maximum of
the computed bounds and the elementary cutoffs gives the
asserted computable threshold.
