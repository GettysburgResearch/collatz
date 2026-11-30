# Checkpoint 14: actual cofactor recurrence and the remaining arithmetic selection

**Status: written theorems with named prior inputs; not a proof of Collatz.** This checkpoint extends the independently fixed-ray analysis. Finite and formal verification, if added below, is separately identified.

## 1. Cofactors return into an independently preselected product ray

Source: explorer B, commit `4bbaaf35b27fc722d9f77e9b1463f5d08d744901`, [full proof](../../research/astra-unbounded-20261130/explorer_b/COFACTORS_RETURN_TO_THE_INDEPENDENT_PRODUCT_RAY.md).

Let \(A,C\) be independent natural odd inverse rays at nonperiodic positive odd roots prime to three. Almost surely, for **every** vertex \(y\) on \(C\), every fixed positive integer \(B\), and arbitrarily far vertices \(x\) on \(A\), that **same** \(x\) divides infinitely many actual vertices \(N\) of the already sampled \(C\), with
\[
q=N/x\in\mathbb Z_{>0},\qquad q\longrightarrow y .
\]
The first-hit raw and odd clocks of \(q\) and \(N\) to \(y\) agree modulo \(B\). Consequently one can select increasing \(x_j\) and increasingly outward \(N_j=x_jq_j\), with \(q_{j+1}\) actually visiting the previous literal product \(N_j\), and successively prescribed fixed clock moduli. This conclusion keeps both sampled natural laws and their independence. Finite nonperiodic exits give the analogous canonical statement at arbitrary odd unit roots.

This is stronger than the earlier divisor coverage, which left the quotient unrestricted. The earlier upper bound still implies
\[
x\le (\log N)^{1+o(1)}
\]
for all sufficiently high displayed incidences on the two independent rays. There is no third preselected quotient ray, and the \(q_j\) need not visit the previous \(q_{j-1}\). The destinations lie on the product spine. In particular the theorem supplies no descent below a hypothetical least counterexample.

### The bounded occupation variable and its normalization

The coordinator reconstructed the upper bound that makes this a probability-one theorem rather than merely a positive correlation calculation.

For a natural ray \(D\) at \(d\), a fixed positive \(s\) prime to six, \(I_L=[e^L,e^{2L}]\), and a fixed absolute large \(K\), set
\[
H_{s,L}(D)=\frac{s}{L}
 \sum_{\substack{v\in D\cap sI_L,\ s\mid v\\J_d(v)\le KL}}
 \frac1{v\,d(v)}.
\]
Here \(d(v)\) is ordinary predecessor density and \(J_d(v)\) is the actual odd depth. For every fixed \(s,d\), almost surely eventually \(H_{s,L}\le C_0\), with \(C_0\) absolute. The onset need not be uniform in \(s,d\). A deterministic bound \(O(s)\) follows from the cutoff and the uniform predecessor floor \(v d(v)\ge c_0\).

The needed upper occupation bound does not follow from a modular hitting lower bound. Its separate proof covers the wide logarithmic band by a bounded number of last-exit shells. The prior moderate-source transfer puts each reversed segment in \(T=O(\log H)\) physical ticks, apart from summable exceptions. For a fixed modulus \(s\), CRT makes the starting modular residue uniform independently of the fair bits, and both branch maps preserve that uniform law. The two-step contraction already established at checkpoint 13 gives geometrically summable covariances for fixed \(s\); hence the variance of the number of zero-residue visits is \(O_s(T)\). Chebyshev at the threshold \(2T/s+2\) costs \(O_s(T^{-1})\). This is summable on the geometric sequence of log heights. Summing the shell lengths gives \(O(L/s)\) visits eventually with an absolute constant, which proves the asserted normalized bound.

