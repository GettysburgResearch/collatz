# The possible deficit below three occupies finitely many spatial ranks

Let \(s,M,p\) be the least odd state, greatest odd state and primitive odd period of a nontrivial positive ordinary cycle. Then
\[
       0<3-M/s\quad\Longrightarrow\quad
       3-M/s<2^{22}/p .                                                 \tag{1}
\]
In particular \(M/s>3-2^{-12942}\) at every height. If \(M<3s\), in the [common raw octave](RAW_TERNARY_CHART.md) its rank is fewer than \(2^{22}+2\) positions before the next copy of the least label. Thus the set of possible integer rank displacements is bounded independently of height. The case of a bounded displacement is open.

The [earlier polynomial pullback theorem](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/POLYNOMIAL_RANK.md) controls the inverse image of a ternary two-child set under arbitrary polynomials, and shows that the actual native phases have this property when all valuations are one or two. It treats other exponents through exceptional histories. Here the folded labels over a common winding calendar have the two-child property even when **native valuations of three occur**. This allows the same source's [sixth-difference width argument](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/WIDTH_THREE.md) to close on an interval of bounded length.

## A missing child at every ternary depth

Choose a window of rank offsets \(j\) in a two-grade chart such that **at every fundamental base** all their unwrapped tags remain in \(\{1,2\}\). Let \(z_j\) denote their current labels. At a common reverse edge of winding \(b\),
\[
               z_{\rm previous}=(2^b z_{\rm current}-c)/3 .
\]
The previous tag \(c\in\{1,2\}\) is uniquely determined by \(2^b z_{\rm current}\bmod3\). Each current and previous label is prime to three, because it is a dyadic multiple of an odd cycle state, and every odd edge outputs a ternary unit.

Suppose three labels are equal modulo \(3^D\) and occupy the three different classes of that common residue modulo \(3^{D+1}\). If \(D=0\), one is a multiple of three. Otherwise all three previous tags agree, and the inverse edge preserves distinctness of the three terminal lifts while lowering the common depth by one, as multiplication by \(2^b\) is a ternary unit. Iterate to depth zero, again impossible. Thus the labels cannot contain all the children of any occupied ternary prefix. This is an exact common-calendar argument, with no assumption that the three true native exponents agree.

## A short explicit polynomial test

