# Two independent positive destinations on a synchronized rational split

Fix ordinary integers \(S,n_1,n_2>0\). Set \(\delta=1\) if \(n_1\equiv n_2\not\equiv0\pmod3\), and \(\delta=0\) otherwise. Inside any specified binary class, and any real subinterval of \((0,S)\), there are positive rationals \(u,v\in\mathbb Z[1/3]\) with \(u+v=S\) such that the two paths **first visit \(n_1,n_2\), respectively, at the same raw date \(s\)** and have the same odd count \(K\). Their common reduced denominator is \(3^d\), \(d=K-\delta\), with exactly \(\delta\) ordinary odd departures before each visit. This is the largest possible denominator at that grade.

In fact the following finite prescriptions can all be imposed on the same pair.

* Prescribe \(u\bmod 2^t\), \(u\bmod m\) for any \(m\) coprime to six, and its real location in \((0,S)\).
* Independently prescribe the raw date \(s\) and the grade \(K\) in any fixed residue classes (their moduli may differ), and any lower bound on \(d\).
* Prescribe a unit \(\omega\bmod3^L\), \(L\ge1\), for \(3^d u\). Then \(3^d v\equiv-\omega\bmod3^L\). The only compatibility requirement is that **some** \(s_*\) in the prescribed raw class satisfy
\[
 n_1-3^\delta 2^{-s_*}\omega\ne0\pmod3,\qquad
 n_2+3^\delta 2^{-s_*}\omega\ne0\pmod3 .                         \tag{1}
\]
It is automatic for \(n_1=n_2\). Without an angular prescription there is always a compatible unit for every raw class.

In particular the rational points realize a dense subset of \((0,S)\times\prod_{p\ne3}\mathbb Z_p\) for **each ordered pair of destinations**. Any profinite limit there and any real limit can be attained together on one sequence. At the omitted place the valuation tends to \(-\infty\), while the reduced unit can tend to any prescribed ternary unit under (1). For a pair of different ordinary components if such exist, one can require either assignment of their destinations to the two arms around the very same ordinary midpoint. The count concerns the rational arms, regardless of that midpoint's fate. The [same-target proof](SYNCHRONOUS_POSITIVE_PAIRS_AT_EVERY_REAL_BINARY_POINT.md) gives independent elementary terminal templates in its case.

## Necessary ternary conditions

For a grade-\(K>0\), length-\(s\) word let \(h_1<\cdots<h_K\) be the positive gaps **measured backwards from the terminal clock** to the odd dates. The inverse value at endpoint \(n\) is
\[
 z=2^s3^{-K}E,\qquad E=n-I,\qquad I=\sum_{i=1}^K3^{i-1}2^{-h_i}.
\]
All \(I\) are units modulo three. An integral starting sum forces \(E_1+E_2\equiv0\bmod3^K\), interpreted in the ternary units' localization. If \(n_1,n_2\) have the same nonzero residue, \(E_1,E_2\) cannot both be units: one of their opposite unit residues would equal the corresponding terminal residue and make \(I_i=0\bmod3\). Thus both lose at least a factor of three on reducing their denominator. Otherwise the trivial maximum is \(3^K\). For an initial angular prescription the exact formula gives \(E_1\equiv3^\delta2^{-s}\omega\), \(E_2\equiv-3^\delta2^{-s}\omega\bmod 3^{L+\delta}\) when \(d\ge L\), proving (1). In the \(\delta=0\) cases the excluded possible residues \(n_1,-n_2\) do not cover both units modulo three. This also explains why (1) is always solvable if the angle is free.

## Integral-sum templates with separate destinations and arbitrary real ratio

Let \(0<\rho<1\) be the desired terminal split ratio. For any \(L\) and any unit \(\theta\bmod3^L\) with \(n_1-3^\delta\theta,n_2+3^\delta\theta\) both ternary units, we construct templates of integer sum \(B\), initial states \(V,W>0\) of the same reduced denominator \(3^{d_B}\), and a common clock \(s_B\), satisfying
\[
 V/B\longrightarrow\rho,\quad d_B\ge L,\quad
 2^{-s_B}3^{d_B}V\equiv\theta,\quad
 2^{-s_B}3^{d_B}W\equiv-\theta\pmod {3^L}.                        \tag{2}
\]
The two destinations and exact ordinary odd counts are retained. These templates require only the elementary odd-date formula above.

