# A uniform moment of the actual all-time minimum on prime squares

**Subsequent source audit.** The finite moment conclusion and the large-barrier descent argument (2) stand. PR225's stronger local odd-class law makes the three-particle step in the small/medium-barrier proof unnecessary. A [shorter proof](SHARPENED_MINIMUM_TRANSFER.md) also improves the limiting moments to every \(s<c\). The original derivation remains below for checkpoint continuity.

Let \(p\) be uniform on the primes in a nonempty octave \((P,2P]\), and \(m(n)=\min_{j\ge0}T^j(n)\) for the positive shortcut. Under the repository's pinned ordinary minimum bound of Nashida, there is an absolute \(\sigma>0\) such that
\[
 \sup_{P}\ \Pr\{m(p^2)>B\}\ll B^{-\sigma}\quad(B\ge1),\qquad
 \sup_{P}\ \mathbb E[m(p^2)^s]<\infty\quad(0<s<\sigma).              \tag{1}
\]
The same holds for uniform odd-square parameters. This is a written deduction with the same external minimum estimate, counted fusion and physical three-grade limit as its inputs. Constants here are ineffective. The finite-octave conclusion controls exceptional inputs with a height-dependent minimum, beyond tightness or positive moments in weak limits. Combine with the [root moment](PRIME_ROOT_TAIL.md) to obtain a uniformly integrable positive power of \(\max(m(p),m(p^2))\). For the finite calendar failure this controls actual large minima; a power estimate for a discrepancy between a finite minimum and an all-time minimum would require a corresponding uniform clock rate.

Write \(L=\log P\). We can suppose \(L\) large, since bounded \(P\) permits only bounded square minima. The cutoff constant \(D_*>0\) below is fixed before applying the estimates for smaller barriers.

## Large barriers from the physical square descent

For fixed \(D_*\) sufficiently large there exists \(\sigma_1>0\) such that, even without any ordinary minimum estimate,
\[
 \Pr\{m(p^2)>B\}\ll B^{-\sigma_1}\qquad(L^{D_*}\le B\le 4P^2).       \tag{2}
\]
Use the actual square descent proof [PR225, sections 1–3](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_DESCENT.md), with a real error parameter \(w\) in place of every probability-budget \(\log L\), while retaining the actual clock/size parameter \(L\). Here are the details for uniformity. Choose the translated-interval compression exponent \(\theta=.99\) from its section 2. Fix \(D\) large, and then \(H\) large, so that for all \(\log L\le w\) and \(h\le C_2L\) the suffix union with \(K=\lceil e^{Dw}\rceil\), \(m_0=\lceil\log_2(K+1)\rceil\), costs at most \(C e^{-12w}\):
\[
 K^\theta\{2h e^{-2H^2w}+C h^2/K\}\ll e^{-12w}.
\]
For each possible retained suffix on a Haar binary input its \(j\)-prefix satisfies \(|g_j-j/2|\le H\sqrt{jw}\), \(E_j\le K/4\); the mean of its affine intercept is \(j/4\). The \(K^\theta\) factor counts distinct grade-and-state pairs after reading the first \(m_0\) digits of the input interval of possible offsets. During these initial digits the old intercept, formerly at most \(K/2\), grows to at most \(K^2\) for large \(K\). The suffix multiplier is at most \(\exp(-\nu j+H\log(3)\sqrt{jw})\), where \(\nu=\log2-(\log3)/2\); at \(j\ge C_3 w\) it contracts the former \(K^2\) to at most one. Therefore every terminal block intercept resets to \(\le K/2\).

