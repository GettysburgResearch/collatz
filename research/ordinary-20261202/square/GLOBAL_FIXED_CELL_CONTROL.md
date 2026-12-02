# Exact square exclusion at every input with persistence on both real paths

There exists one deterministic binary function \(f\) on the positive integers such that

* \(f(2n)=f(n)\) and \(f(n)f(n^2)=0\) for **every** positive integer \(n\).
* The ordinary natural density of \(f=1\), its relative prime-octave density, and its relative prime-square-octave density all tend to \(1/4\). For \(u\in[0,1)\), every nonconstant Fourier coefficient of \(f(\lfloor N2^u\rfloor)\) tends to zero uniformly in the frequency.
* Write \(L=\log_2 N\). Fix any \(0<\epsilon<1\). For a uniform odd integer or prime in \((N,2N]\), with probability tending to one, the labels on **both** actual Collatz paths \(n,n^2\) stay equal to their starting labels at every date through their respective first passages below \(2^{L^\epsilon}\), inclusive.

Thus even an unbounded subsequence exhibiting a prescribed positive joint cell cannot be deduced from these marginal, spectral and preterminal hypotheses. The mark is artificial. Genuine orbit minima have exact edge information down to their fixed terminal barrier. The [earlier control](PRETERMINAL_FIXED_CELL_CONTROL.md) established whole-octave exclusion on a subsequence and persistence through fixed powers of \(N\).

## A raw label and its square

Put \(D u=2u\bmod1\) and \(\alpha=\log_2 3\). At each scale \(j\) take a binary step function \(b_j\) on the circle, constant on the \(M=2^j\) equal mesh cells, for which both \(b_j\) and \(b_j(1-b_j\circ D)\) have all nonzero Fourier coefficients \(O(\sqrt{\log(2M)/M})\) and means within that error of \(1/2,1/4\) respectively. The same independent fair-bit bounded-differences argument as in the earlier control gives both simultaneously. Indeed changing one bit changes at most four of the \(2M\) refined cells of the product and two for the raw function. Its two input bits coincide on at most two refined cells. Apply concentration to real and imaginary parts at the \(2M\) discrete frequencies. The integral Fourier coefficients carry the usual cell integral factor of modulus at most one, with zero coefficient at nonzero multiples of \(2M\). Choose the first qualifying bit vector in lexicographic order using a sufficiently large absolute constant.

Take \(s_1=2^{16}\), \(s_{j+1}=s_j^4\), \(L_j=\exp(s_j)\), and \(\delta_j=L_{j+1}^{-(j+8)}\). For any positive integer \(A\), Dirichlet's approximation lemma supplies an integer multiple \(H=Ar\) with \(A\le H\le A\lceil A/\delta_j\rceil\) and \(\|H\alpha\|\le\delta_j\), by applying the lemma to \(\alpha\) with tolerance \(\delta_j/A\). Set \(K_j\) by this rule with \(A=\lceil\exp((j+8)s_j^2)\rceil\). In particular \(\log K_{j-1}=O(j s_j)\) while \(\log K_j\ge(j+8)s_j^2\). Write \(B_j(u)=b_j(K_j u)\). Set the selector frequency \(J_j\) by the same rule with \(A=\lceil(2^{j+2}(K_j+K_{j+1})+2)^4\rceil\).

On the plateau \(L_j\le t<\exp(s_j^2)\) set \(P_t=B_j\). On the transition \(\exp(s_j^2)\le t<L_{j+1}\) set

\[
 P_t(u)=B_j(u)+(B_{j+1}(u)-B_j(u))1_{\{\{J_j u\}<\tau(t)\}},\qquad
 \tau(t)=\frac{\log\log t-2\log s_j}{2\log s_j}.
\]

Below \(L_1\) use \(B_1\). For the positive integer \(x\), let \(t(x)=\log_2\operatorname{oddpart}(x)\), \(u(x)=\{\log_2 x\}\). Set

