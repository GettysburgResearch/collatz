# Fresh source corrections and evidence scope

This note records source facts that change how inherited reductions should be
interpreted. It does not supply a complete proof.

## Bounded Tao remains open in the inspected author source

The Polson–Sokolov author results page explicitly lists its bounded-threshold
Problem B1 as open. The proposed threshold is the stated computational
verification bound, and the relevant full-Collatz conclusion is a conditional
consumer of such a theorem, positive-density input, and verified finite
coverage. A search snippet combining those statements must not be read as a
proof of the missing bounded-threshold theorem.

Primary author page: https://vsokolov.org/books/collatz/results.html

This pass read the primary page rather than relying on the search summary.
The source is not an available resolution.

## Available minimum tails are stronger than inverse powers of logarithms

PR222's MEAN_MINIMUM_GAP note describes the available tails as inverse powers
of a logarithm. That description is too weak in light of the fixed-barrier
Nashida result advertised by ccchallenge and the uniform-tail assembly in
Weaver Paper 55.

Primary project source: https://ccchallenge.org/
Primary research note: https://rstation.ai/problems/collatz/papers/55

Paper 55 starts from a finite-barrier estimate of the form

E(2^M,2^L) <= C 2^M M^beta exp(-c L),  L <= M,

and assembles a uniform all-scale bound

E(X,N0) <= K X N0^{-c/log 2} exp(C sqrt(log N0)).

The explicit parameter discussion permits c below
log 2 - H(1/log_2 3), approximately 0.034688, giving powers below approximately
0.050044. The note's transport, first-passage smoothing, and telescoping
assembly are written mathematics. Its claimed formalized input components are
outside reports; they were not compiled in this pass. The coordinator read
the paper's assembly and parameter discussion. No audit of every external
formalization is claimed.

This correction does not close PR222's mean-minimum criterion. A power
strictly below one controls only corresponding fractional moments. It is
compatible with the c/N0 lower tail forced there by a hypothetical escape,
and it does not bound the first moment by the small constant required to
exclude both escapes and extra cycles. Constants in the cited all-scale
assembly are also ineffective as presented.

The distinction matters for future work: the next missing step is not merely
to replace logarithmic decay by any power. The available positive power must
be used in a genuinely stronger argument, or improved beyond the relevant
integrability threshold with the necessary smallness and cycle treatment.

## Formal and computational evidence

No new Lean file has been compiled during this pass. The prior PR222 packet
reports sixteen finite compiled roots, which are outside build reports from
the perspective of this continuation. This pass's two new finite controls
were run by their authors and replayed by the coordinator in ECMAScript V8
with BigInt arithmetic. The local executor is unavailable after the initial
clean-checkout validation. These three evidence categories must remain
distinct.
