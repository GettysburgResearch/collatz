# What a single count near zero can detect

**PROPOSED, 20 December 2026.** The positive shortcut is $T(2v)=v$, $T(2v+1)=3v+2$. The arithmetic below counts odd departures. The results extend [Spectrum](../response/SPECTRUM.md) under the specific written inputs in each note.

## Original shortcut

[Point](POINT.md) works on the ordinary integer octave $[2^n,2^{n+1})$ at $k=\lfloor n/(1-\tfrac12\log_2 3)\rfloor$. Set $D=k-2Q_k$. Take $b_n$ tending to infinity arbitrarily slowly with $b_n=o(\sqrt k)$. The limit
$$
      \lim_n\left(\frac{\sqrt{2\pi k}}{b_n}\Pr(b_n<D\le2b_n)
                                  -2\Pr(D>2b_n)\right)
$$
is zero if there are no other positive cycles. Otherwise it is at least an absolute positive constant times the **sum of their periods**, even if their basins are very small. Dividing by the finite table minimum of [Point §6](POINT.md#6-calibration-by-a-finite-table) gives an explicit lower bound of 1.998 times the period sum in the limit. A matching upper estimate excluding other cycles remains open. Escapes give neither term in the limit.

A fixed bin has a subtle problem. With finitely many cycles and any fixed integer $s\ge3$, the sequence $\sqrt k\Pr(D=s)$ at matching parities has a whole nondegenerate interval of limit points, even under universal convergence. [Point (9)](POINT.md) computes the oscillating coefficient from the angular measure of PR 246. Its proof and the moving band result extend [Clock averaging](../signed/AVERAGE.md) by leaving $t^{2/3}$ to $2t^{2/3}$ steps unread. Compare the traveling interval in [Cycles](../signed/CYCLES.md), which excludes the known cycle in its finite test.

[Fibres](FIBRES.md) gives the endpoint coefficient of [Heat](../signed/HEAT.md) as an explicit sum of real intervals in the joint real and ternary law of PR 246. Finiteness for a fixed nonnegative endpoint test is independent of the bounded launch interval away from zero. At the displaced count $Q_{5m}=3m$, the series converges with the weight $M^\delta/T^{5m}x$ for $0\le\delta<.08873$, where M is the least state seen through that date. The case with weight one remains open.

## Why several pieces of the ordinary moment argument are insufficient

[Plant](PLANT.md) changes one binary residue of density $2^{-r}$, for arbitrarily large r. Both alternative rules have the genuine parity bijection at **every depth** and preserve the ordinary $1,2$ cycle. For all dates up to r, their complete count tables on every positive input coincide with T's. One preserves every indegree. The other always increases odd inputs by more than a factor of $3/2$ and can have exactly one missing odd predecessor. Each has an explicit 149-step cycle created by a changed arrow.

[Transfer](TRANSFER.md) proves that in each alternative, both moment gaps in Spectrum are at least order $2^{-r}$ in the octave limit. The proof reestablishes a one-input renewal comparison including the necessary finite binary state. It also proves uniform basin lower bounds by pruning strict inverse rows and controlling the remaining tail. This separates the desired sharp upper bound from a collection of individually strong properties. The examples make no claim about an altered trajectory occurring under T.

## Checks

Run `python3 -B check_point.py`, `python3 -B check_fibres.py` and `python3 -B check_plant.py` here using Python 3.10 or later with assertions enabled. All use only the standard library. The checks compare finite row weights, ordinary count cutoffs, cycle and parity identities and the modified inverse recurrences. They do not establish the limiting analytic estimates or certify the written proofs.
