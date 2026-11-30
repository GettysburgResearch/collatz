# Dyadic envelopes and counted siblings in an escaping component

Two positive integers are **counted siblings** if their shortcut trajectories have the same state at one common raw date with the same number of odd departures. This is an equivalence relation since a counted meeting persists at every later common date. The source itself is included. Every construction below uses ordinary positive integer starts.

**Written theorems.** For each supplied positive source, the suprema of the counted-sibling classes of its dyadic multiples, divided by the dyadic multiplier, increase to its corrected height. The proof constructs ordinary inputs for both sides of the counted meeting. In each escaping component and for **each prescribed represented height** `h`, the family of heights `2^j3^i h` contains odd class maxima whose nearest even sibling lies an arbitrarily large, finite distance below them.

A second conclusion uses the whole component. There are arbitrarily large odd class maxima whose classes contain **neither an even integer nor an integer congruent to two modulo three**. This follows from minimizing corrected height after bounding the ternary exponent from above; these minimizing classes need not lie in a prescribed positive smooth family. Consequently a finite but unspecified threshold for the local sibling alternative suffices to exclude escape even when witness displacements and meeting dates are unrestricted. The corresponding assertion with no threshold follows at once by applying the older global minimum argument. Excluding nonstandard positive cycles remains a separate problem.

## The homogeneous height and its counted classes

Write `q_t` for the odd count of `x` through raw time `t`, and `C_t` for its ordinary affine numerator, so that
\[
 A_t(x):=2^t3^{-q_t}T^tx
   =x+C_t/3^{q_t}
   =x+\sum_{i<t:\,T^ix\text{ odd}}2^i3^{-q_{i+1}}.
\]
These positive real numbers increase. Define `H(x)=lim A_t(x)`, allowing infinity. On an escaping trajectory the product formula and the uniform reciprocal bound on a simple positive path give `x≤H(x)≤Kx` for an absolute finite `K`. On a positive cycle the gain over a lap is strictly less than one, since the affine offset is strictly positive. Thus the height limit is infinite on every eventually periodic positive trajectory. A repeated state is eventually periodic, while a nonrepeating positive trajectory tends to infinity. The homogeneity identities on a finite-height component are
\[
 H(2x)=2H(x),\qquad H(Tx)=3^{x\bmod2}H(x)/2.
\]
These are known identities. [Simple positive path estimate and product formula](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) · [Weaver, Paper 207, §1, equal-gain classes at a minimizing source](https://rstation.ai/problems/collatz/papers/207/v1).

Fix one escaping forward component, meaning all sources whose future meets that of a fixed escaping source, allowing different meeting clocks. **Within this component** two physical starts have the same homogeneous height exactly when they are counted siblings. Indeed, choose independent clocks `t,u` at which the two starts meet, and denote their grades by `a,b`. Equal positive finite heights give `3^a/2^t=3^b/2^u` and hence `(a,t)=(b,u)` by unique factorization. Counted fusion implies equality by the same homogeneity. No such implication between different forward components is needed. For a height `h` represented in this component let
\[
              M(h)=\max\{n\text{ in the component}:H(n)=h\}.
\]
The set is nonempty by assumption and finite because every member is a positive integer at most `h`. Its maximum has no strictly larger counted sibling, since every sibling already belongs to this component.

## An exact dyadic envelope with genuine positive inputs

For any fixed positive `x`, let `L_j(x)` be the supremum of all counted siblings of `2^j x`, permitting infinity. Then
\[
                     2^{-j}L_j(x)\ \uparrow\ H(x).                   \tag{1}
\]
If `y` is a sibling at a common date, the nonnegative affine offset on its own word bounds `y` by the corresponding finite `A_t(2^j x)≤2^jH(x)`. Doubling both siblings preserves counted fusion after one common initial halving, proving monotonicity.

For the other inequality fix the actual word `w` of length `t` of the original `x`, with endpoint `z`, positive grade `a` and numerator `C`. Put `S=C/3^a`. For each `j` let `j′` be the largest multiple of `ord_(3^a)(2)` at most `j`. At the shared endpoint `z` and total length `j+t`, use the two words
\[
                0^j w, \qquad 0^{j-j'}w0^{j'}.
\]
The first starts at `2^jx`. The second starts at the positive integer
\[
             y=2^jx+2^{j-j'}(2^{j'}-1)S.                              \tag{2}
\]
Indeed `2^{j'}z≡z mod 3^a`, so the entire true word `w` can be inverted from `2^{j'}z`. Inversion at any suffix of grade `c≤a` changes its true native start by `2^l(2^{j'}−1)z/3^c` where `l` is the suffix length. Thus every reverse step remains integral and positive. The initial and final zero runs account for the other clocks. Both words have grade `a`. For fixed `w`, (2) gives `y/2^j→x+S=A_t(x)`. A zero-grade prefix already gives `A_t=x`. Taking the supremum in `t` proves (1), including the infinite case.

