# Time sums of the harmonic profile on individual ordinary paths

Write \(P_a\) for the canonical inverse law of a fixed positive odd unit \(a\) and \(X_j\) for its actual positive states. Almost surely, for every \(\epsilon>0\),
\[
       N\log N \ll \sum_{j\le N} h(X_j)
             \ll_{\omega,a,\epsilon} N^{3/2+\epsilon}
                            \qquad(N\ \text{sufficiently large}).       \tag{1}
\]
The lower bound has an absolute constant, with a path-dependent onset. In comparison, on every putative continuing forward odd escape spine \(a_j\), the same sum is \(\gg_C N^2\).

We use the ordinary pathwise physical shell comparison in [ORDINARY_INVERSE_SHELLS.md](ORDINARY_INVERSE_SHELLS.md), and the localized real fibre gauge and suffix notation in [ORDINARY_RAY_INFORMATION.md](ORDINARY_RAY_INFORMATION.md). The shell block between consecutive last exits at thresholds \(e^L,e^{1.001L}\) has length comparable with \(L\) almost surely at late dates. For bounded bad-event tests the moderate-source telescope bounds its probability by a fixed root-dependent constant times the probability that the test fails on a subarray of \(O(L)\) independent geometric gaps, plus \(O_{a,A}(L^{-A})\). This is the finite-array assertion used in the earlier shell proof, before specializing its event to clocks and counts. Use geometric \(L_i=1.001^i\); polynomial errors with any fixed positive saving are summable along this sequence. Statements from the nonperiodic natural law pass to its boundedly equivalent canonical law. A periodic canonical root departs its cycle after finitely many outward steps almost surely, reducing to a countable collection of nonperiodic starts.

## Collision energy gives a growing lower mean

Let \(W_m(v)\) be the legal length-\(m\) reverse-word gain at the ternary root \(v\). It equals the finite-cylinder density \(\rho_m(v)\) of the iid geometric ternary offset. On any actual positive unit \(v\), \(h(v)\ge c W_m(v)\) with an absolute \(c>0\): expand harmonicity, use the uniform unit floor for \(h\), and repair a final nonunit by adding two to its last exponent. This injection shows at least a fifth of the total gain belongs to units. [Finite mass argument](STATIONARY_MASS_AND_MAXIMUM_GAIN.md).

