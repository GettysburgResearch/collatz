# Collatz returns and signed parity forms

Exploratory research notes • 29 December 2026

Start with [Source](Source.md) for the source review and [Inertia](Inertia.md)
for the main proposed route to full convergence. No solution of Collatz
is claimed. The notes contain mathematical arguments and exact tests.
They have not been independently peer reviewed.

| Note | Purpose | Local verification |
|---|---|---|
| [Inertia](Inertia.md) | Infinite negative index from a single failure | inertia.py checks the Fourier formula numerically |
| [Pairs](Pairs.md) | Sharp interval for differences, many representations and arbitrary finite gap histories | Tiles.cpp, ends.py, route.py and part of Carry.lean |
| [Itineraries](Itineraries.md) | Prescribed gaps on one primitive rational cycle | arms.py and the sieve in Five |
| [Five](Five.md) | Full recurrence degree with four fifths of determinant bits canceled | Packets.lean and five.py |
| [Centers](Centers.md) | Many symmetric changes in short words | Centers.cpp |
| [Rank](Rank.md) | Scope and limitations of affine traces | growth.py and the preceding finite graph |

All paths use the shortcut map. Parity words start at the first departure.
In Python the least significant bit is the first departure.
Written asymptotic arguments, sieve estimates, the matrix theorem and
statements about arbitrary orbits are not formalized in Lean.

Run `sh check.sh` with Lean 4.24.0 on PATH (Std only), a C++17 compiler
named c++ and Python 3.10 or newer. Run from this directory or by path.
Keep assertions enabled. The script builds in a temporary directory.
The small Lean files are independent of the external repository.
Packets checks the finite cells, scaling and list transport. Carry
proves an odd-difference carry induction assuming its table interface.
C++ checks concrete tables independently. There is no certified bridge
from the C++ output into Lean. See check.log for the actual run.

For an integer witness run `python3 route.py` or try
`python3 route.py --n 493 --k 311 1 -2 3 1 -1 0`.
This convenience constructor only covers a subset of the proven ranges.
Run `python3 arms.py` for the exact rational replays. These examples
are synthetic and do not give integer counterexamples.

The optional command `python3 source_audit.py /path/to/gln` repeats the
textual source count from a local clone containing the pinned commit.
It reads Git objects directly without building Lean or accessing a server
on a complete clone. It is separate from the Collatz checks.
