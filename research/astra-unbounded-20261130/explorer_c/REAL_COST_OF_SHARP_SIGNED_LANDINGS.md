# Real-bounded sharp signed landings detect escape at an ordinary source

Fix an odd positive target \(n\). Let \(m=M(n)\) be the [sharp last-date excess](SHARP_SIGNED_ZERO_DEADLINE_AT_ORDINARY_ENTRANCE.md) for \(n>1\), and put \(m=-1\) for \(n=1\). A lift consists of a positive rational \(v\) with \(w=-3v\) reaching zero, such that \(v\)'s first positive odd ordinary state is \(n\) at raw date \(s\), and the last signed odd departure is at \(D=s+m\). We require \(s>t\) when matching a length-\(t\) binary prefix. At \(n=1\) this prescribed offset is the explicit regeneration offset. The two arms always use the same shortcut map on odd-denominator rationals.

For any binary source \(x\in\mathbb Z_2\), write \(g,k\) for the initial \(t\)-step grades of \(x,-3x\). For a raw parity word whose grade before date \(i\) is \(Q_i\) and whose bit at that date is \(b_i\), put
\[
 C(t)=\sum_{0\le i<t}\frac{b_i 2^i}{3^{Q_i+1}}.
\]
Use subscripts \(v,w\) for the positive-coordinate and signed-coordinate words, respectively, even at a nonordinary binary source for which no real sign has been assigned. Define
\[
 \alpha=2^t/3^g,\qquad \beta=2^t/3^{k+1},\qquad L=C_v(t)+C_w(t)/3 .
\]
Let \(R_t(n,x)\) be the infimum of the real values \(v\) of all the indicated lifts with \(v\equiv x\pmod{2^t}\). Then, uniformly in every prefix,
\[
             R_t(n,x)\asymp_n L+\max(\alpha,\beta).                  \tag{1}
\]
The infimum can be replaced on the upper side by an explicitly constructed actual lift. At a fixed **positive ordinary integer** \(x\), this gives
\[
 \sup_t R_t(n,x)<\infty
       \quad\Longleftrightarrow\quad
          \text{the actual positive orbit of }x\text{ escapes}.       \tag{2}
\]
On any eventual positive cycle the minimum real cost grows exponentially, with its exponent given below. The binary completion cost from [the earlier control](OPTIMAL_ORDER_FOR_SIGNED_PREFIX_COMPLETION.md) alone does not give (1).

## The lower bound and the deadline

Suppose the signed lift has \(K\) total odd departures. The finite signed sum gives \(v\ge 2^D/3^{K+1}\). The positive word has exactly \(K+1\) odd departures before \(s\), so
\[
 v+C_v(s)=n\,2^s/3^{K+1}\le n2^{-m}v,\qquad C_w(t)/3\le v .
\]
The signed future has an odd departure at or after \(t\), since \(D\ge t\). Its first such departure contributes at least \(\beta/3\) to \(v\). If the positive arm has another odd departure before \(s\), it contributes at least \(\alpha/3\) to \(C_v(s)\). Otherwise \(2^s/3^{K+1}=2^{s-t}\alpha\le2^{-m}v\). These estimates give the lower half of (1), including the explicit bound
\[
                     v\ge\frac{2^m C_v(t)}{n-2^m}.                    \tag{3}
\]
For \(n=2^h+1\), \(h\ge1\), (3) reads \(v\ge 2^h C_v(t)\). Thus even on an escaping odd positive source, a real sequence tending to that source \(x\) can realize these sharp targets only if \((n-1)(H(x)-x)\le x\), where \(H(x)-x>1\) is the true infinite positive inverse correction. In particular the targets \(2^h+1\ge x+1\) cannot have such a real-diagonal sequence, regardless of the fate of the positive integer.

## Balancing the grades at bounded real cost

At the frontier the two true affine arms obey
\[
                       \alpha V+\beta W=L.
\]
Write the equation as \(A+3^r B=M\), with the coefficient of \(A\) normalized to one. Here \(M\) is a **nonnegative ordinary integer**, as in the [opposite-sign steering proof](OPTIMAL_ORDER_FOR_SIGNED_PREFIX_COMPLETION.md). At each next tick either arm's parity can be chosen freely, using the next fresh bit, after which the other parity is forced. While \(r>0\), always make the larger-coefficient arm \(B\) odd. When \(M\) is odd this makes \(A\) even and decreases \(r\) by one. Otherwise both arms are odd and \(M+3^r+1\) is multiplied by \(3/2\). This positive integer cannot be halved indefinitely without an odd value, so each grade reduction occurs in finite time. The larger-coefficient arm remains the same until the tie.

