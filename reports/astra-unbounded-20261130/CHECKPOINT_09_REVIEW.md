# Coordinator review: deep actual factor transport and its terminal constraints

**Active research. Collatz remains open.** This checkpoint strengthens the actual-factor construction and identifies two quantitative limits on passing from sampled or fixed-root results to a terminal ordinary conclusion. The limits are proved statements, not failures of a particular numerical experiment.

## Reviewed sources

The previous published checkpoint is `f746c272c6d4e3d41b0b35f758511f430471851d`. The new explorer commits are A's `e6873b0f02316780855d565c678e0adc816017d4`, B's `411daf406c4efe0855e7b4131da308fd2cd98fac` and attribution addition `69028f2afb5014d761d4fb6012114809b5b76890`, and C's `8d6e7db97d1ebe27dbbcdcf44dcf31df60c58c82`.

The coordinator reconstructed all three written arguments. The source checks included PR214's moving-cutoff moderate-deviation assertion at its later pin `82d3aa03fbf21dcff4f941687f93bfc40678b50d`, PR222's full logarithmic Hausdorff-gauge proof and actual suffix-remainder estimate, PR224's earlier one-factor product descent, and the elementary simple-path reciprocal packing argument at `aa6868996f6f30b12d91c367f7c6edcfd93784b2`. The older PR214 pin does not contain the later cutoff assertion and is not substituted for it.

## 1. The product reaches the square of a genuinely smaller factor state

B's theorem retains the previous consecutive-prime product supply in every fixed target and adds a long true prefix of each prime factor. After one common deterministic raw date the factors have the same actual state `u` and odd count. The square `u²`, with exactly twice those raw and odd credits, reaches the same counted product endpoint as all the original pair products and then visits the prescribed target.

For any fixed small `γ>0`, the selected state has size `P^(γ(1-ην/log 2)+o(1))`, where `ν=log 2-(log 3)/2` and `η>0` is a fixed small constant. The preceding factor date is approximately `(1-γ)log P/ν`; thus this is a long prefix of the factor's own trajectory. A slow sequence of fixed parameter choices makes `log u=o(log P)`. It does not retain one uniform abundance constant or onset in that diagonal limit.

### Nested ordinary intervals and the removal of the old grade

The proof first partitions the prime parameter into linear cells `J_w`, of length `P^(1-γ+o(1))`, at inner scale `U=P^(γ+o(1))`. Every cell has its own prime or rough-tuple lower count. The actual factor grade and intercept estimates are imposed within that cell, with the same upper-sieve normalization as before. Every retained factor is then one arm `3^e w+d` of a fixed diffusive rectangle.

An unmarked binary all-arm fusion event is chosen on `w` through `b_f` actual ticks. On this event the entire rectangle meets the reference state `u=T^(b_f)w` with its correct effective odd count. The grade accrued before entering the cell cancels exactly: each original factor's total count becomes the same `k_1+g`. This is an actual finite-prefix identity on every positive lift in the successful residue, not an assumption of new randomness after observing a selected landing.

The successful prefix also retains a central odd count and a polynomial intercept. Its positive probability can be fixed before choosing the later product grade tolerance. That order of choices is essential.

### The smaller square has the same terminal base

The outer quadratic terminal scale is `Y=P^(γ/10+o(1))`. Inside each quadratic interval `I_v`, a shorter interval of `w` has length comparable to `U/Y`. Every full linear cell from that inner interval lies in `I_v`, because the calibration error is `O(Y/U)=o(1)`.

On a successful prefix class `w≡r mod 2^(b_f)`, the unread integer coordinate gives `u=3^g z+c`. The square of this actual state is a quadratic in `z`. Its terminal raw and odd counts subtract twice the factor credits. The denominator-cleared identity makes its normalized leading term have exactly the original integer base `v`; the retained factor intercept contributes only `o(1)` at that scale.

The growing prefix modulus requires an explicit check. In the high-image regime, the second derivative in the unread coordinate is `α 3^(2g)`, not `α` alone. The small fixed `η` leaves a power-saving margin for this derivative, while the square of the remaining interval length times that derivative is still a positive power. In the low-image regime, the discrete progression error is bounded by `1/M' + 2^(b_f)Y'/U`, again with a power-saving margin. The critical derivative valuation is geometric because the affine map to `u` has odd slope; this avoids a spurious loss proportional to the whole prefix modulus.

