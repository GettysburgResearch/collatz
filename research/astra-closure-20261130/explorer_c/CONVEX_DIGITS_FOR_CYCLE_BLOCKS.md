# A growing determinant factor excludes localized clock changes and repeated blocks

Let a primitive binary shortcut word have length \(ds\), weight \(dn\), with \(d\ge2\), \(n\ge1\), \(A=2^s>B=3^n\). The divisor \(d\) need not be the full common divisor. Write
\[
 H=A-B,\qquad G=(A^d-B^d)/H .
\]
The word closes on a positive rational cycle of common reduced denominator \(q\), prime to six. At any phase with complete word numerator \(C\), define \(h=G/\gcd(G,C)\). This positive divisor of \(q\) is the part of the denominator left after multiplying the native state by \(H\). It is independent of phase since the numerator of the rotated word is obtained by the shortcut recurrence modulo \(G\). In particular \(G\mid C\) means \(h=1\).

Two classes force \(h>1\). First, on the odd-departure clock, the discrepancies of the length-\(n\) division sums from their mean cannot be confined to a projected interval of at most \(n\log_3 2\) offsets. Second, at a raw-clock cut into \(d\) blocks all of length \(s\) and weight \(n\), the occurrence of one identical block at any two boundaries suffices. Both conclusions control divisibility by the entire factor \(G\) and allow arbitrary primitive words outside the stated restrictions.

## Convex arithmetic

Take any integer digits \(c_0,\ldots,c_{d-1}\), with cyclic indices, and let
\[
 W_v=\sum_{j=0}^{d-1}A^jB^{d-1-j}c_{v+j},\qquad
 h_c=G/\gcd(W_0,G),\qquad L_v=h_cW_v/G.
\]
The identity \(AW_{v+1}-BW_v=(A^d-B^d)c_v\), together with \(\gcd(AB,G)=1\), makes every \(L_v\) an integer. Each is a convex average of the digits \(h_cc_i\). Reduction modulo \(A\) gives \(L_v\equiv h_c c_v\pmod A\). For the integers \(u_v=(h_c c_v-L_v)/A\) we get
\[
 L_{v+1}-L_v=H u_v,\qquad h_c c_v=L_v+A u_v=L_{v+1}+B u_v.       \tag{1}
\]
If the digits vary, the levels \(L_v\) vary. At entry into a maximal plateau, the entering digit is at least \(\max L+B\). At exit the departing digit is at most \(\max L-A\). Therefore
\[
             h_c\, (\max c_v-\min c_v)\ \ge\ A+B.                       \tag{2}
\]
The constant is sharp for abstract digits. Take a single rise from zero to \(H\), a single fall back to zero, and any number of zero increments. The rising and falling digits are \(A,-B\) and the remaining digits lie between them. Equation (1) gives \(h_c=1\).

For an equal-weight block partition, \(C_v\) is the native numerator of the \(v\)-th block. The numerator of the complete word at boundary \(v\) is \(W_v(C)\). Thus \(h_C=h\). One may choose any common affine transform \(c_v\equiv u C_v+b\pmod G\) with \(\gcd(u,G)=1\) and any individual integer lifts. The sum of weights is \(G\), so \(h_c=h\) and (2) holds each time the lifts vary. This also allows removal of common factors prime to \(G\) after subtracting a common offset. Constant residue lifts alone give no conclusion about equality of the original blocks.

## A localized disturbance on the odd clock

Write the positive valuations of the cyclic word as \(a_i\) for \(0\le i<dn\), with \(S_0=0\), \(S_{i+1}=S_i+a_i\), and extended indices satisfying \(S_{i+dn}=S_i+ds\). Project all unequal length-\(n\) division counts to
\[
 E=\{i\bmod n:\ S_{i+n}-S_i\ne s\text{ for some representative }i\}.
\]
For a primitive word \(E\ne\varnothing\). Otherwise differencing the constant length-\(n\) sums gives \(a_{i+n}=a_i\) everywhere.

