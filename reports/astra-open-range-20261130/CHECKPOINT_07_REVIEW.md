# Checkpoint 7: uniform arithmetic supply and the full future law

This is an intermediate checkpoint of the requested nine-hour pass, whose endpoint is 2026-11-30 07:43:10 UTC. The pass is active. Collatz remains open. The new results below are source-qualified written proofs, with fresh coordinator reconstruction and independent agent reviews. They are not additional Lean formalizations.

## What changed

The main arithmetic advance is a uniform, unconditional polynomial bound on a prime predecessor and on a prime-square predecessor of every positive target coprime to three. The earlier result at checkpoint 6 fixed the target before taking a sufficiently large prime octave. The new theorem allows the target itself to grow as a fixed small power of that octave.

The path-measure advance removes the ordinary-RH and fixed-class Dirichlet-GRH hypotheses from the almost-sure inverse-ray prime recurrence established in PR224. The new lower coefficient is unspecified and weaker than PR224's conditional coefficient. It follows from a mark-linear prime lower bound and the previous unconditional second-moment argument; an asymptotic prime marginal is not needed.

Both improvements use a more precise arithmetic transfer: after a native logarithmic clock, the complete actual state and accumulated grade of a supplied small-power odd residue class have nearly the same distribution as the unrestricted population **in its own translated physical interval**. This local qualification is retained throughout.

## 1. Full future comparison in a supplied arithmetic row

[Local odd-progression laws](../../research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) proves the following, uniformly over every positive interval of length \(H\), every residue modulo an odd \(q\le H^{c_B}\), and every time after \(t=\lfloor(\log_2H)/4\rfloor\): the joint law of the actual state and total odd count has total-variation discrepancy \(O_B((\log H)^{-B})\) from the full interval law. Every later physical path and grade is a function of this pair. This allows arbitrary moving tests, rather than only a fixed target or a fixed terminal statistic.

