# The cost of completing any signed prefix is controlled by two observed quantities

Fix an odd positive target \(n\). For a length-\(t\) prefix on the signed input \(w\), let \(H_t(n)\) be the least number of extra raw ticks after which an actual finite signed zero-reaching lift and its positive product \(-w/3\) have both met their requirements: the signed arm has reached zero, and the product's first odd ordinary landing is \(n\) at or after \(t\). The endpoints of those two events may have different dates.

Use the [two prefix intercepts](ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md), the signed and positive odd counts \(k,g\), and
\[
 \delta=g-k-1,\qquad r=|\delta|,\qquad
 P=B_v+3^\delta B_w,\qquad Z=P/3^{\max(\delta,0)}.
\]
For every prefix containing an odd departure there are absolute constants in
\[
 \begin{split}
 H_t(n)&\ge\max\{r,\log_2(P/n)\},\\
 H_t(n)&\ll 1+r+\log(1+Z)+(1+\log n)^2.                            \tag{1}
 \end{split}
\]
In particular with \(n\) fixed, \(1+H_t(n)\asymp_n 1+r+\log(1+Z)\), **uniformly on every binary prefix**. The worst extension costs \(O(t+(1+\log n)^2+1)\) ticks. On Haar prefixes one recovers \(O_{\Pr}(\sqrt t+(1+\log n)^2)\) without a ternary mixing or worst-case landing input. The [separate two-times-grade law](SUBLINEAR_SIGNED_COMPLETIONS_ON_MOST_BINARY_PREFIXES.md) evaluates a particular clearing policy more precisely.

## Equalizing the two grades in at most \(5r/2+1/2\) ticks

At the frontier denote the true signed and positive states by \(W,V\). Orient their exact relation as
\[
                       A+3^r B=M.
\]
If \(\delta>0\) take \(A=V,B=W,M=P\). If \(\delta<0\) take \(A=W,B=V,M=3^rP\). Thus \(M\) is a positive integer and \(M/3^r=Z\). At equality \(r=0\), the relation is \(V+W=M\). Either arm's next parity is freely selectable since after a complete joint prefix its unread binary slope is an odd unit. The other parity is then fixed by \(M\). This remains true after every chosen next bit; equivalently, nested choices cut out one residue of the initial parameter modulo the appropriate power of two.

Suppose \(r>0\). If \(M\) is odd, choose \(B\) odd, \(A\) even. The new relation has level \(r-1\) and numerator
\[
                        M'=(M+3^{r-1})/2 .
\]
If \(M\) is even, the two parities agree. Common even sends \(M\) to \(M/2\), while common odd sends it to \((3M+3^r+1)/2\); both preserve the level. Write \(b_r=v_2(3^r+1)\), equal to one for even \(r\) and two for odd \(r\) by reduction modulo eight. If \(v_2(M)\le b_r\), take common even until \(M\) is odd. Otherwise one common odd step makes its valuation exactly \(b_r-1\); finish by common evens. At most \(b_r\) equal-parity steps suffice, independently of the numerator. Now decrease the level by one. Summing \(1+b_j\) for \(1\le j\le r\) gives \(2r+\lceil r/2\rceil\).

Throughout, the normalized positive size \(M/3^r\) is updated to a value at most \(3(M/3^r)/2+1\), including when the level drops. Hence the final \(M_*\) at zero level obeys
\[
                     \log(1+M_*)\ll 1+r+\log(1+Z).
\]
Set the signed state at this date equal to zero. Taking the inverse signed maps through the chosen word gives a true zero-reaching negative rational, and the positive state at the same date is exactly \(M_*\). The zero-level grade equality means that the number of positive departures through this frontier equals the total signed grade plus one, the denominator exponent of the positive source. Its first odd ordinary state therefore occurs at or after this date; strip the power of two in \(M_*\) to find it. All signed odd dates are already past. The [carry reset and prescribed target construction](ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md) use another \(O(1+\log(1+M_*)+(1+\log n)^2)\) ticks and leave at most \(\log_2 n+1\) final ticks on the signed arm. This proves the upper bound. For an all-even input word append one odd date before starting, at a cost of one tick with bounded new intercepts and grades. The worst bound follows also from \(r\le t+1\) and the all-odd affine upper bound \(B_i\le(3/2)^t\).

