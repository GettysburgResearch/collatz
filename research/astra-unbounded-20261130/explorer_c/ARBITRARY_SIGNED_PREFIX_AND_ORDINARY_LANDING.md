# Any finite signed prefix extends to any first odd ordinary product landing

Prescribe any length-\(t\) binary prefix of a signed shortcut parity word and any odd positive integer \(n\). There is a negative rational \(w\) with exactly this prefix, subsequently reaching zero, such that \(-w/3\) first visits the odd ordinary integers at \(n\), at a date \(s\ge t\). This prescribes one full parity prefix on each of the two arms because multiplication by \(-1/3\) and the shortcut parity code each permute the binary residues at every finite depth. Thus either arm's prefix may be specified. The two prefixes must be arithmetically compatible.

Every sufficiently late \(s\) can be prescribed exactly for a fixed prefix and target. The last signed odd date for \(n>1\) is then \(s+M(n)\) with the exact maximal allowance of [the sharp deadline](SHARP_SIGNED_ZERO_DEADLINE_AT_ORDINARY_ENTRANCE.md). For \(n=1\) the construction can end with last signed date \(s-1\). These assertions include a prefix consisting of zeros, by extending it by an odd departure before starting.

## Putting the signed zero before the positive odd entrance

First take a prefix with \(k\ge1\) odd departures. Freeze the signed tail at zero, using the finite negative sum \(w_0=-\sum 2^{d_i}/3^i\) over the actual odd dates of the prefix. Write \(v_0=-w_0/3\) and let \(g\) count its odd departures through the same \(t\) decisions. Put \(\delta=g-k-1\). For the signed and positive prefix words let \(B_w,B_v\) denote their normalized affine intercepts: the branch of grade \(j\) sends any matching state \(x\) to \(3^j2^{-t}x+B\). These intercepts are nonnegative rationals with denominator dividing \(2^t\). Solving the two affine equations at time \(t\) gives the exact relation between the signed state \(W\) and positive state \(V\) under any such continuation,
\[
 V=P-3^\delta W,\qquad P=B_v+3^\delta B_w>0.                      \tag{1}
\]
In particular freezing at \(W=0\) gives the true forward state \(P\) on the product.

If \(\delta<0\), use this frozen word. The positive state \(P\) has reduced denominator \(3^{-\delta}\), because exactly \(g\) of the original \(k+1\) factors of three have cleared. Follow it to the first integer and strip its remaining power of two. The first odd ordinary state now occurs at \(s_0\ge t\); the signed word has stopped before then.

If \(\delta\ge0\), \(P\) is already an integer. When \(\delta>0\), \(P\) is prime to three: the last positive odd pulse survives in \(B_v\) modulo three while the term \(3^\delta B_w\) vanishes. Take the positive rational
\[
                         Z=P/3^\delta.
\]
Follow it through its \(\delta\)-th odd departure to its first integer \(a\) at date \(b\), taking \(a=P,b=0\) when \(\delta=0\). For the true binary prefix of \(Z\) of length \(b\), let \(S_Z(b)=\sum_{j=1}^\delta 2^{c_j}/3^j\) be its finite sum. On the signed arm append precisely these shifted odd dates \(t+c_j\) and freeze the new tail at zero. This makes \(W=-S_Z(b)\) at the old frontier. Consequently (1) now gives
\[
                  V=P+3^\delta S_Z(b)=2^b a .
\]
The positive arm takes at least \(b\) even steps and then strips the power of two in \(a\). It cannot have visited an odd ordinary state before \(t\): the finished product now has denominator \(3^{k+\delta+1}=3^g\), and exactly \(g\) odd departures occurred before \(t\). The last of them first produces an integer, after which no further odd departure precedes \(t\). We again have a first odd ordinary state \(u\) at \(s_0\ge t\), with last signed odd date strictly before \(s_0\). Both constructions append only signed dates outside the prescribed prefix.

## The positive carry reaches one

Write \(D\) for the last signed odd date and \(L=D-s\) when the first odd ordinary landing is \(u\) at \(s\). Put \(e=\nu_2(3u+1)\) and \(U(u)=(3u+1)/2^e\). The [one-date insertion](EVERY_ODD_INTEGER_IS_A_SIGNED_ZERO_PRODUCT_LANDING.md) extends to \(m=0\): whenever \(m\ge0\) and \(s+e+m>D\), append signed date \(s+e+m\). Put
\[
                  U(u)+2^m=2^r u',\qquad u'\ \text{odd}.
\]
The new first odd ordinary value is \(u'\) at \(s'=s+e+r\), with \(L'=m-r\). In fact at date \(s\) the new positive state is \(u+2^{e+m}/3\); one odd step and the indicated halvings give the assertion without any earlier odd ordinary state.

Starting with \(L<0\), choose \(m=0\). There is at least one trailing halving, so \(L'=-r<0\) and the step can repeat. For \(u>3\),
\[
       u'\le (U(u)+1)/2\le(3u+3)/4\le 9u/10 .
\]
There are \(O(1+\log u)\) such steps until reaching one or three. Also \(2^{e+r}u'=3u+1+2^e\le8u\), so the total **raw** time is \(O(1+\log u)\) by summing \(e+r\le3+\log_2(u/u')\). If the procedure reaches three, \(m=4\) sends \((3,L)\) to \((21,4)\), and \(e(21)=6\) permits \(m=0\) to give \((1,-1)\). From one an extra \(m=0\) always gives \((1,-1)\) in three ticks.

Now grow the prescribed \(n\) from \((1,-1)\) by the previously proved top-bit/second-bit recursion. It uses \(O((1+\log n)^2)\) native ticks. Before growing this target we may spend three ticks on the loop \((1,-1)\to(1,-1)\) using \(m=0\), or seven on the loop through \((5,2)\) with \(m=2,0\). Every integer at least twelve is \(3a+7b\) with \(a,b\ge0\). This proves the common-date claim.

## Prefixes of actual positive integers

These extensions choose a new finite negative rational and a new positive rational product. For a fixed positive ordinary \(x\), arbitrarily many matching initial parity decisions preserve its dictated finite trajectory only in the binary sense. Different completions can have different first odd ordinary states. In particular a converging ordinary \(x\) has \(Q_t(x)=t/2+O_x(1)\); its prescribed signed companion \(-3x\) stays negative and satisfies \(Q_t(-3x)\ge (t\log2-\log(3x))/\log3\) by its absolute height being at least one. Then every completion has to pay a positive linear number of further positive odd departures to clear its denominator. The [short completion on most prefixes](SUBLINEAR_SIGNED_COMPLETIONS_ON_MOST_BINARY_PREFIXES.md) concerns uniform binary words and permits this fixed-source failure. No subsequent positive ordinary merging is claimed.

[Exact code](check_cofinal_signed_landings.py) · [Computed output](../../../reports/astra-unbounded-20261130/explorer_c/COFINAL_SIGNED_REPLAY.md).
