# A numerical concentration requirement if the prime and its square avoid joint convergence

Let \(\mathcal M\) consist of the odd integers \(y>1\), prime to three, for which every positive shortcut iterate is at least \(y\). The published verification below \(2^{71}\), combined with an exact parity-word count, gives

\[
                       \sum_{y\in\mathcal M}\frac1y < 0.013.            \tag{1}
\]

This statement concerns all positive ordinary trajectories and uses no assumption about their eventual periodicity. For the ordinary minimum law \(\pi_y\), the only positive-mass values above one belong to \(\mathcal M\). If the fraction of primes \(p\in(P,2P]\) for which both \(p,p^2\) reach one tends to zero on any subsequence, then for every \(C>0\)

\[
  \sum_{y\in\mathcal M:\ y\pi_y>C}\pi_y\ \ge\ 1/2-0.013C.             \tag{2}
\]

In particular some genuine nonstandard minimum has \(y\pi_y>500/13\), exceeding 38.46. At least 24% of the entire ordinary law lies on nonstandard minima with \(y\pi_y>20\). Formula (1) gives an explicit scale for the guarded first-landing concentration that could support a missing joint cell. The available first-landing and full-cone estimates do not bound these normalized masses by 38.46. [Bařina, verification below \(2^{71}\)](https://doi.org/10.1007/s11227-025-07337-0) · [PR226, stationary law supported on prime-square minimum cells](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_b/EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md)

## Counting all allowable prefixes

Fix \(2^k\le y<2^{k+1}\), where \(k\ge71\). If \(g_i\) is the number of odd departures through raw date \(i\le k\), then \(T^i y=3^{g_i}2^{-i}y+E_i\), with \(0\le E_i<(3/2)^i\). Since \(T^iy\ge y\), every such prefix satisfies

\[
                        3^{g_i}2^{-i}\ge1-2^{-28}                       \tag{3}
\]

by \((3/4)^{71}<2^{-28}\). Let \(A_t\) count all length-\(t\) binary words obeying (3) at every prefix. At each new length add the two predecessor counts by ending grade, discarding exactly the entries violating (3). The raw word and the starting integer modulo \(2^t\) are in bijection, so \(A_t\) also counts all allowable residues.

For \(0\le l\le11\) truncate at \(t=k-l\). Each surviving residue \(r\in[0,2^t)\) has the lifts \(y=2^k+2^t j+r\), \(0\le j<2^l\). Exactly one class of the lift index modulo three is forbidden. Dropping \(r\) from the denominator bounds the sum of their reciprocals by \(2^{-k}W_l\), with

\[
 W_l=\max_{b=0,1,2}\ \sum_{0\le j<2^l,\ j\not\equiv b\ (3)} \frac{2^l}{2^l+j}.
\]

Use the minimum of \(2^{-k}A_{k-l}W_l\) over these twelve choices, separately in each octave. The exact integer replay rounds each summand of \(W_l\) upward in units of \(10^{-12}\). For the remaining \(k>1024\), (3) implies \(g_k\ge .63k\) by \(3^{63}/2^{100}<1-2^{-28}\). Hoeffding bounds \(2^{-k}A_k\le e^{-2(.13)^2 k}\). A geometric series with ratio \((1+2(.13)^2)^{-1}\) bounds the entire tail by \(10^{-12}\). Combining the finite and infinite parts gives the rational bound \(129992536738/10^{13}<0.013\). [Exact replay](check_minimum_reciprocal.py)

## Consequence for actual prime-square support

Any subsequence with joint convergence fraction tending to zero has a further subsequence with all physical minimum-cell frequencies converging. PR226 supplies a probability table \(s_{ij}\) with common marginal \(\pi\), supported on cells with positive physical limiting prime frequency. Thus \(s_{11}=0\), implying \(\pi_1\le1/2\). A minimum divisible by three has zero natural mass, since all its ancestors are dyadic multiples; a positive attained minimum is odd. Hence \(\sum_{y\in\mathcal M}\pi_y\ge1/2\). The terms with \(y\pi_y\le C\) have sum at most \(C\sum_{y\in\mathcal M}1/y\). This proves (2). Also \(\sum_{y\in\mathcal M}s_{1y}=\sum_{y\in\mathcal M}s_{y1}=\pi_1>0\). Thus each direction has an actual positive-frequency edge indexed by some \(y\in\mathcal M\) whose auxiliary stationary flow satisfies \(y s_{1y}>\pi_1/0.013\), respectively \(y s_{y1}>\pi_1/0.013\); the two minima can differ. The quantitative weight belongs to the auxiliary table. Its support implication gives the physical prime frequency's strict positivity.
