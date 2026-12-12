# A strict exponent gain for binary changes on powers of three

**Proposed written proof.** Let \(\gamma=\log_2 3\). Let \(R(z)\) count the changes between consecutive bits in the binary expansion of a positive integer z with a zero added at each end. There are absolute constants \(\epsilon,c>0\) such that, for every real \(1\le X<2\) and integer \(m\ge1\),
\[
       F_X(m):=\sum_{t=0}^{m-1} R(\lfloor X3^t\rfloor)
                  \ \ge\ c m^{\gamma+\epsilon}.                    \tag{1}
\]
In particular (1) applies to \(X=1\). The proof is elementary. All constants in (1) can in principle be made explicit.

The argument extends the [basic packing proof](TRIANGLES.md) motivated by [Jessica Liu, aiXiv 2612.03224](https://aixiv.online/pdf/2612.03224). The critical exponent in the basic proof is \(\gamma\). We show that near equality at all scales would force a particular arrangement of large triangles. In binary digits this arrangement means that two large adjacent runs disappear together and a third large run covers their interface. Eliminating the common center produces an approximation between a multiple of \(3^q\) and one of \(2^k\). We exclude two such approximations at comparable scales by an elementary congruence.

The [Lean file](ChangeBoard.lean) treats the critical exponent only. The strict improvement and its applications below are written mathematics. They do not control the halving rate in the Collatz problem.

## 1. Geometry and arithmetic data

We use the construction from [TRIANGLES, Sections 1–2](TRIANGLES.md), recalled here. Every tile p has an integer birth \(b\), a bottom \(l\), a top \(h\), a side \(r=h-l>0\), and a wait \(w\ge0\). Write
\[
       0\le l<h\le b<m,\qquad b'=b+w,\qquad d=b'+r .
\]
The interval of the tile at time t is
\[
        l+(t-b')_+<z<h,\qquad b<t<d.                              \tag{2}
\]
Thus its width in the triangular part is \(d-t\). Positive waits are allowed only with \(l=0\) and \(b'\le m\). The tiles have disjoint interiors even when completed past time m. Boundaries can be ignored in area calculations. Let E be the uncovered area of the board \(0<t<m,\ 0<z<t\). Let \(S=\sum r\). Then
\[
    E+S\le 6F_X(m),\qquad
    \sum w\le m,\qquad
    m^2/2\le E+\tfrac12\sum r^2+\sum wr .                          \tag{3}
\]

Here is the arithmetic data attached to each tile. Set \(Y_t=X3^t\) and \(c_*=1\) for \(X=1\), \(c_*=2\) otherwise. For each p there is an integer
\[
                 v_p=\gamma h_p+c_*.
\]
At every integer \(b_p\le t<\min(d_p,m)\) there is a positive integer center \(C_p(t)\) with
\[
 \nu_2(C_p(t))=v_p,\qquad
 |Y_t-C_p(t)|\le 2^{\,\gamma(l_p+(t-b'_p)_+)} .                  \tag{4}
\]
Indeed a run ending just below bit v is associated to a nearby odd multiple C of \(2^v\). Its tile rises from \(\max(0,\log_2(2|Y_t-C|))/\gamma\) to \((v-c_*)/\gamma\) whenever that interval is nonempty, using bottom zero if the error vanishes. One triples the center until this interval expires. If it survives to the next row the error is still small enough to give the same change between bits \(v-1\) and v. The error triples at each step, giving (2)–(4). Start a tile for each new interval. These are precisely the tiles of the basic proof, whose estimates (6) give (3). We only use (4) on genuine rows at or after birth.

## 2. What a loss in the packing measures

For \(V>0\) define
\[
  g(r,V)=\tfrac12(r^2-(r-V)_+^2),\quad
  G(V)=\sum g(r,V),\quad C(V)=\sum r\min(w,(V-r)_+).
\]
At delay \(a=b-t\) before the birth of a tile use its strip
\[
          l<z<h-a,\qquad 0<a<V,\qquad r+a>V .                    \tag{5}
\]
The strips lie in the board and are disjoint. In fact if a common point exists at delays \(a\le a'\), the first tile still exists at the later birth because \(a'-a<V-a<r\). Its interval then has upper endpoint above z and lower endpoint below \(z+a'\), contradicting disjointness from the new base which contains \([z,z+a']\).

A strip point inside any actual tile must be in the last a units of its life. Otherwise that tile still exists at the new birth, its lower end has risen by at most a, and once more there is overlap. Thus the strips at V are contained in the union of the uncovered board and the last V time units of every completed tile. Write \(\sigma(V)\) for the area of this union left unused by the strips. Direct integration as in [TRIANGLES, Section 1](TRIANGLES.md) gives
\[
 \sigma(V)=4G(V/2)-3G(V)+E+C(V)\ \ge0.                           \tag{6}
\]
In particular unused points inside the last V units of different tiles contribute separately.

Fix \(\tau=10^{-5}\). Say that p has a **successor** if some other tile B satisfies
\[
 \begin{split}
  d_p\le b_B\le d_p+\tau r_p,\qquad
  l_B&\le h_p-(1-4\tau)r_p,\\
  h_B&\ge h_p+(1-4\tau)r_p .                                     \tag{7}
 \end{split}
\]
Choose any one if there are several. Its side is at least \(2(1-4\tau)r_p\). Call p good if it has a successor and \(w_p\le\tau r_p\).

Let \(\gamma\le s\le5/3,\ H\ge4\), and define
\[
       I_s(H)=\int_1^H \sigma(V)V^{s-3}\,dV,\qquad
       W_s(H)=\sum_{r<H} w r^{s-1}.
\]
There is a constant independent of H, X, m and s such that
\[
        \sum_{\substack{2\le r\le H/2\\p\ \mathrm{not\ good}}} r^s
                 \ll I_s(H)+W_s(H).                              \tag{8}
\]
Large waits are directly charged to \(W_s(H)\). For a tile p of size \(2\le r\le H/2\), consider two boxes of triples \((t,z,V)\), each with
\[
       b'<t<b'+\tau r,\qquad d-t<V<d-t+\tau r .
\]
Use respectively
\[
 h-r+2\tau r<z<h-r+3\tau r,\qquad
 h-3\tau r<z<h-2\tau r.
\]
These points lie in the final V units of p. A strip covering any such point belongs to a tile born in \([d,d+\tau r]\), since its delay a satisfies \(d-t\le a<V\). Its base contains \([z,z+a]\). If both boxes have a covered point, the two resulting bases must belong to the same tile. Indeed they each contain h with more than \(\tau r\) of room below it and positive room above it. The earlier tile rises by at most \(\tau r\) before the later birth, so distinct tiles would overlap. The common base satisfies (7). Thus in the absence of a successor one entire box contributes to the loss. Each box has volume \(\tau^3 r^3\) and \(1<V<H\), with \(V\asymp r\). This proves (8).

## 3. Following the lower edge of a good tile

Let p be good with side r and successor B. Thus \(d_p\le b_B<m\). On the triangular part of p its lower edge is the line
\[
                         f(t)=h_p-d_p+t .
\]
Consider the zone just outside this edge given by
\[
       b'_p+r/4<t<b'_p+r/3,\qquad f(t)-\tau r<z<f(t).             \tag{9}
\]
It lies in the board and has area \(\tau r^2/12\). Suppose \((t,z)\) inside (9) lies in a tile \(Q_0\). We show that, as long as the tiles met are good, we can follow successors up this lower edge to a meeting near time \(d_p\).

Since \(Q_0\) is below p at time t, its top obeys
\[
        h_p-r+(1/4-\tau)r < h_{Q_0}\le f(t).
\]
The tile cannot already be alive at \(b'_p\) with an earlier birth, since its interval would then overlap p. At its own birth it must be below p. Therefore, writing \(b_0=b_{Q_0}\), we have
\[
           t-\tau r<b_0\le t,\qquad 0\le f(b_0)-h_{Q_0}\le\tau r.
\]
Its top lies strictly inside the base of B, so it dies by \(b_B\).

For each \(Q_i\) reached, stop if it is not good. Otherwise take its successor. If the successor's birth is at or after \(d_p\), stop with \(Q_i\) as the last tile. If the birth is earlier, take this successor as \(Q_{i+1}\). It must be below p at its birth since its bottom is below \(h_p\) by (7). Its top is higher than the previous top, so it too dies by \(b_B\). Consequently every reached \(Q_i\) has side \(r_i\le b_B-b_0\le(3/4+2\tau)r<r\). The sides grow by at least a factor \(2(1-4\tau)\), so the procedure stops. At each link
\[
 \begin{split}
    b_{i+1}-b_i &\le (1+2\tau)r_i,\\
    f(b_{i+1})-h_{Q_{i+1}} &\le f(b_i)-h_{Q_i}+6\tau r_i.        \tag{10}
 \end{split}
\]

Suppose the last tile Q is good. Its successor is born at or after \(d_p\). Write \(t_*=b_Q,\ L=d_p-t_*,\ \delta=f(t_*)-h_Q\). The sum of the sides reached is at most \(3r_Q\). Hence
\[
 \begin{gathered}
   2r/3\le d_p-b_0\le3(1+2\tau)r_Q,\qquad
   r_Q-\tau r\le L\le(1+2\tau)r_Q,\\
   r/5<L\le(3/4+\tau)r,\qquad 0\le\delta\le19\tau r .            \tag{11}
 \end{gathered}
\]
The lower bound on L uses \(d_Q\le b_B\), its upper bound uses the birth of Q's successor, and the bound on \(\delta\) follows from (10). Call this outcome a **contact** from p to Q. Call p active if some point of its zone produces a contact, and inactive otherwise.

## 4. The arithmetic obstruction

Put
\[
       q=b_B-t_*,\qquad v=v_Q,\qquad k=v_p-v=\gamma(L+\delta).
\]
Here q and k are integers, \(L\le q\le L+\tau r\), and \(k>3q/2\) by (11). At the genuine row \(t_*\) the centers for p and Q are different because their 2-adic valuations are different. Form the integers
\[
 K=\frac{C_Q(t_*)-C_p(t_*)}{2^v},\qquad
 M=\frac{C_B(b_B)-3^q C_p(t_*)}{2^{v_p}} .
\]
The first is odd, and the second is integral because \(v_B>v_p\) by (7). By (4),
\[
        |K|\le 2^{\gamma\delta}\le 2^{q/100}.
\]
Indeed the two errors before division by \(2^v\) are at most \(2^{\gamma(h_Q-r_Q)}\) and \(2^{\gamma(h_Q+\delta)}\), with \(v=\gamma h_Q+c_*\), \(c_*\ge1\).

The key cancellation is
\[
 \begin{split}
  3^q K-2^k M
      &=\frac{3^q C_Q(t_*)-C_B(b_B)}{2^v},\\
  |3^q K-2^k M|
      &\le \frac{3^q\,2^{\gamma(h_Q-r_Q)}+2^{\gamma l_B}}{2^v}
       \le 2^{q/100}.                                           \tag{12}
 \end{split}
\]
We used \(Y_{b_B}=3^qY_{t_*}\). Also \(l_B\le h_Q\) by (7) and (11), and \(q-r_Q\le3\tau r\). The difference in (12) is odd and nonzero.

Here is the elementary gap argument. Every contact from p to Q gives data
\[
 q\in(r/5,0.751r),\quad q\in[r_Q,1.001r_Q],\quad k>3q/2,\quad
 U=3^q K,\quad D=U-2^k M,\quad |K|,|D|\le2^{q/100} ,             \tag{13}
\]
with K and D odd. The second interval follows from \(d_Q\le b_B\), \(q-r_Q\le3\tau r\) and \(r_Q>r/5\) by (11).

For \(r\ge10^4\), Q cannot itself be active. Otherwise let \(q',k',U',K',D'\) be its data from another contact, so
\[
                  q'\ge100,\qquad 5q'/4<q<6q'.
\]
Choose the nearest integer b to \(q/q'\). Thus \(1\le b\le6\). Put
\(a=(bq'-q)_+\) and \(a'=(q-bq')_+\), both at most \(q'/2\).
With odd weights \(A=3^a(K')^b\) and \(B=3^{a'}K\) we have the identity
\[
                              AU=B(U')^b .
\]
Reducing modulo \(2^{\min(k,k')}\) gives \(AD\equiv B(D')^b\). But
\[
 |AD-B(D')^b|\le 2\cdot3^{q'/2}\,2^{(bq'+q)/100}
                    < 2^{3q'/2} ,
\]
so equality already holds in the integers. Subtracting shows that \(2^k\) divides \((U')^b-(D')^b\) since B is odd.

Expand \((U')^b=(D'+(U'-D'))^b\) modulo \(2^{2k'}\). The quadratic and higher terms vanish, so
\[
          2^{\min(k,2k')}\mid b(D')^{b-1}(U'-D').
\]
As \(D'\) is odd this gives divisibility of \(b(U'-D')\) itself. Yet
\[
        0<|b(U'-D')|\le 6(3^{q'}+1)2^{q'/100}
             <2^{15q'/8}<2^{\min(k,2k')}.
\]
Here \(|U'|\ge3^{q'}\), and \(3^3<2^5\) suffices for the upper estimate. This is impossible.

We can thus charge each active p of side \(10^4\le r\le H/2\) to an inactive good Q of side \(r/5<r_Q<r\). There is bounded multiplicity. Indeed these p are disjoint, each of area at least \(r_Q^2/2\), and by (9)–(11) all are contained in a square of side \(30r_Q\) centered at \((b_Q,h_Q)\). Thus for an absolute constant \(D_0\) we have
\[
 P_s(H/2)\le D_0\Big(S+
    \sum_{\substack{2\le r\le H/2\\p\ \mathrm{not\ good}}}r^s+
    \sum_{\substack{r\le H/2\\p\ \mathrm{good,\ inactive}}}r^s\Big),
 \qquad P_s(H):=\sum_{r\le H}r^s .                              \tag{14}
\]
The S term covers the bounded sides. This argument works for every starting X because the unknown \(Y_{t_*}\) disappeared in (12).

## 5. Charging the contact zones

Write
\[
 T_s(H)=P_s(H)+H^{s-1}\sum_{r>H} r .
\]
We claim, uniformly over the indicated range of s, that
\[
            P_s(H/2)\ll S+E+I_s(H)+W_s(H).                       \tag{15}
\]
Choose a constant \(0<\xi<1/8\) to be fixed below. Sum over inactive good p with
\[
         2/\xi\le r\le H/2
\]
and give zone (9) density \(r^{s-2}\). The total weighted area is \(\tau/12\) times the corresponding sum of \(r^s\). By (8) and (14), the total weighted area is therefore at least \((\tau/(12D_0))P_s(H/2)-O_\xi(S+I_s(H)+W_s(H))\).

At every point there is at most one such zone for p in any one dyadic size class \(A\le r<2A\). Indeed at that time the lower edges of any two candidates would lie within \(2\tau A\) of each other, and each tile rises at least \(2A/3\) above its edge. Therefore summing the densities at a point over candidates with \(r\ge D\) costs \(O(D^{s-2})\) with an absolute constant, since \(s-2\le -1/3\).

The contribution from points uncovered by any tile is consequently \(O(E)\). For a covered point in a zone, start the procedure of Section 3. First consider contributions where the initial tile \(Q_0\) has side \(u<\xi r\). It must have wait zero. A positive wait would imply bottom zero, so that \(u=h_{Q_0}>(1/4-\tau)r\). The density bound with \(D=u/\xi\) and the area \(u^2/2\) of the initial tile now bound this part in total by
\[
             O\big(\xi^{2-s}P_s(H/2)\big)
\]
with constant independent of \(\xi\).

In every other contribution the procedure ends at a tile U that is not good, with side u in \([\xi r,r]\). In particular \(2\le u\le H/2\). Charge the point to this U. The birth of U lies between \(t-\tau r\) and \(d_p\), and its top lies between z and \(h_p\). Hence for each U the charged points lie in a square of side \(4u/\xi\) centered at \((b_U,h_U)\). Sum the densities at any one point using \(D=u\). Their integral over this square costs \(O_\xi(u^s)\), which can be summed by (8).

Taking \(\xi\) small enough absorbs the term containing \(\xi^{2-s}\) into \((\tau/(12D_0))P_s(H/2)\) since \(2-s\ge1/3\). This proves (15).

## 6. Passing the critical exponent

Integrating (6) gives the exact identity
\[
\begin{aligned}
 I_s(H)+2^s\int_{H/2}^H G(V)V^{s-3}\,dV
  ={}&(2^s-3)\int_1^H G(V)V^{s-3}\,dV\\
     &+2^s\int_{1/2}^1G(V)V^{s-3}\,dV
      +\int_1^H(E+C(V))V^{s-3}\,dV .
\end{aligned}
\]
Its right side is at most a constant times
\[
              (2^s-3)T_s(H)+S+E+W_s(H).
\]
This follows by integrating \(g(r,V)\le\min(rV,r^2)\) on either side of \(V=r\) and using \(C(V)\le\sum_{r<V}rw\). The bounds are uniform since \(s-1\) and \(2-s\) stay bounded away from zero. Its left side is at least a positive constant times
\[
              I_s(H)+T_s(H)-P_s(H/2),
\]
as \(g(r,V)\ge rH/4\) when \(r>H/2\) and \(H/2\le V\le H\). Combining with (15) yields an absolute A with
\[
              T_s(H)\le A\big((2^s-3)T_s(H)+S+E+W_s(H)\big).
\]
Choose s strictly larger than \(\gamma\) and sufficiently close that \(A(2^s-3)<1/2\). Then by (3),
\[
                      T_s(H)\ll F_X(m)+W_s(H).                    \tag{16}
\]

If \(E\ge m^2/4\), (1) already follows from (3). In the other case \(\sum r^2\ge m^2/64\) by (3) and \(\sum wr\le m\sqrt{\sum r^2}\). For \(4\le H\le m\), using \(r\le m\) gives
\[
       T_s(H)\ge\frac{H^{s-1}}m\sum r^2\ge mH^{s-1}/64 .
\]
Set \(H_i=m2^{-i}\) for \(i=0,1,\ldots\). We have
\[
       \sum_{i:H_i\ge4}\frac{W_s(H_i)}{H_i^{s-1}}
              \le\frac{\sum w}{1-2^{1-s}}\ll m ,
\]
by summing the geometric progression for each tile while \(r<H_i\). Thus among a sufficiently large **fixed** number of initial scales, at one scale the wait term on the right of (16), including its implied constant, is at most \(mH_i^{s-1}/128\). All those scales have \(H_i\asymp m\) and exceed 4 for sufficiently large m. This proves (1) with \(\epsilon=s-\gamma\). Decreasing c covers the remaining bounded m since each positive integer has at least two padded changes.

The argument of [TRIANGLES, Sections 4–5](TRIANGLES.md) uses only a uniform power lower bound with exponent larger than 1. Consequently the same strict exponent \(s>\gamma\) holds for the total occurrences of any one fixed binary word among the leading \(\lceil\gamma m\rceil+O_W(1)\) bits of m consecutive odd Collatz states that all exceed \(2^{4m}\), for sufficiently large m depending on the word. A threshold on m is needed for this last statement. The guaranteed occurrences may all lie far above the low bits controlling the next halving.


[ContactGap.lean](ContactGap.lean) checks the arithmetic impossibility of two contacts at the specified scales in Section 4, allowing rounded bounds on K and D. The production of these integers from the geometry and the estimates on areas are written arguments.
