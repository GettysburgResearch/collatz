# Odd spread approaches 256/81 from below with an effective power saving

For the least and greatest odd states \(s,M\) of every nontrivial positive ordinary cycle,
\[
                         M>\frac{256}{81}s-16s^{247/250}.
\]
In particular \(M/s>256/81-2^{-923996}\) uniformly. The latter statement also uses the [finite fourfold bound](../creative/LONG_EXACT_FOUR.md) through \(s=2^{77,000,000}\). The comparison allows ratios just below \(256/81\). The proof uses the same external number-theoretic inputs as the [fixed 3.159 theorem](../edits/FOUR_SUM_CORRECTION.md), and the [finite binary four-sum code bound](../creative/BINARY_FOUR_SUM_PATH_BOUND.md).

## At most seven torsion strides for an eight-term polynomial

Let \(D(T)=\sum_{i\in J}c_iT^i\) be any rational polynomial with at most eight nonzero coefficients. Fix **one** exponent \(i_0\in J\). The entire root-of-unity part of \(D\), with multiplicity, divides
\[
                  \prod_{i\in J\setminus\{i_0\}}(T^{210|i-i_0|}-1).
\]
Indeed, let \(\lambda\) be such a root with multiplicity \(t\). Applying \((T\,d/dT)^k\) for \(0\le k<t\) gives vanishing moments \(\sum c_i i^k\lambda^i=0\). Partition the exponents by the value of \(\lambda^{210i}\). At each moment, discard zero terms and split its rational vanishing relation into irredundant vanishing subsums. Mann's theorem puts each subsum within a single class, since the ratio of any two participating roots has order dividing 210. Thus every moment vanishes separately in the class of \(i_0\), regardless of how the subsums changed with \(k\). If that class had at most \(t\) elements, its first as many moments would yield an invertible Vandermonde matrix on its distinct integer exponents, annihilating the nonzero vector \((c_i\lambda^i)\). At least \(t\) other exponents therefore give factors vanishing at \(\lambda\). This proves divisibility, including repeated strides. [Mann's theorem](https://doi.org/10.1112/S0025579300005210)

## The shrinking physical arc

Write \(R_0=256/81,\ z=\log_2s,\ l=\log_2p\), where \(p\) is the primitive odd period. It suffices to treat \(z>77,000,000\). Suppose \(M/s\le R=R_0-16s^{-3/250}\). Set \(m=\lceil3z/250\rceil,\ \epsilon=2^{-m},\ W=\lfloor p\epsilon/l^6\rfloor\). Use the actual two-tag chart with lower threshold \(2^{1-\epsilon}s\). Set \(a=A/p-1,\ e=1-a,\ \eta=\log_2(R/2),\ U=3-4a-3\epsilon\). Since \(0<a-\log_2(3/2)<1/(2s)\) and \(\log_2(R_0/2)=3-4\log_2(3/2)\),
\[
             3-4a-\eta>(16/R_0)s^{-3/250}-2/s>4.9\epsilon .
\]
Here \(-\log_2(1-x)>x\) for \(0<x<1\). The log-angle error at ideal rank is at most \(1/p+p/(2s)\), and the window adds at most \(W/p\). Their sum is less than \(\epsilon/10\). In fact the [single-profile clock](SINGLE_PROFILE_CYCLE_CLOCK.md) and finite continued-fraction join give \(l>(z-400)/5.0564\) and \(l>2^{25}\); the crude binary count for width below 3.3 gives \(p<48s^{.9}\). In particular the initial offset window stays strictly below \(2s\) and has tag one before it wraps. Every row with \(f>U\) is forced two, since \(U>\epsilon+\eta+\epsilon/10\).

The five reverse intervals of the fixed theorem apply, since \(a<U<3-4a\). For a difference \(P\) of two four-term sums with offsets in \([0,W]\), a true zero of \(H=P(E)Z\) at any one base forces \(|H|\le16\) on \(U<f<2e\). On the smaller arc \(2e-2\epsilon<f<2e-\epsilon\) the row two dates earlier is also forced two, since \(f+1-2a>3-4a-2\epsilon>U\). The intervening windings are two then one. The same two true residues 26 and 22 modulo 36 imply \(P(E)V=0\) on every translate inside this arc, with the integer labels \(V_r=Z_r+4c_{(r-(A-p))\bmod p}\). Its consecutive string has length \(N\ge\epsilon p/2\). On the whole fundamental octave \(|V_r|\le p^6\) and \(|V_r/Z_0-2^{r/p}|<110s^{-.1}\) by the anchored log-angle bound. [Physical residue comparison](../edits/FOUR_SUM_CORRECTION.md)

## A sparse recurrence cannot persist on that arc

Apply the generating-series calculation of the [effective recurrence proof](EFFECTIVE_RANK_RECURRENCE.md) to this string, keeping \(N\) explicit. After removing a common boundary factor it gives a divisor \(D_0\) of the reversed offset polynomial. For each root \(\lambda\) the same coefficient estimate \(p^{15}\) and boundary ratio imply
\[
     [\mathbb Q(\lambda):\mathbb Q]h(\lambda)
        \le15W\ln p/(N-W)<60/l^5 .
\]
This is stronger than the threshold in that proof for applying Voutier's bound. Thus all roots are torsion. The pivot result above gives at most seven strides \(b=210|i-i_0|\) whose factors together cover \(D_0\). Each stride is less than \(N/8192\) since \(W/N\le2/l^6\). Replace each by \(b'=b\lfloor N/(4096b)\rfloor\), so \(N/8192\le b'\le N/4096\). The corresponding product still covers \(D_0\) and its degree plus \(W\) is below \(N/2\). The boundary-series coefficient at \(\lfloor 2N/3\rfloor\) therefore vanishes as before. After replacement by the geometric labels, each factor has magnitude \(1-2^{-b'/p}\ge b'/(2p)\ge\epsilon/32768\). Their product in the geometric coefficient has magnitude at least \(2^{-7(m+15)}\). The total normalized replacement error is at most \(2^7\,110s^{-.1}\), strictly smaller, since \(7(3/250)<.1\). This contradicts the zero interval. The four-sums of the original integer labels are therefore unique as multisets at every base.

## Joining the physical code to the cycle clock

Take \(n=\lceil(z+6)/\log_2 3\rceil+1\) true chronological dates. Averaging gives a base at which at most \(k\le .661n\) rows in the offset window may have both tags. This uses \(\eta<\log_2(R_0/2)<.66016\) and the window and angle errors above. If two four-sums of these binary code vectors agree coordinatewise, the true initial integer four-sums agree, by divisibility by \(2^{\lfloor nA/p\rfloor}>32s\). This gives \(W+1\) distinct codewords satisfying the hypothesis of the finite binary four-sum bound.

Pad \(k\) to \(k_* = 74\lceil k/74\rceil\). The finite estimate is \(W+1\le16(k_*+1)^6 2^{.44464k_*}\). Since \(W+1>p2^{-m}/l^6\), \(l<z\), and \(k_*+1<z\), it follows that
\[
 l<m+12\log_2z+4+.44464\left(.661\left((z+6)/1.58496+2\right)+74\right).
\]
The [rational inequalities](check_shrinking_four_sum.py) put this below \((z-400)/5.0564\) at the finite join and bound its derivative strictly below the lower clock slope thereafter. This final contradiction gives the stated estimate.
