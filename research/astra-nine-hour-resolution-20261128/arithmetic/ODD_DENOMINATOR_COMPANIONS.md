# A finite deadline for every odd-denominator complementary companion

Let the shortcut map act on signed rationals with odd denominator by their binary parity. Write \(x_i=T^i n\) for a positive ordinary source and put \(u_i=bT^i(a/b)\) for an integer \(a\) and a positive odd integer \(b\). Suppose the two itineraries have opposite bits at all departures \(0\le i<t\). Then either the original positive trajectory repeats a state by date \(t\), or
\[
       t\le 60\bigl(1+b+\log_2((n+1)(1+|a|))\bigr).                 \tag{1}
\]
The fraction may have either sign and need not be reduced. The constants are absolute. Thus an escaping ordinary source has no approximants to its classical binary autoconjugate matching \(t\) bits with both \(b=o(t)\) and \(\log(1+|a|)=o(t)\). This allows denominators containing arbitrary primes. The fixed-denominator rationality implication belongs to [Monks and Yazinski](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf). The [power-of-three deadline and the sharper strict-record bounds](COMPLEMENTARY_RATIONAL_HEIGHT.md) use exact denominator clearance. The present finite obstruction uses a distinct signed numerator segment followed by a periodic-shadow test. The concurrent [PR222 critical-gain note](https://github.com/GettysburgResearch/collatz/blob/3d327cef2f84ea9096a6cab89ba223956fab8a9b/research/astra-global-pursuit-20261128/dynamics/RATIONAL_CRITICAL_GAIN_GAPS.md) also uses the signed map with affine constant \(b\), there for fixed-denominator inverse gain paths.

## Distinct numerators and positive periodic shadows

Assume \(x_0,\ldots,x_t\) are distinct. For the fixed denominator \(b\), the integer map on numerators sends an even \(u\) to \(u/2\), and an odd \(u\) to \((3u+b)/2\). If the first repeat is \(u_{j+p}=u_j\) by date \(t\), set \(L=j+p\). The original parity suffix through \(t\) now agrees with repetitions of a word \(w\) of length \(p\). Its periodic binary realizer is the rational \(z=A_w/(2^p-3^q)\), where \(q\) counts odd letters and \((3^qx+A_w)/2^p\) is its affine map. Indeed \(z\) has odd denominator and the complete affine iterate returns \(z\). A proposed intermediate step that first creates an even reduced denominator would strictly increase its binary denominator exponent on every later proposed step, which precludes return to \(z\). Thus each departure has the prescribed parity. The positive integer \(x_j\) cannot equal \(z\), as that would give \(x_{j+p}=x_j\).

The parity-cylinder bijection gives \(2^{t-j}\mid (2^p-3^q)x_j-A_w\). The all-odd word maximizes the nonnegative offset, giving \(0\le A_w\le3^p-2^p\), and \(|2^p-3^q|\le3^p\). Since the divisible integer is nonzero and \(x_j+1\le(3/2)^j(n+1)\),
\[
         t\le \log_2(n+1)+(j+p)\log_2 3.                         \tag{2}
\]
If no repeat occurs, take \(L=t\), for which (2) holds with \(j+p\) replaced by \(L\). In either case \(u_0,\ldots,u_{L-1}\) are distinct. A zero is fixed, so when \(a\ne0\) we may choose \(0\le d\le t\), \(d\ge L-2\), with \(u_0,\ldots,u_d\) nonzero and distinct. For \(a=0\), a complementary positive trajectory is all odd through \(t\), whence \(2^t\mid n+1\) and (1) holds directly.

## A product bound with a linear cost in the denominator

If \(x_i\) is odd and at least three, the ratio of successive values of \(x_i|u_i|\) is at most \(5/6\). A departure from one costs an extra factor at most \(6/5\) and can occur only once in the distinct positive segment. If \(x_i\) is even, the ratio is at most \((3+b/|u_i|)/4\), hence at most \(5/6\) for \(|u_i|\ge3b\). For the remaining dates it is at most \((5/6)(1+b/|u_i|)\). Each nonzero magnitude occurs at most twice on our signed simple segment. Therefore
\[
  1\le x_d|u_d|\le \frac65 n|a|(5/6)^d
      \left(\prod_{m=1}^{3b}(1+b/m)\right)^2
   =\frac65 n|a|(5/6)^d\binom{4b}{b}^2
   \le\frac65 n|a|(5/6)^d 2^{8b}.                                 \tag{3}
\]
Combine (2) and (3), using \(L\le d+2,\ \log_2(6/5)>1/4\) and \(\log_2 3<8/5\), to obtain (1). This proof uses no outside orbit-packing estimate.

## Separating off the power of three

For a reduced denominator \(3^kD\), \(3\nmid D\), there is the joint bound
\[
  t\ll 1+D+\log((n+1)(1+|a|))+k\log(1+D)+k^2                      \tag{4}
\]
under the same distinctness hypothesis. Until the exponent of three clears, an even companion numerator halves. An odd numerator at remaining exponent \(j\) becomes \((u+D3^{j-1})/2\) at exponent \(j-1\). The numerator identity at \(D=1\) also appears in the earlier [rational entrance-clock calculation](../../astra-full-proof-20261128/parity/RATIONAL_ENTRANCE_CLOCK.md). Define \(G=\prod_{j=1}^k(1+D3^{j-1})\). Through \(s\) steps of this phase, including its last one, the numerator is bounded in magnitude by \(2^{-s}|a|G\). Before clearance it is nonzero by reducedness, so either \(t\le\log_2(|a|G)\), or clearance occurs at \(\tau\le1+\log_2(|a|G)\). On the suffix apply (1) with denominator \(D\), numerator \(u_\tau\), and source \(x_\tau\). The bounds \(x_\tau+1\le(3/2)^\tau(n+1)\), \(1+|u_\tau|\le1+|a|G\), and \(\log G\le k\log(1+D)+\tfrac12 k(k-1)\log3\) give (4). Initial integers are covered by \(k=0\), and zero by the separate all-odd argument.

The deadline gives no approximant with the required small numerator and denominator for an arbitrary fixed ordinary source. A canonical integral residue can have numerator of size \(2^t\), and an unrestricted rational reconstruction can have denominator exponentially large in \(t\).

The [finite checker](check_odd_denominator_companions.py) verifies the signed product and the nonzero shadow divisibility on 11,070 simple positive prefixes, including 5,662 with a repeated companion numerator.
