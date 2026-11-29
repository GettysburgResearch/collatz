# Checkpoint 3: additive and multiplicative uniformity, and ordinary mixed tangents

**Coordinator review, 29 November 2026. Collatz remains open.** This checkpoint consolidates written analytic deductions, exact finite controls, and three additional locally compiled algebraic Lean roots. The statements below retain their named external Collatz inputs. They are not claimed as formal proofs of the analytic theorems.

## Two independently weighted factors

The substantial new input in [multiplicative uniformity](../../research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md) is the **native moving-frequency estimate** from PR219. Approximate doubling, tripling, adjacent agreement and ordinary interval means do not suffice: the note gives explicit varying archimedean characters satisfying those weaker screens and retaining exact multiplicative correlation. Thus the source chain has not been silently weakened.

I reconstructed the proof in the following normalization. Put \(L=\log Y\), let the small primes satisfy \(\exp(L^a)<p\le\exp(L^b)\), \(2/3<a<b<1\), and on one dyadic block set \(Q=Y/P\),
\[
B(t)=(\log P)\sum_{p\sim P}v_pp^{-1-it},
\qquad
C(t)=\kappa_Q\sum_{Q/4<q\le4Q}w_qq^{-1-it}.
\]
Here \(\kappa_Q=\log Q\) for prime cofactors and \(1\) for arbitrary integer cofactors. Arbitrary complex weights of modulus at most one are retained throughout.

1. **Continuous frequencies.** PR219 bounds the nonzero integer log Fourier coefficients uniformly in the ordinary source height and the actual invariant mark. For a continuous frequency, remove its nearest integer mode. The remaining multiplier \(2^u e^{-i\alpha u}\), \(|\alpha|\le\pi\), has bounded variation on the circle including the seam. A fixed-degree Fejér approximation in \(L^1\) leaves only finitely many neighboring integer modes. This gives uniform decay at all large continuous frequencies. Bounded frequencies instead follow from the actual all-subinterval discrepancy. Plancherel bounds the full \(L^2\) norm. This checks the claimed \(L^\infty=o(1)\), \(L^2=O(1)\) Mellin estimates without replacing the ordinary profile by a random endpoint law.

2. **Few exceptional intervals.** The Gram matrix of the prime character vectors has off-diagonal entries given by the *unweighted* prime polynomial. For bounded-to-polylogarithmic frequency differences the PNT and integration by parts make these entries small beyond a fixed separation; Jain's Vinogradov–Korobov estimate covers the remaining differences through \(2Y^2\). The threshold \(a>2/3\) absorbs its logarithmic factors. If \(m\) separated values of \(B\) have modulus above \(\delta\), Bessel's inequality and the Gram row-sum bound give
\[
m\delta^2\le C_0^2(C_0^2+m\varepsilon).
\]
Choose \(\varepsilon<\delta^2/(2C_0^2)\). A maximal separated set then covers the exceptional set by boundedly many intervals of bounded total length. This is valid for arbitrary \(v_p\); an unweighted estimate has not been applied directly to the weighted polynomial.

3. **No lost cofactor logarithm.** Jain's sparse second-moment bound retains short additive differences. Evans's prime-pair sieve upper bound, uniformly in the even difference, and the bound for the average singular series give
\[
\int_{-U}^U|C(t)|^2\,dt\ll 1+U\kappa_Q/Q.
\]
For integer cofactors the same calculation is elementary. I checked both cited primary statements. The restriction on the shift in Evans is satisfied after treating bounded \(U\) directly. Splitting into the four cofactor blocks and applying Cauchy–Schwarz introduces only an absolute constant. With \(H=\exp(L^c)\), \(b<c<1\), and \(h=H/Y\), the smoothing multiplier gives
\[
\int_{\mathbb R}|C(t)K_h(t)|^2\,dt
\ll1+P\kappa_Q/H=O(1).
\]
This bounded normalization is necessary; the usual unrestricted Dirichlet-polynomial mean value theorem would lose a logarithm here.

4. **Mellin pairing.** Off the exceptional intervals use the last \(L^2\) estimate and \(|B|\le\delta\). On the exceptional intervals use the actual Mellin \(L^\infty=o(1)\) bound and their bounded total length. Above \(Y^2\), the squared kernel integral is \(O(H^{-2})\). Fix \(\delta\), take the ordinary height to infinity, and only then decrease \(\delta\). Every error is uniform over the small-prime blocks.

