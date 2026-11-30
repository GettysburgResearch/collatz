# Sixth continuation checkpoint: final fixed-source interfaces

**Overall verdict: no complete Collatz proof.** This review covers the closing group lift, the fixed-source absorber amendment, and the signed rare-grade profile. The mathematical statements below are narrower than a universal convergence theorem. The preceding five checkpoint reviews retain their own exact scopes.

## Review boundary

The source commits inspected were:

- D: local agent commit `025f722eb36de562f8893ac972e87fda59404a02`, `explorer_d/GROUP_LIFT_AT_THE_STANDARD_COMPONENT.md`.
- E: local agent commit `8b3c928d652d49176cb177b7c86c414a68fe1730`, the final section of `explorer_e/MIXED_CONTACTS_AT_AN_ORDINARY_PHASE.md`, its checker and report.
- F: local agent commit `1e8af9bb44af41d93e01da2ebdc31e3986bbabb0`, `explorer_f/THE_TWO_SIDES_OF_A_RARE_GRADE_EVENT.md`.

The root reconstructed all three arguments, separately from the authors. D independently checked E's new argument, and E independently checked F's argument. Agreement alone is not the evidence: the reconstructions below identify the equations, quantifiers and outside assumptions actually checked. The local source commits are provenance identifiers, not advertised remote blob links. The sixth source inventory identifies the final resident bytes. Two link repairs change no mathematics: D's local-only C link becomes a relative resident link, and E's inaccessible `/v2` route becomes the canonical Paper 81 page, which displays v2.

## 1. The group lift

**VERIFIED as a written local obstruction.** Under \(P(r)=\lfloor r/2\rfloor+1\), Kohl's three involutions give, respectively, identical physical states, the pair \(x,2x\), and the odd shortcut edge \(2k+1,3k+2\). The twin swap lets any actual physical edge be lifted. Thus the ordinary component correspondence has both directions; a word in a larger residue-affine group has not been substituted.

For a state known to reach one, define \(h\) as odd departures minus even departures to a visit to one. Adding the standard two-tick lap changes neither count difference nor \(h\). With \(\chi(2^a3^b)=a+2b\), each native branch has
\[
 h(x)-h(Tx)=\chi(\text{slope}).
\]
The generator relation follows by inspecting the two moving classes and the fixed classes. Composition multiplies slopes and telescopes heights, proving the stated relation for every group word at every point of the standard basin. The local affine progression exists by successively refining finitely many residue tests.

Copying the first generator to doubled indices would require a germ \(u\mapsto u+2\) through zero. Its slope weight is zero, but its physical endpoints are one and two, whose height difference is one. This contradiction uses a fully verified ordinary component. It does not assert that the endpoint two is unreachable; the word consisting of A followed by B reaches it with slope two. With slope unrestricted, the proposed induction instead needs the unproved implication \(m\) reaches one \(\Rightarrow 2m-1\) reaches one.

A finite word has finitely many affine pieces, all with slopes made from powers of two and three. For a prime \(p>3\), each piece can satisfy its physical output \(=px\) at at most one point. Therefore a finite list of such words cannot implement multiplication by \(p\) on an infinite progression. This does not exclude words of unbounded length selected separately at each input.

The physically smallest predecessor corollary is also valid. The all-odd competitor at \(v\equiv-1\pmod{3^N}\) gives \(m+1\le(2/3)^N(v+1)\). Applying \(T(y)+1\le(3/2)(y+1)\) rules out a visit before time \(N\). A smaller predecessor of any prefix state would continue to \(v\), contradicting minimality. The fixed first-visit clocks in the already reviewed C construction preserve distinctness of the chosen minima. The source varies with \(N\).