For a word \(w\) of \(m\) gaps put \(F_m(w)=W_m(R_3(w)\bmod3^m)\), where \(R_3(w)\) is its legal root residue. The row sum bound \(W_m\le2^m\) follows by iterating the one-step bound \(\sum_{e\ {\rm legal}}3\,2^{-e}\le2\). For independent input gaps its expectation is
\[
       \mathbb EF_m=\int_{\mathbb Z_3}\rho_m^2\,d\pi\ \ge c_0m .
\]
Here \(\pi\) is ternary Haar probability. The linear collision energy is prior work, including the two-sided order in [Weaver 146/v1, Corollary (2a)](https://rstation.ai/problems/collatz/papers/146/v1), which credits earlier proofs of the lower bound.

In a shell choose \(m=\lfloor c_1\log L\rfloor\) for small absolute \(c_1>0\). In the iid array, for each contiguous test subarray of length at least \(c_2L\) the sum of \(F_m\) over its fully contained windows has expectation at least \(c_3 Lm\). Changing one letter changes this sum by at most \(m2^m\). Bounded differences gives an exceptional probability \(O(\exp(-c_4 L/4^m))\), even if the enclosing array is enlarged by a fixed factor. Sum over the \(O(L^2)\) possible subarrays. Choose \(c_1\log4<1\); this error beats any inverse power. Transfer to the actual shell and use its eventual lower length \(c_2L\), decreasing \(c_2\) once. Each actual window gives \(F_m(w)=W_m(X_j)\) exactly. Consequently the whole shell contributes \(\gg L\log L\) to the sum of \(h\), almost surely eventually. The last-exit clock is asymptotic to \(L/\log(4/3)\); every sufficiently large terminal date has a preceding complete shell with \(L\) comparable to that date. Positivity proves the first half of (1).

## A typical-ray bound on the sum of real suffixes

For each \(\eta>0\), almost surely
\[
                     \sum_{j\le N} R^{(j)}\ll_{\omega,\eta}N^{1+\eta}. \tag{2}
\]
By the pathwise truncation in the information note, it is enough to keep the next \(d_j=O(\log(2+j))\) gaps, at error eventually at most \(j^{-2}\). To include windows crossing shell boundaries, use also \(L'_i=1.001^{i+1/2}\). The exit clocks at both sequences of heights are asymptotic to their log height divided by \(\log(4/3)\). Therefore their interlaced adjacent endpoints have index difference \(\gg L_i\) eventually. Every length-\(d_j\) window at sufficiently large \(j\) fits inside one shell of at least one of the two sequences, with \(L\asymp j\).

In a shell take the larger truncation \(d=\lceil C'\log L\rceil\) for a fixed sufficiently large \(C'\). To bound the sum of fully contained shorter windows, extend the ambient iid array by \(d\) further independent gaps and sum every length-\(d\) positive offset over all its \(O(L)\) possible starting positions of the original array. Since \(\mathbb E(3\,2^{-e})=1\), the mean of each offset is \(d/3\). Equivalently one can truncate each window at the very end of the array before applying the same upper. Markov's inequality bounds the probability that **any selected subarray** has contained shorter-window total above \(L^{1+\eta}\) by \(O_\eta(L^{-\eta}\log L)\). This bound and the physical shell error are summable on the two geometric sequences. Summing their eventual estimates geometrically proves (2).

## Conditional localization and the upper mean

Use the notation of [the information proof](ORDINARY_RAY_INFORMATION.md), including a localized Frostman piece \(E'\) for the real mark. Cover almost every ray by countably many pieces \(E\) on which the real mark belongs to \(E'\), the exponentially small \(A_j\) and polynomial upper on \(R^{(j)}\) hold uniformly eventually, and the bound in (2) holds with one constant for every \(N\). Fix \(E\) and let \(\mathcal F_j\) be the first \(j\) gaps. On the event \(G_j=\{P_a(E\mid\mathcal F_j)\ge1/2\}\) set
\[
               L_j=4\,\mathbb E_a[R^{(j)}1_E\mid\mathcal F_j]+j^{-1}
                     \quad (j\ge1).
\]
At least a quarter of the current cylinder's probability belongs to \(E\cap\{R^{(j)}\le L_j\}\), by conditional Markov. This subset projects into \(E'\) and the mark interval \([R_j,R_j+A_j L_j]\). Since \(G_j\) ensures a nonempty intersection with \(E\), its cylinder's \(A_j\) obeys the uniform exponential bounds; \(j^{-1}\le L_j\le O_E(j^{C_1}+1)\). The localized gauge and \(P_a([w_j])=A_jh(X_j)/h(a)\) give, at all sufficiently large \(j\),
\[
          h(X_j)1_{G_j}\ll_{a,E}
       \sqrt j(\log(2+j))^3\left(\mathbb E_a[R^{(j)}1_E\mid\mathcal F_j]+j^{-1}\right).
\]
Take ordinary expectation, sum, and use the uniform cumulative bound (2) *on \(E\)*. This gives \(O_{a,E,\eta}(N^{3/2+\eta}(\log(2+N))^3)\) for the expected sum of the indicated large-\(j\) terms. At dyadic \(N\), Markov with threshold \(N^{3/2+2\eta}\) gives summable probabilities. On \(E\), \(P_a(E\mid\mathcal F_j)\to1\) almost surely, so the omitted \(G_j^c\) terms occur only finitely often on each such ray. Early terms are finite pathwise and need no expectation bound. Monotonicity, the countable cover, and decreasing \(\eta\) prove the upper bound of (1).

On the continuing escape spine \(h(a_j)/P(a_j)\to H_C>0\) and \(P(a_j)\ge a_j\). Its distinct positive integer sites have sum at least \(N(N+1)/2\). This gives the quadratic lower stated after (1). Formula (1) controls rays sampled from a fixed ordinary root, whereas the continuing escape ray goes forward from its bounded origin.
