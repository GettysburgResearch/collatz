# The uniform quarter exponent and a stronger bound at ordinary integers

**Proposed written theorems with research inputs.** We use [Triangles](TRIANGLES.md), with its stated external assumption, and the two length scales of [Shifts](SHIFTS.md). The bound at ordinary integers also uses the dependence on dimension in the [MIT EffectiveSubspace statement][es]. The [statement file][es] at blob \(\mathtt{d8bac596e7258b928c189842cb234cb181e6bb5d}\) supplies the arithmetic hypothesis. We do not verify that external proof here. Our object is the same random binary pair as in [PR 244, Quarter][quarter]. We remove the loss in its lower exponent, and prove a growing additional factor on the integer line.

## 1. Results and notation

Use binary logarithms throughout. Write \(\gamma=\log_2 3,\ s=\gamma/2,\ w=1-s\).
For the shortcut \(T(x)=(3^e x+e)/2,\ e=x\bmod 2\) write \(Q_t(x)\) for the number of odd departures in the first t steps. Take X Haar in \(\mathbb Z_2\). For nonzero \(d\in\mathbb Z_2\) put
\[
             K(d)=\lim_{t\to\infty}
                 \mathbb E|Q_t(X+d)-Q_t(X)|.
\]
This increasing limit is the expected number of departures from a tie of the counts, as recalled below. It is finite exactly when \(d\in\mathbb Z[1/3]\), by [Clearing (1)][clearing] and the argument of [Quarter §4][quarter].

Let d have reduced denominator \(3^p\) and \(L=1+p+\log_2(2+|d|)\), with the real absolute value. Then
\[
                  \boxed{\qquad K(d)\gg L^{1/4}.\qquad}            \tag{1}
\]
For every nonzero **ordinary integer** d with L sufficiently large,
\[
      \boxed{\qquad K(d)\gg L^{1/4}
          \left(\frac{\log\log L}{\log\log\log L}\right)^{3/4}.
                     \qquad}                                      \tag{2}
\]
The upper bound \(K((4/3)^j)\ll j^{1/4}\) of [Quarter §5][quarter] shows (1) is sharp up to a constant on the rational domain. Formula (2) rules out this order uniformly on the integer line. It leaves the best power there open. The [Powers](POWERS.md) note identifies an asymptotic constant for the rational family under the same assumptions.

Use two arms with a common unread fair tape. Write \(q_i(t)\) for the counts, \(g=q_2-q_1\), and expand each word as
\[
 T^t(X_i)=3^{q_i(t)}2^{-t}X_i+R_t^i,\qquad R_0^i=0 .
\]
The intrinsic corrections \(R_t^i\) are nonnegative dyadic rationals. Conditional on the past through t,
\[
          \mathbb E(R_{t+h}^i\mid\mathcal F_t)=R_t^i+h/4.          \tag{3}
\]
Indeed the next parity is a predictable permutation of a fresh fair bit, with mean multiplier one and mean additive term \(1/4\). The event of mismatch is known before this bit. At mismatches the signed count gap moves by a fresh symmetric sign. At positive absolute gap k the time until the next tie has tail \(\ll k/\sqrt{1+t}\), by [Shifts (7)](SHIFTS.md) or [Clearing §2][clearing], independently of the offset. Hence starting from a tie at u, for conditional departure probabilities \(a_r=\Pr(g(r)=0,\ g(r+1)\ne0)\), we have
\[
  \mathbb E|g(t)|=\sum_{u\le r<t}a_r,\qquad
  \Pr(g(t)\ne0)\ll\sum_{u\le r<t}\frac{a_r}{\sqrt{t-r}}.           \tag{4}
\]
The first follows by the conditional drift of the absolute gap and the second by the last departure before t. The expected number of departures in any T successive dates is at most \(\sqrt T\) from any history, by the signed martingale variance bound and the triangle inequality. A step is active when it starts at nonzero gap or departs from a tie. All other steps are called inactive.