\[
 b(x)=P_{t(x)}(u(x)),\qquad f(x)=b(x)(1-b(x^2)).                 \tag{1}
\]

Doubling preserves both arguments of \(b\); (1) gives both exact identities immediately. In particular a transition between two frequencies cannot create a square exception.

## Uniform Fourier control across transitions

For \(r,s\in\{j,j+1\}\), each function \(G_{rs}(u)=B_r(u)(1-B_s(2u))\) has mean \(1/4+o(1)\) and all nonzero Fourier coefficients \(o(1)\), uniformly. The equal-index case is exactly the choice of the bit patterns. For unequal indices Fejér-smooth the lower-frequency factor to degree \(\lfloor K_{j+1}/4\rfloor\). Its \(L^1\) error is \(O(2^{j+1}K_j\log(2K_{j+1})/K_{j+1})=o(1)\) by the stated frequency separation. Multiplication by the other bounded factor preserves that error. The higher-frequency factor has spectrum on multiples of \(K_{j+1}\), or of \(2K_{j+1}\). At each output frequency there is at most one low/high frequency decomposition. At nonzero output at least one nonconstant coefficient tends to zero, and at zero the two means multiply. These arguments use \(\|h-h*F_d\|_1\ll \operatorname{Var}(h)\log(2d)/d\) for the Fejér kernel, from the translation bound for a function of bounded variation.

Now allow arbitrary selector thresholds \(\tau_1,\tau_2\) for the two factors at \(u,2u\). Their product expands as \(\sum_{r,s}G_{rs}(u)A_{rs}(J_j u)\), with four masks \(A_{rs}\) of thresholds at arguments \(v,2v\); they partition the circle. Fejér-smooth every \(G_{rs}\) to degree \(\lfloor J_j/4\rfloor\), at total \(L^1\) cost \(o(1)\) by the definition of \(J_j\). At each output frequency the decomposition into a smoothed frequency and a multiple of \(J_j\) is unique if it exists. Nonzero smoothed frequencies contribute \(o(1)\). If it is zero, all four smoothed means equal \(1/4+o(1)\), and the sum of the masks equals one. Thus the product has mean \(1/4+o(1)\) and uniform nonconstant Fourier bound \(o(1)\), including every intermediate choice of thresholds and either endpoint plateau.

For any fixed \(0<c<1\), all \(t\in[L^c/3,6L]\) eventually use at most two consecutive patterns and one selector, treating the neighboring plateau by the endpoint threshold. In fact \(\log\log t\) changes by \(O_c(1)\), whereas the gaps between consecutive boundaries in that variable tend to infinity. The total threshold change is \(O_c(1/\log\log L)\). Each frequency that occurs on this range satisfies \(H\le \exp(O((\log L)^{17}))\) and \(\|H\alpha\|\le L^{-10}\) eventually. The growth estimate follows from \(\log K_{j+1}=O(j s_j^{16})\) and the same bound for \(\log J_j\) from its construction. For the resonance estimate, a pattern of index \(j\), including its preceding transition, and selector \(j\) can only occur at \(t\le L_{j+1}\). Hence \(L\le (3 L_{j+1})^{1/c}\), and the increasing exponent in \(\delta_j\) gives the claim.

The log-octave function of \(f\) is within \(o(1)\) in \(L^1\) of \(P_L(L+u)(1-P_{2L}(2(L+u)))\). Discard the integer cells where \(v_2(\lfloor N2^u\rfloor)>\sqrt L\), whose total angular measure is \(o(1)\). In the remaining cells both odd-part heights are within the indicated range. Away from the selector strips of total measure \(O(1/\log\log L)\), both threshold decisions equal the frozen ones. Rounding the angle costs \(o(1)\): the profiles have at most \(\exp(O((\log L)^{17}))\) jumps and the angular perturbation is \(O(1/N)\). The Fourier assertions follow. Prime sampling of such unions of intervals costs \(o(1)\) by the classical prime number theorem with error \(O(x\exp(-c_0\sqrt{\log x}))\) per endpoint. Ordinary sampling has smaller error. The physical angular density \(2^u\log2\) can be approximated in \(L^1\) by fixed trigonometric polynomials, so the fixed weight preserves the limiting mean. The same reasoning for prime squares uses the frozen profile at \(2L,4L\) pulled back by \(D\). Ordinary natural density follows by octave summation.