Write \(R=\rho/(1-\rho)\). Suppose \(R\le n_1/n_2\), and set \(A=n_1-Rn_2\in[0,n_1)\). We will make \(I_1\to A\), \(I_2\to0\). Put \(l=L+\delta\). Choose a starting list of \(l\) spaced gaps on arm one so small in contribution that \(I_{1,l}\to0\), while
\[
              I_{1,l}\equiv n_1-3^\delta\theta\pmod {3^l}.         \tag{3}
\]
For this, take \(h_i\) for \(2\le i\le l\) to be sufficiently separated multiples of \(\varphi(3^l)\). Then choose \(h_1\) in the required class modulo \(\varphi(3^l)\), below them but arbitrarily high: after subtracting their contributions, the needed \(2^{-h_1}\) is a unit. The powers of 2 represent every unit modulo \(3^l\). This elementary fact follows inductively from \(v_3(2^{2\cdot 3^j}-1)=j+1\), by cubing from \(4=1+3\). The gaps can be chosen with \(h_1\to\infty\) and successive differences at least three. For \(l=1\) only the choice of \(h_1\) is needed.

If \(A>0\), start with \(I_{1,l}<A\), then append increasing integer gaps, keeping the accumulating sum at or below \(A\), until it is as close as desired. Given a positive remainder \(D\) after \(i\) gaps, the largest available next term is \(3^i2^{-h_i-1}\). If it is smaller than \(D/2\), take it. As long as that rule continues, the next largest term grows by a factor of \(3/2\) and the remainder decreases. Otherwise take an allowed dyadic halving of that largest term in \([D/2,D]\). The remainder at least halves and the next largest term is \(3/2\) times the just-chosen term. Hence the same halving rule remains available whenever the remainder stays positive. Stop on exact attainment or sufficient accuracy. All appended terms preserve (3). If \(A=0\), use the original small list. Write \(K_B\) for the resulting number of gaps, and \(E_1=n_1-I_1>0\).

On arm two use exactly \(K_B\) gaps. Require
\[
                   I_2\equiv n_2+E_1\pmod{3^{K_B}}.                \tag{4}
\]
The right side is a unit by hypothesis. The same construction with the first gap's discrete logarithm and all other gaps sufficiently separated multiples of \(\varphi(3^{K_B})\) achieves (4). Its first gap can be taken arbitrarily large, with all gaps at least three apart, so \(I_2\) is arbitrarily small even when \(K_B\) is large. Thus \(E_2=n_2-I_2\to n_2\), and \(E_1+E_2=0\bmod3^{K_B}\). Choose a single length \(s_B\) at least the largest gap in either list. The inverted inputs \(V=2^{s_B}3^{-K_B}E_1,\ W=2^{s_B}3^{-K_B}E_2\) have integral sum, since \(2^{s_B}\) clears all dyadic denominators in the \(E_i\). They have the common reduced denominator \(3^{K_B-\delta}\), by (3),(4). Their ratio \(V/W\to R\) and their marks are (2). For \(R>n_1/n_2\), exchange both labels and use the opposite angular mark.

All earlier states before the \(K_B-\delta\) denominator-clearing odd departures are nonintegral. The final odd gap \(h_1\) on both arms is arbitrarily large. For \(\delta=0\) the denominator clears at the last odd, which is followed solely by halvings to its endpoint. For \(\delta=1\), it clears at the penultimate odd. The resulting ordinary tail has just one odd departure, whose input is \((2^{h_1}n_i-1)/3>n_i\). All states before that last odd and after clearance are halving ancestors of its input. Between that last odd and the endpoint all proper states are strictly larger than \(n_i\). Hence the visits are first on both arms. Positivity follows from \(E_i>0\). Common leading even ticks can be prepended at will. They increase \(B\) and preserve the ratio and the marks (2).

## Ordered switches for all moduli coprime to six

Use the finite binary prefix, grade balancing, and high-block calibration in the [positive-pair proof](SYNCHRONOUS_POSITIVE_PAIRS_AT_EVERY_REAL_BINARY_POINT.md). On truncating a long calibration tail the two total grades are equal, the scale \(\sigma\to0\), and the accumulated real corrections converge. The limit determines the template ratio \(\rho\) for a desired real location as before. Choose a template satisfying (2).