## 2. An estimate conditional on a tie

We give the form of the two-scale argument needed here, allowing a very large displacement. Let T tend to infinity. Fix \(2/3<\alpha<1,\ 0<c<C,\ K_0>0\), and a fixed \(A\ge 2\). Take an integer \(u\ge0\), a nonnegative integer J, and a positive integer D. Put \(V=u+\lceil(C+2)T\rceil\) and suppose
\[
             D\ge 2^{V+1},\qquad v_2(D)<u+cT/2 .
\]
Use the pair \(X,X+3^J D\). Any binary displacement congruent to this one modulo \(2^V\) gives the identical count experiment through V.

Use the triangles of [Triangles (1)](TRIANGLES.md) for D and for all distinct records
\[
     \xi=2^a3^{-b}\operatorname{nearest}(D3^b/2^a),\qquad
             1\le a\le V,\quad 0\le b\le J+V ,
\]
with \(\xi\ne0,D\) and positive full side length. The record bounds can be enlarged as desired, including a common upper bound on b for several J. Denote by \(E_y\) the complement of their open horizontal sections. The test from [Shifts (2)](SHIFTS.md) says
\[
   x\in E_{\gamma(b-a/2)+4},\quad 1\le a-x\le3,\quad a>v_2(D)
        \quad\Longrightarrow\quad \|D3^b/2^a\|\ge2^{-12},         \tag{5}
\]
where \(\|\cdot\|\) denotes distance to the nearest integer. Indeed the nearest integer is nonzero, and \(a>v_2(D)\) excludes equality of the record to D.

Suppose there is a probability measure \(\nu\) on
\[
 E_{\gamma J+4}\cap [u+cT,u+CT],\qquad
                \nu(I)\le K_0((1+|I|)/T)^\alpha                  \tag{6}
\]
for all intervals I. From **any** history at a tie at u with
\[
     |q_1(u)-u/2|\le A\sqrt T,\qquad \max_i R_u^i\le T^A ,
\]
the conditional expected number of departures by \(u+\lceil(C+1)T\rceil\) is
\[
                       \gg_{c,C,K_0,\alpha}\sqrt T .             \tag{7}
\]
In particular the constant is independent of A. The threshold on T may depend on A.

Here are details. Put \(H=\lceil\sqrt T\rceil\). First suppose that at a tie v we have \(v>v_2(D)\), \(R_v^i\le T^{A+3}\), and that a probability measure on
\[
                E_{\gamma(J+q_1(v)-v/2)+4}
                     \cap[v+H,v+C_1 H]
\]
has interval bound \(C_2((1+|I|)/H)^\alpha\) for fixed \(C_1,C_2\). Suppose these dates plus five are within the horizon. Round each point x to the first \(t=v+2l\ge x+1\), preserving this interval bound up to an absolute constant. At every tested date (5) gives
\[
               \|D3^{J+q_1(v)+l}/2^t\|\ge2^{-12}.                \tag{8}
\]
Let \(B=\lceil C_3\sqrt H\rceil\) for a sufficiently large constant. With probability bounded below the count increment r on the first arm from v to t satisfies \(0\le l-r\le C_4\sqrt H\), by the binomial law. Except with additional probability \(o(1)\), that arm sees at most \(0.55B\) odd steps in the last B dates, and \(R_{t-B}^i\le T^{A+5}\), by binomial tails and (3). If all B steps were inactive, the counts would agree at t, and the shared steps would give
\[
             |R_t^2-R_t^1|\le 2T^{A+5}(3^{0.55}/2)^B.
\]
At this tie the state difference is an ordinary integer, because the common slopes cancel and the remaining dyadic rational is binary integral. Thus the left side of (8) would be bounded by \(3^{l-r}|R_t^2-R_t^1|\), a contradiction for large \(C_3\). This uses the smallness of the **intrinsic corrections** under shared steps. No size bound on the actual displacement is needed.