The all-grade scan and intercept reset therefore retain a fixed fraction in each successful inner prefix class. Multiplying by the independent per-cell prime lower count gives a positive lower count within **every** outer interval. Only then are the original product-table bad sets subtracted. Their tolerance can be made smaller than this already-fixed lower count. The constants are chosen in an order that does not make the target-dependent lower bound circular.

PR225's target-uniform all-arm theorem at `effd0e1a71c3d34f39ef8698316e0d3778ad483b` supplies the marked bases. This yields counts `cP/(y log P)` in the logarithmic-gap case and `cP/(y(log P)^k)` for a fixed bounded-gap cluster, simultaneously for `y≤P^ξ` with fixed positive `ξ`. The shared continuation also gives the stated near-typical raw and odd visit clocks.

### What this does not close

The same-base argument needs `Y` below `U`, while the target range requires `y≤Y^λ` with `λ<1`. For a hypothetical least bad-square root `m`, putting `y=m²` therefore leaves `u` much larger than `m`. Neither taking a small fixed `γ` nor a slow diagonal reverses those relative inequalities. This construction does not give a descent on the least bad-square root.

PR224 already preserves product fate during a substantial descent of one factor in an asymmetric size range, and already states the obstruction to iterating its selected-input law. The new result is the deep diagonal square of the actual common factor state, coupled to the rare target by nested per-cell lower counts. The predecessor is explicitly credited.

## 2. Exact metric rate for all finite ordinary inverse marks

At a fixed odd target `q`, let `E_m(q)` contain every mark `3^j 2^(-s) z` from a genuine path `T^s z=q` with at most `m` odd departures. Division clocks are unrestricted, and repeated visits are allowed. A's theorem proves that, outside a set of zero Hausdorff measure for

`g(r)=r sqrt(log(1/r)) (log log(1/r))³`,

the distance to `E_m(q)` is eventually at least `exp(-m log(4/3)-C sqrt(m log m))`. The exceptional set remains null under every fixed affine image of a canonical ordinary residual law. At its own nonperiodic root, the residual's actual inverse ray supplies the opposite approximation bound with error `O(sqrt(m log log m))` in the exponent. The exact exponential rate is therefore `log(4/3)`.

### The count uses fast passages only

If `m` is smaller than `log B/log(4/3)` by a sufficiently large multiple of `sqrt(log B log log B)`, only `O_A(B/(log B)^A)` positive integers up to `B` can reach a fixed `q` within `m` odd departures. To verify this, take the first visit to `q`; all preceding states are distinct. The positive step product bounds its raw clock by the logarithm of the source plus the odd count, with only a logarithmic correction from the distinct reciprocal sum. The resulting early date forces an excessively fast first passage to the moving height `exp((log source)^(1/4))`.

The cited PR214 full moderate-deviation principle at that still-growing cutoff gives the required arbitrary inverse-logarithmic bound. The unproved slow-side tail at the actual minimum is not used.

### A last-vertex truncation covers arbitrarily long clocks

For every finite inverse word with at most `m` odd steps, take its last outward odd vertex `w≤B`. Every remaining odd vertex exceeds `B`; deleting that outward tail changes the real mark by at most `qm/(3B)`. Each retained `w` gives at most `m+1` possible marks, even if the target is periodic. The count from the previous paragraph thus covers **all** marks by a controlled number of intervals, without an inverse-exponent cap.

Choosing `B=exp(m log(4/3)+C sqrt(m log m))` makes the total `g`-cost summable in `m`. The Hausdorff limsup argument gives the lower approximation estimate. PR222's gauge absolute continuity and actual polynomial suffix remainder then give the natural-law conclusion and matching exponent.

## 3. Near-central calendars at escaping roots need quadratic depth

Suppose an ordinary component escapes, and let `y_i` be its forward odd spine. Sample one incoming ray at a fixed site and extend it along the actual trunk. Its normalized residual `c=L_(y_i)/H(y_i)` is the same real value at every site.

Any actual rounded source that hits `y_i` with `k` odd departures, raw clock within `O(sqrt(k))` of `2k`, and the stated exponentially growing spatial tolerance has normalized mark within

