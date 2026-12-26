# Ordinary Collatz, convergence and prediction

**Explore · PROPOSED · 26 December 2026.** The map on positive integers
is $T(2v)=v$, $T(2v+1)=3v+2$. The convergence question asks whether
every start reaches 1. At the actual bit length $n$ of a positive
input $x$, the decision problems here ask for the parity of $T^n x$
and whether $T^j x<x$ for some $1\le j\le n$. Both are in P by
iteration. Convergence and P-hardness under deterministic logspace
many-one reductions remain **OPEN** in this draft.

[Repeated circles](Rings.md) tests whether an ordinary orbit can encode
a computation by a complete sequence of cellular automaton rows.
Even with symbol-dependent times and odd counts, an efficient launch
encoder in the stated cyclic model would itself yield a logspace
decoder of Rule 110. A reduction asking only for a final bit is
outside the argument. Run `python3 -B check_rings.py` in this directory.

[Open streams](OpenStreams.md) recovers the exact inverse affine maps
of the rows even at mixed drift. When the two multipliers are on the
same side of one it also reads their symbols in logspace. The argument
uses just one and two padded copies of the active region.
Run `python3 -B check_open_streams.py`.

The notes are proposals for review. A finite replay checks the examples
specified in each note. No Lean verification is claimed.