Here is an optional elementary version for growing eligible grades. For `a≥1` and `s=t+j≥4a` there is a physical same-date, same-grade sibling satisfying
\[
           0< 2^j A_t(x)-y<8^a.                                      \tag{3}
\]
The terminal `z` is a ternary unit because there has been an odd departure. At reverse odd step choose an exponent `e` corresponding to `e−1` doublings followed by one odd inverse, giving `(2^e z−1)/3`. In any four consecutive exponents at least one gives another unit: the two allowed residues for `2^e z` modulo nine are 4 and 7, and the six-cycle of powers of two has gaps two and four between them. At the first reverse step choose such an exponent in `[s−4(a−1)−3,s−4(a−1)]`; next use `a−1` such exponents in `[1,4]`. Finish with doublings at the source to make the raw length exactly `s`. The last odd letter in the *forward* word is at position `s−e≤4a−1`, counting from zero. Its source-normalized offset is strictly below `2^{4a-a}=8^a`: among words of length `4a` and grade `a`, moving all ones to the last positions maximizes the sum of `2^{p_i}/3^i`, giving `2^{3a}(1−(2/3)^a)`. Trailing zero letters leave that offset unchanged. Subtract this offset from the nominal inverse source `2^s z/3^a`. This proves (3) without a ternary mixing input.

Divisibility identifies the extraction issue exactly: for `0≤e≤j`, the supremum restricted to siblings divisible by `2^e` is `2^eL_{j-e}(x)`. Both candidates can be stripped of their initial `e` halvings, extending an earlier meeting if necessary. Thus even prescribing `j−g(j)` initial zero bits with any `g(j)→∞` retains the normalized envelope limit. Requiring all `j` zeros returns precisely to the original counted-sibling class.

## Maxima constrained to finitely thick dyadic residue sets

The following finite bound suffices. For each `l` choose just the least affine numerator among length-`l`, grade-`a` words in each occupied numerator residue modulo `3^a`. Equal numerators at fixed grade would give the same source residue modulo `2^l` by the parity-word bijection, so this representative is unique. Let `E_l` consist of the corresponding binary **source residues** modulo `2^l`. Every positive source with no strictly larger counted sibling lies in `E_l` at every depth: a different word of smaller numerator in its class would give the positive integral larger source obtained by adding the numerator difference divided by `3^a`. The affine identity and the parity-word bijection give the actual common endpoint at date `l`.

In particular
\[
  |E_l|\le \sum_{a=0}^l\min\{3^a,{l\choose a}\}=o(2^l).             \tag{4}
\]
For grades at most `3l/5`, sum the geometric bound, which costs `O(3^{3l/5})`. For higher grades the binomial tail is at most `(5/2)^l(2/3)^{3l/5}`, by weighting by `(3/2)^a`. Both exponential bases are strictly less than two. This least-numerator method is the finite representative count used in Weaver's stopped sibling construction. The present fixed-date estimate needs no pair-tail theorem. [Weaver, Paper 124, Lemma 3 and the stopped representative count](https://rstation.ai/problems/collatz/papers/124/v1).

In the fixed escaping component every `2^j3^i h` with `i,j≥0` is represented if `h` is. Doubling represents `2h`. To represent `3h` from any `n` at height `h`, write `n=2^v u` with `u` odd. The positive ordinary integer `3n+2^v=2^{v+1}T(u)` belongs to the same component and has height `3h`.

For **every** represented `h` the quantities
\[
       2^j3^i h-M(2^j3^i h)\quad(i,j\ge0)
                                                                        \tag{5}
\]
are unbounded. Suppose instead they all belonged to `[0,B]` for a fixed finite integer `B`. By (4) choose `l` so large that the union of the closed intervals `e+[0,B]` for `e∈E_l` is a proper closed subset of the circle of circumference `2^l`. Every `2^j3^i h` modulo `2^l` lies there because its class maximum belongs to `E_l`. For irrational `h` this contradicts Furstenberg's topological density theorem for the multiplicatively independent integers two and three applied to `h/2^l`. Only orbit density is used. [Furstenberg, *Disjointness in ergodic theory, minimal sets, and a problem in Diophantine approximation*, Theorem IV.1](https://mathweb.ucsd.edu/~asalehig/F_Disjointness.pdf).

For rational `h`, first replace it by a represented dyadic multiple `A/Q` in lowest terms with `A>0` and `Q` odd. Its smooth multiples are still among the tested labels. Put `v=v_2(A)`, fix `l>v+2` and vary `i` over one full period `2^{l-v-2}` of `3^i A mod 2^l`. All residues in this period are distinct, by the order of three modulo `2^{l-v}`. The integer `d_i=3^iA-QM(3^i A/Q)` is in `[0,QB]`. Consequently every one of the distinct residues would have to lie in `Q E_l + {0,…,QB}` modulo `2^l`. This set has at most `(QB+1)|E_l|` residues, fewer than the period for large `l` by (4). This establishes (5) in the rational case as well.