For fixed \(x\) the product occupation weights are \(x/(M N d(N))\) on \(N\in C\cap xI_M\), \(x\mid N\), with an actual odd-clock cutoff. The factor occupation weights are \(m/(Lx d(x))\) on \(x\in A\cap mI_L\), \(m\mid x\). The factors \(x,m\) compensate for the respective divisibility restrictions. The product sum is clipped at \(C_0\); the factor sum is clipped multiplicatively using \(H_{m,L}\). Their product is therefore bounded by \(C_0^2\), **independently of every subsequently chosen finite multiplier average**. At fixed outer parameters only finitely many \(x\) occur. The eventual upper bounds and deterministic \(O(x)\), \(O(m)\) bounds remove clipping in expectation in the stated iterated order.

### Harmonic dilation action: what it does and does not assume

The proof constructs one probability space from a common subsequence of normalized broad harmonic means, on the countable collection of ordinary cone labels, finite first-hit clock residue labels, and all their positive rational dilates with numerator and denominator prime to six.

Fixed ordinary shifts change these labels only on a set of density zero. For clocks this uses counted fusion before the trajectory can reach any of the fixed exceptional heights; the elementary lower bound \(T^t n\ge n/2^t\) ensures that condition. The property survives every fixed rational slope and floor. Moving fixed residue classes and the endpoints of a broad harmonic band then proves a measure-preserving action of the positive rational unit group. No unique limiting empirical law or ordinary joint density of scaled trajectories is asserted.

The invariant projection \(P\) is a conditional expectation and therefore preserves order. Finite averages over boxes of prime exponents approximate \(P\) in \(L^2\); these are genuine Følner sets of the rational multiplicative group. An ordinary interval of multipliers is not substituted for them. The spectral theorem expresses the correlations as integrals of characters, which are completely multiplicative on unit integers. The source-qualified PR224 estimate for **all** bounded multiplicative functions, including a fixed odd dilation, removes the centered factor-cone test uniformly in each spectral character. This is used only for fixed finite cylinder unions and fixed multipliers before the height limit.

Let \(D,U\) be finite factor- and product-ray cylinder unions, let \(h_r\) mark ordinary visits to the product root with raw/odd first-hit clocks \(r\bmod B\), and let \(g_r=f_Uh_r\). The exact cylinder probability \(d(N)/d(c)\) cancels \(d(N)\) in the product weight. Substitution \(N=xq\) leaves
\[
\frac1{3d(c)}\sum_r\langle h_r,T_xg_r\rangle.
\]
The factor \(1/3\) is the ordinary density of integers prime to six in the fixed-shift invariant harmonic tests. It is not independence of the two forward trajectories. The outer cancellation, spectral transfer and unit-integer harmonic mean yield the lower bound
\[
\frac{d(c)}{9B^2}\,Q_a(D)\,Q_c(U)^2-\varepsilon.
\]
The decisive positivity is
\[
\sum_r\langle h_r,Pg_r\rangle
 \ge \sum_r\|Pg_r\|_2^2
 \ge B^{-2}\left(\sum_r\int g_r\right)^2,
\]
because \(0\le g_r\le h_r\). The proof never treats \(P\) as scalar or claims ergodicity of this arithmetic dilation action. Incomparable component destinations would give mixed invariant overlaps, which can vanish and are left open.

### The order of limits gives almost sure, repeatedly usable multipliers

For a positive-probability measurable event \(E\), first approximate it by finite cylinder rectangles, refining the factor cylinders into disjoint sections. The sum of squared product-section probabilities is at least the square of the total event probability by Jensen. Only after this approximation is chosen is the common finite Følner set selected to handle the finitely many residue labels. The bound \(C_0^2\), independent of that set, controls the approximation error. Thus the iterated expectation of \(1_E Z\) stays positive.

Take \(E\) to mean that no \(x\in A\) above some fixed \(R\) has infinitely many successful product vertices. At each sufficiently large **fixed** outer scale \(L\), there are finitely many possible \(x\), all above \(R\). On \(E\) every corresponding inner sum is eventually zero as \(M\to\infty\), contradicting the positive iterated expectation. This is why the conclusion gives infinitely many products for each selected multiplier, rather than merely a succession of unrelated single incidences. Countable intersections over \(R,B\), followed by the actual conditional inverse-ray law at each outward \(y\), give the stated theorem.

