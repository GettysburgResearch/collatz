# Coalescence around the actual first landings of a prime and its square

Let a prime \(p\) be uniform on \((P,2P]\) and \(L=\log P\). For \(d=1,2\), write \(Y_d\) for the first odd shortcut state of \(p^d\) at most the integer \(B\), with cemetery \(\dagger\) on failure. The statements also hold for uniform odd integer parameters.

For \(2\le B\le P^{1/10}\), all \(0<\eta<1\), all \(K>0\), and every changing set \(A\) of odd labels through \(B\),
\[
 \Pr(Y_d\in A\cup\{\dagger\})\ll_{\eta,K}
                   (|A|/B)^\eta+(1+\log B)^{-K}.                    \tag{1}
\]
Thus the probability law \(p_d(y)\), including its cemetery, has
\[
 \sum_{y:p_d(y)>0}p_d(y)\,|\log(Bp_d(y))|^r\ll_r 1\qquad(r>0).
\]
In particular both actual marginal entropies are \(\log B+O(1)\) throughout this range.

Here is a consequence for **the two actual futures together**. Assume \(B\le P^{1/10}\) and \((\log\log P)^2=o(\log B)\). Write \(r_i\in(B/2,B]\) for the first raw entrance of the corresponding arm into \([1,B]\), \(t_i\) for its native date, and \(j_i\) for the odd count there. With probability \(1-o(1)\), the following simultaneous counted mergers occur:
\[
\begin{aligned}
 r_2 &\text{ merges with }\lfloor\lambda r_1^2\rfloor,\\
 r_1 &\text{ merges with }\lfloor\sqrt{r_2/\lambda}\rfloor,
 \qquad \lambda=2^{2t_1-t_2}3^{j_2-2j_1}.
\end{aligned}                                                       \tag{2}
\]
Both mergers occur by \(h=\lfloor(\log_2 B)/4\rfloor\) further shortcut dates after the respective entrance, at equal additional times and odd counts. All four paths until these mergers stay above \(B^{1/2}\). In particular \(p^2\) and the first displayed prediction have the same ordinary future component, and \(p\) and the second prediction have the same component. The random pair of clock differences matters in these predictions. No agreement between the components of \(p\) and \(p^2\) follows here.

## Transfer of the ordinary first-landing law