## Finite even-sibling gaps inside each prescribed smooth family

Write `J(h)=M(2h)−2M(h)≥0` for the dyadic increment. The largest even member of the class at `2h` is exactly `2M(h)`: the half of any even member is at height `h`, and the double of every member at `h` is in the class at `2h`. In particular a positive increment makes the maximum at `2h` odd, with distance `J(h)` to its nearest even sibling. Equation (1) and telescoping give
\[
                  h-M(h)=\sum_{j\ge0}2^{-j-1}J(2^jh).               \tag{6}
\]
If all increments on the prescribed family `2^j3^i h` had a common bound, (6) at all its heights would impose the same bound on all deficits (5). This proves that for **each** represented base height `h` of **each** escaping component, the increments `J(2^j3^ih)` are unbounded. At any such positive increment the even sibling exists. Thus even a bound depending on the specified base would exclude escape if it controlled all the sufficiently high gaps within that family.

## Arbitrarily high entire classes with no downward single-edge move

Fix a represented reference height `h_0`. For every state `n` of its escaping component, meeting the reference orbit at a pair of independent clocks gives uniquely determined signed integer exponents
\[
                       H(n)/h_0=2^{p(n)}3^{g(n)}.
\]
Ternary exponents `g(n)` are unbounded below. Indeed the component contains a ternary unit, for example the image of any odd state. From a positive unit `z` the inverse block used for (3) supplies a positive unit `(2^e z−1)/3` for some `1≤e≤4`; it is at height `2^e H(z)/3`. Iteration lowers the ternary exponent by one each time. The escape hypothesis ensures every such state has finite height. This iterative construction of arbitrarily many finite legal paths is all that the argument uses.

For each integer `K≥0`, minimize `H(n)` on the nonempty set `g(n)≤−K`. The minimum `h_K` is attained since `H(n)≥n` makes every bounded height sublevel finite. Its entire counted class belongs to the same exponent sublevel. An even member `n` would have a half of height `h_K/2` and the same ternary exponent. A member `n≡2 mod 3` would have the positive odd inverse `(2n−1)/3` at height `2h_K/3` and ternary exponent one smaller. Both conclusions contradict minimality. Hence every member is **one or three modulo six**. The heights `h_K` tend to infinity because any bounded height sublevel supports only finitely many exponents. The physical maxima `M(h_K)` also tend to infinity since any fixed finite set of positive starts has only finitely many heights.

It follows that **if every sufficiently large odd positive integer has a strictly larger counted sibling, an even counted sibling, or a counted sibling congruent to two modulo three, then no positive trajectory escapes**. No common bound on the meeting clock or difference of these true starts is needed. A witness may be the input itself for the residue condition. Without a finite exception list or unknown threshold, the original global corrected-height minimum already proves the implication: minimize over the entire component, then maximize the physical source in the finite equal-height class. The one-sided exponent cutoff is what lets the class maxima avoid every prescribed finite set. The unrestricted obstruction does not prescribe a starting positive smooth family, whereas (5)–(6) exhibit arbitrarily large finite even gaps in every such family. [Weaver, Paper 207, §1, corrected-height minimum and extremization inside its equal-gain class](https://rstation.ai/problems/collatz/papers/207/v1).

## Exact checks and Lean scope

The integer replay constructs 2,532 rotated zero-run pairs and 3,126 bounded-prefix inverse fans. A separate enumeration through depth 14 realizes 21,151 strict larger-sibling witnesses associated with nonminimal affine numerators. At depth 14 there are 5,425 least-numerator classes among 16,384 words. The checker verifies the two ordinary trajectories, counts and clocks directly. [Exact checker](check_dyadic_siblings.py) · [Machine-readable counts](../../../reports/edit-cover-20261130/explorer_a/check-dyadic-siblings.json).

`DyadicCountedSibling.lean` was compiled with Lean 4.36.0. It proves the finite positive-path lift, both arms of the zero rotation and the natural-number finite envelope recurrence. Equations (1) and (4)–(6), the Furstenberg application, the grade cutoff and the interpretation for escape have written proofs above. [Lean source](DyadicCountedSibling.lean).

## What is still required

The positive construction still needed is the local alternative at every sufficiently large odd positive integer. It is a pointwise positive target. For example, the words `001` and `100` supply adjacent counted siblings on their appropriate ordinary cylinders. More generally a run of positive odd steps followed by two even steps gives an even adjacent companion on the appropriate odd-start cylinder, by the earlier explicit word pair. These finite motifs do not exhaust ordinary inputs. The alternative concerns the existence of a true counted meeting with a positive integer. A scale-dependent neighbor that disappears on stripping dyadic factors does not supply it. [Earlier merger words and signed boundary addresses](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).

Excluding all escapes in this manner would still leave the separate question of positive nonstandard cycles. None of the global escape or cycle exclusions is established here.
