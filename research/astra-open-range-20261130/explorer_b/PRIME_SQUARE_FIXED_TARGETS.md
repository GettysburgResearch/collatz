# Prime-square predecessors of every fixed positive ternary unit

**Source-qualified written theorem.** Let \(T(n)=n/2\) at even integers and \(T(n)=(3n+1)/2\) at odd integers. For every fixed positive \(a\) coprime to three,
\[
  \liminf_{N\to\infty}
   \frac{\#\{N<p\le2N:\ p\text{ prime and }T^j(p^2)=a
                      \text{ for some }j\ge0\}}{\pi(2N)-\pi(N)}>0.         \tag{1}
\]
More generally every binary mark invariant along edges above a fixed barrier, whose ordinary lower octave density is positive, has positive lower octave proportion on prime squares. Thus universal convergence is equivalent even to **upper relative density one** of convergence among the prime squares, counted by their prime parameters. The result does not prove that this upper density equals one. The abundance of primes used in the proof is unconditional.

The positive-target input is the [all-arm supply theorem](../explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md). Its lower bound may be arbitrarily small. A fixed-cut grade error assessed only on the whole source octave cannot be subtracted against it. We establish instead a positive fraction of suitable primes **in each individual terminal fibre**, with constants independent of which fibres carry the mark.

## 1. The terminal fibres

