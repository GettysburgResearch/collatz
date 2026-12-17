# Positive cycles and escaping trajectories

**Research in progress. Collatz remains open.** Use positive integers, the shortcut $T(2n)=n,\ T(2n+1)=3n+2$ and its next-odd map $U(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odds. A counterexample must eventually enter a cycle other than $1,2$ or have pairwise distinct states tending to infinity. Each note states its own normalization when generalizing these maps.

[All lags of a single path](orbits/NESTING.md) gives a common containment rule for the maps $bx+1$ with odd $b\ge3$. For $b=3$ a signed count of nested pairs distinguishes a cycle from escape. On the escaping side it reconstructs each state from the table of containments. On the cycle side a record upper error forces a rotation in sorted order without assuming that the heights lie in a fixed band.

These are proposed mathematical arguments. Each conclusion is limited to its stated hypotheses. No impossibility of all counterexamples has been established.

[Three prime powers](dynamics/TRIPLE.md) studies the shortcut $3x+c$ with c positive and odd. If a primitive cycle of length M with H odd departures lacks a Fourier mode carrying all powers in M of three particular primes, their product must divide H. The proof further restricts the possible arrangements of its parity blocks. [The exact examples](dynamics/check_triple.py) realize both patterns at $c>1$. The implication alone leaves $c=1$ unresolved.

Run the Python checks from this directory with assertions enabled. [The nesting check](orbits/check_nesting.py) covers pair identities, finite telescoping and cycles on several maps. The finite checks do not establish the proofs for arbitrary lengths.

[Joint frequencies](dynamics/JOINT.md) and [a rank bound](dynamics/ENERGY.md) show how the almost rigid rotation of log heights on a long cycle forces Fourier energy at large orders. The latter gives a polynomial lower bound for Fourier rank. [Conditional entropy](binary/FAIR.md) uses the classical Subspace Theorem to show that on cycles of bounded spread the adjacent half-height parity words must share a positive rate of information.

[Algebraic independence](radicals/MACRO.md) analyzes states at times proportional to the initial bit length. It uses the rational truncated Vojta inequality for the transcendence statement. [Simultaneous observations](radicals/TRACKS.md) gives a different estimate for the number of independent values along aligned paths with nearly constant bit lengths, using the classical Subspace Theorem. Its real separation assumption matters. We treat the external Vojta statement as an input and have not rechecked its formal proof.