The coordinator checked both unit-density factors, the cancellation of both predecessor densities, the cutoffs, the order of clipping removal, the dependence of the Følner set on the finite event approximation, and the countable passage to every outward vertex. No new computation or Lean formalization is claimed for this argument.

## Current closure gap

Even when \(q\) and \(xq\) reach the same literal ordinary vertex with both clocks agreeing modulo an arbitrarily prescribed fixed modulus, the Collatz map does not cancel the factor \(x\). The modulus is chosen before the multiplier, and no uniform size bound makes congruence become exact equality. Nor does the construction put all the successive quotients on one independently prescribed inverse ray. The theorem resolves a genuine recurrence question while preserving these remaining arithmetic distinctions.


## 2. The full real fibre of sharp signed products

Source: explorer C, `ff76ee5ce70084cd600a74adaffb1989bd42b42a`, [exact fibre](../../research/astra-unbounded-20261130/explorer_c/EXACT_REAL_FIBRE_AND_ORDINARY_DIAGONAL.md) and [ordinary sum steering](../../research/astra-unbounded-20261130/explorer_c/TWO_SIDED_ORDINARY_SUM_STEERING.md).

This completes the earlier real-cost bounds by identifying **every** attainable real limit, including the lower endpoint, along one sequence retaining longer and longer prefixes of a specified binary source. Write \(A=C_v(\infty)\), \(D=C_w(\infty)/3\), for the positive-coordinate word and the word at its negative triple. If both have infinitely many odd departures and finite correction sums, the real limits of the sharp lifts to a fixed odd \(n\) are exactly
\[
\left[\frac{2^m A+nD}{n-2^m},\,\infty\right),
\]
where \(m=M(n)\) is the previously proved sharp last-odd excess, and \(m=-1\) at \(n=1\). Otherwise there is no finite real limit. Each lift has \(w=-3v\) reaching zero and \(v\) first reaching an odd ordinary integer at the prescribed \(n\).

The stronger necessary inequality retains the signed prefix **and** the final signed odd contribution, which lie at disjoint dates:
\[
v\ge C_w(t)/3+2^m\alpha_f,\qquad
n\alpha_f=v+C_v(s)\ge v+C_v(t).
\]
This gives the exact lower endpoint after rearrangement and passage to the limit. Merely retaining one of these two contributions would give a weaker bound.

### The finite certificate supplies ordinary intervals, not just modular coverage

For two equal-grade words, the exact ordinary carry relation is
\[
2^tN=3^gM+C_1+C_2.
\]
The high block has \((t,g)=(22,14)\), \(q=2^{22}\), \(p=3^{14}\), and \(\lambda=p/q>1\); the low block has \((11,6)\) and multiplier \(729/2048\).

The new C++ program builds the presence bitset of the **ordinary nonreduced carry sum** by raw-date and two-grade dynamic programming. Nonnegative increments make its finite upper truncation exact. It checks:

- Every high reverse residue modulo \(p=4,782,969\) is attained by a carry sum in \([6q,16q)\).
- For **all** \(q=4,194,304\) starting residues, and each interval length from 1 through 94, the union of high-block images contains a consecutive output interval one integer longer.
- Every low reverse residue modulo 729 is attained with intercept below 24.
- An independent enumeration of both complete words agrees with the carry-sum dynamic program at every grade through eight ticks.

The coordinator read the recurrence, symmetry reduction, bit truncation and 128-bit interval-mask algorithm. The largest needed bit offset is below 128; wraparound of a starting residue is accompanied by the exact translation by \(p\). The high and low production caps are multiples of 64, and the small independent cross-check compares every bit below its exact cap. Assertions are explicit exceptions, so optimization does not remove them.

