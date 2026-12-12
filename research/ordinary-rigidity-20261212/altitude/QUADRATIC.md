# Nearly quadratic binary changes on powers of three

**Proposed written theorem.** Let \(R(n)\) count changes between adjacent binary digits of a positive integer n with a zero at both ends. For every \(\epsilon>0\) there is \(c_\epsilon>0\) such that
\[
 \boxed{\qquad
  \sum_{t=0}^{m-1}R(\lfloor X3^t\rfloor)
             \ \ge\ c_\epsilon m^{2-\epsilon}
       \quad (1\le X<2,\quad m=1,2,\ldots). \qquad}               \tag{1}
\]
The proof here does not give an effective constant. In particular this applies to the first m powers of three. The sum has exponent two in the sense of logarithms. We do not show that the sum divided by \(m^2\) has positive lower limit, or that any particular power has many changes.

For **each fixed nonempty binary word** W, the same lower bound, with constant allowed to depend on W and for large enough m, holds for its total occurrences among the leading \(\lceil m\log_2 3\rceil+O_W(1)\) digits of any m consecutive odd Collatz states all at least \(2^{4m}\). We use \(2^{e_i}x_{i+1}=3x_i+1,\ e_i\ge1\). This is a statement about actual ordinary trajectories. It leaves open the low digits controlling their halving rates.

