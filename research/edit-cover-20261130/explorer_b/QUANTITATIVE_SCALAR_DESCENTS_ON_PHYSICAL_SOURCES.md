# Strong scalar savings at ordinary positive sources

Write `T` for the shortcut map and `q_t` for its odd count through clock `t`. A scalar comparison at a positive odd source `n` is a positive integer `v` reaching the same state at the same shortcut clock, with `r=q_t(n)−q_t(v)≥0` and `3∤v` if `r>0`. Its normalized saving is
\[
                       n-v/3^r .
\]
All comparisons below have genuine positive starts. Logarithms bearing a subscript two use that base.

## A power saving in the number missing a polynomial normalized gain

**Theorem 1.** For every \(0\le\gamma<D_0=1-\tfrac12\log_2 3\), there is \(\delta_\gamma>0\) such that all but \(O_\gamma(X^{1-\delta_\gamma})\) odd starts \(n\) in *any interval of \(X\) consecutive positive integers* have a scalar comparison of normalized saving strictly greater than \(\lfloor X^\gamma\rfloor\). Its actual meeting is at a positive native odd date of raw length at most \(L=\lfloor\log_2 X\rfloor\). It can also be completed to an equal-grade smaller comparison at a common padded date of at most \(5L\), with normalized saving greater than the same threshold after removing the common dyadic scaling. This theorem is elementary once the finite optimizer and parity bijection are in place.

Fix an integer \(d\ge0\). For a forward odd-gap word \(w\) with grade \(j\ge1\) and total raw clock \(A\), let \(b_w\) be its reversed inverse offset. Its endpoint has one admissible unit residue modulo \(3^j\). Write \(B\) for the maximum over all grade-\(j\) words at that residue. Define
\[
                    \Delta_w=2^A3^{-j}(B-b_w).
\]
It depends only on the word. At a fixed positive odd representative \(z_0\) of the residue, all legal words are actual positive inverse paths. If the maximizing word has outer source \(y_*\) and clock \(S_*\), every word with \(\Delta_w\le d\) and clock \(A\) has its ordinary outer source in
\[
               [2^{A-S_*}y_*,\ 2^{A-S_*}y_*+d].
\]
At the fixed grade, different words have different physical sources by forward determinism. There are at most \(d+1\) such words per pair of residue and clock. The normalized optimizer's existence and legality on each entire terminal class are given in the [finite optimizer](../coordinator/EXACT_NORMALIZED_OFFSET_OPTIMIZER.md).

If \(\Delta_w>d\) on the actual prefix of \(n\) ending at \(z\), put \(b'=z-3^j2^{-A}(n-d)\). The maximizing path crosses \(b'\) strictly. The crossing argument in [Linear native clocks, Theorems 1 and 2](LINEAR_CLOCK_OFFSET_WITNESSES.md) applies to
\[
 D_i=y_i-2^{E_i-A}3^{j-i}(n-d),\qquad D_{i+1}=(2^{e_{i+1}}D_i-1)/3 .
\]
Here \(y_i\) and \(E_i\) are the actual inverse state and clock. Initially \(D_0=b'\ge0\); at the first negative index \(i\), dyadicity gives \(-1/3<D_i<0\) and \(E_i\le A-2\). With \(r=j-i\) the positive integer \(v=2^{A-E_i}y_i\) satisfies \(v<3^r(n-d)\). It reaches \(z\) at raw time \(A\) with odd grade \(i\). For \(r>0\) the original maximizing word continues from \(y_i\), so \(y_i\) is a unit. Complete the remaining \(r\) gaps with legal unit exponents at most four and pad the shorter path by initial even steps. The complete offset is still larger than \(b'\); the common clock is at most \(5A\). If \(n\le d\) a crossing is impossible by the positive-source inequality just obtained.

For the count, an odd start giving a length-\(L\) parity word with \(k\ge2\) ones specifies \(j=k-1\) complete odd gaps through the last odd input. Their clock is at most \(L\). The final parity suffix is one followed by zeroes and is determined by the complete gaps and \(L\). The number of words whose complete prefix has \(\Delta_w\le d\) is at most
\[
               \min\left\{\binom Lk,\ (L+1)(d+1)3^k\right\}.
\]
The same loose bound includes the single word with only one odd departure. Take \(d=\lfloor X^\gamma\rfloor\) and choose \(1/2<\sigma<(1-\gamma)/\log_2 3\). The portion with \(k\le\sigma L\) has exponential rate at most \(\gamma+\sigma\log_2 3<1\); the remainder has rate at most \(H_2(\sigma)<1\). The polynomial factors can be absorbed by taking a smaller positive saving in the exponent. Each parity word accounts for at most two ordinary starts in any such interval, independently of its left endpoint. This proves the theorem.