**Outside attribution inspected.** Kohl's Proposition 1.2(b) was retrieved from his [primary manuscript](https://stefan-kohl.github.io/articles/collatzgroups.pdf). Applegate–Lagarias's [primary HTML](https://arxiv.org/html/math/0411140v2), Theorem 1.1 and Section 2, supplies the multiplicative semigroup theorem and the seven listed multipliers. That theorem permits independently rescaled ratios; it does not construct the actual consecutive edges required here. The PDF text extraction was garbled, so the readable primary HTML was used for this check.

## 2. Fixed ordinary limit with three additional ticks

**VERIFIED as an explicit refutation of a synchronized limiting inference.** Set \(L=2r\), and choose \(u_r=1\) for odd \(r\), \(u_r=3\) for even \(r\). At \(a_r=1+2^L u_r\), the two arms from \(a_r,a_r+1\) have exactly the native \(L\)-bit prefixes of one and two, each with \(r\) odd departures. Their endpoints are \(x_r=1+3^r u_r\) and \(x_r+1\).

Since powers of three alternate between three and one modulo eight, \(x_r\equiv4\pmod8\). Writing \(x_r=8v+4\), the next three actual parity words are \(001\) and \(100\); both endpoints are \(3v+2\), with one additional odd departure. Thus the extra clock is always three. Nevertheless, \(a_r\to1\) in the binary integers while the literal pair one and two alternates forever without same-date equality. Both limiting states reach one at possibly unequal dates. The example refutes only the synchronized fixed-source inference, not ordinary coalescence with independent clocks.

The [primary Paper 81 v2 page](https://rstation.ai/problems/collatz/papers/81), Theorem 1 and Section 3, was retrieved by the root. Its linear absorber chooses one binary residue class of the canonical base. A fixed prefix permits a suitable high lift to be selected; it does not make the actual source's high lift zero satisfy that class. This source restriction is already explicit in the outside theorem.

## 3. The rare-grade profile and its undetermined amplitude

**VERIFIED as source-qualified written mathematics.** The imported inputs are the positive-basin natural density, the first-global-minimum clock law, and the progression statement quoted in the resident clock reconstruction. They have not been independently proved or locally formalized here. Mazur's [primary formalization record](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html) was retrieved and states a positive lower density for the predecessors of each fixed positive target coprime to three. It reports a successful Lean build; this continuation did not rebuild it.

Let \(p\) be the density of the basin of one, \(A_t=1_{Q_t\ge\theta t}\), \(X=e^{ct}\), \(h=\lfloor\eta t\rfloor\), and \(m=t-h\). The manuscript's strict margins imply \(\mu c<2\theta-1-\eta<1-\eta\). They leave a fixed positive margin for the clock exceptional set, independently of all subsequent choices of high bits.

Every lift by a multiple of \(2^m\) shares the first \(m\) parity bits. On negative ordinary inputs the states remain negative and
\(1\le |T^mn|\le |n|3^{Q_m}2^{-m}\).
On positive inputs outside the standard basin all states are at least three, so
\(1\le T^mn\le n(10/3)^{Q_m}2^{-m}\).
The first strict margin forces \(Q_m>\theta t\) on both sets throughout each fixed rescaled compact interval away from zero. On the basin of one, the imported clock law places arrival before \(m\) outside \(o(X)\) exceptions. The remaining alternating word gives
\[
 Q_t(\text{any lift})\le (m+\tau)/2+1+h<\theta t .
\]
This proves the claimed weak profile simultaneously for arbitrary, even source-dependent, high-bit choices. Truncation near zero and natural density give the final measure statement. No ordinary input is selected by a binary almost-everywhere assertion.

Uniformly averaging the high lifts removes exactly the Fourier frequencies not divisible by \(2^h\). The suffix parity bijection gives the equivalent binomial conditional probability. With the stated negative-sign Fourier convention, Poisson summation against \(\widehat g(n/X)\) has translates \(g(Xb/M+\ell X)\) and no missing normalization factor. Since the test is supported away from frequency zero, the constant full-line component vanishes. The negative half-line has multiplier \(-1/(2\pi i\xi)\), hence the limiting coefficient is exactly
\[
 -\frac{p}{2\pi i}\int \frac{g(\xi)}{\xi}\,d\xi .
\]
Schwartz tails justify extending the compact-test convergence. The bound \(|\widehat A_t(b)|\le e^{-tD}\), combined with at most \(O(t^2)\) two/three-smooth multiples per remaining numerator, proves the stated exponentially large frequency requirement.

The finite recursion is fully determined by its initial data. Only its displayed macroscopic limiting equations leave the amplitude free. Their maps preserve each nonzero half-line, so every choice of two constant half-line values satisfies them. This does not construct alternative exact finite recursions or prove that the actual \(p\) can differ from one.

Finally, the rational-center identity is exact in the odd-denominator domain. Subtracting \(2^t/3^{Q_t(n)}\) keeps the native prefix and lowers the endpoint by one. At \(n=1\) and odd \(t=2j+1\ge5\), the new source is negative but its endpoint is positive. These denominators can contain powers of three; no unit-at-three hypothesis from the mixed-contact theorem was applied to them. The negative-integer sign argument therefore cannot be extended to these rational pilots.

## Executed evidence and final boundary

The root wrote an independent, explicit-check [finite interface program](../../research/astra-closure-20261130/coordinator/check_final_interfaces.py). Normal and optimized Python produced identical outputs for 12,288 generator instances, 4,082 full conditional binomial histograms, 1,536 rational-center identities and 96 standard-source deadlines. The updated E program also agreed in both modes on its previous arithmetic corpus and 128 new lifted pairs through prefix length 256. See [the observed replay](CHECKPOINT_06_REPLAY.json).

These are finite controls of the displayed formulas. The weak-limit and Noetherian arguments, the universal elementary group identity, and all outside analytic inputs remain written mathematics at the stated scopes. No new Lean module was added: the continuation retains its **29 locally audited auxiliary roots across seven modules** and their prior execution receipts.

The required full-proof conclusion remains **GAP/BLOCKED**. Neither a universal positive normalization of the Fourier amplitude, a fixed-source absorber, nor the missing ordinary group connection was obtained. The final handoff records the concrete surviving obligations rather than treating any equivalence as its own solution.