`H(y_i)^(-1) exp(-k log(4/3)+O(sqrt(k)))`

of `c`. Since `c<1`, a uniform reciprocal-tail bound forces such a source through one of finitely many low ordinary odd vertices before reaching the late spine site. At such a vertex its inverse depth is `m=k-i+O(1)`. The metric lower estimate from section 2, applied to the corresponding fixed affine image of `c`, yields `i≲sqrt(k log k)`.

Hence every such single-arm calendar has `k≥c_0 i²/log i` eventually. The proof also excludes bounded `m`: the nested sets `E_m(q)` cannot have the sampled residual in their closures. No lower exponential growth rate for `H(y_i)` or `y_i` is assumed.

The moving-root probability statement uses an explicit countable mixture of natural inverse rays at grade zero. Its conditioning sets increase to the entire grade, with masses given by the actual predecessor densities. Their conditional laws are exactly the laws at `y_i`, so the almost-sure exclusion passes to convergence in probability. There is no silent replacement of fixed-root conditioning by a stationary law.

Conversely, a full successful rectangle at the original root can be extended along the known trunk to site `i` whenever the original depth is order `i²`. Positive upper density of successful fixed-root depths supplies full rectangles at order `i²` on a positive-upper-density set of sites. Thus the first full rectangle's pathwise lower-limit logarithmic exponent is exactly two. This is not an upper bound at every later site. The earlier PR222 quadratic first-upward law concerns the sampled path's own imbalance at selected records; the present lower bound tests **all** nearby ordinary sources and their possibly different words.

## 4. A credited factor update forces a low product state

C retains a completely finite statement. Write

`R_x(s)=2^s T^s(x)/(3^(Q_s(x)) x)`.

If `xy` and `T^i(x)T^j(y)` reach the same endpoint with exactly the required raw lag `i+j` and odd-count difference `Q_i(x)+Q_j(y)`, their actual positive step products satisfy

`R_xy(t)=R_x(i) R_y(j) R_(T^i(x)T^j(y))(t-i-j)`.

For `D=log R_x(i)+log R_y(j)>0`, the first product path must therefore have an odd departure of height at most `Q_t(xy)/(3D)`. This follows by averaging the reciprocal terms in its logarithmic correction, and remains true for repeated paths. A single update of an odd factor `y` gives the simpler upper bound `Q_t(xy)(y+1/3)`.

On an escaping component, the uniform reciprocal tail of a simple orbit gives a fixed low floor depending on that fixed odd factor alone, regardless of the other factor or the meeting date. Equivalently the lower product row has an absolute odd-grade ceiling on that component. Two columns corresponding to a fixed odd factor before and after its update cannot both remain calibrated to one escaping product while the other factor advances through unboundedly many odd steps.

The finite gain identity and earlier one-edge intercept deadline are explicitly credited to PR224. The current conclusion locates an actual low odd state before the credited meeting. It does not assert that a large target cannot be visited after an earlier low state, or that existing high-altitude constructions supply a bounded-factor row.

## Verification

The updated `ConsecutiveProduct.lean` was freshly compiled with warnings as errors and then independently imported under official Lean 4.36.0. Its two added roots are `factorAtReducedState`, with axioms `[propext, Quot.sound]`, and `nestedSquareCalibration`, with `[propext]`. The three earlier roots were rechecked without being counted twice. The cumulative pass count is **51 finite standard-axiom roots**, plus the separate disclosed native-decision cover.

Normal and optimized Python independently reproduced the updated exact-arithmetic output, SHA-256 `119af6b919efaeda640fa17e38357246d3b2030078c74415cb4ba3e69e914886`. In addition to the earlier product identities, the extension checked 37 fused finite affine families and 99 genuine preceding prime-factor prefixes, with actual states and count credits. These checks do not establish the limiting prime counts or the analytic laws.

The full metric approximation, moving-root onset, deep prime transport, and simple-path asymptotic consequences remain written results with the cited inputs. The finite height inequality was independently reconstructed directly from the exact positive product formula; no Lean verification is claimed for that theorem. Clean checkout validation is recorded after the science tree is committed. All three explorers remain active.
