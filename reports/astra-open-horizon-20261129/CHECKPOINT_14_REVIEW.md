# Checkpoint 14: rough and near-equal prime predecessors

## Review boundary

The frozen local source is 17302cdb52c0a8440a25b4f7b9da3d858aa27633, following the scientific commit a6894a36ef7452be4327b3ff749b2f7fc4cf30f4. The follow-up replaces two unresolvable same-session GitHub commit links with relative links, retaining the local pins as plain identifiers. The coordinator independently observed the old reference's 404 before this repair. Scientific content is unchanged by the link correction.

**VERIFIED as written, with the specified external inputs:** the sparse common-clock transfer; polynomially rough P2 clusters and moving first-landing populations; the density-dependent fixed-power exact-semiprime extension; and, using the externally verified ordinary RH, the prime and near-equal prime-product populations and their convergence sufficiency statement. Here P2 means at most two prime factors, counted with multiplicity. The exact-semiprime statements explicitly require two distinct primes.

Sources: [rough two-factor predecessors](../../research/astra-open-horizon-20261129/explorer_c/ROUGH_TWO_FACTOR_PREDECESSORS.md) and [near-equal prime predecessors](../../research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md). The [source fingerprints](CHECKPOINT_14_SOURCE_FINGERPRINTS.json) identify the reviewed bytes.

## The actual sparse transfer

The transfer needs two independent properties of an arithmetic family in the original source octave: a lower count in a short interval before almost every ordinary center, and an upper count in every original binary residue. These properties concern the same family and normalization.

For each fixed displacement j up to the short-window length H, counted fusion leaves at most
\[
 O\!\left(2^t\sqrt{\frac{1+\log(1+j)}t}\right)
\]
failing classes modulo \(2^t\). Its absorption equates both the affine slope and endpoint, so it persists on every positive lift. Multiplying by the per-class sparse count and summing over j bounds actual failing incidences. Markov's inequality at a fixed fraction of the short-window lower count cancels the sparse density D and the window length H. The resulting exceptional fraction is the ordinary one in the source, not a conditional Haar fraction silently applied to primes.

The coordinator also checked the two counting consequences. A selected source belongs to at most H plus one center windows, so incidence counting supplies the stated distinct-source lower bound. Greedy spacing of successful centers supplies disjoint windows. Distinct members of one window are coprime if their least prime factors exceed its diameter. This last property does not assert coprimality between different windows.

## Unconditional arithmetic supply