At a candidate grade \(k\) and date \(s\), write \(V=2L+\log(3^k2^{-s})\), \(S=\min(2L-V,V)\). The quadratic floor grid of the cited section 1 has total variation error \(O(e^{-S/8})\) for a whole \(h\)-bit bad set, provided \(h\log2\le S/32\), for uniform odd integer parameters. Use the original first block \(h_0=\lfloor L/4\rfloor\) with the at-most-four-root Haar domination. Its chance of any grade/intercept failure is \(O(e^{-12w})\) by the same one-arm bounds. Subsequent blocks have \(h=\lfloor S/64\rfloor\) until \(V\le J_0w\), where \(J_0\) is a sufficiently large constant after \(D,H\). Choose a fixed \(a>0\) sufficiently small after \(J_0,D,H\) and restrict \(w\le aL\). Then \(S\) at the first cut is \(\gg L\) by the initial grade bound and \(S\ge J_0w\) through the subsequent macroscopic cuts with \(V\ge L\); in the remaining regime \(S=V>J_0w\) until the last block. Thus \(h-m_0\ge C_3 w\), and \(e^{-S/8}\ll e^{-12w}\). On every good block the grade error \(m_0+H\sqrt{hw}\) is at most \(\nu h/(2\log3)\). Each \(V\) drops by at least \(\nu h/2\), and the total elapsed clock is at most \(C_2L\) for a fixed absolute \(C_2\), by telescoping these drops. Union over all \(O(L^2)\) dates and grades before following any path. At the stopping cut \(V\le J_0w\), the true state is \(\le4e^{J_0w}+K/2\le e^{G w}\) for a fixed \(G\) chosen after \(J_0,D\). All bad odd parameters together have probability \(O(L^2e^{-12w})\). Passing to primes costs only \(O(L)\). The powers of \(L\) are absorbed since \(w\ge\log L\).

Take \(D_*=2G\) enlarged if necessary and \(w=\min(aL,(\log B)/(2G))\). Then \(w\ge\log L\) for all sufficiently large \(L\) in the stated range and \(e^{Gw}\le B\). Also \(w\gg\log B\) since \(\log B\le 2L+\log4\). This proves (2) including polynomial-size barriers. For \(B>4P^2\) the probability is zero.

## Finite control of marked arms at a power-height square cut

Take fixed terminal power \(\beta=1/2\), \(t=\lfloor(2-\beta)L/\nu\rfloor\), and \(B\le L^{D_*}\). For any chosen fixed \(H_1\), the probability that the physical intercept exceeds \(L^{D_1}\) at some time up to \(t\) is \(O_{H_1}(L^{-H_1})\), with \(D_1=D_1(H_1)\). This is the cited physical square descent and its first-passage clock, with a larger \(D_1\) for the intermediate intercept as in its sections 2–3. There are constants \(C,c'>0\) such that, for \(1\le A\ll\sqrt{\log L}\),
\[
 \Pr\{|Q_t(p^2)-t/2|>CA\sqrt L\}
 \ll (1+A)e^{-c'A^2}+O_{H_1}(L^{-H_1}).                            \tag{3}
\]
The implicit upper multiple allowed in \(A\ll\sqrt{\log L}\) is any fixed one. To check the finite uniformity, use [PR225 fixed macroscopic cuts and its prime sieve](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/SQUARE_GRADE_AND_MINIMUM.md) and [its sub-Gaussian grade scan](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md). The initial native square word has a bounded-density Haar majorant for either sampler. Use a fixed number of subsequent blocks of lengths between positive multiples of \(L\), with the prescribed small upper multiple. Subdivide an accumulated starting grade band of width \(O(A\sqrt L)\) into \(O(1+A)\) groups of width at most \(\lceil\sqrt h\rceil\). The allowed physical offsets on a group's projected baseline are bounded by \(3^{\lceil\sqrt h\rceil}+L^{D_1}+2\). On the \(h\)-bit grid the centered internal fluctuation is \(O(A\sqrt h)\) except on Haar mass \(O(e^{-c'A^2})\), with the scan constants for **one fixed** rectangular amplitude. The physical grid domination has additive \(O(P^{-\kappa})\) from its actual proof (sieve remainder \(O(D_{\rm sieve}^6(P^{1-\delta/8}+1))\) before normalizing), uniformly over these grades and bad sets. The fresh scale bounds hold since \(A\sqrt L=o(L)\). A union over the groups and fixed blocks, without conditioning on the actual history, proves (3).

On the event in (3) with the intercept bounded choose an integer lower grade \(k_0=\lfloor t/2-CA\sqrt L\rfloor\), sufficient after possible rounding, and put \(Y=3^{k_0}P^2/2^t=P^{1/2+o(1)}\). The terminal state is an actual member of
\[
 \{3^e v+d:0\le e\le C_4(1+A)\sqrt{\log Y},\quad
          0\le d\le \exp(C_4(1+A)\sqrt{\log Y})\},
 \qquad v=\lfloor 3^{k_0}p^2/2^t\rfloor .
\]
The \(d\)-bound absorbs both its rounding and \(L^{D_1}\). Each \(v\) on two covering ordinary octaves has probability \(O(1/Y)\) by the monotonicity and Brun–Titchmarsh argument in that same source; endpoints contribute \(O(1/Y)\). It suffices to bound the chance **some** arm has \(m>B\) for a uniform source on one covering octave. Write \(\lambda=\log Y\asymp L\) for that octave's log height.

