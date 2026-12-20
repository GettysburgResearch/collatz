# Finite trajectory algorithms and the information in a delayed observation

**Proposed written arguments for review.** Use the ordinary positive shortcut $T(2z)=z,\ T(2z+1)=3z+2$. Time measures bit operations, with $\widetilde O$ suppressing polylogarithmic factors. The branch tape consists of successive departure parities. There is no Lean verification of these notes.

## Can we shortcut a finite search?

Yes for the cost of binary arithmetic. For launches of bit lengths $n_i$ and numerical deadlines $t_i$, let $N=\sum_i(n_i+t_i)$. On a multitape machine we propose the following tasks in deterministic $\widetilde O(N)$ bit time.

| Task | Key step |
|---|---|
| [Exact first drop, first repeat and two-path merger](SEARCH.md) | A short block has precisely the order of its affine slopes. Compare those slopes using one small rational and at most one exceptional exact power comparison. |
| [All state equalities across all paths](LABELS.md) | Within overlapping length groups, equality of the full states is equality of short future departure strings. Total lookahead stays $O(N)$. |
| [Exact global sorting and all first drops from all dates](ORDER.md) | Near ties impose two compatible clocks by a linear forms bound. At aligned dates, compare short differences recursively, preserving every tie. |

[Parallel conversion](PARALLEL.md) proposes that the exact ranking task and generating the departure tape are interconvertible by nearly linear work and polylogarithmic depth. It leaves the parallel complexity of generating the tape open. A separate [Las Vegas equality certificate](BATCH.md) needs no extra dates and verifies the entire table with one small modulus and exact checks at selected events.

[Union](UNION.md) exploits shared suffixes. With $L$ bits of launches and deadlines, including possible infinite deadlines, the cost to build the full graph if finite is $\widetilde O(L+U)$ for $U$ distinct visited integers. For any budget $B$ one can decide $U\le B$ in $\widetilde O(L+B)$ time, including when $U$ is infinite. For all starts through $X$ with a finite union this gives the true least positive ancestor at every visited state. Neither finiteness nor a uniform bound on $U$ is established.

The common arithmetic input is [Elsenhans' recursive computation of a standard polynomial](https://doi.org/10.1007/s40993-026-00811-5). These algorithms avoid writing all the full heights and still allow linear work in the number of steps. The order proof also uses the fixed two-logarithm consequence of Matveev. Its key points for review are the global consistency of the offset assignment, handling rows that start mid-block, and preserving large gaps when the count normalization decreases.

## How much does a later observation reveal?

For uniform positive $n$-bit starts, [matching](MATCHING.md) proposes an exact first-order entropy formula when a bounded number of intervals of input digits are hidden and a bounded number of intervals of the output digits are observed. The count is a maximum matching with digit offsets between $(1-\tfrac12\log_2 3)t$ and $t$, at fixed linear deadlines before the typical collapse in bit length. The arithmetic input is the classical $p$-adic Subspace Theorem, with ineffective thresholds. In particular review the selection of a minimal fixed rational relation and the use of the first changing input term in §4.

Three consequences illustrate the distinction between information and computation.

* [Delayed recovery](DECODER.md) proposes a polynomial-time algorithm recovering the start with exponentially high probability from its first $\lceil n/2\rceil$ departures and $\lfloor n/2\rfloor+\lfloor\delta n\rfloor$ more beginning at date $2n$, for any fixed positive rational $\delta$. Above date $cn$ with fixed $c>1/(2-\log_2 3)$ even the whole state then and the first half together allow only exponentially small recovery probability. The proof includes a separate survivor version.
* [Delayed prediction](DELAY.md) gives a proposed sharp memory cost for a summary prepared before a random query date arrives. Given the first half for free, a requested bit in the later half-length block still costs linear extra memory to predict with any fixed advantage. The rate also covers entanglement-assisted messages.
* [Transport](TRANSPORT.md) proposes a quadratic average time lower bound on a single tape for high-precision evaluation, including randomized methods. The same scale holds for writing all one-step descent indicators with up to one percent errors by [the last application in DELAY](DELAY.md#3-many-first-step-descent-tests-on-a-tape). There are also bounds for high-cardinality subsets of strict growth survivors. The no-smaller-ancestor example uses the separate [tail estimate](../growth/TAIL.md).

The precise machine and output specifications matter. None of these results establishes unrestricted sequential irreducibility, universal convergence, or the existence of a nontrivial component.

## Finite checks

From this directory, Python 3.10 or later, with no network access, run the nine scripts below or use [the packet runner](../verify.py).

~~~sh
for test in check_*.py
do
  python3 -B "$test" || exit 1
done
~~~

| Script | Finite scope |
|---|---|
| [check_search.py](check_search.py) | Local ordering, arithmetic, interval visits, repetitions and mergers |
| [check_labels.py](check_labels.py) | Exact labels for 88,431 state occurrences and smaller-partner lookups |
| [check_batch.py](check_batch.py) | 10,845 certificate trials against full state equality |
| [check_order.py](check_order.py) | Global order on 26,702 occurrences, including large gaps and negative shifts of count normalization |
| [check_parallel.py](check_parallel.py) | Transform products, rounded prefix enclosures and integrality |
| [check_union.py](check_union.py) | Graph and budget verdicts, long deadlines and all starts below 512 |
| [check_matching.py](check_matching.py) | 135,168 small matching problems, trimming, collision identities and digit entropy |
| [check_decoder.py](check_decoder.py) | Floor sums, exhaustive small searches and three selected 512-bit starts |
| [check_delay.py](check_delay.py) | Small conditional entropies and optimal one-bit classical codes |

These compare finite outputs or arithmetic identities. The scripts use in-memory structures and ordinary Python arithmetic. They do not benchmark the abstract machines, measure the claimed asymptotic rates or settle the proofs.