There is consequently a fixed positive probability of activity in each test window. By (4) from v this probability is bounded above by
\[
              C_5\sum_{v\le r<t-B}\frac{a_r}{\sqrt{t-B-r}}
                             +\sum_{t-B\le r<t}a_r .
\]
Averaging with the test measure gives coefficients \(O(H^{-1/2})\) in the first sum by dyadic summation using \(\alpha>1/2\), and \(O(H^{-\alpha/2})\) in the second. The conditional expected departures through \(v+\lceil C_1 H\rceil+4\) are therefore \(\gg H^{\alpha/2}\), with constants allowed to depend on all fixed parameters.

To use this estimate, sample \(x\sim\nu\) independently of the future bits at u, and choose v uniformly among integers with
\[
                     L_0 H\le x-v\le (L_0+1)H
\]
for a large fixed \(L_0\). For each such x,v the random height
\[
                 Y_v=\gamma(J+q_1(v)-v/2)+4
\]
has conditional mean \(y'=\gamma(J+q_1(u)-u/2)+4\), atoms \(O_{c,C}(1/H)\) and standard deviation \(O_C(H)\), since \(v-u\asymp_{c,C}T\). Move x horizontally to \(E_{y'}\) by [Triangles §4](TRIANGLES.md), at cost \(O_A(H)\). Apply [Triangles (3)](TRIANGLES.md) there on a y-interval centered at \(y'\) of length a sufficiently large fixed multiple of H, with sufficiently small exceptional proportion. The atom bound, lattice spacing \(\gamma\), and bounded-distance transport give the required inner measure at \(Y_v\) with probability at least \(0.9\). More precisely its support lies within \(O_{A,c,C}(H)\) of x, so choosing \(L_0\) large gives the asserted location relative to v for fixed \(C_1\). These probability estimates apply to the first arm before imposing any tie at v. The corrections satisfy the required bound at v except with probability \(o(1)\), by (3).

Use (4) when the gap is nonzero at v and the inner estimate on favorable histories tied at v. For the conditional departure probabilities from u this yields
\[
   1\le C_6\sum_{u\le r<v}\frac{a_r}{\sqrt{v-r}}
      + C_7 H^{-\alpha/2}
                       \sum_{v\le r\le v+\lceil C_1H\rceil+4}a_r .
\]
Here \(C_6\) is absolute. By (6) the law of v has mass \(O_{K_0}((R/T)^\alpha)\) in intervals of length \(R\ge H\), and atoms \(O_{K_0}((H/T)^\alpha/H)\), independently of \(L_0\). The first coefficient of each \(a_r\) after averaging is \(O_{K_0,\alpha}(T^{-1/2})\) by summing the atom bound up to H and using dyadic shells thereafter. The second is \(O(H^{-\alpha/2}(H/T)^\alpha)=O(T^{-3\alpha/4})=o(T^{-1/2})\), even with constants depending on A. All dates fit below \(u+\lceil(C+1)T\rceil\) for sufficiently large T. This proves (7).

## 3. After a shared run of prescribed length

Suppose the counts are tied and the current displacement has binary valuation h, finite and positive. There are exactly h shared steps from this tie before the next departure. Set \(T=\lceil\sqrt h\rceil\). We claim
\[
        \mathbb E(\text{departures during the next }22T
                           \text{ steps after those h})\gg h^{1/4}. \tag{9}
\]
This is uniform in the odd part of the entering displacement, which can be any odd binary integer.

Indeed write the displacement as \(2^h m\). At the end of the h shared steps it is \(3^J m\) with \(J\sim\operatorname{Bin}(h,1/2)\) and a fresh Haar first state independent of J. Choose a positive odd integer D congruent to m modulo \(2^{22T}\), with \(D>2^{22T+1}\). Use (5) with \(u=0,\ c=1/20,\ C=20,\ V=22T\), keeping every record up to \(b=h+V\) in one fixed family.

Every nonempty section at \(y\ge0\) has left endpoint at least zero. For a record with \(B=-\gamma v_3(\xi)>0\), its denominator and \(D\in\mathbb Z\) give \(B+\log_2(8|D-\xi|)\ge3\), a lower bound on the maximum in [Triangles (1)](TRIANGLES.md) by weighted averaging. For \(B\le0\) use \(|D-\xi|\ge1\).

At one of the two heights \(y_1=\gamma h/2+4,\ y_2=y_1+T\) there is an uncovered point in \([T/10,10T]\). Otherwise a single section covers that interval at each height, by disjointness and connectedness. They would be the same triangle, since one covering the interval at \(y_1\) still contains \(9T\) at \(y_2\) by the Lipschitz bound \(B_0=\max(1/s,1/w)<5\) on its left endpoint and constancy of the right endpoint. But its left endpoint at the two heights cannot both be below \(T/10\). On the interval between the heights this endpoint is nonnegative and is the maximum of two affine functions with slopes \(-1/s,1/w\). At least one end value is at least \(T/2\), by moving from the minimum to the farther end. This proves the assertion.

Apply [Triangles (3)](TRIANGLES.md) at this uncovered point on a y-interval of length \(T/(100P)\) where P is the absolute support constant there. Choose exceptional proportion \(1/10\). At least a constant times T lattice heights \(\gamma J+4\) lie within \(\gamma/2\) of a good height, and the measures transport a bounded distance. Their supports lie in \([T/20,20T]\) for large T, with an absolute interval bound as in (6) for fixed \(\alpha\in(2/3,1)\). Each such J is within \(O(\sqrt h)\) of \(h/2\) and has binomial mass \(\gg1/T\). Thus (6) holds with probability bounded below. Apply (7) at the new date zero with both intrinsic corrections reset to zero. This proves (9) for large h. The certain first departure gives (9) on the remaining finite range after decreasing the constant.

## 4. Charging shorter runs

Call a maximal finite run of inactive steps of positive length a hold. This is a run at tied counts with a nonzero displacement, lasting exactly its entering binary valuation. If a simultaneous merger of values and counts occurs, the infinite inactive tail is excluded. For finite \(K(d)\) we have
\[
 \begin{split}
  \mathbb E\#\{\text{holds of length at least }h\}&\ll K(d)h^{-1/4},\\
  \mathbb E\sum_{\rm holds}\min(\text{length},H)&\ll K(d)H^{3/4},\\
  \mathbb E(\text{active steps through }n)&\ll K(d)\sqrt n .
 \end{split}                                                       \tag{10}
\]
For the first assertion, test the last h steps of each qualifying hold and the following \(22\lceil\sqrt h\rceil\) dates. The start of the last h steps is known on entry to the hold, so the conditional estimate (9) applies. Ends of qualifying holds are at least h dates apart, giving bounded overlap of the post-hold windows. Summing expectations proves the first assertion. Sum this tail over integer \(h\le H\) for the second. The last follows by summing (4) and including the departures. This is the charging argument of [Quarter §4][quarter].

At the first merger with common count q and date t one has \(3^q d\in\mathbb Z\) and \(|d|\le2^t\), by the two affine formulas. Indeed the intrinsic corrections normalized by the common slope are sums of terms \(e_i2^i3^{-q(i+1)}\) for \(0\le i<t\), each between zero and \(2^i\). Thus \(q\ge p\) and the first merger cannot precede a deterministic date \(n\asymp L\) for large L. Every step up to this date is active or in a finite hold. Apply (10) with \(H=n\) to prove (1), also covering bounded L by \(K(d)\ge1\).

## 5. A bound for the longest holds at an ordinary integer

Take nonzero integer d with \(n=\lfloor 2\log_2|d|\rfloor\) large. Write
\[
                 l=\log\log n,\qquad m=\lfloor l/(100\log l)\rfloor.
\]
With probability tending to one, simultaneously at all dates \(0\le t\le n\),
\[
     |q_i(t)-t/2|\le \sqrt n\log n,\qquad R_t^i\le n^5 .            \tag{11}
\]
Use binomial tails and (3). At a tie the displacement
\[
              d_t=3^{q_1(t)}2^{-t}d+R_t^2-R_t^1
\]
is an ordinary integer. On (11) its first term has magnitude at least \(2^{(1/2-w)n-O(\sqrt n\log n)}\), so no merger occurs through n.

Intersect the holds with the first n steps, and list those giving lengths \(H_i\ge n/m\) there, ordered by their starting dates \(t_i\). There are \(r\le m\) such holds. Write \(p_i=q_1(t_i)\) for their common counts, and
\[
                         c_i=2^{t_i}3^{-p_i}d_{t_i}\ne0 .
\]
Then
\[
  v_2(c_i)\ge t_i+H_i,\quad v_3(c_i)\ge-p_i,\qquad
            |c_i-d|\le2 n^5\, 2^{t_i-\gamma p_i}.                \tag{12}
\]
The two-order is exactly \(t_i+H_i\) except possibly for the final listed hold cut short by the horizon. Thus successive two-orders differ by at least \(n/m\). We claim that on (11), for large n,
\[
                              \sum_i H_i\le 3n/4.               \tag{13}
\]

For \(r\ge1\) evaluate the coordinate forms at two and three, and \(c_1,c_i-c_1\ (2\le i\le r)\) at infinity. All are nonzero. The product of their absolute values is at most
\[
                    2^{\log_2 |d|-\sum_i H_i+O(m\sqrt n\log n)}. \tag{14}
\]
In fact \(|c_1|\le2|d|\), and at infinity for \(i\ge2\) we have
\[
         |c_i-c_1|\le 2^{t_i-\gamma p_i+O(\sqrt n\log n)}
\]
by (11)–(12), since \(t-\gamma q_1(t)=wt+O(\sqrt n\log n)\) and w is positive. Combining with the finite bounds gives (14), including \(-t_1+\gamma q_1\le O(\sqrt n\log n)\).

If (13) fails, (14) is at most \(2^{-n/5}\). For \(r=1\) this is impossible by the product formula, since \(c_1\in\mathbb Z[1/3]\). Otherwise clear powers of three and pass to the primitive integer vector. The product cannot increase, and the binary log of its maximum norm lies between \(n/m\) and \(4n\), by the two-order spacing and by clearing denominators with \(3^n\). The rational hypothesis of [Bands §5](BANDS.md) applies with \(u=20\). Its numerical bounds apply unchanged to the difference forms here, as these also have coefficient height zero and the three frames are independent at their own places. For clarity, the threshold there is \(6B(r,20)\), with
\[
 \log B(r,20)=(16(2r+2))^{3r+70}\,2^7\,20^6
                            (\lfloor\log(40)\rfloor+1)^7
                   \le (\log n)^{3/100+o(1)} .
\]
Consequently \(6B(r,20)=o(n/m)\). The resulting nonzero integer relation among the \(c_i\) has coefficient log-size at most \(2\cdot 4^r(r+1)^2=o(n/m)\). The nonzero terms have distinct two-orders, which precludes such a relation. This proves (13).

On (11) at least \(n/4\) steps must now be active or in holds giving shorter intersections. Their expected number is at most
\[
                O\left(K(d)\sqrt n+K(d)(1+n/m)^{3/4}\right)
\]
by (10), with the cap on hold lengths also covering a last shortened intersection. Since (11) has probability tending to one, this proves (2).

The mechanism of the last section uses the ordinary integer hypothesis through both the finite order at three in (12) and the lower bound on the real displacement through n. A rational with a large denominator and much smaller real size need not have either property at this choice of horizon.

[quarter]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/QUARTER.md
[clearing]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/CLEARING.md
[es]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
