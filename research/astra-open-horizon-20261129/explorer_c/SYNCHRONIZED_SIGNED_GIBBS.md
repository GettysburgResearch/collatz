# Entire signed scale laws as restricted samples of terminating integers

**Source-qualified written theorem.** Fix \(p>1\) and any negative ordinary cycle. Every nonzero finite log-periodic signed law on its component from the earlier classification, including the continuous gamma law, is a weak limit of positively weighted **finite sets of actual terminating integers** on \([0,\infty)\times\widehat{\mathbb Z}\). At each stage there is **one common temperature** \(q\) for all the sites, scales and sample points at that stage. Their true weights are \(n^{-p}[n/H_{\rm hit}(n)]^q\), normalized over the selected finite set. The observed coordinates are \(q/n\) and the entire ordinary profinite residue of \(n\). Finite portions of the specified signed graph can also be followed simultaneously along actual shortcut edges. [Signed-law classification and its discrete models](GIBBS_REAL_STRESS_AND_SIGN.md) · [Full-conductor terminating routes and bounded final correction](ALL_CONDUCTOR_SIGNED_STRESS.md)

The sets used for normalization are constructed. A proof of weak convergence for the ensemble of all positive starts in an escaping component would require additional information.

## A simultaneous choice of the last exponents

Use the notation of the full-conductor route. Work with one signed odd cyclic root \(a\), lap multiplier \(D=3^j/2^{s_0}>1\), one prime-to-six calibration \(M\) and its one fixed warmup word \(V\) of multiplier \(A\) and intercept \(\beta\). The exponents in (2) of that construction, at \(K=(j+1)k\), constitute one arithmetic progression
\[
           e\equiv r_k\pmod{\mathcal L_k},\qquad
           \mathcal L_k=\operatorname{lcm}(\operatorname{ord}_M2,\,
                                      2\cdot3^{h+(j+1)k}).
\]
These progressions are nested as \(k\) increases. For an allowed sufficiently large \(e\) the source at the end of the signed laps and the initial displacement are
\[
 t(e)=A^{-1}[(2^e-1)/3-\beta],\qquad
 P(k,e)=D^{-k}[t(e)-a]=D^{-k}[\,C2^e+B\,],
 \quad C=(3A)^{-1}>0,                                                      \tag{1}
\]
where \(B\) is fixed within this choice of \(V\).

Fix distinct phase seeds \(s_1,\ldots,s_m\in[1,D)\), a desired positive precision, and a lower bound for the lap counts. Choose \(k_1\) above the lower bound. Once \(k_{i-1}\) is fixed, choose arbitrarily large \(k_i>k_{i-1}\) and an integer \(d_i\) divisible by \(\mathcal L_{k_{i-1}}\) so that
\[
 \left|d_i-(k_i-k_{i-1})\log_2 D-\log_2(s_{i-1}/s_i)\right|<\varepsilon/m. \tag{2}
\]
This is the density of an irrational rotation modulo \(\mathcal L_{k_{i-1}}\), because \(\log_2 D=j\log_2 3-s_0\) is irrational. After choosing all lap counts, choose **one** arbitrarily large \(e_m\equiv r_{k_m}\bmod\mathcal L_{k_m}\). Set \(e_{i-1}=e_i-d_i\) in succession. Nestedness and the divisibilities in (2) give \(e_i\equiv r_{k_i}\bmod\mathcal L_{k_i}\) for every \(i\). Sending \(e_m\) to infinity sends every \(e_i\) and \(P_i=P(k_i,e_i)\) to infinity. By (1),
\[
  \log_2(P_i/P_{i-1})
       =d_i-(k_i-k_{i-1})\log_2D+o(1)
       =\log_2(s_{i-1}/s_i)+O(\varepsilon/m)+o(1).
\]
With \(q=s_1P_1\), all \(q/P_i\) therefore approximate \(s_i\) to the desired precision. Integer temperatures can be used by rounding \(q\). This order of choices matters. Keeping all the \(k_i\) equal would leave exponentially spaced real displacements and would not establish simultaneous approximation.

