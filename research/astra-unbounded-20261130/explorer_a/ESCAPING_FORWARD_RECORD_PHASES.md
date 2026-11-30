# Opposite phase laws in the past and future of an ordinary escaping trajectory

**Prior record law.** The moving ordinary canonical real fibres projected to this solenoid were previously shown to approach Haar at much finer growing resolutions in mean along the crossing list, with a sharp opposite high-resolution test. The pathwise lacunary phase average below uses a single incoming residual throughout, including weighted pathwise tests, and the calibrated-floor statements concern actual positive vertices. The lawwise fixed-resolution record limit was already known. [Earlier growing-resolution record theorem](https://github.com/GettysburgResearch/collatz/blob/87be3aa8837ecc64e83075d7571c6ab9e1646c2b/research/astra-global-rigidity-20261128/mass/ORDINARY_SOLENOID_SECTIONS.md).

Suppose \(a\) is a fixed positive nonperiodic odd ternary unit on an actual escaping component. Sample a natural infinite incoming ray through \(a\) using \(Q_a\), and append the *deterministic* forward odd orbit \(a_j=U^j a\), \(j\ge0\). For an odd site \(v\) on this two-sided path let \(R_v\) be the real affine correction from its infinite past, \(L_v=v-R_v>0\), and
\[
              P_v=\pi(R_v,v)=\pi(-L_v,0)
        \quad\text{in } \mathcal S=(\mathbb R\times\mathbb Q_3)/\Delta\mathbb Z[1/3].
\]
Let \(E_j=\sum_{i<j}v_2(3a_i+1)\) and \(A_j=3^j2^{-E_j}\). Set \(j_0=0\) and take \(j_{m+1}\) to be the first \(j>j_m\) with \(A_j\ge8A_{j_m}\). These are records of the true homogeneous multiplier measured from \(a\).

**Written theorem under the ordinary inverse-ray inputs.** Almost surely, on this *same two-sided positive trajectory*:

* Along the ordinary inverse odd dates, the empirical law of \(P_v\) is the projected stationary affine law \(\bar\nu\), singular to solenoid Haar.
* Along the deterministic forward multiplier records \(a_{j_m}\), the empirical law of \(P_v\) is solenoid Haar. The same result holds for the real numbers \(L_{a_{j_m}}\) modulo any fixed positive period. For any prescribed bounded deterministic sequence of weights on the records, all weighted nonconstant character averages tend to zero. Countably many tests, periods and weight choices can be imposed simultaneously.
* In particular, along these forward records the integer parts \(\lfloor L_{a_{j_m}}\rfloor\) equidistribute modulo every fixed positive integer. Their finite raw Collatz parity words have fair frequencies, also jointly with any finite native-orbit mark of the record sites having a limiting frequency. Here it is the **rounded residual** that supplies the variable integer.

The law at the incoming end is the pushforward of the previous joint stationary-ray theorem; the statement about each growing forward record sequence uses the earlier fixed-root Hausdorff comparison and the fact that this future is independent of the incoming sample. Both apply to the same real parameter \(L_a\). This proves a necessary phase transition for a hypothetical positive escaping component. The two sampling directions and clocks differ, and the measure at a moving integer root may tend to Haar in averages despite singularity at every fixed root.

## The incoming and outgoing coordinates

By [the ordinary stationary-ray theorem of PR222 at df768cc753e902553a54333e65e9188cb275a91a](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md), the empirical law of the full \((R_v,v)\) on the ordinary incoming odd dates is \(\nu\). The quotient is continuous and subtracting the integer diagonal gives the second expression for \(P_v\). The projected law is singular to Haar, as follows either from the countable quotient sheets of the singular joint law, or the disjoint tripling translates in the [stationary decoder](STATIONARY_SOLENOID_DECODER.md), since tripling preserves Haar and invariant Lebesgue components need not be invoked. For the first argument, the projection of a Haar-null Borel set in \(G\) is Haar-null in \(\mathcal S\): use the countably many translates of a fundamental domain and its Haar dictionary. [Weaver 19/v2, §§6, 8, 11](https://rstation.ai/problems/collatz/papers/19/v2).

The exact affine recursion gives \(L_{a_j}=A_j L_a\). Because \(a_j\to\infty\) on escape and the product of the ordinary simple-orbit correction factors is bounded below by a positive constant, \(A_j\) tends to infinity. Indeed \(a_j=A_j a\prod_{i<j}(1+1/(3a_i))\). The one-step multiplier is at most \(3/2\), so
\[
                        8\le A_{j_{m+1}}/A_{j_m}<12.                 \tag{1}
\]
In the incoming direction the analogous multiplier is selected *from the random word* and depends on \(L_a\). The estimate below applies in the increasing forward direction because the sequence in (1) is determined by the fixed ordinary root.

## A real metric estimate at every prescribed bounded-ratio lacunary sequence

Let \(B_m>0\) with fixed \(1<q\le B_{m+1}/B_m\le Q<\infty\), and let \(|w_m|\le1\) be deterministic complex weights. Fix \(t\ne0\). For
\[
        H_N(x)=\frac1N\sum_{m=1}^N w_m e^{2\pi i tB_m x},
\]
one has \(\int_I |H_N(x)|^2\,dx=O_{I,t,B_1,q}(1/N)\) on each compact interval \(I\). The diagonal terms contribute \(O(|I|/N)\). For \(j>i\) the off-diagonal integral is bounded by \(1/(\pi |t||B_j-B_i|)\), and \(\sum_{j>i}1/|B_j-B_i|\) is bounded uniformly over the finite cutoffs by \((1-q^{-1})^{-1}\sum_j j/B_j<\infty\).

Put \(g(r)=r\sqrt{\log(1/r)}(\log\log(1/r))^3\) at small \(r\). For fixed \(\delta>0\) cover \(\{|H_N|>\delta\}\cap I\) by all cells it meets on a mesh \(r_N=c_{\delta,t}/B_N\). Since \(\|H_N'\|_\infty\le2\pi |t| B_N\), the whole union lies in \(\{|H_N|>\delta/2\}\) on a fixed slightly larger interval, at total Lebesgue length \(O_{\delta,I}(N^{-1})\). Its \(g\)-cover cost is
\[
                 O_{\delta,I,t,B_1,q,Q}(N^{-1/2}(\log(2+N))^3),
\]
since \(\log B_N=O(N)\). Along \(N_k=\lfloor(1+\eta)^k\rfloor\) for fixed \(0<\eta<1\) these costs sum and the meshes shrink to zero. The limsup bad set has zero Hausdorff \(g\)-measure. Release rational \(\delta>0\), interpolate consecutive \(N_k\)'s using \(|w_m|\le1\), then let \(\eta\downarrow0\) countably. Consequently \(H_N(x)\to0\) for \(\mathcal H^g\)-almost every \(x\).

[The ordinary real fibre estimate](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) states that the fixed-root law of \(R_a\) is absolutely continuous with respect to \(\mathcal H^g\). Translation and reflection give the same property for \(L_a=a-R_a\). Apply the metric estimate at \(B_m=A_{j_m}\). On the actual real leaf \(\pi(x,0)\), the solenoid characters are \(e^{2\pi i t x}\), \(t\in\mathbb Z[1/3]\), up to a harmless reversal of their indexing sign. Countably many applications prove the first forward assertion by the character criterion. The ordinary circle of any prescribed period uses \(t\) in its reciprocal integer lattice. For the integer-part residue modulo \(M\), approximate the \(M\) unit cells in \(\mathbb R/(M\mathbb Z)\) by continuous tests from above and below. Uniform circle measure gives zero mass to their endpoints. Terras's parity-word permutation modulo \(2^h\) gives the fair \(h\)-word statement by applying this conclusion with \(M=2^h\). To carry a fixed deterministic finite mark, use each of its indicator weights and separate the constant Fourier coefficient.

One can recenter the fixed root at any of countably many ordinary vertices along this one escaping future, use any fixed record ratio \(q>1\), or retain any fixed positive-frequency set of the record indices. The statement for each such choice has probability one. No unproved nonlinear invariance of Fourier decay is used: the known estimate for the **logarithm** of the survival mark would not on its own supply decay of the linear coordinate's Fourier transform. The metric proof establishes Cesàro equidistribution, without claiming convergence of each individual pushforward in the moving sequence.

An abstract two-sided trajectory can have different empirical laws at its two ends. Here the deterministic growing future is extra information unavailable for a nonordinary comparison, but the estimates alone do not prohibit it. In particular a fair finite word at a rounded residual does not fix any prescribed original integer's entire forward itinerary.

## Ordinary forward dates with a genuinely descending rounded shadow

One can choose comparable lacunary record scales so that **every future prefix from the native vertex has gain at least one**. For \(8^m\), take the last odd index below that multiplier, then choose an index of minimum \(A_j\) throughout the remaining tail. This exists since \(A_j\to\infty\). Write \(i_m\) for this index, \(B_m=A_{i_m}\), \(y_m=a_{i_m}\). The first crossing has multiplier less than \((3/2)8^m\), hence \(8^m\le B_m<(3/2)8^m\). The selected \(i_m\)'s are strictly increasing. The normalized multiplier from \(y_m\) is at least one at every future odd date by construction. It is at least one at every intervening raw date too: after the one odd step each remaining halving decreases the multiplier down to its odd endpoint. Consequently \(T^r y_m\ge y_m\) for every \(r\ge0\), and its odd count \(Q_r(y_m)\ge r\log_3 2\).

Fix \(0<\lambda<1/\log2\) and \(h_m=\lfloor\lambda\log B_m\rfloor\). On almost every sampled incoming ray, for every sufficiently large \(m\), the positive integer
\[
                        z_m=\lfloor B_m L_a\rfloor
\]
has a genuinely descending initial raw orbit. At each subblock of its first \(h_m\) bits of length \(r\ge K\log(2+h_m)\), the odd count lies between \(.47r\) and \(.53r\), for sufficiently large absolute \(K\) (the onset can also depend on \(\lambda\)). For \(K\log(2+h_m)\le r\le h_m\),
\[
 T^rz_m\ \le\ e^{-(\log 2-.53\log3)r} z_m+O(h_m^{C}),\qquad
 Q_r(y_m)-Q_r(z_m)\ge(\log_3 2-.53)r .
\]
In particular **the native and rounded trajectories never meet at a common raw date through \(h_m\)**, even if one allows unequal odd counts.

Indeed, for real \(x\) in a fixed compact interval and ordinary \(z=\lfloor B_mx\rfloor\), uniform binary residues and the raw parity-word bijection give all the indicated subblock controls off usual Lebesgue length \(O_A((\log B_m)^{-A})\), choosing \(K=K_A\). Use a union over \(O(h_m^2)\) subblocks, a Chernoff bound for each fair word, and the period error \(O(2^{h_m}/B_m)\). The exception is a union of cells of length \(1/B_m\), up to two harmless boundary cells. Its \(g\)-cover cost is \(O_A((\log B_m)^{1/2-A}(\log\log B_m)^3)\), summable over \(m\) for instance with \(A=4\). Thus the fixed-root Hausdorff comparison proves the word controls at **every sufficiently late selected site**, not just in mean. The exact forward affine offset is half the sum over odd departures of their ensuing suffix multipliers. All suffixes of length at least \(K\log(2+h_m)\) have multiplier at most \(e^{-(\log 2-.53\log3)r}\); shorter ones have multiplier at most \((3/2)^{K\log(2+h_m)}\). This proves the physical upper bound. Finally \(y_m\asymp_a B_m\), while \(z_m\le aB_m\); the polynomial error and contracted leading term are both \(o(y_m)\) for the stated \(r\). A physical meeting even earlier would persist to such a date, which is impossible since the native state is then at least \(y_m\). One can include any prescribed polynomial in \(\log B_m\) number of bounded integer translates of the tested floor by increasing \(A\).

## The calibrated floor changes its grade behavior across the fixed root

On the escaping component \(C\) write \(H(n)\) for the homogeneous height and \(b(n)\) for its integer odd grade, as in the [ordinary ranked boundary theorem](../explorer_c/WELL_ORDERED_ORDINARY_RANK_SPECTRUM.md). The following holds **pointwise for every fixed \(c>0\)**. Take any sequence \(y_i\in C\) with \(b(y_i)\to+\infty\), put \(z_i=\lfloor cH(y_i)\rfloor\), and retain those indices for which \(z_i\in C\). Then
\[
                        |b(z_i)-b(y_i)|\longrightarrow\infty.
\]
Suppose to the contrary a bounded relative grade recurs. The marks \(n/H(n)\) lie in a fixed compact subinterval of \((0,1]\). Since \(H(y_i)\to\infty\), the ratios \(H(z_i)/H(y_i)=2^{k_i}3^{b(z_i)-b(y_i)}\) stay in a compact positive interval. Pass to fixed integers in the two exponents, hence a fixed ratio \(r\). Now \(b(z_i)\to+\infty\), so \(z_i/H(z_i)\to1\) by the positive-rank tail result. This gives \(r=c\). But then \(0\le H(z_i)-z_i=cH(y_i)-\lfloor cH(y_i)\rfloor<1\). At every positive escaping odd vertex the additive defect \(H(z)-z\) is strictly greater than one, by its positive series and the impossibility of an infinite all-odd word. At an even vertex it scales by the initial power of two. This proves the claim. [Positive-rank tail](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md) · [Positive escaping defect](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md).

For the **one** coefficient \(c=L_a/H(a)\) selected by the incoming natural ray, the exact identity \(L_v=cH(v)\) holds everywhere on the two-sided trajectory. At every sufficiently high shell exit in the incoming direction, PR222's solid integer block around the floor of the physical homogeneous coordinate gives \(H(\lfloor L_v\rfloor)=H(v)\); in particular the relative odd grade there is zero. At every future sequence with grade tending to positive infinity the just-proved pointwise test excludes even a bounded relative grade, whenever the floor is in \(C\). This conclusion concerns actual ordinary inputs in both directions. It supplies no fixed-source recurrence of the incoming merger on the future spine.
