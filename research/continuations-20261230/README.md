# What would a Collatz counterexample force us to see?

**Explore · PROPOSED, 30 December 2026. The conjecture remains open.**
Use $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. Write $B(x)$
for eventually hitting 1, $\tau(x)$ for first hit time, possibly
infinite, and $H(x,t)$ for $\tau(x)\le t$. Where natural numbers
include zero take these predicates false at the zero launch.

## The main comparison

A finite deadline can produce much more of the proposed structure
of a hypothetical nonconstant basin than one might expect.

* [OneDeadline](OneDeadline.md) gives an elementary dichotomy for
  **a single unary test** $F_s(x)=[\tau(x)\le L+s(L)]$ where
  $L=\lfloor\log_2 x\rfloor$. For nondecreasing sublinear $s$, bounded
  extra time gives a decidable first-order theory with addition.
  Any unbounded extra time defines multiplication on the original
  naturals, even with only $X^{o(1)}$ accepted inputs up to $X$.
  This result needs neither an assumption on $B$ nor the draft
  analytic estimates. It also gives an elementary construction of
  fast and late groups on every configuration that a nonconstant
  $B$ could realize.
* [FinitePatterns](FinitePatterns.md) asks for something stronger.
  Fix finitely many $3^{a_i}x+c_i$ and a binary prescription on $x$.
  Every arrangement of hits and permanent misses, if realized once,
  can also occur as a separation of first-hit times on inputs that
  **all reach one**. In either order the two times can be as close
  as desired, in units of the argument bit length, to 1 and
  $1+\log_2(3)/(1-\frac12\log_2(3))=8.63768\ldots$. This part is
  source-qualified on the draft analytic inputs in its §3.
* [Windows](Windows.md) adds a growing interval. With the cited inputs,
  a counterexample would force both sorts of isolated exceptions in
  polynomially long intervals in every sufficiently large octave.
  The neighbors all arrive at a common site simultaneously.
  [An independent exact example](check_isolation.py) has 1,048,576
  such neighbors. One lift gives first-hit time 2460 for every
  neighbor and 2633 for the center. The interval contains no
  permanent miss.

The elementary mechanism is to arrange two distinct endpoint
formulas, then reduce them to $D,D-1$ and choose $D$ to be a power
of two. The first branch immediately halves and the other has a
long initial run of odd steps. To obtain simultaneous *eventual*
success use a free high part instead and separate the two scales
of the corresponding conditional means.

## Source status

The starting evidence was a pair of screenshots of posts by Mira,
including the identifiers C0568 and C0569. I could not locate the
corresponding manuscripts, the review files, or a statement of the
claimed tensor-geometry connection in the
[public index checked](https://github.com/Mira-Cult/math/blob/740df9cd08058788f9fa5498c60be143a45a6369/notes/number-theory/collatz/README.md).
The arguments here are independent reconstructions and extensions.
No claim of priority, external review, or attribution of a particular
proof to the posts is intended.

| Question from the posts | Argument and qualification |
|---|---|
| Does $(+,H)$ define ordinary multiplication even with a leading existential block and bounded checks? | [BoundedTime](BoundedTime.md) gives an elementary affirmative argument for both clock conventions. |
| Does $(+,B)$ define multiplication if convergence fails? | [InvariantArithmetic](InvariantArithmetic.md) uses [Lu 212](https://rstation.ai/problems/collatz/papers/212) and its predecessor-density input. It recovers valuation comparisons and binary cells. A finite cutoff with an integrality check gives a stronger bounded-matrix version. |
| Does a translation formula shatter large sets? | The same note treats partite grids. [SparsePowers](SparsePowers.md) gives a single explicit infinite set of shifts, using [directed separation 225](https://rstation.ai/problems/collatz/papers/225). |
| What is the smaller-visitor density? | [Roots §§1–3](Roots.md) builds on [Weaver 178](https://rstation.ai/problems/collatz/papers/178) and encloses it in 53.033439%–53.274467% for the shortcut, 43.183386%–43.303901% for the unshortened map. |
| Does arithmetic tensor geometry count cycles? | [CycleRanks §3](CycleRanks.md) distinguishes the existing source-qualified bound on **different periods** from the exact phase-rank question. The posted connection could not be identified. |

The full theory having the degree of true arithmetic is a statement
about deciding arbitrary sentences. It does not imply that one
membership test for $B$ has that degree. $B$ itself is c.e.

## Other consequences and where they stop

* [Isolated](Isolated.md) gives the elementary two-group lemma.
  [BasinLanguage](BasinLanguage.md) uses it to compare the conditional
  pattern language to the reflected negative-sign basin and to
  finite certificates of merger.
* [ClockLabels](ClockLabels.md), [Mergers](Mergers.md) and
  [CycleRanks](CycleRanks.md) give the proposed exact rank over
  every field for a finite labeling by cycle phases, using
  fixed-target predecessor density. [BranchEntropy](BranchEntropy.md)
  gives an elementary count of distinct branch formulas with
  exponential base $1.95258376\ldots$. The exponential rate is the
  same with and without additional components for a nontrivial
  phase labeling.
* [UniformBranchWitnesses](UniformBranchWitnesses.md) gives a proposed
  directed witness bound for the positive map using PRs 230 and 234.
  [LateParityWitnesses](LateParityWitnesses.md) is a **separate,
  higher-risk extension**. The new conditional transfer through a
  specified window of bits needs scrutiny. No other result here
  requires it.
* [BasinHardness](BasinHardness.md) combines separation with the
  repository's program switches. It proposes nonuniform TC⁰
  many-one L-hardness for one nonconstant basin query, conditional
  on its analytic and switch inputs. The central deadline variant
  can use only convergent launches. Ordinary P-hardness is open.
* [Roots §§4–8](Roots.md) retains component minima in a lower-order
  term of a harmonic sum. The leading distribution of smaller-visitor
  histories survives major changes in the component structure.
  [ThreeEdges](ThreeEdges.md) even preserves the *entire* root set
  while adding a long cycle by permuting three odd outputs.
  [TiesLate](TiesLate.md) revisits the two live clock-34 ties of
  PR 255 with all incoming dates allowed.

The missing inference is pointwise. Neither definability, a finite
pattern, nor the limiting visitor law bounds the duration of every
late start. A concrete open target in [Roots §4](Roots.md) is the
upper bound one on the limiting harmonic correction. It would
exclude every component minimum besides 1. The edited-edge examples
explain why any such upper bound must use more than the preserved
data.

## Replays

Run in this directory under Python 3.11 or newer with the standard
library. The searches and rational bounds are finite checks, with
their infinite tails justified in the accompanying arguments.

~~~sh
python3 -B check_deadline.py
python3 -B check_invariant_arithmetic.py
python3 -B check_isolation.py
python3 -B check_mergers.py
python3 -B check_roots.py
python3 -B check_edges.py
python3 -B check_ties_late.py
~~~

These are proposed written proofs and computations. They have no
Lean certification, reviewed-registry status or implication that
the external estimates have been reverified here.