A fresh copied source, SHA-256 `4037172cb5ad7bbb0ab1fd7b411dc66c89e497463cca0baf7cd5564cb9406858`, git blob `cfab9d0a7802e2d3ad41eb2e78e3f434c1981835`, was compiled with GNU C++ 14.2.0 under both warnings-as-errors optimized and undefined-behavior-sanitized configurations. Both completed with exit zero, identical output and empty diagnostics. Build plus execution took about 11.00 and 12.42 seconds respectively. The exact [receipt](COORDINATOR_CHECKPOINT_14_REPLAY.json) preserves the commands and outputs. This is finite arithmetic verification, not a Lean formalization of the infinite steering theorem.

After 94 high blocks a reachable interval has endpoint difference at least 94. The reverse cover extends an interval by
\[
[a,b]\mapsto [\lceil\lambda a+16\rceil,\lfloor\lambda b+6\rfloor].
\]
The strict inequality \(94>12/(\lambda-1)\) guarantees a positive surviving interval after rescaling by \(\lambda^{-i}\). Irrationality of \(14\log_2 3-22\) then puts some \(2^dB\) in infinitely many such intervals, for **every fixed positive integer \(B\)**. Common even steps send the sum to \(B\). Every selected sum transition leaves every binary terminal split available, because each inverse word is an odd-unit affine bijection onto its legal binary cylinder. No unfixed ordinary split is asserted to follow those words. The high-block inverse corrections form a uniformly bounded geometric series; the common evens add none.

### Why every endpoint ratio is attained

At an equal-scale frontier, explicit templates
\[
V_e=(2^en-1)/3,\quad W_e=-2^{e+m}/3,\quad
B_e=(2^e(n-2^m)-1)/3
\]
have positive integer sum for the appropriate parity of \(e\). The sharp definition of \(m\) ensures \(n-2^m\) is prime to three when \(n>1\); the \(n=1\) case uses odd \(e\ge3\). Both inputs have genuine denominator three. Their ratio tends from above to
\(\rho_0=n/(n-2^m)\), with the required first odd landing and last signed date.

To reach any larger limiting ratio, prepend reverse high and low blocks according as the current integer sum is above or below a large base \(B_0\). The certified intercept bounds keep that sum between \(B_0/2\) and \(4B_0\). If \(r=V/B\), the exact update is
\[
r^- - r=\frac{(r-1)b_v+r b_w}{B-b_v-b_w}>0.
\]
Until any prescribed finite ratio is crossed, the increment is between fixed positive multiples of \(1/B_0\). The overshoot tends to zero as \(B_0\to\infty\). Prepending preserves nontrivial ternary denominators on the positive arm, so it creates no earlier odd ordinary landing.

For successively longer prefixes of the specified admissible binary source, the earlier capped balancer has scale \(\sigma\to0\), extra correction \(o(1)\), and \(\sigma M\to A+D\). The new high-block/even-tail construction attaches **any** selected template sum \(B\), paying only \(O(\sigma)\) further inverse correction independently of its length and of \(B\). At the attachment,
\[
\sigma_B B\to A+D,\qquad v=\sigma_BV_B-C_{v,\mathrm{frontier}}
   \to \rho(A+D)-A.
\]
Choosing one such finite chain at each prefix gives a single simultaneous real/binary sequence. Taking template ratios down to \(\rho_0\) proves endpoint attainment; there is no appeal to an almost-everywhere disintegration at the chosen source.

### The exact ordinary diagonal test, and its limitation

For an actual positive integer \(x\), define
\[
H_+(x)=x+C_v(\infty),\qquad H_-(3x)=3x-C_w(\infty).
\]
The real limit can equal this same \(x\) exactly when
\[
H_+(x)<\infty,\qquad
\frac{H_-(3x)}{3H_+(x)}\ge\frac{2^m}{n}.
\]
Positive finiteness is equivalent to an escaping positive orbit by the previously sourced simple-path reciprocal packing bound. The coordinator checked its negative extension: low-grade images from \([-X,-1]\) have magnitude at most \(3^{3t/5}2^{-t}X\), since the positive affine intercept reduces the negative magnitude; high-grade words obey the same one-residue counting bound. Injectivity on a simple path gives summable reciprocal magnitudes. Thus \(H_-\) is positive on a negative escape and zero on a bounded negative cycle.

