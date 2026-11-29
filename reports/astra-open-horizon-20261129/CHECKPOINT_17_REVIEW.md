# Checkpoint 17: exact dyadic rays, anchor returns and a lower bound for nonfusion

## Boundary and verdict

The reviewed source pins are explorer A's local commits eb3342f07f99dee46c3da0c3e1e9a949b1c59c06 and b6df3b8a33595a172bc8f99785ab237bfa0e8a2f. Explorer C's independent review is pinned at 43814630538c6028760e77270414ff1136f133e1. Exact source identities are in CHECKPOINT_17_SOURCE_FINGERPRINTS.json.

The coordinator independently reconstructed all three written papers and replayed the six finite Lean roots. Verdict: **VERIFIED in the stated written scope, with the imported packing and finite-block inputs retained explicitly.** The results allow arbitrary positive cycles and hypothetical escaping components. They do not assume the Collatz conjecture. The local formal roots cover the positive third-denominator construction, not the full infinite classification.

The main papers are [dyadic prefix fusion rays](../../research/astra-open-horizon-20261129/explorer_a/DYADIC_PREFIX_FUSION_RAYS.md), [fixed dyadic anchor returns](../../research/astra-open-horizon-20261129/explorer_a/FIXED_DYADIC_ANCHOR_RETURNS.md), and [local spectrum counts and sparse cuts](../../research/astra-open-horizon-20261129/explorer_a/LOCAL_SPECTRUM_COUNTS_AND_SPARSE_CUTS.md).

## 1. The exact equivalence concerns counted fusion

Write a equivalent to b when, after one common finite shortcut time, their endpoints and accumulated odd counts agree. The witness time is unrestricted and can depend on the pair. This is stronger than eventual membership in one ordinary component, where two trajectories may meet at different clocks or with different odd counts.

For every positive real alpha, put n_k=floor(2^k alpha). The theorem proves

eventual success of every edge n_(k+1) equivalent to 2 n_k

if and only if 3 alpha is dyadic.

Thus every irrational address has infinitely many actual counted-fusion failures at these specific successive prefixes. A failure may occur even when both trajectories converge to the standard cycle. The theorem says nothing contrary to such convergence.

The previous individual irrational-cut result supplies other matched ordinary starts across a cut. It does not imply success of the next prefix itself, and the new classification does not contradict it.

