# A square-root level for large prime divisors of the source modulus

Let \(T\) be the shortcut map. Let \(|f|\le1\) and suppose \(f(Tn)=f(n)\) for every \(n>M_0\), with \(M_0\) fixed. This includes every genuine component indicator and the indicator of visiting any one fixed target. With \(I=(X,2X]\), put
\[
 E_{d,r}=\frac dX\sum_{n\in I,\ n\equiv r\ (d)}f(n).
\]
One may restrict every sum to odd \(n\) throughout. In both versions the normalization is \(d/X\). Only odd moduli are used.

**Distribution in the large-prime part of the modulus.** Write \(L=\log X\). For every fixed \(A>0\) there are constants \(B,K>0\) such that, with \(w=L^B\) and \(Q=\sqrt X/L^K\),
\[
 \sum_{\substack{d\le Q\\d\ {\rm odd}}}\frac1d
   \max_{r\bmod d}|E_{d,r}-E_{e(d),r}|\ll_A L^{-A}.                \tag{1}
\]
Here \(e(d)\) is the largest divisor of \(d\) with all prime factors below \(w\), with \(e(1)=1\). Thus a large prime factor, including its powers, imposes its expected additional thinning of each original progression on average. The reference term retains the actual small-prime part of that progression. No RH, prime distribution theorem, or Collatz mixing estimate is used in (1).

