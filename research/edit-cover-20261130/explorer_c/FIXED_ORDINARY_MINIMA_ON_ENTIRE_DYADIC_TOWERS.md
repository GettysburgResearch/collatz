# Fixed ordinary minima on entire dyadic towers

Suppose a positive forward component escapes. Use its homogeneous height \(H(x)\), bounded by \(x\le H(x)\le Kx\), and signed coordinates \(H(x)=h_*2^{p(x)}3^{g(x)}\). Equal heights in this component are exactly equal-clock, equal-odd-count common-future classes. Put \(F(x)=x/H(x)\). Write \(U\) for the odd map and \(e(u)=v_2(3u+1)\). Then
\[
   F(2x)=F(x),\qquad F(Uu)-F(u)=1/(3H(u)),\qquad g(Uu)=g(u)+1 .
\]
Each odd successor is a ternary unit. Every odd ternary unit admits an odd unit inverse \(I_e(z)=(2^e z-1)/3\) with \(1\le e\le4\). [Height and counted-class definitions](../explorer_a/DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md).

**Written theorem.** Each signed integer grade \(g\) has a unique positive odd source \(a_g\) minimizing \(F\) over its odd sources. For every integer \(j\ge0\), \(2^j a_g\) is the smallest ordinary member of its counted class. The minimum is isolated even after allowing all dyadic excesses. The same assertions hold with odd parts restricted to ternary units, with a possibly different minimizer \(u_g\).

The unit minima \(f_g=F(u_g)\) strictly increase, and their physical representatives satisfy the integer comparison
\[
      0 < 2^{p(u_g)-p(u_{g+1})}u_{g+1}-3u_g \le 1 .                 \tag{1}
\]
Every transition with nonincreasing binary exponent is an actual native odd edge with at most four divisions. At an upward binary-exponent jump of size \(b\ge1\), the next unit minimizer is \(3\cdot2^b u_g+c\), for an odd integer \(1\le c<2^b\), and \(2^b(3u_g+1)\) is a larger even counted sibling. The minimizers have uniformly bounded excess in the fast alternative of the [grade dichotomy](DEEP_INVERSE_CLOCKS_OR_NARROW_ORDINARY_SLICES.md).

The first bounded-state collapse in normalized dyadic slices was observed by Explorer B under a bounded-width hypothesis. The positive real packing tail below gives the relevant compactness on *every* escaping component. Explorer B also independently derived the unit-minimum gap. The normalized inverse offset here is optimized over arbitrary raw clocks at a fixed odd depth. Weaver's [Paper 1 v3](https://rstation.ai/problems/collatz/papers/1) proves degree and minimum-source rigidity on specified finite words, including words in the letters one and two without consecutive twos.

## Uniformity in the future grade

Let \(h_i\) be the least represented height at grade \(i\). Bounded height sublevels contain only finitely many positive integers, so \(L_g=\inf_{i\ge g}h_i\to\infty\) as \(g\to+\infty\). A trajectory starting at grade \(g\) lies entirely above \(L_g/K\). The simple positive path estimate gives a function \(\epsilon(M)\to0\) bounding the reciprocal sum of all odd inputs of every simple path that stays above \(M\). Indeed the contribution of the octave \([2^k,2^{k+1})\) is at most \((k+4r^k)2^{-k}\) for an absolute \(r<2\); sum its tail. The product expression for \(F\) gives \(-\log F(x)\le\epsilon(L_g/K)/3\). Hence
\[
               \inf_{x:\,g(x)\ge g}F(x)\longrightarrow1.             \tag{2}
\]
At each individual positive member, \(F(x)<1\) because a future odd departure gives a strictly positive correction. [Elementary positive octave packing and multiplicative correction](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md).

## Compact sets of realized values

Let \(V_g\) be the odd units of grade \(g\), and let \(O_g\) contain all its positive odd sources. Both are nonempty. Denote their sets of \(F\)-values by \(F(V_g)\) and \(F(O_g)\). For either choice of \(S_g=V_g\) or \(O_g\), the set of accumulation points in the real line is exactly
\[
                   \{1\}\ \cup\ \bigcup_{k\ge1} F(V_{g+k}).          \tag{3}
\]
Here an accumulation point uses a sequence of pairwise distinct values.

Indeed, two odd numbers of grade \(g\) with identical \(F\) would differ by a power of two, hence are equal. Start with a sequence of distinct values tending to \(f<1\). Its distinct ordinary sources have heights tending to infinity, by bounded height sublevels. Choose \(k\) by (2) so all values at grade \(g+k\) exceed \((1+f)/2\). Telescoping the \(k\) positive increments forces some height at one of the first \(k\) odd sources of each sufficiently late trajectory to be bounded, uniformly in the sequence. Let \(i\) be the smallest such date admitting a bounded-height subsequence. The initial date is impossible. Pass to a subsequence on which the state at date \(i\) is a fixed positive odd ternary unit \(z\). Each of the earlier heights tends to infinity, by minimality of \(i\), so telescoping gives \(F(z)=f\).

Conversely fix \(z\in V_{g+k}\), \(k\ge1\). At the first reverse odd step take arbitrarily large exponents giving unit parents, then extend by \(k-1\) further unit parents with exponents at most four. Every nonterminal state of these fixed-depth paths tends to infinity; their heights do as well. Telescoping shows that their outer values approach \(F(z)\) strictly from below. They admit a subsequence of pairwise distinct values. Finally let \(k\to\infty\) and approximate one such \(F(z)\) for each grade, using (2), to obtain the accumulation value one.

