# Checkpoint 13: large-conductor distribution of actual predecessor marks

## Frozen scope and verdict

The reviewed agent commit is cc852bb55e78109ae3694599e98f12bc0326e348. Its [large-sieve source](../../research/astra-open-horizon-20261129/explorer_b/LARGE_SIEVE_PREDECESSORS.md) is **VERIFIED as a written proof** at the stated scope. The coordinator independently reconstructed the source-row identity, both large-sieve applications, the exact subtraction of the small-prime projection, the two-stage sieve and the positive numerical margin. Agent C independently reconstructed the same main arguments before developing a different short-interval consumer.

The theorem compares the actual average in each progression to its actual projection on the largest small-prime divisor of the modulus. It does not prove a fully centered Bombieri–Vinogradov theorem for every modulus. Keeping this distinction is essential to the proof and to its use in the sieve.

The large-conductor estimate needs only the finite high-source invariance of the mark and the classical additive large sieve. The three-factor consequence additionally uses the pinned counted-fusion estimate for small moduli and the classical linear sieve. It does not use RH. A separate [outside RH/GRH intake](OUTSIDE_RH_AND_GRH_INPUT.md) records an available externally verified input for subsequent stronger consumers; that input plays no role in the theorem reviewed here.

## Physical source rows

After s shortcut steps, a word of grade a has the exact formula 2 to the s times the endpoint equals 3 to the a times the source plus its integer numerator. At one fixed grade, two different words cannot have the same numerator: the numerator determines the starting residue modulo 2 to the s, and that residue determines the entire word. The coordinator checked that this injection is used before treating the numerators as a set.

Choose s proportional to log log X. The retained words have grade at most three fifths of s and real offset at most a fixed power of log X. The grade tail is an ordinary binomial large-deviation estimate. For the offset, the two fair affine updates have average equal to the previous offset plus one quarter, so Markov bounds the discarded fraction. This is a bound on the complete binary word population, independent of the unknown mark at the endpoint.

Because every source modulus is odd, a progression samples the binary classes uniformly up to one additional occurrence per class. This controls the discarded words in each actual progression, including the progression selected to maximize the error. The extra occurrence cost is negligible throughout the claimed modulus range.

Replacing the word-dependent output interval by the common scaled interval only changes sources within a polylogarithmic distance of an original endpoint. The replacement does not manufacture arbitrary integer endpoints: each new solution of the affine identity has the word's precise starting residue and hence actually follows that word. Such sources are positive and stay above the fixed defect threshold throughout these s steps. Uniqueness of the source word prevents summing an interval-boundary error once for every word.

At grade a, split the numerator into its residue B modulo q=3 to the a and its quotient z. Choose the endpoint residue y0 modulo q. The full physical ledger is then

    source = b + (2 to the s) j - z,
    endpoint = y0 + q j.

The endpoint gate gives the same interval of j values for all z on this row. Thus the endpoint values of the arbitrary bounded mark form one coefficient array independent of z. This independence of the two finite indices, together with numerator injection, is the decisive exact input; no terminal mixing theorem is inserted here.

## Both large-sieve factors and the modulus subtraction

Expand the progression indicator into additive characters and group them by reduced denominator h. The normalized progression mean has one copy of every reduced character whose denominator divides d. Subtracting the normalized mean for the small-prime divisor e(d) removes exactly those with denominator dividing e(d). Every remaining denominator contains a prime at least w, so h is at least w.

For moduli in a dyadic block at size D and denominators at size H, each denominator occurs at most a constant times D/H times. Taking absolute values permits a different maximizing source residue at every modulus. The row factors as the exponential sum over the set of z values times the exponential sum of the arbitrary endpoint coefficients at frequency multiplied by 2 to the s. Cauchy–Schwarz separates them.

The reduced fractions with odd denominator in this block are separated at scale H to the minus two. Multiplication by 2 to the s permutes the reduced numerators at each odd denominator, so the second family has exactly the same spacing. The two additive large sieves therefore give the square root of the product of the two usual length-plus-spacing bounds. Their lengths are J and M, with J bounded by (2 to the s) times a polylogarithmic factor divided by q, and M=X/(2 to the s).

The coordinator independently simplified the result after summing the coarse rows by Cauchy–Schwarz. The four terms are, up to fixed constants:

