# Prime and prime-square minima using the previous complete-future odd-class estimate

Write \(m(n)=\min_{t\ge0}T^t(n)\), and let \(p\) be uniform in the prime octave \((P,2P]\). Nashida's pinned ordinary estimate supplies \(c,K>0\) with \(\#\{n\le X:m(n)>B\}\le KXB^{-c}\). The following are source-qualified written consequences.

* \(\sup_P\mathbb E\,m(p)^s<\infty\) for every \(s<c\).
* For a fixed binary invariant-above-barrier mark of ordinary upper octave density \(d\), its upper relative density on prime squares is \(O(d\sqrt{\log(e/d)})\) for \(0<d\le1\), and zero for \(d=0\). Thus every weak limit of \(m(p^2)\) has bounded moments for every \(s<c\), uniformly over those limiting laws.
* For some \(\sigma>0\), \(\sup_P\mathbb E\,m(p^2)^s<\infty\) for \(0<s<\sigma\). This last statement includes all moving barriers at finite heights and uses the [uniform upper-tail descent at large barriers](UNIFORM_SQUARE_MOMENT.md#large-barriers-from-the-physical-square-descent).

The prime-square statements also apply to uniform odd integer parameters. All unspecified constants are allowed to be ineffective. A bound on the two marginal minima gives no sign for \(m(p^2)-m(p)\) in a particular finite cell.

## Prime root

Take \(L=\log P\). [PR225's complete-future comparison](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) compares the ordinary future test on a physical interval of length \(H\) with its mean in **every** individually prescribed odd class \(q\le H^{c_A}\), at total variation cost \(O_A((\log H)^{-A})\) after \(t=\lfloor(\log_2H)/4\rfloor\) dates. [The linear prime sieve, equations (2)–(3)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/LINEAR_PRIME_PREDECESSORS.md) already turns this into a prime upper bound, using \(H=P+O(1)\) for a complete octave. Its [explicit usage on future tests](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) includes moving tests.

In detail, for any fixed \(A\), use progression error exponent \(A+8\) and odd Selberg level \(P^{\epsilon_A}\) with \(2\epsilon_A<c_{A+8}\) and \(\epsilon_A<1/8\). Its two absolute divisor weights contribute \(O(L^2)\), the sum of reciprocal least common multiples costs \(O(L^3)\), and normalization to the prime octave costs \(O(L)\). The summed endpoint error \(O(P^{2\epsilon_A}L^2)\) before normalization is negligible. When \(B<P^{1/2}\) all physical states through \(t\) are larger than \(B\), so \(1_{m>B}\) is a legitimate future test uniformly in \(B\). The known ordinary bound gives
\[
 \Pr(m(p)>B)\le C_A K B^{-c}+C_A L^{-A}.
\]
At every \(B\) direct ordinary counting gives \(O(K L B^{-c})\). For given \(s<c\), take \(C_0\) large with \(c-1/C_0>s\) and choose \(A>C_0c\). Use the sieve when \(B\le L^{C_0}<P^{1/2}\) eventually, and direct counting when \(B>L^{C_0}\). This proves the first moment assertion by tail integration. At a fixed barrier the same sieve had already given \(O(d)\) on any fixed mark's prime upper limiting mass, improving the short-shift comparison.

## A square cut and finitely many surviving physical labels

Let \(L=\log P\), \(t=\lfloor(3/2)L/(\log2-\tfrac12\log3)\rfloor\), and \(1\le A\ll\sqrt{\log(2L)}\). The [finite grade-window verification, formula (3)](UNIFORM_SQUARE_MOMENT.md#finite-control-of-marked-arms-at-a-power-height-square-cut) uses PR225's sub-Gaussian scan, fixed macroscopic grids and its square descent. Outside probability
\[
  C(1+A)e^{-\kappa A^2}+O_H(L^{-H})                                  \tag{1}
\]
for every fixed required saving \(H\), the genuine cut state lies in a rectangle \(3^e v+d'\) with \(0\le e\le C'(1+A)\sqrt L\), \(0\le d'\le\exp(C'(1+A)\sqrt L)\). The physical anchor \(v\) has point probabilities \(O(1/Y)\) on two covering octaves of \(Y=P^{1/2+o(1)}\). In the fixed-mark application the first \(t\) states are high with the same exception, using the maximal grade bound from the same scan on all the fixed blocks. A minimum-above-\(B\) only needs the upper bound from the cut state.

The following bound at an ordinary anchor suffices. Write \(\ell=\log Y\asymp L\). For the packed family, burn \(m_0=\lceil C_0(1+A)\sqrt\ell\rceil\) binary dates. The [mixed-family packing and sorted scalar estimate](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md) have expected total adjacent-pair capacity \(O((1+A)\sqrt\ell)\). Indeed the logarithm of the initial weight and initial grade width have this order, and the one-step contraction is absolute. Fix \(H'>0\) for the required local progression error and choose \(0<\eta=\eta(H')<1/8\) small. After another \(h=\lfloor\eta\log_2Y\rfloor\) dates the number \(N\) of surviving distinct state-and-effective-grade labels satisfies
\[
 \mathbb E N\le 1+C_\eta(1+A).                                        \tag{2}
\]
One plus the number of still unfused neighboring pairs in the burn-prefix list dominates \(N\) on each realization. Each such pair survives the extra \(h\) dates with probability at most its capacity times \(C/\sqrt h\). This is exactly the existing [positive all-arm proof's bounded-label step](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md). The ordinary anchor has complete-prefix weights at most \(1+O(2^{m_0+h}/Y)\) times Haar, so (2) applies on it as well, uniformly for \(A=O(\sqrt{\log L})\).

On **each** \((m_0+h)\)-bit prefix, every surviving label is \(q w+d_0\) on the ordinary unread cofactor, with \(q=3^{K}\), \(K\le C'(1+A)\sqrt\ell +m_0+h\), and \(w\) uniform on an interval of length \(W=Y/2^{m_0+h}+O(1)\) starting at \(W+O(1)\). The cofactor shift after reducing \(d_0\bmod q\) is at most \(\exp(O((1+A)\sqrt\ell))\). For verification, split the starting value at its original low prefix \(r\), use \(r/2^{m_0+h}<1\), the original additive intercept bound, and the word's subsequent normalized intercept \(\sum_i 2^{s_i-(m_0+h)}3^{-i}<1\). Equivalently the ambient interval endpoints differ by \(o(W)\) after division by \(q\). Thus each label is the sample of one odd class in an actual physical interval with length \(H_{\rm phys}\asymp qW\) and endpoint ratio \(2+o(1)\). Choose \(\eta\) so \(q\le H_{\rm phys}^{c_{H'}}\), uniformly for large \(Y\); \(\log H_{\rm phys}\asymp L\). All native comparison states of this **physical** interval through \(\lfloor(\log_2H_{\rm phys})/4\rfloor\) exceed \(H_{\rm phys}^{1/2}\) for sufficiently large \(Y\). The original rectangle's paths through \(m_0+h\) also stay above \(Y^{1/2}\).

For a fixed mark of ordinary upper octave density \(d\), its unrestricted mean in this physical interval is \(\le d+o(1)\) uniformly across all prefixes and labels; bounded endpoint-size changes have relative cost \(o(1)\). For the moving mark \(1_{m>B}\) with \(B\le L^{D_*}\) and fixed \(D_*\), its unrestricted mean is \(\le C K B^{-c}\) by ordinary counting and the bounded endpoint ratio. The local total variation theorem therefore bounds the conditional probability of a marked endpoint by \(d+o(1)\) for fixed marks or \(C K B^{-c}+O_{H'}(L^{-H'})\) for this moving one. There is no additional factor \(q\): the theorem is for the **individually normalized** odd class in that physical interval. Use a union over the at most \(N\) surviving labels only after conditioning on the prefix, then average (2). Together with anchor domination this bounds the physical square-mark probability by (1) plus
\[
 C_{\eta}(1+A)
 \begin{cases}
  d+o(1), &\text{fixed mark and fixed }A,\\
  C K B^{-c}+O_{H'}(L^{-H'}), &1_{m>B},\ B\le L^{D_*}.
 \end{cases}                                                         \tag{3}
\]

For \(d>0\) small choose \(A=C_1\sqrt{\log(e/d)}\) so (1) is \(O(d)\) in the source limit; for \(d=0\) send \(A\to\infty\) after that limit. This proves the asserted upper absolute-continuity estimate, to pair with PR225's previously proved mark-linear lower comparison. Set \(d\le C K B^{-c}\) and integrate after passing to any weak limit for the limiting moments \(s<c\). At moving \(B\le L^{D_*}\), take \(A=C_2\sqrt{\log(eB)}\) and \(H,H'>D_*(c+1)\). Equations (1)–(3) give the actual finite-octave tail \(O(K B^{-c}\sqrt{\log(eB)})\) throughout that range. Apply the independent large-barrier bound for \(B>L^{D_*}\) to obtain the claimed uniform moment, choosing a tail exponent below both \(c\) and the large-barrier exponent. No independence between root and square or between selected grade and endpoint mark was used.

**Priority.** The complete-future comparison, Selberg argument, packed-arm capacities, expected surviving label bound, and square marginal tightness all come from the earlier cited sources. The finite prime-square moment combines them with the parameterized large-barrier square descent. The mark-linear lower square comparison was already explicit. The upper comparison in (3) uses their expected label count on every surviving physical progression; the first checkpoint's three-arm progression loss was unnecessary.
