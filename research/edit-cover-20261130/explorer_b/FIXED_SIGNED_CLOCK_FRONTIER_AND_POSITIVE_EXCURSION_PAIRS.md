# One signed clock frontier and positive counted meetings above the starting gain

[The positive frontier theorem](../explorer_a/ONE_EXTRA_ODD_AT_THE_NATIVE_DEADLINE.md) gives a sufficient local test for boundedness of all positive orbits. At a tested source, let an actual native arm have raw length `t`, odd count `q` and endpoint `z`. The test succeeds if the source has a strictly larger counted sibling, or if a competing positive arm to `z` of length `s` and odd count `r≤q+1` has
\[
                    2^s3^q < 2^t3^r .                         \tag{1}
\]
A counted sibling reaches the same state at the same raw date and odd count.

Two elementary results below distinguish the role of the positive source from the constraints on a parity word. First, the one **fixed negative integer** `−5` satisfies the entire opposite system at every date. Every one of its finite tests, including the ternary digit needed for `r=q+1`, transfers to infinitely many true positive starts. Second, there are explicit families of true positive counted siblings four apart for which every nonempty prefix of both trajectories has homogeneous gain strictly above one all the way to their first certified meeting. Their joint supercritical segment can be arbitrarily long. This gives a positive larger-sibling template on actual input classes where neither of the exhibited arms drops its coefficient before the meeting.

## The full clock obstruction at the signed integer minus five

Extend the same shortcut map to signed integers. On negative inputs its magnitude map sends odd `v` to `(3v−1)/2` and even `v` to `v/2`. The signed cycle from `−5` is `−5,−7,−10,−5`. It has raw period three and odd count two.

Every first arrival from `−m≠−5` to `−5` has strictly positive integer weight `2s−3r`. Indeed magnitudes one through four all visit the fixed magnitude one and never visit five. Hence `m>5`, and every odd departure magnitude `v` before this first arrival is at least seven. The exact product gives
\[
         \frac{2^s}{3^r}
            =\frac m5\prod_{v\text{ odd before arrival}}
                          \left(1-\frac1{3v}\right)
            >\left(\frac{\sqrt8}{3}\right)^r,                 \tag{2}
\]
using `20/21>√8/3`. This includes a path with no odd steps, since `m/5>1`. Each subsequent cycle lap has weight zero. Thus every signed path ending at `−5` has nonnegative weight, with weight zero precisely for a path starting at `−5`. Nonnegative signed sources cannot visit this negative cycle.

Let any signed competing path from `y` meet the native `−5` orbit at a state `z`, with the parameters above. Append the same continuation from `z` back to `−5` on both arms. Subtracting the zero weight of the native whole laps gives
\[
                       2s+3q\ \ge\ 2t+3r .                    \tag{3}
\]
If `r≤q`, then `2^s(√8)^q≥2^t(√8)^r` and `3≥√8` imply `2^s3^q≥2^t3^r`. If `r=q+1`, (3) forces `s≥t+2`, so the competing ratio is at least `4/3`. Equality of both clocks and grades in (3) forces `y=−5` by (2). Hence the signed source has **no other counted sibling** and satisfies every required inverse-clock lower bound for `0≤r≤q+1` at every date.

For each `N`, every positive `x≡−5 mod 3·2^N` fails both finite tests through date `N`. At a date `t≤N` it has the native parities of `−5`. The endpoint displacement is
\[
               z_+-z_-=3^q2^{-t}(x+5)\in3^{q+1}\mathbb Z .
\]
Pulling the same comparison word back from the signed endpoint is therefore integral whenever `r≤q+1`. Each required odd inverse remains integral by successively reducing this displacement, so the signed companion follows the word genuinely. The underlying equality of gains is independent of the lift. For a counted sibling the source displacement is exactly `x+5` on both arms. A strictly larger positive counted sibling would therefore give a distinct signed sibling of `−5`. One positive integer cannot lie in all these binary cylinders.

For comparison the [signed fixed-point construction](../explorer_c/NEGATIVE_INTEGER_TEST_FOR_COUNTED_MAXIMA.md) gives other negative examples with arbitrarily large finite gaps to their nearest even sibling. Its test permits such a sibling. The single `−5` source here excludes every other counted sibling and controls the one-extra-odd deadline with unrestricted signed competitors.

A different relevant priority is Weaver's Theorem 2 for a positive forward accelerated word over exponents one and two with no adjacent twos. It proves that the native division sum is minimal at its odd depth and on each suffix. If the word begins with one, every other odd source at the full depth has strictly greater division sum. For a positive odd input divisible by three this already yields finite failures of (1), including nonperiodic choices of the word. At an odd endpoint of native grade `q`, an arm of grade `r<q` costs at least the native suffix sum. The omitted `q−r` exponents from the start sum to at most `3(q−r)/2`. A `q+1`-odd inverse needs two extra clocks: a different prefix of inverse grade `q` already costs one extra, whereas the native prefix lands on a multiple of three with no further odd inverse. Leading raw zeros at a competitor source only add clocks. A violating intermediate arm extends to the next native odd endpoint. Parity coding and the one source trit realize arbitrarily long such finite words at varying positive integers. [Weaver, Paper 1, Theorems 2, 4 and 6](https://rstation.ai/problems/collatz/papers/1/v3)

## Positive counted siblings with two expanding prefixes

