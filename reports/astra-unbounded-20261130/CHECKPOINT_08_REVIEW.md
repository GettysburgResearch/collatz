# Coordinator review: consecutive prime products and ordinary metric tests

**Active nine-hour research pass. Collatz remains open.** This checkpoint contains three independently reconstructed written arguments, finite arithmetic replays, and three new locally compiled finite Lean declarations. The full arguments retain their analytic dependencies and are not formalized by the finite files.

## Sources and reviewed scope

The previous published checkpoint is `af116101f502522df07d9dc54560afdd445510b5`. The new explorer commits are:

| Explorer | Commit | Material |
|---|---|---|
| A | `0e9778073e99b2b7cbfc80cd1378a88e960061d9` | A finite ordinary criterion for overlap of fixed-root real residual laws |
| B | `926a5e6523ff63beb56354b22a6f3498b4c1b88b` | Consecutive-prime product tables in every fixed ordinary target; finite product-prefix identities |
| C | `f853e64cc2a536f2f731a54654ca95ad65916503` | Uniform odd-count obstructions for factors, products, and shifted product grids |
| C | `37f9434e054a0ceffe13eb96eaa3ce3dcd52951b` | Explicit replay guards that remain active under optimized Python |

The coordinator read the full new proofs and finite programs. For B, the review also checked the precise prime-cluster theorem in the primary Alweiss–Luo paper, the roughness condition used in its proof, the Selberg quadratic-form calculation in Ford's notes, the earlier scalar additive-fusion estimate, and the pinned PR225 all-arm target-supply proof. For A, the review read the earlier critical quantile argument in full and reconstructed the last-visit mass lower bound separately.

## 1. Consecutive prime products can reach every specified target

The main fixed-gap conclusion is as follows. There is an absolute finite gap bound `D` such that, for every fixed positive `b` coprime to three and every sufficiently large prime-parameter scale `P`, some consecutive primes `p<q` in that scale satisfy `q-p≤D` and `pq` reaches `b`. The proof supplies substantially more: for each fixed cluster length, many complete tables of pair products and squares from a bounded-diameter consecutive-prime cluster counted-merge and subsequently reach `b`. The factors themselves counted-merge on an earlier clock. A logarithmic-gap version gives at least a constant depending on `b` times `P/log P` such consecutive pairs.

The target is fixed before the scale tends to infinity. The three products `p²,pq,q²` may have a common fate different from the common factor fate. These are distinct statements throughout.

### Why the rare target is not lost in the prime sampling

The argument partitions the prime parameter into small intervals indexed by an actual quadratic terminal base `v`. With `L=log P`, a terminal scale `Y=P^{1/10+o(1)}` makes each parameter interval have length `P^{9/10+o(1)}`. Every such interval has an independent prime-candidate lower bound before any target is selected.

For logarithmic gaps, the short-interval prime number theorem and the sum of consecutive gaps leave order `M/log P` consecutive prime pairs with gap at most a fixed multiple of `log P`. For fixed gaps, Alweiss–Luo's precise Theorem 4.1 gives order `M/(log P)^k` centers with enough primes in one fixed admissible tuple and with every tuple entry free of prime factors below a fixed power of `P`. Testing every offset in the tuple's diameter also covers primes interposed between the selected forms. A resulting consecutive cluster has only a fixed bounded number of possible centers.

The upper sieve is applied to arbitrary binary bad sets separately inside every terminal interval. Its square-weight main term is retained as `1/G` before absolute values are used on the errors. This order matters: bounding all weight coefficients first would lose the normalization needed to remove an arbitrarily small proportion of the prime candidates. For varying gaps, the singular-factor average is bounded by a convergent positive divisor expansion, so summing over order `log P` gaps preserves the correct prime-pair scale.

Quadratic grid counts hold on odd sieve progressions. At larger image scales, a second-derivative estimate gives a power saving; at smaller image scales, a real change of variables and explicit endpoint count do so. The initial binary tape needs a separate derivative-valuation decomposition. On each noncritical cylinder, dividing the quadratic difference by its exact power of two leaves an odd linear coefficient and an even quadratic coefficient, hence a binary permutation. Large critical valuations are removed by their actual geometric rate. Treating the entire quadratic as a uniformly bounded-to-one map would not justify this step.

