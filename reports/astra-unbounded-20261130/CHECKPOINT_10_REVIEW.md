# Checkpoint 10: arbitrary prime-product prescriptions and a sharp signed landing limit

## Status and reviewed sources

This checkpoint is part of the requested nine-hour pass, which remains active through 2026-11-30 07:43:43 UTC. Collatz remains open. The coordinator reconstructed the arguments below from the exact source commits, rather than treating their conclusions as consequences of finite testing.

- Explorer A: `b689bb7ec8df5fc45e0464dd71e8088ac79598d9`, the three-target balanced-prime theorem and selected-residue terminal Mellin lemma.
- Explorer B: `2463b5fdb0b274b2c0833aab8eef1d03936bad26`, arbitrary selected prime sets and symmetric product tables. B separately reconstructed A's entire proof before extending it.
- Explorer C: `febd0dee3ad9790a9f94834a980d8b48b21bc2de` and `37d6afb96fcffadaa53c9cef9da828e6b53775eb`, the universal signed-product landing construction and sharp deadline converse.

The prime results are source-qualified written theorems. They retain their dependence on the named ordinary Collatz passage, fusion, and Mellin results, as well as the published short-interval prime and sieve inputs. They use no RH or GRH. The rational landing proofs are finite exact arguments, but are not newly formalized in Lean here.

## 1. Three freely prescribed targets on two prime parameters

