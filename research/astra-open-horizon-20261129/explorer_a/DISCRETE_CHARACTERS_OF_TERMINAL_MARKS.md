# Exact arithmetic characters of the ordinary terminal mark

Use the first-minimum pair \(Z(n)=(m(n),S(n))\), with
\[
 S(n)=\log_2 n+\alpha k(n)-t(n),\qquad \alpha=\log_2 3,
 \qquad G=\mathbb Z+\alpha\mathbb Z .
\]
Here \(k,t\) count odd departures and shortcut steps to the first global minimum. Write \(\mu\) for the natural law of \(Z\), with its usual discrete minimum and real second coordinate. The following written theorem uses the [two-weight ordinary product theorem, e2dfcf9](https://github.com/GettysburgResearch/collatz/blob/0fdfe90e5183338fea86d80f8f05497b3900846f/research/astra-open-horizon-20261129/explorer_a/PRODUCT_TERMINAL_CLOCK_SPECTRUM.md) and the [two-correction convolution theorem, 608c4b2](https://github.com/GettysburgResearch/collatz/blob/0fdfe90e5183338fea86d80f8f05497b3900846f/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md). Both use named outside analytic inputs. The argument here is not a Lean formalization.

**Joint limit.** Let \(p,q\) be independent uniform ordinary integers on the unbalanced octaves of the product theorem, with \(\exp((\log Q)^a)\le P\le\exp((\log Q)^b)\) for fixed \(2/3<a<b<1\). Embed each ordinary source into the compact ring \(\widehat{\mathbb Z}=\varprojlim_D\mathbb Z/D\mathbb Z\). In the product of the usual terminal and profinite topologies,
\[
 (Z(p),Z(q),Z(pq),p,q,pq)\ \Longrightarrow\
 (\mathcal Z_1,\mathcal Z_2,\mathcal Z_3,V,W,VW).             \tag{1}
\]
Here the three terminal pairs are independent with law \(\mu\), while \(V,W\) are independent with additive Haar law on \(\widehat{\mathbb Z}\), independent of the terminal pairs. The last coordinate retains multiplication in that ring.

For a single octave, a bounded continuous terminal test \(g(Z(n))\) has the same limiting mean in every fixed residue class. Indeed, discard starts whose minimum exceeds a fixed \(M\), then let \(M\to\infty\) by tightness. For \(n,n+1\) in a large octave, discard the binary classes where counted fusion fails by a fixed shortcut date \(h\). The upper density of this second exception tends to zero as \(h\to\infty\). All earlier values on the retained paths exceed \(M\) for sufficiently large source scale. The two trajectories therefore attain the same minimum with equal clocks and odd counts. Their real marks differ by \(\log_2(1+1/n)\), which tends uniformly to zero. On \(m\le M\) the mark ranges over a compact set by the uniform reciprocal bound for distinct path segments. The mean absolute change of the test under a unit shift tends to zero. Counts of its values on adjacent residue classes consequently differ by \(o(X)\) in an octave at \(X\). Their sum has the known natural limit. This proves the one-source assertion, also with arbitrary fixed finite residue tests. [Weaver, Paper 175, §§1 and 8–9, minimum tightness and native terminal law](https://rstation.ai/problems/collatz/papers/175/v1)

For fixed \(D\), impose classes for \(p,q\bmod D\) in the two separate factor weights, together with any bounded continuous single-factor terminal tests. Sections 1 and 3 at e2dfcf9 give \(o(1)\) against each *centered* product terminal test, uniformly in the bounded factor weights. In the terminal approximation there, the product-side discarded error was an unweighted mean of absolute values, so the extra indicators preserve the bound. The remaining constant product test factors into the two one-source limits just proved. Independence and tightness give (1) modulo every \(D\). Finite quotient tests approximate continuous functions on the compact profinite ring. Multiplication is continuous.

**A character with binary values on the ordinary samples.** Fix a prime \(\ell\ge5\). The numbers \(\log_2 u\), for rational primes \(u\), are linearly independent over \(\mathbb Q\) by unique factorization. Choose a rational-linear functional on \(\mathbb R\) taking value \(1/2\) on \(\log_2\ell\), zero on the other prime logarithms, and extend it by a vector-space basis. Its exponential \(\chi(x)=e^{2\pi i\lambda(x)}\) is a character of the *discrete* additive group of reals. Its restriction to the sampled marks is finite-valued. It kills \(G\), and for every positive integer, exactly,
\[
 \chi(S(n))=\chi(\log_2 n)=(-1)^{v_\ell(n)}.                  \tag{2}
\]
Thus (1) also gives the following explicit weak limit of ordinary samples:
\[
 \bigl(Z(p),Z(q),Z(pq),\chi(S(p)),\chi(S(q)),\chi(S(pq))\bigr)
 \ \Longrightarrow\
 \bigl(\mathcal Z_1,\mathcal Z_2,\mathcal Z_3,\sigma,\tau,\sigma\tau\bigr). \tag{3}
\]
The two signs are independent, with negative probability \(1/(\ell+1)\), and independent of all three usual marks. Indeed \(v_\ell(V)\) has probabilities \((1-1/\ell)\ell^{-j}\); the parity map on \(\mathbb Z_\ell\) is continuous away from zero, a Haar-null singleton. This also applies to \(VW\), since a product of two nonzero \(\ell\)-adic integers is nonzero. All the limits persist on each fixed positive-mass triple of minima by (1), since minimum cells are clopen. In particular (3) already holds conditionally on three minimum-one cells, without any escaping component. The signs define a nondegenerate conditional distribution even though every finite input in (2) is a deterministic function of its exact real mark.

**Nonmeasurability on each individual limiting law.** A character \(\zeta:\mathbb R_{\rm disc}\to\mathbb T\) which kills \(G\) and is measurable with respect to the completion of any single positive-minimum conditional law of \(S\) must be identically one. More generally this holds for any real probability \(\nu\) with \(\nu*\nu\) absolutely continuous. To see it, Lusin's theorem supplies a compact set \(K\) of positive \(\nu\)-measure on which \(\zeta\) is continuous. The continuous function \((x,y)\mapsto\zeta(x)\zeta(y)\) on \(K^2\) is constant on every fibre of addition. Since this is a continuous map from compact \(K^2\) onto Hausdorff \(K+K\), it is a quotient map. Thus \(\zeta\) is continuous on \(K+K\). This compact set has positive Lebesgue measure, since the convolution of the two restrictions to \(K\) is dominated by \(\nu*\nu\) and has mass \(\nu(K)^2\). Its difference set contains a neighborhood of zero, by continuity of translations in \(L^1\) applied to its indicator. Uniform continuity on \(K+K\) now gives \(\zeta(h)\to1\) as \(h\to0\), by writing each such \(h\) as a difference of two members. Hence \(\zeta\) is continuous globally and kills the dense subgroup \(G\). For a fixed minimum the real \(S\) law is a translate and nonzero rescaling of the native log-correction law, so the cited self-convolution theorem applies.

In particular (3) cannot be obtained by applying a measurable character to each limiting real correction. It describes the arithmetic that survives when one explicitly keeps the ordinary source coordinates. A countable dense clock-shift identity and an absolutely continuous independent sum of limiting corrections are compatible even on the standard minimum cell.
