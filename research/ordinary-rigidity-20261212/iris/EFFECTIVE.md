# Effective constants in the nearly quadratic bound

This note supplements [QUADRATIC](../altitude/QUADRATIC.md). We use its run coordinates \(u,v\), tile parameters \(h,a,b,s\), rational centers \(Z_i\), and estimates (2)–(4). The refinement is a written proof. The quantitative Subspace Theorem is external.

**Claim.** For rational \(0<\epsilon<1\) there is a computable \(c_\epsilon>0\) such that
\[
 F_X(m)=\sum_{t<m}R(\lfloor X3^t\rfloor)
       \ge c_\epsilon m^{2-\epsilon}
     \qquad (m\ge1,\quad 1\le X<2).
\]
In fact for all sufficiently large m,
\[
     F_X(m)\ge
     m^2\exp\!\left(-C\frac{\log m}{\log\log\log m}\right)          \tag{1}
\]
with effective absolute constants. The constants obtained this way are extremely large.

A quantitative Subspace Theorem supplies a bound on the **number** of exceptional linear subspaces. Their equations need not be computable. We control how many dyadic scales any single subspace can affect, then give a geometric construction for crossing exceptional scales. The construction uses a segment of a tile edge to protect one edge of a new square. This is why we allow a larger side cutoff in the arithmetic argument.

## 1. Counting exceptional scales

Fix a grid of scales \(T_i=T_*2^{-i}\) for \(i=0,1,\ldots\) with arbitrary \(T_*>0\). Only \(T_i\ge1\) will matter. Fix \(0<\rho<1\). Call a scale T regular if the following holds for all starting values, boards and locations. In any square Q of side T, consider tiles meeting Q with
\[
       s_j\le 8T,\qquad |h_j-h_k|\ge\rho T \quad (j\ne k).
\]
Then
\[
                          \sum_j s_j\le27T.                       \tag{2}
\]
Set
\[
 D=\lceil 9/\rho\rceil,\qquad
 B=\sum_{d=2}^{D}
     (d+1)^5\big(2+\lceil\log_2(9/\rho)\rceil\big)
     (24d^2+3d+1)^{3d}\,2^{100d^4}.
                                                                    \tag{3}
\]
We show that at most B scales \(T_i\ge1\) fail to be regular.

Suppose there is a violation in a square with lower left corner \((u_0,v_0)\). There are \(d+1\) tiles, where \(2\le d\le D\), since \(u_0<h_j<u_0+9T\) and each side is at most \(8T\). Also
\[
 v_0<a_j<v_0+9T,\qquad
 u_0+v_0-8T\le b_j<u_0+v_0+2T.
\]
Use as coordinates the d differences of centers from the center with maximal a. At infinity use these coordinates themselves as forms. At 2 and 3 respectively use the differences from the center with maximal h and minimal b. Each list of forms is unimodular. As in [QUADRATIC, Section 2](../altitude/QUADRATIC.md), make the vector integral by multiplying by \(3^{\max b_j}2^{-\min(\gamma h_j+c_*)}\) where \(\gamma=\log_2 3\). Divide by the common integer gcd to get a primitive vector x. The product of values of forms does not increase in this process. For \(S=\{\infty,2,3\}\),
\[
 \prod_{p\in S}\prod_{\ell=1}^d|L_{\ell p}(x)|_p
     \le 3^{-\sum s_j+\max h_j+\max a_j-\min b_j}
     \le 3^{-T},\qquad
 H=\max_\ell|x_\ell|\le 2\cdot3^{2T}\le 3^{3T}.                    \tag{4}
\]
The factor 2 per difference at infinity is absorbed by \(2^{-c_*}\) at 2. No form vanishes since the valuations of the centers at 2 are all different.

We apply [Evertse and Ferretti, *A further improvement of the Quantitative Subspace Theorem*, Annals of Mathematics 177 (2013), Theorem 3.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12). The details of converting the product to individual inequalities are included to specify all parameters.

