# Checkpoint 4: exact factors, physical trace bounds, and the diagonal obstruction

**Coordinator review, 29 November 2026. The nine-hour pass continues; Collatz remains unresolved.** This checkpoint records written deductions with their source qualifications, together with six freshly compiled finite/algebraic Lean roots. A later candidate is not included merely because an agent has announced it.

## Quantitative uniformity of all fixed cube orders

I reconstructed the Fourier inequality in [the quantitative Gowers note](../../research/astra-open-horizon-20261129/explorer_b/DYADIC_GOWERS_BOUNDS.md). Its central point is stronger than a bound for individual Fourier coefficients. For a mean-zero bounded function on the circle, let \(E_j\) be the \(L^2\) energy norm in a fixed enlarged dyadic annulus. Then
\[
\|F\|_{U^s}^{2^s}\ll_s\sup_j E_j.
\]
The scale telescoping is valid for smooth Fourier cutoffs of uniformly bounded convolution norm. In each difference there is one distinguished high-frequency factor. Expanding the other factors into a much lower band and an annular part, terms with fewer than three annular factors vanish: a coordinate functional on the cube vectors annihilates the other high vertex, equals \(1\) or \(-1\) at the distinguished vertex, and has absolute value at most one elsewhere. The low frequencies cannot balance the distinguished frequency.

Any three distinct cube vertices give three independent torus forms. In fact the common constant column and two coordinate columns have a determinant of absolute value one. Thus three annular factors have integral at most the product of their \(L^1\) norms, hence at most \(O_s(E_j^3)\); all remaining factors are uniformly bounded. Bounded overlap gives \(\sum_jE_j^2=O_s(1)\). Summing \(E_j^3\le(\sup E_j)E_j^2\) proves the inequality. The constant baseline at very low scales and passage to the original function in \(L^2\) are handled explicitly.

The input for large annuli is the pinned PR219 native moving-band theorem. For low modes the proof uses the quantitative primitive discrepancy in pinned PR200, with a positive power of \(\log X\) coming from the fixed two-logarithm bound. I checked that quantitative assertion in the source; qualitative discrepancy alone would not justify the advertised rate. The resulting norm bound is
\[
\|f-c_N\|_{U^s[N]},
\quad \|F_X-\mu_X\|_{U^s(\mathbb T)}
\ll_{s,\varepsilon}(\log\log N)^{-1/2^{s+2}+\varepsilon},
\]
with the appropriate height variable in each expression.

The change from logarithmic to physical height has also been reconstructed. On a compact octave the coordinate change has positive bounded derivative. Comparable input and output frequencies are controlled by its \(L^2\) composition norm. Outside an enlarged comparable annulus, twice integrating the Fourier kernel by parts gives \(O_s(\delta^{-2}(|m|+|n|+1)^{-2})\); its Hilbert–Schmidt bound is \(O_s(\delta^{-2}/K)\). End strips of width \(\delta\) cost \(O_s(\delta)\) in the cube integral. Integer floor carries are bounded by the known adjacent variation, with each individual cube vertex still uniform. Finally a shell's unnormalized cube count is independent of a sufficiently large ambient modulus. The shell weight \((R/N)^{(s+1)/2^s}\) sums geometrically, including the change of octave means.

This provides a quantitative version of the previous checkpoint's additive conclusion. It has no implication that the actual component mark is constant: the genuine visit-to-five control survives these high-input screens.

## Complete prime-band erasure and ordinary component laws

[Erasing prime factors](../../research/astra-open-horizon-20261129/explorer_b/ERASING_PRIME_FACTORS.md) retains substantially more information than a fixed residue or a single small prime. For the full selected prime-power part \(S(n)\) and its complementary integer \(K(n)=n/S(n)\), the exact identity \(K(pq)=K(q)\) allows the earlier cofactor test to be any bounded function of the entire integer \(K\). The prime-incidence variance removes the multiplicity and proves total-variation independence between one invariant bit and that cofactor.

For the full component identity, the necessary tightness is sourced to the uniform-in-mark ordinary Mellin theorem in pinned PR215. With both phases equal to one, its uniform statement says that the component probability laws of ordinary octaves are Cauchy in total variation. The countable component set is fixed. Completeness of \(\ell^1\) supplies a countably additive limiting probability \(\mu\), so finite component truncation legitimately upgrades the bit statement. I read the pinned proof, including its uniform finite-window renewal argument, rather than infer this from separate convergence for each component.

The independence from the exact smaller prime-power part uses a separate sifted transfer. Its important features are:

- The sieve is uniform for every selected subset of primes below a subpower bound.
- A subpower interval length \(H\), with \(\log z=o(\log H)\), gives the correct admissible count in every translated interval.
- At binary modulus \(R\asymp Y^{1/4}\), the same sieve gives an upper bound \(O(\nu Y/R)\) on every admissible class.
- Counted fusion charges bad binary classes before averaging shifts. The shift and multiplier are subpower, so its loss is \(o(\nu Y)\).
- Conditioning on \(S(n)=d\) gives exactly a sifted ordinary interval for \(n/d\). Typical \(d\) are subpower by the elementary expected logarithm bound.

