# Computation, memory and first descent in Collatz

**PROPOSED · 20 December 2026.** Exploratory research for [PR 249](https://github.com/GettysburgResearch/collatz/pull/249). No claim of P-hardness or of a solution to Collatz. Unless a lift is explicitly being calculated, the input is an ordinary positive integer and the map is
$$
 T(2z)=z,\qquad T(2z+1)=3z+2.
$$
For a launch $X$ of binary length $n$, let $F$ be the parity of $T^n X$, and $G$ the bit saying whether any of the next $n$ values is **strictly below** $X$. The eventual question drops the deadline and asks for a yes on every $X>1$.

## Main results to review

| Note | Claim | First limit |
|---|---|---|
| [Equivalence](EQUIVALENCE.md) | A single batch of $G$ queries recovers every value of an arbitrary trajectory to any polynomial horizon. So does $F$. The reductions have nonuniform constant-depth threshold circuits, or uniform ones with randomness. | Many queries. No deterministic uniform construction of the short shift list. |
| [Critical slope](CRITICAL.md) | Both $F$ and $G$ are NC¹-hard under nonuniform TC⁰ many-one reductions even when the discrepancy from critical drift is bounded by 80 on **every window**. | Five alternatives. The bounded-window simulation of PR 248 puts this promise in logspace. |
| [Two-point interpolation](WIRE.md) | For any signed displacement of at most $2^h$, two adjacent inputs can be routed to that exact separation, with common clock $18(h+3)$ and odd count $12(h+3)$. A computed bit can drive many later instructions. | Successive writes preserving the entire downstream computation cost exponential time by this construction. |
| [Delay](DELAY.md) | With affine seeds, pairwise disjoint intervals of influence before a cut and a nonlinear first observation of each pair after it, $w$ pairs require $\Omega(2.70^w)$ steps. | Does not cover arbitrary interleaving, early raw-bit leakage or nonlinear input encoding. |
| [Live memory](FRONTIER.md) | A local affine gate model allowing rereads and variable counts has at most logarithmically many live computed bits at bounded arity and fan-out. The order is attained. | Requires full-cube gate identities and the precise access conditions in §1. |
| [Lifetime](LIFETIME.md) | A fixed positive $X$ executes at most $O((1+\log X)X^{0.0051})$ consecutive letters of the scheduled construction, even allowing a putative cycle. | The cycle case uses a published linear-forms bound. General trajectories need not follow this language. |
| [Meeting clocks](CLOCKS.md) | Every escaping component would have two launches with opposite restrictions on **every** smaller meeting partner at every large scale. The forward launch lies in $[X,3X/2)$. | No unbounded sequence of covers, and cycles need separate exclusion. The reverse total-time refinement uses an external computation. |

## Where to continue

**For P-hardness**, first target arbitrary polynomial-horizon prediction. A truth-table hardness proof transfers directly to the two decision problems by Equivalence, with the reduction type retained. A many-one result would require more. A candidate should start by demonstrating a growing number of useful intermediate results with polynomial physical cost. Try allowing the parity word of a later instruction to depend on many earlier results, then showing how to recover a selected observation from that interaction. Test the representation against both lower bounds before increasing the program size. An encoder that computes the desired circuit value itself does not qualify.

**For eventual descent**, the most direct test here comes from Meeting clocks. At unboundedly many scales $X$, try to give every odd $x\equiv3\pmod4$ in $[X,3X/2)$ one smaller partner $y$ with $T^l y=T^k x$ and either $Q_l(y)\le Q_k(x)$ or $l-Q_l(y)<k-Q_k(x)$. Here $Q$ counts odd departures. This would exclude escape. For an initial target identify a class of residue patterns for which an algebraic family of such witnesses persists as the precision grows. Finite coverage at isolated scales is insufficient.

## Evidence, dependencies and attribution

* [Return.lean](Return.lean) proves the tunable five-state return for all compatible signed lifts, the three original rows, their concatenation with the return, and prefix checks with their interpretation and lifting rule. The rest of the packet consists of written proofs with the finite checks identified below. The Lean development does not formalize Barrington's theorem, the full reduction, or the memory bounds.
* [Stérin's original table](https://github.com/tcosmo/computing_with_collatz/blob/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1/a5-constants.csv) supplies three 59-step rows. [His logspace post](https://tristan.st/blog/computing_with_collatz_2) and draft supply background and the padding idea. These results do not require the proposed logspace switch compiler. The standard branching-program and arithmetic results are linked where used.
* [PR 248 at 6f22760](https://github.com/GettysburgResearch/collatz/tree/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220) provides the earlier first-descent readout, the controlled AND example, and the bounded-window upper bound used for comparison. Meeting clocks separately pins PRs 244 and 248. The external inputs of Lagarias via Rhin and of Barina are identified in the corresponding notes. No priority claim is intended.

## Replay

Run from this directory. Python 3.10+ requires no packages. Run with assertions enabled. The C++17 binary can be placed outside the checkout. For the Lean command use Lean 4.24.0 with Mathlib at revision f897ebcf72cd16f89ab4577d0c826cd14afaafc7 on the Lean search path.

~~~sh
python3 -B critical.py
python3 -B audit.py
python3 -B wire.py
python3 -B frontier.py
python3 -B delay.py
python3 -B clocks.py
c++ -O3 -std=c++17 -Wall -Wextra -pedantic bands.cpp -o /tmp/collatz-bands
/tmp/collatz-bands
lean Return.lean
~~~

The finite difference covers in [wire.py](wire.py) and matrix tests in [bands.cpp](bands.cpp) are proof inputs to their respective constructions. [critical.py](critical.py) checks the instruction dictionary and small positive examples, including the initial residue bound for Lifetime. [clocks.py](clocks.py) bounds the finite part and tail of the correction estimate with rational arithmetic. [audit.py](audit.py), [delay.py](delay.py) and [frontier.py](frontier.py) test instances of the general arguments. No bounded check certifies a claim about all ordinary launches.
