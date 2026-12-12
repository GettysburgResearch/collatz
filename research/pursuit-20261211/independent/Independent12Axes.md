# Four rounds of pairing with disjoint active coordinates

**PROPOSED written theorem with a finite kernel certificate.** For a sequence of distinct positive cycles of
\(2^{a_i}x_{i+1}=3x_i+1\), \(x_i\) odd, \(a_i\ge1\), write s for the actual minimum and p for the least odd period. If the proportion of sites above \((4+o(1))s\) tends to zero, then
\[
                       \limsup\frac{\log p}{\log s}<0.393.        \tag{1}
\]
In particular this applies when all sites are below \(4s\).

This sharpens the 0.397 bound of [Directions](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DIRECTIONS.md). We use its arithmetic list estimate, including the p-adic Subspace Theorem input, and its reduction from a cycle to a family on a common calendar. The time windows and the number of equal parts in the Fourier estimate are unchanged. The difference is that we keep **several physical differences together** until after applying the Fourier estimate. At each letter at most one difference can be nonzero, as in the rectangle argument in [Rectangles](Independent12Rectangles.md). We prove the needed disjointness below for all the new pairings, including ones made at different times.

## 1. Families, letters and costs

Use binary logarithms. Write
\[
 \gamma=\log_2 3,\qquad N=\lfloor\log_3 s\rfloor,\qquad
              \beta=2/3,\qquad \tau=4/9.
\]
We work with the families of Directions. On an interval of departures every member X has an integer state \(X_t\in[-8s,8s]\) and a bit \(w_t(X)\), and
\[
  2^{b_t}(X_{t+1}-Y_{t+1})
                   =3(X_t-Y_t)+w_t(X)-w_t(Y).                   \tag{2}
\]
The states are distinct at each date. The calendar \(b_t\) consists of the floor increments of \(u+t\gamma\). Letters are singleton bits or triangles \(00,01,11\) at two consecutive dates with first winding one. We use any partition into these letters, permitting any of them to be frozen, meaning fixed on the whole family. Split letters at interval ends if required, with bounded errors in all log costs.

For an unfrozen letter of alphabet size \(a=2,3\) put
\[
   u_a=\log_2 a,\qquad c_a=\tau\log_2 v_a,\qquad
                         v_2=3.406,\quad v_3=6.285 .
\]
All costs are assigned at a letter's first date. Second dates and frozen letters have zero cost. Write \(\langle h\rangle_I\) for the sum of a cost h over I divided by its number of **dates**.

We will prove that for every \(\epsilon>0\), all sufficiently large fixed L and families of M members on intervals I of \(LN\) dates,
\[
            \limsup_{s\to\infty}
             \left(\frac{\log_2 M}N-\langle c\rangle_I\right)
                                    \le\epsilon.                \tag{3}
\]
The assertion is uniform over families, partitions and masks. All uses of large fixed lengths below precede the limit in s.

## 2. A weighted estimate in up to four coordinates

For \(1\le k\le4\), consider tuples \(\mathbf H=(H_1,\ldots,H_k)\), each component a state difference taken at its own **fixed** date \(t_i\) after I, at distance at most \(CN\) from its right endpoint, with C fixed. The component is from a pair whose two words agree on the first \(\lfloor\beta N\rfloor\) dates starting at \(t_i\). We use families with all required updates available. These hypotheses imply
\[
 H_i=Q_i z_i,\qquad Q_i=2^{\sum_{t_i\le t<t_i+\lfloor\beta N\rfloor} b_t}
                 \asymp3^{2N/3},\quad |z_i|\ll3^{N/3}.           \tag{4}
\]
The entire past sequence of signed bit differences for this component is determined by \(H_i\). In (2) reduction modulo three recovers its newest difference in \(\{-1,0,1\}\), then one step back is exact.

Suppose that at each letter of I at most one coordinate has a nonzero letter difference. Such a coordinate will be called active. At frozen letters all are zero. Use any fixed positive weights \(p_{a,0},p_{a,1},\ldots,p_{a,k}\). At an unfrozen letter give the all-zero symbol weight \(p_{a,0}\), and give a symbol with active coordinate i weight \(p_{a,i}\), independently of the nonzero difference in that coordinate. At frozen letters and second dates use weight one. Denote this date weight by \(p(\mathbf H)\).