No value at grade \(g\) can equal a higher unit value. If \(F(x)=F(z)\) and \(g(z)=g(x)+k\), \(k\ge1\), then \(z=2^v3^k x\) for an integer \(v\), impossible by ternary divisibility. Thus each point in \(F(O_g)\) is isolated. A sequence from the higher unit layers either has grades tending to infinity along a subsequence, with limit one by (2), or has a fixed-grade subsequence, to which (3) applies again. Hence closing the union introduces no return to an earlier layer. If \(P_g=\overline{F(V_g)}\), equation (3) gives the exact derived set \(P_g'=P_{g+1}\), and \(\bigcap_{k\ge0}P_{g+k}=\{1\}\) by (2).

The infimum for either set is strictly less than one. If it were not attained, (3) would realize it as \(F(z)\) at a higher unit grade. A genuine finite chain of unit parents back to grade \(g\) has a strictly smaller starting value, a contradiction. Uniqueness follows from oddness; isolation provides a positive gap to all the other odd values at that grade. Removing initial powers of two preserves \(F\). For a member \(y\) of the class at \(2^j H(a_g)\), the minimum property gives \(y\ge2^j a_g\), with the asserted ordinary minimizer actually present.

More generally, for *every* positive odd \(x\) in the component there exists \(\delta_x>0\) such that the only counted sibling of \(2^j x\) in \((2^j(x-\delta_x),2^j(x+\delta_x))\) is \(2^j x\) itself, simultaneously for all \(j\ge0\). For a distinct sibling, the odd part has a different isolated \(F\)-value. Multiplication by its known height \(2^j H(x)\) turns the normalized gap into this physical gap.

## Actual inverse words at the protected source

For a positive odd terminal \(z\) and an actual inverse word \(w=(e_1,\ldots,e_q)\) in outward order, put \(E_i=e_1+\cdots+e_i\), \(E=E_q\) and
\[
                    \beta_w=\sum_{i=1}^q 3^{i-1}2^{-E_i}.
\]
Its odd source is \(2^E3^{-q}(z-\beta_w)\), and its ratio \(F\) is \((z-\beta_w)/H(z)\). Therefore at \(z=U^q a_g\), for every \(q\ge1\), the actual reversed word from \(a_g\) uniquely maximizes \(\beta_w\) among *all* legal positive words of that odd depth. The raw length is unrestricted. The unit version restricts outer sources to units. In particular \(e(a_g)\le2\): if \(e\ge3\), the smaller exponent \(e-2\) gives a legal odd parent with a larger depth-one offset. Likewise \(e(u_g)\le4\), using a shortest unit parent.

For every \(j\ge1\), the starts \(2^j a_g-1\) and \(2^j a_g\) have no counted fusion. After \(j\) raw steps their values are \(3^j a_g-1\) and \(a_g\), at accumulated grades \(j\) and zero respectively. This yields the same nonfusion statement for the oriented affine pair with its stated count offset. It is a conclusion about a single fixed ordinary source at all the exponents \(j\).

## Transition and fast excess

The genuine unit successor of \(u_g\) supplies the upper bound
\[
 f_{g+1}-f_g \le \frac1{3H(u_g)} .
\]
Conversely a smallest-exponent unit parent of \(u_{g+1}\) gives
\[
                    f_{g+1}-f_g\ge\frac1{16H(u_{g+1})}>0.
\]
Multiply by \(3H(u_g)\) to obtain (1). For \(D=p(u_g)-p(u_{g+1})\ge0\), the strict positive integer on the left must be one. Its odd endpoints force \(D\ge1\) and identify \(D=e(u_g)\). For \(D=-b<0\), clearing the denominator gives the proposed short interval for the odd number \(c\). The even source \(2^b(3u_g+1)\) has the same height as \(u_{g+1}\) and belongs to its positive component, so the asserted comparison is an actual counted sibling.

Assume the uniform growth alternative \(h_{g+k}\ge c_0 e^{\lambda k} h_g\) at high grades. The [grade dichotomy](DEEP_INVERSE_CLOCKS_OR_NARROW_ORDINARY_SLICES.md) gives \(1-F(y)\le B/h_i\) throughout grade \(i\), and a unit of height at most \(4h_i\). That unit has loss \(1-F>1/(12h_i)\) by its first odd toll. Thus the loss of either minimizer \(v_g=a_g,u_g\) exceeds \(1/(12h_g)\). Choose a fixed \(k\) making \((B/c_0)e^{-\lambda k}\le1/24\). Along \(z_i=U^i v_g\), the loss by date \(k\) is at most \(1/(24h_g)\). The first \(k\) tolls sum to at least \(1/(24h_g)\), so some \(0\le i<k\) satisfies \(H(z_i)\le8k h_g\).

A minimizer cannot fall arbitrarily far in this bounded horizon. For \(i\ge1\) compare its prefix with an \(i\)-step unit inverse from \(z_i\) whose first reverse exponent is at most four. That path gives a grade-\(g\) competitor with loss relative to \(F(z_i)\) at least \(1/(16H(z_i))\). The native loss is maximal. Thus with \(A_i=H(v_g)/H(z_i)\),
\[
        A_0=1,\qquad A_i\le(16/3)\sum_{j<i}A_j\le(1+16/3)^i .
\]
The preceding bounded future state gives \(H(v_g)\le 8k(19/3)^k h_g\). This proves the uniform bound on both minimizers' dyadic excess.

**Scope.** The results select actual positive sources and optimize over all inverse clocks and all dyadic lifts at once. The alternatives in (1) still include infinite native runs and upward jumps of the binary exponent. No argument here supplies a smaller counted sibling on a protected tower or excludes the hypothetical component.
