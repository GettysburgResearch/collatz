# Mean square mixing on long arithmetic progressions of large smooth spacing

**PROPOSED. Written theorem using named outside inputs.** Let \(V\) be a large integer, \(L=\log V\), and fix a finite set of primes \(S\supset\{2,3\}\) and constants \(C,\delta,\epsilon>0\) with \(\epsilon<1\). Let \(q\le V^C\) be odd, with the factor of \(q\) supported outside \(S\) at most \(V^{1-\epsilon}\). Put \(\nu=\log2-\frac12\log3\). For the positive shortcut map \(T\) let \(Q_j\) count odd departures through \(j\) steps.

Use either of these marks, of absolute value at most one.

* \(f(n)=F(Q_J(n),T^J n)\) with **any** test of the actual full pair and any integer \(J\ge (\log q)/\nu+\delta L\).
* \(f(Tn)=f(n)\) on all \(n>M\), with fixed \(M\).

For any \(\eta>0\), uniformly over these choices,
\[
 \boxed{\quad
 \frac1q\sum_{r=0}^{q-1}\left|
 \frac1V\sum_{V\le v<2V}f(qv+r)-
 \frac1{qV}\sum_{qV\le n<2qV}f(n)
 \right|^2\ll_{C,\delta,\epsilon,S,\eta,M} L^{-1/2+\eta}.\quad}         \tag{1}
\]
The test can move with the parameters, but is **one common test across the rows**. For the first choice one can therefore also bound the covariance with any bounded function of the initial residue by \(O(L^{-1/4+\eta})\). For the second choice the whole proof allows finitely many defective edges.

### Inputs and comparison

[PR225, small-power progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) is stronger in its range, controlling every row in TV. Its small exponent depends on the required inverse-log accuracy. [PR225, large smooth progression restarts](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) gives positive lower supply of each positive-density component mark in **every** row in the large range and uses the two-dimensional Subspace Theorem estimate also needed below. Our conclusion gives asymptotic equality with the parent octave on average in this large range.

The other Collatz input is the scalar counted-merger tail for translates as used in [PR219, equation (3)](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md), with its [PR146 source](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md). We use the signed trit renewal method of [PR215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md) and PR219. The new estimate conditions an additive character on the **terminal low ternary class and grade together**. The resulting multipliers act on a whole set of frequencies by the large sieve. This makes it possible to remove a fixed power of the cofactor from the spacing at each iteration.

## 1. An additive character in the exact binary fibres

Write \(e(u)=\exp(2\pi i u)\). For a large integer \(t\) and \(0\le p<2^t\), put
\[
 g_p=Q_t(p),\qquad T^t p=b_p+3^{g_p}j_p,\qquad 0\le b_p<3^{g_p},
 \qquad u_p=p-2^t j_p.
\]
Use \(T0=0\). The intercept of a length-\(t\), grade-\(g\) shortcut cylinder is bounded by \(3^g\), for instance by composing the affine maps and bounding the contribution at each odd step before subsequent halvings. Thus \(0\le j_p\le1\). On this cylinder,
\[
         x=2^t w+u_p,\qquad T^t x=3^{g_p}w+b_p.                        \tag{2}
\]
Let \(P_{g,b}\) be the set of \(p\) with that pair, and define
\[
 \pi_{g,b}=2^{-t}|P_{g,b}|,\qquad
 M_{g,b}(\theta)=|P_{g,b}|^{-1}\sum_{p\in P_{g,b}}e(\theta u_p)
\]
on nonempty fibres only. There is an absolute constant \(c_*>0\) such that for \(e^{-c_* t}\le|\theta|\le 1/2\),
\[
               \sum_{g,b}\pi_{g,b}|M_{g,b}(\theta)|
                 \ll_\eta t^{-1/2+\eta}.                            \tag{3}
\]