For \(v,w_i>0\) define
\[
 \begin{split}
 M_a(v;w_1,\ldots,w_k)
  ={}&v^4+6 e_a v^2\sum_i w_i^2+4f_a v\sum_i w_i^3\\
     &+g_a\sum_i w_i^4+6 e_a^2\sum_{i<j}w_i^2w_j^2,\\
 &(e_2,f_2,g_2)=(2,2,6),\qquad (e_3,f_3,g_3)=(6,20,154).
 \end{split}                                                      \tag{5}
\]
Let \(q_a(p)=\tfrac{\tau}{4}\log_2 M_a(p_{a,0};p_{a,1},\ldots,p_{a,k})\), extended by zero as for other costs. Our estimate is
\[
 \frac1N\log_2\sum_{\mathbf H}
     2^{N\langle\tau\log_2 p(\mathbf H)\rangle_I}
            \le \langle q(p)\rangle_I+O(1/L)+o(1).              \tag{6}
\]
Here the sum counts each tuple once, over any nonempty set of allowed tuples. The little-oh may depend on fixed L and C. The error constant for \(1/L\) only needs the fixed weights.

### Proof of (6)

Take \(J\subset I\) of length \(4l\), \(l=\lfloor N/9\rfloor\), with a gap of at least \(2N\) before every \(t_i\). Split J into four equal parts. Use the weights in J, omitting any letters cut at the five boundaries. We first show
\[
  \log_2\sum_{\mathbf H}\prod_{t\in J}p_t(\mathbf H)
    \le \tfrac14\sum_{t\in J}\log_2 M_{a_t}(p_{a_t,0};p_{a_t,1},\dots,p_{a_t,k})
                                                         +o(N),   \tag{7}
\]
with the usual zero-cost convention in the sum.

