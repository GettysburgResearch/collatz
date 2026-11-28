# Brownian bridges in single exact-clock ordinary precursor rows

Fix a positive odd ternary unit \(a\). Give equal weight to the actual odd integers \(u\) with \(U^Nu=a\) and \(E_N(u)=s\). Read their \(N\) gaps outwards from \(a\) and let \(S_j\) be the cumulative reversed raw clock. If \((s-2N)/\sqrt{2N}\to z\in\mathbb R\), these rows are nonempty eventually and, with linear interpolation,
\[
 \left(\frac{S_{\lfloor Nt\rfloor}-2\lfloor Nt\rfloor}{\sqrt{2N}}\right)_{0\le t\le1}
       \ \Rightarrow\ (B_t-tB_1+tz)_{0\le t\le1}                       \tag{1}
\]
in the uniform topology. The fixed-root local clock law of [PR 195](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md) supplies the single-clock normalization. [The unconditioned inverse functional limit](INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md) supplies the canonical Brownian motion. Conditioning a central lattice atom costs a factor of order \(\sqrt N\), so weak unconditioned convergence alone is insufficient.

## Uniform comparison of complete initial histories

Suppose first that \(a\) is nonperiodic. Write \(g_j\) for the \(j\)-fold convolution of \(g_1(e)=2^{-e}\), \(e\ge1\), and \(h(a)>0\) for the fixed-root canonical harmonic weight. Let \(W_{N,s}[Z]\) be the sum of \(3^N2^{-s}Z\) over the row, with \(Z\) any complex function, \(|Z|\le1\), of its first \(k=\lfloor\alpha N\rfloor\) outward gaps, for fixed \(0<\alpha<1\). For every fixed \(K<\infty\),
\[
 \sup_{|s-2N|\le K\sqrt N}\ \sup_Z
 \left|W_{N,s}[Z]-
 h(a)\mathbb E_{h,a}\!\left[Z\,g_{N-k}(s-S_k)\right]\right|
                                    =o_{a,\alpha,K}(N^{-1/2}).           \tag{2}
\]
The mark can inspect every gap up to the indicated macroscopic interior date.

Take \(0<\eta<1/4,\ l=\lfloor N^\eta\rfloor,\ m_0=k+l\). At all dates \(m\ge m_0\), the exact marked weight \(B_{m,t}=W_{m,t}[Z]\) satisfies the free geometric recursion with signed forcing
\[
 B_{m+1}=g_1*B_m+D_{m+1}.
\]
In detail \(D_{m+1}(u)=\sum_{e\ge1}3\,2^{-e}(B_{m,u-e,r_e}-B_{m,u-e}/3)\), where \(r_e=2^{-e}\pmod3\) labels the old source. Uniformly in \(|Z|\le1\),
\[
 \sum_{m\ge m_0}\|D_{m+1}\|_1=o_a(1),\qquad
 \sum_{\substack{m_0\le m<N,\ u:\\a2^u3^{-(m+1)}\ge e^{bN}}}
                                  |D_{m+1}(u)|=O_{a,b,A}(N^{-A})         \tag{3}
\]
for fixed \(b>0,\ A>0\). Constants may also depend on \(\alpha,\eta\).