## Why the true paths retain the mark down to the smaller height

We use the source-qualified [PR225 physical grid and equations (2)–(4)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md). Before passage below a sufficiently large fixed power of \(L\), both true paths have their time bounded by \(C L\), and their additive affine intercepts by \(L^D\) outside an arbitrarily small log-power exception. At each late date \(s\ge C_0\log L\) the linear coefficient \(a=3^{Q_s}2^{-s}\) has \(-\log a\ge c_0s\) on this event. The heights stay below \(N^3\) for large \(N\), by the same source's centered grade bound and the affine formula.

We first bound the largest actual even run from a state \(y\ge 2^{L^\epsilon}/2\) on these segments by \(h=\lceil A\log_2 L\rceil\), with probability tending to one. At dates \(s<C_0\log L\), the event of \(h\) zero parity bits is tested in \(s+h\) initial bits; the parity bijection and the at-most-four-root bound for odd squares give \(O(2^{-h}+2^{s+h}/N)\) for odd integer parameters, with absolute constant. At later dates \(y=\lfloor a n^d\rfloor+e\) with \(d=1,2\) and \(0\le e\le L^D+1\). Since \(y\ge2^{L^\epsilon}/2\), one has \(aN^d\gg2^{L^\epsilon}\). For any candidate date and grade satisfying these bounds, apply the one-coordinate marginal of the physical grid with modulus \(2^h\), taking the unused coefficient to be \(N^{-1/2}\) on a linear arm or \(N^{-1}\) on a square arm. Both grid margins can be made at least \(C_1\log L\), by choosing \(C_0\) sufficiently large after \(A,C_1\). Thus the probability for every given offset of the residue \(-e\bmod 2^h\) is \(2^{-h}+O(L^{-C_1/12})\), provided \(2^h\le L^{C_1/100}\). Sum over \(O(L^2)\) date/grade choices and \(O(L^D)\) offsets. Choose \(A>D+5\) and then \(C_1\) large enough so the resulting exceptional fraction on odd integers is \(o(L^{-1})\). Transfer to primes by their ordinary octave proportion \(\gg1/L\). The exceptional probabilities of the imported one-arm controls are chosen small enough at the outset. This argument bounds the valuation of the state itself, including the crossing state, without assuming that its subsequent even run remains in the segment.

All heights through the first passage below \(2^{L^\epsilon}\) are at least half that threshold. On the preceding event every such \(y\) therefore has \(t(y)\ge L^\epsilon/2\). The odd-part heights of both \(y\) and \(y^2\) lie in \([L^\epsilon/3,6L]\). On the path from \(x=n^d\), the exact real edge identity gives simultaneously at every date \(s\)

\[
 \log_2 T^s x=\log_2 x+Q_s(x)\alpha-s+O(L\,2^{-L^\epsilon}).
\]

At every active frequency, multiplying this angular displacement by \(H\) leaves distance \(O(L^{-3})\) from an integer, by the growth and resonance bounds above. The same holds for the doubled angle in \(b(y^2)\). Exclude starting angles at distance \(O(L^{-3})\) in each raw \(K_i\)-coordinate from any bit boundary, and exclude the full threshold variation strips in the selector coordinates with the same enlargement. Their total measure tends to zero; there are only \(O(2^{j+1})\) raw boundaries in each pattern coordinate. Pulling the exclusions back under doubling and quadrupling treats both initial arms and their squared arguments. The earlier interval count transfers the exceptional measure to actual primes and odds. Every remaining trajectory keeps all four decisions in (1) through its required passage. This proves the asserted persistence with a single \(f\) for all fixed \(\epsilon\).