Here are the arithmetic details to specify the use of Directions. For each coordinate separately let T be its gap length to \(t_i\), let G be that gap, let \(B_U=\sum_{r\in U} b_r\) on any interval, and let
\[
  C_U=\sum_{r\in U}3^{\#\{j\in U:j>r\}}
                 2^{\sum_{j\in U, j<r} b_j} d_r
\]
use that coordinate's signed differences. Its congruence in the group modulo \(3^{T+4l}\) is
\[
   2^{B_G} Q_i z_i \equiv C_G+3^T2^{-B_J}C_J.                    \tag{8}
\]
Indeed this is (2) iterated. The auxiliary variables have \(|z_i|\ll3^{N/3}\), \(|C_G|\ll T3^T\). With any fixed enlarged constants on these two ranges, the list estimate of Directions, §“Arithmetic separation in three coordinates”, gives the following for one part of J. If there are \(j\in\{0,l,2l,3l\}\) newer dates in J and B is the winding sum on this part and those newer dates, replace the last summand of (8) by \(3^{T+j}2^{-B}D\), \(|D|\ll l3^l\). There are at most \(2^{o(N)}\) choices of D, each with at most one auxiliary pair. This applies since \(2N\le T\le(L+C+1)N\) with fixed L and C. All k coordinate estimates together give at most \(2^{o(N)}\) vectors of such carries and uniqueness of the auxiliary vector for each.

For completeness take the product of the k cyclic groups in (8). Use the triangular weights \((1-|n|/(2R+1))_+\) on each of the auxiliary integers, where each R is an integer radius covering its required range. These weights lie in \([0,1]\), are at least one half on the range, and have nonnegative Fourier transform even after mapping n to a fixed multiple in the cyclic group, since they are normalized interval autocorrelations. In each of the four parts of J take the product letter weights on all allowed vector symbols, recording their contributions to the k congruences. Cut digits may range freely in each coordinate with weight one, at a bounded cost. The resulting count of solutions to the congruences majorizes the sum on the left in (7), up to the fixed factor \(4^k\).

By Fourier inversion, with unnormalized transforms and normalized counting on the dual group, use the product of the nonnegative auxiliary transforms as common measure. Take absolute values and apply Hölder to the four part transforms. Each fourth moment uses four copies of one part, with signs \((+,+,-,-)\). The preceding list estimate reduces the contribution to at most \(2^{o(N)}\) possible integer vectors of signed carries, each with auxiliary weight at most one. The count at any vector is at most the count at zero by Cauchy on the weighted two-copy sums.

To count a prescribed signed carry, read letters from newest to oldest. At each letter the required residue in each coordinate modulo three or nine is prescribed by the later history. The single-copy nonzero differences of one coordinate give residues \(1,2\) modulo three, or \(\pm2,\pm3,\pm5\) modulo nine using carry \(3d_0+2d_1\). They are distinct within the letter. The maximum weighted count of four symbols at a prescribed residue vector occurs at zero, again by Cauchy in the residue group. At zero no coordinate can be active just once. In one coordinate the numbers of ordered choices of two, three or four nonzero residues summing to zero are \(e_a,f_a,g_a\), unchanged by signs because the supports are symmetric. The only further possibility for nonzero symbols has two coordinates active twice each. This gives exactly (5). Multiplying these bounds through the part and taking the fourth roots proves (7).

Finally take the geometric mean of the weights over such windows J and apply Hölder in the tuples. In the averages a date away from the end margins receives weight proportional to \(4l/N=\tau+O(1/N)\). The margins consist of \(O(N)\) dates out of \(LN\). This gives (6).

## 3. Successive pairings

Use the following rational weights. A row lists the active weights in coordinate order. The all-zero weight is one unless specified otherwise.

| a | k | \(w_k\) | \(r_k\) |
|---|---|---|---|
| 2 | 1 | 1 | 0.276 |
| 2 | 2 | 1.2811, 1 | 0.366, 0.286 |
| 2 | 3 | 1.5855, 1.2363, 1 | 0.465, 0.363, 0.294 |
| 2 | 4 | 1.9114, 1.4887, 1.2026, 1 | |
| 3 | 1 | 1 | 0.151 |
| 3 | 2 | 1.2746, 1 | 0.198, 0.155 |
| 3 | 3 | 1.5791, 1.2417, 1 | 0.251, 0.197, 0.159 |
| 3 | 4 | 1.912, 1.5063, 1.2104, 1 | |

Subscripts a on these vectors will be suppressed. For \(k=1,2,3\) the table satisfies
\[
          w_{k,i}^2\le a^{3/2}\, r_{k,i}\, w_{k+1,i}
                               \quad(1\le i\le k).               \tag{9}
\]
The new coordinate always has weight one.

Suppose first that (3) is available with some fixed error \(\eta>0\) for every sufficiently large fixed L. Initially \(\eta=2\) works just by counting states. We construct estimates from level four down to zero to improve the error.

At level k from 1 to 4 use any set of tuples as in §2. Associated with each tuple is a nonempty family of \(m_{\mathbf H}\) members, called anchors. Require the anchor bits to be frozen on every letter with an active coordinate. The values of these bits can depend on the tuple. They are also subject to the original frozen letters. Define
\[
 S_k(I)=\sum_{\mathbf H} m_{\mathbf H}\,
              2^{N\langle\tau\log_2 w_k(\mathbf H)\rangle_I}.
\]
We claim that for each fixed \(\epsilon>0\), sufficiently large fixed L and every fixed C as in §2,
\[
 \limsup\left(\frac{\log_2 S_k(I)}N-\langle C_k\rangle_I\right)
                   \le 2^{k-4}\eta+\epsilon,                    \tag{10}
\]
where the costs are
\[
 C_{4,a}=\tfrac\tau4\log_2 M_a(v_a;w_4),\qquad
 C_{k,a}=\tfrac12\big( q_a(r_k)+\beta u_a+C_{k+1,a}\big)
                                                  \quad(k<4).    \tag{11}
\]
The threshold on L need not depend on C. In \(q_a(r_k)\) the all-zero weight is one.

For level four, apply the starting hypothesis to the anchor families on I with their extra frozen letters. Uniformity gives
\[
 \frac{\log_2 m_{\mathbf H}}N
      \le \left\langle c\,\mathbf1_{\text{all zero}}\right\rangle_I
                                                     +\eta+o(1).
\]
This replaces the zero weight of \(w_4\) by \(v_a\). Apply (6), proving (10) at level four.

For a step from \(k+1\) down to k, denote the exponential weights of \(w_k,r_k\) on I by \(W(\mathbf H),R(\mathbf H)\), respectively. Cauchy gives
\[
 S_k(I)^2\le \Big(\sum_{\mathbf H} R(\mathbf H)\Big)
      \Big(\sum_{\mathbf H}\frac{W(\mathbf H)^2}{R(\mathbf H)}
                                      m_{\mathbf H}^2\Big).       \tag{12}
\]
The first factor is bounded by (6). To estimate the second choose a large fixed \(L'\) much smaller than L, and average over times t for which the immediately preceding interval \(I_t\) of \(L'N\) dates and the next \(\lfloor\beta N\rfloor\) departures from t are inside I.

Within the anchors of each tuple, count ordered pairs with equal bit prefixes on those next departures, allowing coincident members. Group them by their physical difference H at time t. For fixed H the first members are distinct since the second is then determined. They give an anchor family of size \(m_{\mathbf H,H}(t)\). On \(I_t\) the past digit differences of H are fixed. Every nonzero letter difference determines both letter symbols, freezing the first members there. It can occur only where all old coordinates are zero since the old anchors already agree at every active letter. Thus these new tuples and anchors satisfy the level \(k+1\) hypotheses. Their old times are at distance at most \((C+L)N\) from \(I_t\), still with a fixed constant.

Let \(P_t(\mathbf H)\) be the product of alphabet sizes over the unfrozen letters meeting the selected prefix where the old coordinates are all zero. Allow a bounded factor for split letters. Cauchy on prefix classes gives
\[
                    m_{\mathbf H}^2
                      \le P_t(\mathbf H)\sum_H m_{\mathbf H,H}(t).
                                                                    \tag{13}
\]
The exponential weight \(W'_t(\mathbf H)\) of \(w_{k+1}\) on \(I_t\) is independent of the new H since the new active weight is one.

With \(\mathbb E_t\) the uniform average, we have
\[
 \frac1N\left(\log_2\frac{W(\mathbf H)^2}{R(\mathbf H)}
       +\mathbb E_t\log_2 P_t(\mathbf H)
       -\mathbb E_t\log_2 W'_t(\mathbf H)\right)
                \le \beta\langle u\rangle_I+O(L'/L)+o(1).       \tag{14}
\]
Indeed averaging the prefix costs gives
\(\beta\langle u\mathbf1_{\text{all zero}}\rangle_I\), within the displayed errors. The averaged preceding-interval costs give the corresponding costs on I with the same kind of error. At an active letter inequality (9) gives the required bound since \((3/2)\tau=\beta\). At an all-zero letter only the prefix cost is present.

Take the geometric mean of (13) in t, insert (14), and use Hölder to sum in the old tuples. The second factor of (12) is at most
\[
  2^{N(\beta\langle u\rangle_I+O(L'/L)+o(1))}
                \operatorname{GM}_t S_{k+1}(I_t).
\]
Use the already established (10) for \(k+1\), averaging its costs back to I. This proves (10) at k by first taking \(L'\) sufficiently large, then L sufficiently large compared to \(L'\). All margin constants are independent of C. Only the vanishing error in s needs the fixed distance bound.

At level zero take the full family. The very same prefix pairing with no old axes gives
\[
       M^2\le 2^{N(\beta\langle u\rangle_I+O(L'/L)+o(1))}
                          \operatorname{GM}_t S_1(I_t)
\]
since the first active weight is one. Thus (3) holds with cost
\(C_{0,a}=(\beta u_a+C_{1,a})/2\) and any error above \(\eta/16\).

## 4. Certificate and conclusion

The comparison \(C_{0,a}\le c_a\) is equivalent by (11) to
\[
  a^{90} M_a(1;r_1)^4 M_a(1;r_2)^2 M_a(1;r_3)M_a(v_a;w_4)
                                                 \le v_a^{64}.   \tag{15}
\]
For both alphabets [Independent12Axes.lean](Independent12Axes.lean) checks the nonzero residue counts for (5), (9) using lower bounds \(2.8284,5.1961\) for \(a^{3/2}\), and (15) after clearing denominators. It also checks the integer powers giving
\[
 c_2<0.7859,\qquad c_3<1.1787,\qquad 1.5849<\gamma<1.5850.
\]
The printed axioms are empty for the counts, (15) and the rate check, and just propositional extensionality for the table transition check.

Finite iteration of the error improvement proves (3). Now apply exactly the reduction in Directions, §“Actual cycle application”. The packet has \(M\ge p\,2^{-o(N)}\) members for every fixed large L. The triangle and singleton densities are \(2-\gamma\) and \(2\gamma-3\), up to vanishing errors, with the exceptional grades frozen. Hence
\[
 \limsup\frac{\log p}{\log s}
         \le \frac{(2-\gamma)c_3+(2\gamma-3)c_2}{\gamma}<0.393.
\]
The final strict bound follows from the two endpoints for \(\gamma\) since after clearing it the inequality is linear.

The gap to \(1/3\) remains. In particular this does not exclude a primitive cycle at fourfold spread or any larger spread, and the result concerns periods of cycles only.
