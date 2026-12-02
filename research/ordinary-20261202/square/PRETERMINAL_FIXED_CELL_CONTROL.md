# A fixed-cell obstruction that persists down the true root and square trajectories

There exists a single deterministic binary function \(f\) on the positive integers with these four properties.

1. \(f(2n)=f(n)\) exactly. Its ordinary natural density, prime-octave density and prime-square-octave density are all \(1/4\) in the limit.
2. The logarithmic octave functions \(u\mapsto f(\lfloor N2^u\rfloor)\) have every nonconstant circle Fourier coefficient tending to zero **uniformly in its frequency**.
3. On actual positive Collatz paths from a uniform prime or odd integer \(n\in(N,2N]\), fix \(0<\beta<1\). With probability \(1-o_\beta(1)\), on **both** arms \(n,n^2\) the label stays constant at every raw date through its own first passage below \(N^\beta\), inclusive. This holds for every fixed \(\beta\) with the same \(f\).
4. On infinitely many complete octaves every odd \(n\) satisfies \(f(n)f(n^2)=0\), including every prime there.

This is a control for inferring a positive exact degree-two support cell from fixed-power-cut dynamics, marginal positivity and Fourier regularity. The labels are artificial, and the construction uses PR225 solely to control the ordinary trajectories through the specified passages. Exact invariance on every edge above a fixed barrier, which the true minimum marks possess, is a stronger condition. The earlier [PR225 sparse relabeling](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/OWN_GAP_ENDPOINT_LIST_CALIBRATION.md) imposed exact square agreement and density-one one-edge agreement. Here there is pointwise square self-exclusion on whole prime octaves, persistence all the way to each fixed power on real paths, and simultaneous Fourier flatness.

## Patterns that exclude their doubles

Write \(D u=2u\bmod1\). On the circle choose \(B_j\) as a union of binary intervals of mesh \(1/M\), \(M=2^j\), such that \(E_j=B_j\setminus D^{-1}B_j\) satisfies
\[
 |\widehat {1_{E_j}}(0)-1/4|
  +\sup_{k\ne0}|\widehat {1_{E_j}}(k)|\ll\sqrt{\log(2M)/M}.
\]
Use the lexicographically first qualifying binary vector with an adequate absolute constant. Existence follows by assigning each cell an independent fair bit. On each of the \(2M\) refined cells the mark is one bit times one minus another. Those bits coincide on at most two cells, and elsewhere its expectation is \(1/4\). Changing one bit affects at most four refined cells. Each normalized finite Fourier coefficient thus has real and imaginary parts with bounded-difference tails \(O(\exp(-cMt^2))\) at deviation \(t\). A union bound over the \(2M\) discrete frequencies gives the choice. Each continuous Fourier coefficient of this step function equals the corresponding discrete coefficient times a factor of magnitude at most one; every nonzero multiple of \(2M\) has coefficient zero. Immediate from its definition,
\[
                            E_j\cap D^{-1}E_j=\varnothing.             \tag{1}
\]

Put \(\alpha=\log_2 3\), \(L_1=2^{16}\), \(L_{j+1}=L_j^4\). By Dirichlet's principle choose \(1\le K_j\le L_{j+1}^4\) with \(\|K_j\alpha\|\le L_{j+1}^{-4}\), changing bounds by an absolute factor if rounding requires it. Use the circle functions \(V_j(u)=1_{E_j}(K_j u)\), with the arguments always taken modulo one. Their variation is \(O(2^jK_j)\), and their uniform Fourier flatness follows from that of \(E_j\).

A second integer \(J_j\) selects which of \(V_j,V_{j+1}\) to use in a transition. Take
\[
 B=\left\lceil (j+2)(2^{j+2}(K_j+K_{j+1})+2)^4\right\rceil .
\]
Choose \(1\le r\le 2B L_{j+1}^4\) by Dirichlet with \(\|r\alpha\|\le L_{j+1}^{-4}/B\), and set \(J_j=Br\). Then \(J_j\ge B\), \(\|J_j\alpha\|\le L_{j+1}^{-4}\), and \(J_j\le L_{j+1}^{C}\) with an absolute \(C\). For \(0\le\tau\le1\) set
\[
 V_{j,\tau}(u)=V_j(u)+(V_{j+1}(u)-V_j(u))1_{\{\{J_ju\}<\tau\}} .
\]
This binary function has mean \(1/4+o(1)\) and all nonzero Fourier coefficients \(o(1)\), uniformly over \(\tau\). To verify this, Fejér-smooth each \(V_i\), \(i=j,j+1\), to degree \(\lfloor B/4\rfloor\). Its \(L^1\) error is \(O(2^iK_i \log(2B)/B)=o(1)\), by translation variation and the first absolute moment of the Fejér kernel. This changes even the product coefficients by \(o(1)\). For a given frequency there is at most one representation as a frequency in the smoothed range plus an integer multiple of \(J_j\). A nonzero frequency from the smoothed factor has coefficient \(o(1)\). At its zero frequency the difference of the two means is \(o(1)\). This proves the assertions including the mean. These profiles have at most \(O(J_j+2^{j+1}(K_j+K_{j+1}))\) jumps.

## One function at all integer heights

