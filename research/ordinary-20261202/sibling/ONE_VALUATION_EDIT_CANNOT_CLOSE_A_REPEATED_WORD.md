# A nontrivial integer cycle cannot have a two-mismatch valuation rotation

**Proposed all-height exclusion.** In a primitive nontrivial positive Collatz cycle, every proper cyclic rotation of the odd-to-odd valuation list differs from that list in at least three positions. Consequently, fix any nonempty list of positive valuation exponents, repeat it at least twice, and change a single exponent by any nonzero amount that leaves it positive. The resulting list cannot describe a nontrivial positive ordinary cycle. The base list is arbitrary. This covers both signs of the change and all repetition counts of at least two. Arbitrary cycle itineraries and nonperiodic orbits remain open.

Write \(x_i\) for the odd states and \(a_i=v_2(3x_i+1)\) for their division counts, with indices taken cyclically. Write \(p\) for the number of odd states in the specified circuit, and \(s,M\) for the smallest and largest odd states. The argument works on a circuit written with possible repeated laps whenever the proposed rotation actually changes its valuation word.

Suppose some rotation of the list changes exactly two positions. There is a cyclic interval of at least \(r\ge(p-2)/2\) consecutive unchanged positions, since removing the two mismatches leaves at most two runs of matches. Follow the two phases of the ordinary cycle across that interval. The identity \(2^{a_i}x_{i+1}=3x_i+1\) implies
\[
    2^{a_i+\cdots+a_{i+r-1}}(z-z')=3^r(x-x')
\]
for the starting odd states \(x,x'\) and ending odd states \(z,z'\). The endings are distinct: equality would give identical future states forever and hence zero mismatches over the entire rotated circuit. Thus their nonzero difference is divisible by \(3^r\), in particular \(M\ge 3^r\). Every odd-to-odd step satisfies \(x_{i+1}+1\le(3/2)(x_i+1)\). Following the actual path from the minimum to the maximum gives \(M+1\le(3/2)^p(s+1)\). Together,
\[
 \log_2(s+1)>r\log_2 3-p(\log_2 3-1)
        \ \ge\ (1-\tfrac12\log_2 3)p-\log_2 3
        \ >\ p/5-2 .                                            \tag{1}
\]
Exactly one mismatch is impossible since rotation preserves the sum of the entries. Zero mismatches at a proper rotation of a primitive physical cycle are also impossible: the two phases then have identical future shortcut parities, so the two starts agree modulo \(2^t\) for every \(t\) and are equal.

The exact cycle product is \(2^A=\prod_{i<p}(3+1/x_i)\), where \(A=\sum a_i<2p\) for a nontrivial cycle. The [elementary logarithmic cycle bound](../coordinator/ELEMENTARY_CYCLE_CLOCK.md) therefore gives \(s<2^{175}p^{5.59}\). For \(p\ge2048\), \(p/5>178+6\log_2p\): this holds at 2048 and the left-hand side increases faster thereafter. This contradicts (1).

For \(1\le p<2048\), use \(s\ge H=2^{71}\) from [Bařina's published positive verification](https://doi.org/10.1007/s11227-025-07337-0). The product gives \(1<2^A/3^p<1+2p/(3H)\), since \((1+t)^p\le(1-pt)^{-1}<1+2pt\) at \(t=1/(3H)\). For each of the 2,047 possible \(p\), exact integer arithmetic gives \(3H(2^{\lfloor\log_2(3^p)\rfloor+1}-3^p)>2p3^p\). The least power of two above \(3^p\) is already outside the necessary interval. [Exact integer check](check_one_valuation_edit.py)

For the single-edit corollary, rotate the edited list by one copy of its unedited base. Only the edited position and its translate differ, and they are distinct for at least two copies. The two-mismatch contradiction applies directly.

The [earlier six-mismatch denominator theorem](https://github.com/GettysburgResearch/collatz/blob/505d3fe782922904e86477990cc5d41e9110edda/research/astra-infinite-descent-20261127/cycles/ROTATION_DENOMINATORS.md) handles up to six mismatches for all sufficiently large periods with an ineffective onset. The product check and (1) close the two-mismatch case at every period. The [earlier repeated-block work](https://github.com/GettysburgResearch/collatz/blob/2c871ba103c62603709a9af63099387738f31311/research/astra-global-rigidity-20261128/cycles/REPEATED_BLOCK_DRAWDOWN.md) explicitly notes the \(3^r\) endpoint divisibility. Earlier [single-pulse results](https://github.com/GettysburgResearch/collatz/blob/79d15f67bed8307fb7a699d52b62b24f1260987b/research/outlier-bridges/ALL_REPETITION_SINGLE_PULSE.md) handle upward changes for particular negative-cycle bases, including their one-copy cases.

The earlier spread result leaves a separate combinatorial possibility. For example, the exponent list `(1,1,2,1,2,2,2,2,2)` differs from every proper rotation in at least four positions. Starting at the odd rational `42731/13085`, its nine applications give the successive numerators `70639, 112501, 87647, 138013, 106781, 83357, 65789, 52613, 42731` over that same denominator. Its ratio of largest to smallest odd state is `138013/42731`, between `256/81` and `4`. This is an exact rational control for those two numerical and combinatorial tests. The integrality requirement for a positive integer cycle is essential.