The PR225 grade scan and intercept reset are then applied to all candidate grades before selecting the actual historic grade. The number and widths of the shrinking blocks are accounted for. Each terminal interval retains a fixed positive proportion of its own prime lower count. Only after this step does the all-arm target-supply theorem select a positive-density set of bases `v` whose complete rectangle of possible states joins an actual endpoint that later visits `b`. No global exceptional fraction is subtracted from an arbitrarily rare target population.

### Actual factor-prefix products

For any fixed prefix budget `S`, the same table may include `T^i(p_a)T^j(p_c)` for `i,j≤S`. The true affine prefix identity changes its quadratic leading coefficient by `3^g/2^l`, where `l=i+j` and `g` is the sum of the two actual odd counts. Adjusting the product's remaining raw and odd clocks by exactly these credits leaves the same terminal base `v`. Thus the comparisons use actual prefix states with their actual count credits. A fixed prefix budget does not cover the factor's complete terminal orbit; the source notes explicitly retain that boundary.

### Consequence for a sufficient family

Every missed positive orbit has an odd state coprime to three. A product reaching that state would also miss one. Therefore convergence of all consecutive-prime products with the one fixed gap bound `D` suffices for full Collatz. In the logarithmic-gap family, the quantitative supply also shows that upper relative density one of convergent products would suffice. The denominator comparison uses the fact that each smaller prime determines at most one consecutive-prime product.

Neither sufficient premise is proved here. No RH assumption enters this argument. Its ordinary dynamical inputs remain the pinned written results; the external prime theorem is a published analytic theorem, not a Lean dependency checked in this pass.

## 2. An exact-arrival test detects real-fibre overlap

Let `ν_a,ν_b` be natural real residual laws at fixed nonperiodic ordinary targets, and fix a positive real multiplier `r`. The new theorem tests whether `r_*ν_a` overlaps `ν_b` by asking whether a positive asymptotic fraction of residual parameters admits the complete finite arrival rectangle at `b`: a square-root window of raw and odd clocks, and a growing interval of actual integers at each clock. A corresponding test uses only first-hit data from ordinary integers in an octave, rather than an unspecified limiting measure. Rational `r` gives rational centers for these tests.

The forward implication from overlap uses the earlier fixed-source calendar recurrence on every absolutely continuous restriction. The reverse implication needs more than the presence of many inverse prefixes, because nested prefixes do not have disjoint probability mass.

The proof supplies that disjointness explicitly. A successful rectangle gives order `sqrt(k)` near-equal calendar rows, each with many actual odd unit sources `y` in one common physical octave. At each such `y`, choose a bounded but sufficiently large inverse step to a parent `v`, then retain continuations with a uniformly bounded total real correction. All subsequent odd vertices stay above the common octave. Consequently `y` is the last outward visit to that octave. The selected ray events are disjoint across all retained sources and calendars. Their natural cylinder masses yield a lower bound of order `t_k sqrt(k)` on an interval of radius `t_k` around the tested residual.

For a mutually singular residual law, differentiation makes its mass ratio against `ν_b` tend to zero. The prior critical quantile estimate makes excessively heavy intervals rare under the tested law. Combining these two statements with the rectangle's lower bound forces the rectangle probability to tend to zero. This establishes the equivalence, including positive liminf rather than only limsup.

The ordinary octave formulation uses robust inner and outer calendar rectangles and the prior quantitative sampling of first-hit marks. Choosing octave scale `exp(3k)` leaves room for a Lipschitz transition at scale `exp(-k)`. A fixed sufficiently large multiple of `k` bounds the first-hit raw clock after discarding a vanishing fraction.

The result is a detector, not a theorem forcing overlap at a nonsmooth scale. Mutual singularity between the relevant laws remains a possible outcome. The ordinary and stationary disintegrations are not substituted for one another.

## 3. Positive parity corrections obstruct simultaneously sparse products

