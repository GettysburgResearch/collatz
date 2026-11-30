# The ordinary diagonal stabilizes, and a positive rational can stay optimal forever

## Eventual stabilization at a supplied positive integer

Fix an ordinary positive odd source \(x\). Set \(z_q=U^q x\) with native raw clock \(A_q\). Run the [polynomial physical optimizer](POLYNOMIAL_PHYSICAL_OFFSET_OPTIMIZER.md) at terminal \(z_q\), depth \(q\). For either the all-odd or the ternary-unit outer restriction, the winning **ordinary source** eventually becomes constant as \(q\to\infty\). Its raw clock minus \(A_q\) eventually becomes constant as well. These conclusions apply regardless of the fate of \(x\).

In an escaping component the eventual winner is the unique minimum of \(F(y)=y/H(y)\) over the specified source type at the signed grade of \(x\). Such minima exist for both types. Two sources at the same signed grade have an actual equal-odd-depth common endpoint. Indeed, continue either of their common future meetings to an odd state. The number of intervening odd steps on either arm is the increase in grade, hence equal. Consequently the minimizing source reaches some \(z_{q_0}\) at depth \(q_0\), and then reaches every \(z_q\) at depth \(q\ge q_0\) with fixed raw-clock difference. Every competing leaf at this depth is in the same grade. With \(s\) its raw clock the score is \(z_q-3^q2^{-s}y=z_q-H(z_q)F(y)\), giving the claim by uniqueness. [Attainment for both types](FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md).

For a positive periodic basin fix an odd reference cycle point with primitive clocks \((P,k)\). Use \(A(y)=y2^{-t_y+(P/k)q_y}\) and the residue \(q_y\bmod k\) of the odd count to that reference. In every residue both source types occur on the cycle. The coercivity and fixed-depth attainment proof for all odd sources applies also to units. At fixed depth, integrality of an added outer unit is simply an extra ternary digit. Alternatively a maximizing sequence in the restricted set has the same constant-coordinate compactness proof. Align the arrivals of the unique residue minimizer and \(x\) at the cycle point by full laps to give a common endpoint at equal odd depths. At all subsequent native depths the comparison of \(y2^{-s}\) is equivalent to comparison of \(A(y)\) in the residue. This proves eventual constancy of the ordinary winner and clock difference in this case as well. [Cyclic comparison and coercivity](PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md).

Thus every supplied \(x\) has a finite date after which the returned winning word consists of a fixed initial *forward* prefix from the winning source followed by the actual remaining native tail. In the standard basin the eventual winner is \(1\) for both restrictions. Conversely a returned source \(1\) at any native depth gives an actual visit of \(x\) to \(1\), since \(U^q(1)=1\). Stabilization has no effective all-fates deadline here. This diagonal result concerns the moving terminals \(U^q x\). At a fixed nonperiodic positive terminal, the winning sources instead tend to infinity, as each bounded source reaches that terminal at most once.

## A concrete positive rational with an optimal native word at every depth

For an odd rational number with odd denominator the odd map uses the usual two-adic valuation of \(3x+1\). The fixed positive rational \(7/5\) has an optimal ordinary-residue offset word at **every** native odd depth. Its valuation word is
\[
                   (1,2,1)\,\overline{(1,1,3)}.
\]
The finite maximization here is the usual normalized inverse score over all ternary-legal exponent words, with no denominator restriction artificially placed on the algorithm. A unit positive integer in the same terminal class modulo \(3^q\) admits exactly the same exponent words at this depth. The rational source itself lies outside the integer problem.

Write a rational state as \(m/5\). The numerator map is \(m\mapsto(3m+5)/2^{v_2(3m+5)}\). Its positive cycle \(19\to31\to49\to19\) has raw and odd periods \((5,3)\). The sole odd negative numerator with \(3m+5>0\) is \(-1\), whose image \(1\) is fixed. Hence no negative preimage can reach the cycle through zero or a positive gateway. Every ternary-legal inverse word at a root in this cycle basin has positive odd numerators throughout, since its inverse states are rational with denominator dividing five and its forward states are deterministic. Starting at a numerator prime to five preserves that property on every inverse step.

For a positive odd numerator arriving at 19 after \((t,q)\), put
\[
         A_5(m)=m2^{-t+5q/3},\qquad R=2^{5/3}/3.
\]
Taking more full laps changes neither this quantity nor \(q\bmod3\). At one true odd step to \(u\), the ratio \(A_5(m)/A_5(u)=R\,3m/(3m+5)\) exceeds one for every \(m\ge29\). Indeed \(32\cdot29^3>92^3\) and the equivalent bound \(2^{5/3}>3+5/m\) only improves for larger \(m\). If the first three odd inputs of a putative minimizer all exceed 27 then passing to its third odd iterate strictly lowers \(A_5\) in the same phase. More directly, any such source can be reduced in blocks of three until its next three inputs include some \(z\le27\), since it eventually reaches this specified cycle containing 19. Thus it suffices to compare zero, one and two inverse steps at the finitely many basin numerators \(1\le z\le27\).

At depth one only the least legal exponent, at most two, is needed to maximize the inverse offset. At depth two there is some first exponent \(e\le4\) with unit output and then a final exponent \(f\le2\), giving score \(2^{-e}(1+3\,2^{-f})\ge7/64\). Every first exponent \(e\ge5\) has score at most \(5/64\). Thus the finite comparisons require only \(e\le4,f\le2\). These score comparisons are independent of scale: at fixed \(z\), odd depth \(j\) and raw clock \(s\) the source satisfies \(m2^{-s}=3^{-j}(z-5\beta)\), so larger \(\beta\) gives smaller \(A_5\). Cycling each of the fourteen small odd numerators and comparing the resulting rationals gives the following minima.

| Arrival phase modulo 3 | Minimizing numerator | Exact \(A_5^3\) |
| --- | --- | --- |
| 0 | 7 | 2744 |
| 1 | 3 | 864 |
| 2 | 21 | \(9261/4\) |

The three minima cannot be improved by an arbitrary-depth inverse replacement at any point of their respective forward paths. Such a replacement would have a positive odd outer numerator in the same cycle phase, and would strictly decrease its normalized \(A_5\) after extending both paths to 19. This proves all-depth optimality. The orbit of numerator 7 starts \(7\to13\to11\to19\) before following the displayed cycle. The [exact replay](check_positive_rational_control.py) uses integer arithmetic for all trajectory and cube comparisons.

At native raw clock \(A\), every ordinary integer in the same parity cylinder as \(7/5\) satisfies \(5n\equiv7\pmod {2^A}\). For sufficiently large \(A\), positivity of \(n\) and \(5n\ne7\) imply \(n\ge(2^A+7)/5\). Such a lift can reproduce any finite part of the language; it cannot reproduce the full rational orbit using a fixed ordinary positive initial value. Earlier [signed rational language controls](../explorer_b/LINEAR_CLOCK_OFFSET_WITNESSES.md) realize arbitrary finite valuation factors. This denominator-five example supplies a genuinely positive periodic tail and a specified positive transient with all-depth normalized optimality.
