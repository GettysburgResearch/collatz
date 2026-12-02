# A power bound on the gap below three for an ordinary cycle

In any nontrivial positive ordinary Collatz cycle with least odd state \(s\) and greatest odd state \(X\),
\[
                         X> 3s-16s^{45/46}.
\]
In the entire range \(s\le 2^{65536}\), the separate [finite unrestricted count](MANY_SMALLER_PRECURSORS.md) gives \(X>3.01s\) or excludes the cycle. For larger \(s\), the bound permits only a shrinking relative interval below three. For instance it implies \(X/s>3-2^{-1400}\) at every height. It does not decide whether a cycle can lie in the remaining interval immediately below three. The inputs for this power estimate are the external all-height logarithm theorem, the verified interval below \(2^{71}\), and the effective integer sparse-recurrence argument using Voutier and Mann.

The earlier [PR213 rate](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/WIDTH_THREE_RATE.md) already had an asymptotically better exponent, approximately 0.03258, with an unspecified constant and onset. This finite bound has explicit constants and no exceptional period interval. The subsequent [anchored sixth difference](../creative/ANCHORED_SIXTH_DIFFERENCE.md) improves both the exponent and the explicit uniform gap.

## Keeping the actual separation between the two tag changes

Suppose \(X/s=R\le3-16s^{-1/46}\), and put \(z=\log_2s\ge65536\). The [2.94 theorem](EVERY_CYCLE_ODD_SPREAD.md) already excludes \(R\le2.94\). Use its ordinary chart with \(p\) odd sites, \(A\) divisions and \(\rho=A/p\). Write \(l=\log_2p\) and \(m=\lceil z/46\rceil\). Use the integer window \(W=\lfloor p/2^m\rfloor\). From the [effective rank estimates](EFFECTIVE_RANK_RECURRENCE.md),
\[
   (z-1)/5.055< l < z,\qquad p<48s^{9/10}.
\]
Thus \(6\log_2 l < m\). It holds already with \(l\) replaced by \(z\), since \(6\log_2(65536)=96\) and the derivative of \(6\log_2 z\) is at most \(6/32768<1/46\). The degree bound in the sparse recurrence lemma holds. The octave error in log rank, at most \(p/(2s)+1/p\), is less than \(2^{-m-2}\) by the same two period bounds. Both contributions are less than \(2^{-m-3}\) at \(z=65536\), with strictly faster decay thereafter.

Let \(v=1/8,\ \alpha=\rho-1,\ \eta=\log_2(R/2)\) and \(\epsilon=2^{1-m}\). The mixed rows for the \(W+1\) offsets are in \(I=[v-\epsilon,v+\eta+\epsilon]\). All higher rows have tag two, and all lower ones have tag one, including the wrapped offsets via the ordinary chart. Since \(-\log_2(1-x)>x\) for \(0<x<1\), the assumed upper bound on \(R\) gives
\[
     \alpha-\eta > (16/3)s^{-1/46}>4\cdot 2^{-m}=2\epsilon.
\]
The [four-term comparison](../creative/FOUR_SUM_SEAM.md) now ensures that a difference of four label sums vanishing at any one origin vanishes at every base of fractional rank in \([1/2,3/4]\). The [effective recurrence theorem](EFFECTIVE_RANK_RECURRENCE.md) rules out this full arc for every nonzero polynomial representing a comparison: it has at most eight coefficients bounded by four and degree at most \(W\). Thus the integer four-sums of the \(W+1\) different labels are all distinct up to permutation.

## A finite four-sum bound

Record the tags of all columns over \(n=\lceil(z+4)/\log_2 3\rceil+1\) chronological dates beginning at rank zero. The enclosing arc \( [1/8-1/7000,\,1/8-1/7000+\{-199\rho\}) \) from the [precursor proof](MANY_SMALLER_PRECURSORS.md) covers every mixed date. Its finite rotation discrepancy gives \(k\le0.59247n+4\) possible nonconstant binary positions. Equal four-column coordinate sums force equality of the initial integer four-sums. Indeed their difference is divisible by \(2^{\lfloor n\rho\rfloor}>8s\), and four numbers in the initial octave have sum range of length less than \(4L<8s\).

For four independent samples on each side, convexity of the Fourier integral \(\int |F|^8\) and independent bit flips bound the collision probability from below by \((70/256)^k\). The uniform binary coordinate contributes \(\binom84/2^8\). Each unordered four-sum has at most 24 permutations, so for \(M=W+1\),
\[
  4\log_2 M\le\log_2 24 + k\log_2(256/70).
\]
Since \(p<2^m M\), these inequalities require
\[
 (z-1)/5.055
 < z/46+3+0.468\,[\,0.59247((z+4)/1.58496+2)+4\,].
\]
The left side exceeds the right by more than 60 bits already at \(z=65536\), with strictly greater slope. This contradiction proves the power bound. [Exact numerical inequalities](check_subcritical_gap.py)