Use [PR225 packing, sorted comparison and binary capacity](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md). We give the changes needed to make the barrier move. At burn length \(m_1=\lceil C_5(1+A)\sqrt\lambda\rceil\) its proof gives an expected total neighboring capacity \(O((1+A)\sqrt\lambda)\): the log initial residual weight and the initial width have this order, and its contraction rate is absolute. Each retained state is \(3^K u+c_0\) on the unread prefix variable, \(K\le C_6(1+A)\sqrt\lambda\), \(\log(2+c_0)\le C_6(1+A)\sqrt\lambda\). The capacity expectation also holds on the ordinary octave by full-period domination. All paths through an additional \(s=\lfloor\eta\lambda\rfloor\) dates exceed \(B\) by the halving bound, uniformly for \(L^{-1/8}\ll\eta\ll1\) below a sufficiently small absolute ceiling, as \(B\le L^{D_*}\).

The first label in a prefix-sorted list has probability at most
\[
 C K_{\mathrm{N}} B^{-c}
   +C (1+A)(\log\lambda)/\sqrt\lambda
   +C\sqrt{\log(2\lambda)/\lambda},
\]
where \(K_{\mathrm N}\) is Nashida's constant. Indeed its conditional source is an ordinary progression of modulus \(3^K\), and the cofactor endpoints differ from octave endpoints by at most \(\exp(O((1+A)\sqrt\lambda))\), after reduction of the intercept. The cofactor size is \(\exp(\asymp\lambda)\); these shifts cost at most \(e^{-c_0\lambda}\). Apply [(1) of the finite three-arm theorem](FINITE_THREE_ARM.md). If any later arm is marked and the first one is unmarked, there is a consecutive sorted pair with an unmarked lower and a marked upper member. This implies that they fail counted fusion through \(s\). The Haar weight of those prefixes is at most \(C\Lambda_i/\sqrt{s}\) from the same scalar estimate as PR225, where \(\sum_i\Lambda_i\) has the capacity expectation above. The ordinary uniform prefix weight has relative factor \(1+O(e^{-c_0\lambda})\).

On **each single failing prefix**, the upper endpoint is itself an ordinary progression with log modulus at most \(C(s+m_1)\) and cofactor log size \(\asymp\lambda\). Its intercept reduction again shifts the cofactor interval by at most \(\exp(O(m_1))=e^{o(\lambda)}\) by the word-intercept bound in the packing proof. In this range \(m_1=o(\eta\lambda)\). Thus its conditional chance of \(m>B\) is at most
\[
 C K_{\mathrm N}B^{-c}+C\eta\log(e/\eta)+C\sqrt{\log(2\lambda)/\lambda}.
\]
This uses the finite three-arm result with \(q\le\exp(C\eta\lambda)\); its universal \(L^{1/4}/L\) floor and interval-end costs are absorbed. The ordinary cofactor satisfies \(B\le U^{1/2}\) in every application. All constants here can be chosen uniformly for \(A=O(\sqrt{\log L})\). Multiplying the conditional estimate by the prefix weight, summing the sorted capacities and including the first label gives the all-arm bound
\[
 C(1+A)\left[
  K_{\mathrm N} B^{-c}/\sqrt\eta
 +\sqrt\eta\log(e/\eta)
 +\sqrt{\frac{\log(2L)}{\eta L}}
 +\frac{\log(2L)}{\sqrt L}\right].                                    \tag{4}
\]
This is a finite estimate conditional only on an ordinary binary prefix where explicitly stated. It requires no convergence rate for a fixed-mark natural density.

Take a fixed \(0<u<\min(c,1/(8D_*))\), choose \(\eta=\eta_0 B^{-u}\) with \(\eta_0>0\) an adequately small absolute constant, and \(A=C_7\sqrt{\log(eB)}\). Then \(\eta\gg L^{-1/8}\); \(C_7,H_1\) in (3) can be fixed so that its grade and intercept failures are \(O(B^{-u})\) over \(B\le L^{D_*}\). The first two terms in (4), including the factor \(1+A\), are \(O(B^{-u/4})\). The last two have the same bound since \(B\le L^{D_*}\) and \(uD_*<1/8\). Adjusting constants on the bounded-barrier range gives the small- and medium-barrier estimate with this positive exponent. Combine with (2) for (1), and integrate the tail for \(s<\sigma=\min(\sigma_1,u/4)\).