Consider the length-eleven words in forward chronological order
\[
                u=11011111000,\qquad v=11111010100 .
\]
Each has seven odd bits. Their respective affine numerators are `2903` and `2347`, and a direct check of their eleven prefixes gives `3^a>2^j` at each positive prefix length `j` and its grade `a`. The odd-denominator rational fixed points of their respective affine returns are
\[
                   \xi=-2903/139,\qquad \xi+4=-2347/139 .
\]
Their stated parity words hold modulo `2^11` by the usual inverse parity formula. Repetition gives the same assertion modulo `2^{11L}` for any `L≥1`. Their common homogeneous gain per lap is `g=2187/2048>1`.

For every `L≥43` first prescribe the actual positive source `x≡ξ mod 2^{11L}`. Then `x,x+4` follow `u^L,v^L`, and at that date their respective states are `Z,Z+4`. Indeed the return maps have the same homogeneous gain and their fixed points differ by four. Increasing `x` by `2^{11L}` increases `Z` by the odd integer `3^{7L}`. Consequently one further binary condition can select `Z≡16 mod 32`. The two positive arms then have terminal suffixes `00001`, `00100`: the finite ordinary pair `16,20` meets at `2` after five steps and one odd departure, and every lift by a multiple of 32 preserves that meeting.

The resulting cylinder modulo `2^{11L+5}` gives
\[
          T^{11L+5}x=T^{11L+5}(x+4),\qquad
          q_{11L+5}(x)=q_{11L+5}(x+4)=7L+1.                  \tag{4}
\]
Both arms have gain exceeding one at every nonempty date through (4). The repeated part has this property by its prefix check. The minimum suffix gain is `1/16`, and `2187^{43}>16·2048^{43}`. Before completion of the repeated part the two words have distinct first eleven letters. At each lap boundary their states differ by four, so they have had no earlier counted meeting. In the suffix the initial pair `16,20` has its first counted meeting on the fifth step, and this holds on its entire cylinder. Thus (4) is their **first** counted meeting.

Every ternary class for `x` can be imposed at the same time. In particular either hard positive class `3,7 mod 12` from the frontier theorem is compatible with the cylinder, and in both cases `x+4` is a genuine strictly larger counted sibling. The two-preparation construction supplies a closed formula for whole input progressions at unbounded first meeting times. It does not assert the full dual clock inequalities (3) for those positive inputs. A source with a known expanding prefix can still have a different arm satisfying (1).

The use of expanding negative rational cycles and a later positive merger is established. In particular Weaver v3, Lemma 12 and Theorem 13, pairs different denominator-139 rational histories and restarts at bounded offsets to produce before-descent common futures at raw clocks differing by one. Its Theorem 10 also compares competing division sums on periodic blocks. The explicit pair here keeps displacement four, uses equal raw clocks and grades from the original two starts, and verifies the coefficient bound on both arms through the first counted meeting. [Weaver, Paper 1/v3, §§ Exact rational-cycle criteria and Smaller sources after the rational shadow](https://rstation.ai/problems/collatz/papers/1/v3)

## Direct finite test at a supplied source

At a fixed native date let `B_w` be the affine numerator of its length-`t`, grade-`q` parity word. For each `s,r` let `R(s,r)` contain the residues `2^{-s}B_v mod 3^r` of all length-`s`, grade-`r` words. Exactly those residues can occur as ordinary endpoints at that clock and grade. The test for `r=q+1` by the deadline `t+1` is therefore
\[
      2^{-t}(B_w+3^q(x\bmod3))\bmod 3^{q+1}
                  \ \in\ R(t+1,q+1).
\]
For every `r≤q` the endpoint residue only uses the finite parity word. To test (1) at this `r` it suffices to check exact clock `s=t-\lfloor\log_2(3^{q-r})\rfloor-1` when `s≥r`, since an earlier arm can be padded by initial doublings of its physical source. When the shortest `q`-odd inverse already has clock `t`, an extra-odd arm by `t+1` is equivalently a counted sibling congruent to two modulo three. In such an arm the prefix through the first odd step can take only one raw step, since the remaining `q` odds require at least `t` steps. Conversely the odd inverse of such a counted sibling supplies the extra step.

There is also a positive physical cutoff independent of any ternary search. Every strict arm (1) starts below `2^t z/3^q=x+B_w/3^q`, by the true positive affine identity. Every larger counted sibling starts at most at the same ceiling. If all native prefix gains exceed one, `B_w/3^q≤q/3` by its sum over odd departures. Hence at any supplied such source only positive integers at most `x+q/3` need inspection at this finite horizon. These are exact cutoff and lifting facts; they supply no uniform termination theorem as the native date grows.

[Finite replay](check_signed_clock_frontier.py) · [Integer certificate](../../../reports/edit-cover-20261130/explorer_b/signed-clock-frontier.json) · [Lean integer-weight kernel](SignedClockFrontier.lean)

The checker replayed 32,964 relevant inverse arms at 405 signed or positive lifted dates. It checked the complete actual trajectories of 18 positive pairs at clocks from 478 through 2,821. Normal and optimized Python agreed. The two Lean kernels compiled locally with Lean 4.36.0 and Std. They formalize the passage from (3) to the integer power inequality and the one-extra-trit divisibility, while the signed product argument and the family construction have the written proofs above. [Lean replay](../../../reports/edit-cover-20261130/explorer_b/signed-clock-frontier-lean.txt)
