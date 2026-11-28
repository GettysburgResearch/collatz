# Ordinary ternary jump cells and the two-base cycle intersection count

Use the shortcut map on all signed integers, \(T(2n)=n\), \(T(2n+1)=3n+2\). The zero fixed point is included as a comparison orbit only. For a finite least cycle \(C\), let \(t_C\) be its shortcut period, \(q_C\) its number of odd departures, and \(\sigma_C=\operatorname{sgn}(2n+1)\) on that orbit. Define \(v(n)=|2n+1|\), an odd positive integer, and \(\beta=\log_3 2\).

The translation by one half gives the exact identity
\[
 2v(Tn)-\sigma_C=3^{n\bmod2}v(n).                                  \tag{1}
\]
Consequently, reading a cycle *backward*, a point \(v(y)\) rotates by \(\beta\) on \(\mathbb R_{>0}/3^{\mathbb Z}\) and then moves from the even rotation endpoint \(a_y=2v(y)\) to the odd endpoint \(b_y=2v(y)-\sigma_C\). The latter represents the preceding cycle point. Let \(J_y\) be the underlying closed interval with these endpoints, viewed projectively. For positive \(y\), the ordinary lift is \([4y+1,4y+2]\). For negative \(y=-k\), it is \([4k-2,4k-1]\). All lifts are integral cells of width one. Their triadic dilates have disjoint interiors or are nested, including across the two signs. Equal endpoints from different cells are possible. An even endpoint cannot equal an odd endpoint after any triadic rescaling.

To avoid a convention at a meeting endpoint, assign weight \(K(J,x)=1\) in an arc interior, \(1/2\) at each endpoint and zero outside. All these arcs have logarithmic length less than one. Two projective cells can have separate relative lifts that touch at opposite ends when the lengths add to one. This occurs for the two cells of the zero and minus-one fixed points, which together cover the ternary circle. The formulas below count those contacts separately.

## Any two ordinary cycles

For disjoint least cycles \(C,D\), write \(\Delta(C,D)=q_Ct_D-q_Dt_C\). The following identity retains all literal endpoint coincidences:
\[
 \boxed{\Delta(C,D)=\sum_{c\in C,d\in D}
       \left[\sigma_D K(J_d,b_c)-\sigma_C K(J_c,a_d)\right].}          \tag{2}
\]
Let \(L(x)=\lfloor x\rfloor-\tfrac12\mathbf1_{x\in\mathbb Z}\), a symmetric floor at its jumps, and put \(P_C(u)=\sum_{c\in C} L(u-\log_3v(c))\). Its increments on an increasing interval count the projected \(v(c)\) with the indicated endpoint weights, using multiplicity. Equation (1) and cyclic permutation give
\[
   P_C(u)-P_C(u-\beta)=q_C+\sigma_C\sum_{c\in C}K(J_c,3^u).          \tag{3}
\]
In fact the sum of the floors with offsets \(\log_3b_c\) is \(P_C(u)-q_C\), and that with offsets \(\log_3a_c\) is \(P_C(u-\beta)\). At a backward \(D\)-step from \(d\) to its predecessor \(e\), use (3) at \(u=\log_3 a_d\). Passing from \(a_d\) to \(b_d\) changes \(P_C\) by \(-\sigma_D\sum_c K(J_d,b_c)\), since the \(b_c\) multiset projectively equals the \(v(c)\) multiset. Subtract \(t_C(e\bmod2)\) to reach \(\log_3v(e)\). Summing the increments around \(D\) proves (2).

