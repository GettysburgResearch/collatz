# Exact last signed departure available at a given first odd ordinary landing

Let \(x,y\) be odd negative rational starts with actual finite zero-reaching trajectories. Let \(D,E\) be their respective last odd departure dates. Their positive product has denominator \(3^{k+l}\) if the factors have \(k,l\) odd departures. Suppose its first odd ordinary value is \(n\) at raw date \(s\). For every odd \(n>1\), define
\[
 h=\lfloor\log_2 n\rfloor,\qquad
 M(n)=\begin{cases}h,&n\not\equiv2^h\pmod3,\\ h-1,&n\equiv2^h\pmod3.\end{cases}
\]
Then
\[
                        D+E-s\ \le\ M(n).                         \tag{1}
\]
For every odd \(n>1\), equality is attained by an actual pair. The first factor can always be taken to be \(-1/3\), with \(D=0\). Thus even allowing both signed factors to vary cannot provide one extra native bit of observation past the stated deadline. At first odd ordinary landing, at least one of the two negative sources has exhausted its odd departures by date \((s+M(n))/2\).

## The two constraints

If the signed departure dates are \(d_1<\cdots<d_k=D\) and \(e_1<\cdots<e_l=E\), write
\[
 A=-3^k x=\sum_{i=1}^k3^{k-i}2^{d_i},\qquad
 B=-3^l y=\sum_{j=1}^l3^{l-j}2^{e_j}.
\]
Both are positive integers, prime to three. The positive start is \(AB/3^{k+l}\). Precisely \(K=k+l\) odd departures occur before date \(s\). With their actual dates \(c_1<\cdots<c_K<s\), iterating the affine shortcut gives
\[
                 2^s n=AB+\sum_{j=1}^K3^{K-j}2^{c_j}.              \tag{2}
\]
The summand of \(AB\) indexed by \((k,l)\) is \(2^{D+E}\). The final sum is positive. Hence \(2^{D+E-s}<n\), putting \(D+E-s\le h\) when \(n>1\) is odd. Reduction of (2) modulo three gives
\[
              n\equiv2^{D+E-s}+2^{c_K-s}\pmod3.
\]
Negative exponents of two are units modulo three. In particular \(n-2^{D+E-s}\) must be a ternary unit. If \(n\equiv2^h\pmod3\), this forbids the top choice \(D+E-s=h\). This proves the upper bound.

The [fixed multiplier construction](EVERY_ODD_INTEGER_IS_A_SIGNED_ZERO_PRODUCT_LANDING.md) chooses \(m=h\) precisely when the top choice is allowed, and otherwise takes \(m=h-1\). Its last signed date relative to the first odd ordinary landing is exactly \(m\), including \(n=3\), where \(m=h=1\). This proves attainability.

The same upper bound applies when any even number of odd negative zero-reaching factors is multiplied: replace \(AB\) in (2) by the product of all positive cleared numerators. Its last-date term has exponent the sum of all the last dates, and it is the sole term surviving reduction modulo three. No attainment claim for a prescribed number greater than two is required for (1).

Equation (2) constrains the joint signed and positive clocks finitely. It supplies one input for rejecting proposed post-landing arguments that require an arbitrarily long still-active signed factor above a fixed ordinary source. It does not constrain an ordinary trajectory after the negative sources have reached zero.