**Projected-window theorem.** If \(E\) lies in a cyclic interval of \(W<n\) offsets then
\[
             h>\frac{2^s+3^n}{2^{s-n}(3^W-2^W)}
                 >\frac{2^n}{3^W}.                                     \tag{3}
\]
In particular, \(3^W\le2^n\) excludes a positive integer cycle. Any fixed linear saving below \(n\log_3 2\) forces exponential growth of this divisor of the reduced denominator.

Choose an odd boundary outside the interval and rotate so the interval is \([l,r]\subseteq[1,n-1]\), \(W=r-l+1\). At offset zero every seam-to-seam length is exactly \(s\), so put \(b_{v,j}=S_{vn+j}-S_{vn}\). Outside \([l,r]\) all \(b_{v,j}\) are independent of \(v\), because \(b_{v+1,j}-b_{v,j}=S_{vn+j+n}-S_{vn+j}-s\). The native block carries
\[
 C_v=\sum_{j=0}^{n-1}3^{n-1-j}2^{b_{v,j}}
   =C_*+3^{n-1-r}2^{b_*}c_v,\qquad
 c_v=\sum_{j=l}^{r}3^{r-j}2^{b_{v,j}-b_*},
\]
where \(b_*=\min_v b_{v,l}\ge l\). The multiplier is prime to \(G\). The digits vary, since equal \(C_v\) fix the same native starting residue modulo \(A\), hence the same block and a shorter period. Positivity of every valuation gives \(b_{v,j}\le s-n+j\), and therefore
\[
 0<c_v\le 2^{s-n}\sum_{j=l}^{r}3^{r-j}2^{j-l}
       =2^{s-n}(3^W-2^W).
\]
Their diameter is strictly smaller than this last quantity. Apply (2).

## A repeated block anywhere in an equal-weight partition

At its \(d\) boundaries, let the actual rational states be \(z_v\), so \(Az_{v+1}=Bz_v+C_v\) and \(L_v=hHz_v\). Equation (1) gives \(h(z_i-z_j)\in\mathbb Z\) for every pair. The states lie strictly between \(\min C_v/H\) and \(\max C_v/H\) when the blocks vary. The standard raw-word bound is
\[
 0<C_v\le 2^{s-n}(3^n-2^n)=:U.
\]
Indeed the \(j\)-th odd, indexed from zero, occurs by raw date \(s-n+j\).

If two distinct boundaries share \(f\) upcoming parity bits and a preceding common binary suffix containing \(r\) odd departures, then their difference is divisible by \(2^f3^r\) in the rationals localized away from 2 and 3, by the forward parity cylinder and the affine map of the common suffix. Primitivity makes their boundary states distinct. As \(h(z_i-z_j)\) is an integer,
\[
            h>\frac{H\,2^f3^r}{\max C_v-\min C_v}.                       \tag{4}
\]
For a repeated forward block take \(f=s,r=0\), with no adjacency requirement.

