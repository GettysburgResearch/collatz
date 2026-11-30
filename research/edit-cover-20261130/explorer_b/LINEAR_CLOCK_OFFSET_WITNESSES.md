# Linear native clocks for strict offset witnesses

Let `x` be a positive odd integer. At a native odd depth `q≥1` write `z=U^q(x)`, where `U` strips all powers of two from `3x+1`. Let `A` be the sum of its first `q` valuations. This is the actual shortcut clock from `x` to `z`. The native normalized offset equals
\[
 b=z-3^q2^{-A}x.
\]
An outward inverse word from `z` has successive positive odd states `y_i`, exponents `e_i≥1`, partial clocks `E_i=e_1+⋯+e_i`, and increasing offsets
\[
 b_i=\sum_{k=1}^i 3^{k-1}2^{-E_k},\qquad
 y_i=2^{E_i}3^{-i}(z-b_i).
\]
At the supplied endpoint the [finite optimizer](../coordinator/EXACT_NORMALIZED_OFFSET_OPTIMIZER.md) decides whether any depth-`q` word has `b_q>b`. The [all-fates classification](../explorer_c/PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md) proves that finding some such depth for each positive odd `x>1` is equivalent to Collatz convergence.

**Theorem 1.** Whenever a strict witness exists at this exact odd depth, there is a strict witness at the same depth whose aligned ordinary shortcut clock is at most `A+4(q−1)≤5A`. On every winning word, its first strict partial improvement occurs by raw clock `A−2`.

Take any winning word and form the real shadow
\[
 d_i=\frac{2^{E_i}}{3^i}(b-b_i)
     =y_i-2^{E_i-A}3^{q-i}x,\qquad
 d_{i+1}=\frac{2^{e_{i+1}}d_i-1}{3}.
\]
Every shadow is dyadic. As soon as `E_i≥A` this shadow and all its remaining states are integers. A positive value stays positive at every subsequent integral step. A zero before the last step would give the next value `−1/3`, which is not dyadic. At the last step a winning word has a strictly negative shadow.

Let `j` be the first index with `b_j>b`. Its previous shadow is nonnegative, so `−1/3≤d_j<0`. Equality on the left is impossible for a dyadic number. This interval contains no integer or half integer, hence `E_j≤A−2`. The native offset itself has exact reduced denominator `2^A`: in the native inverse expansion the last term has an odd numerator and every earlier numerator becomes even after clearing that denominator. No equality of offsets at an earlier clock can conceal a first crossing.

If `j<q`, the actual `y_j` is a ternary unit because the original word continues from it. From every positive odd ternary unit at least one of the exponents from one through four gives a positive odd unit predecessor. There are two exponents of the required parity in this range, and multiplying by four changes which unit class modulo nine is present, so at most one gives a multiple of three. Complete with `q−j` such steps. All following offsets increase. The resulting inverse clock is at most `A−2+4(q−j)`. This also covers `j=q` without any completion. Taking the maximum with `A` and adding leading true even steps to whichever source has the shorter clock gives the stated aligned clock. If the new outer source is `v` and new total is `E`, strict improvement says `v2^(−E)<x2^(−A)`. Thus the actual starts at the aligned clock have a common endpoint and grade, and the competitor is strictly smaller. The theorem bounds some witness. The globally maximizing word is a different query.

The [Lean arithmetic kernel](NativeScalarCrossing.lean) verifies the two-clock margin after clearing the dyadic denominator and the unique floor operation from the strict gap. Explorer C's [counted-path kernel](../explorer_c/ProtectedTower.lean) already verifies the native bound `2^A z≤4^q x`. The full trajectory criterion and search completeness are written proofs.

## An affine comparison starting at the unlifted source

**Theorem 2.** A supplied odd positive `x` has a strict offset witness at some depth if and only if there are an integer `r≥0` and a positive integer `v<3^r x` with an actual counted meeting
\[
 T^t x=T^t v,\qquad q_t(x)-q_t(v)=r
\]
at some common ordinary clock `t`. When `r>0` require `3∤v`. Moreover, whenever the witness exists one can take `v=2^ℓ y` with `ℓ≥2`, `y` odd, and
\[
 0<3^r x-v< 2^\ell/3,\qquad y=\left\lfloor3^r x/2^\ell\right\rfloor .
\]

For necessity, use the first strict crossing in Theorem 1. Put `r=q−j` and `ℓ=A−E_j`. The crossing shadow lies strictly between `−1/3` and zero, giving the displayed approximation with `y=y_j`. The positive source `v=2^ℓ y_j` makes `ℓ` true even steps followed by the native reverse comparator's `j` odd departures in `E_j` further clocks. It reaches `z` at the supplied native clock `A` with grade `q−r`. If `r>0`, the winning path continues beyond `y_j` and thus `y_j` is a ternary unit.