The coordinator checked the primary [Weaver–Wren P48 v2](https://rstation.ai/problems/collatz/papers/48/v2), especially its exact-total sum-norm oscillation in Theorem 6, and read the pinned [PR215 mixed-conductor argument](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md), (2)–(4). These are prior analytic inputs. The current note explicitly credits PR195's physical transfer, PR213's summed source law, and the earlier true-gate Palm normalization. The new statement uses the fine-period cancellation at every physical output, with the exact total retained, before choosing an output test.

For the single supplied class, the key normalization is exact. At odd depth \(n\) and total \(s\), the difference of endpoint masses is proportional to \(q2^s/H\) times the joint offset discrepancy modulo \(3^nq\). Each full residue occurs at most \(O(1+H/(2^sq))\) times in its physical interval. Their product removes the factor \(q\) that an abstract division of an averaged bound would lose. The word-dependent endpoint interval differs from the common nominal interval only through source boundary strips of width \(O(2^{4n})\). Newly admitted words are legal positive inverses and have a unique actual source word, so they obey the same boundary count. Initial powers of two and the geometric-total tail are handled before deterministic continuation to the displayed native date.

The resulting all-arm supply has a lower proportion \(p_A d\), with \(p_A>0\) depending only on the fixed rectangle size and \(d\) the mark's lower ordinary octave density. Previously the positive fusion clock could be chosen after the mark density. Now a fixed clock can be used, with a uniform factor linear in that density.

The independent [size-biased progression comparison](../../research/astra-open-range-20261130/explorer_a/SIZE_BIASED_POWER_PROGRESSION.md) reaches every fixed exponent
\[
 \epsilon<1-\tfrac12\log_2 3.
\]
For a progression \(qV+r\), \(q\le U^\epsilon\), and an arbitrary test of its entire counted future after a suitable native clock, it bounds its probability by
\[
 k\,d+C_\epsilon(1+\sqrt{\log k})/k+o_{\epsilon,k}(1),
\]
where \(d\) is the unrestricted octave probability. Thus every vanishing unrestricted event is also vanishing in each such progression. This is a one-sided small-probability comparison, not equality of laws. The coordinator checked the random block-position device: the distinguished arm is a uniform member of the block under Haar, while its random comparators have ordinary octave marginals. Bounded expected class count controls this size-biased member; it does not control the worst member.

## 2. Power-size windows, ordinary primes, and moving targets

[Power-length component windows](../../research/astra-open-range-20261130/explorer_c/POWER_LENGTH_INTERVALS_AND_COMPONENTS.md) produces a positive fraction of centers where every window of a fixed power length or shorter has arbitrarily high concentration of a prescribed positive-density mark. Its mass can now be bounded below by a fixed multiple of that mark density. The coordinator reconstructed the linear real-fibre clock, conditional binary-cell comparison, candidate rectangle, and weak maximal inequality.

The note credits the earlier subpower-window law and its explicit calibration by the disjoint predecessor sets of 5 and 85. Those two known paths to 1 still permit near-pure regions of different finite-target marks. Nothing in this window theorem makes the full basin of 1 ubiquitous.

[Linear prime predecessors](../../research/astra-open-range-20261130/explorer_c/LINEAR_PRIME_PREDECESSORS.md) applies a Selberg upper sieve to the complementary mark inside these near-pure intervals. Uniform local row comparison at moduli \(a[d,e]\) controls the expanded squared sieve weights even when the odd multiplier \(a\) shares factors with \([d,e]\). The main term is the local bad fraction divided by the Selberg denominator; the sum of absolute arithmetic remainders costs only five logarithmic powers, and the counting remainder is negligible. Uniform short-interval prime counts then leave a fixed positive fraction of marked primes in each selected cell.

This gives a lower bound \(c_*d\,N/\log N\) for marked products \(ap\), uniformly for odd \(a\le N^\gamma\), with \(c_*>0\) independent of the fixed mark. Every fixed reduced prime class is also allowed, with a constant depending on its modulus. The coordinator visually checked the original [Perelli–Pintz–Salerno 1984 paper](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf), equations (2)–(3) and the theorem on p. 530: its maximal estimate covers the stated cell locations, and the chosen length exponent \(4/5\) admits a positive modulus level. Ordinary RH and Dirichlet GRH are absent.

The moving-multiplier estimate yields an unconditional version of the earlier RH semiprime-mismatch criterion. If a bad component exists, a positive lower fraction of squarefree semiprimes \(pq\) has its smaller prime factor in the bad set and its product in the basin of 1. The proof sums the uniform larger-prime supply over marked smaller primes \(p\le X^\sigma\); their reciprocal sum has a positive multiple of \(\log\log X\). Distinct pairs represent distinct semiprimes. A vanishing lower mismatch fraction is therefore equivalent to Collatz, but that vanishing statement remains open.

[Target-uniform prime predecessors](../../research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) is stronger than simply inserting the predecessor-density floor into the fixed-mark result. There are absolute \(\xi,\gamma,c>0,N_0\) such that, for \(N\ge N_0\), \(3\nmid y\le N^\xi\), and odd \(a\le N^\gamma\), both
\[
 \#\{N<p\le2N:ap\longrightarrow y\},\qquad
 \#\{N<p\le2N:p^2\longrightarrow y\}
 \quad\ge\quad cN/(y\log N).
\]
Primality is understood in both counts. Hence the least prime parameter in each family is \(O((1+y)^{1/\xi})\); the prime-square starting value has the squared bound.

The proof uses PR215's pointwise fixed-total bounded-offset word floor directly on the actual endpoint of each successful fusion prefix. It chooses a bounded-size nonperiodic odd unit ancestor of the target, including when the target is even; keeps a fixed fraction of central depths by irrational rotation; and places their actual ancestors strictly inside the required physical octave. Different depths cannot double-count a source at that nonperiodic target. On every certified common-endpoint cylinder this gives \(W/y\) actual lifts. The positive fusion fraction therefore gives \(Y/y\) favorable base cells with a uniform onset. Each selected prime fibre has its own good-prime lower bound, so no global exceptional population is subtracted from a possibly tiny target population.

The coordinator and explorer A independently checked the even-target reduction, the cropped octave constants, uniform phase count, distinct-depth injection, modulus budget, and the final partial-cell losses. Explorers A and C searched repository history and primary sources; the directly related predecessor floors and RH fixed-target results are credited in the note. No matching prior unconditional polynomial least-prime estimate was found in those searches. The exponents are existential and are not numerically optimized.

## 3. Removing RH from inverse-ray prime recurrence

[Unconditional primes on inverse rays](../../research/astra-open-range-20261130/coordinator/UNCONDITIONAL_PRIMES_ON_INVERSE_RAYS.md) reuses the exact path laws, exceptional-target thinning, prime pair sieve, and \(L^2\) estimate from PR224. Explorer B independently reconstructed the new argument.

The uniform prime lower factor gives a constant \(A_l>0\) such that the weighted band count \(Z_H\) satisfies
\[
 \liminf_H\mathbb E[Z_H1_C]\ge A_l Q_a(C)
\]
for every fixed cylinder. The factor is uniform over the cylinder; its convergence onset need not be. The existing uniform second moment extends this inequality to every measurable infinite-path event by finite-cylinder approximation. It does not prove weak convergence to a constant.

Cesàro averages over adjacent logarithmic height bands preserve the eventwise lower inequality and the second moment. Capped reverse Fatou excludes a positive-measure event on which their pointwise limsup is strictly smaller than \(A_l\). The reciprocal density floor removes the weights, and the existing inverse growth law converts height to path depth. Almost every true inverse ray consequently has a positive logarithmic lower limsup of prime visits in each fixed reduced class, without either Riemann hypothesis.

The natural-density forward consequence holds for each fixed requested number of prime visits. Its passage through cyclic targets retains the previous finite-to-countable cone estimate and fixed-barrier tightness. An individual continuing forward escape trunk need not be sampled from any fixed-root inverse law. No prime visit or landing at 1 is forced on every individual orbit by this theorem.

## 4. Square clocks, sparse observations, and the Fourier limitation

[Actual minimum clocks on squares](../../research/astra-open-range-20261130/explorer_c/ACTUAL_MINIMUM_CLOCKS_ON_SQUARES.md) proves a diffusive \(O_P(\sqrt{\log p})\) window for the actual first global minimum time of integer squares and prime squares around \(2\log p/(\log2-\tfrac12\log3)\). The coordinator checked the moving deadline: after a physical prefix the remaining deadline is reduced by that same prefix length. The first finite-floor entrance substitutes for an invariant mark, synchronous fusion preserves its absolute hitting date, and a finite set of floor states bounds the remaining delay. No square-source central limit theorem is asserted.

[Sparse quadratic probes](../../research/astra-open-range-20261130/explorer_b/SPARSE_QUADRATIC_PROBES.md) compares a bounded, or suitably slowly growing, adaptive collection of affine binary observations on integer squares, prime squares, and a smooth real-square source. The joint reference law retains exact resonances. The coordinator checked the clustering of nearby observation dates, the lower bound for a nonzero rational harmonic, the continued-fraction denominator range, and the final adaptive-list union. The stated Ghosh estimate was checked in [Languasco–Zaccagnini, Lemma 2](https://arxiv.org/pdf/1206.0246). An externally supplied true grade selected from an unobserved full orbit is outside this observation model.

[Square harmonic parity and chirps](../../research/astra-open-range-20261130/explorer_c/SQUARE_HARMONIC_PARITY_AND_CHIRPS.md) transfers the harmonic parity detector to squares and calculates the precise quadratic Gauss transform. Its explicit counterexample to an overstrong spectral inference preserves the triangular Haar parity code and changes every individual Fourier coefficient by an exponentially small amount, yet changes the square harmonic trace by a fixed nonzero amount. The construction controls collisions of odd square residues and their antiperiodic partners. It preserves single-date code properties, not the genuine inter-date Collatz recurrence. That missing relation is the point of the obstruction.

The coordinator ran the supplied finite chirp checker in both normal and optimized Python. Both verified all odd chirps and short aliases for dates 3 through 7, and both edited parity codes through depth 8. These checks supplement the exact argument and do not certify its infinite limit.

## Evidence boundary and next work

The number of locally recompiled finite/algebraic Lean roots remains **37**, plus the two separately listed PR224 roots. None of the new infinite analytic or path-law theorems is claimed as locally formalized. Mazur's predecessor-positivity Lean result remains outside-verified only. The target-uniform theorem uses the explicitly cited written inverse-word floor rather than a newly rebuilt formalization.

The stronger arithmetic supply is compatible with multiple positive-density components, including different finite target cones within the known basin of 1. The genuinely unresolved step remains control of the full basin or of one actual infinite forward orbit. The agents continue that investigation; this checkpoint does not mark the end of the pass.
