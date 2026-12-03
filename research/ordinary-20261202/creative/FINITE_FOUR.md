# Every ordinary cycle with minimum at most 2^65536 has odd spread above 3.9999

Let \(s>1\) and \(M\) be the least and greatest odd states of a positive ordinary Collatz cycle. If \(s\le2^{65536}\), then
\[
                           M>\frac{39999}{10000}s.
\]
This includes every pattern of native valuations. Below \(2^{71}\) the external input is [Bařina's published verification](https://doi.org/10.1007/s11227-025-07337-0). The remaining finite certificate uses integer rank windows, native two-letter restrictions and rigorous continued fractions. The [prior fourfold asymptotic result](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/cycles/phase6/FOURFOLD_ODD_SPREAD.md) supplies the Sidon sign argument, the three-letter block alphabet, and the equal-prefix difference count. Its finite exceptional range was unspecified. Here the shortened code measures the *actual diameter of the narrow initial window* and the proof joins all 185 small octaves individually.

## The folded chart and a coarse all-valuation bound

Suppose \(2^{71}\le s\le2^{65536}\) and \(M\le Rs\) with \(R=39999/10000\). Write \(p\) for the primitive odd period, \(A\) for its total valuation, \(z=\log_2s\), \(\rho=A/p\) and \(\gamma=\log_2 3\). From the product of all \(2^e y=3x+1\),
\[
              \frac1{10s}<\rho-\gamma<\frac1{2s}.
\]
Indeed \(x\le4s\) and \(t/(1+t)\le\ln(1+t)\le t\). Set \(L=Rs/2+1\). Every odd state has a unique representative \(Z=cx\in[L,2L)\) with \(c=1\) or \(2\), since \(L<2s\) and \(M<2L\). Sort them, extend \(Z_{r+p}=2Z_r,\ c_{r+p}=2c_r\). The increasing lifted successor gives \(Z_{r+A}=3Z_r+c_r\), as in the [rank chart](../coordinator/EVERY_CYCLE_ODD_SPREAD.md). In particular the rank rotation is transitive, and its intrinsic fundamental windings are one and two.

At a single coordinate followed through fundamental ranks, the windings on \(n\) dates are differences of consecutive \(\lfloor r/p+t\rho\rfloor\). As \(r\) varies there are at most \(n+1\) winding words, by their at most \(n\) cuts in the initial phase. Pair each winding one before the last date with the following date. There cannot be consecutive ones since \(\rho>3/2\). A winding-one pair of tag bits \(c-1,c'-1\) belongs to \(\{00,01,11\}\): the true valuation \(e=1+\log_2 c'-\log_2 c\) must be positive. The count \(t\) of these disjoint pairs is at least \((2-\rho)(n-1)-1>.414n-1.414\). Remaining dates are binary singletons. A specified winding word with specified tags fixes the original label modulo \(2^{B_n}\), where \(B_n\ge\lfloor n\rho\rfloor\) is its winding sum; this follows by iterating the integer recurrence and using that \(3^n\) is odd. With \(n=\lceil\log_3(8s)\rceil\), this modulus is greater than or equal to \(4s\), larger than the diameter of \([L,2L)\). Therefore
\[
 p\le(n+1)3^t2^{n-2t}\le (n+1)2^{.829n+.59},
 \qquad \log_2p<.624z+3.
\]
In the first expression one may take the smallest pair count over the winding words. For the second use \(n\le (z+3)/1.584+1\), \(n+1\le z\) and \(\log_2z\le z/10\) at \(z\ge71\). Hence \(p/s<2^{-23}\). The elementary continued-fraction lower bound in the [replay](check_finite_four.py) also gives \(p>2^{35}\) from \(0<\rho-\gamma<2^{-72}\).

## A 1/32768 rank window and its physical sum diameter

Take \(Q=32768, J=\lfloor p/Q\rfloor\). The periodic errors \(g_r=\log_2(Z_r/L)-r/p\) have range at most \(p/(2s)\), as their change on each rank rotation has magnitude less than \(1/(2s)\). Since \(g_{p-1}<1/p\), this gives
\[
 Z_J/L<2^{1/Q+1/p+p/(2s)},\qquad Z_J/Z_0\le2^{1/Q+p/(2s)}.
\]
For \(0\le x\le.001\), \(2^x\le 1+.701x\), by the geometric majorant to the exponential series and \(\ln2<.7\). Substitution of \(p/s<2^{-23},\ p>2^{35},\ s\ge2^{71}\), with the rational comparisons in the replay, gives
\[
                 Z_J<2s, \qquad 2(Z_J-Z_0)<3s/Q.
\]
The first \(J+1\) fundamental labels are consequently all odd and have tag one. At any translated window base, all its *unwrapped* tags are again one or two, since wrapped terms are doubles of this initial segment.

All the unordered pair sums of these initial labels are distinct, with repetitions allowed. In the cited sign proof, a difference \(H\) of two different unordered pair sums in any translated window has recurrence \(2^bH'=3H+d\), \(|d|\le2\). A strict sign persists. If \(H\) ever vanishes, it must vanish on the whole primitive circuit. Write its spatial comparison polynomial as \(P(T)=T^i+T^j-T^k-T^l\). The exact dyadic extension gives \(\sum_r 2^{-r/p}H_r=P(2^{1/p})\sum_r2^{-r/p}Z_r\), nonzero by Eisenstein since \(P\ne0\) and \(\deg P<p\). Thus the initial sums differ.

Start the \(J+1\) columns at rank zero. Follow \(n\) consecutive dates, choosing \(n\) to satisfy \(2^{\lfloor n\gamma\rfloor}>3s/Q\). Identical coordinatewise pair sums of the binary tag words would force their initial integer pair sums congruent modulo \(2^{\lfloor n\rho\rfloor}\). The diameter estimate gives equality, and then the Sidon property identifies the pairs. For these simultaneous columns the same native forbidden pair \(10\) applies, since the common winding and the two successive unwrapped tags still give exactly the native valuation. There are precisely \(t=2(n-1)-\lfloor(n-1)\rho\rfloor\) disjoint pairs and \(u=n-2t\) remaining singletons.

Take any \(i\le t,j\le u\) blocks of the two kinds as a prefix. It has at most \(P=3^i2^j\) possible values. Nonzero ordered differences within equal-prefix buckets are distinct across all buckets, because equality would rearrange to equal pair sums. At most \(D=7^{t-i}3^{u-j}\) suffix differences exist. Cauchy–Schwarz on bucket sizes therefore gives \(K^2\le P(K+D)\) for the code size \(K=J+1>p/Q\).

## Joining the finite octaves

On each \(2^m\le s\le2^{m+1}\), \(71\le m\le255\), the replay chooses the shortest \(n\) with \(2^{\lfloor n\gamma\rfloor}>3\cdot 2^{m+1}/Q\). Rational bracketing of \(\gamma\) certifies the exact floor of \((n-1)\rho\). It minimizes the integer root bound for \(K^2\le P(K+D)\) over all \((i,j)\), and compares \(QK\) with the smallest denominator permitted by the clock-error interval above. The period upper bound is below the required denominator on all 185 intervals; the smallest ratio is \(137528045312/86773661696>1.58\), at \(m=74,n=40\).

For \(z\ge256\), choose the smallest \(n\) with \(2^{\lfloor n\gamma\rfloor}>3s/Q\), so \(n\le(z+3)/1.584+1\). Take \(i=\lfloor t/2\rfloor, j=\lfloor u/2\rfloor\). Then \(D\ge P\) and
\[
 K\le 2\sqrt{PD}\le2\cdot21^{1/4}(21^t6^u)^{1/4}
  =2\cdot21^{1/4}\big(6^n(7/12)^t\big)^{1/4}<2^{3+.568n}.
\]
Here \(t>.413n-2\), \(\log_2 6<2.586\), and \(\log_2(12/7)>.777\). We obtain \(p<2^{21}s^{.36}\). This implies \(p^2<s\) and \((32768+2)p^2<2s\) throughout this upper range. Legendre's criterion puts \(A/p\) among the convergents of \(\gamma\). Its reduced denominator is at most \(p<2^{32768}\). The [rigorous finite quotient certificate](../coordinator/BOUNDED_MINIMUM_INTERVAL.md) bounds its next partial quotient by \(32768\), so the approximation error is greater than \(1/((32768+2)p^2)>1/(2s)\), the desired contradiction. The replay verifies 19,238 partial quotients with largest value 24,477. It does not use the exponent-three preprint.