Every displayed threshold exceeds \(1/4\), and the targets \(2^{h+1}-1\) with even \(h\) have thresholds tending down to \(1/4\). Some odd target therefore admits the ordinary diagonal exactly when positive escape holds and the ratio is **strictly above** \(1/4\). The ratio is always below one, so every fixed positive source fails the diagonal test for all sufficiently high \(2^h+1\) targets. Equality at an individual target threshold is included.

The two-metric limit does not transfer the target's fate to \(x\). A nonzero binary-prefix-preserving difference can be as small as \(2^t/3^{K+1}\), with unrestricted total signed grade \(K\). The construction allows that denominator to grow. In fact no finite lift equals a positive ordinary integer, because its negative integer triple could not reach zero. This exact fibre result resolves the topological selection question and leaves the separate arithmetic fate question open.

## 3. Positive sums with exact clocks on preselected ordinary rays

Source: explorer A, `0b180cf540ce7fd0c01a742d7153c296a1f8c1cf`, [complete proof](../../research/astra-unbounded-20261130/explorer_a/EXACT_SUMS_ON_PRESELECTED_ORDINARY_RAYS.md).

For independent natural inverse rays at fixed odd unit roots \(b,c\), with \(c\) sufficiently large, almost surely infinitely many common raw dates have the same odd count \(k\), central raw clock \(t\), and an exact positive ordinary decomposition
\[
Y_c(t)=Y_b(t)+z_1(t)+\cdots+z_M(t).
\]
Here both displayed \(Y\)'s are literal vertices of the two preselected rays. The fixed finite number \(M\ge7\) of adjustable donors first reaches a specified donor target \(a\), each with exactly those same raw and odd clocks. The receiver may be odd and the fixed summand even. With large enough \(c\), every summand is at most any prescribed fixed small fraction of the receiver, while remaining bounded below by a positive fixed fraction. Positive-mass first-minimum laws are allowed, including target one.

Each adjustable donor retains an increasing inward suffix of a single underlying donor ray; its actual integer source need not lie literally on that ray. The proof does not change this qualification. A version without the literal anchor works at positive upper density of the receiver's odd depths and can give **all** donors any fixed common initial parity prefix of the receiver. That extra common-prefix prescription is not asserted for the independently preselected anchor.

Despite the exact sum and common clocks, **every pair** of the full length-\(t\) parity words, including the receiver and anchor, can have Levenshtein distance at least \(\delta t\). The actual difference \(Y_c(t)-Y_b(t)\) eventually fails the same-clock first-hit test to every fixed target, even allowing any prescribed bounded shifts in the two clocks. These statements expose a specific obstruction to inferring a small edit cover from synchronized positive addition.

### Literal central dates and a pointwise real slice

The two independent functional inverse-clock limits give Brownian paths in a positive-probability small tube whose clock difference changes from negative to positive within a dyadic window. At its first integer crossing to zero, the receiver reveals an odd vertex and the anchor an even vertex. The individual counts remain central. The same limiting positive probability holds after every fixed initial cylinder, since its clock displacement is bounded. Cylinder approximation and reverse Fatou give positive upper frequency of successful dyadic windows almost surely. No independent resampling at different dates is assumed.

Fix the resulting pair. Its true residual difference \(S=L_c-L_b\) is positive and large, and the true raw vertices have remainders polynomial in \(t\) about \(2^t3^{-k}L_i\). For each \(k\), the earlier exact-calendar rectangle gives a donor success event \(G_k\) with probability uniformly bounded below. It covers every central raw clock and a stretched-exponential interval of actual integers around the residual center, preserving at least \(k/2\) inward odd gaps.