Let \(f\) be a nonconstant rational polynomial of degree at most five, integer-valued on the integers. Its values at \(j=0,\ldots,22\) contain a forbidden ternary triple at some depth. To see this, \(F=120f\) has integer coefficients by the Newton binomial representation. Let \(v\) be the least ternary valuation of a nonzero coefficient of \(F'\). There exists \(j_0\in\{0,1,2,3,4\}\) with \(v_0=v_3(F'(j_0))\le v+1\). Otherwise all values at those five points are divisible by \(3^{v+2}\). Their forward differences are too, and the Newton representation after multiplication by \(4!\) says every coefficient of \(4!F'\) is divisible by \(3^{v+2}\), contradicting \(v_3(4!)=1\).

Write \(F(j_0+Y)=\sum a_kY^k\). For \(k\ge2\), \(k a_k\) is a coefficient of \(F'(j_0+Y)\), so \(v_3(a_k)\ge v-v_3(k)\) whenever it is nonzero. On substituting \(Y=9i\), factoring off \(3^{2+v_0}\) from the nonconstant part gives
\[
 F(j_0+9i)-F(j_0)=3^{2+v_0}\,[u i+3G(i)],\quad 3\nmid u ,
\]
with \(G\in\mathbb Z[i]\). Indeed \(2(k-1)-v_3(k)-1\ge1\) for \(2\le k\le5\). Divide by \(120=3\cdot40\), with 40 a ternary unit. The three values of \(f(j_0+9i)\), \(i=0,1,2\), give one full triple at depth \(1+v_0\). All three indices are at most 22.

## Applying the native test to the sixth difference

The [finite certificate](NARROW_FINITE.md) reduces a purported \(M<3s\) to \(s\ge2^{65536}\). In the notation of the [quantitative sixth-difference proof](ANCHORED_SIXTH_DIFFERENCE.md), put \(\delta=3-M/s\) and \(w=\delta/1000\). Assume \(wp\ge4096\). The unconditional strip estimate \(p\le2^{10}s^{2/5}\) gives \(p^2/s<1\), and consequently \(p/s<1/p\le w/4096\). All size and margin hypotheses in that proof hold. Its strict-global-sign case is excluded, leaving \(P(E)Z_r=0\) on every rank fraction in \([\alpha-6w,\alpha-4w]\).

Start at \(r_0=\lceil(\alpha-6w)p\rceil\). The interval contains every rank from \(r_0\) to \(r_0+1320\), with room to spare. Since \(P\mid(T^{60}-1)^6\), the sixth forward differences in the sequence
\[
                      Z_{r_0+60j},\qquad 0\le j\le22,
\]
vanish on all their complete six-step windows. Interpolation in the binomial basis makes this the restriction of an integer-valued polynomial of degree at most five. It is nonconstant by strict rank order.

For the entire subsequent and preceding calendar the offsets \(0,60,\ldots,1320\) have only tags one and two. Indeed unwrapped positions that cross the spatial seam have fundamental fraction at most \(1320/p\). Their physical angle is at most \(1320/p+1/p+p/s<w\), and \(v=-\log_2(1-\delta/12)>w\). Thus these fundamental labels have tag one and their doubled labels have tag two. All other positions are fundamental. The polynomial test now produces a full ternary triple in the displayed labels, contrary to the missing-child proof. Hence \(\delta p<4096000<2^{22}\).

The [external logarithm bound](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) supplies \(s<2p^{5.055}\), and \(65535/5.055-22>12942\), giving the uniform ratio claim. For the rank statement take \(L=(3s+1)/2\) and \(S_0=L\) as in the common octave. In the upper range \(M/s>2.94\), so \(M\) is an actual fundamental label. If its rank is \(p-k\), normalization by \(S_0\) gives
\[
  k\le p\log_2((3s+1)/M)+p^2/(2s)
    < p(\delta+1/s)+1/2 < 2^{22}+2 .
\]
The middle inequality uses \(M/s>2.94\), \(\ln(1+t)\le t\) and \(\ln2>2/3\). All rank bounds concern the two actual rays at the extreme values. They do not identify which of the remaining displacements occurs.

## The exact shared ranks reduce the bound to 369

In fact, writing \(k=p-\operatorname{rank}(M)\) in the common octave \([L,2L)\), we have
\[
                       1\le k\le369.                                    \tag{2}
\]
This uses the actual position of the ray of \(s\) to place the sign test. Put \(q=A-p\). In the [shared chart](RAW_TERNARY_CHART.md) the rank of \(2s\) is exactly \(p-q\), while rank zero is \(L=(3s+1)/2\). Choose a new binary fundamental cutoff at the label 16 places before \(2s\), namely \(L'=S_{p-q-16}\). For the upper range \(q/p\) lies between \(0.58\) and \(0.59\). The cutoff is a valid two-grade octave since \(L'\) lies in \([L,2s)\) and \(M\le3s<2L\). Its first 16 labels are odd, since they lie strictly below \(2s\). The new rank of \(M\) is \(q+16-k\), because \(M>2.94s>2s\) and is a fundamental label in both octaves.

Suppose \(k\ge370\). At every base of integer rank strictly above \(q+16-k\), all 17 unwrapped tags in the stencil are two. Before a spatial wrap their labels exceed \(M\). After that wrap the first 16 fundamental labels are odd and are doubled. At every other base all stencil tags are still one or two. All arrivals from a one have rank at least \(q\) and are therefore forced. The same run classification as in the [sixth-difference proof](ANCHORED_SIXTH_DIFFERENCE.md) applies. The strict-sign alternative again gives \(s>p^6/2^{32}\), which the logarithm bound excludes. Every rank from \(r_0=q-353\) through \(q-1\) is a forced second two: these ranks are above both \(q+16-k\) and \(p-q\), and below \(q\). Hence \(P(E)Z\) vanishes on all 353 consecutive starts. The resulting 369 labels \(z_n=Z_{r_0+n}\), \(0\le n\le368\), satisfy the homogeneous recurrence at every complete degree-16 stencil.

The characteristic polynomial is \((T-1)^6(T+1)^2\Phi_3(T)\Phi_4(T)\Phi_5(T)\). Extending these 369 rational values by their unique recurrence, the sequence \(z_{n+60}-z_n\) satisfies the recurrence with characteristic polynomial \((T-1)^5(T+1)\): each of the five distinct cyclotomic factors is removed once by \(T^{60}-1\). Thus on even \(n\) this difference is a rational polynomial of degree at most four. For example, the general solution is a degree-four polynomial plus a constant times \((-1)^n\), as verified by interpolation of the six initial values and the linear recurrence. Summing three consecutive differences of stride 60, we see that
\[
             G(j)=z_{2j+180}-z_{2j}
\]
also agrees with a rational polynomial of degree at most four wherever the displayed labels are available. It is nonzero, by their strict order. Let \(v\) be its minimum nonzero coefficient valuation at three. By the same five-point Newton argument as above, now applied directly to \(G\), choose \(0\le j_0\le4\) with \(D=v_3(G(j_0))\le v+1\). Multiplication by a common denominator justifies the same estimate for rational coefficients. The two evaluated differences are positive integers. Since \(90\) is divisible by nine, every monomial difference in \(G(j_0+90)-G(j_0)\) has valuation at least \(v+2\). Consequently
\[
         G(j_0+90)\equiv G(j_0)\pmod{3^{D+1}} .
\]
The three labels at indices \(2j_0,2j_0+180,2j_0+360\) fill a whole ternary triple at depth \(D\).

To apply the common-calendar obstruction to this longer offset window, use the [ordinary high-height chart](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) with auxiliary cutoff \(2^{7/8}s\), as in its proof for a full rank window. The 369 labels just used are in that same octave. For one explicit check, the estimate on \(g\) in (2) of the anchored proof gives \(|\log_2(S_{p-q-16}/(2s))|<17/p+p/s\) by comparing the two actual ranks 16 apart. Each of the 369 ranks in the new octave has fraction within \(354/p\) of \(q/p\). The sorted-angle bound \(1/p+p/s\) then places all their physical labels between \(2.9s\) and \(3.1s\), strictly inside \([2^{7/8}s,2^{15/8}s)\). Changing cutoff therefore preserves these labels and their spatial order. In the auxiliary chart the initial 369 fundamental ranks are below \(2s\), by the same angle bound with fixed margin \(1/8\). Thus the three tested offsets share a winding at every chronological date with unwrapped tags in \(\{1,2\}\). Their complete ternary triple is impossible. This proves (2).

Finally \(\log_2((3s+1)/M)\le k/p+p/(2s)\) in the shared octave, so \(\delta<3\ln(2)(k/p+p/(2s))<800/p\) using \(p^2/s<1\). At all heights this gives \(M/s>3-2^{-12954}\); the lower finite range still has the strict bound three.

The possible deficits have separated centers, not merely a common upper bound. For the integer \(k\) in (2), the same normalization gives
\[
 \left|\,(3-M/s)-3(1-2^{-k/p})\,\right|<3p/s .
\]
Indeed \(M/s=(3+1/s)2^{-k/p+e}\) with \(|e|\le p/(2s)\). Thus along any unbounded sequence below three, every limit point of \(p(3-M/s)\) belongs to the explicit set \(\{3k\ln2:1\le k\le369\}\), since \(p^2/s\to0\). The analogous rank quantization around \(3s+1\) above three also follows in the auxiliary octave whenever it contains \(M\). The finite cap (2) concerns the below-three side.
