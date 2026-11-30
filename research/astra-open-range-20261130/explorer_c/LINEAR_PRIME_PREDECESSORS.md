# Ordinary prime predecessors and prime-factor mismatches without RH

**Source-qualified written theorem.** Let \(T(2n)=n,\ T(2n+1)=3n+2\). Suppose a fixed \(f:\mathbb N_{>0}\to\{0,1\}\) obeys \(f(n)=f(Tn)\) above a fixed barrier and has lower octave density \(d>0\). There are absolute \(\gamma,c_*>0\) such that
\[
 \liminf_{N\to\infty}\ \inf_{\substack{1\le a\le N^\gamma\\a\ {\rm odd}}}
 \frac{\#\{N<p\le2N:\ p\ {\rm prime},\ f(ap)=1\}}{N/\log N}
 \ \ge c_*d.                                                        \tag{1}
\]
All mark dependence is through \(d\) and the convergence onset. For each fixed reduced class \(b\bmod l\), requiring \(p\equiv b\bmod l\) gives the same conclusion with a strictly positive constant \(c_l\) in place of \(c_*\), uniform over the reduced \(b\). No ordinary or Dirichlet Riemann hypothesis enters.

Each fixed positive \(y\) prime to three therefore has a positive lower prime-octave fraction of genuine shortcut predecessors. A positive proportion of prime parameters works even when their products with a prescribed moving odd multiplier must visit \(y\). If any trajectory misses 1, a positive lower fraction of all squarefree semiprimes \(pq\) in every large octave, \(p<q\), have \(p\) missing 1 and \(pq\) reaching 1. A zero lower limiting fraction of these semiprime mismatches is consequently equivalent to universal convergence.

**Prior scope.** Freelan's [Paper 209, §7](https://rstation.ai/problems/collatz/papers/209) asks for a prime predecessor of every fixed odd unit. [Paper 233, §§1–4](https://rstation.ai/problems/collatz/papers/233) obtains prime predecessor supply under an RH input, credits the earlier Dirichlet-GRH prime result, and obtains the semiprime mismatch reduction under ordinary RH. The prime-square paper in this pass supplies a different sparse population and the physical conditional-grid method underlying the localization used below. [Prime-square fixed targets](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

## Prime sampling inside a physical near-pure interval

Fix \(l\) and put \(X=aN,\ H=\lfloor X^{9/10}\rfloor,\ L=\log N\). Partition \([X,2X)\) into disjoint integer cells of length \(H\), dropping a final partial cell. We can use integer \(N\) initially. In the moving multiplier assertion a real \(N\) is also permitted, by replacing it with \(\lceil N\rceil\): every allowed multiplier remains allowed, and the two parameter octaves differ at only \(O(1)\) integers.

For each fixed \(0<\delta<1/2\), the cells \(I\) on which
\[
 h_I=H^{-1}\sum_{x\in I}(1-f(x))\le\delta
\]
have combined length at least \(p_\delta dX\) for all sufficiently large \(X\), for some \(p_\delta>0\) independent of \(f,d,a\). Indeed the [power-length window construction](POWER_LENGTH_INTERVALS_AND_COMPONENTS.md) produces centers at which every window of length at most \(H\) has this high mark density. Its proof uses a rectangle of fixed width \(A_\delta\), a fixed good fraction in each selected fibre, and removes at most a fixed fraction of the centers by the maximal inequality. The [mark-linear all-arm supply](../explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) gives at least \(p(A_\delta)d\) for the selecting population. Drop the final partial cell at cost \(o(X)\). This works uniformly once \(X\) exceeds its mark-dependent onset.

The local progression law in that same note, including [PR215's mixed-conductor estimate (3)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md), gives for some \(c_{12}>0\), every odd \(j\le H^{c_{12}}\) and all \(r\bmod j\),
\[
  \sum_{\substack{x\in I\\ x\equiv r\ (j)}}(1-f(x))
    =\frac{H}{j}\{h_I+O((\log H)^{-12})\}+O(1).                     \tag{2}
\]
The early native states exceed the fixed barrier since \(I\subset[X,2X)\) and \(t=\lfloor(\log_2 H)/4\rfloor\). The absolute constants are independent of the mark and cell.

Choose fixed \(0<\eta,\gamma<1/100\) with \(\gamma+2\eta<0.8c_{12}\) and put \(D=\lfloor N^\eta\rfloor\). On \(p\in I/a\) use the Selberg upper sieve for primes, with squarefree odd divisor weights supported on \(d'\le D\). In [the prime-square sieve, §2](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md), remove two from the sieving product and put
\[
 G_D=\sum_{\substack{m\le D\\2\nmid m}}\mu^2(m)/\varphi(m)\gg\log D .
\]
The weights satisfy \(\lambda_1=1,\ |\lambda_{d'}|\le d'/\varphi(d')\ll L\) and \(\sum_{d',e\le D}\lambda_{d'}\lambda_e/[d',e]=1/G_D\). Their upper majorant on primes in this octave is \((\sum_{d'\mid p}\lambda_{d'})^2\), since the primes exceed \(D\). These dimension-one Selberg identities apply to the product of odd primes. The odd restriction in \(G_D\) retains a constant fraction of the full sum, since each even squarefree term equals the odd term at half its index.

At the physical value \(x=ap\), simultaneous divisibility of the integer parameter by \(d',e\) selects \(x\equiv0\bmod a[d',e]\), even when the multiplier shares factors with \([d',e]\). Its modulus is odd and at most \(aD^2\le H^{c_{12}}\). Expand the nonnegative majorant, applying (2) with its two-sided error before summing the signed weights. Hence
\[
 \#\{p\in I/a:\ p\ {\rm prime},\ f(ap)=0\}
 \le \frac{H}{a}\left(\frac{h_I}{G_D}+O(L^{-7})\right)+O(D^2L^2).
                                                                         \tag{3}
\]
Indeed \(\sum_{d',e\le D}1/[d',e]\ll L^3\) by expanding the gcd in \(\gcd(d',e)/(d'e)\), and the two weights cost \(O(L^2)\). The rounding error is \(o(H/(aL))\), uniformly for the indicated \(a\). Explorer A suggested this direct local Selberg argument following independent derivations of the linear prime-fibre consequence. It uses the already checked local progression theorem in place of another prime grade induction.

The real parameter interval has length \(H/a=N^{9/10}a^{-1/10}+O(1/a)\ge N^{0.89}\) for large \(N\), and lies in \([N,2N]\). For fixed \(l\) it contains \((1+o(1))H/(a\varphi(l)L)\) primes in each reduced class, uniformly in the interval and multiplier. A primary source is [Perelli, Pintz and Salerno, *Bombieri's theorem in short intervals*, (2) and the theorem on p. 530](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf). Tile this interval by lengths \((2N)^{4/5}\), dropping one boundary segment of relative size \(O(N^{-0.09})\) for a lower bound. Their theorem at \(\theta=4/5,\ 0<\nu<3/10\) includes the fixed modulus, every location in this octave, and every reduced class. Prime powers cost \(O(\sqrt N\log^2 N)\) in each tile, which is negligible here. The remaining weights per prime are \(L+O(1)\). For an upper bound on the final partial segment use their maximal estimate on that segment or include it in one additional tile. For unrestricted primes the short-interval PNT used for squares also suffices.

Choose \(\delta\) sufficiently small in terms of the absolute Selberg bound, \(\eta\) and \(\varphi(l)\) that (3) is at most \(H/(3a\varphi(l)L)\) on a good cell. This bounds even the bad primes summed across all reduced classes. Each of at least \(p_\delta dX/H\) disjoint good cells consequently supplies at least \(H/(2a\varphi(l)L)\) marked primes in the prescribed class on its parameter interval. This proves (1); \(l=1\) gives the absolute mark-independent constant.

## Fixed targets and semiprimes

The indicator of a fixed target visit satisfies the mark condition above the target. For \(3\nmid y\), [Mazur's positive predecessor lower density](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/) applied at \(2y\) for the ordinary unaccelerated map gives positive lower octave density for the shortcut target \(y\), by the forced halving and doubling argument in [the prime-square note, §5](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md). This invokes outside-reported formalized predecessor positivity without a local rebuild. If \(3\mid y\), only iterated doubles can be predecessors and at most finitely many are prime.

More generally let \(f,g\) be two fixed marks as above with lower octave densities \(d_f,d_g>0\). A positive lower fraction, at least an absolute constant times \(d_fd_g\), of the squarefree semiprimes \(X<pq\le2X,\ p<q\) satisfy \(f(p)=g(pq)=1\). Fix \(0<\sigma<\min(1/3,\gamma/(1+\gamma))\). For each marked prime \(p\le X^\sigma\) use \(N_p=X/p\). Then \(p\le N_p^\gamma\), one has \(p<q\) throughout that full parameter octave, and (1) gives at least \(c_*d_g X/(2p\log X)\) suitable \(q\), uniformly as \(X\to\infty\). Applying (1) with \(a=1\) and summing disjoint dyadic prime octaves gives
\[
 \sum_{p\le X^\sigma,\ f(p)=1}p^{-1}\gg c_*d_f\log\log X .
\]
The fixed mark-dependent initial cutoff costs a constant. Distinct pairs represent distinct semiprimes. The total number of squarefree semiprimes in this octave is \(O(X\log\log X/\log X)\), by the elementary prime upper bound for \(q\) at each \(p\le\sqrt{2X}\) and the prime reciprocal sum. The resulting normalized lower constant is independent of the two fixed marks.

If any orbit misses 1, its eventual component contains an odd ternary unit, so the full bad mark has positive lower octave density. The basin of 1 also has positive lower density. Apply the preceding result with \(f\) the bad mark and \(g\) the good mark. Universal convergence gives no such mismatches. An exact product-density limit and the existence of any bad orbit remain open here.