[A's theorem](../../research/astra-unbounded-20261130/explorer_a/THREE_PRESCRIBED_TARGETS_ON_BALANCED_PRIMES.md) gives a positive lower proportion of pairs of primes in any two fixed positive-length subintervals of the same octave for which the two factors and their product visit three independently prescribed fixed positive ternary-unit targets. The constants may depend on all the targets and intervals. There is no product-limit claim, no uniformity as interval widths shrink, and no assertion on the diagonal or consecutive-prime pairs.

The coordinator checked the following points in the proof.

### Relative terminal selection

On a binary cylinder `v = 2^b w + r`, the actual state after the prescribed prefix is `3^j w + c`, with `0 <= c/3^j < 2`. The mark can be read there because all pre-prefix states stay above its finite defective boundary. Average translations of the latter state by every integer from zero to `3^j-1`. Odd slope permutes the binary residue classes of `w`; counted additive absorption changes the mark on at most `O(sqrt(eta))` of them. The translated samples enumerate consecutive ordinary integers. The phase and cutoff error is `O((1+|xi|)/W)`, with `W=Y/2^b`, so the prior centered all-frequency ordinary Mellin estimate gives the stated low-frequency bound on each cylinder separately. Equal averaging over a selected set of cylinders makes the error relative even for a singleton selection.

For two bounded factor weights with mesh `1/U`, Plancherel bounds their product of Fourier transforms in L1. Their variation bounds control the remaining high-frequency tail by `O(U^-2)`. At the fixed positive selection probability used by the theorem this last error is negligible relative to the gate mass. The proof uses the prior native Mellin input, not merely approximate dilation invariance.

### Geometry and local prime populations

The factor terminal scale is `U=P^(.02+o(1))`, while the product scale is `Y=P^(.12+o(1))`. A product strip meets only `O(U)` pairs of factor cells. Its partial vertical sections cost `O(P/Y)` in the tangential coordinate per crossing. Removing tangential intervals shorter than `epsilon P/U` therefore loses at most `O((epsilon+U/Y) p_3 P^2)` after summing only over the selected product bases. This is the needed relative normalization; a global absolute loss would not suffice for a rare target.

On each remaining region the tangential interval is at least `epsilon P/U` and the full normal section has length comparable to `P/Y`. Short-interval PNT counts prime pairs by area divided by `(log P)^2`. Marginal weights for either factor are bounded by an absolute multiple of the normal prime count. The scalar factor scans thus apply on a fixed-fraction part of each linear cell. Their limiting Haar constants are independent of the late trimming parameter; only the onset changes.

For the product, the high-image regime reduces on each pair of divisibility classes to a linear exponential sum over the normal variable. The outer average is bounded by

`O(lambda + 1/N + log(2K)/K + log(2K)/(lambda N K))`.

Here `lambda` is small and `lambda N K` is a positive power of `P`, since the product image is at least `P^.75` while the two terminal scales cost only `P^.14`. These strict exponent margins absorb the small sieve moduli and Fourier cutoff. In the low-image regime every full normal section has exactly the same image interval. Incomplete periods cost `O(2^h/V)`, and counting divisibility classes costs `O(e/K + e Z/P)`. These errors beat every inverse logarithm.

Applying two Selberg squares preserves the signed main terms before taking absolute values of errors. The resulting two factors of `1/log P` match the true prime-pair denominator. The prospective grade and intercept tests are made on every admissible fixed base before the true grade is selected. Their three failure probabilities can be made small inside each cell, independently of how rare the cell's requested target marks are. This closes the local count without assuming unused bits of an adaptively selected physical state are independent.

The resulting eight possible convergence/nonconvergence patterns, conditional on any nonstandard component existing, are a consequence of positive target-cone densities. They are not a proof that any nonstandard component exists.

## 2. All frequencies and arbitrary dense prime subsets

[B's extension](../../research/astra-unbounded-20261130/explorer_b/PRESCRIBED_SYMMETRIC_PRIME_PRODUCT_TABLES.md) removes the mesh restriction from the two factor weights and then admits arbitrary positive-density subsets of the primes. This is the strongest new prime statement in this checkpoint.

### Filling the frequency range

Keep a single selected cylinder and write `W=Y/2^b`, `J=floor(W^eta)`. The low-frequency proof covers `|xi| <= W/sqrt(J)` by taking an exponent strictly below `1-eta`. In the intervening range up to `Y^(5/4)`, smooth the mark by shifting its unread parameter by each `h <= J`. Counted absorption of shifts `3^j h` costs `O(sqrt(eta))`, uniformly in the selected residue. This comparison uses actual positive paths and a prefix short enough to remain above the mark's defective boundary.

The integration within each original integer cell is kept exact. After Cauchy-Schwarz, off-diagonal phase correlations have monotone derivative comparable to `|xi| |h-h'|/W^2`. Its magnitude is below one half throughout the entire range because `eta < 1/20`. The elementary first-derivative sum bound then gives normalized mean square

`O(1/J + W log(2J)/(|xi| J)) = o(1)`.

The low and middle ranges overlap. Above `Y^(5/4)`, the total variation of the normalized cylinder profile is `O(Y)`, including all its integer-cell jumps, giving `O(Y/|xi|)`. Thus all real frequencies are covered, uniformly even for one selected residue. Plancherel now tests against arbitrary measurable bounded factor functions without a variation restriction.

### Keeping arbitrary prime subsets

For prime subsets of relative sizes at least a fixed `delta`, distribute each selected prime over a bin of real width about `P^-1/4`. Uniform prime upper counts in physical intervals of length `P^3/4` bound both smoothed densities absolutely. Their total masses remain at least `delta`. The probability that smoothing changes the integer product base is `O(Y P^-1/4)=o(1)`; after the fixed gate is chosen, its positive lower mass absorbs this error.

The actual-grade and intercept failures are removed from unrestricted prime pairs on each selected product fibre. A full fibre contributes `O(P^2/(Y log^2 P))`, and there are only `O(p_Y Y)` selected bases. Consequently the loss is relative to `p_Y`, before its possibly tiny value is known. The order is: choose failures and geometric trimming from `d_f delta^2`, fix their grade-band constants, then choose the binary depth small enough for the Mellin error, and finally let `P` exceed the resulting onset. The proof never assumes an arbitrary prime subset is uniformly distributed inside an individual fibre.

This supplies a positive lower target count inside every pair of dense prime subsets, uniformly over the subsets. The conclusion is weaker than an asymptotic product law, but its uniformity is exactly what the next step needs.

### Finite tables, loops and stars

A greedy embedding is valid because a positive set of vertices with very few neighbors in any current positive candidate set would contradict the rectangular lower bound. Remove the finitely many such deficient sets at each step; a positive number of choices remains, and all later neighborhoods retain positive densities. This proves every fixed finite off-diagonal prescription simultaneously.

For loops, use the already established positive set of primes whose squares visit the desired diagonal target as the initial candidate set. Its fixed-subinterval version follows by restricting the terminal real base interval and retaining the same per-fibre prime and grade estimates. At a vertex one may instead prescribe the prime's own target. These are alternatives: the theorem does not prove two arbitrary simultaneous prescriptions on one prime and its own square.

The same rectangular bound implies a typical-star statement against any dense prime set, with an arbitrarily small fixed exceptional proportion. It permits particular exceptional primes. No statement here reaches the trajectory of a fixed prescribed integer.

## 3. Universal signed-product entrance and its exact limit

[C's construction](../../research/astra-unbounded-20261130/explorer_c/EVERY_ODD_INTEGER_IS_A_SIGNED_ZERO_PRODUCT_LANDING.md) fixes one negative factor at `-1/3`, whose next state is zero. Every positive odd integer `n` is the first odd ordinary integer reached by its product with a suitable second negative zero-reaching rational. The first ordinary integer is either `n` or `2n`.

For a signed zero word with odd dates `0=d_1<...<d_k`, its rational source is exactly `-sum(2^d_j/3^j)`. If the positive product first reaches an odd ordinary `u` at date `s`, appending the new signed date `s+e+m`, where `e=v_2(3u+1)`, produces first odd ordinary state `U(u)+2^m`, at date `s+e`. The admissibility inequality makes the new signed date strictly later than the old one. Binary divisibility preserves the entire earlier positive prefix; denominator accounting proves this really is the first ordinary entrance, not merely a later visit.

To reach `n`, choose `m=floor(log_2 n)` unless `n-2^m` is divisible by three, in which case use one less. Choose `e` to be one or two so `(2^e(n-2^m)-1)/3` is positive and odd. This predecessor is strictly smaller than `n`, and its date condition holds in all cases. Strong induction begins with `1/9 -> 2/3 -> 1/3 -> 1`. The descent recursion takes `O(log^2 n)` steps: its only slowly decreasing case increases the distance from the upper binary boundary by a factor `4/3` at each fixed height. All claimed finite lengths follow.

The [sharp converse](../../research/astra-unbounded-20261130/explorer_c/SHARP_SIGNED_ZERO_DEADLINE_AT_ORDINARY_ENTRANCE.md) allows both negative factors to vary. If their last odd dates are `D,E` and the positive product first reaches odd integral `n` at `s`, clear all powers of three in the exact affine formula. Every term is positive, and the product of the final signed terms contributes `2^(D+E)`. Hence `2^(D+E-s) < n`. Modulo three, the only additional surviving term comes from the last positive odd departure, so `n-2^(D+E-s)` is a ternary unit. For `h=floor(log_2 n)` and `n>1`, this proves the exact bound

`D+E-s <= h` if `n != 2^h (mod 3)`, and `D+E-s <= h-1` otherwise.

The fixed-factor construction attains it. The upper bound extends to any even number of signed negative factors, with the sum of their last dates in place of `D+E`. Thus this representation covers every ordinary positive source, but it cannot supply arbitrarily long continuing signed control after the same fixed ordinary entrance. Subsequent convergence remains completely unproved.

## 4. Priority and parallel work

The history audit searched the archived research corpus for triple prime prescriptions, symmetric prime-product tables, zero-reaching products, fixed multipliers and prescribed first odd rational landings. The direct background is credited: PR224's two-factor weighted decorrelation, its finite signed zero shadows, and PR221's denominator clearance. This checkpoint does not rename those ingredients as new theorems. A contributes the relative selected-residue comparison and three marked balanced prime inputs; B adds all-frequency single-cylinder control and arbitrary dense prime sets; C adds the surjective fixed-multiplier landing construction and its attained sharp date bound.

The coordinator also read the parallel PR225 checkpoint at `def68702d650c69f778c8e043defcf243273691f`. Its bounded-gap prime-product theorem is a parallel development of the direction already published here at checkpoints 8 and 9, with a specific two-odd-step common grandchild construction and explicit growing-target first-entry control. Its smooth-progression restart theorem treats large odd slopes with a controlled fixed-S rough part; its positive resonant multiplier criterion and rounded-root discrepancy criterion remain open closing targets. These are separate, attributed work, not additional results claimed by this packet.

## 5. Verification boundary

The coordinator reran `check_signed_zero_landing.py` normally and with Python optimization. Both checked all 8,192 odd targets through 16,383 using the exact negative and positive rational orbits, with identical output. The guards are explicit and remain active under optimization. For the displayed `n=27` example the positive rational is `3035/243`, its first odd ordinary landing is at raw date seven, and the signed last odd date is eleven.

This checkpoint adds no Lean roots. The cumulative locally compiled and independently imported total remains **51 finite standard-axiom roots**, plus the separately disclosed native-decision complete corner cover. No asymptotic prime, Mellin, or infinite Collatz assertion is represented by that finite count. Outside formal verifications retain their prior attribution and were not recompiled as part of this checkpoint.

[Finite execution receipt](COORDINATOR_CHECKPOINT_10_REPLAY.json) records source hashes and outputs. The complete clean checkout is validated separately, with the exact reviewed science tree recorded in [the checkout receipt](CHECKPOINT_10_CHECKOUT.json). Repository validation checks integrity and the bounded regression suite; it does not prove the mathematical claims.