For a raw prefix of length `t`, write `S_x=Σ 2^{d_j}/3^j`, with the sum over its actual odd departure dates. The exact shortcut identity gives `S_x≡-x mod 2^t`. For odd `x,y`, therefore, `S_xy+S_x S_y` is zero modulo `2^t` and strictly positive as a real rational.

If the three odd counts are `a,b,c`, clearing the denominator `3^D`, `D=max(c,a+b)`, gives a positive integer with `J=c+ab` positive power-of-two terms. At least one term has exponent zero. Between consecutive occupied exponent positions, the lower partial sum must be divisible by the next power of two, while its real size is at most `J 3^D` times the previous power. Summing the resulting gap bounds proves

`t ≤ (c+ab) [max(c,a+b) log_2(3) + log_2(c+ab)]`.

Thus one count is at least a constant times `t^(1/3)`, with no dependence on source height. The inputs can change with `t`, and the proof also applies to odd binary integers.

The stronger bounded-factor consequence uses only the partial sums of `S_x S_y`. Between their occupied exponents these sums are positive rationals congruent to `xy` to the full next precision, so they have the product's actual parity prefix. Their denominators divide `3^(a+b)`. Each odd step reduces a nontrivial such denominator; thereafter the orbit is an ordinary positive orbit. The elementary product of step gains gives

`c ≥ t/(2ab) - O((a+b)^2 + log(2ab))`.

This justifies the uniform linear lower bound when both factor counts are bounded, including changing sources.

The shifted-square proof uses a different positive eliminant, since its expansion need not have all positive coefficients. Long gaps force the rational correction points of an entire shifted product grid to lie on an exact affine line. Between separated groups, the increments are nonnegative on that line. A nonzero nonnegative affine function on the grid's ordered arguments is positive at every interior argument and can vanish at only one extreme. Each interior group therefore occupies all but at most one product cell. The two outside squares bound successive group dates by a doubling recurrence. Together these facts give the stated logarithmic total-count bound and its equal-grade refinement.

These restrictions do not force a typical trajectory to have abnormally few odd steps. Applying them to a sampled fusion theorem requires a separate upper count constraint at the same actual raw horizon. No such general constraint has been obtained.

## 4. Verification and attribution

The coordinator independently ran both new arithmetic programs in normal and optimized Python. Explicit guards remain active in both modes. Outputs agree byte-for-byte:

| Replay | Scope | Output SHA-256 |
|---|---|---|
| Consecutive products | 17,550 exact prefix-product identities, 39 local gap windows, and explicit actual counted mergers | `2a27c0d0c890bc80b9425158a187c537818b1a5d90f06eebc6d93b26ee87a3ce` |
| Product-grade obstructions | 1,445 signed product cases and 912 shifted-grid cases; positive expansions and exact binary divisibilities | `1f497cd7ee2e2643c483d4c2b41430988e72f5a7a0319289830605f4d1f858cd` |

`ConsecutiveProduct.lean` was freshly compiled with warnings as errors under official Lean 4.36.0, then independently imported from its fresh object. The new declarations are `appendRun`, `productNumerator`, and `joinWithCredits`. Their printed axiom sets are respectively `[propext, Quot.sound]`, `[propext]`, and `[propext, Quot.sound]`. This brings the pass to **49 finite standard-axiom roots**, plus the separate previously disclosed native-decision cover. None of these finite roots formalizes the infinite prime, measure, or source-uniform count theorem.

Priority remains a separate question from correctness. The new prime argument explicitly credits PR224's near-equal-product and bounded-prime-grandparent results, PR225's prime-square and all-arm target proofs, and the existing scalar fusion and sieve inputs. The real-fibre test credits the prior exact calendars and critical quantile estimate. Full-history searches have not found a direct predecessor of C's finite product-count inequalities; that is a search result, not a novelty certificate.

A separate paired-rational-carry direction was withdrawn before a new result was claimed: PR215 already gives the bounded neutral carry recurrence; PR224 already treats recurrent product sections for 85 multipliers; PR146 already supplies the fixed multiplier-five return. Those facts are retained as inputs, not rediscoveries presented as progress.

The clean checkout and bounded regression validation is recorded separately after this science tree is committed. Repository integrity validation does not verify an infinite mathematical argument. All three explorers continue beyond this checkpoint.
