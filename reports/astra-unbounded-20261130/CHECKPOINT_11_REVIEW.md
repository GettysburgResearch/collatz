# Checkpoint 11: actual product rays, their exceptional clocks, and optimal signed completion

## Scope and sources

The nine-hour pass remains active through 2026-11-30 07:43:43 UTC. Collatz remains open. This checkpoint connects literal products on ordinary inverse paths with the real correction measures, and gives an elementary optimal-order construction for every signed prefix. It does not turn a selected inverse ray into an independently sampled one, or a rational completion into the future of a fixed positive integer.

The coordinator read and reconstructed these exact agent sources:

- A: `cf5ef3fb86269df570ee8c15cb6619ad2a8acf54`.
- B: `15cf023801618b41d3793a1a4b2acf3e865f4c31`, `8b954d775c55374ed020b38f9e8106f7ef4f48a1`, and the nonmonotone-height correction `520b1fa49901df56fda78a0d50dcd1e6de69e1f3`.
- C: `560774dd9e6187407d91711bd99f41a9a964c159` and `17f4df6bece5b84a316d4fb07c478665aec557d2`.

The inverse-ray arguments retain their named ordinary passage, fusion, density and terminal-law inputs. In particular, the two-factor absolute continuity theorem is **prior work in PR224**, and the common compact null carrier is **prior work in PR212**. Neither is claimed as a new result of this pass. The probability and measure conclusions are written deductions, not newly Lean-verified results.

## 1. Products recur on each pair of sampled factor rays

