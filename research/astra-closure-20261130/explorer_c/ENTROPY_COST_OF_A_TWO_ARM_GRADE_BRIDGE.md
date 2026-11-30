# Polynomial cost for exact simultaneous grades on every fixed sum

**Written theorem.** In the fixed-total split \((U,w-U)\) of [the reset theorem](FIXED_TOTAL_RESET_MARKERS.md), there are absolute constants \(c,C,K>0\) such that, for every binary total \(w\), integer date \(j\) large enough and integer grade \(|g-j/2|\le cj\),
\[
 \Pr\{Q_j(U)=Q_j(w-U)=g,\ e_j(U),e_j(w-U)\le K\}
       \ \ge j^{-C}\exp[-C(g-j/2)^2/j].                              \tag{1}
\]
Neither the constant nor the cost depends on the total's trajectory. The same result allows two different prescribed grades in that range, with the sum of their squared deviations in the exponent. Counting a terminal grade on a single Haar arm already requires a polynomial loss at its center and a Gaussian loss for moderate deviations. No sharp exponent or sharp Gaussian constant is claimed.

An earlier [quadratic moderate-deviation theorem for genuine inverse rows](https://github.com/GettysburgResearch/collatz/blob/d444e332d111115daa650c58a917dd46dacd4c1e/research/astra-nine-hour-20261128/machinery/phase4/SHARP_MODERATE_DEVIATIONS.md) gives the sharp worst-target coefficient for one positive ordinary inverse arm at prescribed odd and raw clocks with bounded intercept. Here one free binary variable drives two arms with a prescribed sum and potentially different grades. The underlying uniform eleven-step grade cells are the [prior PR226 finite table](../../astra-unbounded-20261130/explorer_c/INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md). The argument below bounds the simultaneous grade cost up to absolute constants.

## A uniformly inexpensive change of the block law

After every arbitrary split prefix, let \(P\) be the ordinary uniform law on its next eleven free bits. Each arm separately has fair native bits, hence both block grades have mean 5.5. The [PR226 table](../../astra-unbounded-20261130/explorer_c/INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md) gives mass at least \(a=8/2048\) at **each** ordered grade pair in \(\{4,5,6,7\}^2\), uniformly in the past. To change the first mean by \(d_1\), shift probability \(d_1/2\) from cell (4,5) to (6,5), reversing the transfer for a negative increment. Change the second independently by shifting \(d_2/2\) between (5,4) and (5,6). Keep the relative chances inside each cell. For \(|d_i|\le\eta\) small, the new probability \(P_d\) has density ratio within \(1\pm\eta/(2a)\) against \(P\), and
\[
    D(P_d\Vert P)\le \sum_x (P_d(x)-P(x))^2/P(x)
                       \le C_a (d_1^2+d_2^2).
\]
This is a conditional law at each chart, so the same prescription works after arbitrary previous choices.

For a small fixed \(p>0\) let \(q=(1+3^p)/2^{1+p}<1\). For either arm the real intercept at a block end satisfies
\[
             E_d[(e')^p\mid\text{past}]\le q_*e^p+C_*,
              \qquad q_*=(1+\eta/(2a))q^{11}<1,                     \tag{2}
\]
after reducing \(\eta\). Indeed each arm's eleven bits under \(P\) are independent fair bits, giving the indicated moment of its multiplicative factor. The finite-block additive intercept is bounded. The two marginal moment inequalities do not require that the arms be independent.

## Correcting the grades at successive length scales

Reveal \(j\bmod11\) initial free bits, for example all zero, losing at most \(2^{-10}\). There remain \(n=\lfloor j/11\rfloor\) blocks. Draw a straight line, separately for each arm, from its current grade to its specified final grade. Its slope \(v_i\) is within \(\eta/4\) of 5.5 after making \(c\) small and \(j\) large. With \(m\) blocks remaining, require both current errors \(b_i\) from the lines to have magnitude at most \(A\sqrt m\) and both intercepts to be at most \(K_1\). These conditions hold at the start with suitable absolute constants.

When \(m\ge2m_0\), take \(l=\lfloor m/2\rfloor\) blocks with the two tilted conditional means programmed to \(v_i-b_i/l\). The errors at the **end** of the stage are martingale sums with increments bounded by 11 and mean zero. Fix \(A\) sufficiently large that the variance bound \(121l\) on each sum and Chebyshev's inequality make either grade failure at tolerance \(A\sqrt{m-l}\) cost at most \(1/8\). Take \(m_0\) large so that \(A\sqrt m/l\le\eta/2\) and \(q_*^{m_0}\le1/16\). By (2), with \(K_1\) large, the probability of either individual intercept exceeding \(K_1\) is at most \(1/8\). A union bound shows the next stage conditions hold with tilted probability at least \(1/2\).

By the entropy chain rule, the divergence of the tilted stage law from uniform is at most
\[
              C l \sum_i(v_i-5.5)^2+C A^2.
\]
If an event has tilted probability at least \(1/2\), its original probability is at least \(\exp[-2D-2\log2]\); apply the two-cell entropy inequality to the event and complement. This lower bound is uniform over every allowed starting prefix of this stage. Multiply over the \(O(\log j)\) half-length stages. At the last \(m_0\le m<2m_0\) blocks the remaining exact grade requirement on each arm is an integer in \([4m,6m]\), by enlarging \(m_0\) again. Realize these prescribed sums via the original table. The cost is constant, and the intercepts stay uniformly bounded since each terminal block uses at most six odds on either arm. The total exponent is \(O(\log j+n\sum_i(v_i-5.5)^2)\), proving (1).

## From grades to actual addition

At a reset marker \(j\), apply (1) with \(g=Q_j(w)\). Replace the intercept bound of the [virtual reset](FIXED_TOTAL_RESET_MARKERS.md) by the larger fixed \(K\) of (1), enlarging its fixed template length. The same proof gives
\[
       p_w(N)\ge j^{-C}\exp[-C(Q_j(w)-j/2)^2/j]\,2^{-(N-j)}
                                                                    \tag{3}
\]
whenever the bounded-intercept marker and its extra parity bit fit before \(N\). All future completions in (3) are on the original fixed split.

For every fixed **convergent positive integer** \(w\), take the phase 2 at a bounded distance before each sufficiently large \(N\). Then \(e_j(w)\le2\), \(Q_j(w)-j/2=O_w(1)\), and \(p_w(N)\ge N^{-C'}\) with an absolute exponent and \(w\)-dependent onset. For Haar-almost every **fixed binary total**, the Borel–Cantelli grade and marker bounds at the end of the reset theorem give the same polynomial lower bound at *every* late date. On a bad ordinary total the PR226 exponential upper bound still applies. A Haar statement does not identify which rate occurs at every positive ordinary integer.
