# Bounded simultaneous power recurrence and finite dictionaries of polynomial components

Let \(T\) be the shortcut Collatz map, \(C(x)\) the ordinary positive component, \(R(x)\) the assertion of an actual finite arrival at 1, and \(Q_t\) the number of odd departures before raw date \(t\). We give two finite-family extensions of the parallel PR225 single-polynomial obstruction, then an equivalent pointwise recurrence criterion with a variable exponent. The new quantifier in the criterion is a single bounded exponent index that can depend on the ordinary input.

## A simultaneous signed-pivot test

Let \(P_i(n)=A_i n^{d_i}+b_i\), \(1\le i\le m\), be a fixed nonempty finite dictionary, with positive integer \(A_i\), positive even integer \(d_i\), integral \(b_i\), and \(P_i(n)>0\) on positive integers. Suppose the explicit positive pilots \(P_i(5),P_i(15)\) all reach 1. There exists one fixed odd binary cylinder \(I\) with the following properties.

* For every positive \(n\in I\), all paired polynomials \(P_i(n),P_i(3n)\) reach a common positive state within their pair, by dates fixed independently of the lift. Each paired equality is an identity on the entire cylinder.
* The linear branches from \(n,3n\) are distinct on \(I\). For every nonconstant invariant binary coloring \(f\), the fixed-class comparison theorem gives both strict orientations on the positive inhabitants. For some finite \(L\) depending on \(I\), the count in each orientation through \(X\) exceeds every fixed multiple of \(X/(\log X)^L\) along an unbounded sequence (possibly different sequences for the two orientations).

Consequently no single labeling of the vector \((C(P_i(n)))_{i\le m}\) agrees everywhere with \(f(n)\). The same conclusion allows a decoder depending on the cutoff: the infimum over all decoders of their number of mistakes through \(3X\), divided by \(X/(\log X)^L\), has infinite limsup. Indeed each split pair supplies a mistake, with distinct inputs within each orientation; a count with multiplicity at most two suffices as well.