Take \(Y=2^{2t}\). By (2), up to \(O(2^{-t})\) boundary mass, the left side is
\[
 \sup_{|G|\le1}\left|
   Y^{-1}\sum_{Y\le x<2Y}e(\theta x)G(Q_t(x),T^t x)\right|.              \tag{4}
\]
Indeed for each \(p\) replace the range of \(w\) by \([Y/2^t,2Y/2^t)\), changing at most two terms. Distinct triples \((g,b,w)\) give distinct full pairs. Within each triple the factor \(e(2^t\theta w)\) is common and drops out after taking absolute values.

To control (4), let \(S_r(I,\phi,G)\) be the analogous sum on a real interval \(I\), divided by its length. Take \(0<\gamma<\min(1/2,2\eta)\). While \(|\phi|<e^{-t^\gamma}\), run up to \(\lfloor t/2\rfloor\) signed renewal steps
\[
 S_r(I,\phi,G)
 =\tfrac12 S_{r-1}(I/2,2\phi,G_0)
 +\tfrac12 e(-\phi/3) S_{r-1}(3I/2,2\phi/3,G_1)
 +O_{A,\gamma}(t^{-A}),                                                \tag{5}
\]
where \(G_b(k,y)=G(k+b,y)\). The even split is exact. The odd split has image \((3I+1)/2\) in class \(2\bmod3\). Drop the endpoint translation for a bounded rounding error and remove the class at the stated cost. To justify the latter, partition that image into blocks of \(\lfloor\exp(t^\gamma/2)\rfloor\) consecutive positive integers, with a negligible last piece, and freeze the phase on each. Its variation is \(O(\exp(-t^\gamma/2))\). The small-power progression law with modulus three and sufficiently large accuracy exponent applies to the remaining full pair, since \(r-1\ge t/2-1\). All working lengths exceed \(2^t\).

Stop when \(|\phi|\ge e^{-t^\gamma}\). On a fair branch the logarithmic frequency increases by \(\log2\) or \(\log(2/3)\) with mean \(\nu\), so for \(c_*=\nu/4\) the probability of failing to stop by the time cap is exponentially small by Hoeffding. The complex factors in (5) have unit modulus. On successful branches \(e^{-t^\gamma}\le|\phi|\le1/2\), including those stopped at time zero. Choose an integer \(1\le h\ll1/|\phi|\) with \(|1-e(h\phi)|\ge1\). Compare the sum with its shift by \(h\). The counted-merger tail at \(\lfloor t/3\rfloor\) has failure probability
\[
                    O\big(\sqrt{(1+\log(2+h))/t}\big)
\]
on the binary period. It applies on each current interval with an additional \(O(2^{\lfloor t/3\rfloor}/|I|)\) incomplete-period error. Counted merger makes the complete pair equal at the remaining horizon, and shifting the interval costs \(O(h/|I|)\). This bounds every successful terminal sum by \(O(t^{-1/2+\gamma/2})\). Summing (5) proves (3).

## 2. Dispersion at the spacings used by renewal

Take \(t=\lfloor\tau L\rfloor\), where
\[
      0<\tau<\min(\delta/8,\epsilon/(16\log2),1/8).
\]
We need real spacings
\[
 a=q3^k/2^i\ge1,\qquad 0\le k\le i\le (C/\nu+\delta)L.                \tag{6}
\]
For an arbitrary mark \(f_*\) on \([aV,2aV)\) given by a bounded function of \((Q_t,T^t)\), let
\[
 U_a(z)=V^{-1}\sum_{V\le v<2V} f_*(\lfloor a(v+z)\rfloor),\quad 0\le z<1,
\]
extended periodically. We assume the pair representation also on the adjacent integers within \(O(2^t)\) of the two endpoints, as holds in the application. Write \(\widehat U_a(l)\) for its circle Fourier coefficients. Then
\[
            \sum_{|l|\ge a\exp(-c_*t)}
                 |\widehat U_a(l)|^2\ll L^{-1/2+\eta}.                 \tag{7}
\]