Conversely take any such strict affine comparison, without any bound on the size of the gap. Write `v=2^ℓ y` with `y` positive odd. Extend the meeting forward at equal clocks, if needed, to a common odd endpoint `z` after the initial even string and after at least one odd departure on each arm. Such odd states recur after finite halving strings on every positive trajectory. If its clocks at `x` are `A,q`, the arm from `y` has raw clock `A−ℓ` and odd depth `j=q−r`. At its partial offset,
\[
 b_j-b=3^{q-r}2^{-A}(3^rx-v)>0.
\]
When `r>0` the terminal outer source `y` is a unit and admits `r` more inverse steps. Their positive offset increments give the desired full-depth witness. When `r=0` the strict witness is complete.

The translated source in this equivalence is compared at the original native clock, without any starting lift of `x`. The signed odd-count difference must hold at the actual meeting. Density-one affine synchronization for a changing ordinary input does not imply an affine comparison for a specified `x`.

## A polynomial-time decision at a supplied positive source

**Theorem 3.** Given positive odd `x` in binary and an odd-depth bound `Q≥0`, the first strict witness depth through `Q`, or its absence through `Q`, can be determined with
\[
 O\bigl(Q(Q+\log(2x))^2\bigr)
\]
ordinary shortcut steps and elementary integer operations on integers of `O(Q+log(2x))` bits. The depth parameter itself is measured by its value. This is a polynomial bound for the supplied native query, even when the first witness does not occur within the search range.

Store the true raw date and odd endpoint of each native grade through `Q`. Their last raw date satisfies
\[
 2^{A_Q}U^Q(x)\le 4^Q x,\qquad A_Q\le 2Q+\log_2 x,
\]
by multiplying `2^e U(s)=3s+1≤4s` at every positive odd step. A first crossing at a native grade `q≤Q` must have `0≤r=q−j<Q`. For each such `r`, enumerate
\[
 2\le\ell\le\lfloor\log_2(3^r x)\rfloor,\qquad
 y=\lfloor 3^r x/2^\ell\rfloor .
\]
Retain odd `y≥1` with `0<3(3^r x-2^ℓy)<2^ℓ`, requiring `3∤y` when `r>0`. There are at most `O(Q(Q+log(2x)))` pairs before any filters. At raw clock `ℓ` the proposed ordinary input `2^ℓ y` has state `y` and odd count zero. Advance it through the last native date, checking each stored odd endpoint for equality and for actual grade `q−r≥1`. At any successful date Theorem 2 constructs a strict full-depth witness at that very grade. For the earliest true witness, Theorem 1 gives one of these pairs at its grade. Taking the smallest successful grade is therefore exact. Early termination of a pair at its first success and pruning dates that cannot improve the current smallest grade preserve this minimum.

There are `O(Q+log(2x))` raw steps per retained pair. Each start has size at most `3^Q x`, and a shortcut step on a positive integer at most doubles it. These bounds give the stated integer sizes and operation count. Full arbitrary-terminal exact maximization and the native strict-comparison decision are different computational tasks. Explorer C independently bounded the total raw clock of a globally maximizing depth-`q` word by `4q−2` through successive unit-prefix comparisons. The polynomial decision uses the first crossing at the *supplied* native input.

The [native comparison search](native_scalar_witness.py) returns both the scalar comparison and the genuinely smaller padded counted witness. The [independent optimizer comparison](check_native_scalar_witness.py) replays every depth bound from zero through eight for 129 positive odd sources against the coordinator's arbitrary-root exact DP. It verifies 1,161 answers and separately tests source one through depth 60. For `x=27` the native search first finds a violation at odd depth 40 and shortcut time 66, at the positive endpoint 5. Its affine source is `14,348,288=3^12·27−619`, with exactly 12 initial even steps and 28 odd departures by that endpoint. The full counted starts `14,155,776` and `14,148,305` then meet at 5 after 85 shortcut steps with exactly 40 odd departures. The earliest-depth assertion here is the result of this bounded polynomial replay, and the two displayed paths can also be iterated directly.

## A power saving for ordinary positive sources

**Theorem 4.** Put
\[
 \rho=H_2(3/5)=-(3/5)\log_2(3/5)-(2/5)\log_2(2/5)<0.971.
\]
For real `X≥2`, put `L=⌊log₂ X⌋`. All but `O(X^ρ)` positive odd `x≤X` have some strict witness with native clock `A≤L` and aligned ordinary clock at most `5L`. Both claims concern actual positive trajectories.

Write `W_q` for the forward valuation words whose reversed inverse word maximizes the offset at depth `q`. There are exactly `2·3^(q−1)` words in `W_q` for `q≥1`. Each unit class modulo `3^q` has one unique maximum by the finite optimizer theorem. Its representative positive odd terminal gives a genuine maximizing word. Conversely every word fixes its own terminal residue modulo `3^q` by its affine formula. Thus distinct residue classes contribute distinct words. Also `W_0` consists of the empty word. Every forward prefix of an optimal word is optimal: replacing the corresponding outer suffix in the inverse construction by one with a larger offset strictly increases the complete offset. The root for that replacement stays fixed.

