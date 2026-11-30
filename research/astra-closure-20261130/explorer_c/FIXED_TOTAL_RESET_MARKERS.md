# A reset at an even total extends to every prescribed date

**Written theorem.** Use the shortcut map, its odd count \(Q_j\), its nonnegative real forward intercept \(e_j\), and the conditional split fraction \(p_w(N)\) of [PR226](../../astra-unbounded-20261130/explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md), frozen at `659b2cd58306ef98ba78571a73402f7da55d4107`. The total \(w\) may be any binary integer. The split has one Haar input \(U\), with complement \(w-U\). A match means equality of all three grades and literal addition of the two frontier states to the third. Equivalently the two ordinary finite carries add to the third carry.

For Haar-almost every fixed total \(w\), at **every sufficiently large** raw date,
\[
                 p_w(N)\ge \exp[-C\sqrt{N\log(2+N)}].
\]
The constant can be chosen absolute, with a total-dependent onset. In particular the lower exponential rate is one. This improves the earlier almost-everywhere upper-rate result obtained from recurrence and Fubini. This statement alone gives no conclusion at a specified ordinary total. The [ordinary transfer](CRITICAL_ORDINARY_PRESSURE.md) uses the same reset at physical heights.

## The even continuation

At any matched date with even third state \(W\), for *each* remaining duration \(r\ge1\) there is a matched continuation of exactly that duration, whatever the future bits of \(W\). The native word of \(W\) is an initial zero followed by the \((r-1)\)-word of \(W/2\). If that latter word has grade \(q\) and carry \(A\), the third carry is \(2A\). Give **each** free arm the latter word followed by a zero. Each has grade \(q\) and carry \(A\). Its input residue \(a=-3^{-q}A\bmod 2^r\) satisfies \(2a=W\bmod 2^r\), hence both words are realized on the same split. This uses an extension of the selected split prefix because the current first arm has odd slope on the unrevealed bits. The proof does not assert that one extension works for every duration simultaneously.

## Deterministic reset lemma

There are constants \(C_0,K_0\) and, for every fixed \(K\ge1\), a finite \(H(K)\) with the following property. Suppose \(j+H(K)+1\le N\), \(e_j(w)\le K\), and \(T^j(w)\equiv2\bmod 2^{H(K)+1}\). Set
\[
 a=|Q_j(w)-j/2|+\sqrt{j+1}+1,\qquad m=\lceil C_0a\rceil,\qquad t=j-11m.
\]
If \(t\ge0\), then
\[
                         p_w(N)\ge 2^{-(N-t)-1}.                   \tag{1}
\]
Under the conditional split, each individual arm is Haar. Its grade through \(t\) is binomial. Its intercept has uniformly bounded small positive moment since for \(0<p<1\) sufficiently small,
\[
 E[(e')^p\mid e]\le q e^p+C,\quad q=(1+3^p)/2^{1+p}<1.
\]
A union bound gives at least half the \(t\)-prefixes with both grade deviations at most \(C_1\sqrt{t+1}\) and both intercepts at most an absolute \(K_0\). On a chosen such prefix, the grades still required by date \(j\) on each arm differ from \(5.5m\) by at most \(|Q_j(w)-j/2|+C_1\sqrt{t+1}\). Choose \(C_0\) so this is at most \(m/2\). The required integer is in \([4m,6m]\), hence is a sum of \(m\) integers in \(\{4,5,6\}\). Program the two sums independently by the [eleven-step table](../../astra-unbounded-20261130/explorer_c/INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md). For a nonordinary fixed total its affine chart has a binary constant; its reduction modulo 2048 suffices at every block. For either arm the multiplier of each block is at most \(729/2048\), and its intercept is at most \((3/2)^6-1\). Thus both arm intercepts are bounded by an absolute constant at \(j\).

At the grade tie, the displacement \(D=T^j(w)-T^j(U)-T^j(w-U)=e_j(w)-e_j(U)-e_j(w-U)\) is a bounded **ordinary integer**, also for binary inputs. Indeed its dyadic-rational expression has denominator dividing \(2^j\), and its binary integrality cancels that denominator. Use the model third state 2 with virtual initial arm sum \(M=2-D\). The actual and virtual arm sums agree modulo the full template precision. Every finite choice on the virtual chart transfers to the actual chart: the first frontier covers every next residue, the prescribed second residue is then forced by the sum, and matching grades along a block transports the difference of the initial sums by its common multiplier, losing at most its raw length in binary precision. The third word through the template is the one from 2.

The bounded integer \(M\) can have either sign. On consecutive eleven-step blocks program both grades to match the third (five or six), so
\[
          M'=b M+c,\qquad 0<b\le729/2048,\qquad
          2(3^5-2^5)/2048\le c\le2((3/2)^6-1).
\]
The lower bound is the minimum sum of two five- or six-odd intercepts. Whenever \(M\le0\) one has \(M'>M\); integrality gives eventual positivity, and positivity persists. The upper contraction gives eventual entry into \([1,65]\). Use an even number of blocks to retain phase 2; a further block from the interval stays in it. The previously checked ten-step five-odd graph takes every such sum to 2 in at most three blocks. At this point the actual sum is matched and the actual third is even, because the template includes one extra parity bit. The finite bound over \(|D|\le K+O(1)\) specifies \(H(K)\). Use the even continuation for the desired remaining time. Different good prefixes give distinct length-\(N\) extensions, proving (1). Only the cited finite calendars and bounded graph are imported.

## An exponential bound on waiting for a marker

There are absolute \(K,H,c,C>0\) such that for a fresh fair one-arm parity word of length \(h\), initialized with any deterministic real intercept \(E\ge0\), the probability of **no** date having intercept \(\le K\) followed by the phase-2 template of length \(H+1\), wholly inside the word, is at most
\[
                            C(1+E^p)e^{-ch}.                         \tag{2}
\]
Here \(H=H(K)\). The marker test is a finite predicate on the \(h\) parity bits, equivalently on the initial residue modulo \(2^h\). The test is monotone in the starting intercept (smaller is easier). Freshness refers to the ordinary uniform distribution of finite parity words.

To prove (2), put \(Y=E^p\), with drift \(E[Y']\le qY+C_1\). On blocks of any length \(b\ge1\), \(E[Y_b]\le q^bY+C_2\), \(C_2=C_1/(1-q)\). Choose \(K\) so large that \((1-q)K^p\ge2C_2+2\), then \(b=H(K)+1\). Kill at a block if its initial intercept is at most \(K\) and its next \(b\) bits are exactly the template. For \(Y\le K^p\) the killing probability is \(d=2^{-b}\). For \(V=1+\eta Y\) the surviving expected value minus \(V\) on this range is at most \(-d+\eta C_2\le-d/2\) with sufficiently small fixed \(\eta>0\). Outside the range the same difference is at most \(-\eta(1-q)Y/2\), a fixed negative fraction of \(V\). This proves a multiplicative loss on all block starts; iteration proves (2).

For Haar \(w\), Hoeffding and Borel–Cantelli give \(|Q_j(w)-j/2|\le C\sqrt{j\log(2+j)}\) eventually. At \(s=N-\lceil A\log(2+N)\rceil\), the marginal \(e_s(w)^p\) has bounded expectation, and later bits are independent of the prefix. Apply (2) over the last window, leaving one spare tick if needed; choose \(A\) so the failure probabilities are summable. Applying (1) at the resulting marker at every late \(N\) proves the statement. The signed complementary representative in \(p_w\) and the distinction between a binary-total statement and positive ordinary convergence are essential.