## Counted joining after a rounded homogeneous descent

The next estimate gives control of the *particular* companion. For \(n\in[X,2X)\), choose an integer raw length \(0\le t\le(1-\varepsilon)\log_2X\), let \(p=q_t(n)\), and form
\[
      m=\lfloor 3^p2^{-t}n\rfloor-d .
\]
Take \(d=1\), except use \(d=2\) when \(p>0\) and the first choice gives a multiple of three. For all large \(X\) every \(m\) is positive, since \(3^p2^{-t}n\ge X^\varepsilon\).

**Theorem 2.** Outside \(O_\varepsilon(X/\sqrt{\log X})\) sources there is a common residual clock \(s\le\lceil\log_2X\rceil\) with
\[
       T^{t+s}n=T^s m,\qquad q_{t+s}(n)=p+q_s(m).
\]
The comparison \(v=2^t m\) therefore has debt exactly \(p\) and saving greater than or equal to \(2^t/3^p\). The estimate holds uniformly in the selected \(t\), including a length proportional to \(\log X\). It also holds for relative sampling on odd starts after multiplying the all-start exception bound by two. For example, when \(t=\lfloor\alpha\log_2X\rfloor\) with fixed \(0<\alpha<1\), on a density-one set \(p=t/2+o(t)\), \(m=X^{1-\alpha D_0+o(1)}\), and the normalized saving is at least \(X^{\alpha D_0-o(1)}\). The positive *unscaled* saving \(3^pn-v\) is at least \(2^t\).