For equal signs, symmetrize (2) with its reversed-cycle formula. If \(I_3(C,D)\) counts proper \(C\)-cells contained in \(D\)-cells with weight one for both endpoints interior and one half for one shared endpoint, then
\[
      \Delta(C,D)=\sigma_C\,[I_3(C,D)-I_3(D,C)].                       \tag{4}
\]
Coincident whole cells would cancel in the symmetrization. Cells with just exterior endpoint contact have opposite endpoint types for equal signs, which ordinary parity forbids. For opposite signs, choose \(C\) nonnegative and \(D\) negative. Every strictly intersecting pair of cell interiors contributes one to the right side below. Every contact of two closed cells at an isolated endpoint contributes one half:
\[
 \boxed{q_Dt_C-q_Ct_D=\#\{\text{interior intersections}\}
                  +\tfrac12\#\{\text{isolated endpoint contacts}\}.}    \tag{5}
\]
Count per pair and per relative lift. Indeed proper interior containment with a shared endpoint is impossible for opposite signs, since left endpoints have opposite parity, as do right endpoints. An exterior contact has equal parity on both sides and contributes to exactly one of the two terms of (2). Complete coincidence would require different parities at a common left endpoint. These observations also prove (4) by checking the two possible types of shared endpoint.

The companion forward dyadic result for two positive cycles was proved in concurrent PR221. Map an odd state \(z\) around the dyadic circle by rotating by \(\log_2 3\), then moving from \(3z\) to \(3z+1\). Its signed count of strict cell containments is precisely \(\Delta(C,D)\), with \(t\) equal to the total divisions per odd period. Thus (4) identifies a *ternary* weighted count on **all** shortcut states with the existing *dyadic* signed count on odd states. With \(D=\{1,2\}\), both equal \(2q_C-t_C\). For a nonstandard positive cycle all \(D\)-cells are longer than the large cycle's cells. Its ternary statistic counts cells contained in the projective images of \([5,6]\) and \([9,10]\), with half weight for a shared endpoint. Its dyadic statistic counts the odd cycle states in \(\bigcup_{k\ge0}(2^k,4\cdot2^k/3)\).

[PR221, forward dyadic theorem, pin 41d227c9](https://github.com/GettysburgResearch/collatz/blob/41d227c97dc6614f904d20c3b6529dbed57ecf7a/research/astra-nine-hour-resolution-20261128/wild/CYCLE_JUMP_LAMINATION.md)

## Exact carries at an ordinary ternary cut

For a positive path \(x_0,\ldots,x_t\), put \(v_i=2x_i+1\), \(Q_t=\sum_{i<t}(x_i\bmod2)\). Fix an even positive integer \(b\). Write
\[
 H_b(v)=\lceil\log_3(v/b)\rceil,\qquad c_b(v)=H_b(2v)-H_b(v)\in\{0,1\}.
\]
Whenever \(2v_i-1\ge b\) for \(1\le i\le t\),
\[
        Q_t=H_b(v_t)-H_b(v_0)+\sum_{i=1}^t c_b(v_i).                  \tag{6}
\]
The only thresholds of \(H_b\) in this range are even integers \(b3^k\). The interval \([2v_i-1,2v_i)\) contains only its odd left endpoint, so \(H_b(2v_i-1)=H_b(2v_i)\), including when its right endpoint is itself a threshold. Apply (1) and telescope. For two admissible even cuts \(b,b'\), the two carry sums differ by at most one, since \(H_b-H_{b'}\) takes at most two consecutive integer values. On a complete positive cycle above the cuts they both equal \(q_C\) exactly. This also explains why a shift of the endpoint convention matters.

More locally, if \(2v_{j+1}-1\ge2b\), the same ceiling transport at both cuts gives \(c_b(v_{j+1})=c_{2b}(v_j)\). Hence for \(0\le i\le h\) a high segment with \(2v_{j+s}-1\ge 2^h b\) for \(1\le s\le h\) has
\[
                           c_b(v_{j+i})=c_{2^i b}(v_j).                \tag{7}
\]
The right side is a length-\((h+1)\) mechanical coding of the rigid rotation by \(-\log_3 2\). This is a coding of the centered ternary *carries*. The physical departure bit in (6) also contains the change of \(H_b\).

## One-sided swaps from a fixed mechanical word on an escape

Let \(x_j\) escape and write \(\xi(x_j)\) for its ordinary corrected height, whose native multiplier is \(3^{x_j\bmod2}/2\). Put
\[
 \theta=\log_3(2\xi(x_0)/b),\quad a_j=\theta-j\beta,\qquad
 \delta_j=\log_3\frac{2\xi(x_j)}{2x_j+1}.
\]
The additive correction is greater than one, so \(\delta_j>0\). Simple-orbit reciprocal packing and \(x_j\to\infty\) give \(\xi(x_j)/x_j\to1\). In fact (1) yields the strictly decreasing tail
\[
   \delta_{j-1}-\delta_j=\log_3\frac{2v_j}{2v_j-1}>0,
   \qquad \delta_j\longrightarrow0.                                   \tag{8}
\]
On a sufficiently late tail both (6) and \(\delta_j<\min(\beta,1-\beta)\) hold. On that tail set
\[
 m_j=\lceil a_{j-1}\rceil-\lceil a_j\rceil,\qquad
 d_j=\mathbf1_{\{0<\{a_j\}\le\delta_j\}}.
\]
Since \(H_b(v_j)=Q_j+\lceil a_j-\delta_j\rceil=Q_j+\lceil a_j\rceil-d_j\), the actual carry at each arrival is
\[
                      c_b(v_j)=m_j+d_j-d_{j-1}.                         \tag{9}
\]
No consecutive \(d_j\)'s equal one. A hit at \(j\) changes the mechanical letters \((m_j,m_{j+1})=(0,1)\) into the actual pair \((1,0)\). Thus all edits have a fixed direction, with exact positions in a monotonically shrinking one-sided rotation target. The separation between consecutive hits tends to infinity: for fixed \(L\), use \(\min_{1\le h\le L}\|h\beta\|>0\) and (8). On each interval in this tail the difference of the actual and mechanical sums is the difference of the two endpoint indicators, hence at most one in absolute value. This concerns the carries; the original departure word includes the height change in (6).

For a finite cycle one also obtains an exact conclusion on a best-approximation rung. Suppose \(0<t_C\beta-q_C<\{h\beta\}\) for every \(1\le h<t_C\), and an even cut is admissible throughout the cycle. At a block of length \(h<t_C\), (6) and (1) put its carry count in the open interval
\[
 \big(h\beta-1-(t_C\beta-q_C),\; h\beta+1\big).
\]
Indeed the block's centered correction sum is strictly below its complete-lap sum \(t_C\beta-q_C\), and two ceiling rounding errors differ by less than one. Thus all cyclic blocks of length \(h\) have count \(\lfloor h\beta\rfloor\) or \(\lceil h\beta\rceil\). Their mean is \(hq_C/t_C\), so their counts are also \(\lfloor hq_C/t_C\rfloor\) or \(\lceil hq_C/t_C\rceil\). This makes the periodic carry word mechanical of slope \(q_C/t_C\). Explicitly, its prefix counts minus their linear interpolation have pairwise differences of absolute value less than one, permitting a single ceiling intercept. Again this statement is for each admissible leading-digit observable, with no assumption that the departure bits themselves have mechanical order.

## An opposite-sign bounded discrepancy on actual simple positive segments

Fix a negative cycle \(D\). For a positive segment \(x_0,\ldots,x_t\) and each arrival \(x_i\), \(1\le i\le t\), count its ternary jump cells against the \(D\)-cells using the unsigned weights in (5). The count \(W_D\) obeys the exact finite formula
\[
 W_D=q_D t-t_D Q_t+P_D(\log_3 v_t)-P_D(\log_3 v_0).                 \tag{10}
\]
To see this, use (3) for the negative reference cycle at the rotation endpoint of each positive backward step. The correction from that rotation endpoint to its odd endpoint has negative sign. Together the two intersection terms count the two possible containments or endpoint contacts, each as in (5). Summing from \(x_t\) back to \(x_0\) gives (10), with no requirement that the positive segment closes.

In particular every positive segment has
\[
  W_D=(q_D-t_D\beta)t+t_D\sum_{i=1}^t\log_3\left(\frac{2v_i}{2v_i-1}\right)+O(t_D),           \tag{11}
\]
since \(P_D(s)-t_Ds\) has oscillation at most \(t_D\), and (1) gives the exact centered logarithmic product. For a segment with distinct positive arrivals the sum is bounded by an absolute constant, uniformly in its length and source, using ordinary simple-orbit reciprocal packing. Consequently \(W_D=(q_D-t_D\beta)t+O_D(1)\) on **every** such segment. If all arrivals are high compared with \(D\), this counts physical positive cells contained inside the fixed negative cells, together with their half-weight contacts. No unproved equidistribution on an exceptional orbit enters (11).

[Elementary simple-orbit reciprocal bound in this packet](FINITE_CREST_CLASSES.md)

The accompanying exact replay checks all 20 ordered comparisons among the five signed cycles through 0, 1, −1, −5 and −17, as well as 1,536 finite-segment identities, 3,207 cut sums and 1,528 complete carry words. Another 2,920 finite positive terminal-amplitude controls check the swap law with 3,299 cumulative hits. These controls freely prescribe the terminal amplitude and supply no escaping orbit. The all-length claims use the written proofs. They impose simultaneous arithmetic occupation constraints on a proposed positive cycle, and (11) applies to every nonrepeating segment of a hypothetical escaping orbit. We do not derive any contradiction with the required visit frequencies. Ternary projective coincidence is a real arithmetic issue, as the standard positive cycle already shows against the zero fixed point. In particular a ternary jump crossing, or an intervention that exchanges two compared endpoints, need not be an actual Collatz step.