[B's pathwise theorem](../../research/astra-unbounded-20261130/explorer_b/PRODUCTS_ON_TWO_INDEPENDENT_ORDINARY_INVERSE_RAYS.md) fixes independent natural inverse rays at nonperiodic odd unit roots, or canonical rays with the stated finite-cycle convention. For any finite graph and any fixed target at each edge, almost every such tuple of factor rays has infinitely many balanced logarithmic windows containing many tuples of actual vertices whose literal edge products reach their prescribed targets. Triangles are allowed. The product clocks are logarithmic in the product height.

This conclusion is about the same preselected infinite factor rays throughout. It is stronger than an averaged statement in which the rays are resampled at every height.

### Bounded path observables and the ordinary product clock

In a window `exp(L) <= x <= exp(L+W)`, `W=L^.9`, retain only vertices whose odd depth is within `W` of `log(x)/log(4/3)` and whose raw clock is at most a fixed multiple of `log(x)`. There are deterministically `O(W)` retained vertices on a ray, because there is one vertex at each odd depth. The ordinary lower density bound `d(x) >= c/x` bounds the inverse-density weight `1/(x d(x))`. The resulting normalized tuple observable is uniformly bounded.

The product-clock cutoff cannot be assumed from the marginal factor law. The proof supplies it separately. In dyadic factor blocks `A <= x <= 2A`, `B <= y <= 2B`, `A <= B`, the restricted divisor function majorizes the number of representations of `xy`. Its shifted correlations are bounded by `O(N sigma_{-1}(h)+A^2)` for `h != 0` and `O(N log A+A^2)` on the diagonal, where `N=AB`. Averaging shifts over a sufficiently large power of `log N` gives a uniformly bounded L2 density. The ordinary minimum and passage laws therefore apply to the smoothed products. Counted absorption transports them back to the literal product, with an error tending to zero. The pre-absorption states remain well above the prospective minimum, so this transfer does not silently cross an exceptional low edge.

At a fixed nonperiodic target, the first target clock differs from the first-minimum clock by only a target-dependent constant: every such minimum is at most the fixed target, leaving finitely many fixed orbit segments to compare. This justifies the asserted logarithmic clock cutoff on the retained products.

### Cylinder conditioning and the normalization

Conditioning the factor rays on fixed initial cylinders turns the expectation into a harmonic sum over actual odd unit sources in the corresponding cones. The correct ordinary density of these sources is `d(u)/3`: removing multiples of three gives unit density `2d(u)/3`, and even unit sources are the half-scaled copy of the unit cone. Using `d(u)/2` here would be incorrect.

PR224's arbitrary-two-weight decorrelation on widening harmonic boxes telescopes over the finitely many graph edges. All marginal and product clock cutoffs have already been removed with absolute errors tending to zero. The limiting expectation on each cylinder is its probability times the same positive constant, `3^(-k)` times the product of the prescribed edge densities. Uniform boundedness extends the identity to every measurable event. Reverse Fatou, applied on a putative exceptional event, then forces a positive limsup of the actual tuple observable almost surely. This is the step that promotes ordinary averaging to recurrence on each sampled collection of rays.

### Constructing actual nested product rays

The full-measure event can be intersected over all integer target lists. Consequently targets may then be selected adaptively. Once a product vertex has been reached, choose a sufficiently large immediate inverse unit parent whose cone before returning to that vertex avoids a prescribed finite low set. Each low integer excludes at most one immediate parent, whereas there are infinitely many legal unit parents. Recurrence at that selected parent supplies the next product, with its actual suffix nested in the same edge ray.

This constructs one literal inverse ray for every graph edge. It can require all subsequent outward odd vertices to exceed an arbitrary fixed power of each selected product. The selection has no effective uniform onset and does not preserve the natural law of an independently sampled edge ray.

## 2. The selected third rays are residual and null

[The measure/category note](../../research/astra-unbounded-20261130/explorer_b/PRODUCT_RAYS_ARE_RESIDUAL_AND_NULL.md) makes this distinction exact. For almost every fixed pair of factor rays, third rays containing unboundedly many literal products form a dense G-delta in the ordinary rooted path space. They have canonical measure zero, and natural measure zero at a nonperiodic root.

For density, every finite cylinder can first exit a periodic root, and the recurrence theorem supplies an arbitrarily high product reaching its new endpoint. Unions of these product cylinders are open and dense. The countable discrete path space is complete and Baire. The high-floor and logarithmic-clock requirements can be retained by shrinking each selected cylinder to the appropriate immediate parent. The fixed prefix cost is absorbed by choosing its next product sufficiently large.

For nullity, sample a third ray independently. The stationary physical formula writes the logarithm of any large ray vertex as its limiting real boundary plus an integral combination of `log 2` and `log 3`, with error `polylog(v)/v`. The odd-depth error is at most a path-dependent constant times the iterated-logarithm scale. The nonzero sum or difference of two independent boundary logarithms has an absolutely continuous law by PR224.

On dyadic log-height shells `L <= log z < 2L`, the possible odd-count differences occupy `O(sqrt(L log log L))` integers. If both factors exceed `L^2`, the physical errors are smaller than `L^(-1/2)(log L)^(-1-epsilon)`. The corresponding circle arcs have summable total length over dyadic `L`. If one factor is smaller than `L^2`, condition on its entire ray. It contributes only `O(log L)` exact ordinary vertices; the other two rays still give an independent absolutely continuous difference law. Paying this extra factor yields the weaker but unrestricted bound

`|log(z/(xy))| >= c(omega,epsilon) (log z)^(-1/2)(log log z)^(-2-epsilon)`

for every sufficiently large near-comparable third-ray vertex and product. Thus only finitely many exact products can occur on an independently sampled third ray. This argument includes arbitrarily unequal factors. No assumption that the selected product ray is typical is introduced.

## 3. A finite-row neighborhood estimate forces clock separation

[A's estimate](../../research/astra-unbounded-20261130/explorer_a/PRODUCTS_ON_TWO_FIXED_RAYS_REQUIRE_CLOCK_SEPARATION.md) covers all first-hit inverse words of odd depth at most `N`, with no source-height or raw-clock cap. If `E_N(c)` is their set of real inverse marks and `J=log(1/r)`, then

`|V_r(E_N(c))| <= C_c min(1, (1+log(2N)+log(2J))/sqrt(J))`.

The coordinator reopened [Weaver 175](https://rstation.ai/problems/collatz/papers/175) and checked the precise source-capped estimates (4) and (5), including the strict inequality in the logarithmic envelope. Here the finite endpoint is tested on `[R+r,R+2r]`, rather than at its pole. The exact logarithmic telescope is at least `J/2-O(1)` outside the initial interval of length `sqrt(r)`. Taking a source cutoff `Q=r^(-2/kappa)` makes the discarded high-source terms `O(r)` by uniform orbit sparsity. The envelope integral and Markov's inequality give the claimed length bound. Two translates cover a symmetric neighborhood. The uniform positive lower bound on `c-R` permits the logarithmic coordinate change used in the product argument.

For two independent factor rays, their summed limiting logarithmic boundary is absolutely continuous. A literal product reaching a fixed third root with odd depth `q` would place it exponentially close to a translate of `E_N(c)`, with translation indexed by the odd-count defect `q-i-j`. Since the natural factor depths are logarithmic in height, a defect smaller than `sqrt(log H)` makes `N=O(log H)`. Summing the row-neighborhood bound over the possible defects and applying Borel-Cantelli yields, almost surely and eventually for all products in any fixed log-balanced power range,

`|q-i-j| > sqrt(log H)/(log log H)^(2+epsilon)`.

The theorem also gives the stated single-scale probability estimate for any defect cutoff `o(sqrt(L)/log L)`. A sharper `sqrt(L)` probability scale is obtained only under the additional bounded raw clock and small long-gap budget on the actual product path. Its proof uses suffix minima of the adjusted logarithmic height, producing a positive proportion of depths with bounded remaining affine tail. The sum of their source-capped interval lengths is `O(sqrt(L))`; each admissible endpoint is covered at order `L` depths. The resulting neighborhood bound is `O(1/sqrt(L))`. These added path hypotheses are not assumed automatically.

The result concerns every actual product of the two sampled factor rays, without a third-ray sampling assumption. It therefore complements the independently sampled three-ray avoidance theorem rather than duplicating it.

## 4. Nested products must sometimes jump very far

[B's small-divisor theorem](../../research/astra-unbounded-20261130/explorer_b/LACUNARITY_OF_NESTED_PRODUCT_RAYS.md) uses extra accuracy on a single selected third ray. For log-balanced products `z_j` with logarithmic clocks and third-ray correction error `z_j^(-theta+o(1))`, the exact product identity approximates a limiting real number `lambda` by integral two-log forms with coefficients `O(log z_j)` and errors `exp(-(min(theta,1/2)-o(1)) log z_j)`.

The universal compact null correction carrier, together with the absolutely continuous sum of the two factor corrections, excludes `lambda` from `Z log 2 + Z log 3`, simultaneously for every possible selected third ray. This exclusion is the prior qualitative carrier obstruction. The new successive comparison uses the fixed two-log lower bound to obtain

`limsup log(log z_(j+1))/log z_j >= min(theta,1/2)/kappa > 0`.

The coordinator flagged that outward order alone does not make physical height monotone. The revised proof avoids that extra assumption. Partition consecutive indices into maximal blocks with constant approximant. The unique coefficient pair has size controlled by the minimum log height in its block, while its error is controlled by the maximum. Block maxima tend to infinity, so infinitely many adjacent block maxima do not decrease. At each such boundary the two-log bound forces the next block's minimum to be exponentially large in the previous maximum. This proves the asserted limsup in the original nonmonotone formulation.

The approximated limits form a Hausdorff-dimension-zero set. Their exponentials are transcendental: an algebraic candidate would contradict the corresponding fixed three-log lower bound, or its two-log reduction in the multiplicatively dependent case. This statement is about a ratio of real boundary values, not about ordinary integer vertices.

The high-floor construction in section 1 makes `theta=1` available by the uniform reciprocal tail estimate on simple positive paths. It therefore supplies actual examples to which the large-jump theorem applies. Both the construction and the obstruction remain valid when every root belongs to the standard component.

## 5. Every signed prefix can be completed, with optimal order of cost

[C's cofinal construction](../../research/astra-unbounded-20261130/explorer_c/ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md) extends any prescribed finite binary word on a negative rational that will reach zero, while its positive product with `-1/3` first reaches any chosen odd ordinary integer at or after the original frontier. Arbitrarily late common dates are possible. The two arms' words cannot be prescribed independently.

At the frontier, the actual affine relation is `V=P-3^delta W`, where `delta=g-k-1` is the difference of the observed positive and signed grades after the denominator shift. The initial construction clears the deficient ternary grade, resets the resulting ordinary state to one by explicit signed insertions, and then uses the earlier prescribed-target recursion. A reset from odd `u>=5` decreases it to at most `(3u+3)/4`; the exceptional state three has a finite detour through 21 to one. Regenerative loops of raw lengths three and seven permit every sufficiently large additional date, since their numerical semigroup contains every integer at least twelve.

[The optimal-order refinement](../../research/astra-unbounded-20261130/explorer_c/OPTIMAL_ORDER_FOR_SIGNED_PREFIX_COMPLETION.md) is elementary and uniform on every word. Orient the frontier relation as `A+3^r B=M`, `r=|delta|`, with `M>0` integral. If `M` is odd, choosing the undergraded arm odd and the other even reduces `r` by one, with new numerator `(M+3^(r-1))/2`. If `M` is even, common even and common odd steps change it to `M/2` and `(3M+3^r+1)/2`. The valuation of `3^r+1` is exactly one at even `r` and two at odd `r`. Thus at most that many common-parity steps expose an odd numerator, regardless of its initial size. Grade equality takes at most `2r+ceil(r/2)` raw ticks.

The normalized positive size grows by at most a factor `3/2` plus one per tick. At grade zero, setting the signed tail to zero makes the other state a positive ordinary integer. Exact denominator counting guarantees that its first odd ordinary landing has not already occurred before the constructed frontier. The reset and target recursion then give the upper cost

`H_t(n) <= C(1+r+log(1+Z)+(1+log n)^2)`.

Conversely, one of the two arms needs at least `r` extra odd departures, and the positive frontier is at least `P`. Since no positive step can decrease its state by more than a factor two, `H_t(n) >= max(r, log_2(P/n))`. For fixed target this proves `1+H_t(n)` comparable to `1+r+log(1+Z)` uniformly over every prefix. The worst cost is linear in the prefix length. The Haar-typical cost is of square-root order without any ternary mixing input.

The separate diffusive-clock note retains a more precise asymptotic for the original clearing policy: `2r+O_Pr(sqrt(r log r)+1)` additional clearing ticks. Its adaptive denominator selection is handled by coupling both entire marginal prefixes to infinite ternary laws before selecting the level. Absolute continuity, all-level Borel-Cantelli, tight integer parts and fixed-part inverse embeddings then justify the selected-level conclusion. This sharper statement retains the explicitly cited prior typical-landing and ternary-law inputs; it is not needed for the elementary optimal-order bound.

### Why the ordinary source remains the obstruction

For the actual paired integer sources `-3x,x`, the frontier intercept is comparable, with constants depending on `x`, to the true positive state `T^t x`. Therefore the minimal completion cost is comparable to

`1+|Q_t(x)-Q_t(-3x)-1|+log(1+T^t x)`.

Sublinear cost along an unbounded subsequence is equivalent to both actual sign trajectories escaping, with both endpoint log heights sublinear on that subsequence. For one direction the sign inequalities sandwich both grade fractions at the irrational number `log_3 2`, excluding eventual periodicity. For the other, the average logarithmic corrections on escaping integer paths tend to zero. If either sign orbit is bounded, the extension cost has a positive linear lower rate. This includes known-convergent positive sources, and explains why the uniform-prefix square-root law is not a pointwise proof of Collatz.

## 6. Verification and priority boundary

The coordinator extracted both checker files from C's exact commit into a separate scratch directory and replayed both the clearing and steering policies, normally and under Python optimization. All four runs passed, with identical normal/optimized output for each policy. Each policy checks all 10,235 prefix/target combinations through ten bits, 2,047 further same-date completions, and 1,000 seeded longer prefixes through 512 bits by both exact rational trajectories. The guards remain active under optimization. Source hashes, commands and outputs are in [the finite execution receipt](COORDINATOR_CHECKPOINT_11_REPLAY.json).

The uniform arithmetic construction is a written proof, and its finite simulation is a separate check. No new Lean theorem is claimed. The cumulative locally compiled and independently imported total remains **51 finite standard-axiom roots**, plus **one separately disclosed native-decision complete corner cover**. External formalizations keep their outside-only verification labels.

The new opposite-sign sum control explicitly credits the prior same-sign deterministic steering and scalar-return arguments. The current all-ray product recurrence and quantitative finite-row estimates use the earlier two-factor harmonic decorrelation, stationary ray clocks, smoothing of correction measures, and closed correction carrier with their exact pins. These dependencies are not reclassified as new or fully locally formalized. The [clean checkout receipt](CHECKPOINT_11_CHECKOUT.json) records repository integrity and bounded regression validation; it does not certify an infinite theorem.
