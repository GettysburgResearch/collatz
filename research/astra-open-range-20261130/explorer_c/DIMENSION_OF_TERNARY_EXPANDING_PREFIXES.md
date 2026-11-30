# Exact dimension of ternary targets with expanding inverse prefixes

**Written theorem.** Use the ternary unit inverse branches of [the incoming maximum](TERNARY_MAXIMUM_AND_RATIONAL_LEBESGUE_VALUES.md). Their individual weights are \(J_e=3/2^e\). For a unit \(z\), let \(J_k^*(z)=\sup_w J_w\) over its legal depth-\(k\) backwards words. Use the ternary metric \(|\cdot|_3\), let \(\lambda=\log_2 3\), and put \(h(p)=-p\log p-(1-p)\log(1-p)\) with natural logarithms. For \(0\le v\le\log(3/2)\), \(a=(\log3-v)/\log2\),
\[
 \dim_{\rm H}\left\{z:\limsup_{k\to\infty}
                \frac{\log J_k^*(z)}k\ge v\right\}
            =\frac{a h(1/a)}{\log3}.                               \tag{1}
\]
For \(v<\log(3/2)\), the same supremal dimension is obtained using a *single compatible infinite backwards word* at each chosen point that expands at lower exponential rate at least \(v\). In particular the pole set of the cumulative maximum has dimension
\[
     \dim_{\rm H}\{z:B(z)=\infty\}
             = \frac{\lambda h(1/\lambda)}{\log3}
             = H_2(\log_3 2)=0.94995\ldots .                        \tag{2}
\]
Here \(H_2\) is entropy in bits. The ternary target map need not inject raw words into residues. The lower bound handles its actual overlaps by real control of a complete finite block.