**Rough predecessors with at most three prime factors.** If \(f\) is an indicator and \(\liminf_{X\to\infty}X^{-1}\sum_{X<n\le2X,\ n\ {\rm odd}}f(n)>0\), then on every sufficiently large octave
\[
 \#\{X<n\le2X:f(n)=1,\ P^-(n)\ge X^{1/5},\ \Omega(n)\le3\}
       \gg_f X/\log X.                                               \tag{2}
\]
Here \(P^-\) denotes the least prime divisor and \(\Omega\) counts with multiplicity. This applies to each fixed positive-density predecessor basin, using its natural density and doubling at high sources to give the odd-octave lower bound. In particular a single hypothetical bad ordinary component has such members. Earlier unbalanced semiprime sampling requires a subpower smaller prime in its unconditional range. Equation (2) requires every factor to have polynomial size and permits three factors. The proof of (2) adds the cited counted-fusion estimate for small original moduli and the classical linear sieve. [Earlier semiprime population](../explorer_a/WEIGHTED_SEMIPRIME_SAMPLING.md) · [Bondurant-David's different almost-bounded-minimum theorem for rough sources](https://doi.org/10.5281/zenodo.24286158) · [Comparison with prime-factor and fixed-target results in Paper 233, §2](https://rstation.ai/problems/collatz/papers/233)

## 1. An exact additive form on each endpoint row

Fix \(s=\lceil C\log_2 L\rceil\), with \(C\) chosen below. Each binary word of length \(s\) has grade \(a\) and integer numerator \(A_u\) with
\[
 2^s T^s n=q n+A_u,\qquad q=3^a,\qquad \lambda=q/2^s .             \tag{3}
\]
It applies to precisely the source residue \(n\equiv -A_u q^{-1}\pmod {2^s}\). At a fixed grade the \(A_u\) are distinct, since this residue determines the word. In the odd-source version retain only words beginning with one.

Discard words with \(a>3s/5\) or \(R_u=A_u/2^s>L^{C_0}\). Under fair independent bits the first tail is \(O(e^{-c s})\). Starting at zero real offset, each new fair bit sends its previous affine offset \(R\) to \(R/2\) or \((3R+1)/2\). The expectation increases by \(1/4\) per step, so the second tail is at most \(s/(4L^{C_0})\). Restricting to words beginning with one changes the probability bound by a factor at most two. For *any* odd \(d\le Q\) the discarded proportion with normalization \(d/X\), in any one progression, is \(O((e^{-c s}+sL^{-C_0})(1+d2^s/X))\): in its progression parameter every compatible length-\(s\) source residue occurs at most \(X/(d2^s)+1\) times. Take \(C_0,C\) large enough to make this \(O(L^{-A-5})\). Dependencies below can be met by increasing \(C\) after \(C_0\).

For a retained grade, replace the output interval determined by \(n\in I\) by \(y\in\lambda I\), where \(y=T^s n\). The two filters can differ only if \(n\) lies within \(L^{C_0}2^s\) of one of the endpoints of \(I\). Each newly included solution of (3) is positive and follows the word, because its initial residue is the specified one. Each such source has only one word. Thus the normalized gate error on a progression is \(O((L^{C_0}2^s+d)/X)\), uniformly. All these genuine high sources stay above \(M_0\) for \(s\) steps, so each mark equals \(f(y)\).

For \(0\le B_0<q\) collect the retained integers
\[
 S=S_{a,B_0}=\{z:A_u=B_0+qz\},\qquad
 0\le z\le J=\lceil 2^s L^{C_0}/q\rceil .
\]
This is a **set**, by injectivity at fixed grade. Let \(m_S=|S|\), so \(\sum_{B_0}m_S\le2^s\). Choose \(y_0\bmod q\) with \(2^s y_0\equiv B_0\pmod q\), and write \(y=y_0+qj\), \(b=(2^s y_0-B_0)/q\). Formula (3) is now
\[
                    n=b+2^s j-z.                                    \tag{4}
\]
The output gate puts \(j\) in an interval of length \(M=X/2^s\), independently of \(z\). Write \(v_j=f(y_0+qj)\) there and zero elsewhere. The coefficients can be completely arbitrary subject to \(|v_j|\le1\). The affine lift, fixed-grade numerator injection, and original-interval replacement are essential for using the same coefficients for every \(z\) on this row.

## 2. Two additive large sieves

In the normalized row contribution to \(E_{d,r}\), the factor \(d\,1_{n\equiv r\ (d)}\) is the sum of all additive characters at denominator dividing \(d\), with phase \(e((n-r)k/h)\) for reduced \(k/h\), \(h\mid d\). Subtracting \(E_{e(d),r}\) removes exactly the terms \(h\mid e(d)\). All remaining denominators satisfy \(h\ge w\). Let \(D\le d<2D\), \(H\le h<2H\), with dyadic blocks intersected with the actual cutoffs. Each \(h\) occurs at most \(O(D/H)\) times. In the factorization of (4), the phase from \(b-r\) has modulus one. Write \(S(\xi)=\sum_{z\in S} e(-z\xi)\) and \(V(\xi)=\sum_jv_j e(j\xi)\). After dividing by \(D\), the unnormalized sum over moduli and frequencies in these blocks is bounded by
\[
 \frac{O(1)}H \sum_{H\le h<2H}\sum_{k\bmod h}^{*}
       |S(k/h)|\,|V(2^s k/h)|
 \ll \frac1H\sqrt{(J+H^2)m_S(M+H^2)M}.                           \tag{5}
\]
Cauchy–Schwarz and the classical additive large sieve prove this, since the distinct reduced fractions have spacing \(\gg H^{-2}\). Multiplication by \(2^s\) permutes the reduced fractions at each **odd** denominator, so the second sieve has the same spacing. Harmless \(+1\) length corrections can be absorbed in \(J,M\). This argument already allows the source residue maximizing the error to depend arbitrarily on \(d\). [Montgomery and Vaughan, *The large sieve*](https://doi.org/10.1112/S0025579300004708)

Sum (5) over the \(q\) coarse rows using \(\sum_{B_0}\sqrt{m_S}\le\sqrt{q2^s}\), and divide by \(X=2^s M\). At each retained grade the result is
\[
 \ll\frac{L^{C_0/2}}{H}
        +\sqrt{q/2^s}+\sqrt{L^{C_0}2^s/X}+H\sqrt{q/X}.              \tag{6}
\]
Here \(q\le3^{3s/5}\), with \(3^{3/5}<2\), and \(2^s\) is polylogarithmic. Increase \(C\) so \((3^{3/5}/2)^{s/2}\ll L^{-A-6}\). Take \(B>C_0/2+A+7\) and \(K> (3C\log_23)/10+A+8\). Now (6) is \(O(L^{-A-5})\) for the contributing blocks, up to constants due to ceiling and dyadic endpoints. There are \(O(L^2)\) pairs of modulus and frequency blocks and \(O(s)\) grades. Each normalized mean over a modulus block bounds its reciprocal-weighted contribution. The two progression-gate errors from §1 are summable with one further \(O(L)\) harmonic factor. This proves (1).

## 3. Keeping the small-prime part in a sieve

Use odd source sums from now on, and assume \(f\) is nonnegative. Put \(\rho_X=X^{-1}\sum_{n\in I,\ n\ {\rm odd}} f(n)\). For any fixed \(C_1\), uniformly over odd \(e\le L^{C_1}\) and all residues,
\[
 E_{e,r}=\rho_X+O_{C_1}\!\big(\sqrt{(1+\log L)/L}\big).             \tag{7}
\]
To obtain this bound use the counted shift-merger estimate for gaps \(h\le2e\) at \(t=\lfloor(\log_2 X)/4\rfloor\). In the original odd progression of step \(2e\), its progression parameter samples every odd binary cylinder modulo \(2^t\) uniformly up to one incomplete period. The probability of failure is \(O(\sqrt{(1+\log(2e))/t}+e2^t/X)\), including conditioning on oddness. All genuine paths remain above \(M_0\) until \(t\). Compare with shifts \(0,2,\ldots,2(e-1)\) and average; these shifted rows tile the odds in the octave up to endpoint cost \(O(e/X)\). This is the small-modulus comparison in (7). [Counted growing-gap merger, PR146, full pin 0410811710af2f7da71522ec67233528048adb9a](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

Take \(\vartheta=49/100\). For a small-prime sieve on \(3\le p<w\), choose level \(D_0=w^{s_0}\), with \(s_0\) a sufficiently large fixed constant. Use the upper and lower dimension-one linear sieve weights \(\lambda_e^\pm\), bounded by one, supported on squarefree products of the designated primes up to their level. Write \(V_0=\prod_{3\le p<w}(1-1/p)\). Their model sums \(\sum_e\lambda_e^\pm/e\) are within \(\epsilon V_0\) of \(V_0\), for all large \(X\), on choosing \(s_0\) large in terms of \(\epsilon\). This is the fundamental lemma (or the convergence of both linear sieve functions to one). In any such small-prime sum the cost of replacing \(E_{e,0}\) by \(\rho_X\) using (7) is \(O((1+\log D_0)\sqrt{(1+\log L)/L})=o(V_0)\).

For the primes \(w\le p<z=X^\alpha\), use linear sieve weights at level \(X^\vartheta/D_0\), or \(X^\vartheta/(pD_0)\) when a prescribed prime \(p\ge z\) also divides the original integer. Write \(V_1=\prod_{w\le p< z}(1-1/p)\). By the dimension-one linear sieve the upper and lower model sums at level \(D_1\) are bounded above by \((F(\log D_1/\log z)+o(1))V_1\) for the upper weight and below by \((f_{\rm lin}(\log D_1/\log z)-o(1))V_1\) for the lower weight. These estimates are uniform on the compact ranges of positive sieve parameter used below. When an upper-sieve parameter is below one, one may sieve only to the level itself with parameter one. Mertens then multiplies the model product by the reciprocal of that parameter, giving the same upper function. The dimension condition follows from Mertens' product estimate, also after omitting the primes below \(w\). The weights give pointwise upper and lower bounds for the corresponding no-prime-divisor indicator. [Classical Rosser–Iwaniec linear sieve formulation and functions, Lemma 2.5 of *Weighted sieves with switching*](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C)

For a product of one small-prime weight and one large-prime weight the original progression sum divided by \(X\) is
\[
 \sum_{e,d}\frac{\lambda_e\lambda_d}{ed}E_{ed,0}
 =\Big(\sum_e\frac{\lambda_e}{e}E_{e,0}\Big)
       \Big(\sum_d\frac{\lambda_d}{d}\Big)+O(L^{-A}).                 \tag{8}
\]
Indeed \(ed\le X^\vartheta\le Q\) eventually and \(e=e(ed)\). Each product has a unique such factorization. In the variant summing over an additional prescribed prime \(z\le p<X^\beta\), with a bounded weight, apply (1) to \(edp\). Its multiplicity as \(e,d,p\) is bounded by \(1+\vartheta/\alpha\) since each possible designated prime divides \(edp\). The sieve-prime sets are disjoint from the designated primes. This gives the same error order, and the model sum over \(d\) may now depend on \(p\). Thus (7)'s small-conductor error is multiplied by the large-prime sieve product after separation in (8); inserting (7) independently into the entire unreduced modulus sum would lose this factor.

For clarity, writing \(U_i,L_i\) for the pointwise upper/lower divisor weights in the two disjoint prime ranges, the combined upper is \(U_0U_1\). A combined lower is \(L_0U_1+U_0L_1-U_0U_1\). This follows from \(0\le 1_i\le U_i\), \(L_i\le1_i\), by expansion. Hence the model lower for the full sifted mass divided by \(XV_0V_1\) is at least \(\rho_X(f_{\rm lin}(\vartheta/\alpha)-O(\epsilon)-o(1))-o(1)\). For the subfamily divisible by the prescribed prime the upper, after summation as in (8), uses \(\rho_X(1+O(\epsilon))F((\vartheta-\log p/L)/\alpha)\). Here the small-prime main sums are between \((1-\epsilon)V_0\) and \((1+\epsilon)V_0\); the difference of those two positive sums controls the subtractive term in the lower combination. Fix \(A>3\); \(V_0V_1\asymp1/L\).

## 4. Three factors with a polynomial lower cutoff

Set \(\alpha=1/5\) and \(\beta=1/3\). On integers surviving the sieve up to \(z\), use
\[
 W(n)=1-\frac{101}{100}
    \sum_{X^\alpha\le p<X^\beta,\ p\mid n}
       \left(1-\frac{\log p}{\beta L}\right).                         \tag{9}
\]
For squarefree \(n\) with \(\Omega(n)\ge4\), the sum is at least \(4-\log n/(\beta L)\ge 1-O(1/L)\). Indeed including the larger prime factors adds only nonpositive terms to that lower comparison. Hence \(W(n)\le0\) there for large \(X\), and always \(W(n)\le1\). Inputs divisible by \(p^2\) for \(p\ge z\) cost \(O(X/z+\sqrt X)=o(X/L)\), since \(p\le\sqrt{2X}\).

Apply the lower and prescribed-prime upper bounds from §3. By prime reciprocal summation the weighted lower main constant, apart from \(O(\epsilon)+o(1)\), is
\[
 f_{\rm lin}(\vartheta/\alpha)
 -\frac{101}{100}\int_{\alpha}^{\beta}
      (1-u/\beta) F((\vartheta-u)/\alpha)\,\frac{du}{u}.              \tag{10}
\]
The arguments here satisfy \(2<\vartheta/\alpha<4\) and \(0<(\vartheta-u)/\alpha<3\). The exact functions in these ranges are \(f_{\rm lin}(s)=2 e^{\gamma_E}\log(s-1)/s\), \(F(s)=2e^{\gamma_E}/s\). Dividing (10) by \(2e^{\gamma_E}\) gives
\[
 \frac{\log(\vartheta/\alpha-1)}{\vartheta/\alpha}
 -\frac{101\alpha}{100}
   \left[\frac{\log(\beta/\alpha)}{\vartheta}
   +\Big(\frac1\vartheta-\frac1\beta\Big)
       \log\frac{\vartheta-\alpha}{\vartheta-\beta}\right]>0.060 .
\]
For example, the inequality can be checked with rational arithmetic using \(\log v=2\sum_{j\ge0}[(v-1)/(v+1)]^{2j+1}/(2j+1)\) and its geometric tail. Take \(\epsilon\) sufficiently small and use the positive lower bound for \(\rho_X\). The surviving weighted sum of \(f\) is \(\gg_f XV_0V_1\gg_f X/L\), and (9) bounds it above by the count in (2), apart from the negligible square contribution.

The estimates allow \(\Omega=1,2,3\) in combination. The sieve does not single out genuine primes or prove that a given trajectory terminates. The high-conductor estimate and sieve deduction are written arguments. The finite algebra and original-row enumeration are described in the accompanying replay.
