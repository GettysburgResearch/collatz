# Smaller terminating copies of every local native prefix

There are absolute \(\eta,\kappa,c,C>0\) with the following property. For every sufficiently large positive integer \(x\), every \((\log x)^{-\kappa}\le h\le1/4\), and every integer \(0\le m\le\eta\log x\), at least
\[
                    c\,h x/2^m                                             \tag{1}
\]
distinct ordinary sources \(y\in[(1-h)x,(1-h/2)x]\) have **all** of these properties.

* Their first \(m\) raw parity bits agree with those of \(x\).
* They reach 1 in at most \(C\log x\) raw steps.
* At every \(0\le i\le m\) their physical states obey
\[
 (1-h)T^i x\ \le\ T^i y\ <\ T^i x .
\]

The count has the order of the *entire* available initial dyadic progression in the short interval. One can prescribe **any** \(m\)-bit word in the count of terminating sources, with the same constants. The pointwise comparison to \(T^ix\) refers to the native word. Consequently any single physical orbit has these nearby terminating shadows at each sufficiently large state, without any hypothesis on its fate. Consecutively selected shadows need not be the same integer orbit.

The proof uses the restricted fixed-total Syracuse atom floor. The only use of a linear-forms theorem is a quantitative rotation estimate for a shrinking real window. The macroscopic-window version needs only irrationality of \(\log_2 3\).

## An inverse sampling estimate in a shrinking real interval

