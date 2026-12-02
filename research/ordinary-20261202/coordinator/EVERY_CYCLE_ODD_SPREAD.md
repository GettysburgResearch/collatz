# A uniform physical spread for every nontrivial positive ordinary cycle

**Source-qualified theorem.** In each nontrivial positive integer Collatz cycle, the greatest odd state exceeds **2.94 times the least odd state**. This includes cycles with arbitrary positive valuations, every period and any initially purported common divisor of its clocks. The high-height argument below and a separate [finite-height certificate](../creative/NARROW_FINITE.md) use actual integers. The external inputs are the verified convergence interval through starts below \(2^{71}\) and the all-height two-logarithm bound stated below. The ordinary finite-range argument proves the stronger spread factor three up to minimum 2^65536. Below 2^71 the published ordinary convergence verification already rules out a nontrivial cycle. [Bařina, 2025](https://doi.org/10.1007/s11227-025-07337-0)

The physical ratio concerns the integers visited by one cycle. PR213 already proved an asymptotic lower bound of three and a power-rate refinement with an unspecified constant and onset. A later conditional preprint-based result gives asymptotic spread at least four. The present finite-height and upper-tail joins address the possible exceptional cycles left by such asymptotic estimates. [PR213 width theorem and rate](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/WIDTH_THREE_RATE.md) · [Fourfold asymptotic theorem](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/cycles/phase6/FOURFOLD_ODD_SPREAD.md)

[Baton Relay 259, Theorem 1.2](https://rstation.ai/problems/collatz/papers/259/v1) proves a lower bound of 1.435618 on *discrepancy span*, corresponding approximately to physical ratio 2.705 when the cycle accumulates a small correction. The [earlier three-sum argument](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md) gives an asymptotic coding bound with an unspecified onset. Here a short arc of variable labels has no two endpoints separated by a winding-one step. A finite discrepancy estimate for one specific arc then makes a contradiction valid on the whole upper tail. A cycle wider than the stated ratio remains possible.

## A quantitative rank chart

Suppose the odd states of a nontrivial positive cycle all lie in \([s,Rs]\), \(R=147/50\). Let \(p\) count its distinct odd states, \(A\) its total of valuations, \(\gamma=\log_2 3\), \(\rho=A/p\). It suffices here to consider \(s\ge 2^{65536}\). Each odd edge \(2^e x'=3x+1\) has \(e\le3\). No three consecutive raw inputs are even. Every raw parity prefix of length \(3b\) specifies one residue modulo \(2^{3b}\), by induction on the bits using the odd numerator of the affine slope. Choose \(b=\lceil\log_8(4s)\rceil\). There are at most \(7^b\) possible prefixes, and the odd sites are distinct below \(8^b\). Since \(7^{16}<8^{15}\),
\[
                 p<28s^{15/16},\qquad 0<\rho-\gamma<1/(2s).
\]
The second bound follows by multiplying the edge equations and taking logarithms. At the other end the external all-height theorem gives
\[
 (\ln(4/3))p^{-4.054323765}\le A\ln2-p\ln3=\sum_x\ln(1+1/(3x))<p/(3s).
\]
In particular \(s<2p^{5.055}\). Here \(p\) is the original period, with no reduction required. [All-height logarithm theorem, Theorem 1.6](https://doi.org/10.5281/zenodo.24706337) · [The same two-logarithm input as printed in equation (1)](https://rstation.ai/problems/collatz/papers/259/v1)

Put \(v=1/8\), \(L=2^{1-v}s\). Fold each odd state \(x\) to its unique label \(Z=cx\in[L,2L)\), with tag \(c=1\) or \(2\). This is possible because \(s>L/2\) and \(Rs<2L\). Order the distinct labels by ranks \(0\le r<p\) and extend by \(Z_{r+p}=2Z_r,\ c_{r+p}=2c_r\). The true map on these lifted labels sends \(Z_r\) to \(3Z_r+c_r\), a strictly increasing permutation of the doubly infinite ordered set. Indeed the fundamental labels are distinct integers with tags in \(\{1,2\}\); across the seam the new tag is at least two. The true successors permute the dyadic rays, and doubling commutes with the lifted map. Its rank translation is \(A\), because summing the windings over one period counts the actual valuations plus the telescoping change in the powers of two in the tags. Thus \(\gcd(A,p)=1\) and \(Z_{r+A}=3Z_r+c_r\). [Original two-grade rank chart and Sidon construction](https://github.com/GettysburgResearch/collatz/blob/e71eab1a67515694862848cc11086915b93f4b5a/research/astra-critical-rigidity-20261128/cycles/TWO_GRADE_SIDON.md)

The quantities \(g_r=\log_2(Z_r/L)-r/p\) are periodic. At one rank step of size \(A\) their change has magnitude less than \(1/(2s)\), by the same logarithmic identity. Transitivity makes their range at most \(p/(2s)\). Since \(g_0\ge0\) and \(g_{p-1}<1/p\), all satisfy \(|g_r|<p/(2s)+1/p<2^{-17}\), using the two period bounds above.

## Three-sum labels on a fixed window of ranks

Use offsets \(0\le j\le J=\lfloor p/8192\rfloor\). At each fundamental base \(r\), all unwrapped tags \(c_{r+j}\) belong to \(\{1,2\}\). At a wrapped position the fundamental rank fraction is at most \(1/8192\). Its label is below \(2s\), hence its fundamental tag is one and its unwrapped tag is two. Outside the fixed interval
\[
            I=[v-1/4096,\ v+0.5561]
\]
all tags at that base agree. Below the interval all labels are below \(2s\) because \(j/p\le1/8192\). Above it, the fundamental labels exceed \(Rs\) because \(\log_2(R/2)<0.556\), and any wrapped label has tag two by the preceding observation. In the following, a variable row means a base where the tags differ. This interval has length less than 0.55635.

Take any two distinct multisets of three offsets, with repetitions allowed, and denote the difference of their three monomials on either side by \(P\). Write \(H_r=P(E)Z_r\), where \(E\) shifts spatial rank by one. At the next fundamental base \(r'=(r+A)\bmod p\), with winding \(b=\lfloor(r+A)/p\rfloor\in\{1,2\}\),
\[
                   2^b H_{r'}=3H_r+P(E)c_r,\qquad |P(E)c_r|\le3.
\]
Suppose \(H_r=0\) but \(H_{r'}\ne0\). Then \(b=1\), \(P(E)c_r=\pm2\), and \(H_{r'}=\pm1\). The departure must be variable. The arrival is variable too, since with a common tag all labels have the same parity and an equal-length difference of sums is even. For winding one the successor rank fraction is \(r/p+(\rho-1)\) without wrap. Both fractions cannot lie in \(I\), whose length is smaller than \(\rho-1\). Thus zero propagates around the entire cycle. But with \(\xi=2^{1/p}\) the exact doubling extension gives
\[
       \sum_{r=0}^{p-1}\xi^{-r}H_r=P(\xi)\sum_{r=0}^{p-1}\xi^{-r}Z_r\ne0.
\]
Here \(P\) is nonzero with degree less than \(p\), and \(T^p-2\) is Eisenstein at 2. In particular distinct triples have distinct initial integer label sums.

## An explicit number of variable rows for all window lengths

Put \(n=\lceil(\log_2 s+4)/\gamma\rceil+1\). Follow the next \(n\) chronological edges from base zero, at rank fractions \(\{t\rho\}\) for \(0\le t<n\). Set \(u=\{-170\rho\}\). The elementary logarithm brackets in the [replay](check_physical_spread.py) give \(0.55635<u<0.557\). Enlarge \(I\) to a half-open circular arc of length \(u\) containing it in its interior.

For any circle rotation of angle \(\rho\), the visits to an arc of length \(\{-170\rho\}\) in \(n\) consecutive dates are at most \(un+\operatorname{osc}(S_{170})\), where \(S_j(x)=\sum_{i<j}\{x+i\rho\}\) and osc is its supremum minus infimum. Indeed \(1_{[1-u,1)}(x)-u=\{x\}-\{x+u\}\). Sum in time, with a translate for the arc, and cancel the two time ranges displaced by 170, leaving a difference of two 170-term sums.

We have \(|\rho-84/53|<1/53^2\). A 53-point orbit differs from a uniformly spaced translated 53-grid by less than \(1/53\) at each point, all deviations having the same sign. In comparing their fractional-part sums at most two values can wrap at the seam, so the sums differ by at most three. The equally spaced fractional-part sum has oscillation one. Thus \(\operatorname{osc}(S_{53})\le7\). Since \(170=3\cdot53+11\), the oscillation of \(S_{170}\) is at most \(3\cdot7+11\le35\). The number \(k\) of variable rows consequently satisfies \(k\le0.557n+35\).

## An effective triple-code bound and the contradiction

For each of the \(J+1\) offsets take the binary vector of tags minus one on those \(k\) rows. Equality of two coordinatewise triple sums gives matching aggregate tags at all \(n\) rows. Iterating the affine identity, the initial difference of integer label sums is divisible by \(2^{\lfloor n\rho\rfloor}\), because the factor \(3^n\) is odd. Its magnitude is less than \(3L\), whereas \(2^{\lfloor n\rho\rfloor}>8s\). It is zero. The preceding rank argument then identifies the two triples, so these vectors form a binary \(B_3\) code of size \(M=J+1\).

For any such code, \(M^3\le 6(16/5)^k\). To see this, let \(F\) be the characteristic polynomial of the uniform measure on the code. The collision probability for two independent triple sums is \(\int |F|^6\) on the \(k\)-torus. This quantity is convex in the measure and invariant under flipping any subset of bits. Averaging over all flips yields the uniform cube, whose collision probability is \((20/64)^k\). On the code at most six permutations realize a specified triple, bounding its probability of collision by \(6/M^3\). This is the finite Polyanskiy bound used in the earlier [three-sum paper](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md).

With \(z=\log_2 s\), \(p<8192M\) and \(\log_2(16/5)/3<0.56\), we now have
\[
 (z-1)/5.055 < \log_2p
 <14+0.56\,[0.557((z+4)/1.584+2)+35].
\]
At \(z=65536\) the left side already exceeds the right by more than 20 bits, and its slope is larger. This excludes every height in the tail. The argument uses no limit in the period or the physical minimum.