**Prior ternary results.** The project previously constructed at every fixed expanding slope an alphabet with a constant fraction of all compositions in distinct ternary cylinders and the same entropy lower function. That argument proves an exceptional-translate dimension theorem. The all-prefix coefficient-record set already has the critical dimension in (2), as does the set of bounded subunit multiplier codes. Both are subsets of the cumulative pole set. The matching upper and lower estimates below are phrased for the complete exponent level sets and the maximum of cumulative intercepts. The entropy value and the use of a bounded normalized real intercept to handle ternary collisions are prior. [Fixed-slope alphabets](https://github.com/GettysburgResearch/collatz/blob/d047ed354be36b04cd7fc6d9b22b111106248d26/research/critical-orbit-mellin/SHIFT_ESCAPE_DIMENSION.md) · [Record limit set](https://github.com/GettysburgResearch/collatz/blob/c3047f5f080b95c6a0297effebaf200aa681d295/research/profinite-orbit-averages/RECORD_LIMITS.md) · [Balanced ternary addresses](https://github.com/GettysburgResearch/collatz/blob/0e4b428211b0bce432efc7d9d19ff4ea552248ec/research/astra-global-20261128/escape/LANDING_PROFILE_SPIKES.md)

## Upper bounds

A word of \(k\) letters, total exponent \(t\), has \(J_w=3^k/2^t\) and is legal only on one residue modulo \(3^k\). For every \(\epsilon>0\), a point in (1) therefore belongs infinitely often to a union of at most
\(\sum_{t\le (a+\epsilon)k}\binom{t-1}{k-1}
=\binom{\lfloor(a+\epsilon)k\rfloor}{k}\) balls of diameter \(3^{-k}\). The exponential growth rate of this count is \((a+\epsilon)h(1/(a+\epsilon))\). The Hausdorff covering criterion and \(\epsilon\downarrow0\) prove the upper bound, including the endpoint \(a=1\). If the limsup rate is strictly negative then \(B\le \tfrac13\sum_{k\ge1}J_k^*<\infty\), giving the upper part of (2).

## Many distinct output cylinders at one prescribed expanding slope

Fix \(1<a'<\lambda\), take \(t=\lfloor a'k\rfloor\), and let \(e_1,\ldots,e_k\) be in **backwards** order, starting at the observed target. Retain words such that the last \(l\) letters total at most \(tl/k\) for every \(l\). At least \(\binom{t-1}{k-1}/k\) words survive. Indeed reverse the word, subtract its average from each letter, and cyclically start immediately after a maximum of the resulting cumulative walk. Every rotated prefix then has sum at most zero. Each retained word has at most \(k\) rotation preimages.

Write \(t_j=e_1+\cdots+e_j\), \(J=3^k/2^t>1\), and \(B_w=\tfrac13\sum_{j=1}^k3^j/2^{t_j}\). For a retained word,
\[
        0<\frac{B_w}{J}
             =\sum_{l=0}^{k-1}\frac{2^{t-t_{k-l}}}{3^{l+1}}
             \le\frac1{3(1-2^{a'}/3)}=:C_{a'}.                   \tag{3}
\]
At fixed \(k,t\), the integers \(2^t B_w=\sum_{j=1}^k3^{j-1}2^{t-t_j}\) distinguish all words. Subtract the last summand \(3^{k-1}\); the dyadic valuation of the remainder is exactly \(e_k\). Remove that power and repeat with length \(k-1\). The total then recovers \(e_1\). For \(k=1\) there is only one word at that total.

Every image \(F_{e_1}\cdots F_{e_k}(G)\), \(F_e(t)=(3t+1)/2^e\), is the full single ternary ball \(B_w+3^kG\). If two words give the same ball, their \(B_w/J\)'s differ by an ordinary integer: their normalized difference is \((2^t B_w-2^t B_{w'})/3^k\). By distinctness and (3), each ball has at most \(1+\lfloor C_{a'}\rfloor\) retained words. Choose one representative per ball. Their number is at least
\[
 L_k=\binom{t-1}{k-1}/\{k(1+\lfloor C_{a'}\rfloor)\}
\]
up to integer rounding.

Concatenate arbitrary representatives. Each block contracts ternary distance by \(3^{-k}\). The chosen block images of the whole space are disjoint, and every infinite concatenation defines a unit point with a compatible infinite word; all intermediate inverses are units since all \(F_e\) map \(G\) to its units. At block boundaries its real weights are \(J^m\). Within each fixed block family the prefix fluctuations are bounded, so the lower exponential rate is \(\log3-(t/k)\log2\). Equipping the blocks with equal independent probabilities gives a measure whose masses at ternary depths \(km\) are the inverse \(m\)-th powers of the actual alphabet size. Intermediate depths add at most a factor depending on \(k\), so the dimension is at least \(\log L_k/(k\log3)\). First take \(k\to\infty\), then \(a'\uparrow a\) in (1) for any \(a>1\). At \(a=1\), the fixed point \(-1\) realizes the endpoint rate, and the upper dimension is zero. Taking \(a'\uparrow\lambda\) gives the lower part of (2), because every such concatenation has \(B=\infty\).

The similar entropy value in [PR224's binary thermal-support theorem](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/BINARY_SUPPORT_OF_CRITICAL_THERMAL_LAWS.md) there comes from a parity isometry on \(\mathbb Z_2\). Equations (1)–(3) concern the separate ternary image, where the finite-block collision bound matters. None of the ordinary positive integers belongs to the pole set: every true inverse word ending at positive odd \(y\) has \(B_w<y\). A prescribed escaping forward orbit would consist of finite but growing near-pole values, not of poles. Its exclusion is still open.

## Exact Haar moment threshold

The earlier least-predecessor tail theorem already proves the upper weak-square bound and the lower tail of order \(R^{-2}/\sqrt{\log R}\) for the unrestricted slope maximum. It includes the geometric-bridge argument, integer numerator injectivity and conditional suffix estimate used below. Requiring the final source to be a ternary unit changes that maximum by at most a factor \(3/2\), since a final edge into a nonunit may be dropped. The cumulative observable \(B\) inherits the lower bound from slopes and has a separate upper moment estimate. [Previous sharp slope moment threshold](https://github.com/GettysburgResearch/collatz/blob/311ce9a2908bb3102a3664e2f3c6e4326f2c03f1/research/critical-orbit-mellin/MINIMUM_TAIL.md)

The same block compression gives the borderline divergence that the elementary \(p<2\) upper estimate leaves open. Let \(m\) be ternary Haar probability. For all sufficiently large \(R\),
\[
 \frac{c}{R^2\sqrt{\log R}}\ \le\ m\{B>R\}\
              \le \frac{C(\log R)^2}{R^2}.                         \tag{4}
\]
In particular \(B\notin L^2\); its positive finite Haar moments are exactly the orders \(p<2\). The pure slope maximum \(J^*=\sup_kJ_k^*\) belongs to weak \(L^2\), but likewise has infinite second moment.

Give letters the probability \(\Pr(e)=3\,4^{-e}\). Its mean is \(4/3\). At \(k=3n,\ t=4n\), conditional on this total the words are uniform and
\[
   \Pr\{\textstyle\sum_{i=1}^k e_i=t\}\asymp k^{-1/2},\qquad
   \#\{\text{such words}\}\asymp (256/27)^n/\sqrt n .
\]
These follow directly from \(\binom{4n-1}{3n-1}\) and Stirling's inequalities. A fixed positive fraction of these words satisfy, for all suffix lengths \(l\),
\[
            t-t_{k-l}\le \alpha' l+D                               \tag{5}
\]
with fixed \(4/3<\alpha'<\log_2 3\) and sufficiently large absolute \(D\). Indeed an unconditional suffix violates its bound with probability \(O(\exp[-c l-cD])\), by exponential Markov inequality at a small positive parameter. When \(l\le k/2\), conditioning on total \(t\) changes this bound by only an absolute factor: every point mass of the remaining \(k-l\) independent geometric sum is \(O((k-l)^{-1/2})\), by the negative-binomial formula, its ratio of consecutive entries, and Stirling at its mode. When \(l>k/2\), the crude conditional factor \(O(\sqrt k)\) is harmless after summation over such \(l\). A union bound gives failure \(O(e^{-cD})\).

Equation (5) bounds \(B_w/J_w\) by \(2^D/(3-2^{\alpha'})\). The same integer separation as in (3) gives a fixed positive fraction of all words with distinct ternary image balls. Restrict each to the image of a unit endpoint, of measure \((2/3)3^{-3n}\). Throughout this union \(J^*\ge(27/16)^n\) and \(B\ge(27/16)^n/3\). Its measure is at least \(c(27/16)^{-2n}/\sqrt n\). The successive thresholds have constant ratio, proving the lower inequality uniformly, and the same proof works for \(J^*\). Integrating the tail proves divergence of the second moment.

For the upper bound, the preceding Haar proof gives \(\|B\|_p\ll(2-p)^{-1}\) for \(p\) near two: \(M_2=1\) and the derivative of \(M_p\) at two is \(\log3-(4/3)\log2>0\). Use Markov with \(p=2-1/\log R\). For the slope maximum one has a stronger weak bound without logarithms. Take the prefix-free family of all words crossing \(J_w>R\) for the first time. Under the geometric letter measure just used, \(\Pr(w)J_w^{-2}=3^{-|w|}\). The sum of the ternary measures of their legal cylinders is thus at most \(R^{-2}\) times the sum of their letter probabilities, which is at most one. This proves the weak \(L^2\) statement without any disjointness assumption on the ternary images. A weak \(L^2\) bound for the cumulative intercept \(B\) itself is not established here.