I checked the stated form of the primary [Granville–Soundararajan fundamental lemma, Theorem 1.4.2](https://dms.umontreal.ca/~andrew/PDF/Book.To1.4.pdf). Its interval-in-a-progression error has the required uniformity, and its power remainder is negligible relative to the sieve product in both uses. An upper bound on sieve density alone would not suffice for the translated averaging argument.

Consequently \((\mathcal C(n),K(n))\) and \((\mathcal C(n),S(n))\) each become independent in total variation, although the pair \((K,S)\) determines \(n\). The component of the stripped cofactor itself has marginal \(\mu\), yielding
\[
(\mathcal C(n),\mathcal C(K(n)))\ \Longrightarrow_{\rm TV}\ \mu\otimes\mu.
\]
The mismatch limit is \(1-\sum_C\mu(C)^2\). Under a counterexample, nearly every ordinary source has another source in the same octave with the same large core and the opposite standard-basin bit. This is an obstruction to a proposed reconstruction from the exact core. The necessary vanishing of component mismatch is not established.

## A lower bound at positive cycle phases and upper bounds in actual windows

**Attribution correction, 29 November 2026, 12:18 UTC.** The initial review missed the explicit finite and limiting cycle bounds in pinned PR222. Its [finite atom floor](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/FINITE_ATOM_FLOOR.md) proves the stronger constant \(5\alpha/21\), the finite ramp using the cycle maximum, and a finite maximum detecting both escape and additional cycles. Its [stationary-mass note](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/STATIONARY_MASS_AND_MAXIMUM_GAIN.md) explicitly states the limiting bound at every cyclic phase. I have now read both primary repository files. The argument below is an independent, weaker arithmetic replay, not a new cyclic trace floor. The fresh finite Lean execution remains as recorded; execution and novelty are separate.

[The cycle trace note](../../research/astra-open-horizon-20261129/explorer_c/FINITE_TRACE_ON_POSITIVE_CYCLES.md) supplies a uniform linear lower bound at every phase of an ordinary positive odd cycle. At each point of a backward path, choose a different unit incoming edge with exponent at most six. These first-departure families are disjoint. Apply the uniform unit atom floor to their remaining depth. For \(A_j=3^j2^{-D_j}\) and
\[
W_j=A_jx_j/a=\prod_{i=1}^j\frac{3x_i}{3x_i+1},
\]
the exact identity \(W_{j-1}-W_j=A_j/(3a)\) sums the contributions. This gives
\[
\rho_{k+1}(a)\ge \frac{9\alpha}{64}\,a(1-W_k).
\]
Unwrapping a cycle makes \(W_k\to0\), so the limiting lower bound is uniform in period, minimum, and cycle multiplier. The finite path balance was freshly compiled in Lean. The all-residue atom floor and limiting argument are written inputs and deductions.

Both the sibling-sum method and its finite and limiting cyclic specialization are prior. The replay also states a global corollary: a sublinear normalized trace along all large positive units is equivalent, under the cited escape characterization, to convergence into a finite family of cycles. It would not identify that family with the standard cycle.

[The physical tripling-window upper](../../research/astra-open-horizon-20261129/explorer_c/PHYSICAL_TRACE_ON_TRIPLING_WINDOWS.md) works at literal integer heights \(A3^j+b\), including every point of a window. Counted whole-window fusion at a raw date \(t\asymp\log_2K\), and the order of three modulo powers of two, leave few bad exponent indices. On each remaining run all window sites share one endpoint. A nonrepeating trajectory is injective at a fixed forward date; for an eventually periodic trajectory only its final \(t\) transients must be removed. The union of all periodic states is also injective at that date. This proves the occupation bound uniformly for every single orbit and for the entire periodic union.

Maximizing the predecessor density in each window and averaging over the original sources transfers occupation to a sum of actual densities. At nonperiodic targets, Weaver's row/density bound controls every conductor. Cyclic windows are charged directly by their incidence, so there is no lost factor involving a possibly tiny cycle gap.

The dyadic projective enlargement needs an additional step. Discard windows containing a site of valuation greater than \(L\), with \(L\) of size \(\log R+\log\log K\), but retain the original runs. For every remaining odd core, its endpoint can be one of only \(L+1\) positions relative to the common raw date. Consequently each orbit occupies at most \(L+1\) such indices per run; the removed transient tail costs at most \(t(L+1)\). The comparison from even targets to their odd cores and the uniform finite-row/canonical-trace bound justify the final maximization over both conductor and dyadic scale.

I checked the underlying primary [Weaver density and trace statements](https://rstation.ai/problems/collatz/papers/12), including the separate first-hit bound in a periodic component. The upper does not cover an arbitrary corrected-height trajectory: multiplying an orbit's small real error by its accumulated power of two can make a large physical window, and its limiting coefficient need not be rational. That gap remains explicit.

## Proper mixed components with the exact additive one

[The mixed-coordinate construction](../../research/astra-open-horizon-20261129/explorer_a/MIXED_ADIC_COMPONENTS.md) is relevant to several attempted closure mechanisms. It gives a full directed component on positive real scales, odd binary coordinates, and ternary coordinates. Every ternary-legal inverse edge is included. An infinite word in blocks \((1)\) and \((1,1,2)\) supplies the binary forward itinerary; the ternary seed is Haar. These coordinates are not assumed to be those of one integer.

I reconstructed the synchronized-partner argument. At a block boundary a competing partner has the form \(2^dy+c\), either the identity or with \(d\ge1\), positive odd integral \(c\), and \(c/2^d\le2\). Pulling one edge back gives
\[
d'=d+e-b,\qquad c'=(2^ec+2^{d'}-1)/3.
\]
Both local integrality conditions are needed. The one temporary zero-discrepancy case inside the reversed block \((2,1,1)\) has \(d=e=1,c=3,c'=2\); the next choice keeping discrepancy zero would give \(4/3\) and is illegal. The ratio bound closes over complete blocks. Hence only \(O(2^d)\) partners occur at scale \(2^d\) relative to a boundary spine.

The expected inverse count at a Haar root is \(O(\min(t,t^2))\). Two geometric tilts make the word mass exactly the ternary legality probability: one has positive logarithmic drift and one negative drift. In each case first arrival in a unit interval followed by an exponential return bound gives a uniform occupation estimate. Summing the deterministic partner list proves the full-component expected count \(O(R(1+\log R))\), with \(O(R^2)\) below one. The fixed-total unit floor separately supplies linear lower growth.

For \(1<s<2\), the expected negative-layer \(s\)-mass decreases geometrically because
\[
m(s)=\frac{3^{s-1}}{2^s-1}<1.
\]
Markov and Borel–Cantelli yield an exponential lower scale bound in the absolute layer. Positive layers have that bound directly. Along an edge, the normalized affine intercept changes by \(1/(3a)\). Summing along two forward paths to a common future gives a uniform bound \(B_z\) on \(|b(v)|/a(v)\). Thus every \(M>B_z\) supplies globally positive exact real heights
\[
h_M(v)=Ma(v)+b(v),\qquad
h_M(Uv)=\frac{3h_M(v)+1}{2^{e(v)}}.
\]
Their minimum is attained and can be arbitrarily large. This includes the additive one, not merely the homogeneous limit.

For each \(s>1\), the finite mass \(\sum_va(v)^{-s}\) produces an exact invariant probability for the power transfer operator. Its existence despite a subunit Haar average shows why average contraction does not exclude singular fixed measures. Every finite graph, together with a specified finite list of illegal rivals, has arbitrarily large positive integer CRT lifts. Neither those lifts nor the positive real coordinate gives a single integer satisfying all tests simultaneously.

The construction as included in this checkpoint proves exponent-one growth and an expected \(R\log R\) upper bound. It does not yet assert an actual linear counting asymptotic for these full graphs. That separate candidate is under review.

### Attribution of the critical charge

[The secondary trit-mass note](../../research/astra-open-horizon-20261129/explorer_a/SECONDARY_TRIT_MASS.md) retains its independent derivation but now clearly credits the substantive harmonic identity and the high-minimum positive-charge consequence to [Weaver's 20 October discussion](https://rstation.ai/r/collatz/posts/7). The primary post has been checked. The earlier power functional equation is also credited to Meinardus. This is useful organizing mathematics, not claimed novelty.

For a zero-defect complete component of natural density \(b\), the critical charge has a positive boundary-density term and a negative absolutely convergent low-height correction. The proposed signed upper bound is still absent. The exact charge must not be re-used as its own upper estimate.

## Verification and scope

[Coordinator replay](CHECKPOINT_04_COORDINATOR_REPLAY.json) freshly compiled and separately imported one general cube-rank root and five finite inverse-path roots using Lean 4.36.0, with warnings treated as errors and printed axiom audits. No sorry axiom appeared. This brings the cumulative local finite/algebraic root count to **24**. These roots do not formalize the analytic conclusions.

The updated factor checker and the new projective-window checker reproduced their committed receipts under both normal and optimized Python. The added factor checks cover 7,125 exact core factorizations and 4,250 erasures. The tower control completely replayed 1,471 selected source orbits and checked the common-date incidence and transient accounting on those finite examples. The controls verify stated finite identities, not asymptotic bounds or nonstandard orbits.

External positive-predecessor and other formalization claims remain identified as externally reported, rather than locally rebuilt. The complete-checkout validation is recorded separately and is not a mathematical verification.

The remaining task is to close an argument on ordinary integers. High-order uniformity, exact large cofactors, physical trace bounds, all incoming edges, and exact positive real heights sharply constrain such an argument, but no complete closure has been established. The next work pursues source-preserving product descent and the relation between an ordinary target and its native real residual.