If its initial inverse scale is \(h=\max(\alpha,\beta)\), the added correction from the always-odd arm is at most \(h\sum_{j\ge0}(2/3)^j/3=h\). The other arm starts with inverse scale \(h/3^r\), sees exactly \(r\) even steps, and any number of odd steps. Its total added correction is at most \(2^r h/3^r\le h\), by counting the previous odd steps at each odd departure. The correction for the signed coordinate consistently includes the factor \(1/3\). At the tie the common inverse scale \(\sigma\) and the positive integer \(M_*\) consequently satisfy
\[
                    \sigma M_*\le L+2\max(\alpha,\beta).             \tag{4}
\]
If the initial word has not seen an odd departure, the procedure starts at its still-unbalanced relation with zero numerator. It makes positive common-odd additions before reaching the tie. A zero-level relation already present after any prefix has positive numerator, since the effective grades differ initially.

## The reset has linear real cost in its positive integer

At the tie freeze the signed arm at zero, giving positive state \(M_*\). Strip its initial powers of two to its odd part \(u\). If \(\sigma_0\) is the resulting positive inverse scale, then \(E_0=\sigma_0u=\sigma M_*\). All signed departures are now in the past. During the [zero-bit carry reset](ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md), write \(e=v_2(3u+1)\), \(U=(3u+1)/2^e\), \(u'=(U+1)/2^\ell\), where \(\ell=v_2(U+1)\ge1\). The new scale is \(\sigma'=2^{e+\ell}\sigma_0/3\). Consequently the current quantity \(E=\sigma_0u\) obeys the exact update
\[
     E'/E=1+\frac{1+2^e}{3u}
             \le 1+\frac1{3u}+\frac4{3u'} .                          \tag{5}
\]
Indeed \(2^e/(3u)=(1+1/(3u))/U\), and \(U\ge u'\). Until \(u\le3\), the odd state satisfies \(u'\le (3u+3)/4\le 9u/10\) for \(u\ge5\). Summing reciprocals **backwards** through this geometrically decreasing sequence gives \(\sum_{u\ge5}1/u\le2\). The terminal reciprocal is at most one. Multiplication in (5) therefore raises \(E\) by at most an absolute factor over the whole reset, independent of \(M_*\). The detour \(3\to21\to1\) costs another fixed factor. Use a regeneration loop at 1 so that the final landing is strictly after \(t\) and the last signed date is one before the odd landing there. Apply the fixed finite insertion sequence from 1 to the requested \(n\). Its relative cost in \(E\) depends only on \(n\); its last signed date has exactly the required offset. At the very end the actual initial \(v\le E_{\rm final}\) by the positive affine identity. With (4) this proves (1). For the particular targets \(n=2^h+1\) just one insertion at 1 is needed, with current exponent two, and the final \(E\) is exactly \(4n/3\) times its value at 1.

## Binary projection and ordinary integers

Call a binary arm admissible here if it has infinitely many odd departures and the series \(C(\infty)\) is finite. Then its inverse scale \(2^t/3^{Q_t}\) tends to zero. Indeed just before each successive odd departure it is three times the next summand, and it increases monotonically during the intervening even run. A finite-odd arm instead has unbounded inverse scale. Equations (1) and these observations show that **both** binary arms are admissible exactly when bounded-real sharp lifts exist at unbounded matching depths. In the necessity direction boundedness along an unbounded subsequence suffices by the monotone partial sums, and an eventually all-even arm would have diverging scale on that subsequence.

For an ordinary \(x>0\), the signed orbit of \(-3x\) remains a strictly negative integer. The scaled signed inverse identity gives \(C_w(t)/3\le x\) and \(\beta\le x\). The positive identity gives \(\alpha T^t(x)=x+C_v(t)\), hence \(\alpha\le x+C_v(t)\). Both integer words have infinitely many odds. If the positive orbit escapes, its simple odd path has finite sum of reciprocals by the [ordinary simple-path cutoff](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md). Multiplying the positive correction factors \(1+1/(3u)\) shows \(C_v(t)\uparrow H(x)-x<\infty\). If the orbit repeats, let \(p,b\) be the raw length and grade of its terminal cycle. Its positive affine intercept implies \(3^b/2^p<1\). The true sites remain bounded and at least one, so
\[
       \log R_t(n,x)=t(\log2-(b/p)\log3)+O_{n,x}(1).
\]
This proves (2). It is possible to sharpen the target-dependent lower coefficient without any infinite input. At an odd ordinary source take \(j=v_2(x+1)\). The first \(j\) raw departures are odd, followed by an even one. Including the next two odd departures gives \(C_v(t)\ge1+(2/3)^j/9\) by that finite date. This shows the strict inequality used after (3) even without assuming the tail is simple.

[The companion two-arm construction](OPPOSITE_SUPERCRITICAL_GRADES_IN_EVERY_BINARY_CYLINDER.md) produces a positive-dimensional set of compatible binary addresses in every binary cylinder where these bounded-real lifts genuinely exist. Its limiting addresses need not be ordinary integers. The upper bound (1) controls the real values in a compact interval. It does not force their real limit to equal the binary source. Neither condition in (2) has been established for an actual escaping positive integer.
