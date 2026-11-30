# Fixed drive domains and the limits of a uniform grammar

**Proposed written refinements** of [the rational-base drive theorem](RATIONAL_BASE_DRIVE_LANGUAGE.md). Use least-significant-first rational-base words, \(\beta=3/2\), \(D\) their set of finite values, \(Jz=(3z+1)/2\), \(Hz=z/2\).

The original three-state carry computation and its integer infinite-drive reconstruction are due to [PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/RATIONAL_BASE_CARRIES.md). [PR222’s finite bridges](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/FINITE_CHARGED_BRIDGES.md) include the scalar output identity in (1) for all real anchors and an exact acceptance test for the small integer in a projected congruence. [PR223](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/RATIONAL_BASE_CARRY_FRONT.md) gives a two-date extinction law on honest sources. The full input domain on represented dyadics is made explicit here, followed by a separate uniform-grammar obstruction.

## The whole domain of an individual drive

Any prescribed drive \(w\), with \(j\) letters \(J\) and \(h\) letters \(H\), has one integer \(m_w\) and one low digit word \(p_w\) of length \(j\), such that its full admissible input set and output are
\[
 \operatorname{Dom}(w)=m_w+2^hD,\qquad
 F_w(m_w+2^hd)=V(p_w)+\beta^j d\quad(d\in D).                 \tag{1}
\]
The output digits are \(p_w\) followed by the digits of \(d\). Each inserted low digit contributes one place to the reserved low prefix. On a half scan, process this entire prefix from initial carry zero and record its final carry \(r_i\). This is a purely word-dependent digit in \(\{0,1,2\}\). Its low output supplies the updated prefix; its high suffix starts scanning at carry \(r_i\). Put \(m_w=\sum_{i=1}^h 2^{i-1}r_i\). The finite-input carry identity proves necessity and the displayed output.

Conversely, at every prefix of a drive starting at \(z=m_w+2^h d\) the prescribed image of its initial high suffix is
\[
 v_k=\sum_{i=k+1}^h2^{i-1-k}r_i+2^{h-k}d\in D ,
\]
where \(k\) halves have occurred. When reading the next half, its high-suffix carry \(r_{k+1}\) gives \(v_k=r_{k+1}+2v_{k+1}\). Scanning the finite expansion of \(v_k\) in this initial carry therefore terminates successfully and returns \(v_{k+1}\). To justify this direct use of the table, the unique possible output low digit is obtained from \(2b\equiv a-2r \pmod3\); subtract it, divide by \(\beta\), and continue on the putative output \(v_{k+1}\). A negative terminal residual would preclude its finite representation, and the positive output cannot require additional high digits after the input ends since \(v_{k+1}\le v_k/2\) and any residual then equals \(-r_{\mathrm{end}}/2\). This proves (1). In particular \(0\le m_w<2^{h+1}\) and every finite script attains this least nonnegative admissible input.

On integer inputs, (1) gives the translate \(m_w+S_h\) of the geometric numerical semigroup defined in the companion note, for \(h\ge1\). In particular \(n\in\operatorname{Dom}(w)\) with \(2^{h-1}>n\) occurs exactly when \(m_w=n\). At that point (1) says the output consists entirely of the newly generated low word. Its value can still be an arbitrarily large ordinary integer as the drive varies. Zero carry into the original suffix after its erasure is not a finite-memory condition on the new low word.

## A source-uniform rational-base language already fails for consecutive halves

Use the binary-source obstruction from the companion note when the input is the ordinary binary spelling of \(n\). Here the input itself is a rational-base word, and all nonzero finite words, including noninteger values, belong to the semantics. Even the elementary two-part language
\[
 \mathcal H=\{u\# H^k: V(u)>0,\quad V(u)/2^k\in D\}             \tag{2}
\]
is not context-free. More strongly, every context-free sublanguage of \(\mathcal H\) has bounded \(k\). The same conclusion holds for the number of \(H\)'s in a context-free sublanguage of the joint arbitrary-drive relation if all its starting values are nonintegers.

For three fixed digit words \(a,b,c\) with \(|b|>0\), the value \(x_i=V(ab^i c)\) has the exact form \(A\beta^{i|b|}+B\) with fixed rational \(A,B\), by summing a geometric progression. If \(A\ne0\), positivity forces \(A>0\) at large \(i\). Its exact dyadic denominator exponent is \(s_i=i|b|-v_2(A)\) at large \(i\), since the growing term has strictly smaller two-adic valuation than the fixed term (also if \(B=0\)). Hence \(x_i/\beta^{s_i}=O_{a,b,c}(1)\). The uniform upper budget for arbitrary placements from a noninteger in the companion note bounds all attainable half counts from these seeds. If \(A=0\), the positive value is constant. Its number of possible consecutive halves is finite since its real halves eventually fall below \(1/2\); for a fixed noninteger all drive half counts are bounded as well.

In a hypothetical context-free sublanguage with unbounded half counts, use Ogden's lemma and mark all the \(H\)'s in the drive of an accepted pair with sufficiently many such letters. Pumping the two specified factors produces accepted pairs at every repetition count and makes the number of half moves tend to infinity. Neither factor can contain the unique separator. At least one lies in the drive, as required by the marking. The other either also lies in the drive, leaving the positive seed fixed, or gives the single-block family \(ab^ic\) of the preceding paragraph. Both possibilities contradict the respective bounds. Finally (2) has unbounded \(k\), as witnessed by the actual integer input \(2^k\). This proves the statement. Ogden's lemma is the standard marked context-free pumping lemma, for example [Gallier's proof, Theorem 7.15](https://www.cis.upenn.edu/~cis5110/notes/tcbook-lang.pdf).

This rules out a context-free machine for the full joint relation on all digit words. A recognizer that is promised an integer seed and allowed arbitrary answers off that promise need not recognize a sublanguage of (2). The argument gives no exclusion for that different formulation.