The observed count difference forces further odd departures on at least one arm. More explicitly the total signed grade \(K\) must satisfy \(K\ge k\) and \(K+1\ge g\), while exactly \(K+1\) positive departures occur before the prescribed landing. Moreover every zero-reaching signed tail at date \(t\) is nonpositive, so \(V=P-3^\delta W\ge P\) there. Each positive shortcut step can decrease the value by at most a factor of two. This proves the full lower bound in (1).

## The exact restriction at ordinary sources

Fix a positive ordinary \(x\) and take the paired true words from \(-3x,x\). Write \(X_t=T^t x\) and \(Y_t=|T^t(-3x)|\). For any fixed target, at all sufficiently late dates one has
\[
                1+H_t(n)\asymp_{x,n}
           1+|Q_t(x)-Q_t(-3x)-1|+\log(1+X_t).                         \tag{2}
\]
Indeed the signed truncation \(w_0\) at date \(t\) has positive product \(v_0=-w_0/3\). Its first signed odd date gives a fixed lower bound \(v_0\ge c_x>0\) and the true negative terminal value gives \(v_0<x\). Both \(v_0\) and \(x\) have the same positive affine branch through \(t\), with nonnegative intercept, hence \(\min(1,c_x/x)X_t\le P\le X_t\). Also \(\log(1+P)\le r\log3+\log(1+Z)\). These bounds and (1) prove (2).

In particular, along any unbounded sequence of dates, the following assertions are equivalent:

1. \(H_t(n)=o(t)\).
2. Both actual signed and positive trajectories escape in absolute value, and along those dates \(\log X_t=o(t)\) and \(\log Y_t=o(t)\).

For the forward direction (2) gives \(g-k=o(t)\) and \(\log X_t=o(t)\). The two sign inequalities
\[
 X_t\ge x\,3^g/2^t,\qquad 1\le Y_t\le 3x\,3^k/2^t
\]
force both grade fractions to tend to \(\log_3 2\), and give \(\log Y_t=o(t)\). A bounded signed or positive integer trajectory is eventually periodic and has rational limiting grade fraction, whereas \(\log_3 2\) is irrational. Thus both integer orbits must escape. Conversely, on a simple escaping integer trajectory the signed logarithmic correction per odd step is \(\log(1\pm1/(3|T^i z|))\to0\), so its sum through \(t\) is \(o(t)\). Taking logs of the exact product on each trajectory yields \(g/t,k/t\to\log_3 2\) on the stipulated subsequence. Now (2) gives the desired short completion. In particular if **either** actual sign orbit is bounded, \(\liminf H_t(n)/t>0\), in contrast with the uniform-prefix probability law. Neither the existence nor the impossibility of the simultaneous ordinary escapes in item 2 follows here.

## Priority and the sign

For same-sign affine pairs the previous deterministic fusion and scalar return proofs already steer positive levels, control the same-parity waiting distribution using \(v_2(3^j-1)\), and contract a final additive offset. Their results concern coincidence of two positive-slope arms. The opposite-slope relation used here keeps a **positive sum**, uses \(v_2(3^j+1)\), and at level zero can set the signed tail to zero while the other becomes an ordinary positive integer. This proves the prescribed first integral landing comparison above. [PR215 deterministic steering](https://github.com/GettysburgResearch/collatz/blob/dd69808eac0577f387d46cd6bc66af197bb6875e/research/astra-nine-hour-20261128/machinery/phase7/DETERMINISTIC_COUNTED_FUSION.md) · [prior scalar return argument](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/SCALAR_RETURN_PROOF.md)