At a balanced integral-sum frontier with \(M\equiv3\bmod4\), choose two length-two, grade-one words with ordinary carries 1 and 2. They take the sum to \(3(M+1)/4\) in either orientation. Exchanging the two words changes the initial first coordinate, with the current subsequent endpoint kept the same, by
\[
                         \pm 2^a3^{-b-1},
\]
where \(a,b\) are the global raw time and first arm's grade just before the two steps. This follows by subtracting \((4U'-1)/3\) and \((4U'-2)/3\) in the inverse formula. It is a unit modulo every \(m\) coprime to six. Its sign can be fixed by choosing one reference orientation. None of the subsequent sums, dates, grades or permitted word pairs depends on this orientation.

From any positive \(M\), a chain of high blocks reaches some sum congruent to 3 modulo 4. Indeed the [forward steering proof](TWO_SIDED_ORDINARY_SUM_STEERING.md) obtains at large fixed block depths an entire integer interval of growing length. Insert \(m-1\) of the switches, using high chains between them, and retain both orientations at each. Modulo \(m\) the resulting first-coordinate residues are a translated set of subset sums of \(m-1\) units. Adding \(\{0,c\}\) to any nonempty proper set increases its size by at least one, because the unit \(c\) generates \(\mathbb Z/m\). Therefore any required residue can be selected. For \(m=1\) no switch is needed. All switch orientations together alter the two initial real corrections by \(O_m(\sigma)\): the high chains have a uniform geometric correction bound and decrease their starting scale, while a switch multiplies the scale by \(4/3\) and contributes a bounded multiple of its starting scale. Thus this finite-place freedom is compatible with the real calibration and the prescribed original binary class.

## Independent grade and raw clock calibration

Fix desired \(K\bmod b\) and desired \(s\bmod c\), with \(b,c\ge1\). Choose a compatible \(s_*\) modulo \(c'=\operatorname{lcm}(c,\varphi(3^L))\). Use (2) with \(\theta=2^{-s_*}\omega\bmod3^L\). One can replace \(L\) by any larger precision with any compatible lift of \(\omega\) to ensure a lower bound on \(d\).

After the switches, insert finitely many 11-tick pairs, each of equal grade six or seven and with integral output sum. Both choices are available for every integral sum by the [eleven-tick exact grade table](INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md). Their nonnegative grade contributions can represent every residue modulo \(b\), since six and seven are consecutive (a block of grade seven and \(b-1\) blocks of grade six contribute one modulo \(b\)). Choose their total to give the required final grade, including the known template grade and the next 94 initial high blocks, each of grade 14. The number of these adjustment blocks is bounded in terms of \(b\); their corrections are \(O_{b,m}(\sigma)\).

From the resulting positive sum, the forward proof shows that after 94 initial high blocks and \(i\) more high blocks, all integers in \([\lambda^i A',\lambda^i B']\) are attainable for every sufficiently large \(i\), where \(\lambda=3^{14}/2^{22}\) and \(0<A'<B'\) are fixed for this frontier. Restrict \(i\) to positive multiples of \(b\), which keeps the final grade as selected. To reach the template sum \(B\) we seek \(2^h B\) in that interval, followed by \(h\) common even ticks. Write \(a_0\) for all other raw ticks including the prefix, the 94 blocks and the template itself. Requiring \(s=a_0+22i+h\equiv s_*\bmod c'\) amounts to requiring an integer multiple of \(c'\) in the interval
\[
 i\,14\log_2 3+
 \big[\log_2(A'/B)+a_0-s_*,\ \log_2(B'/B)+a_0-s_*\big].
\]
This occurs infinitely often, even for \(b\mid i\), by irrationality of \(14b\log_2 3/c'\). The corresponding \(h\) is eventually nonnegative. All added high-block corrections remain \(O_{b,m}(\sigma)\), uniformly over this late attachment; all even ticks have zero correction. The individual real coordinates therefore converge to the requested split as the initial calibration tail increases, exactly as in the base proof.

Finally, for a rational whose reduced denominator is \(3^{d'}\), \(d'\ge L\), a preceding inverse even branch changes its normalized numerator \(U\) to \(2U\), and a preceding inverse odd branch changes it to \(2U-3^{d'}\). Thus both multiply \(U\) by two modulo \(3^L\), preserving the marked ratio \(2^{-s}3^d u\bmod3^L\) when an inverse tick is prepended. The template marks (2) and the chosen raw clock give \(3^du\equiv\omega\bmod3^L\), independently of all switch orientations. Every previous state before the start of the template remains nonintegral. This proves all simultaneous assertions and their sharp denominator statement.

The center-1, terminal-3 control in the base note refutes transfer of **exact visits** to the midpoint. Both ordinary integers reach one. With common terminal 1, a universal principle transferring convergence of these rational brackets to their ordinary midpoints would imply the complete Collatz conjecture, since such brackets exist around every positive ordinary midpoint. The converse follows at once if all positive ordinary integers converge. The additional finite places, angular data, and clock and grade classes here do not supply that implication.

The [compressed exact constructor](check_two_target_local_templates.py) tests the separate first-gap congruence, real greedy expansion, complementary carry congruence and ordered modular switches. [Finite replay and scope](../../../reports/astra-unbounded-20261130/explorer_c/TWO_TARGET_TEMPLATE_REPLAY.md).