For \(L_j\le t<L_j^2\) put \(P_t=V_j\). For \(L_j^2\le t<L_{j+1}\) put \(P_t=V_{j,\tau}\) with \(\tau=(\log t-2\log L_j)/(2\log L_j)\). Below \(L_1\) take \(P_t=V_1\). Define
\[
 f(n)=P_{\log_2(\operatorname{oddpart}(n))}(\{\log_2 n\}).
\]
Doubling preserves both arguments. For any fixed \(0<a<b\), when \(T\to\infty\) the profiles with \(aT\le t\le bT\) involve at most two successive patterns and one selector: the ratios between consecutive plateau and transition boundaries tend to infinity. Across this range the selector threshold changes by \(O_{a,b}(1/\log T)\); through a boundary, use the endpoint threshold \(0\) or \(1\) on the adjacent plateau. Consequently outside a selector strip of Haar measure \(O_{a,b}(1/\log T)\) all the profiles in this range use the same pattern at a common angle. Every active frequency is bounded by a fixed power of \(T\); every active frequency \(H\) has \(\|H\alpha\|=O_{a,b}(T^{-4})\). These facts follow from the defining ranges, including the preceding transition that can first use \(K_j\).

At \(T=\log_2 N\) the angular law on \([N,2N]\) under Lebesgue length has bounded density. More explicitly for \(n=N2^u,0\le u<1\), its density in \(u\) is \(2^u\log2\). Passing a union of at most \(T^C\) angular intervals to integer counts costs \(O(T^C/N)\) in normalized mass; restricting to odds has the same error with a factor two. On prime counts it costs \(o(1)\) for any fixed \(C\), by the classical prime number theorem with error \(O(xe^{-c\sqrt{\log x}})\) at each interval endpoint and by partial summation of the smooth prime density. The same statements hold for the angle of \(n^2\), by taking the two inverse branches of doubling.

To compare the full log-octave function in item 2 with \(P_T(\{T+u\})\), discard integers with \(v_2(n)>\sqrt T\), of octave mass \(o(1)\). The remaining odd-part log heights are between \(T-\sqrt T-O(1)\) and \(T+1\), so outside the preceding selector strip all use the same profile. Rounding \(N2^u\) to its integer part perturbs the angular argument by \(O(1/N)\); the growing but polynomial-in-\(T\) number of profile jumps gives \(o(1)\) additional mass. Hence the \(L^1\) difference is \(o(1)\), proving item 2 and convergence of its mean. For primes their odd-part log is their own log, and for prime squares the comparison is with \(P_{2T}(\{2(T+u)\})\). In each case the limiting mean under the physical weight \(2^u\log2\) remains \(1/4\): approximate that fixed bounded integrable weight in \(L^1\) by a trigonometric polynomial and use uniform Fourier flatness, also for the doubled profile. Thus both prime marginals have limit \(1/4\), as does ordinary octave density. Dyadic summation of the latter gives ordinary natural density.

At each sufficiently large \(j\), take \(T=\lfloor L_j^{3/2}\rfloor\) and \(N=2^T\). For every odd \(N<n\le2N\), the two logs of the odd parts of \(n,n^2\) belong to the same plateau \([L_j,L_j^2)\). Their arguments within \(E_j\) are exactly \(z=K_j\log_2 n\bmod1\) and \(2z\bmod1\). Equation (1) proves item 4, with no counting error.

## Persistence on actual positive paths

Use the [PR225 simultaneous one-arm physical bounds (2) in the joint-clock note](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md). Outside \(o(1)\) on either sample, for each arm \(x=n,n^2\), its raw clock to the deeper fixed power \(N^{\beta/2}\) is \(O_\beta(T)\), heights through that passage are at most \(N^3\), and all centered grade prefixes there are \(O_\beta(\sqrt{T\log T})\). These statements also follow from the cited one-arm descent bounds through the deeper polylogarithmic passage. We only need the paths through their respective *earlier* \(N^\beta\) passages. Each such state \(y\) is at least \(N^\beta/2\), including the possibly crossing state since one tick loses at most half its value.

Throughout these earlier segments \(v_2(y)=O_\beta(\sqrt{T\log T})\). Indeed an even run after \(y\) of length \(\lfloor\beta T/4\rfloor\) would stay above \(N^{\beta/2}\) and violate the centered prefix bound by taking its two endpoints. Hence any shorter run is fully observed above that deeper power and its length has the stated bound by the same two endpoints. In particular all \(\log_2(\operatorname{oddpart}(y))\) on either segment belong to \([\beta T/3,3T]\) eventually.

For each date \(s\) up to the earlier passage the genuine real edge identity yields
\[
 \log_2 T^s x=\log_2 x+Q_s(x)\alpha-s+O_\beta(T/N^\beta).
\]
The error is the sum of the odd terms \(\log_2(1+1/(3y))\) at the actual preceding states. For every active pattern or selector frequency \(H\), the angular displacement seen at that frequency is therefore \(O_\beta(T^{-3}+H T/N^\beta)=O_\beta(T^{-2})\), simultaneously at all those dates. There are at most two active raw patterns \(E_i\) with \(O(2^i)=T^{o(1)}\) boundary points, and one selector threshold interval of width \(O_\beta(1/\log T)\). Exclude starting angles whose \(K_i\)-images are within \(O_\beta(T^{-2})\) of those boundaries or whose selector images are within the full threshold strip enlarged by that margin. Their Haar mass is \(o(1)\), and their component count is only a fixed power of \(T\). The same is true after pulling back along \(n\mapsto n^2\) on angles. The preceding counting comparison removes \(o(1)\) of actual primes or odd parameters for both arms together. On every remaining real orbit, all threshold and pattern decisions agree with their initial values at **every** specified time. This proves item 3.

The construction leaves the eventual labels at fixed terminal states free to disagree with these preterminal values. A proof of positive support for a specified genuine minimum pair must use additional information if it relies on the four types of estimates in items 1–3.