For \(H\ge d^{8d}\) put
\[
    \lambda_{\ell p}=\frac{|L_{\ell p}(x)|_p}{\max_j|x_j|_p},
    \qquad y_{\ell p}=-\log_H \lambda_{\ell p}.
\]
Every \(\lambda_{\ell p}\) is in \((0,1]\) by the choice of the coordinates at infinity and integrality of the forms at the finite places. Primitivity gives \(\prod_{p\in S}\max_j |x_j|_p=H\). Thus (4) gives \(\sum y_{\ell p}\ge d+1/3\). Round down to multiples of \(1/(24d)\), losing less than \(1/8\) in total. Decrease some entries further on this grid to nonnegative \(e_{\ell p}\) summing to \(d+1/8\). We have
\[
          \lambda_{\ell p}\le H^{-e_{\ell p}}.
\]
There are at most \((24d^2+3d+1)^{3d}\) choices of these exponents.

For each choice apply Theorem 3.1 with number field \(\mathbb Q\), dimension d, exponents \(-e_{\ell p}\), theorem parameter \(1/8\), coefficient height and degree both 1, and form count bound \(3d\). The determinant factors are 1, and x is rational so Galois conjugation does nothing. The height threshold in (3.9) there is \(d^{8d}\). Formula (3.10) gives at most
\[
   10^9 2^{2d}d^{14}8^3\log(72d)\log(8\log(9d))
\]
proper rational linear subspaces covering these solutions. For smaller heights we may simply add a line for each integer point, at most \((2d^{8d}+1)^d\) extra lines. The sum of the two bounds is below \(2^{100d^4}\) for \(d\ge2\).

There are at most \((d+1)^3\) choices of anchors. For each subspace in any of these lists, take any fixed nonzero rational linear relation on the coordinates vanishing on the subspace. Rewritten in terms of the original centers it gives a relation
\[
                  \sum_j c_j Z_j=0,\qquad \sum_j c_j=0
\]
with fixed rational \(c_j\) not all zero. At least two nonzero terms must tie for smallest 2-adic valuation. For this pair,
\[
              \gamma |h_j-h_k|=|\nu_2(c_j)-\nu_2(c_k)|.
\]
The right side is a fixed number, while the left side is in \([\gamma\rho T,9\gamma T]\). Thus this pair can account for at most \(2+\lceil\log_2(9/\rho)\rceil\) grid scales. Multiplying by at most \((d+1)^2\) pairs proves (3). The coefficients of the relation were used only to deduce the existence of a single fixed number for each pair.

## 2. A regular subdivision with explicit parameters

A *normal* square of side T in the board has left edge at least T and meets only tiles of side at most T. The initial square \((0,m/2)^2\) is also admitted and meets only tiles of side at most \(2T\).

Allow two other types of square. Both have left edge at least \(8T\) and meet only tiles of side at most \(8T\). For a square with lower left corner \((u_0,v_0)\), the extra condition is either
\[
 \begin{array}{ll}
 \text{vertical protection}   & b_i-a_i\ge u_0 \text{ for every meeting tile},\\
 \text{horizontal protection} & b_i-h_i\ge v_0 \text{ for every meeting tile}.
 \end{array}                                                     \tag{5}
\]
These conditions are used separately.

Set
\[
  \theta=1/2000,\qquad c=(\theta/4)^{1000}/4.
\]
Choose \(k_0\ge1\) the first integer such that \(2^{-k_0}<c/4\) and
\((c/2)2^{\epsilon k_0}>1\), and put
\[
 k_1=k_0+\lceil10^6/c\rceil,\qquad
 \zeta=2^{-k_1},\quad \rho=\zeta/10^5 .
\]
Use this \(\rho\) in Section 1. At a regular scale \(T\ge 2^{k_1}\), each admitted square has a finite family of disjoint normal open subsquares of sides \(t=T2^{-k}\), \(k_0\le k\le k_1\), satisfying
\[
                    \sum_{\rm children}t^{2-\epsilon}
                              \ge T^{2-\epsilon}.                 \tag{6}
\]

Here are the details checking the enlarged cutoff and protected cases. Keep the tiles meeting Q of sides \(s_i\ge\zeta T\). Bin the \(h_i\) into half-open intervals of length \(\rho T\), and let \(H_g,S_g\) be the left endpoint and maximum side in each occupied bin. Taking representatives from bins of a single parity in (2) gives
\(\sum_g S_g\le54T\). Any active bin at u has \(u\in[H_g-S_g,H_g+\rho T]\), and these intervals have total length at most \(55T\). Discard u contained in more than 1000 such intervals and also u within \(2\theta S_g\) of any \(H_g\). The discarded length is less than \(T/4\). This leaves at least \(T/4\) of the left half of the u range. For such u the active bins have
\[
                d_i=h_i-u\ge d_g=H_g-u\ge\theta S_g .
\]
Indeed \(\rho T\le \theta S_g/10\).