The coordinator read [Matomäki's primary Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12592). It has exactly the needed lower count, polynomial least-prime cutoff, multiplicity convention and exceptional-real-measure estimate. The packet takes a logarithmic-squared auxiliary parameter and hence a logarithmic-cubed window. A good real point in one integer unit cell supplies the required integers before that cell's integer endpoint. Only whole exceptional unit cells can fail this argument. Removing the bottom window of the octave accounts for sources outside the specified source interval.

For each original odd binary residue, genuine primes are bounded by Brun–Titchmarsh. A semiprime is counted through its smaller prime; the larger prime lies in one invertible residue. Throughout the allowed smaller-factor and binary-modulus ranges, the logarithm in Brun–Titchmarsh remains a fixed positive fraction of the source logarithm. Summing reciprocal smaller primes over a polynomial band costs only an absolute constant. This proves the required sparse per-class upper bound, including prime squares. The lower arithmetic theorem permits primes; it is not mislabeled as an exact two-factor theorem.

The optional deletion of squares discards at most the window length times the number of possible squares in the octave, which is negligible in this parameter range. The resulting simultaneous clusters and populations follow from the preceding incidence argument.

The separate fixed-power exact-semiprime statement uses the earlier [two-factor Mellin argument](../../research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md), not Matomäki's theorem. The coordinator reread the earlier proof at its local source pin. For a fixed small \(\eta>0\), take \(X^{\eta/2}\le P\le X^\eta\) and smoothing length \(X^{2\eta}\). The prime-kernel Gram bound remains uniformly vanishing on these blocks, since the exponential high-frequency estimate dominates logarithmic losses. The larger prime polynomial has bounded smoothed second moment because \(P\log X/X^{2\eta}\to0\). The ordinary centered Mellin profile retains the native moving-frequency source gate from PR219.

Removing the smoothing now costs \(O(\sqrt\eta)\), not \(o(1)\). Brun–Titchmarsh keeps an absolute comparison constant for the indicated \(\eta<1/16\). Endpoint strips remain negligible. Therefore choosing a fixed \(\eta\) sufficiently small in terms of a genuine component's positive mass preserves a positive main term. Summing disjoint smaller-prime blocks gives many exact squarefree semiprimes with both factors above a fixed power of X. The power depends on the component mass. The packet does not use this argument to claim the separate moving first-landing clocks.

## RH prime blocks with shrinking width

The external ordinary RH input and its exact Lean statement are documented in [the outside intake](OUTSIDE_RH_AND_GRH_INPUT.md). No local build of that development is claimed. The new sampling deduction is an analytic argument, independently reconstructed here.

For a smooth log bump of width \(\Delta\) at scale \(P=\sqrt X\), the source uses
\[
 B(t)=\sum_p\frac{\log p}{p}\,
 b_0(\log(p/P))e^{-it\log(p/P)}.
\]
Applying the smoothed explicit formula to the corresponding compactly supported complex test gives the pole term \(\widehat b_0(t)\). The coordinator checked the Mellin normalization: the contribution of a nontrivial zero \(\rho\) is \(P^{\rho-1}\) times the transform at \(\rho-1-it\). Under RH the size factor is \(P^{-1/2}\).

The scaled bump transform is bounded by
\[
 C_A\Delta(1+\Delta|t-\gamma|)^{-A}
\]
at a zero of ordinate \(\gamma\). Its integral is bounded independently of the shrinking width. Summing against the unit-interval zero count costs only a logarithm of the frequency and inverse width. Thus for \(|t|\le X^2\) and \(\Delta\ge X^{-1/32}\) the error is \(O(P^{-1/2}L^2)\), uniformly over the chosen bump centers and widths. Proper prime powers are bounded on the entire compact scale and fit the same error; the trivial zeros are smaller. The coordinator inspected the primary [smoothed explicit formula in Green's notes, Theorem 7.1](https://people.maths.ox.ac.uk/greenbj/papers/primenumbers.pdf), including its support-rescaling remark. Complex tests follow by linearity.

The broad second prime block has squared smoothed Fourier norm \(O(L(1+P/H))\). This follows from the Dirichlet-polynomial mean-value bound and dyadic summation of the interval multiplier. The weaker elementary pair-integration bound stated in the packet is also sufficient; its additional logarithmic loss is absorbed by the chosen parameters. Arbitrary bounded weights are allowed in this upper second moment, but the positive local population argument uses unweighted primes.

After replacing the narrow block by its continuum transform, replace the broad block as well. Plancherel gives the displayed squared error
\[
 O\!\left(L^5(P^{-1}+H^{-1})+H^{-2}\right).
\]
Above frequency \(X^2\), bounded transforms and the interval multiplier give the \(H^{-2}\) term. This controls a genuine smoothed counting function, not merely individual Fourier coefficients.

## Near-equal factors and all parameter losses

The product-log octave is partitioned into order \(1/\Delta\) cells. The narrow smaller-prime bump is centered below half the cell center by \(4\Delta\). A product in that cell therefore forces its other prime above the square root by a comparable log displacement. The broad bump equals one throughout this range, so the continuum density is a positive constant times \(\Delta\). The factors are distinct, their difference is comparable to \(\Delta\sqrt{pq}\), and unique factorization prevents duplicate products within the counted ordered support.

Chebyshev at this density loses \(\Delta^{-2}\), and summing the cells loses a further \(\Delta^{-1}\). The coordinator explicitly checked these losses with
\[
 H=\Delta^{-4}L^{10},\qquad X^{-1/32}\le\Delta\le1/100.
\]
The resulting exceptional real fraction is \(O(L^{-4})\), uniformly over the full range. Also \(H/X=o(\Delta)\), which justifies the geometric factor-gap calculation. A good real point in an integer unit cell puts its integer products into the enlarged preceding window used in the statement. The remaining endpoint cost is \(O(H)\).

The binary-cylinder upper bound retains the same density scale \(\Delta/L^2\). In one product-log cell, the smaller prime occupies an interval of length \(O(\Delta\sqrt X)\); for each smaller prime, the larger prime occupies another interval of that length in one binary residue. Applying Brun–Titchmarsh in both intervals and summing the cells yields
\[
 O\!\left(\frac{\Delta X}{2^t L^2}\right).
\]
The smallest relevant interval-to-modulus ratio is at least \(X^{7/32}\), so both logarithmic denominators have the required uniform size. No independence of the two prime residues is assumed.

These estimates prove the two hypotheses of the sparse transfer for exactly the same arithmetic family. Its window is shorter than every selected prime factor even at the smallest allowed \(\Delta\), verifying pairwise coprimality inside each cluster.

## Moving first landings and the sufficiency conclusion

The coordinator read [Weaver 12, Lemma 13 and Theorem 14](https://rstation.ai/problems/collatz/papers/12), including the exact source interval, uniform first-landing count and both clock windows. The paper explicitly gates this result on its written retained inverse-kernel inputs. The coordinator inspected that interface and deduction, but did not re-prove or formally rebuild the entire underlying analytic chain.

At scale \(2X\), fold the lower odd half-window by doubling and keep the upper odd half-window. The images are disjoint by parity and all lie in the desired ordinary octave. Doubling adds one shortcut step and no odd departure. During the subsequent short counted-merger deadline, every source stays above \(X^{3/4}\), so it cannot already have visited the moving threshold. Equality of physical endpoint and grade therefore preserves the exact later first landing and both original clock counts.

Choose the merger deadline proportional to \(M^2(1+\log H)\). For the stated upper range of M, the common exceptional set costs less than half of the first-landing supply for each individual atom. The same exceptional set works for all atoms; no unjustified sum over M different exceptions is used. Incidence counting gives the source lower bounds and disjoint-cluster counts at their correct sparse scales.

For \(\Delta=\exp(-L^b)\), with any fixed \(0<b<1\), these sources lie in one scale-free near-equal-prime family. Its all-octave upper bound follows from the same binary-cylinder counting argument. The dyadic cumulative upper is valid because the logarithmic derivative of \(L^b\) tends to zero. If a positive orbit avoids one, choose a fixed odd unit on that orbit and use it as the first-landing atom. A fixed positive fraction of the test family in every sufficiently large octave then avoids one. This proves the stated sufficiency reduction, including the version in terms of upper relative convergence density. It does not prove that the test family converges.

A fixed small power \(\Delta=X^{-\eta}\) gives the stronger factor-gap saving for each fixed threshold, but its allowed \(\eta\) depends on that threshold. There is no common positive power asserted for all targets. A single-prime version follows from the same RH transform and short-interval argument; its fixed-target supply has prior literature, which the packet credits.

## Priority and formal evidence

The coordinator read the relevant parts of [Paper 233](https://rstation.ai/problems/collatz/papers/233), confirming its prior prime-multiple and fixed-target comparison, and [Paper 221](https://rstation.ai/problems/collatz/papers/221), confirming the earlier fixed-label additive Fourier mechanism. The new citation in the analytic-boundary packet credits that mechanism; its asymptotically transported survival powers and VMOA deduction retain their own proof.

The cited [Henriksson balanced-semiprime result](https://hexagonmath.org/pdf/2611.00808v1) was inspected at its statements and formalization scope. It treats an interval above every sufficiently large center, with a much longer interval, and its reported Lean result is an implication from an analytic mean-square input. It is not being claimed as a local compilation or as the new almost-all-center shrinking-gap theorem.

[The fresh Lean replay](CHECKPOINT_14_COORDINATOR_REPLAY.json) compiled and separately imported three finite declarations. Counted-merger persistence is axiom-free; the other two use the listed standard axioms. The source output matches the committed agent log exactly. The cumulative selected finite/algebraic root count is **80**. No RH-derived prime estimate, outside Collatz input, limiting population or global sufficiency theorem was compiled in that replay.

The unresolved dynamical problem remains substantial: neither near equality of the two factors nor their simultaneous supply forces a product orbit to meet either factor's orbit, and no opposing upper bound for nonconvergent members has been proved.
