# Exact edit covering becomes a polynomial search at height records

**PROPOSED written theorem; elementary and finite.** The accompanying [search program](exact_edit_cover.py) decides a prescribed finite edit budget against the entire ordinary inverse tree. This supplies a concrete way to search for the missing covering witnesses. It does not prove that those witnesses exist at the logarithmic budget required for full Collatz convergence.

Use the shortcut map `T(n)=n/2` on even positive integers and `T(n)=(3n+1)/2` on odd ones. A comparison word is any finite actual positive-integer path ending at a fixed positive target `b`. Its source and length are unconstrained. The empty word is allowed.

## 1. An exact shortest-path graph

Let `w=w_0...w_(N-1)` be any binary word and let `s>=0` be the edit budget. Read the two arms backwards from the final target. The graph state is `(i,z)`, where the source suffix `w_i...w_(N-1)` has been consumed, and `z` is the current positive comparator state. Start at `(N,b)`.

The legal inverse letters at a positive state `z` are

\[
 I_0(z)=2z,\qquad I_1(z)=(2z-1)/3\quad\text{if }z\equiv2\pmod3.
\]

The odd inverse is positive and odd exactly under that displayed condition. For `i>0`, put `a=w_(i-1)`. The available transitions are:

| Transition | New state | Cost |
|---|---|---|
| Delete a source letter | `(i-1,z)` | 1 |
| Insert legal comparison letter `e` | `(i,I_e(z))` | 1 |
| Match or substitute with legal `e` | `(i-1,I_e(z))` | `0` if `a=e`, else `1` |

Accept any state `(0,z)`. Further inverse letters there cannot lower the cost, since the comparator source is unrestricted. Standard zero-one breadth-first search, discarding states whose best cost exceeds `s`, therefore returns the exact minimum if it is at most `s`; otherwise it returns `D_b(w)>s`. Each path in this graph is an alignment of two actual words, and every admissible alignment is a graph path. Retaining only the smallest cost at `(i,z)` loses no extension: the remaining choices depend only on `i,z`.

No convergence hypothesis is involved. Insertions are not silently changed into substitutions, and the comparator's initial state is not fixed. A successful search returns all alignment columns, its exact positive starting integer and its entire comparison word. The implementation independently replays that integer to the requested target and recomputes the usual string Levenshtein distance. If an optional resource ceiling is reached it reports `UNRESOLVED_RESOURCE_LIMIT`, never an exclusion.

## 2. A height bound on every visited state

Let `a_i` be the number of ones in `w_i...w_(N-1)` and put

\[
 M(w)=\max_{0\le i\le N}\frac{2^{N-i}}{3^{a_i}}\ge1.
\]

Every graph state reached at cost `c<=s` obeys

\[
 z\le b\,3^c\frac{2^{N-i}}{3^{a_i}}
   \le b3^sM(w). \tag{1}
\]

Proof: an inverse comparison step is at most its homogeneous factor `2` or `2/3` times its input. Along matched columns the native and comparison homogeneous inverse factors agree. On an edited column their ratio is at most three: substitutions give `3` or `1/3`, an inserted inverse factor is at most `2`, and a deleted inverse factor contributes at most `3/2`. Multiply these inequalities over the consumed suffix. This proves (1) without requiring that the original word have a small ordinary realization.

Consequently the graph has at most

\[
 (N+1)\left\lfloor b3^sM(w)\right\rfloor \tag{2}
\]

reachable states within budget, with at most five outgoing edges each. This is a bound on the actual graph, not a cutoff imposed on the search. The finite depth bound `comparison length <= N+s` supplies another elementary termination proof.

## 3. Polynomial search at a simple height record

Suppose now that `w` is the true `N`-step word of a positive integer source `x`, its departure states `x_0,...,x_(N-1)` are distinct, and `x_N=max_(i<=N) x_i`. On every native suffix,

\[
 \frac{2^{N-i}}{3^{a_i}}
 =\frac{x_i}{x_N}\prod_{\substack{i\le j<N\\x_j\text{ odd}}}
       \left(1+\frac1{3x_j}\right)\le N+1. \tag{3}
\]

For the last inequality, order the distinct positive odd departures as `u_1<...<u_r`. Then `u_j>=j`, and

\[
 \prod_{j=1}^r\left(1+\frac1{3u_j}\right)
 \le\prod_{j=1}^r\frac{j+1}{j}=r+1\le N+1.
\]

Thus at a simple height record the budget-`s` decision requires at most

\[
 \boxed{b3^s(N+1)^2}\tag{4}
\]

states. The integer heights manipulated by the search have `O(log b+s+log(N+1))` bits. Zero-one breadth-first search uses `O(b3^s(N+1)^2)` graph operations and storage, apart from these integer bit costs and construction of the provided native prefix. In particular a budget `s<=A ln(N+1)` gives a polynomial bound `O_b(N^(2+A ln 3))` for every fixed `A`.

This complexity statement is specific to the supplied record prefix. It is not a polynomial-time algorithm in the bit length of an arbitrary starting integer, and a finite search failure supplies no infinite counterexample.

## 4. Connection to the finite meeting certificate

The [PR226 finite record theorem](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/ELEMENTARY_RECORD_EDIT_CERTIFICATE.md), using the suffix cap independently credited there to PR225, states that a found cost-`s` alignment forces an actual aligned meeting whenever

\[
 N>(s+1)\left\lfloor\log_2\bigl(xb3^s(N+1)\bigr)\right\rfloor+s. \tag{5}
\]

The original source then reaches `b` by date `N+s`. Our program evaluates this sufficient test in exact integer arithmetic when its native hypotheses hold. The finite certificate (5) belongs to the cited prior work; the contribution here is the exact edit automaton and its state-complexity analysis.

The remaining universal task is to establish successful searches at sufficiently small budgets for every candidate ordinary orbit. Polynomial decidability of each finite query alone does not establish the universal assertion.

## 5. Reproduction

For example, run from this directory:

```bash
python3 -B exact_edit_cover.py --seed 27 --length 43 --budget 7
```

This query is a complete finite exclusion at the specified budget. It does not conclude anything about the infinite fate of the seed. The separate replay script compares the solver with a full finite inverse-tree enumeration and ordinary string dynamic programming, and checks returned integer witnesses. Actual tested ranges and results are recorded in the corresponding report, rather than inferred from this proof.

## 6. Formal kernel and its boundary

[EditAlignmentLedger.lean](EditAlignmentLedger.lean) formalizes the homogeneous inverse comparison for arbitrary lists of alignment columns over positive rational states. Its `aligned_suffix_bound` proves the factor `3^s` in (1), and `aligned_capped_bound` applies a supplied native suffix cap. The module imports Std and was locally compiled with Lean 4.36.0; fresh replay and axiom output are recorded with the publication snapshot.

The module does not formalize graph-search correctness, the simple-record bound (3), integer bit complexity, or the universal existence of a low-cost covering witness. Those are separate written claims; the final one remains OPEN.