Consider the first `L` shortcut parity bits of an odd source. If they contain `k≥1` odd departures, the first `k−1` complete odd gaps specify the word through the last such departure's input. That input occurs strictly before `L`; the final part of the displayed parity word is a one followed by zeros. If the source has no strict witness for any native total at most `L`, those `k−1` whole gaps form a single word from `W_(k−1)`. For each such word there is at most one possible ending at fixed `L` and `k`. The count of unresolved parity words at grade `k` is therefore at most
\[
 \min\{3^k,\tbinom Lk\}.
\]
The unfinished final valuation may be arbitrarily large. The count uses only completed gaps before that valuation and so needs no distributional bound on its length.

Summing over `k≤3L/5` costs `O(3^(3L/5))`. The sum over `k>3L/5` is at most `2^(L H₂(3/5))` by the usual binomial upper-tail bound. Since `(3/5)log₂3<H₂(3/5)`, the total is `O(2^(ρL))`. A length-`L` parity word determines exactly one class modulo `2^L`: one iteratively clears the even denominator in the affine formula, whose source coefficient is odd. Each class contains at most two integers in `[1,X]` with the chosen `L`. Theorem 1 gives the witness clock.

This power bound on exceptions as `X` varies permits individual positive integers to remain exceptional at every horizon. For example, the protected standard source one does so. The unresolved fixed-source assertion is that every positive odd source greater than one eventually leaves the optimal language. The earlier results on [division minima](https://rstation.ai/problems/collatz/papers/1/v3) and [balanced minimal valuation words](https://rstation.ai/problems/collatz/papers/139/v2) optimize the raw division total. The count here uses the normalized offset after true dyadic alignment.

## Every finite valuation pattern occurs on an infinite surviving branch

The restriction to positive ordinary inputs matters even after imposing optimality at every native prefix. Given any nonempty finite word `W` of positive valuations, an infinite branch of the optimal-prefix language contains `W` periodically on its tail. The witness to this statement is one fixed negative rational with odd denominator. In particular, neither a uniform bound on the valuation alphabet of all such branches nor a universal forbidden contiguous valuation pattern is possible.

Append enough ones to `W` that the enlarged block `B` of length `k` and total `P` satisfies `3^k>2^P`. Its positive-offset affine composition has a unique negative rational fixed point. The denominator before reduction is `3^k−2^P`, prime to six, and its numerator is odd. Each cyclic shift gives the corresponding odd negative rational point, since its fixed point is likewise unique. Thus the prescribed divisions have their exact stated valuations. The reduced denominator `d` stays fixed throughout the cycle: multiplying a coprime numerator by three, adding its denominator, and removing powers of two preserves coprimality with `d`. Use a primitive lap if the block was a repetition.

Fix the absolute numerator `b` of one cycle point. Consider all positive odd numerators `m` for which the signed point `−m/d` reaches `−b/d` through negative odd rational states. If the first such visit has raw and odd clocks `t,q`, put
\[
 A^-(m)=m 2^{-t+(P/k)q},\qquad R=2^{P/k}/3<1.
\]
Extending by laps preserves this value and the residue of `q` modulo `k`. On a first-hit path all absolute odd-departure numerators `m_i` are distinct, and `3m_i−d>0`. Telescoping gives
\[
 A^-(m)=b R^q\prod_{i<q}\frac{3m_i}{3m_i-d}
       \le b R^q\exp\{d(1+\log(q+1))\}.
\]
Indeed the positive integers `3m_i−d` are distinct and `log(1+s)≤s`. The right side tends to zero. Within each residue modulo `k` a cycle representative has positive value, so only bounded first-hit odd depths need be considered for a maximum.

At any one such depth the inverse-word formula gives `A^-(m)=R^q(b+dβ)`. Every integral ternary inverse word at the signed root has negative rational states with denominator `d`, since on absolute numerators its steps are `m↦(2^e m+d)/3`. The residue recurrence for the normalized offset depends only on the unit root modulo `3^q`. Its finite maximum is attained and its word is legal at the signed root. Words that made an earlier visit to `−b/d` give the same value and residue after removing laps. Taking the finitely many depth maxima therefore gives a physical signed rational maximizer in every residue.

Take any such maximizer `−m/d`. At a native prefix of `s≥1` odd steps, a different inverse word of the same depth with larger offset would give a second genuine signed ancestor `−n/d` with `n2^{-E_n}>m2^{-E_m}`. Extend both arms from their common endpoint to the specified cycle point. Their odd clocks to that point agree, and the displayed inequality would strictly increase `A^-` within the same residue. This contradicts maximality. The signed source therefore has an optimal native prefix at every odd depth. Its tail traverses `B` indefinitely. Each of its finite words also has positive ordinary realizations on the corresponding binary cylinder. This last finite statement does not turn its one fixed signed rational into a positive ordinary source.

For a denominator-one instance the negative orbit through `−17` has valuations `(1,1,1,2,1,1,4)` around its seven odd points. The argument gives a negative odd integer whose all-depth optimal branch visits exponent four infinitely often. Allowing the denominator used above supplies arbitrarily large exponents across surviving branches. The proof does not assert that a single individual surviving branch must have unbounded exponents.