On the vertical section order the active bins by decreasing \(d_g\), counting only intervals of positive length in Q. Let \(U_j\) be the uncovered length after j bins, with \(U_0=T\). When the first j bins contribute \(N\ge2\) intervals, the intervening gaps are all at least the current \(d_g\). This follows by moving u to the right by amounts smaller than \(d_g\), as in [QUADRATIC, Section 3](../altitude/QUADRATIC.md). All the completed intervals persist and expand downwards. Thus
\[
 U_j\ge (N-1)d_g\ge(\theta/2)(U_{j-1}-U_j)
\]
since the contribution of the current bin is at most \(NS_g\).

With just one interval, we have \(U_j\ge\theta T/2\) in all cases. In a normal square its length is at most \(s_i-d_i\le(1-\theta)T\). For vertical protection its length is at most \(u-u_0\le T/2\) by (5). For horizontal protection its bottom is at least \(v_0+d_i\), and the same holds in the initial square since \(b_i\ge h_i\). In the latter two cases either \(s_i\le T/2\) or \(d_i\ge \theta T/2\). This proves the bound.

It follows that \(U_j\ge (\theta/4)U_{j-1}\) at each step, so area at least \(cT^2\) is missed by the retained tiles.

For reference, over **all** tiles meeting Q,
\[
                         \sum_i s_i^2\le600T^2.
\]
In the initial square the triangular portions give \(\sum r_i^2\le2m^2\), and \(\sum w_i^2\le m^2\), with \(s_i=r_i+w_i\). Otherwise a tile with a positive wait would have \(h_i\le s_i\) at most the left edge of Q. Thus all meeting tiles are full triangles, disjoint in a square of side \(17T\).

Subdivide Q into squares of side \(t=T2^{-k}\) and discard each open subsquare meeting a tile \(s_i\ge t\). The area discarded beyond the actual tiles of these sizes is at most \(100t\sum_{s_i\ge t}s_i\) over tiles meeting Q. Indeed each triangle clipped to the positive quadrant has at most five edges of length at most \(\sqrt2 s_i\). The excess lies in their \(\sqrt2 t\)-neighborhoods, each of area at most \(4ts_i+2\pi t^2\). Summing the excess over all \(k\ge k_0\) costs at most \(200\sum_i s_i^2\le120000T^2\). Therefore for some \(k_0\le k\le k_1\) the excess is at most \(cT^2/4\). The missed-area bound applies since \(t\ge\zeta T\). Drop the leftmost column too, costing at most \(cT^2/4\). The remaining squares are normal and have total area at least \(cT^2/2\). This proves (6).

## 3. Crossing an exceptional scale

Let Q be normal or initial, side T, lower left corner \((u_0,v_0)\), and take any \(0<t\le T/4096\). There exists either a normal square of side \(256t\) in Q, or a protected square of side t in Q.

Consider the box
\[
        (u_0,v_0)+(T/8,T/4)^2 .
\]
If no tile of side at least \(256t\) meets this box, it contains a normal square of side \(256t\). Otherwise choose a point \((u,v)\) of intersection with such a tile p.

At least one of the two inequalities
\[
                  h_p\le u_0+3T/4,\qquad a_p\le v_0+3T/4
\]
holds. For a normal square this follows from \(h_p+a_p=b_p+s_p<u+v+T\). For the initial square use \(h_p\le b_p<u+v<T/2\).

Take first the vertical edge at \(u=h_p\) when the first inequality holds. Its open v range \((b_p-h_p,a_p)\) contains v and has length \(s_p\ge256t\). Its intersection with \((v_0+T/16,v_0+5T/16)\) has length at least \(256t\), since v is at least \(T/16\) from either endpoint of the latter interval. Choose inside that intersection an interval J of length \(5t\), leaving more than t of margin at both ends. Consider the strip
\[
                          (h_p,h_p+t)\times J .
\]

