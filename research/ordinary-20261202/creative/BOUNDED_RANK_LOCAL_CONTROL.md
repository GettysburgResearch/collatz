# Every fixed extremal rank displacement admits ordinary paths of arbitrary finite length

Fix integers \(k,T\ge1\). There exist \(k+1\) finite ordinary odd paths indexed by dates \(-T,\ldots,T\), with all \((k+1)(2T+1)\) states distinct and prime to three. Across the entire collection the genuine least odd state is \(s\), the genuine greatest odd state is \(M<3s\), and exactly \(k-1\) of all the folded rays lie strictly between \(M\) and \(3s+1\) in a common physical octave. Both endpoints are actual folded labels. The minimum and all temporal paddings can be arbitrarily large.

The [369-rank restriction](FOLDED_TERNARY_GAP.md) applies on one closed ordinary cycle. These open paths realize every surviving position even when the minimum and maximum are imposed across the whole observed rectangle. [Earlier simultaneous native interpolation](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/HIGHER_DIFFERENCES.md) gives different finite higher-difference controls. The construction here anchors both actual extrema and counts their intervening dyadic rays.

## An exact calendar and endpoint stencil

Use the octave \([7s/4,7s/2)\). Let
\[
 B_t=\left\lfloor\log_2((8/7)3^t)\right\rfloor,\quad
 b_t=B_{t+1}-B_t,\quad \lambda_t=2\,3^t/2^{B_t}.
\]
The nominal folded physical sizes are \(s\lambda_t\), with \(7/4<\lambda_t<7/2\), \(\lambda_0=2\), \(\lambda_1=3\). The values \(\lambda_t\) are all distinct because 2 and 3 are multiplicatively independent. Other dates therefore avoid both special values. Give every arm tag one if \(\lambda_t<2\) and two otherwise, except at dates zero and one:

| Date | Minimum arm | Maximum arm | Each of the \(k-1\) intermediate arms |
|---|---:|---:|---:|
| 0 | 2 | 1 | 1 |
| 1 | 2 | 1 | 2 |

The native exponents \(e_t=b_t+\log_2(c_{t+1}/c_t)\) belong to \(\{1,2,3\}\). In fact a winding one has \(\lambda_{t+1}=3\lambda_t/2\). If an arm begins such a step with tag two it never ends with tag one, including the exceptional edge from date zero. The adjacent incoming and outgoing windings there are two. All nonspecial limiting physical values \(\lambda_t/c_t\) lie strictly between one and three. The special minimum and maximum limiting values are respectively one and three.

## Actual positive integer starts

A fixed native word of length \(T\) with exponent sum \(a\) and carry \(C\) satisfies \(2^a y=3^T x+C\). For each arm choose the date-zero native state in the residue class modulo \(2^{a+1}\) which makes its future terminal quotient odd. Choose its residue modulo \(3^{T+1}\) to impose the prescribed past with the earliest state congruent to one modulo three. Concretely, if \(a_-\) and \(C_-\) are the past exponent sum and carry, require \(2^{a_-}x\equiv C_-+3^T\pmod{3^{T+1}}\). These independent congruences give a nonempty class modulo a joint integer \(Q_i\). They impose the exact exponents at every intermediate edge by peeling the forward affine word modulo increasing powers of two, or reading the same word backwards from its odd terminal quotient. Earliest units then give units at every later date.

Choose the minimum arm's date-zero native state \(s\) in its class and fix its residue modulo the common multiple \(Q\) of the arm moduli. Its date-zero folded label is \(2s\). On the other arms take date-zero labels \(2s-e_i\), where \(e_1>e_2>\cdots>e_k>0\) put each old odd label in its prescribed class. The largest gap belongs to the maximum arm. Within fixed congruence classes these ordered gaps exist by choosing successively from the smallest gap upwards. They may be held fixed as \(s\) grows through its class modulo \(Q\).

The minimum arm's next folded label is \(3s+1\). All the others become \((3(2s-e_i)+1)/2\), strictly below \(3s+1\) in increasing order. The first of those is the genuinely odd maximum candidate \(M=3s-(3e_1-1)/2\). The \(k-1\) intervening labels have tag two and represent odd values approaching \(3s/2\). As \(s\to\infty\), each prescribed folded path divided by \(s\) tends to its displayed \(\lambda_t\). Consequently all remaining true odd values lie strictly between \(s\) and \(M\). Labels from different dates have distinct limiting folded sizes and cannot interpose in this particular interval. Labels from the same date can be made distinct and ordered at every date by separating the initial gaps by a sufficiently large multiple of \(Q\): each finite update has a common positive slope and a bounded additive difference. Thus all claimed properties hold simultaneously.

One may also prescribe the local scale of the spacing. Fix any auxiliary integer \(P\to\infty\) and choose \(s\) in the same class within \(Q\) of \(P^5\). Choose each gap in its required class within \(Q_i\) of \(2s(1-2^{-(k+1-i)/P})\). Their successive target separations grow like \(2s\ln(2)/P\), so the order and all cylinder conditions persist. At the extreme pair this gives
\[
                 3-M/s=3(1-2^{-k/P})+O_{k,T}(1/s).
\]
The parameter \(P\) calibrates the local geometric spacing. It is not a claimed period of the paths.

The [constructive integer replay](check_bounded_rank_controls.py) defaults to \(k=369,T=18\). It verifies all 13,690 ordinary odd states, each recorded edge, the common octave, the true extrema and the complete intervening rank count. Positivity is checked by the actual least state.