Write \(L=\log N\), \(\nu=\log2-\tfrac12\log3\), \(\beta=1/10\), and
\[
  t=\lfloor(2-\beta)L/\nu\rfloor,\quad
  k_*=\lfloor t/2-R\sqrt L\rfloor,\quad
  \alpha_*=3^{k_*}/2^t,\quad Y=\alpha_*N^2=N^{\beta+o(1)} .
\]
The fixed constant \(R\) will be chosen below independently of the target. For each integer \(v\in[Y,2Y)\), use the full parameter interval
\[
             I_v=\{x>0:\ v\le\alpha_*x^2<v+1\}.
\]
These fibres lie in \([N,2N]\) for all large \(N\), up to one endpoint prime. Their lengths \(M\asymp N/Y=N^{0.9+o(1)}\) uniformly. By [Guth and Maynard, Corollary 1.3 and its proof in §13.2](https://doi.org/10.4007/annals.2026.203.2.6), each contains \((1+o(1))M/L\) primes, uniformly in \(v\). Their theorem applies for lengths from \(x^{17/30+\varepsilon}\) to \(x^{0.99}\); both inequalities hold with constant power margins here.

We prove, with fixed \(R,C\), that at least half of the primes in **every** \(I_v\) have
\[
  \max_{j\le t}|Q_j(p^2)-j/2|\le (R/2)\sqrt L,\qquad
  E_t(p^2)\le\exp(C\sqrt L),                                            \tag{2}
\]
where \(Q_j(x)\) counts odd steps and \(T^j(x)=3^{Q_j(x)}x/2^j+E_j(x)\). In particular every one of their physical states up to date \(t\) exceeds \(\exp(\beta L-O_R(\sqrt L))\).

## 2. Comparing binary tests inside one fibre

At a stage \(L/5\le s\le t\) let \(k\) be any integer in \(|k-s/2|\le(3R/4)\sqrt L\). Put \(\alpha=3^k/2^s,\ Y'=\alpha N^2\). For \(h\le c\min(L,t-s)\) let \(P=2^h\), with a sufficiently small fixed absolute \(c>0\). A test on \(z=\lfloor\alpha p^2\rfloor\bmod P\) is an arbitrary set of residue classes \(F\), with fair model rate \(b=|F|/P\). Uniformly in all these choices,
\[
 \frac{\#\{p\in I_v:\ z\bmod P\in F\}}{M/L}
                       \le C_0 b+O_A(L^{-A})                             \tag{3}
\]
for every fixed \(A\). The constants in the remainders may depend on fixed \(R,A\). The multiplicative constant \(C_0\) can be chosen independently of \(R\). We give details because losing a factor \(L\) in this comparison would destroy the fixed-width diffusive grade estimate.

For \(Y'\ge N^{3/4}\), take a fixed small \(\delta>0\) such that \(\alpha\le N^{-\delta}\), \(M^2\alpha\ge N^\delta\). These hold for all large \(N\), by \(s\ge L/5\) and \(M^2\alpha\asymp Y'/Y^2\). Choose \(c\log2<\delta/64\), so \(P\le N^{\delta/64}\). On multiples \(n=q u\) in \(I_v\), \(q\le N^{\delta/32}\), the quadratic second-derivative bound at frequency \(j\) for \(\{\alpha n^2/P\}\), normalized by \(M/q\), is
\[
        O\big(q\sqrt{j\alpha/P}+1/(M\sqrt{j\alpha/P})+q/M\big).
\]
Use Erdős–Turán at \(j\le N^{\delta/4}\). Summing the interval discrepancy over at most \(P\) cells gives \(O(N^{-\delta/8})\) discrepancy for every \(F\). This is the [quadratic grid calculation](SQUARE_GRADE_AND_MINIMUM.md#2-upper-sieve-for-the-quadratic-phase-grid-on-prime-parameters), with the true interval length \(M\) in its denominator. Every derivative in the estimate is constant or monotone on the full fibre.

For \(Y'<N^{3/4}\), the continuous image \(\alpha I_v^2\) is exactly the interval \([(\alpha/\alpha_*)v,(\alpha/\alpha_*)(v+1))\) of length \(V=Y'/Y\). The inverse square-root Jacobian varies there by a relative \(O(1/Y)\). The fraction of a uniform real interval of length \(V\) passing the residue test differs from \(b\) by at most \(2P/V\), by deleting its incomplete end periods. Since \(k-k_*=(s-t)/2+R\sqrt L+(k-s/2)+O(1)\),
\[
  \log V \ge \nu(t-s)+\tfrac14R(\log3)\sqrt L-O(1).
\]
Choose \(c\log2<\nu/2\). Thus \(P/V\le O(e^{-c_R\sqrt L})\). The preimage of the successful residues has at most \(O(1+V)\) component intervals. Counting multiples of \(q\) in each incurs at most this many endpoint errors. Normalizing by \(M/q\) costs \(O(q(1+V)/M)=O(q/M+qY'/N)\). For the same small \(q\) this is a negative power of \(N\).

It follows in both regimes that the number of successful multiples of \(q\) in the fibre is
\[
                (M/q)\big(b+O(e^{-\gamma_R\sqrt L})\big)+O(1)           \tag{4}
\]
for some fixed \(\gamma_R>0\). The exponentially small error in \(\sqrt L\) must be retained under the upper sieve. Use the Selberg weights in [§2 of the fixed-cut paper](SQUARE_GRADE_AND_MINIMUM.md), at level \(D=\lfloor N^{\delta/1000}\rfloor\). With \(H=\sum_{j\le D}\mu^2(j)/\varphi(j)\gg\log D\), their formula gives, for squarefree \(d\),
\[
 \lambda_d=\frac{\mu(d)d}{H\varphi(d)}
       \sum_{\substack{r\le D/d\\(r,d)=1}}\frac{\mu^2(r)}{\varphi(r)} .
\]
Other weights vanish. In particular \(|\lambda_d|\le d/\varphi(d)\ll L\). For the last bound use \(d/\varphi(d)=\sum_{j\mid d}\mu^2(j)/\varphi(j)\), and sum \(1/\varphi(n)=n^{-1}\sum_{j\mid n}\mu^2(j)/\varphi(j)\) up to \(D\); the resulting Euler product \(\sum_j\mu^2(j)/(j\varphi(j))\) converges. Also
\[
 \sum_{d,e\le D}\frac1{[d,e]}
 \le\sum_{j\le D}\frac{\varphi(j)}{j^2}
                  (1+\log(D/j))^2\ll L^3
\]
by the gcd divisor identity. The signed main quadratic form is exactly \(1/H\). Expanding the nonnegative prime majorant and using (4) therefore gives at most
\[
        bM/H+O(ML^5e^{-\gamma_R\sqrt L}+D^2L^2).
\]
Both errors are \(O_A(M L^{-A-1})\), proving (3). Only tests on one specified binary residue grid were used; neither the prior orbit nor the prime parameter's selected grade was conditioned on.

## 3. Grade increments for shrinking blocks

We use the following [dyadic Haar bound](../explorer_a/SUBGAUSSIAN_GRADE_SCAN.md), derived by explorer A from the earlier PR222 residual packing and Leen's scalar counted-fusion tail. For a block of length \(h\), take *every* start \(3^e z+d\) for \(0\le e\le\lceil\sqrt h\rceil,\ 0\le d\le\exp(C\sqrt h)\), where \(z\) has binary Haar law. For \(B\ge1\), the probability that any arm accumulates at any date \(u\le h\) a grade differing from \(u/2\) by more than \(C_1 B\sqrt h\) is at most \(C_2e^{-c_1B^2}\). The constants depend only on \(C\).

Here is the argument. After \(m=\lceil C'\sqrt h\rceil\) steps of burn, [the mixed-family residual packing theorem](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) gives expected summed adjacent capacities \(O_C(\sqrt h)\) in its sorted list. At any date \(m+w\) the number of distinct affine endpoints is at most one plus the number of adjacent labels in that original list which have not counted-fused by \(m+w\). Applying the uniform [scalar remaining-time bound, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2) gives expected count \(O_C(1+\sqrt{h/(1+w)})\). Conditional on the bits at \(m+w\), each retained arm has a fair sequence of future parities, since the unread bits have odd affine coefficient. All paths accumulating different grades before fusion retain their own accumulated grades; only their **future increments** are identified.

The first \(m+1\) ticks cost \(O_C(\sqrt h)\) deterministically. Divide the rest into \([m+w,m+2w]\) for powers of two \(w\ge1\), truncating the last interval. The chance that any surviving arm has a centered increment in this window of magnitude greater than \(B\sqrt h(w/h)^{1/4}\), at any prefix of the window, is at most
\[
       C(1+\sqrt{h/w})\exp[-cB^2\sqrt{h/w}].
\]
Condition on the left endpoint and use the fair maximal Hoeffding bound, then average the number of labels. The dyadic sum is \(O_C(e^{-c'B^2})\); the sum of all thresholds is \(O(B\sqrt h)\). The bound holds for the maximum of the entire paths. This argument also covers bounded \(h\) by enlarging \(C_1\).

Choose \(s_0=\lfloor L/4\rfloor\). Subsequently, while \(t-s>\sqrt L\), take the deterministic block
\[
                      h=\lfloor c\min(L,t-s)\rfloor .                  \tag{5}
\]
Number these blocks by \(j=1,2,\ldots\). They have \(c\sqrt L/2\le h\le cL\) for all large \(N\); the part with \(t-s\ge L\) has a fixed bounded number of blocks, and subsequent remaining times decrease geometrically. At a block beginning \(s\) cover the grade band \(|k-s/2|\le(R/2)\sqrt L\) by \(J_j\le C(1+R\sqrt{L/h})\) consecutive groups of integral grades, each having width at most \(\lceil\sqrt h\rceil\). Choose their least actual included grades as bases \(k_b\). They meet the hypotheses of §2.

On any true path with grade \(k_b+e\) in the group and current intercept \(E_s\le L^{D_0}\), its state belongs to
\[
  3^e z+d,\quad z=\lfloor 3^{k_b}p^2/2^s\rfloor,\quad
  0\le d\le 3^{\lceil\sqrt h\rceil}+L^{D_0}+1 .
\]
All quantities except \(d,e\) are fixed for this test. For each fixed exponent \(D_0\) and all sufficiently large \(N\), the last bound is at most \(\exp(3\sqrt h)\), uniformly over (5). For the Haar bound use the whole group simultaneously, including every possible value of the fractional part and of the current integer offset. Its exceptional event is just a subset of \(z\bmod2^h\). Apply (3) to this one set. With a fixed small \(\epsilon>0\), choose
\[
 B_j=C_3\sqrt{1+\log(1/\epsilon)+\log(j+1)+\log(2+J_j)}
\]
and \(C_3\) large so that the sum of the bad Haar rates over all groups in the \(j\)-th block, times \(C_0\), is at most \(\epsilon/(j+1)^2\). The additive \(O_A(L^{-A})\) errors in (3) are negligible even after all these polynomially many tests. We have thus bounded every prospective grade increment *before selecting a group*.

The sum of the resulting grade deviations is at most
\[
        \sum_j C_1 B_j\sqrt h
                \le C_{c,\epsilon}\big(1+\sqrt{\log(2+R)}\big)\sqrt L.   \tag{6}
\]
Indeed \(h\asymp_c L(1-c)^i\) after the initial bounded number of blocks, where \(i\) counts subsequent cuts until the stopping criterion. Floors do not spoil the comparison since these heights are \(\gg_c\sqrt L\). The series \(\sum_{i\ge0}(1-c)^{i/2}\sqrt{1+i}\) converges. In the first \(s_0\) steps the true square grade has maximum discrepancy at most \(C_\epsilon\sqrt L\), with failure at most \(\epsilon M/L\) primes in each fibre. To see this, apply Brun–Titchmarsh to each odd source class modulo \(2^{s_0}\), using \(M/2^{s_0}\ge N^{0.7}\) for large \(N\). Each odd square class has at most four square roots. This gives a fixed multiple of the Haar maximal Hoeffding probability on square residues. The final unexamined at most \(\sqrt L\) dates contribute at most \(\sqrt L\) deterministically. Now choose fixed \(R\) so large that (6), this initial tolerance and the last ticks together are at most \((R/3)\sqrt L\). This choice closes the induction within the \((R/2)\sqrt L\) band at every group selection. It leaves room for all endpoint rounding and for the positive margin in \(\log V\). Constants \(C_0,c,C_1,C_3\) in the choice are independent of \(R\).

## 4. The intercept on the same fibres

For completeness the intercept estimate can also be made uniform on each fibre. We use exactly the elementary reset test of [the square descent proof, §2](PRIME_SQUARE_DESCENT.md). Fix target log-power savings \(A_0=10\) and its sufficiently large exponent \(D_0\), and put \(K=L^{D_0}\), rounded upward. On the initial \(s_0\)-bit square word, the Haar estimate \(\mathbb E E_j=j/4\), summed over \(j\le s_0\), gives \(E_{s_0}\le K/2\) outside an \(O(L^{2-D_0})\) fraction. The same short-interval Brun–Titchmarsh and four-root domination apply on prime inputs.

At any subsequent deterministic cut \(s\) and each possible grade \(k\) in its chosen band, put \(z=\lfloor3^kp^2/2^s\rfloor\). Under \(E_s\le K/2\), all prospective physical states are covered by \(z+d,\ 0\le d\le K\). For the Haar block of length \(h\), after \(\lceil\log_2(K+1)\rceil\) bits the number of distinct grade-and-endpoint labels from these shifts is \(\le K^{0.99}\) on **every** burn prefix. The uniform suffix test in the cited reset proof has bad rate \(O(L^{-A_0-4})\). On success the previous physical intercept contracts to at most one more than \(K/4\) at the block end, giving \(E_{s+h}\le K/2\). The required suffix length \(h-\lceil\log_2(K+1)\rceil\gg_{D_0}\log L\) holds by (5). Apply (3) to each whole reset test, and sum over all cuts and grades before following the true path. This costs \(o(M/L)\) primes on each fibre. The \(\sqrt L\) remaining ticks give \(E_t\le(3/2)^{\lceil\sqrt L\rceil}(K+1)\) from \(E'=(3^b E+b)/2\). This proves the second part of (2). The reset tests and the group tests were united before trajectory selection, so their simultaneous good set gives the grade induction in §3. Fixing \(\epsilon\) sufficiently small there and using the uniform prime count in §1 proves (2) on at least half the primes in every fibre.

## 5. Actual target occurrence and the sufficient set

For a good prime on \(I_v\) write \(e=Q_t(p^2)-k_*\). Then \(0\le e\le 2R\sqrt L+2\). The actual terminal state is \(3^e v+d\), with a nonnegative integral \(d\le 3^e+\exp(C\sqrt L)\). Since \(\log Y\sim\beta L\), take fixed \(A\) so all such pairs satisfy \(e\le A\sqrt{\log Y}\), \(d\le\exp(A\sqrt{\log Y})\). Given a mark \(f\) in the theorem, the [positive supply of all arms](../explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) furnishes at least \(\delta_f Y\) integers \(v\in[Y,2Y)\) for all sufficiently large \(N\), on each of which **every** arm in this rectangle has mark one. On each such fibre at least half of its \(\asymp N/(Y L)\) primes satisfy (2), with their true paths above the mark's boundary until the cut. All these squares have mark one. Summing disjoint intervals proves the asserted positive lower parameter-octave proportion. No comparison between \(\delta_f\) and the grade failure probability is needed.

For \(f(x)=1_{\{\exists j:T^j(x)=a\}}\), edges preserve the mark away from \(a\), so they preserve it above any fixed barrier exceeding \(a\). For each \(a>0\) with \(3\nmid a\), use [Mazur's positive lower density of ordinary predecessors](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/) at the target \(2a\). Any positive start hitting \(2a\) under the ordinary unaccelerated map hits \(a\) in the shortcut orbit. If the odd acceleration skips \(2a\), its forced halving gives \(a\) directly. This exact ordinary-to-shortcut device is already used in [the prior semiprime sufficiency proof](https://github.com/GettysburgResearch/collatz/blob/a2d3f9c44c798c1956d29f88d12ccb2904cb0eb4/research/astra-collision-factor-bridge-20261128/SEMIPRIME_SUFFICIENCY.md). If the lower counting constant is \(d>0\) on \([1,X)\), retain at least \(dX/2-O(1)\) predecessors in \([dX/2,X)\). Double each of these into \([X,2X)\). Each image is still a predecessor, and the multiplicity is at most \(2+\lceil\log_2(2/d)\rceil\). This gives positive lower octave density as required. ProofAtlas reports a 388-file closure build at assembled pin c290ac229b379d2b51026d3e86140496870d6f39, with only the three standard Lean axioms at CollatzPredecessorDensity.predecessors_positive_lower_density. We have not rebuilt that external result here. This proves (1), including even ternary units.

If \(3\mid a\), an odd shortcut step cannot have a multiple of three as its output. All predecessors of \(a\) are therefore \(2^j a,\ j\ge0\), and at most one prime square reaches this fixed \(a\). Thus \(3\nmid a\) is exactly the condition for positive limiting lower prime-square supply.

If any integer misses one, its forward orbit contains an odd unit \(a\): take an odd iterate and its next odd iterate, which is prime to three. Every prime square reaching that \(a\) then misses one. The uniform lower bound in every sufficiently large parameter octave contradicts upper relative density one for convergence, including for initial segments by dyadic summation. The converse follows from universal convergence.

The earlier [PR224 near-equal prime products](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md) use two distinct primes and the ordinary Riemann hypothesis. The present result concerns the exact diagonal \(p^2\). Its dynamical inputs are the cited written residual packing, scalar synchronization, finite-family coalescing limit, progression comparison, and ordinary positive target supply. No complete local Lean proof of this theorem or its imported analytic inputs is asserted.
