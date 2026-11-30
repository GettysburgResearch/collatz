# Ordinary least periods in every translated interval

**SOURCE-QUALIFIED written theorem.** Let \(\mathcal P\) be the set of **distinct least shortcut periods** of positive integer Collatz cycles, including the period two of \(1,2\). Let \(\alpha=\log2/\log3\) and \(H=h_2(\alpha)=0.9499555\ldots\), with binary entropy in bits. For every \(\varepsilon>0\), uniformly for integers \(M\ge0,K\ge1\),
\[
 \#(\mathcal P\cap(M,M+K])\ll_\varepsilon (K+1)^{2H/(1+3H)+\varepsilon},
 \qquad 2H/(1+3H)=0.49350049\ldots .                                  \tag{1}
\]
The exponent imports the externally proved ordinary irrationality bound \(\mu(\alpha)\le3\). The qualitative assertions below use only irrationality. The estimate excludes every word at the other lengths. It counts a length once even if several cycles share it. A finite set containing any fixed additional length obeys the same asymptotics.

## Fractional powers of the total gap

For every cycle \(C\), write \(s_C,k_C\) for its least raw period and the number of odd departures in one such lap, and put \(\delta_C=s_C\log2-k_C\log3\). Then
\[
                 \sum_C\delta_C^\sigma<\infty\qquad(H<\sigma\le1).       \tag{2}
\]
The positive term for the standard cycle is included. Paper 217 already proves a sharp numerical upper bound for the sum with \(\sigma=1\) over nonstandard cycles, subject to its stated verification floor and finite computation. Its tail proof uses a sorted-product argument for the union, and its period corollary excludes a fixed set of density about 97.8%. We need only the analytic tail, optimized at an arbitrary qualitative floor and applied to powers strictly below one. Paper 145 separately counts periods and cycles with stronger exponents under restrictions on the canonical height or defects. [Paper 217, theorem and tail argument](https://rstation.ai/problems/collatz/papers/217/v1) · [Paper 145, §§9–11](https://rstation.ai/problems/collatz/papers/145)

Fix \(F\) large and omit the cycles meeting \([1,F]\). This omits finitely many finite orbits, because each meets a different integer from those on every other cycle. Write \(A\) for the union of all remaining cycles. A fixed shortcut iterate is injective on \(A\) and preserves \(A\). If \(S=A\cap[1,2^L)\), its states are the \(|S|\) smallest elements of \(A\). Hence \(\prod_{x\in S} T^L(x)\ge\prod_{x\in S}x\). On each path, with \(k_L(x)\) its odd count,
\[
 \log(T^L(x)/x)\le k_L(x)\log3-L\log2+L/(3F).
\]
Therefore the mean of \(k_L\) over nonempty \(S\) is at least \(t_FL\) for \(t_F=\alpha-1/(3F\log3)\). Distinct \(x\in S\) have distinct length-\(L\) parity words by the ordinary binary residue bijection. With \(R=t_F/(1-t_F)>1\), geometric mean bounded by arithmetic mean gives
\[
 |S|R^{t_FL}\le\sum_{x\in S}R^{k_L(x)}\le(1+R)^L,
 \qquad |S|\le 2^{h_2(t_F)L}.
\]
Choose \(F\) so that \(h_2(t_F)<\sigma\), possible by continuity. Summing on dyadic height intervals gives \(\sum_{x\in A}x^{-\sigma}<\infty\). Restore the finitely many omitted finite cycles. The cycle product is
\[
 \delta_C=\sum_{x\in C,\ x\ \mathrm{odd}}\log(1+1/(3x))>0.
\]
Since \((\sum a_i)^\sigma\le\sum a_i^\sigma\) for nonnegative terms and \(0<\sigma\le1\), disjointness of the cycles proves (2). This proof does not import the computational verification below \(2^{71}\) or the numerical certificate of Paper 217.

For each \(s\in\mathcal P\), its smallest possible positive gap \((\log3)\{s\alpha\}\) is at most the gap of any cycle at that length. Selecting one cycle at each distinct length therefore gives
\[
               C_\sigma:=\sum_{s\in\mathcal P}\{s\alpha\}^\sigma<\infty. \tag{3}
\]
For each fixed positive difference \(h\), the number of pairs \(s,s+h\in\mathcal P\) is finite. Indeed one of the two fractional parts is at least \(\|h\alpha\|/2>0\), and a given \(s\) belongs to at most two such pairs. Thus if there are infinitely many distinct periods, consecutive members eventually differ by more than any fixed number. This alone implies zero upper Banach density.

## Inequality at two consecutive convergent denominators

Write \(b=\sigma/(1+\sigma)\). Let \(q\le K<q'\) be successive continued-fraction denominators of \(\alpha\), treating the bounded initial scales separately. In any block of \(q\) consecutive integers, the distinct phases \(\{n\alpha\}\) have mutual circle distance at least \(1/(2q)\). Indeed for \(0<r<q\), continued-fraction best approximation bounds \(\|r\alpha\|\) below by the error at the previous denominator, which is greater than \(1/(q+q_{\rm prev})\). This is unchanged on translating the block. The same fact at \(q'\) applies to any block of at most \(q'\) consecutive integers.

By (3), at most \(C_\sigma t^{-\sigma}\) distinct periods have \(\{s\alpha\}\ge t\). Divide a length-\(K\) search interval into at most \(1+K/q\) blocks of length at most \(q\). Each contains at most \(1+2qt\) phases in \([0,t)\). With \(t=K^{-1/(1+\sigma)}\), this bounds the count by \(O_\sigma(K^b+K/q)\), since \(q\le K\). Instead regard the entire interval as belonging to one \(q'\)-block, take \(t=(q')^{-1/(1+\sigma)}\), and obtain \(O_\sigma((q')^b)\). In particular
\[
 \#(\mathcal P\cap(M,M+K])\ll_\sigma \min\{K^b+K/q,(q')^b\}.             \tag{4}
\]
For every convergent denominator \(K\) the bound is \(O_\sigma(K^b)\), uniformly across translations, with no quantitative irrationality input.

If \(q'\ll q^\nu\) for each successive pair, (4) yields a power with exponent \(\max\{b,\nu b/(1+\nu b)\}\). In fact \(\min\{K/q,q^{\nu b}\}\le K^{\nu b/(1+\nu b)}\) by splitting at \(q=K^{1/(1+\nu b)}\). Chudnovsky's Theorem 11.1 gives \(\mu(\log2/\log3)\le3\) in the ordinary real rational-approximation convention. Combined with \(|\alpha-p/q|<1/(q q')\), this allows every \(\nu>2\), with a constant depending on \(\nu\). Take \(\sigma\downarrow H\), \(\nu\downarrow2\), absorbing parameter changes in \(\varepsilon\); at the limits \(2b/(1+2b)>b\) since \(b<1/2\). This proves (1). The author reports a Lean endpoint; it was not locally compiled in this pass. The period estimate is a written application of the stated outside theorem and its onset is not evaluated here. [Chudnovsky, arXiv:2610.28079v1, Theorem 11.1 and Appendix A](https://arxiv.org/html/2610.28079v1#S11.Thm11.1)

As a bound on actual possible periods, (1) does not require uniformity over fixed-weight words or the [cycle-numerator gcd law](WHOLE_DETERMINANT_GCD_LAW.md). An individual ordinary cycle, however long, gives one term in (3). Taking powers gives return times and preserves that same least period. Two different rotations of a cycle share a least period, and splicing them generally changes the denominator. The prior rotation-splice theorem proves that any nonconstant splice of rotations of a sufficiently long positive ordinary lap already has exponential reduced denominator in the parent length. Thus neither repetitions nor these mixed closed laps force many distinct ordinary periods from one hypothesized period. [Prior rotation-splice theorem](https://github.com/GettysburgResearch/collatz/blob/8fa84e754ff8e2859f245728ac31fa681fe6751c/research/astra-reciprocal-rigidity-20261127/cycles/phase9/ROTATION_SPLICES.md)
