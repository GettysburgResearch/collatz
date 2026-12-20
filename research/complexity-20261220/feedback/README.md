# Computation, stopping and returns

20 December 2026. These are proposed proofs subject to review. The map $T$ takes $(3x+1)/2$ at odd positive inputs. The ordinary map $U$ takes $3x+1$ there. Both halve even inputs. All results use actual positive integers. Signed or localized values are auxiliary devices for manipulating finite prefixes.

| Question | Main claim and dependencies |
|---|---|
| Can hard computations decide whether an input reaches 1 quickly? | [FIRST_HIT §7](FIRST_HIT.md#7-separating-first-descent-and-the-first-hit-of-1-simultaneously) separates both first descent and first hit on the same integer. The L-hardness claim uses the proposed polynomial-width compiler. A constant-width NC¹ version uses three checked instruction rows. Both are nonuniform TC⁰ reductions. The first-hit YES guarantee also needs a fast common block. [Section 1a](FIRST_HIT.md#1a-why-a-suitable-block-exists) gives two routes with explicit external dependencies. |
| What if we leave out the fast common block? | First descent is still separated between $o(n^\alpha)$ and nearly $(\log_2 3)n$ shortcuts for arbitrary fixed $\alpha>0$, with $n$ the input bit length. The YES trajectory reaches a state of at most $n^\alpha$ bits by $n+n^\alpha$. The NO trajectory stays exponentially high even longer. [Sections 6–7](FIRST_HIT.md#6-a-long-run-of-opposite-parities) construct the opposite runs. |
| Can a grammar or an adaptive reader recognize fast hits? | [GRAMMAR](GRAMMAR.md) gives exponential size even under a gap promise, including nondeterministic single-pass readers choosing the next end. [Section 5](GRAMMAR.md#5-matching-bounds-close-to-the-fastest-possible-hit) gives matching exponential order in the slack above the bit length. The arithmetic uses ideas from Mahler's rStation 373. The proof is independent of the switch construction. |
| Can many configurations return to a thin automatic set? | [RETURNS](RETURNS.md) gives a finite set of possible scales for full-exponent returns at a fixed clock. [WINDOW](WINDOW.md) treats clocks varying up to a positive power of the input integer. Even if intermediate values become small, all distinct return outputs together lose a fixed power of the input count. This uses a lower bound on linear forms in logarithms. |
| Can a finite-state machine reading the two ends together recognize a closed escape set? | [FOLDED](FOLDED.md) gives a binary dichotomy, including folded languages such as palindromes. Thin closed sets enter a finite core within boundedly many odd departures. Dense folded sets contain arbitrarily large ancestors of each integer prime to three. This adapts geometry from Weaver's rStation 79 and uses the finite merger of Gettysburg PR 130. |

## Uniform parity prediction

[POWER](POWER.md) proves the reciprocal transition bound by splitting groups of signed binary digits. [INTERVALS](INTERVALS.md) sharpens its exponent to $3/10$. Together with [the carry bound](../programs/CARRIES.md), it gives polynomial query and circuit correlation estimates on genuine uniform inputs. Run `python3 -B check_intervals.py` for the rational scalar checks and 27,959 finite group splits.

## Finite replays

From this directory, with Python 3.10 or later and no additional dependencies, run

~~~sh
python3 -B check_first_hit.py
python3 -B check_feedback.py
~~~

- The [first script](check_first_hit.py) checks 2,838 normalizations of two affine records. It tests the eleven length-three words over the three instruction rows whose output labels from zero are 0 or 1. Six are YES. It checks the arithmetic of the fixed-word examples in Sections 6 and 7, including the actual first computation and the exact identities for the long constant-parity runs. These fixtures check all selected continuations $v$ individually. They do **not** certify synchronization of every integer in the surrounding block.
- The [second script](check_feedback.py) checks 252 ancestor trajectories for folded-language parameters, 90,090 comparisons of the finite-state slack test with direct iteration, and two 16-witness grammar examples. One uses the full marked length 24,000 at $k=4$. It checks every aligned substring location of length 28 and 168 damaged words per example. It uses a 12-bit shift table for the large signed checkpoints.

In the Section 7 fixture the eleven inputs all have $n=2{,}098{,}240$ bits. On YES the first descent occurs at shortcut step 723 or ordinary step 1,179. The first hits occur at $n+5{,}424$ shortcuts and $n+8{,}846$ ordinary steps. On NO the script verifies strict survival through $1.45n$ shortcuts or $2.45n$ ordinary steps, and no hit of 1 through $2.45n$ shortcuts or $3.45n$ ordinary steps. Deadlines are rounded down. These deliberately selected examples do not estimate the frequency of such behavior.

## Relevance to the conjecture

A long programmed transient and a reusable system are different requirements. In Section 7 the input itself supplies a finite program. Neither the two large delays nor the grammar bounds show that an orbit can sustain such behavior. The return theorems restrict certain attempts to encode a repeating computation, with a precise dependence on the language and how much information must survive a return. They leave room for a single exceptional orbit and for representations outside those classes. None of the results decides eventual convergence.