The sum density \(H\) of two independent donor residuals is integrable by the earlier Fourier smoothing theorem. Cut off the region \(H>K_0\). The selected pair, additionally requiring both \(G_k\)'s, then has density bounded by \(K_0\), compact support, and uniformly positive mass. Bounded support and bounded density supply a uniform positive variance floor and a uniform characteristic-function gap away from zero. Plancherel controls the Fourier tail; Taylor expansion controls the central range. This proves a local central limit lower bound, uniformly over all these selected pair densities.

Take \(r\) pairs plus one extra donor, choosing \(r\) nearest the required residual sum divided by the pair mean. The allowed \(r\)'s form a fixed finite set. For sufficiently large \(c\), the bounded rounding error and the extra donor residual lie within the local central window. Every selected \(k\) therefore has a continuous sum density bounded below in a neighborhood of **the specified** \(S\), with a uniform positive constant. One \(r\), and hence one \(M=2r+1\), occurs at positive upper frequency. The common-prefix version restricts \(r\) to a multiple of \(2^{h-1}\), giving \(M\equiv1\bmod2^h\); the resulting fixed error is absorbed by increasing \(c\).

### A single joining and its sharp marginal distinction

The construction averages in a shrinking real interval about the supplied \(S\), retaining designated-pair cutoffs. It then adds density cutoffs for every pair. A disjoint designated pair remains to bound the cost of any one new cutoff because \(M\ge7\). Choosing the extra cutoff high enough preserves uniformly positive mass of each selected calendar event.

Every marginal omitting **two** donor coordinates has bounded density relative to the corresponding independent product: integrating out that pair uses its own bounded sum density. These bounds imply tightness. A weak limit on the joint path/residual space has exact sum \(S\), correct individual residual/path relations by marginal domination, and retains every fixed \(G_k\) event. Those events are continuity sets because their finite-data boundaries occur only at countably many atomless residual endpoints. Reverse Fatou then selects **one tuple** succeeding at positive upper frequency. Restriction to a positive-frequency subevent keeps the stated bounded marginal densities.

In contrast every marginal omitting only **one** donor is singular: the remaining residual must lie in its fixed compact null first-hit carrier, so the observed sum lies in a translate of that null set. Under the independent observed product that sum is absolutely continuous already from two coordinates. The proof thus identifies exactly why the full joining is not an independent tuple, without losing the two-coordinate domination used below. This construction is pointwise at \(S\), not an application of a Lebesgue-almost-everywhere conditional law to a singular receiver.

Rounding the first \(M-1\) centers and setting the final donor by the exact sum leaves only polynomial error, inside the stretched-exponential rectangles. Rounding in a fixed binary residue instead changes this by a bounded amount per donor. Positivity and all actual first hits follow from those rectangles.

### Why the full words remain far apart

The prior ordinary ray information theorem gives a probability of approximately \(\exp[-\log(4/3)l]\) to the actual first \(l\) outward odd gaps. At \(l=\lfloor k/4\rfloor\), a small linear edit ball around any fixed reference raw prefix contains at most
\(\exp[Cd\log(1/d)k+O(\log k)]\) words. For small enough absolute \(d\), this is exponentially smaller than the inverse of the typical cylinder mass. Summation and Borel–Cantelli exclude those matches.

The coordinator checked the conditioning issue: for every fixed infinite reference word the donor exception has probability zero; pairwise absolute continuity transfers the independent-pair statement to the exact-sum joining. The preserved inward suffix is long enough for truncating any alleged short alignment to give the forbidden comparison. Reversal preserves Levenshtein distance. The two literal input rays use their original independence.

Finally \(L_c-L_b\) has an absolutely continuous law, while the closure of all first-hit marks to any fixed target is a compact null set. A sequence of bounded-clock-shift first hits for the actual difference would put its limiting residual in one of countably many fixed dilates of those closed null sets. This proves the failure assertion. It still gives no lower bound for the receiver's minimum distance to **all** paths ending at one, since the supplied convergent donors are only a particular family.

## 4. Every cofactor progression at one multiplier; prescribed power rows on one ray