We use the following input as a written external result. There exist absolute \(F,\delta,c_0>0\) such that for large \(n\), \(|D-2n|\le\sqrt n\), \(0\le p\le\delta n\) and every unit residue \(r\bmod3^{n+p}\), at least
\[
 \frac{c_0\,2^D}{3^{n+p}\sqrt n}
\]
positive exponent words of grade \(n\) have raw clock \(D\), real offset \(0\le\beta_w\le F\), and \(\beta_w\equiv r\bmod3^{n+p}\). The congruence on the dyadic rational uses its invertible denominator. At a positive odd target \(z\), such an inverse word has source \(v=2^D(z-\beta_w)/3^n\) whenever \(v\) is integral, with all intermediate odd jumps then legal. If its initial \(i\) gaps have total \(S_i\), then \(\beta_i=\sum_{j\le i}3^{j-1}2^{-S_j}\le F\). See [Weaver and Wren, P48/v2, Lemma 7 and Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2) and its explicit [P202/v1, Input 2 in §2](https://rstation.ai/problems/collatz/papers/202/v1). We may increase \(F\) to assume \(F\ge1\).

Let \(V\) be large and \(\varepsilon\le 1/8\), with \(\varepsilon\ge c_1(\log V)^{-\kappa}\) for an arbitrary fixed \(c_1>0\). We claim that for every \(0\le p\le\eta_0\log V\) and residue \(a\bmod3^p\), the interval
\[
                          [V,(1+\varepsilon)V]                              \tag{2}
\]
contains \(\gg\varepsilon V/3^p\) distinct positive **odd** integers \(v\equiv a\bmod3^p\) reaching 1 by clock \(O(\log V)\). The constants in the count and clock are absolute. The onset may depend on \(c_1\). The requested residue \(a\) can be a nonunit, because it is the *source* of the inverse word.

Take \(U=\lceil M/\varepsilon\rceil\) with a sufficiently large absolute \(M\). The interval \((U,2U]\) contains \(\gg U\) odd ternary units \(y\) reaching 1 by clock \(O(\log(2U))\). For example, the macroscopic fixed-root ordinary precursor count with a prescribed source residue \(1\bmod3\) proves this from the same atom input, by using a single fixed nonperiodic odd parent of 1 and \(\asymp\sqrt{\log U}\) distinct retained depth rows. The construction for a common barrier and fixed relative width is given in [Critical clock edit populations, §1](CRITICAL_CLOCK_EDIT_POPULATIONS.md). For bounded \(U\) the onset is absorbed by taking \(M\) large. This input involves fixed target 1, and gives genuine positive odd precursors.

For every such \(y\) choose \(z=(2^e y-1)/3\) with \(e\) from a fixed finite range, so that \(z\) is an odd ternary unit, \(z\asymp U\) and \(z-F>6FU\). A sufficiently large fixed range of six consecutive exponents always supplies at least two unit-valued candidates. The last raw path from \(z\) to \(y\) passes through powers of two times \(y\) strictly above \(2U\). Increase \(M\) to ensure \(F/z\le\varepsilon/12\) for every root chosen.

For one fixed \(z\) put \(\alpha=\log_2 3\), \(n_*=\log_{4/3}(V/z)\). Here \(n_*\asymp\log V\). For \(n\) in a consecutive interval of length \(H\asymp\sqrt{\log V}\) centered at \(n_*\), seek an integer \(D\) for which
\[
        (1+\varepsilon/3)V\le z\,2^D/3^n\le(1+2\varepsilon/3)V.            \tag{3}
\]
The permitted fractional parts of \(\alpha n+\log_2(V/z)\) form one circle interval of length \(\asymp\varepsilon\). By taking the constant in the length of the \(n\)-interval small enough, every successful \(D\) satisfies \(|D-2n|\le\sqrt n\).

Here is a uniform count even as the interval shrinks. The linear forms theorem of Baker and Wüstholz gives absolute \(A\ge1,c_2>0\) with \(\|j\alpha\|\ge c_2j^{-A}\) for \(j\ge1\), by applying it to \(j\log3-\mathrm{round}(j\alpha)\log2\). This form is nonzero. The geometric-series bound for the \(j\)-th exponential sum and the Erdős–Turán discrepancy inequality with cutoff \(Q=\lfloor H^{1/(A+1)}\rfloor\) give discrepancy
\[
       O(Q^{-1}+H^{-1}\sum_{j\le Q}j^{A-1})
                         =O(H^{-1/(A+1)}).
\]
This is uniform in the initial phase. Choose \(0<\kappa<1/[2(A+1)]\). Then at least \(c_3\varepsilon H\) successes satisfy (3) for all large \(V\). [Baker and Wüstholz, *Logarithmic forms and group varieties*](https://doi.org/10.1515/crll.1993.442.19).

In each retained row prescribe
\[
             r\equiv z-3^n2^{-D}a\pmod{3^{n+p}} .
\]
This is a unit since \(z\) is a unit and \(n>0\). Taking \(\eta_0\) small ensures \(p\le\delta n\). The atom input produces \(\gg V/(U3^p\sqrt{\log V})\) ordinary sources \(v\equiv a\bmod3^p\) in (2). The source is odd by the last odd inverse. The lower endpoint follows from \((1+\varepsilon/3)(1-F/z)>1\), using \(F/z\le\varepsilon/12\). Forward determinism recovers the entire word up to the indicated odd visit.

For every retained word and every positive intermediate odd depth \(i\), we have \(2^{S_i}/3^i\ge1/(3F)\) from the last offset summand. Its intermediate odd state is therefore at least \((z-F)/(3F)>2U\). Intermediate raw even states are positive multiples of the next odd forward state and stay above \(2U\) as well. In consequence each output has its **first** entrance into \([1,2U]\) at the chosen \(y\), and that entrance is at raw clock \(D+e\) and odd grade \(n+1\). Different \(y\)'s therefore give disjoint outputs. Different retained \(n\)'s for a fixed \(y\) have different first-entry odd grades and also give distinct outputs. Summing first over the \(\gg\varepsilon\sqrt{\log V}\) retained rows, then over \(\gg U\) physical roots \(y\), proves the claim with the full density scale \(\varepsilon V/3^p\). Using a single anchor would lose the factor \(U\). Appending the true \(O(\log(2U))\) remaining path from \(y\) proves the clock bound.

## Pullback along the exact native or prescribed word

Write \(p\) for the grade and \(g=3^p/2^m\) for the gain of the prescribed word. Its affine endpoint from a source \(y\) is \(v=g(y+B)\), where \(B\) is a nonnegative dyadic-power sum divided by \(3^p\). Explicitly \(B=\sum_{j=1}^p2^{i_j}/3^j\), using zero-based positions \(i_1<\cdots<i_p\). In particular \(B\le 2^m\). Its legal endpoint class is the single residue \(a=gB\bmod3^p\), with dyadic denominators interpreted modulo \(3^p\). Indeed the inverse source is \((2^m v-3^p B)/3^p\), and if integral it follows the prescribed branches in forward order, by successive reduction modulo two. A positive comparison endpoint reached from a signed integral source automatically gives a positive source.

The affine image of the desired physical interval is
\[
 \big[g((1-h)x+B),\ g((1-h/2)x+B)\big]=[V,(1+\varepsilon)V]
\]
with \(\varepsilon=(h/2)x/((1-h)x+B)\asymp h\) and \(\varepsilon\le1/6\) for \(h\le1/4\). Subdivide once, keeping a constant fraction, if necessary to use \(\varepsilon\le1/8\). For \(m\le\eta\log x\) with sufficiently small \(\eta>0\), \(2^m\le x^{1/2}\), \(V\) is between two fixed positive powers of \(x\), and \(p\le m\le\eta_0\log V\). Thus (2) gives
\[
                \gg\varepsilon V/3^p\asymp h x/2^m
\]
different legal endpoints in the prescribed class, each with an actual path to 1 in \(O(\log x)\) steps. Pulling back the word gives (1), with \(m\) additional steps. At a native prefix of grade \(p_i\),
\[
    T^i x-T^i y=3^{p_i}2^{-i}(x-y)>0,\qquad
    T^i x\ge3^{p_i}2^{-i}x.
\]
This proves the physical comparison at every step of the prefix.

## A single terminating shadow across both sides of a given cut

Fix a genuine positive trajectory segment and an interior native state \(u\). Let the chosen portion *before* this cut have any raw length \(s\) and \(k\) odd departures, and let the chosen portion *after* it consist of \(m\) raw steps. For \(k+m\le\eta\log u\), with a smaller absolute \(\eta\) if needed, there are
\[
                       \gg\frac{hu}{3^k2^m}
\]
distinct positive standard states \(c\in[(1-h)u,(1-h/2)u]\) at the same cut that extend legally along the **entire** prescribed native segment in both directions, using its exact parity bits. Their clocks to 1 from the cut are \(O(\log u)\). This gives one ordinary terminating path across each two-sided window, even if the two raw lengths are very different.

Indeed, request the joint class \(c\equiv u\pmod{2^m3^k}\). If the native forward side has grade \(p\) and endpoint \(v_0\), the corresponding affine output class is \(v\equiv v_0\pmod{3^{p+k}}\). The same sampling argument at this precision, followed by affine pullback, gives the displayed count. Congruence modulo \(2^m\) supplies the forward half. Congruence modulo \(3^k\) supplies the left half by actual ordinary inverse steps: before each odd inverse, the previous differences still have at least one factor three. All inverse moves from a positive admissible state are positive. The starting state of the complete shadow reaches 1 within \(s+O(\log u)\) raw steps.

Every aligned state of the two-sided shadow is strictly smaller than its native counterpart. On the forward side the relative difference is at most \(h\) as above. On the backward side, at a state \(a\) reaching \(u\) with forward homogeneous gain \(g\), the physical difference is exactly \((u-c)/g\). Thus its fraction of \(a\) is at most \(hC(a,u)\), where \(C(a,u)=u/(ga)\) is the product of \(1+1/(3v)\) on the actual odd departures. On a simple segment this is bounded by an absolute constant times \(h\), using the uniform simple-segment reciprocal bound or its elementary octave proof. [Elementary ordinary correction bound](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md).

## Fixed-source interface still missing

A full prescribed native prefix of grade \(p\) consumes \(p\) ternary digits of its comparison endpoint. The above mass bound makes that affordable when \(m\) is at most a small multiple of \(\log x\). For fixed \(x\) and growing \(m\), an unchanged full prefix would force the smaller comparator source to equal \(x\) modulo \(2^m\), impossible when \(2^m>x\). Sparse interior edits would have to join later local copies into one actual trajectory with a single terminal 1. The present positive supply does not prove such a joining rule.

The small-source visitors in [P207/v1, §3](https://rstation.ai/problems/collatz/papers/207/v1) arrive at a copied forward endpoint within a prescribed deadline. Here the positive ancestors are constructed to reach 1 while following an arbitrary supplied local prefix and lying in a shrinking physical interval below its start. The arithmetic floor and first-entry disjointness method are prior inputs. This note gives a written deduction, not a new formalization of those inputs.
