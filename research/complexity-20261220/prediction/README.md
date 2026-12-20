# Predicting finite-time parity on ordinary inputs

**PROPOSED research notes.** Use $T(2x)=x$, $T(2x+1)=3x+2$. Unless indicated otherwise, the launch is uniform on positive $n$-bit integers, the target is the parity of $T^N X$, and advantage means excess average success probability above $1/2$. The results below use distinct arguments with different dependencies. The strongest late-date result is the least self-contained.

| Question | Proposed answer | Read first |
|---|---|---|
| Can a single pass in either direction predict with fixed advantage? | Linear memory is required for $n\le N\le(1-\epsilon)n/\mu$, $\mu=1-(\log_2 3)/2$. The same range requires linear expected bit probes. | [Horizon](HORIZON.md), especially §§1–2 and §7 |
| Is there a shorter proof for one pass at $N=n$? | Linear one-way communication in both orientations, including bounded quantum messages with finite prior entanglement. | [Oneway](ONEWAY.md) and [Reverse](REVERSE.md) |
| What about interaction? | At $N=n$, at least $\Omega_\delta(n^{1/2-\delta})$ communicated bits or fixed-schedule qubits across the indicated cut, for each fixed $0<\delta<1/2$. | [Applications](APPLICATIONS.md) via [Paths](PATHS.md) and [Phase](PHASE.md) |
| What if many bits are given away? | At $N=n$, a linear number of queries is still needed in a fixed band of high digits. | [Terminal](TERMINAL.md) and the related [full degree law](../landing/PARITY.md) |
| What if starts have already survived a long time? | Several lower bounds transfer to the full uniform population passing strict growth and an unrestricted least-ancestor test through $r<n$ steps. | [Ancestors](ANCESTORS.md) and [Horizon §6](HORIZON.md) |
| What about more than one output bit? | A short future word is close to independently uniform even given a bounded-query observer's whole state. | [Future](FUTURE.md) |
| What if we retain only the first $n$ steps' odd count? | The next word has a sharp total-variation cutoff near $0.79248n$ bits, even jointly with that count. | [Renew](RENEW.md) via [Phase](PHASE.md) |

Three distinct uses of random input matter. The low-digit parity bijection supplies exactly fair departures up to the binary horizon on a full residue system. The count-preserving ternary calculation in Renew gives a further nearly uniform word after discarding most earlier information. The prospective-map argument in Horizon gives a different conclusion about the final parity at later dates. It requires neither independent tapes at all dates nor unbounded recycling of the original random bits.

The most useful checks for a reviewer are the multiscale estimate in [Phase §3](PHASE.md), the transfer from sparse shifts to information in [Oneway §2](ONEWAY.md), and the joint limiting argument in [Horizon §§1–2](HORIZON.md). The latter relies on proposed results from other branches with source pins in the notes. At a fixed probe bound the quantum model uses ordinary bit oracles. Variable-cost quantum statements use measured stopping and truncation.

## Finite checks

Run from this directory with Python 3.

~~~sh
python3 -B check_paths.py
python3 -B check_ancestors.py
python3 -B check_renew.py
~~~

These check identities, small populations and finite distributions. They do not establish any asymptotic theorem. None of the notes proves a lower bound on unrestricted arithmetic running time, decides convergence of a specified orbit or rules out an efficient proof of Collatz.