Split \(n=n_0+2^t u\), \(0\le n_0<2^t\). Its parity word and \(p\) are fixed on the class. Write \(E_w=T^t n-3^p2^{-t}n\) for the forward affine addition. The two states to compare have the same odd slope in \(u\),
\[
                 T^t n=3^pu+a,\qquad m=3^pu+b,
                 \qquad 1\le a-b\le E_w+3.
\]
The adjustment \(d\) is constant on this progression because \(3\mid 3^p\) when \(p>0\). The interval of parameters has length \(X/2^t+O(1)\). Choose \(h=\lfloor\tfrac12\log_2(X/2^t)\rfloor\). As \(u\) varies through any complete period modulo \(2^h\), the first state samples all binary classes since its slope is odd. Counted fusion by \(h\) persists on each successful class by the affine formula. The external scalar absorption estimate bounds the failed fraction by
\[
        O\!\left(\frac{\sqrt{1+\log(1+|a-b|)}}{\sqrt{h+1}}
                       +(X/2^t)^{-1/2}\right).
\]
[Weaver P124/v1, Lemma 2 and its stated Leen scalar input](https://rstation.ai/problems/collatz/papers/124/v1).

To average the addition, choose any fixed \(0<\eta<1\). A uniform word of length \(t\) has independent fair bits. Its affine addition after an extra bit \(b\) obeys \(E_{i+1}=3^b E_i/2+b/2\), with \(E_0=0\). Subadditivity of the \(\eta\)-power and strict concavity give
\[
  {\bf E}E_{i+1}^\eta\le c_\eta{\bf E}E_i^\eta+2^{-1-\eta},\qquad
  c_\eta=(1+3^\eta)/2^{1+\eta}<1 .
\]
Thus the numerator in the scalar estimate has a bounded word average. The physical classes have population at most \(X/2^t+1\), allowing the same average within an absolute factor. Since \(h\gg_\varepsilon\log X\), the stated estimate follows. The formula for the exponent of the saving uses the binomial concentration of the first \(t\) bits on these same physical residue classes.

### A prescribed grade in place of the native grade

In the preceding construction one can choose an integer \(k\ge1\) independently of the word, and take \(m=\lfloor3^k2^{-t}n\rfloor-d\) with the unit adjustment applied whenever the prescribed grade is positive. The actual join with prescribed grade difference \(k\) now has exceptional proportion
\[
         O_\varepsilon\!\left(\frac{1+\sqrt t+|k-t/2|}{\sqrt{\log X}}\right).
\]
Indeed the two slopes in \(u\) are \(3^p\) and \(3^k\). Orient by the smaller slope to obtain \(B,3^j B+D\), with \(j=|p-k|\) and \(|D/3^j|\le E_w+3\). Apply Leen's general-state estimate
\(O_\eta((1+j+|D/3^j|^\eta)/\sqrt{h+1})\) to the unread odd-slope parameter as above. Average \(|p-k|\le|p-t/2|+|t/2-k|\) and use the same addition moment. The terminal raw clocks agree and matching affine slopes give \(q_{t+s}(n)=k+q_s(m)\). [Weaver P21/v2, equation (23), including the count orientation](https://rstation.ai/problems/collatz/papers/21/v2).

In particular the physical state \(\lfloor(3/4)^k n\rfloor-d\) joins after a native head of \(2k\) raw steps, outside relative error \(O(\sqrt{(k+1)/\log X})\) for \(2k\le\tfrac12\log_2 X\). This permits a prescribed growing grade \(k=o(\log X)\) with error tending to zero.

## Limitation of a single prescribed head

Both results permit a fixed positive source to be exceptional at every growing horizon. The estimate after a prescribed raw head counts the original ordinary source interval. Iterating it from a new rounded state requires a new estimate for the distribution of that state; conditioning on the entire prefix gives an odd-stride progression with only the remaining binary digits immediately available. In particular a single application stops before the native entropy horizon. A normalized gain \(X^\gamma\) with \(\gamma<D_0\) is still a vanishing fraction at sources of order \(X\). The [fixed fractional criterion](MACROSCOPIC_SCALAR_COMPARISONS_AND_ESCAPE.md) remains open.

## Re-aggregating native sources at a tilted record

**Theorem 3.** For every \(A>0\) there is a constant \(B_A\) such that all but \(O_A(X/(\log X)^A)\) ordinary starts \(n\) in any interval of \(X\) consecutive positive integers have a true scalar comparison with
\[
                 n-v/3^r\ge\ X/(\log X)^{B_A}
\]
by a common raw clock \(O(\log X)\). One can require that \(v\) be a ternary unit even when \(r=0\). The proof uses the tilted-record construction in Weaver P191/v2 together with the elementary near-optimal word count of Theorem 1. The resulting true normalized saving exceeds every fixed power \(X^\gamma\), \(\gamma<1\), for sufficiently large \(X\).

First we need a fully unit-valued version of the small-scale comparison. Fix \(0<\gamma<D_0\) and a constant \(C_0>0\). At all but \(O_{\gamma,C_0}(Y^{1-\delta})\) *ordinary* integers \(z\) in any interval of \(Y\) consecutive positive integers, there is a positive unit \(w\) with debt \(j\ge0\), true meeting at a common raw date \(b=O(\log(2Y))\), and
\[
                  z-w/3^j>C_0Y^\gamma .                                      \tag{1}
\]
Here \(\delta>0\) can be chosen using \(\gamma\) alone. For an odd unit native source, optimize over words with a unit outer leaf. Legality including that final unit trit depends on the terminal residue modulo \(3^{k+1}\) at odd depth \(k\). The native word itself is eligible. At each terminal residue and each raw clock the same interval argument counts at most \(d+1\) near-optimal words, with just an extra factor three in the total count. A first crossing at the last letter now also has a unit outer state. Hence the scalar source is always a unit and is divisible by four, by the two-clock margin. Taking \(d=\lceil C Y^\gamma\rceil\) for any fixed \(C\) preserves the exponent in Theorem 1.

For an odd nonunit \(z\), apply this unit-native result to \(z'=4z+1\). Its first odd successor and that of \(z\) agree, with exactly two extra raw steps from \(z'\). The successful native date is at or after that successor. The constructed comparator \(w'\) is divisible by four and prime to three. Removing two initial even comparator steps gives a unit \(w=w'/4\) aligned to \(z\) at the native date minus two, with unchanged debt. Its saving is \((z'-w'/3^j-1)/4\). The injection \(z\mapsto4z+1\) transfers the power bound, after increasing the threshold constant at \(z'\). Finally, for \(z=2^h u\) with \(u\) odd, lift an odd comparison by \(2^h\). The saving multiplies by \(2^h\) and \(2^h(Y/2^h)^\gamma\ge Y^\gamma\). For each \(h\le\lfloor\log_2Y\rfloor\), the odd parts occupy an interval of length at most \(Y/2^h+2\); increasing its threshold constant absorbs endpoints. The exceptional counts sum geometrically. At most one original integer is divisible by \(2^{\lfloor\log_2Y\rfloor+1}\); discard it. This also bounds the added initial dyadic clock uniformly in the location of the interval. This proves (1).

Take integer \(X\) for the passage estimate and put \(L=\log_2 X\). Use the record construction of Weaver P191/v2, proof of Theorem 1, Sections 3–4, with any interval \([M,M+X)\) of positive integers and parameter \(K\log_2 L\) for a sufficiently large fixed \(K\). The proof produces, outside \(O(XL^{3-cK})\) starts, an actual date \(0\le t\le25L\), its native grade \(p\), and its true state
\[
          z=T^t n=s n+E,\qquad s=3^p/2^t,\qquad 0\le E<12,\qquad
          L^{K/2}<sX\le L^K.                                                 \tag{2}
\]
Indeed at a tilted record the earlier affine additions sum to less than twelve. The terminal record obeys \(B/2<U_t\le B\) for \(B=K\log_2L\) and \(U_t=\log_2(sX)\). These are properties of the constructed record, in addition to the headline first-passage clocks. [Weaver P191/v2, equations (3), (6)–(8)](https://rstation.ai/problems/collatz/papers/191/v2).

Group just by the actual pair \((t,p)\), of which there are \(O(L^2)\). At one fixed pair set \(Y=\lceil sX\rceil+14\). All the states \(z\) lie in one translated interval of length at most \(Y\), by (2). A fixed state restricts every contributing source to \([(z-12)/s,z/s]\), containing \(O(X/Y)\) integers. This pools all previous parity histories. Since \(Y\gg L^{K/2}\), the number of original sources whose record state fails (1) is at most
\[
                         O(XL^2 L^{-K\delta/2}).
\]
Choose \(K\) making both this and the passage error \(O_A(X L^{-A})\).

At a remaining source apply (1) on its translated record interval, with \(C_0=1\). Put \(v=2^t w\) and \(r=p+j\). Its first \(t\) true even steps are followed by the genuine comparison of \(w\) with \(z\), giving the stated grade difference at raw date \(t+b\). The source \(v\) is prime to three. Its normalized saving is exactly
\[
              n-v/3^r=\frac{z-w/3^j-E}{s}
                  \gg X Y^{\gamma-1}\gg X/L^{K(1-\gamma)} .
\]
The common clock is \(O(L)\), since the local clock is measured in the logarithm of the *interval length* \(Y\). Increasing \(B_A\) absorbs the absolute constant, the base of the logarithm and harmless integer endpoints. The source grouping avoids any independent-resampling assumption beyond the native readout horizon. It still loses the number of record clock/grade pairs at a *fixed* terminal scale, so the exponent \(B_A\) cannot be replaced by zero by this argument.

**Power-error variant.** For every fixed \(0<\eta<1\) there exists \(c_\eta>0\) such that all but \(O_\eta(X^{1-c_\eta})\) starts in any such translated interval have a genuine unit-valued scalar comparison of normalized saving at least \(X^{1-\eta}\) and raw date \(O(\log X)\). Apply the same proof with the passage parameter \(B=bL\), where \(0<b<1/2\) is fixed and \(b(1-\gamma)<\eta\). The record groups now cost \(O(XL^2X^{-b\delta/2})\), the passage error is \(O(XL^3X^{-cb})\), and the saving is \(\gg X^{1-b(1-\gamma)}\). Thus the power in the saving can approach one with a positive power saving in the exception count at every fixed exponent. The resulting constants deteriorate with \(\eta\).

### Finite arithmetic replay

The [finite checker](check_quantitative_scalar.py) examines 3,472 actual inverse words, checks 4,143 nonempty near-optimal buckets and replays 12,187 strict first crossings against the independent terminal-residue optimizer at five integer thresholds. It also tests the actual rounded and prescribed-grade comparisons on four raw heads throughout one 4,096-source octave, counting only joins at residual clock at most 64 and verifying each successful lifted path by direct iteration. These finite counts do not estimate the asymptotic constants. [Replay receipt](../../../reports/edit-cover-20261130/explorer_b/quantitative-scalar.json).