5. **Return to the sampled integers.** The counted-fusion modulus is \(R=2^{\lfloor(\log_2Y)/4\rfloor}\). Brun–Titchmarsh for prime cofactors, or direct residue counting for integer cofactors, bounds the number of *representations* in every residue class by \(O(Y/(R\log P\,\kappa_Q))\). Odd multiplication by \(D\) permutes these classes. For each shift \(e\le4DH+2\), charge the exceptional fusion classes before summing its cells of length at most \(1/D\). The normalized error is
\[
O\!\left(\sqrt{\frac{1+\log(2+DH)}{\log Y}}\right)=o(1).
\]
The kernel mass at an interior sample is \((1-e^{-h})/(hY)\), and the two boundary strips cost \(O((H+1)L^2/Y)\). Repeated factorizations are counted throughout; they are not mistaken for distinct integers.

These steps prove the stated two-factor rectangle estimate at the actual semiprime density, and its arbitrary-integer-cofactor version. The finite color-pair independence and fixed product-table conclusions are legitimate cut-norm counting consequences. They do not assert total-variation independence from the complete ordered prime identities, which determine the product.

### Removal of divisor multiplicity

For the integer-cofactor version let \(V(n)\) count small-band prime divisors and \(\lambda=\sum 1/p\sim(b-a)\log\log Y\). The first and second moments use only exact divisibility counts; their combined rounding error is \(Y^{-1+o(1)}\). Thus
\[
\mathbb E(V-\lambda)^2=O(\lambda)+o(1),\qquad
\mathbb E|V/\lambda-1|=o(1).
\]
For a bounded multiplicative \(G\), the equality \(G(pq)=G(p)G(q)\) fails only when \(p\mid q\); the total normalized incidence error is \(O(\sum p^{-2}+\#\mathcal P/Y)=o(1)\). Dividing by \(\lambda\) proves orthogonality to **all** bounded multiplicative functions, including choices varying with the cutoff. This derivation does not require complete multiplicativity.

The new dynamical consequence under a counterexample also checks: both ordinary basin colors have a fixed positive octave proportion from fixed-target predecessor positivity and macroscopic discrepancy. There are then \(\gg Y\lambda\) incidences in which the two factors share a color. Rectangle mixing gives \(\gg Y\lambda\) incidences where the product has the opposite color. The variance estimate removes the tail \(V>2\lambda\); a positive proportion of ordinary sources have \(\gg\log\log Y\) such factorizations. Opposite invariant colors preclude a shared forward vertex at any clocks. **An upper bound on these actual missed-factor incidences is not proved.**

Primary analytic statements checked directly:

- [Jain, arXiv:2502.10530, Lemmas 2.2 and 2.6](https://arxiv.org/pdf/2502.10530).
- [Evans, *Correlations of almost primes*, Lemma 2.1](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/correlations-of-almost-primes/08F8E4E4C36F68ED6DDA373CCAF7A221).
- [Pinned PR219 native moving-band theorem and its explicit joint parity/endpoint input](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md).

## Higher-order additive uniformity

I reconstructed [the nilsequence argument](../../research/astra-open-horizon-20261129/explorer_b/NILSEQUENCE_UNIFORMITY.md) and checked the relevant primary statements in [Frantzikinakis–Host](https://arxiv.org/html/1403.0945v2) and [Green–Tao–Ziegler](https://annals.math.princeton.edu/wp-content/uploads/annals-v176-n2-p11-p.pdf).

The multiplicative-input use of Kátai in FH is not invoked. The required implication starts at their equation (7.4): a large pure vertical pair average for distinct positive integer dilates forces a failure of total equidistribution. The later commutator argument uses \(p^j\ne q^j\), not primality. FH's earlier torus analysis explicitly allows distinct positive integers.

For affine arguments \(pm+b,qm+c\), put \(K=p-q>0\), \(h_0=pc-qb\), \(n'=Km+b-c\), and \(H(t)=g((t+h_0)/K)\). The cleared identities are exact. A real-power Taylor extension supplies an adapted polynomial map on the integers; GTZ Example 4.4 supports that operation. Failure of equidistribution for \(H\) transfers back to \(g(n)=H(Kn-h_0)\) by a bounded horizontal character and integer binomial-basis substitution. All interval scales differ only by fixed constants.

On one ordinary octave, approximate irrational rotation invariance of the true log profile allows averaging the nilsequence test over finitely many rotations. After splitting wrap points and clearing rational denominators, every off-diagonal inner product becomes one of those affine pairs. The two progression masks intersect in an arithmetic progression. Their weighted sums are controlled by partial summation. This preserves the original ordinary source and has no conditional resampling of a Collatz endpoint.

Vertical Fourier approximation, induction on the lower central series, and the quantitative nilsequence factorization then handle arbitrary polynomial orbits. The equidistribution tolerance is chosen as a function of the factorization parameter *before* applying factorization, allowing all finite pieces and conjugate subnilmanifolds. The interval inverse theorem supplies vanishing of every fixed-order Gowers norm. For increasing progressions, the positive-difference mask can be approximated by a finite Fourier sum; its character is absorbed into two other positions before the generalized von Neumann inequality. Thus all prescribed finite color patterns on freely sampled additive progressions have the stated product frequencies.

The ordinary visit-to-five indicator satisfies the necessary high-input estimates despite one defective edge. Its two colors have positive predecessor density, at targets 5 and 85. This explicit control confirms that the new additive theorem does not itself imply that an invariant basin is constant.

## Separate-factor harmonic obstruction and finite clocks

[A's two separate factor laws](../../research/astra-open-horizon-20261129/explorer_a/BOTH_PRIME_ORBITS.md) also give a harmonic positive lower proportion of products meeting neither prime factor's orbit, with a source chain not using the new joint moving-frequency input. The Boolean identity
\[
1_{\{X\ne A,\ X\ne B\}}=X(1-A-B)+AB
\]
removes the cubic term, so separate factor independence is enough. Its triangle argument uses three disjoint prime harmonic windows whose exponent ratios lie strictly in \((a,b)\), possible when \(a<b^2\). Every two-color triangle has a monochromatic edge. The harmonic masses of the three windows are all comparable to \(\log\log R\); their pair sets are disjoint. Summing the octave errors by a fixed-cutoff split preserves a lower bound of order \((\log\log R)^2\). The conclusion is a harmonic cumulative assertion; it does not claim a positive same-color prime-pair fraction in every octave.

[The decidable finite-clock formulation](../../research/astra-open-horizon-20261129/explorer_a/FINITE_FACTOR_DISCREPANCY.md) sandwiches the variable product deadline between two common deadlines and uses the reported ordinary minimum-clock theorem. Its forward implication additionally requires the rare-prime upper transfer, because eventual convergence of each prime does not imply convergence by a specified logarithmic deadline. The note supplies that step. The resulting zero-discrepancy criterion is not asserted to vanish.

## Simultaneous binary and ternary tangents

The [mixed-chart extension](../../research/astra-open-horizon-20261129/explorer_c/MIXED_CHART_TANGENTS.md) rebuilds native branches **after** imposing a ternary congruence. It does not restrict a sparse separating set and assume that a fraction survives.

For a finite chart family \(a_i n+b_i\), \(a_i=2^{e_i}3^{d_i}\), the clocks \(L+e_i\) align the unread binary variable. Within each periodic-speed group the relative grade and offset stay fixed along a common period progression. Their offsets are integers because a simultaneous ordinary admissible source exists. After the fusion tail, a bounded additional binary segment can ensure every arm has an odd departure while placing the CRT representative between one quarter and one half of \(2^K3^h\).

The endpoint estimate is exact:
\[
\frac{T^k(p)}{3^q}
=\frac p{2^k}+\sum_{j=1}^q\frac{2^{t_j-k}}{3^j}
<\frac p{2^k}+2^{-q}.
\]
Since \(h+d_i\ge1\), this puts the restricted affine endpoints in \(0<W_i<3^{A_i}\), with \(3\nmid W_i\). Reversing \(A_i\) odd steps with exponents at most six reconstructs actual native branches; halving prefixes equalize their raw depth. The directed separation theorem is applied only after that reconstruction. The countable diagonal argument gives the asserted ordinary sequence with independent prescribed binary and ternary limits.

The negative-side variation argument uses explicit inverse chains into the signed cycles at \(-1\) and \(-5\). Their log mantissas track an irrational rotation with a summably small error from a sufficiently large starting multiple. This yields arbitrarily many alternating signed-basin dyadic points in any compact negative interval. It is a construction of rough tangents, not regularity of a hypothetical basin.

## Exact local verification and remaining gap

[Coordinator replay](CHECKPOINT_03_COORDINATOR_REPLAY.json) reproduced each of three Python receipts in both normal and optimized execution. The tests use explicit error branches rather than disabled assertions:

- 8,064 floor/pair alignments, 48,384 progression memberships and 8,064 progression-shape checks;
- 19,425 source incidence checks, 9,016 factor presentations and 884 repeated-prime cases;
- the seven-chart mixed-precision example, including rational coefficients, native reconstruction at depth 930, and both genuine visit-five assignments.

Three roots in *DilateAlignment.lean* were compiled with fresh output using local Lean 4.36.0, imported into a separate fresh file, and audited for axioms. Only the standard Lean axioms appear. The cumulative locally compiled finite/algebraic root count is **18**. None of the asymptotic theorems in this checkpoint is formalized by those roots. The positive-predecessor formalization remains **externally reported**, not rebuilt here.

The research gain is a much stricter statistical description of any nonconstant ordinary component mark. The outstanding step is dynamical: the same high-input descriptions survive a genuine one-edge defect. Neither additive uniformity, multiplicative uniformity, nor rough tangent realization supplies the low-height closure needed to prove every positive orbit reaches 1. The agents continue to pursue mechanisms that supply that missing information.
