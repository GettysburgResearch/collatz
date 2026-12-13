# An elementary separation of powers of two and three

**PROPOSED auxiliary lemma.** For integers \(1\le d\le B\le2d\),
\[
               |2^B3^{-d}-1|>2^{-378}d^{-52}.
\]
This weak explicit exponent suffices for the [spread gap](../cycle/GAP.md).
We include the proof to keep that argument elementary.

Write \(L(m)=\operatorname{lcm}(1,\dots,m)\). We have \(L(m)\le4^m\)
by induction. Indeed \(L(m)\) divides
\(L(\lceil m/2\rceil)\binom m{\lfloor m/2\rfloor}\), since any
prime power in \((\lceil m/2\rceil,m]\) contributes in the factorial
valuation formula. For odd \(m\) the binomial is at most \(2^{m-1}\)
by the two equal middle terms. If \(6\mid m\), we also have
\[
 L(m)\ \mid\ L(m/6)\frac{m!}{(m/2)!(m/3)!(m/6)!}.
\]
In fact \(\lfloor u\rfloor-\lfloor u/2\rfloor-\lfloor u/3\rfloor
-\lfloor u/6\rfloor\) is nonnegative, and at least one for
\(1\le u<6\). Apply this with \(u=m/p^j\) for each prime power.
Bounding the multinomial by the expansion of
\((1/2+1/3+1/6)^m\) now gives, for \(3\mid n\),
\[
 L(10n)\le4^{5n/3} 2^{5n}3^{10n/3}6^{5n/3}
              =(2^{10}3^5)^n<2^{18n}.
\]

Put
\[
 F(x)=\frac{(x-2)^6(x-3)^7(x-4)^4}{x^7}.
\]
On \([2,4]\) we have \(|F|<2^{-19}\). On both intervals
\([a,b]=[2365,2366]/1000,\ [3670,3671]/1000\) we have
\(|F|>2^{-20}\). To check these inequalities, the numerator
of \(F'/F\) over \(x(x-2)(x-3)(x-4)\) is
\(10x^3-41x^2-30x+168\). It changes sign on each displayed
interval and has a negative root. On each interval, direct
substitution gives
\[
 \frac{(b-2)^6\max(|a-3|,|b-3|)^7(4-a)^4}{a^7}<2^{-19},
 \qquad
 \frac{(a-2)^6\min(|a-3|,|b-3|)^7(4-b)^4}{b^7}>2^{-20}.
\]

Take the least odd multiple \(n\) of three with \(n\ge\log_2(2d)\),
so \(n<\log_2 d+7\). Let \(I,J\) be the integrals of
\(F(x)^n\,dx/x\) over \([2,3]\) and \([3,4]\), respectively.
Writing \(q\) for the constant Laurent coefficient of \(F^n\),
\[
 I=q\ln(3/2)+u/L(10n),\qquad J=q\ln(4/3)+v/L(10n)
\]
for integers \(u,v\). Indeed the exponents range from \(-7n\)
to \(10n\). The coefficient at \(-j<0\) is divisible by \(12^j\).
The numerator's constant term has valuations \(14n,7n\) at
two and three. Each of the \(7n-j\) choices of \(x\) in a term
of degree \(7n-j\) costs at most two and one, respectively.
Thus evaluation at all three endpoints clears the negative
powers. Also \(|q|\le(4^6 5^7 6^4/2^7)^n<2^{32n}\) by taking
absolute coefficients at \(x=2\).

Since \(I<0<J\), the two terms of \(E=(B-2d)I+(B-d)J\)
are nonnegative and at least one has coefficient of magnitude
at least one. The integral bounds give
\[
 2^{-20n-12}<E\le d\,2^{-19n}\ln2<1/(2L(10n)).
\]
But \(E-q(B\ln2-d\ln3)\) is an integer multiple of \(1/L(10n)\).
Its distance from \(E\) is therefore at least \(E\). Hence
\[
 |B\ln2-d\ln3|>2^{-52n-12}>2^{-376}d^{-52}.
\]
The stated bound follows from
\(|e^t-1|\ge\min(|t|,1)/2\).