The [ordinary first-landing set and information bounds](https://github.com/GettysburgResearch/collatz/blob/d91a6b9f14daea79d35edf8cffc8548d98796197/research/astra-global-20261128/escape/FIRST_LANDING_ENTROPY.md) give (1), for every exponent pair, on every ordinary odd source octave above the floor, including a separate cemetery estimate of the same logarithmic strength. They use the pinned ordinary relative entrance theorem cited there. Consider a physical interval of length comparable to its left endpoint \(X\), contained between fixed multiples of \(X\). Cover it by a bounded number of octaves. For each possible initial dyadic valuation \(e\) with the odd-source octave still above \(B\), remove the factor \(2^e\) and use the ordinary bound weighted by \(O(2^{-e})\). The remaining valuations, starting with the first one for which an octave can meet \([1,B]\), together require divisibility by a single power of two of order \(X/B\). They cost \(O(B/X+1/X)\). This proves the unrestricted source bound
\[
                 O\big((|A|/B)^{\eta'}+(1+\log B)^{-K'}+B/X\big)     \tag{3}
\]
whenever \(X\gg B\). The right side is uniform in \(A\), the octave and the physical interval with the indicated fixed ratio constants. For ordinary starts, including even starts, the test is the first *odd* label.

For the prime arm, apply the [linear Selberg complete-future estimate](SHARPENED_MINIMUM_TRANSFER.md#prime-root) to this mark. Through the prescribed quarter-logarithmic clock all states are at least \(P^{3/4}/2>B\), so the original first landing is unchanged by running to the comparison endpoint. The octave on the unrestricted side of the sieve has \(X\asymp P\), and its error is \(O_H(L^{-H})\) for each fixed \(H\). This gives (1) for \(d=1\).

For \(d=2\), use the [finite physical square cut and its expected number of surviving labels](SHARPENED_MINIMUM_TRANSFER.md#a-square-cut-and-finitely-many-surviving-physical-labels). Choose a scan amplitude \(R\ge1\), with \(R\le C\sqrt{\log(2L)}\) for any fixed required \(C\). Off probability
\[
        O((1+R)e^{-cR^2})+O_H(L^{-H}),
\]
the original square is followed through its cut at nominal height \(P^{1/2}\). On this good event it stays above \(P^{1/2-o(1)}\) at every earlier date by the uniform maximal grade bound on the finite block scan and the nonnegative affine intercept. All paths from the rectangular anchors of size \(V=P^{1/2+o(1)}\) stay above \(V^{1/2}\) through their packing and sorting clock, by the halving bound. Every surviving endpoint is compared in a physical interval with left endpoint and length \(X\asymp H_{\rm phys}\gg V^{1-1/8-o(1)}\). This follows from the cofactor length \(V/2^{m_0+h'}\), where \(m_0=o(\log V)\) and \(h'\le (\log_2 V)/8\), and its positive progression modulus. Its native quarter-logarithmic comparison keeps all states above \(H_{\rm phys}^{1/2}\). In particular *each* of these steps is above \(B\le P^{1/10}\); the first-landing test therefore passes intact through all comparisons. In (3) the discarded \(B/X\) is a fixed negative power of \(P\).

On each prefix at the packing/sorting clock, the local odd-modulus theorem compares each surviving physical progression to (3) with additive error \(O_{H'}(L^{-H'})\) before counting the surviving labels. Their expected number is \(O_{H'}(1+R)\) on the ordinary anchor. Thus the square probability is
\[
 \ll (1+R)e^{-cR^2}+O_H(L^{-H})
          +O_{H'}((1+R)[D+L^{-H'}]),
 \quad D=(|A|/B)^{\eta'}+(1+\log B)^{-K'}.
\]
For \(D\) small choose \(R=C_1\sqrt{\log(e/D)}\), large enough that the first term is \(O(D)\). This amplitude is admitted because \(D\ge(1+\log B)^{-K'}\) and \(\log B\le L\); when \(D\) is bounded below the claim is immediate. Choose \(\eta<\eta'<1\), \(K'>K\), and \(H,H'\) larger than \(K'+2\) to absorb \(1+R\). This proves (1). The square marginal bound with the full power saving on much smaller sets in its range is separate. [Power estimate for true first landings](SETS_OF_TRUE_SQUARE_LANDINGS.md)

For the information bound take the labels of probability exceeding \(e^u/B\), of which there are at most \(Be^{-u}\). Formula (1) bounds their probability, including a possible cemetery, by \(O_K(e^{-u/2}+(1+\log B)^{-K})\) for \(0\le u\le\log B\). The other tail below \(-u\) costs \(O(e^{-u})\) by the finite alphabet. Integrating with \(K>r+1\) gives all the moments just as on ordinary sources.

## Perturbations selected after both physical histories

For any integer radius \(D\ge1\) with \(\log(2+D)=o(\sqrt{\log B})\), all integer starts in \([r_i-D,r_i+D]\) counted-merge simultaneously by date \(h\) with probability \(1-o(1)\), for both \(i\). On a uniform raw center in \((B/2,B]\), translate by \(-D\) and apply the [whole-block counted-fusion theorem](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md). Its failure event depends only on the center modulo \(2^h\). Complete period domination bounds the ordinary fraction of exceptional raw centers by \(O((1+\log(2+D))/\sqrt{1+\log B})\). Each odd label has exactly one dyadic lift in \((B/2,B]\), and when either actual first raw entrance occurs, its odd part is the true first odd label, since subsequent even steps simply halve. Thus the exceptional raw centers map bijectively to a set of odd labels of that cardinality. Apply (1) twice and union bound. The positive starts remain above \((B/2-D)2^{-h}>B^{1/2}\) for large \(B\).

The [two stopped true products](DEPENDENCE_OF_TRUE_LANDING_LABELS.md) give with probability \(1-o(1)\) simultaneous clock bounds \(t_i\le C L\), \(1/(4B)\le\lambda\le8/B\), and \(|r_2-\lambda r_1^2|\le C'L\) uniformly here, since \(B\) eventually exceeds \(L^{200}\). Furthermore
\[
 |r_1-\sqrt{r_2/\lambda}|
   =\frac{|\lambda r_1^2-r_2|}{\lambda(r_1+\sqrt{r_2/\lambda})}
   \le 8 C'L .
\]
Take \(D=\lceil 8 C'L+2\rceil\) in the simultaneous statement. The scale hypothesis is exactly what makes this logarithmic radius an admissible perturbation block. This proves (2) even though both perturbations were chosen from both full entrance histories. The ordinary-source information and whole-block merger theorems are prior inputs; (1) transfers the regularity to finite prime-square laws, and (2) uses it to give genuine common futures for their cross-predicted integer states.