The single-polynomial proof and the first square obstruction, including the explicit \(67\bmod2^{20}\) class, are prior. We use the **full-measure** affine fusion assertion jointly. Simultaneous existence would not follow from separate positive-probability feasibility. [PR225, single even-power result and its signed pivot](https://github.com/GettysburgResearch/collatz/blob/fae32cf16e6708c33267b43f3e8ac29fa8c28b01/research/astra-open-range-20261130/explorer_b/COMPONENTS_AND_EVEN_POWERS.md) · [Lean Assurance Lab 225/v1, fixed binary cylinders and both directed cuts](https://rstation.ai/problems/collatz/papers/225/v1) · [Weaver 21/v2, §7, (23)](https://rstation.ai/problems/collatz/papers/21/v2).

Take the signed pilot \(v=-5\). Its forward period is \((-5,-7,-10)\), whereas \(-15\) reaches \(-1\) in seven shortcut steps and then stays there. On \(n=v+2^h z\) the two native linear affine slopes in \(z\) have respective grades \(Q_h(v)\), \(1+Q_h(3v)\), separated by \(h/3+O(1)\). Let \(e_i=v_2(A_i d_i)\). For \(h>\max_i e_i\) put
\[
 W_i(z)=\frac{P_i(v+2^h z)-P_i(v)}{2^{h+e_i}} .
\]
It has integer coefficients, odd linear term, even higher terms and zero constant. Its divided difference is odd, so its residue modulo each binary power permutes that quotient. Moreover \(P_i(3n)-P_i(3v)=3^{d_i}(P_i(n)-P_i(v))\). At date \(h+e_i\) the paired endpoints become
\[
         u_i+3^{p_i}W_i(z),\qquad v_i+3^{r_i+d_i}W_i(z),               \tag{1}
\]
where \(p_i,r_i\) are true pilot odd counts. By evenness the two signed polynomial evaluations are precisely the assumed positive pilots. For large \(h\), \(u_i,v_i\in\{1,2\}\) and \(p_i-r_i\) is bounded independently of \(h\). If \(z\) is binary Haar, either endpoint is Haar. Normalize (1) by the lower-grade endpoint as \(U,3^s U+D\) with the natural grade lead \(s\ge0\) on the second. Over all large \(h\), each \((s,D)\) belongs to a fixed finite set, since \(D\) is the higher pilot state minus \(3^s\) times the lower.

Choose \(K\) so large that, uniformly over these parameters, the failure probability of each pair to counted-merge by \(K\) is less than \(1/(2m)\), using the cited scalar theorem. No independence is used. Next choose \(h\) so large that the linear grade gap exceeds \(K\). The common event has measure at least one half. It consists of whole residue classes in \(z\bmod2^K\), by equality of affine slopes at counted fusion and the compatibility of \(W_i\) with reduction. On any selected class each pair actually coalesces at or before its fixed date \(h+e_i+K\). At date \(h+K\) the two linear slopes on that same class are still different, since at most \(K\) units of grade gap could be eliminated. Thus the comparison theorem applies there. Every physical starting value used by the comparison theorem is positive.

## Variable-exponent recurrence criterion

The following two statements are equivalent.

1. Every ordinary positive input reaches 1.
2. There is a finite \(J\ge1\) such that, at every positive odd \(n\), **some single** \(1\le j\le J\) gives, with \(d=2^j\),
   \[
   (R(n),R(3n),R(5),R(15))=
   (R(n^d),R((3n)^d),R(5^d),R(15^d)).                              \tag{2}
   \]

For (2) implies (1), retain exactly the indices up to \(J\) with \(R(5^d)=R(15^d)=1\), using the finite positive trajectories from 5 and 15. The retained set is nonempty under (2). The first theorem for the corresponding pure powers gives a single odd cylinder on which \(C(n^d)=C((3n)^d)\) for every retained index. If some input fails to reach 1, the coloring \(R\) is nonconstant, hence some actual positive odd \(n\) on this cylinder has \(R(n)\ne R(3n)\). No retained exponent can then meet (2), and the omitted exponents already fail the last two coordinates. This contradiction proves (1). The reverse implication is immediate. If all pilots for a proposed finite list have already been verified to converge, only the first two coordinates need be tested.

The recurrence condition also permits exceptions numbering \(O(X/(\log X)^L)\) for **every** fixed \(L>0\) through \(X\), with the same finite \(J\), since the splits on the resulting fixed cylinder violate such a bound. Existing one-prime positive-proportion recurrence into a prescribed target at some bounded power controls one source and one label; it does not give (2) on directed splits. [Bounded prime/power recurrence](../explorer_b/ONE_PRIME_AND_A_DIFFERENT_DEGREE_POWER.md).

## Finite shifted observations of arbitrary positive degrees

Suppose instead that all constants \(b_i>0\) really converge, with positive \(A_i,d_i\), allowing odd degrees. Then the same quantitative obstruction to predicting \(f(n)\) from the joint vector holds without any hypotheses on \(P_i(5),P_i(15)\). One can supply the decoder also with \(v_2(n)\). Here the obstruction class has a fixed, generally large, positive valuation.

Write \(n=2^u v\) with \(u\) even and large. At date \(d_i u\) the \(i\)th polynomial endpoints are
\[
       w_i+A_i3^{a_i}w^{d_i},\qquad
       w_i+3^{d_i} A_i3^{a_i}w^{d_i},\qquad
       w=3^{u/2}v,\quad a_i=Q_{d_i u}(b_i)-d_i u/2.                  \tag{3}
\]
The integer \(w_i\in\{1,2\}\) and the integer \(a_i\) have stabilized for all sufficiently large even \(u\) because the raw dates in question are even. If \(a_i<0\), the coefficient is still a binary unit times \(A_i\), and (3) is integral on the actual inputs under consideration.

Freeze \(v=-5\) temporarily and let \(u/2\) vary. The closure of \(-5\cdot3^{u/2}\) is open in the odd binary units: modulo \(2^k\) for \(k\ge3\), 3 generates precisely the \(2^{k-2}\) units congruent to 1 or 3 modulo eight. Positive arbitrarily large exponents are dense in that closure. On each sufficiently small odd binary ball, \(w\mapsto w_i+A_i3^{a_i}w^{d_i}\) sends uniform measure to uniform measure on an open image ball. Indeed write \(w=c+2^r z\) with odd \(c\) and \(r>v_2(A_i d_i)\); the nonconstant Taylor polynomial divided by \(2^{r+v_2(A_i d_i)}\) has odd linear coefficient and even higher coefficients in \(\mathbb Z_2\), so it permutes each binary quotient. Thus that polynomial carries normalized Haar on the rotation closure to a measure absolutely continuous with respect to binary Haar. For each \(i\), (3) has the fixed affine relation \(V=3^{d_i}U+(1-3^{d_i})w_i\). The full-Haar open event of eventual counted fusion for this relation pulls back to a full-measure open set on the rotation closure. The finite intersection therefore contains a nonempty open cylinder attained by some sufficiently large even \(u\) with \(v=-5\).

Keep this \(u\) fixed. A sufficiently small binary class \(v\equiv-5\pmod{2^H}\) retains every finite fusion just obtained. The signed linear trajectories from \(n=-5\cdot2^u,3n=-15\cdot2^u\) are distinct at **every** common date, including the common prefix endpoint for the comparison theorem. Before date \(u\) their values differ by a factor of three; afterwards the disjoint signed forward orbits from \(-5,-15\) apply. Hence the two linear affine functions on this class differ. The directed cut theorem supplies positive lifts of both strict orientations, with the same quantitative decoder obstruction as before. All lifts have the same \(v_2(n)=v_2(3n)=u\). Signed quantities here select binary words; the conclusion about trajectories and color refers to positive lifts only.

This last theorem applies to any **fixed finite** family of such shifted laws. In contrast, on odd \(m\), \(C(m)=C(3m+1)\); thus reading \(3\cdot2^{-v_2(n)}n+1\) already gives the input component. The degree/constant hypotheses above do not include this valuation-dependent multiplication.

**Explicit finite witness.** The [integer replay](check_power_dictionaries.py) gives a single actual residue \(n=-5+2^{8192}(z+2^{1469}t)\), with fixed hexadecimal \(z\) in the script, for which the pairs of degrees \(2,4,8,16,32\) merge at respective raw dates \(8874,8439,8847,9427,9666\). The linear slopes remain distinct at depth 9661. The script checks whole-cylinder affine identities, their measured count offsets, every native positive polynomial trajectory at \(t=0\), and 540 prefix identities in the [fixed-base tower](FIXED_BASE_DYADIC_POWERS_AND_FERMAT_COFACTORS.md). These are exact finite Python checks in both normal and optimized execution. They do not run the asymptotic directed-cut argument.