For every tile i meeting the strip, write \(x_i=b_i-a_i\) for its leftmost u coordinate before clipping. Then \(x_i\ge h_p\). Indeed, for a meeting point \((u',v')\) we have \(h_i>u'>h_p\), \(a_i>v'\) and \(b_i-h_p<v'+t\). If \(x_i<h_p\) then the interval \((b_i-h_p,a_i)\) has an open intersection with the vertical edge of p, by the margin above \(v'\). This would give overlap just to the left of the edge. Thus
\[
                h_p\le x_i<h_p+t,\qquad v'<a_i<v'+t .
\]
In particular all such \(a_i\) lie in an interval of length \(6t\). Of these meeting tiles, at most one has \(s_i\ge8t\). At \(u=h_p+7t\) each such large tile still exists, with an interval of length greater than \(6t\) ending at \(a_i\), contradicting disjointness if there were two. The intervals used here stay in the positive quadrant since the edge segment is at distance \(T/16\) or more from the axis.

The one possible large tile in the strip meets it only at heights in \((a_i-t,a_i)\). Remove that interval from J, leaving an interval of length at least t. Use this interval to choose a square of side t in the strip. Its left edge is at least \(T/8\), it meets no tile with side at least \(8t\), and \(b_i-a_i\ge h_p\) gives vertical protection.

If the second inequality holds, use the horizontal edge at \(v=a_p\) instead. Its u range before clipping is \((b_p-a_p,h_p)\), again of length \(s_p\) and containing u. Intersecting with \((u_0+T/16,u_0+5T/16)\) keeps us inside the quadrant. Interchange u with v and h with a in the preceding strip argument. The resulting square has bottom edge \(a_p\), left edge at least \(T/16\), and \(b_i-h_i\ge a_p\) for all meeting tiles. This proves the assertion.

## 4. Iteration and size of the constant

Start with the initial square \(T_*=m/2\), and use the scales \(T_i=T_*2^{-i}\). Put
\[
                         L=2^{k_1+12+B}.
\]
Stop at any normal or initial square of side below L. At or above this threshold use (6) at a regular scale. At an exceptional scale T, take the first \(\ell\ge12\) for which \(t=T2^{-\ell}\) is regular. It exists with \(\ell\le12+B\), since \(T2^{-12-B}\ge 2^{k_1}\). Use Section 3. If it gives a normal square of side \(256t\), keep that square alone. If it gives a protected square of side t, immediately use the regular subdivision (6) on it and keep the resulting normal children.

The procedure requires only the existence of a set of at most B exceptional scales. It need not identify them. A step at an exceptional scale retains at least the fraction \(2^{-2(12+B)}\) of the parent's \((2-\epsilon)\)-power in the children. Along each descent there are at most B such steps. All children have strictly smaller sides. By finite induction the sum of the terminal \((2-\epsilon)\)-powers is at least
\[
                  2^{-2(12+B)B}(m/2)^{2-\epsilon}.
\]
For \(m\ge2\) all terminal sides are between 1 and L. Hence their total area is at least this last expression, and at most \(E+L\sum s_i\), since terminal squares meet only tiles of sides at most \(2L\) even when the initial square is terminal. Thus by (4) of [QUADRATIC](../altitude/QUADRATIC.md) one may take
\[
                 c_\epsilon=\frac{2^{-2(12+B)B}}{32L}.
\]
This also covers \(m=1\).

Finally \(k_1=O(1/\epsilon)\), so \(D=2^{O(1/\epsilon)}\) and \(B\le2^{2^{O(1/\epsilon)}}\) by (3). Consequently \(\log(1/c_\epsilon)\le2^{2^{O(1/\epsilon)}}\). Choose \(1/\epsilon\) an integer near a sufficiently small fixed positive multiple of \(\log\log\log m\) for large m. Then \(\log(1/c_\epsilon)=o(\log m/\log\log\log m)\), proving (1).

The same estimate (1) up to constants depending on W transfers to every fixed nonempty binary word on high odd Collatz paths as in [TRIANGLES, Sections 4–5](TRIANGLES.md). The finite circle test there can also be made effective by searching over positive integers D and M and positive dyadic margins. Coverage for each candidate is a finite test on intervals with rational endpoints, and the compactness argument proves termination. This remains a statement about leading digits. It gives no halving-rate bound.

