# Exact parity coding and the cost of matching trajectories

**PROPOSED.** These notes concern the ordinary shortcut $T$ and an explicitly modified map $W$. The new results leave P-hardness of ordinary Collatz prediction and descent open.

| Note | Main point |
|---|---|
| [Machine](MACHINE.md) | A finite-state permutation of the odd arguments of $T$ makes both parity prediction exactly at the bit length and first descent by that date P-complete. It preserves the entire parity law on binary periods, the length of the initial odd run and the number and types of predecessors at each integer. |
| [Pairing](PAIRING.md) | Matching the first three quarters of the parity word gives a permutation to ordinary starts. On each high-digit block it matches first descent dates except for an exponentially small fraction. It matches the programmed answers too. Constructing the match is itself P-hard. A one-pass low-to-high matcher needs $\Omega(n/\log n)$ bits of memory even with no time bound. |
| [Guard](GUARD.md) | In the descent reduction, each modified step can be exponentially close in relative size to the ordinary step **at the same state**, all the way to the deadline. |
| [Rigidity](RIGIDITY.md) | A global sublinear correction with exact parity coding would force a finite residue table. With the usual odd image restriction the sharp relative threshold for this rigidity implication is 1. |

The construction uses a gate scan on pairs of symbols. Flipping a pair changes which run comes first while preserving the number of odd departures and total delay. Ordinary $T$ has no corresponding scan in these arguments. The stronger size bound in Guard and the matching argument in Pairing are independent refinements of Machine. Neither assumes the other’s conclusion.

Run from this directory with Python 3.10 or newer and the standard library.

~~~sh
python3 -B check_machine.py
python3 -B check_guard.py
python3 -B check_pairing.py
~~~

The default machine replay covers 16 parity launches and four descent launches. Add **--full** for 96 parity launches. The large fixtures use exact formulas for long repeated affine steps, as detailed in the individual notes. These are bounded replays of proposed written proofs.