Source: explorer B, `15d632e1eb4b167a0785fcb42087896847505b32` with citation correction `6fd624fba2cc4a2dab58166bf379aae0121cb45d`, [full proof](../../research/astra-unbounded-20261130/explorer_b/PROFINITE_COFACTOR_SHADOWS_AND_POWER_ROWS.md).

The active \(x\)'s in section 1 can each have infinitely many successful cofactors in **every** arithmetic progression compatible with being prime to six. This is the same \(x\) for all progressions, not a new divisor selected after each modulus. Thus \(q_J\equiv1\bmod2^J\) makes \(q_J,xq_J\) shadow the actual initial parity prefixes of \(1,x\), respectively, before both reach the chosen outward product vertex.

A separate statement uses just one sampled product ray. For any finite list of individually specified unit integers \(w_i\), including \(w_0=1\), almost every natural ray admits arbitrarily large exponents \(j\) and infinitely many \(q\) such that all \(q w_i^j\) reach the same specified outward vertex with common raw/odd clock residues. Any designated member lies literally on the sampled ray, and the same active exponent works in every compatible progression of \(q\). The bases can be selected after the ray because all finite integer data are countable. The common exponent is essential; exponent one is not proved for every prescribed base.

The harmonic dilation space has a measurable actual-ray factor on each nonperiodic root cone. At every fixed odd depth, incompatible unit ancestor cones are disjoint and their densities sum to the root density. This supplies a coherent infinite ray almost surely, with exactly the natural cylinder law. Finite-depth leaves and finite terminal paths have density zero.

For a fixed multiplier list, push the simultaneous clock-colored intersection through the designated ray factor. The resulting finite measure \(\lambda\) is dominated by the natural law \(Q_c\); write \(g=d\lambda/dQ_c\). The exact physical occupation sum in a fixed cofactor progression converges on every finite cylinder to the progression's ordinary density times \(\lambda\). Its deterministic bound depends only on the **fixed** designated multiplier, so cylinder approximation extends this to every measurable ray event. A failure event inside \(\{g>0\}\) would have an eventually zero count but a positive limiting integral. Intersecting countably many progressions gives simultaneous realization on that support. Restricting section 1's inner measure to this support does not change any limiting integral, so the original two-ray argument supplies arbitrarily far supported divisors.

For the fixed-base power row, the classical [Furstenberg–Katznelson commuting-transformation theorem](https://www.cs.umd.edu/~gasarch/TOPICS/vdw/ergodicsz.pdf), **Theorem A**, applies to the genuine rational dilation action. The coordinator opened the primary paper and checked this label and statement; Theorem B is the combinatorial corollary. If a positive-probability set of rays had no active exponent beyond \(R\), lift it to one positive-mass clock color in the dilation space. Apply multiple recurrence to sufficiently large common powers of the finitely many commuting dilations. A simultaneous return puts the designated ray back in the alleged failure set and gives it positive \(\lambda\)-mass, a contradiction. This application does not assume ergodicity or ordinary joint density of the scaled trajectories.

The profinite shadow still has an exact ordinary height cost. If \(q_J=1+2^Ju_J>1\), then
\[
T^J(xq_J)=T^J(x)+3^{k_J(x)}x u_J.
\]
Any continuing path from there to one takes at least the base-two logarithm of that value, by the elementary halving floor. Even an arbitrarily long matching initial prefix therefore need not yield a short total comparison word or the missing fixed-source logarithmic edit cover.

## Verification and priority boundary for checkpoint 14

The C++ certificate above is new finite execution; no new Lean roots are added at this checkpoint. The running counts remain 55 finite-support arithmetic standard-axiom roots, three universal signed roots from this packet, three separately attributed parallel square roots rebuilt here, and one disclosed native-decision cover.

All infinite conclusions in this checkpoint are written reconstructions with their explicit repository inputs. The multiple-recurrence input is the identified classical theorem. A targeted historical text search found the earlier general boundary, fusion and recurrence mechanisms and no exact match for these new statements; this is not a claim that every possible antecedent has been excluded. The source files retain their direct credits.