- the square root of the offset cutoff divided by H;
- the square root of q divided by 2 to the s;
- the square root of the offset cutoff times 2 to the s divided by X;
- H times the square root of q divided by X.

The retained grade bound makes q/(2 to the s) decay by an arbitrarily prescribed power of log X after increasing the constant in s. The first term is controlled by the lower cutoff w; the last by the logarithmic loss below the square-root modulus range. The middle physical-length error is a negative power of X times a fixed logarithmic power. The constants can be chosen in the stated order. The numbers of grades and dyadic blocks and both boundary errors are absorbed in the spare logarithmic powers. This verifies every term in the final average, including its reciprocal-modulus normalization.

## Small primes and the genuine three-factor population

The counted growing-gap fusion statement was reread at its full pinned PR146 source in the preceding checkpoint. On an original odd progression of odd modulus e, the progression parameter cycles through the odd binary classes at a short physical deadline. Comparing all even shifts below twice e and then averaging tiles the odd source octave. This yields the stated small-modulus comparison, uniformly for e bounded by any fixed logarithmic power. Its reference mean is the odd-source mass divided by X, not divided by X/2.

The small-prime sieve is performed first, at a fixed large sieve parameter and polylogarithmic level. Its upper and lower model sums differ from the actual product of local factors by a controllably small relative amount. Replacing the small-modulus means costs at most their uniform error times a logarithmic harmonic sum; this is smaller than the small-prime product.

For the other prime range, the large-conductor theorem separates each original divisor sum into the small-prime mean and an independent large-prime model sum. Every product has one small-prime part, exactly the one required by the theorem. In the sum with an additionally designated large prime, multiplicity stays bounded because only a bounded number of such primes can divide a modulus below the fixed distribution level. This is why the weak small-modulus error is multiplied by the second sieve product instead of being paid across all moduli independently.

The pointwise lower combination of two disjoint sieves is L0 U1 + U0 L1 - U0 U1. The coordinator expanded its difference from the product of the two true indicators into three nonnegative terms. This remains valid when a lower sieve weight is negative. The freshly compiled Lean declaration proves this finite algebraic fact over the integers.

The primary [linear-sieve formulation in Weighted sieves with switching, Lemma 2.5](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C) was inspected, including its dimension hypothesis, the exact upper and lower functions on the used ranges, and the treatment of a small upper-sieve parameter. The present proof applies the divisor weights in two disjoint ranges and checks their remainder sums separately, as above.

For cutoff exponent one fifth, factor threshold exponent one third and distribution exponent 0.49, the Richert weight is nonpositive on every surviving squarefree integer with at least four prime factors, once X is large. Its extra factor 1.01 absorbs the source octave's endpoint correction. The count of sources divisible by the square of a prime above the roughness cutoff is negligible even without a mark. Thus a positive weighted total gives actual sources with at most three prime factors, counted with multiplicity, all above X to the one fifth.

The integral for the main margin was reconstructed by partial fractions. The source's rational logarithm bounds are used in the correct directions, including the negative coefficient of the third logarithm. A fresh exact replay certifies a normalized margin greater than 0.06038007. Choosing the fixed preliminary sieve error smaller than that margin proves the claimed positive population on every sufficiently large octave whenever the marked odd mass has positive lower bound.

## Execution and unresolved step

[The coordinator replay](CHECKPOINT_13_COORDINATOR_REPLAY.json) records a fresh copy of both finite sources. The Python run checks 10,395 exact physical source rows, 1,152 progression readouts and the rational interval bound for the sieve margin. Its output followed by the fresh Lean source output matches the agent's committed reference byte for byte. Assertions were enabled; no optimized Python execution is claimed.

Lean 4.36.0 compiled the source with warnings treated as errors, and a separate audit imported the resulting object, checked both declaration types and printed their axiom dependencies. These two roots use the listed standard axioms. The cumulative selected local finite/algebraic root count is **77**. The large-sieve inequality, asymptotic parameter choices and infinite sieve deduction remain written mathematics.

The new arithmetic population does not establish convergence of its members. A hypothetical additional component is forced to have many rough sources of restricted factorization, but no argument here makes those sources enter the standard component. Subsequent prime or two-factor refinements must preserve the same physical-source accounting and address that further dynamical step explicitly.