First, the points \(2^t l/a\pmod1\) with \(|l|<a/2\) are separated by at least
\[
                         \Delta=2^t V^{-1+\epsilon/2}/a.                \tag{8}
\]
For the details adapt [PR225, two-dimensional arithmetic estimate (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md#the-two-dimensional-arithmetic-estimate), using the same rational \(S\)-adic Subspace Theorem. A violation gives integers \(1\le d<a\) and \(1\le m\le2^t\) with
\[
                 |d-m a/2^t|< V^{-1+\epsilon/2}.
\]
The case \(i\le \epsilon L/(16\log2)\) is impossible for large \(V\), since the difference is nonzero by oddness of \(q\) and \(d<a\), and is at least \(2^{-t-i}\). Otherwise set \(X=mq3^k,\ Z=d2^{t+i}\). The two forms \(X-Z,Z\) at infinity and the coordinate forms at the primes of \(S\) have local product at most
\[
 |X-Z|Z\,\frac{q_{S'}}{q3^k2^{t+i}}
      \le 2m q_{S'} V^{-1+\epsilon/2}
      \le 2 V^{-7\epsilon/16},
\]
where \(q_{S'}\) is the part outside \(S\). The sup height is polynomial in \(V\). The theorem puts all such large vectors on finitely many rational lines. As in PR225, passing to a primitive vector does not increase the product and bounded primitive heights give only finitely many more lines. But \(v_2(X/Z)\le-i\to-\infty\), impossible on those lines. This proves (8), with ineffective onset.

For \(|l|<a/2\), write \(\theta=l/a\). Changing variable in the Fourier integral gives
\[
    \widehat U_a(l)=(aV)^{-1}\int_{aV}^{2aV} f_*(\lfloor x\rfloor)e(-\theta x)\,dx.
\]
It equals the corresponding integer sum times \(\int_0^1 e(-\theta x)\,dx\), with endpoint error \(O(1/(aV))\). Use (2) and replace all ranges of \(w\) by \(W=[aV/2^t,2aV/2^t)\cap\mathbb Z\), costing \(O(2^t/(aV))\) per coefficient. Put \(N=aV/2^t\) and
\[
  D_{g,b}(l)=N^{-1}\sum_{w\in W}G(g,3^g w+b)e(-2^t l w/a)
\]
where \(G\) is the bounded pair test for \(f_*\). By (8),
\[
                      \sum_{|l|<a/2}|D_{g,b}(l)|^2\ll1.               \tag{9}
\]
Indeed the diagonal of the row Gram matrix before normalization is \(N+O(1)\), and the sum of absolute off-diagonal entries in each row is \(O(\Delta^{-1}\log(2+a))=o(N)\) by the geometric sum and spacing bounds. Its operator norm is therefore \(O(N)\). The input vector has squared norm at most \(N+1\).

The normalized integer sum after replacement is
\[
                \sum_{g,b}\pi_{g,b} M_{g,b}(-\theta)D_{g,b}(l).
\]
On the frequencies in (7) with \(|l|<a/2\) its squared modulus is at most
\[
              O(L^{-1/2+\eta})\sum_{g,b}\pi_{g,b}|D_{g,b}(l)|^2
\]
by Cauchy–Schwarz, (3), and \(|M_{g,b}|\le1\). Sum using (9). The summed squares of the boundary errors are \(O(2^{2t}/(aV^2))\).

For \(|l|\ge a/2\), compare \(U_a(z+h/a)\) and \(U_a(z)\), \(0\le h\le2\). The periodic wrapping changes at most two cofactor positions at either end. Jensen's inequality and integration in \(z\) reduce the mean squared difference to the average over \([aV,2aV)\) of the squared change in the integer mark at shifts zero, one or two, up to \(O(1/V)\). The counted-merger estimate at \(\lfloor t/3\rfloor\) bounds this by \(O(t^{-1/2})\), including the unfinished period. Integrating in \(h\) and using Parseval proves the tail bound since \(\int_0^2|1-e(lh/a)|^2dh\) is bounded below by a positive constant throughout this range. This completes (7).

## 3. Removing the low frequencies by reducing the spacing

Put \(\beta=c_*\tau/4,\ H=V^\beta\). Write \(P\) for subtraction of the circle mean and \(A_\lambda\) for forward averaging over an arc of length \(\lambda\), both contractions on \(L^2\). If \(a\le H\), then \(\|P U_a\|_2\ll L^{-1/4+\eta/2}\) follows directly from (7). For \(a>H\), the same estimate gives
\[
            \|U_a-A_{H/a}U_a\|_2\ll L^{-1/4+\eta/2},                   \tag{10}
\]
because the low-frequency multiplier error is \(O(H\exp(-c_*t))\).

For each state \((i,k)\) of the renewal, take spacing (6) and the mark
\[
 f_{i,k}(n)=F(k+Q_{J-i}(n),T^{J-i}n)
\]
in the first case, or simply \(f(n)\) in the second case. Use the global time cap
\[
                     B=\lfloor(\log q)/\nu+\delta L/2\rfloor.
\]
Throughout \(i\le B\) the remaining pair time is at least \(t\). In the invariant case the mark is a function of this pair at all required heights since the first \(t\) iterates stay above \(M\) from every start at least \(V/2\). Thus (7) applies at all states used here.

For \(a>H\) average as in (10). Up to \(O(1/V)\) in sup norm this equals the average over \(v\) of the ordinary mark on the real interval beginning at \(a(v+z)\) of length \(H\), with the integer-step interpolation. Run fair renewal on this interval, halving both the start and width on an even choice and multiplying both by \(3/2\) on an odd choice. Increase \(i\) by one and \(k\) by the chosen bit. Stop when the working width \(W\) first reaches \(\sqrt H\) or below, or at the global cap. While running, every step costs \(O_A(L^{-A})\) for any fixed \(A\), uniformly in \(v,z\). Indeed this is (5) at zero frequency, rounding the continuous endpoints at cost \(O(1/W)\). The marked odd row is compared to its parent interval by the small-power progression law, for example on blocks of length \(\lfloor\exp(\sqrt L)\rfloor\) to ensure ample remaining time. The exact two branch identities hold for the updated marks. The spacing during the operation is \(aW/H\), always at least \(\sqrt H/2\).

At a width stop the new spacing \(a'=aW/H\) is at most \(a/\sqrt H\). The new interval average is \(A_{H/a} U_{a'}\) for the updated mark, again up to \(O(1/V)\) from periodic wrapping. Apply \(P\), take the \(L^2\) norm, and use that \(P\) commutes with arc averages. Thus the initial norm is bounded by the error in (10), the accumulated renewal and wrapping errors, and the fair expectation of the new centered norm. Repeat if \(a'>H\). There are at most \(2C/\beta+1\) width stops. All renewal choices together follow one fair path with spacing \(q3^{B_i}/2^i\) at date \(i\), where \(B_i\) is the fair grade. If the cap prevents completion then at date \(B\) this spacing is still at least \(\sqrt H/2\). Its log has mean \(\log q-\nu B\le-\nu\delta L/2+O(1)\), so Hoeffding bounds this event by \(O(\exp(-cL))\). A bounded norm suffices there.

We obtain \(\|P U_q\|_2\ll L^{-1/4+\eta/2}\). Since \(q\) is an integer, \(U_q(z)\) is precisely the row mean for \(r=\lfloor qz\rfloor\). Squaring proves (1).

## Remaining obstruction

The estimate loses the choice of a single row when \(q\) is large. A row of weight \(1/q\) can be completely exceptional within this bound. The argument also does not give a total variation statement for an arbitrary different test on each row. In particular it is not a proof of convergence or an exclusion of positive cycles.