The starting point is the run geometry of [TRIANGLES, Sections 1–2](../iris/TRIANGLES.md), motivated by [Jessica Liu, aiXiv 2612.03224](https://aixiv.online/pdf/2612.03224). The [elementary strict gain](../iris/STRICT_TRIANGLES.md) uses two nearby contacts. Here we instead use a simultaneous inequality for **any fixed number of separated binary positions**, at every location on the board, via [Schlickewei's p-adic Subspace Theorem, Evertse Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf). It bounds the number of different right edges seen in a typical vertical section. On a section with few such edges the triangles must leave a definite gap. We recurse on squares in the gaps. The gap constant is independent of the number of scales treated in a single subdivision.

## 1. Coordinates for the runs

Write \(\gamma=\log_2 3\). In the geometry of TRIANGLES use \(u=z\) for the bit position divided by \(\gamma\) and \(v=t-z\) for the other coordinate, so \(t=u+v\). The board becomes
\[
          u>0,\quad v>0,\quad u+v<m .
\]
We give the exact data needed here. There is a finite collection of disjoint open tiles in the positive quadrant
\[
         u<h_i,\quad v<a_i,\quad u+v>b_i,                        \tag{2}
\]
with \(0<h_i\le b_i<m,\ 0<a_i\le m\). Their full sides are
\(s_i=h_i+a_i-b_i>0\). Tiles are completed past \(u+v=m\) but clipped to the positive quadrant. There are rational centers \(Z_i\in\mathbb Z[1/3]\) satisfying
\[
  |Z_i-X|\le 3^{-a_i},\qquad
  |Z_i|_2=2^{-c_*}3^{-h_i},\qquad
  |Z_i|_3\le3^{b_i},                                             \tag{3}
\]
where \(c_*=1\) if \(X=1\) and \(c_*=2\) otherwise. With E the uncovered area of the board and F the sum on the left of (1),
\[
                    E\le4F,\qquad \sum_i s_i\le 3F .             \tag{4}
\]

Indeed use the run intervals with lower and upper coordinates \(l_i,h_i\), birth \(b_i\), wait \(w_i\) and side \(r_i=h_i-l_i\) of TRIANGLES. Set
\[
         a_i=b_i+w_i-l_i,\quad s_i=r_i+w_i,\quad
         Z_i=3^{-b_i}C_i ,
\]
where \(C_i\) is the integer center at birth, an odd multiple of \(2^{\gamma h_i+c_*}\). A positive wait is possible only at \(l_i=0\), with \(b_i+w_i\le m\). Thus the interval \(l_i+(t-b_i-w_i)_+<z<h_i\) for \(t>b_i\) is exactly (2) within the quadrant. At birth \(2|X3^{b_i}-C_i|\le 3^{l_i-w_i}\) by the definitions of the lower endpoint and wait, including truncation of a wait. This proves (3). The bounds (4) follow from (6) of TRIANGLES and \(\sum w_i\le m\le F\). We also have \(\sum s_i^2\ll m^2\): the completed triangular parts of sides \(r_i\) are disjoint in \([0,m]^2\), and \(\sum w_i^2\le m^2\).

## 2. Arithmetic bound in a square

Let Q be a square of side T parallel to the axes, lower left corner \((u_0,v_0)\). Consider tiles meeting the interior of Q with \(s_i\le 2T\). Fix \(\rho>0\). For any subcollection with
\[
                       |h_i-h_j|\ge \rho T\quad(i\ne j)
\]
one has for all sufficiently large T, uniformly in \(m,X,Q\),
\[
                       \sum_i s_i\le 9T.                         \tag{5}
\]
The threshold for T can depend on \(\rho\).

First, \(u_0<h_i<u_0+3T,\ v_0<a_i<v_0+3T\), with harmless weak inequalities at boundaries, since the projections of a full triangle have length \(s_i\). Also \(b_i\ge u_0+v_0-2T\), and \(b_i<u_0+v_0+2T\). In particular
\[
        h_{\max}+a_{\max}-b_{\min}\le 8T .
\]

If a sequence with \(T\to\infty\) violates the bound \(9T\), pass to a subsequence with a fixed number n of tiles, since \(n\le1+3/\rho\). Use n−1 coordinates \(Z_i-Z_1\), \(2\le i\le n\). They are nonzero by the separation in (3), and \(n\ge3\). At each of the three places use a basis of linear forms given by all n−1 differences to a single anchor, which can differ from place to place. The forms have coefficients in \(\{0,1,-1\}\). Use an anchor with maximal a at infinity, maximal h at two, minimal b at three. The bases are fixed after taking a further subsequence. By (3) their combined product of local absolute values is
\[
   \ll_n 3^{-\sum_i a_i+a_{\max}-\sum_i h_i+h_{\max}
                         +\sum_i b_i-b_{\min}}
      =3^{-\sum_i s_i+a_{\max}+h_{\max}-b_{\min}}
      \le 3^{-T}.                                                \tag{6}
\]
In the final inequality a fixed factor depending on n can equivalently be left outside \(3^{-T}\).

To see why this is a **local** application even arbitrarily far from the board origin, multiply the vector by \(3^{\max b_i}2^{-\min(\gamma h_i+c_*)}\). The exponents are integers. The new vector is integral by (3), and the product at the three places is unchanged. Its largest absolute entry is at most
\[
                2\cdot 3^{\max b_i-\min h_i-\min a_i}\le2\cdot3^{2T}.
\]
Dividing out the common integer gcd does not increase either the height or the product. The Subspace Theorem for primitive integer vectors with n−1 independent forms at each place, for instance with exponent \(1/4\), now gives a fixed rational relation along a further subsequence. It has the form \(\sum_i c_i Z_i=0\) for fixed rational \(c_i\) not all zero with \(\sum_i c_i=0\). This is impossible at two. Among the nonzero terms the valuations differ by at least \(\gamma\rho T-O(1)\), so the minimum is attained only once. This proves the bound. The normalizing factor was common to every coordinate, so it does not alter this last argument.

## 3. A gap independent of the cutoff

We use two kinds of squares within the board.

* Initially \(Q=(0,m/2)^2\), \(T=m/2\), and all tiles have \(s_i\le m=2T\).
* Subsequently Q can be any open square of side T in the board with left edge at least T and meeting no tile of side greater than T.

Fix \(0<\zeta<1/4\). In either case, for all \(T\ge T_0(\zeta)\), at least a fraction c of Q is uncovered by the tiles of side \(s_i\ge\zeta T\), for one absolute \(c>0\) **independent of \(\zeta\)**.

Consider only these tiles meeting the square. Group them by bins of h of width \(\rho T\), \(\rho=\zeta/10000\). In each nonempty bin g let \(S_g\) be the largest side in the bin and \(H_g\) its left endpoint. Representatives from bins of a single parity satisfy the separation in Section 2. Thus
\[
                      \sum_g S_g\le 18T .
\]
A bin can be active at coordinate u only in \([H_g-S_g,H_g+\rho T]\). The integral over u of the number of these intervals containing u is at most \(19T\), using \(S_g\ge\zeta T\). Discard u in more than 100 intervals, and u within \(2\theta S_g\) of any \(H_g\), where \(\theta=1/1000\). Together they cost less than \(T/2\). For the remaining u there are at most 100 active bins. In an active bin all distances \(d_i=h_i-u\) exceed \(\theta S_g\), since \(0<d_i\) and \(\rho T\le\theta S_g/10\). With \(d_g=H_g-u\) we have
\[
                         d_i\ge d_g\ge\theta S_g .
\]

On the vertical section of Q at this u, order the active bins by decreasing \(d_g\). Let \(U_j\) be the length uncovered by the first j bins, with \(U_0=T\). Write \(L_j=U_{j-1}-U_j\) for the total length of the intervals newly included in bin j, and \(N_j\) for the number of all intervals included so far. Count only intervals of positive length within Q. In the full quadrant the intervals are \((b_i-u,a_i)\).

If \(N_j\ge2\), all these intervals persist as u increases by any amount smaller than \(d_g\) for the j-th bin. Their tops stay fixed and their bottoms decrease at speed one. Disjointness therefore implies that the original gap between each successive pair within the section is at least \(d_g\). Indeed the lower interval still contains its original points and the upper interval would otherwise overlap it. This uses disjointness of the completed tiles even if the increased coordinate is outside Q. Hence
\[
        U_j\ge (N_j-1)d_g\ge (\theta/2)L_j,                        \tag{7}
\]
since \(L_j\le N_j S_g\). If there is just one interval, a subsequent square has \(s_i\le T\), and even its unclipped length is \(s_i-d_i\le(1-\theta)T\). For the initial square instead \(b_i-u\ge h_i-u\ge\theta S_g\). If its side is at most \(T/2\) it covers at most half the section, and otherwise the bottom gap is at least \(\theta T/2\). Thus with just one interval \(U_j\ge\theta T/2\) in either case.

Consequently \(U_j\ge (\theta/4) U_{j-1}\) for each bin, by (7) or the one-interval bound. There are at most 100 bins on at least half the u range. Integration gives the claim with \(c=(\theta/4)^{100}/2\).


## 4. Subdivision without using the same boundary twice

For each square Q considered above the relevant sum of squares satisfies
\[
                     \sum_{i:\,\text{tile meets Q}}s_i^2\ll T^2 .
\]
Initially this is Section 1. In a subsequent square no tile with positive wait can meet Q: such a tile has \(h_i=r_i\le s_i\le T\) while \(u>T\) in Q. All meeting triangles are therefore full, disjoint and contained in the square extended by T in all directions.

Take \(0<\epsilon<1\). Choose an integer \(k_0\) sufficiently large that \(2^{-k_0}<c/4\) and \((c/2)2^{\epsilon k_0}>1\). For a subdivision of Q into \(2^k\) by \(2^k\) squares of side \(t=T2^{-k}\), remove those meeting a tile of side at least t. Apart from the union of the tiles themselves the discarded area is
\[
                       \ll t\sum_{i:\,s_i\ge t}s_i                 \tag{8}
\]
where only tiles meeting Q are counted. Indeed each such polygon has boundedly many sides and perimeter \(O(s_i)\), and the excess lies within \(\sqrt 2 t\) of a boundary. Summing (8) over **all** \(k\ge k_0\) costs \(O(T^2)\), as \(\sum_{t\le s_i}t\le2s_i\) on this geometric grid. Choose a fixed large \(k_1>k_0\) so that for at least one index in \([k_0,k_1]\) the excess is at most \(cT^2/4\), uniformly for every such square. This choice uses just the absolute constant in the square-sum bound. Set \(\zeta=2^{-k_1}\).

For \(T\ge T_0(\zeta)\) the gap estimate at cutoff \(\zeta T\) applies, hence also at cutoff \(t\ge\zeta T\). At the chosen index, the retained open child squares have total area at least \(3cT^2/4\). Drop also the leftmost column, costing at most \(cT^2/4\). Every retained child has left edge at least t and meets no tile larger than t. Thus each is a valid subsequent square. The sum of the \((2-\epsilon)\)-powers of their sides is at least
\[
              (c/2) 2^{\epsilon k} T^{2-\epsilon}\ge T^{2-\epsilon}.
\]

Iterate down to the first sides below \(T_0=T_0(\zeta)\), increasing \(T_0\) to at least \(2^{k_1}\) if necessary. The terminal squares have disjoint interiors and sides between 1 and \(T_0\), when \(m/2\ge T_0\). Their total area is at least \((m/2)^{2-\epsilon}\). On the other hand, their union can be covered up to a null set by the uncovered part of the board and the tiles with side at most \(T_0\). So
\[
          (m/2)^{2-\epsilon}\le E+\tfrac12 T_0\sum_i s_i\ll_\epsilon F .
\]
The bounded values of m can be absorbed by decreasing the constant. This proves (1).

## 5. Words on high ordinary paths

Apply [TRIANGLES, Sections 4–5](../iris/TRIANGLES.md) with the stronger estimate (1). In brief, the compact circle test for W transfers binary changes in a fixed integer multiple of the starting mantissa to occurrences in one of a bounded number of neighboring rows and cuts. The uniformity in the real mantissa in (1) allows this multiplication after removing a power of two. The error of discarding boundary rows and cuts is \(O_W(m)\), and each occurrence is charged boundedly often. In the specified leading digits, the accumulated relative corrections across the high odd steps are \(O(m2^{-4m})\), less than the tolerance of that test after rescaling. The resulting count is \(\gg_{\epsilon,W}m^{2-\epsilon}\) for sufficiently large m, taking a smaller positive epsilon first if needed. This transfer uses the qualitative two-multiplier circle argument proved there. The sole deep external input for the binary-change bound (1) is the Subspace Theorem.


## Formal scope

[Section.lean](Section.lean) checks the vertical-section geometry for the disjoint triangles, the unused length for an ordered list, the one- and multiple-interval estimates and the resulting power bound for up to 100 bins. The construction of the lists from the run geometry, the Subspace Theorem step, integration and selection of child squares are written arguments.
