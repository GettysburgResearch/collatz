# A fresh square grade conditional on the entire low part beyond the binary horizon

Let \(n\) be uniform on odd integers in \((P,2P]\), let \(k=\lfloor .62\log_2 P\rfloor\), and put \(h=k-1\). Write \(a=n\bmod 2^k\) in \([0,2^k)\), and let \(G\) count odd departures from \(T^{k+1}(n^2)\) during the next \(h\) shortcut dates. If \(B_h\) is a fair binomial of length \(h\), then

\[
 d_{\rm TV}\big(\mathcal L(a,G),\mathcal L(a)\otimes\mathcal L(B_h)\big)
       \ll (\log P)^{5/2}P^{-.07}.                                     \tag{1}
\]

This controls every joint test on the complete low residue and the later grade, including tests chosen from the full early root and square itineraries those bits determine. At a prescribed low event of probability \(w>0\), its conditional error is bounded by the right side divided by \(w\). The suffix ends at actual date \(2k\), approximately \(1.24\log_2 P\). More generally the proof works for every fixed \(1/2<c<2/3\) in place of \(.62\), with power \(P^{-1+3c/2}\).

On the primes \(p\) of the same octave this yields two physical first-passage bounds. For all sufficiently large \(P\),

\[
\begin{aligned}
 \Pr\!\left(\min_{0\le i\le 2k}T^i(p^2)>p^2P^{-.01}\right)&\ll P^{-.057},\\
 \Pr\!\left(\min_{0\le i\le 2k}T^i(p^2)>p^2P^{-.001}\right)&\ll P^{-.061}.
\end{aligned}                                                          \tag{2}
\]

The estimates also hold on the odd parameters. Formula (1) is proved for ordinary odds. Only the upper bounds in (2) use primality. These are early physical descent thresholds. To apply the full-exponent [first bad landing estimate](TRUE_FIRST_PASSAGE_POWER_RANGE.md) throughout the larger barrier range one still needs to reach a threshold below the prime parameter itself.

## The truncated progression and its freely varying slope

Write \(n=a+2^k b\). For each odd \(a\), the allowable \(b\)'s make a consecutive interval of length \(W_a=P2^{-k}+O(1)\). Put \(W=P2^{-k}\) and \(Q=2^h\). The first \(k+1\) square departures agree with those of \(a^2\). If their grade is \(g(a)\), direct affine iteration gives

\[
 T^{k+1}(n^2) = T^{k+1}(a^2)+3^{g(a)}\big(a b+2^{k-1}b^2\big).
\]

Modulo \(Q\) this is a progression of odd slope \(3^{g(a)}a\). This derivative identity and the bound on the multiplicities of the slopes by separating grades appear in [PR225, moving paired power blocks, (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/POWER_ARM_LARGE_DEVIATIONS_AND_TANGENCY.md). Its ordinary post-horizon comparison priced the length of a full native residue period. Here the lifts cover only \(W\asymp P^{.38}\) consecutive indices in progressions of period \(Q\asymp P^{.62}\).

For a fixed suffix-state set \(F\subseteq\mathbb Z/Q\) of density \(\rho\), write \(f=1_F\). At any intercept and any length \(W_a\), the absolute difference of the progression mean and \(\rho\) is bounded by

\[
 \sum_{j=1}^{Q-1}|\widehat f(j)|
          \min\!\left(1,\frac{C}{W\|j3^{g(a)} a/Q\|}\right)              \tag{3}
\]

with normalized Fourier coefficients. The root-residue probabilities are at most a constant times uniform on odd \(a\)'s. Separate the at most \(k+2\) grades and enlarge each nonnegative sum to all odd \(a\). For each fixed grade and frequency, \(3^g a\) is then uniform on the odd classes modulo \(Q\). On reducing \(j/Q\) to odd numerator and denominator \(q=2^d\) with \(d\ge1\), the image is uniform on the odd classes modulo \(q\). Their mean of \(1/\|u/q\|\) is \(O(1+\log q)\), also when \(q=2\). Parseval and Cauchy–Schwarz bound the nonzero Fourier coefficient sum by \(\sqrt{Q\rho(1-\rho)}\). The mean over actual low residues of the **absolute** conditional error for this one \(F\) is therefore

\[
       O\!\left( (k+2)(1+h)\frac{\sqrt{Q\rho(1-\rho)}}W\right).         \tag{4}
\]

For each suffix grade \(0\le z\le h\), take as \(F_z\) the residues whose actual parity word has grade \(z\). The parity-word bijection gives densities \(\rho_z=2^{-h}\binom{h}{z}\). Summing (4) and using \(\sum_z\sqrt{\rho_z}\le\sqrt{h+1}\) bounds the average conditional total variation by \(O((k+2)(1+h)^{3/2}\sqrt Q/W)\). This is the joint total variation in (1), with \(\sqrt Q/W\ll P^{-.07}\).

## From grade to the true first descent

The projection of ordinary odd \(a\) through \(a^2\bmod2^{k+1}\) has a bounded Haar majorant, including the \(1+O(1/W)\) variation in the number of lifts. Indeed \(a\) and \(a+2^k\) have the same square there, and each odd square has at most four roots modulo \(2^{k+1}\). Thus in the product law in (1) the total grade through \(2k\) has its tails bounded by an absolute constant times those of \(\operatorname{Bin}(2k,1/2)\).

Fix \(b=.01\) or \(.001\). If there has been no entrance at or below \(n^2P^{-b}\) by date \(2k\), the multiplicative correction along every odd departure has product at most \(\exp(2k/(3P^{2-b}))\). Since the final state also exceeds the threshold, the total odd grade is at least

\[
       (2k\log2-b\log P-O(k/P^{2-b}))/\log3 .
\]

With \(\tau=1.24\), the fair binomial upper bound is \(P^{-e_b+o(1)}\), where

\[
 e_b=\tau\,[1-H_2((\log_3 2)(1-b/\tau))].
\]

The respective values exceed \(.05727\) and \(.06156\). Both lie below \(.07\), leaving (1) negligible. Restriction from odds to the prime octave costs \(O(\log P)\), absorbed by the margins in (2). In comparison the full single native binary horizon contributes the critical binomial exponent \(1-H_2(\log_3 2)\approx .05004\) even for a threshold just below the source scale. Here the lower block retains its whole physical residue in the conditional comparison. [Finite identity replay](check_square_suffix_grade.py)