For each fixed list of signed sites \(x\to a\) with multiplier \(\lambda_x\), each finite collection of lap indices \(u\in\mathbb Z\), and each \(i\), use the genuine sources
\[
        n=x+RP_i,\quad R=D^u/\lambda_x,\qquad v_{xui}=s_i/R .
\]
Their first-hit corrected heights are \(R[P_i+D^{-k_i}(a+E_M)]\) by the full-conductor theorem. Choose the initial lap floor large relative to \(M\) and the desired accuracy. Then choose the final exponent large, and send the requested accuracy to zero along stages. The normalized-by-scale individual weights satisfy
\[
       q^p n^{-p}[n/H_{\rm hit}(n)]^q
                \longrightarrow v_{xui}^{p}e^{xv_{xui}},\qquad
                  q/n\longrightarrow v_{xui}.                            \tag{3}
\]
Indeed the exponent in the correction ratio is
\(q[\log(1+x/(RP_i))-\log(1+D^{-k_i}(a+E_M)/P_i)]\);
the omitted contribution vanishes after first making the additive correction small. Each source has every prescribed fixed congruence of \(x\) by placing it in the initial conductor requirements. Different triples give distinct ordinary integers at the requested accuracy: distinct signed \(x\)'s have a separating finite residue, and distinct \((u,i)\) at the same site have distinct limiting \(s_i\lambda_xD^{-u}\). No two distinct fundamental seeds lie in the same multiplicative \(D\)-orbit. Shared native edges within one prescribed copy can be retained by including the connecting sites and their consistent \(u\)'s as in the full-conductor proof.

## Passing from finitely many seeds to an arbitrary finite scaling law

Write \(\sigma\) for the normalized nonzero seed measure on the scale circle \(\mathbb R_{>0}/D^{\mathbb Z}\). The overall constant cancels in the probability. For each negative site \(x\) in the chosen component select one path to \(a\) and write \(\lambda_x\) for its multiplier. For a bounded continuous test \(\phi(v,z)\) on \([0,\infty)\times\widehat{\mathbb Z}\), put
\[
     K_\phi(s)=\sum_x\sum_{u\in\mathbb Z}
        (s\lambda_xD^u)^p\,e^{x s\lambda_x D^u}
                    \phi(s\lambda_xD^u,x).
\]
This is continuous on the scale circle. The sum over \(u\) without the test is uniformly \(O_{p,D}(|x|^{-p})\) since the arguments \(|x|s\lambda_xD^u\) run along a geometric progression through one. The bound sums over the distinct signed integers \(x\). For a fixed finite list of \(x\)'s the \(u\) tails also tend to zero uniformly for \(1\le s\le D\). Uniform convergence and reindexing at \(D\) give the claim. The normalized law to be realized has integral \(\int K_\phi\,d\sigma/\int K_1\,d\sigma\), which is exactly the log-periodic edge transport in the earlier classification.

Approximate \(\sigma\) weakly by equal-weight empirical measures on finitely many **distinct** seeds of the circle. This also handles atoms by using clusters of distinct nearby seeds. For each finite list of bounded continuous tests, first truncate the two sums with uniformly small error, then choose the empirical approximation and the synchronized actual samples in (3), including the constant test. Dividing total weighted sums by the number of seeds approximates all the required unnormalized integrals. The denominator for the constant test tends to the positive integral \(\int K_1\,d\sigma\). The union of the constructed sites is a finite ordinary set, and its normalization is just the ratio of these two sums. Taking a diagonal over a countable convergence-determining class for the separable complete product space gives the asserted weak convergence. Unwanted low states are not inserted into the normalization when following a finite native path.

In particular the Haar-log seed \(ds/s\) on one annulus yields the density proportional to \(v^{p-1}e^{-|x|v}\,dv\) on every signed site \(x\) simultaneously, even though all sampled integers truly reach the standard cycle. The earlier discrete two-place construction and PR223's mixed controls remain the priority for their original scopes. The arithmetic progression routing behind (1) is imported written work. The synchronization, quadrature and ordinary first-hit calculations here are written deductions.
