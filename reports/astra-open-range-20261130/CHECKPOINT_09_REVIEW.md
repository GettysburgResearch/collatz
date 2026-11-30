# Checkpoint 9: bounded-gap products and the arithmetic resonance boundary

This is an intermediate checkpoint of the nine-hour pass ending at 2026-11-30 07:43:10 UTC. Collatz remains open. The coordinator reconstructed the three written arguments below, checked the specific primary-source interfaces, and retained the distinctions between an unconditional supply theorem and an unproved closing hypothesis. Explorer C also independently reconstructed the bounded-gap product proof.

## 1. Products of consecutive primes with a bounded gap reach every target

[Bounded-gap prime products](../../research/astra-open-range-20261130/explorer_b/BOUNDED_GAP_PRIME_PRODUCTS.md) strengthens the November 29 near-equal-prime-product direction. For each fixed number \(m\ge2\), there are constants \(D,S,c,\xi>0\) and an integer \(k\) such that, for every sufficiently large \(X\) and each positive \(a\le X^\xi\) coprime to three, at least
\[
                         cX/[a(\log X)^k]
\]
distinct clusters of \(m\) consecutive ordinary primes in \([X,2X]\) have diameter at most \(D\), and every product of two members, including squares, reaches \(a\). RH and GRH are not assumed. The count is not claimed to be a positive proportion of all bounded-gap prime pairs.

All factors share a grandchild after \(S\) shortcut steps and exactly two odd departures. There is also a finite product-grid conclusion: every product of two states on these prescribed factor prefixes joins the same product continuation, with the clock and accumulated grade adjusted by the two factor-prefix clocks and grades. The individual factor continuation need not be that product continuation. This remaining distinction is precisely relevant to the pursuit of square compatibility.

The factor tuple and CRT elimination of intervening primes were already constructed in Paper 209 and PR224. Explorer C's checkpoint 8 note supplied an unconditional short-interval extraction. The new step uses the common leading term of the quadratic products. If a factor prefix has length \(u\) and grade \(q\), its slope is multiplied by \(3^q2^{-u}\); changing the product clock by the sum of the two prefix lengths and its baseline grade by the sum of their grades makes every normalized quadratic leading term identical. Thus all products can be treated in the same actual parameter fibre.

The coordinator checked the two-sided distribution estimates on every required residue class before the sieve weights are summed. At larger quadratic slope they follow from the second-derivative estimate and Erdős–Turán; at small slope the monotone image is split into complete periods and the interval-component rounding cost is paid. Both estimates are uniform in the actual fibre endpoints. The initial binary tests also need a genuine polynomial pullback estimate: their mass is bounded by a constant times the square root of the fair bad mass, using the completed-square identity and a valuation split. This covers the even factor-prefix products and does not assume a nonvanishing derivative everywhere.

The prospective grade and intercept tests are then paid for the entire finite polynomial family before any actual grade is selected. Their failures can be made smaller than the positive prime-cluster lower bound on every fibre. The all-arm target theorem fuses the resulting physical states and takes their common future first into \([1,a]\) at \(a\). The adjustment identities preserve the stated common clock and grade.