For all admissible \(s,n\), \(U/H<B<A\). For \(n=1\) use \(U/H=2^{s-1}/(2^s-3)\le2\). For \(n\ge2\) it suffices to show \(H/A>2^{-n}\). When \(s\ge2n\) this follows from \(1-(3/4)^n>2^{-n}\). When \(n\ge256\) and \(s<2n\), Lagarias's form of Rhin's two-logarithm estimate gives \(H/A\ge1/(1800s^{13.3})\). Indeed set \(v=s\log_3 2-n>0\). Inequality (2.4) gives \(v\ge1/(1200s^{13.3})\) and \(1-3^{-v}\ge(2/3)\min(v,1)\). The integer inequality \(2^n>1800(2n)^{14}\) holds at 256 and persists by \((257/256)^{14}<2\). For \(2\le n<256\), check \(2^n(2^s-3^n)>2^s\) at the least exponent \(s\) with \(2^s>3^n\). The relative gap increases with \(s\). The exact finite check is included below. [Lagarias, Lemma 2.2(1), p. 10](https://arxiv.org/pdf/math/0512006#page=10)

Consequently (4) gives \(h>1\) whenever a single block recurs. In the range \(s<2n\) it also gives \(h>2^n/(1800s^{13.3})\) for such a recurrence since \(U<AB/2^n\) and \(A>B\). When \(s\ge2n\), \(H/A\ge1/4\) gives \(h>2^n/4\). Thus one repeated block eventually forces an exponentially large surviving denominator factor.

## Scope and sources

For example, take two nine-tick halves with odd offsets \((0,1,2,3,8)\) and \((0,5,6,7,8)\). They differ only at projected division-count offsets 1, 2 and 3. Since \(3^3<2^5\), (3) excludes the whole-factor cancellation. The running raw-grade difference reaches three, outside the range in Paper 252.

The two half-words with odd offsets \((0,1,2,5,7,8)\) and \((0,5,6,7,8,9)\), each of raw length eleven, have carries 1441 and 6995. Their difference is \(2(2^{11}+3^6)\). The boundary states are \(5537/1319\) and \(2899/1319\). The entire factor \(G=2777\) cancels, while the factor \(H=1319\) survives intact. The word has least raw period 22. B's independent [consecutive-phase construction](https://github.com/GettysburgResearch/collatz/blob/451bb252f04ab2072dc26294f535588a4f67c75e/research/astra-closure-20261130/explorer_b/CONSECUTIVE_PHASES_CANCEL_THE_WHOLE_PLUS_FACTOR.md) attains the exact diameter with arbitrarily large positive rational cycles near the critical slope. The [guarded minimum argument](GUARDED_SWAP_MINIMUM.md) bounds their surviving minus-factor denominator for all choices in its guarded ensemble. Words with coprime total counts have no divisor \(d\ge2\) to use here. The arguments are written arithmetic proofs, with the linked finite checks outside Lean.

Paper 183, Theorem 3(1), already uses this factor \(G\), injectivity of the block numerator and the same block-size estimate. It excludes one exceptional full block among repeated copies of a mechanical block for \(d\ge3\). Its Theorem 4 treats one-sided chronological perturbations of a coprime mechanical word. Equation (3) uses the projected division-count support of an arbitrary template and permits perturbations of either sign. Paper 216 and Armstrong's work give the divisibility caused by repeated runs. The repository's earlier spliced-laps theorem puts same-side composite anchors inside the hull of component anchors and bounds denominators from extremal parity cylinders. Equation (4) uses the smaller common denominator of all boundary differences and permits a separated pair at arbitrary boundaries. [Paper 183](https://rstation.ai/problems/collatz/papers/183) · [Paper 216, §4](https://rstation.ai/problems/collatz/papers/216) · [Earlier spliced-laps theorem](https://github.com/GettysburgResearch/collatz/blob/8fa84e754ff8e2859f245728ac31fa681fe6751c/research/astra-reciprocal-rigidity-20261127/cycles/phase9/ROTATION_SPLICES.md)

The equal-half \(G=A+B\) congruence and sign comparisons appear in Armstrong's valuation-clock notebook and Wren's Paper 250. Wren's Paper 252 excludes all nonperiodic equal-scale raw words whose window grades stay within one of the mean and proves the plus-factor exclusion for two halves in that class. Paper 22 studies the number of distinct odd-clock block sums and excessive windows. The localized interval in (3) bounds where a projected mismatch occurs, with no prescribed upper bound on its magnitude there. [Paper 250](https://rstation.ai/problems/collatz/papers/250) · [Paper 252](https://rstation.ai/problems/collatz/papers/252) · [Paper 22](https://rstation.ai/problems/collatz/papers/22/v3)

[Exact verifier](check_convex_cycle_blocks.py) · [Replay and coverage](../../../reports/astra-closure-20261130/explorer_c/CONVEX_CYCLE_BLOCK_CHECKS.md)
