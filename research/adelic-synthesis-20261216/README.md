# A joint height test for one ordinary Collatz orbit

**Exploration, PROPOSED unless specified. Collatz is OPEN.** Use the shortcut map on positive integers, recording its successive odd values by
$$2^{a_i}x_{i+1}=3x_i+1,\qquad a_i=v_2(3x_i+1).$$
A least failure has a forward orbit above its start. A repetition produces a cycle, and otherwise the orbit escapes every fixed bound. Both cases need exclusion.

## The coupling to be proved

For an odd time i record its angle $u_i=\{\log_2(x_i/S)\}$ at fixed S, the parity decisions to its right and the inverse decisions to its left. Its angle advances by $\log_2 3+\log_2(1+1/(3x_i))$ modulo one. Its right word of length r fixes $x_i$ modulo $2^{1+\sum_{j=i}^{i+r-1} a_j}$, by subtracting the affine recurrences and using odd endpoints. Its left word of length l fixes it modulo $3^l$ by forward iteration. Thus two distinct states with both words in common must differ by at least the **product** of those moduli. The placement in a single octave matters when turning an angle gap into a height gap.

The aim is to amplify these joint constraints along the *same* orbit via integral minors or higher tensors. A count of likely trajectories, a bound for a single pair, or a construction with a new start at every scale cannot exclude a fixed positive exception. In particular we have to charge the height of auxiliary maps as well as that of the original integer.

## Starting points

Frozen research heads for comparison, without blanket reliance on their proposed analytic claims.

- [#234, folded cycles and waves](https://github.com/GettysburgResearch/collatz/tree/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212)
- [#236, endpoint and boundary](https://github.com/GettysburgResearch/collatz/tree/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor)
- [#238, Fourier and tensor tests](https://github.com/GettysburgResearch/collatz/tree/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213)
- [#239, sampled minor](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/RANK.md)
