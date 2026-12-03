# A prime and its square almost determine each other's first landing at polynomial barriers

Let \(p\) be uniform on the primes in \((P,2P]\), \(L=\log P\), and \(L^{200}\le B\le P\). Write \(Y_d=\mathrm{Pass}_B(p^d)\) for the first odd shortcut state at most the integer \(B\), with a separate failure label. A relation on the odd label pairs has three properties.

* The actual pair \((Y_1,Y_2)\) belongs to the relation with probability \(1-o(1)\), uniformly in this range.
* Each finite label has at most \(O(L^2)\) partners in either direction.
* Independent draws from the **actual two marginal laws** belong to the same relation with probability \(o(1)\). Thus the total variation distance between the joint law and the product of its marginals tends to one.

Each conditional Shannon entropy is \(O(\log\log P)\). If \(\log B/\log\log P\to\infty\), the two marginal entropies, the joint entropy and the mutual information are each \((1+o(1))\log B\). These statements also hold on uniform odd integer parameters. The resulting dependence is on actual moving landing labels. Their subsequent orbits and any fixed pair of terminal minima are still separate questions.

## Short true entrances on both paths

Put \(Y_0=2^{\lfloor .9\log_2P\rfloor}\) and \(g=1-H_2(\log_3 2)+1/351\). For some absolute \(C,\kappa>0\), both paths have made their true first raw entrance in \([1,B]\) by time \(CL\), outside probability
\[
                     O(P^{-\kappa}+L^4 B^{-g})=:O(\varepsilon_P).
\]
For the square, the [true first-passage proof](TRUE_FIRST_PASSAGE_POWER_RANGE.md) charges the initial passage failure to \(Y_0\) by \(O(P^{-\kappa})\). If \(B\ge Y_0\) this already proves the claim. For smaller \(B\), a failure to enter by the deadline entails either the same initial failure or a first bad landing at a stage threshold strictly exceeding \(B\). The estimate for these bad landings, proved there before (5), is \(O(L^4 B^{-g})\). Shortening the final successful stage at the first actual entrance retains the same deadline.

For the linear arm one can start the same ordinary good-stage run directly at \(p\). Initial bad points cost \(O(L^2P^{-g})\) by Wren's bad-site count and the prime normalization. Each later bad landing at a threshold \(U>B\) occurs at some date \(t=O(L)\), with every prior state above \(U\). For a fixed landed integer and date the true product identity places the source in \(O(1)\) intervals, each of length \(O(PL/U)\), exactly as for the square before taking square roots. All such thresholds satisfy \(U\le 2P\), so integer rounding is absorbed. Summing \(O(1+(\log U)U^{1-g})\) bad labels per threshold and \(O(L)\) dates costs \(O(L^4B^{-g})\) on primes. All good-stage ranks decrease geometrically. This proves the common clock statement, with a larger absolute \(C\) if needed. [The bad-stage estimate and time control](https://rstation.ai/problems/collatz/papers/102)

Let \(r_d\in(B/2,B]\) be the first raw landing when its clock \(t_d\le CL\) is retained. Its odd part is \(Y_d\), and conversely \(Y_d\) has exactly one dyadic lift in \((B/2,B]\). For either arm, for any changing set \(A\) of finite odd labels at this barrier,
\[
     \Pr(Y_d\in A\cup\{\infty\})
        \ll \varepsilon_P + L^3|A|/B.                                   \tag{1}
\]
Indeed at each retained date and raw value, the same physical product formula leaves \(O(1)\) possible grades. For each grade it gives \(O(1+PL/B)\) source parameters in the octave, since the square root has bounded relative distortion there. Sum the \(O(L)\) dates, divide by the prime count \(\gg P/L\), and use \(B\le P\). The ordinary parameter normalization is easier. The separate [setwise estimate](SETS_OF_TRUE_SQUARE_LANDINGS.md) removes powers of \(L\) on the smaller full-exponent barrier range.

## A list determined by either actual label

For each good entrance let \(j_d\) be its odd grade and define its multiplicative correction \(V_d\) by
\[
 r_d= 3^{j_d}2^{-t_d}p^d V_d,\qquad
                 1\le V_d\le e^{CL/(3B)} .
\]
Dividing the two exact identities gives
\[
   r_2=\lambda r_1^2 V_2/V_1^2,\qquad
   \lambda=2^{2t_1-t_2}3^{j_2-2j_1}.
\]
Thus \(1/(4B)\le\lambda\le 8/B\) for all sufficiently large \(P\), and
\(|r_2-\lambda r_1^2|\le C' L\) with absolute \(C'\). Use as the relation exactly those finite label pairs whose dyadic lifts satisfy this last inequality for some \(\lambda=2^a3^b\) in the given interval with \(|b|\le 2CL\). For fixed integer \(b\) the interval permits only \(O(1)\) integer \(a\), since its endpoint ratio is constant. Thus there are \(O(L)\) candidate slopes. Each slope allows \(O(L)\) integer values of \(r_2\) at fixed \(r_1\). Conversely \(2\lambda r_1\ge1/4\) on the raw band, so at fixed \(r_2\) it allows only \(O(L)\) values of \(r_1\). The dyadic lift is bijective, giving the claimed two partner lists.

The actual pair belongs to this relation on the common good event. Under the product law, integrate (1) for the partner list selected by the other independent value. Its probability is \(O(\varepsilon_P+L^5/B)=o(1)\). This proves the total variation assertion, uniformly. The single-target physical strip was available in [the prior first-landing versus full-cone proof](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md). Here the ratio of the two **stopped** products on one prime constrains their joint distribution, including after both dyadic projections.

## Information at the common barrier

Condition first on the good-event indicator, costing at most \(\log 2\) in the entropy chain rule. On the good part the other outcome has only \(O(L^2)\) choices. On its complement it has at most \(B+1\) choices. Thus both conditional entropies are \(O(\log L+\varepsilon_P\log(B+1))=O(\log L)\), since \(200g>10\).

For \(\log B/\log L\to\infty\), fix \(0<\eta<1\). Labels of marginal probability greater than \(B^{-1+\eta}\) comprise at most \(B^{1-\eta}\) finite labels. Their combined mass and failure are \(o(1)\) by (1). The remaining entropy is at least \((1-o(1))(1-\eta)\log B\), and the entire entropy is at most \(\log(B+1)\). Letting \(\eta\downarrow0\) proves both marginal equivalents. The chain rule and the conditional bound give the joint and mutual information equivalents.