The imported analytic input is the uniform reciprocal tail on simple odd trajectories. The coordinator inspected the statement and attribution in [Weaver 176, section 1](https://rstation.ai/problems/collatz/papers/176/v1): the reciprocal sum above M tends uniformly to zero, and the full simple-path product is bounded. The theorem is attributed there to Valbuena's packing work. The present review uses that stated input and does not claim to have newly proved its entire external source chain.

## 2. Every successful prefix is forced into a bounded odd grade

After moving past the proposed final failure, rescale the address to beta and let m=floor(beta), with m at least one. Transitivity, persistence of counted fusion and simultaneous doubling imply

x_i=floor(2^i beta) equivalent to 2^i m

at every date. The decisive step is a uniform finite target and a uniform bound on the number of odd departures needed to reach it.

For an escaping component, corrected height xi is homogeneous under the raw map and doubles under an even lift. An integer odd-date function J increases by one on odd departures and is constant on even edges. Counted fusion preserves both quantities, so J(x_i)=J(m) and xi(x_i)=2^i xi(m).

The strict inequality xi(m)>m+1 provides a fixed margin. For odd m the defect is

xi(m)-m=(1/3) sum over j at least zero of 2^S_j/3^j.

Every exponent is at least one, so the series dominates the all-ones geometric sum, which equals one. Equality would require every exponent to be one. That would make m+1 divisible by every power of two, impossible for a positive ordinary integer. For even m, stripping the even factor multiplies the positive defect by that factor.

Since x_i<2^i(m+1), its survival fraction is bounded above by (m+1)/xi(m), strictly below one. Reciprocal packing forces its future to visit some odd z in one fixed bounded set. The odd count to z is J(z)-J(m), bounded uniformly because the set of possible z is finite. No uniform numerical bound on J over all ordinary components is asserted.

For a cyclic component, fix any cycle site z, raw period a and odd count b. The positive affine correction around a lap gives a-b log2 3>0. For any visit to z at clocks t_x,q_x, define D(x)=b t_x-a q_x. Appending complete laps does not change D, so it is well-defined even if x already lies on the cycle. It is invariant under counted fusion, while D(2^i m)=D(m)+b i.

Use the first visit of x_i to z. Its pre-visit segment is simple, including any partial traversal of the cycle. The exact product formula gives

t_x=log2 x-log2 z+q_x log2 3+the sum of positive logarithmic corrections.

Packing bounds the last sum. Substitution into the D identity bounds (a-b log2 3)q_x because log2 x_i-i remains bounded. Hence the odd count is uniformly bounded for every positive cycle, with no assumption about its identity or size.

This argument also works separately for any one successful pair x equivalent to 2^i m in the entire interval [2^i m,2^i(m+1)). It does not need all preceding prefix edges to have succeeded.

## 3. Bounded grade first gives the two-three denominator

Suppose infinitely many x_i reach a bounded target set after bounded odd counts. Extract a fixed target z and odd count q. Positivity gives

3^q x_i at most 2^t_i z at most 4^q x_i.

Thus t_i-i is bounded and can be made a fixed integer d on a subsequence. If s_1 through s_q are the raw positions of the odd departures, the affine identity is

3^q x_i/2^i=2^d z minus the sum of 3^(q-r)2^(s_r-i).

For each of the finitely many terms, s_r-i is bounded above. On a further subsequence it is constant or tends to minus infinity. The limiting address therefore belongs to the rationals whose denominators contain only powers of two and three.

This is only a subsequence conclusion. Excluding higher powers of three requires the all-dates odd-count bound from the previous section.

Write alpha=A/(2^nu 3^mu) in reduced odd denominator. If mu is at least two, there are arbitrarily large k for which 2^(k-nu)A is one modulo 3^mu. The corresponding ordinary n_k tend in the binary topology to -1/3^mu. Its first odd shortcut is the strictly positive rational (1-3^(1-mu))/2.

A nonzero positive rational with odd denominator cannot have only finitely many odd departures: after the last such departure, indefinitely repeated halvings would require infinite binary valuation. Any fixed initial parity word of this rational is inherited by all sufficiently late n_k in the chosen residue. Their physical states throughout that finite word are at least n_k/2^t and hence exceed any fixed bounded target set. Choosing the word with more than the uniform odd-count budget contradicts success at all dates.

For a dyadic alpha, all late prefix edges are equalities. For odd denominator three, the two possible residues give either 3n_k+1=2^h A or 3n_k+2=2^h A. The first source is odd; the second is even with odd half for sufficiently large h. Both reach A in exactly h shortcut steps with one odd departure. Consequently the next prefix and the doubled previous prefix have the same explicit witness. This completes both directions.

## 4. Fixed-anchor return times are ultimately periodic

For fixed ordinary m and beta in [m,m+1), consider just the dates when floor(2^i beta) is counted-equivalent to 2^i m. The finite-grade proof applies individually at each successful date. Therefore an infinite set of returns already implies beta belongs to the two-three rationals. Every other address has only finitely many returns to this fixed anchor, a stronger assertion than infinitely many failed successive edges.

There is one bound D_m on the relevant odd count, independent of beta. At most D_m odd positions, a bounded target set and t=i+O_m(1) specify every successful integer x by the affine identity. The population of successful integers in [2^i m,2^i(m+1)) is consequently O_m((1+i)^D_m). Any infinite return address has three-denominator exponent mu at most D_m.

For beta=A/(2^nu 3^mu), inspect each unit residue r attained by 2^(i-nu)A modulo 3^mu. Its binary limit is -r/3^mu in (-1,0). While a rational remains in that interval, either parity branch strictly increases its real value and preserves a denominator dividing 3^mu. There are only finitely many such rationals, so it must reach zero or become positive. Positive exit excludes all sufficiently late returns in that residue class by the same bounded-grade argument.

The inverse tree of zero within (-1,0) is exact. The first site is -1/3. Its two predecessors are -2/3 and -5/9. At or below -1/2 the even inverse leaves the interval, and only the odd inverse remains. Thus the only two sites of exact denominator 3^mu that reach zero are

-1+(2/3)^mu and -1+2^(mu-1)/3^mu.

They use exactly mu odd departures. Their residue numerators are 3^mu-2^mu and 3^mu-2^(mu-1).

For either residue, every sufficiently late source reaches A at raw time i-nu with odd count mu. At that same time the doubled anchor is 2^nu m with odd count zero. All late return decisions are therefore governed by the single fixed finite-witness predicate

T^t A=T^t(2^nu m), with Q_t(2^nu m)=mu+Q_t(A).

If it holds, both and only the two zero-reaching residue classes recur. Their exact density over dates is 3^(1-mu), because two generates all units modulo 3^mu. If it fails, there are no late returns. The dyadic case similarly reduces to ordinary counted fusion of A with 2^nu m.

This proves ultimate periodicity without supplying an algorithm for a negative answer to the fixed witness predicate. The unresolved dynamics has been retained in that predicate rather than silently decided.

## 5. A componentwise lower bound for actual failures

Let B_C contain the n in an ordinary component C for which 2n+1 is not counted-equivalent to 2n. For every L at least three, write R=2^L. The theorem proves that arbitrarily far intervals of R consecutive integers contain at least R/(8L) members of B_C.

The coordinator reread the pinned PR146 affine-ray construction supplying arbitrarily high finite intervals inside every prescribed component. It constructs an actual common endpoint, then routes that endpoint to a chosen positive ternary-unit target. Every positive component contains such a target. This is a physical ordinary-integer statement.

Assume instead that beyond a threshold every R-block has fewer than R/(8L) deleted parents. In the full binary tree, delete only the odd-child edge at a member of B_C. Surviving descendants of a vertex in C stay in C.

Sample R consecutive starting vertices and L independent appended bits. At depth h the parent is uniform on 2^h R consecutive integers, partitionable into R-blocks. The chance of encountering a deleted edge at one of the L positions is at most 1/8 by the union bound. Hence at most R/4 of the R starting sites can have fewer than R/2 reachable macrochildren.

A high R-block inside C supplies a nonpoor root. Its R macrochildren are again consecutive. At least R/2 are reachable and at most R/4 are poor, leaving at least R/4, and hence at least two, reachable nonpoor children. This can be iterated indefinitely. It produces uncountably many surviving binary rays. Removing the countably many ambiguous expansions leaves uncountably many real addresses with all edges counted-good, contradicting the exact countable classification above.

The known adjacent-pair cylinder bound gives O(R/square root L) failures in every R-block, even across all components. The coordinator inspected the scalar-input statement and attribution in [Weaver 124, section 2](https://rstation.ai/problems/collatz/papers/124/v1); its imported pair chain and tail are kept as inputs. Thus the new lower bound has logarithmic denominator L while the general upper has square-root denominator. The lower is achieved somewhere arbitrarily far in each component, not in every interval or on a specified orbit.

## 6. Why the uniform upper bound does not force a large surviving boundary

The companion constructs a separate binary cutting model: delete the odd-child edge exactly when the parent's binary popcount is a square. Every surviving path can append only finitely many ones, because it cannot cross the next square. Each rooted surviving boundary is countable.

Yet every H-interval has only O(H/square root(log(2H))) deleted parents, uniformly in its position. In an aligned dyadic block the popcount is a fixed prefix count plus a binomial variable. In its central range, eligible squares are separated by a constant times square root L, uniformly in the prefix. Gaussian point bounds summed over square-root-length bins give O(L^(-1/2)); the tails are exponentially small. At most two aligned blocks of the next dyadic length cover an arbitrary interval.

This is an exact combinatorial control for the proposed inference from sparse local deletions to uncountably many surviving rays. It is not claimed to be the actual Collatz deletion set.

## 7. Quantitative local structure of the escape spectrum

For an assumed escaping component, fix a lower odd date j and a survival margin epsilon. Every site of date at least j and survival at most 1-epsilon must visit one of finitely many small odd targets by packing. Its odd depth to that target is bounded by the target's date minus j.

If x is at most X, the sum of at most D inverse exponents is at most log2 X+O_D(1). This gives only a power of log X possibilities for such sites, uniformly over all dates above the fixed lower date.

For the real cover, write the exact survival value at a depth-d inverse child as

f(z) times [1-z^(-1) sum from r=1 to d of 3^(r-1)2^(-s_r)],

with d bounded and s_r the backward partial exponent sums. Discarding terms with s_r greater than log2(1/delta) changes the value by O_D(delta). Only a power of log(1/delta) truncated expressions remain. Every fixed portion of the spectrum bounded away from one therefore has upper box dimension zero. No assertion is made about a uniform cover at the endpoint one, where the required depth bound can diverge.

## 8. Local formal evidence

The coordinator copied DyadicPrefixRays.lean to a fresh directory, compiled with warnings as errors and imported its six roots from a separate audit module. All passed, and the output matched the agent receipt byte for byte. The roots prove the even lift, the dyadic tower, both third-denominator parity cases, their unified witness and the equal-clock/equal-grade prefix edge. They report only propext and, where used, Quot.sound.

The cumulative locally replayed named root count is 99. The exclusion of other real addresses, cycle invariant argument, ultimately periodic return classification, macrobranching lower bound, box covers and sparse cutting model are written mathematics. They are not included in the six finite formal roots.