The required positive supply of prime tuples with all forms rough is present in [Maynard's primary paper, §6, equations (6.2)–(6.11)](https://arxiv.org/pdf/1405.2593); it is not inferred from an unrestricted cluster count. The fixed-dimensional upper sieve uses two-sided arithmetic-progression errors. The short-interval distribution and tuple hypotheses were checked at checkpoint 8 against [Perelli–Pintz–Salerno, equation (2)](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf).

For \(m=2\), convergence of every product of two consecutive primes with gap at most this fixed \(D\) therefore suffices for full Collatz. Even an \(o(X/(\log X)^k)\) upper bound for the number of bad products along an unbounded sequence of prime octaves would suffice. These convergence assertions remain open. This is a completed unconditional reduction and supply theorem, not convergence of the supplied family.

## 2. Very large smooth progressions admit physical restarts

[Large smooth progression restarts](../../research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) treats \(av+r\), with \(v\in[V,2V]\) either an integer or a prime, uniformly for odd \(a\le V^C\), \(0\le r<a\). For any fixed finite prime set \(S\) containing two and three, it allows the factor of \(a\) supported outside \(S\) to be as large as \(V^{1-\epsilon}\).

Every fixed invariant mark of positive lower ordinary density retains a positive proportion bounded below linearly in that density. Every positive ternary-unit target \(y\le V^\xi\) receives a proportion at least \(c/y\) of first entries, with the shortcut clock and odd count within \(O(\sqrt{\log V})\) of their central values. Fixed marks of vanishing upper density have uniformly vanishing source probabilities in the prescribed order of limits, so these families also have tight all-time minima.

The new arithmetic estimate excludes very close integer resonance of the grid slope. With \(A=a3^k/2^s\) and grid period \(P=2^h\), it bounds \(\|mA/P\|\) from below by a fixed negative power of \(V\) over a small power range of \(m\). If that bound failed, the two coordinates
\[
                           X=ma3^k,\qquad Z=u2^{s+h}
\]
would have an exceptionally small product of the two real linear forms \(X-Z,Z\) and the \(S\)-adic coordinate forms. The rough-part restriction supplies the needed power saving. The qualitative rational \(S\)-adic Subspace Theorem places the violations on finitely many rational lines; the 2-adic valuation of \(X/Z\), which tends to minus infinity, excludes every such line. The coordinator checked the normalization by the common divisor and the height dependence against [Evertse, qualitative equation (2.2), printed page 5](https://pub.math.leidenuniv.nl/~evertsejh/08-subspace.pdf).

The onset is ineffective because that theorem is ineffective in this application. Once the slope separation is available, the proof transfers arbitrary grid tests on each physical parameter fibre, applies a one-dimensional prime upper sieve, and reuses the previously established whole-family grade scan, intercept resets, and target fusion. The lower-slope regime is counted by complete periods and interval components. These two regimes meet with fixed power margins.

One consequence allows every prescribed binary parity cylinder \(n=2^H v+u\), uniformly for \(H\le C_1\log V\). Its exact endpoint is \(3^g v+b\), with \(0\le b<3^g\); the multiplier is smooth, so the preceding theorem applies. The prefix clock \(H\) and its actual grade \(g\) must be added explicitly. An arbitrary prescribed prefix does not have central grade \(H/2\). The theorem averages over the growing unread cofactor interval and does not decide a single ordinary source.

### A precise positive resonance is open; the unrestricted extension is false

For \(H=\lfloor D\log V\rfloor\), \(D>1/\nu\), where \(\nu=\log2-\tfrac12\log3\), the positive multiplier \(a=2^H+1\) copies the first \(H\) parity bits of \(v\). The weak upper law
\[
 \Pr_{V\le v<2V}\bigl(Q_H((2^H+1)v)>H/2+cH\bigr)\longrightarrow0
 \quad\text{for every fixed }c>0
\]
is equivalent to full Collatz, using the explicitly cited ordinary minimum and minimum-clock laws. A nonstandard component has positive ordinary density, and after its tight minimum every odd state is at least three. Positivity then forces an odd-step frequency bounded strictly above one half over the remaining linear fraction of the clock. Under full convergence, that fraction instead lies in the alternating \(1,2\) cycle. The proven smooth-progression theorem does not include this multiplier.

The coordinator supplied the corresponding negative-sign calibration. The multiplier \(2^H-1\) copies the signed orbit of \(-v\). Writing its absolute-value map as \(S(w)=w/2\) for even \(w\), \(S(w)=(3w-1)/2\) for odd \(w\), positivity gives
\[
 1\le S^H(v)\le 2^{-H}3^{Q_H(-v)}v.
\]
Consequently its grade proportion exceeds one half by a fixed amount for every \(v\in[V,2V]\) when \(D>1/\nu\). An extension of the diffusive estimate to all odd multipliers is therefore false independently of positive Collatz. The special plus-sign family retains the actual positive problem.

## 3. Rounded square roots force a nonsummable change in any nontrivial component

[Rounded-root component transfer](../../research/astra-open-range-20261130/explorer_c/ROUNDED_ROOT_COMPONENT_TRANSFER.md) gives a different complete criterion. For a binary mark invariant above a fixed boundary and having natural density \(d\in(0,1)\), sample
\[
 n=\lfloor2^{2L+2u}\rfloor,\qquad m=\lfloor\sqrt n\rfloor,\qquad 0\le u<1,
\]
with uniform \(u\). Let \(P^+(L)\) and \(P^-(L)\) be the two directed mark-mismatch probabilities. Then
\[
 \liminf_{L\to\infty}\sum_{0\le j<\lceil2L\rceil+1}P^\pm(2^jL)
                          \ge d(1-d).
\]
Each infinite dyadic-scale sum diverges. Thus a summable upper bound for either direction of the basin-of-one mismatch would settle Collatz, but such an upper bound is not proved.

The coordinator checked the exact identity between the rounded root and the lower logarithmic shell. Folding the upper shell onto a circle costs only one adjacent-integer comparison, whose ordinary error is \(O(L^{-1/2})\) by the fixed-offset counted-fusion tail. [Weaver 124/v1, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1) gives the primary scalar estimate; the finite binary prefix lies far within the source height, and every path used in this fold stays above the mark's boundary.

Circle doubling is then iterated. The elementary bounded-variation estimate for its transfer operator makes the first shell asymptotically independent of the distant shell after \(\lceil2L\rceil+1\) doublings. Triangle inequalities give the total discrepancy, and telescoping the signed differences gives the separate lower bound in each orientation. No convergence rate for the mark's density is assumed.

The finite-certificate version quantifies over a finite collection of enormous octaves and an arbitrary finite trajectory budget for each collection. An unbounded sequence on which the sum of ordinary fractions of pairs not yet seen to meet tends to zero is equivalent to full convergence. It neither supplies an effective budget nor proves that the required sequence exists. Values at exact squares alone do not control all integers between them. The visiting-5 mark, with a disjoint positive-density visiting-85 subcone, calibrates why a successful upper bound must use the full basin of one.

## Priority and verification

The first-arrival note now explicitly credits the earlier source-strip argument and its Lean kernel at [d91a6b9f](https://github.com/GettysburgResearch/collatz/blob/d91a6b9f14daea79d35edf8cffc8548d98796197/research/astra-global-20261128/escape/FIRST_LANDING_ENTROPY.md), and distinguishes [Weaver 202's relative side-branch obstruction](https://rstation.ai/problems/collatz/papers/202) from the own-height first-arrival ratio. The latter primary source was checked by the coordinator. Paper 87's fixed-term \(S\)-unit mechanism and the older prime-grandparent constructions are credited in the new manuscripts.

This checkpoint adds written analytic and dynamical deductions. It does not increase the **37** locally recompiled finite/algebraic Lean roots, plus the two separately recorded PR224 roots. Outside-only formal verification retains its earlier explicit scope. The repository gate checks the frozen complete tree and bounded regressions; it is not a formal verification of these infinite theorems.

The square-compatibility reduction under active investigation is not included in this checkpoint's claims. It will receive a separate finite-kernel replay and independent review before publication. The pass continues.