Here are the physical estimates giving (3). In each source octave \([2^J,2^{J+1})\) with \(J\le C_0N\), expose \(t=\lfloor\min(cJ,l)\rfloor\) initial forward gaps. For \(J>C_0N\) use \(t=\lfloor cJ\rfloor\), choosing \(C_0\) large and \(c<\min(1/64,1/(4C_0))\). Omit there the true rows \(m\le2J/C_0\), whose unsigned total gain is \(O_a(e^{-c'J})\): the height implies \(E_m\ge J-\log_2a\), and summing the free upper \(3^m\Pr(E_m\ge J-\log_2a)\le(3/2)^{\log_2a}(2/3)^J9^m\) gives this bound. Everywhere else \(m-t\ge k\). The state \(U^t x\) therefore fixes the entire tagged past, the remaining depth and its total, since it can hit the fixed nonperiodic \(a\) only once. The exposed total completes the row labels. On the physical signed source measure the factor from this true future is bounded by \(a\), since the full weight is \(a f_m(x)/x\) with \(0<f_m\le1\). Push [PR 195, MARKED_FIBRES (3)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/MARKED_FIBRES.md) into these labels, retaining the total and summing all labels in absolute value. Its error in the octave is \(O_{a,A}(t^{-A})\) uniformly in \(Z\). A finite initial source set can occur at only finitely many depths. The least contributing octave \(J_*(N)\) hence tends to infinity. Summing the errors gives \(O_{a,A}(J_*^{1-A}+N^{1-\eta A}+N^{1-A})=o(1)\), proving the first estimate. A finite number of small \(N,J\) is harmless.

If a new gap has \(e\le bN/(2\log2)\), the old nominal height is at least \(3e^{bN/2}\) whenever the new one is at least \(e^{bN}\). On a first-hit word, nominal height is within a universal factor of physical source height by simple-segment reciprocal packing. Thus the same physical sum now starts at \(J\gg_b N\) and beats any inverse power. The remaining gaps \(e>bN/(2\log2)\) cost \(O_a(Ne^{-bN/2})\) using \(\sup_m W_m(a)<\infty\). The restriction on output height can be imposed after bounding the old signed errors, so it costs no additional labels. This proves the second estimate.

Summing the recursion in total clock and continuing to infinite depth shows, uniformly for every bounded first-\(k\) mark \(\widetilde Z\),
\[
       \sum_u W_{m_0,u}[\widetilde Z]
           =h(a)\mathbb E_{h,a}\widetilde Z+o_a(1).                   \tag{4}
\]
For each fixed \(N\), the infinite-depth limit follows by conditioning on the first \(k\) gaps and \(W_j(x)\to h(x)\), dominated by \(W_j(x)\le C h(x)\) for \(j\ge1\). This domination follows from \(W_1\le3\), the universal positive-unit floor for \(h\), and harmonicity; \(W_1=h=0\) at nonunits. The error in (4) is uniform because the first bound in (3) is uniform.

Iterate the recursion to the one requested clock \(s\). For \(m+1\le(1-\delta)N\), the remaining kernel has supremum \(O_\delta(N^{-1/2})\), so (3) leaves \(o(N^{-1/2})\). For later forcing choose \(b<\log(4/3)/3\). In the central window \(p=a2^s3^{-N}\ge\exp(2bN)\) eventually. The forcing with nominal height at least \(e^{bN}\) is paid by the second bound of (3). For the rest the remaining length \(j=N-m-1\le\delta N\) must produce a total \(v\) with \(v-j\gamma=\log_2(p/p')\ge bN/\log2\). The free geometric Chernoff bound gives \(g_j(v)\ll e^{-c_bN}\) if \(\delta>0\) is sufficiently small. At \(j=0\) the term vanishes. Thus
\[
   W_{N,s}[Z]=\sum_{w:\,|w|=m_0} A_w Z(w)\,
                              g_{N-m_0}(s-S_{m_0})+o(N^{-1/2}).       \tag{5}
\]
All the preceding estimates are uniform over the stated \(s,Z\).

In the bounded unsigned mass at \(m_0\), the buffer satisfies \((S_{m_0}-S_k-2l)/\sqrt N\to0\) in measure. For its last gap a tail \(e>\epsilon\sqrt N\) costs \(O_a(2^{-\epsilon\sqrt N})\) directly. For the preceding \(l-1\) gaps dominate the terminal one-step continuation \(W_1(x)\) by \(C h(x)\); the unconditioned canonical functional limit, continuity of Brownian paths and \(l/N\to0\) give the assertion. The uniform negative-binomial local limit and uniform continuity of the Gaussian density now permit replacing \(g_{N-m_0}(s-S_{m_0})\) in (5) by \(g_{N-k}(s-S_k)\) with integrated error \(o(N^{-1/2})\). On the exceptional buffer the two kernels are \(O_\alpha(N^{-1/2})\). Use (4) with the bounded first-\(k\) mark \(c_\alpha\sqrt N Z g_{N-k}(s-S_k)\). This proves (2).

## Conditioning and the last part of the path

The fixed-root law gives \(W_{N,s}[1]\sim h(a)g_N(s)\asymp_{a,K}N^{-1/2}\). All words in a row have the same gain, so normalization is exactly uniform ordinary counting. For each \(0<\alpha<1\), the uniform local central limit theorem for \(g_{N-k}\) and the canonical functional limit convert the ratio in (2) into Brownian motion on \([0,\alpha]\) tilted by
\[
     \frac{(1-\alpha)^{-1/2}\,
       \varphi((z-B_\alpha)/\sqrt{1-\alpha})}{\varphi(z)},
\]
where \(\varphi\) is the standard normal density. This is the bridge in (1) up to \(\alpha\), including tightness on that interval.

For tightness at \(1\), read the gaps nearest the physical source in the forward direction. The [true-cell recent-prefix comparison](REAL_SELECTED_PREFIX_TESTS.md), equation (1), applies at this fixed nonperiodic root with its first-hit cells labelled by \((N,s)\) and height \(p=a2^s3^{-N}\). Its last section details this fixed-root application at \(5\). The same proof works for each specified nonperiodic \(a\): use PR 195's fixed-root local bound for the future cell, \(p\asymp_a u\) on simple words, and remove early encounters with \(a\), which cannot occur in a retained short block staying above a positive power of \(p\). A trace restricted to a single fixed \(a\) has the same joint extra-trit mixing because the unique remaining first hit and its clocks are fixed by the cut source. Thus if an event in the first \(c_a\log p\) forward gaps has iid geometric probability \(d\le1/2\), its mass in the central exact row, divided by the row's total, is at most
\[
               C_{a,K}d\sqrt{1+\log(1/d)}+o(1).
\]
One may reduce \(c_a>0\) to fit half the available exposed block. Here the mark of the physical source is unnecessary. The rapid additive cell error is \(o((\log p)^{-1/2})\) even before multiplying by its central normalization. For \(j\le\delta N\) take the event that the largest centered partial gap sum exceeds \(\epsilon\sqrt N\) in absolute value. At fixed \(\delta>0\) its iid probability has limsup \(O(\exp(-c\epsilon^2/\delta))\), by the exponential maximal inequality, for sufficiently small \(\delta\). These are exactly the reversed last-\(\delta N\) fluctuations relative to the observed endpoint. Sending \(\delta\downarrow0\) proves full tightness and (1).

At a fixed periodic unit, a prescribed finite inverse prefix of gain \(A\), ending at \(x\), has conditional probability tending to \(Ah(x)/h(a)\) in central exact rows by the fixed-root local theorem at both endpoints and the fixed shift of its kernel. Cylinder probabilities sum to one in the canonical law. A ray exits the original cycle after finitely many outward steps with probability one, because every complete native reverse lap has canonical probability \(\lambda_a<1\). Consequently a finite family of prescribed exit prefixes can retain arbitrarily close to all central row mass in the limit. After any such prefix the root is nonperiodic and the new exact row has the same normalized endpoint limit \(z\). The fixed initial shifts disappear on the scale \(\sqrt N\); this proves (1) for periodic roots, including \(a=1\). Formula (2) has only been asserted in the nonperiodic case.

At arbitrary fixed positive units, the result measures entire true central-clock paths. On a hypothetical moving escape spine one must still pay its initial deterministic reversed trunk before any fixed-root comparison. No uniform convergence rate in the root is implied. A simpler recent-block argument for the corresponding rare-interior-event transfer and its first-upward record application was developed independently and concurrently by the wild lane.
