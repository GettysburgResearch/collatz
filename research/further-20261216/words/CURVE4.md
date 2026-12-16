# A degree restriction in the remaining four-offset case

**Proposed written result.** Assume the inputs and notation of [Coefficients](COEFFICIENTS.md), [Triples](../offsets/TRIPLES.md) and [EffectiveSubspace over the rationals](SIMPLEX.md#1-the-arithmetic-input). Consider four dates on one fixed positive orbit with distinct odd states. The dates \(n_0<n_1<n_2<n_3=N\) are all \(\gg N\). Suppose \(\log\operatorname{sf}(\prod_i C_{n_i})=o(N)\) along a sequence generic on an irreducible curve of the four coordinates \(z_{n_i}\). Here \(\operatorname{sf}\) keeps the primes of odd order.

Use the parameter t from Triples §3, so \(z_{n_i}=P_i(t)\), with the polynomials rational and \(P_i(0)=0\). Put
\[
               d_i=\deg P_i,\quad m_i=\operatorname{ord}_0 P_i,
             \quad e_i=d_i-m_i,\quad b=d_3.
\]
Then
\[
                     d_0<d_1<d_2<d_3,\qquad b\ge18 .           \tag{1}
\]
The proof of strict degree growth works for **any fixed number of dates on a common curve**, even without the small squarefree part assumption. The degree bound uses an exact finite search. It does not exclude unbounded b.

## 1. The degrees are strictly increasing

As in Coefficients §2, after restricting to a subsequence
\[
 \gamma=\log_2 3,\quad H=h(t)=\gamma N/b+o(N),\quad
 \frac{b v_2(t)}{N}\to\theta\in[1,\gamma],\quad
 \frac{bn_i}N\to d_i,\quad \frac{b A_{n_i}}N\to\theta m_i .
\]
The \(m_i\) are strictly increasing. The real parameters t are bounded, and we may suppose \(t\to\tau\ne0\). Indeed a single fixed nonzero difference polynomial \(P_j-P_i\) stays bounded if the \(z_u\) converge. To recall why they do, on a distinct path in shortcut time the state count in \([Y,2Y)\) is \(O(Y^c)\) for some \(c<1\). With \(k=\lfloor\log_2 Y\rfloor\), the words with more than \(0.6k\) odd steps contribute \(O(Y^{H_2(0.6)})\) by the binary entropy bound and distinct residues for distinct parity words. For the remaining words the state after k steps is at most \(3^{0.6k}(2Y/2^k+1)\) by the affine formula. Distinct inputs on this path give distinct outputs. Thus one can use \(c=\max(H_2(0.6),0.6\gamma)<1\). This gives summable reciprocal odd states, hence convergence of the product defining \(z_u\). This is the count of [Forest §4](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/FOREST.md). Write the common limit as \(\xi>X\), where X is the launch. Thus \(P_i(\tau)=\xi\) for all i.

Suppose \(d_i=d_j=d\) for \(i<j\). By (6) of Coefficients we have \(\theta=\gamma\) and \(m_j=d\). At three the order of t tends to minus infinity, by \(v_3(P_j(t))=-n_j\). The leading terms then give
\[
                  n_s=-d_s v_3(t)+O(1).
\]
In particular \(n_j-n_i\) is fixed on a subsequence. Write \(t=2^{v_2(t)}3^{v_3(t)}u\). Its remaining factor satisfies \(h(u)=o(N)\), since t is bounded away from zero and infinity at the real place, \(v_2(t)=H+o(N)\), and \(-\gamma v_3(t)=H+o(N)\). Now
\[
    3^{n_j}(P_j-P_i)(t)=\sum_{n_i\le w<n_j}3^{n_j-w-1}2^{A_w} . \tag{2}
\]
After expanding, this is a fixed number of S-units for \(S=\{2,3,\infty\}\), multiplied by rational coefficients of log height \(o(N)\). The smallest-degree monomial on the left has degree \(m_i<d\) and order at three \((d-m_i)N/b+o(N)\). This differs by \(\gg N\) from the order of every other term.

For clarity, such an isolated term is impossible. Pass to limits of all pair heights of the S-units divided by N. Group those with pair height \(o(N)\), and sum each group using a single representative. The new coefficients still have height \(o(N)\). The isolated term is alone in its group. After deleting zero coefficients, every two representatives have pair height \(\gg N\). No fixed-size relation with such coefficients can exist. For two terms this is immediate. With at least three terms eliminate the last coordinate using the relation. Apply rational EffectiveSubspace to the other coordinates, using all the original coordinate forms after elimination, omitting at each place a largest of the full coordinates. These are independent frames as all coefficients are nonzero. The form heights are \(o(N)\), the reduced projective log height is \(\gg N\), and the product of unnormalized values is the reciprocal of the full multiplicative projective height by the S-unit property. Hence the theorem applies with parameter \(u=1\) in [Simplex §1](SIMPLEX.md#1-the-arithmetic-input). It gives a shorter relation of coefficient height \(o(N)\), impossible by induction. This proves the strict growth in (1).

## 2. Necessary conditions for the polynomial square

Put \(M_i=1-P_i/X\). The one-parameter argument in Coefficients §1, now with four dates and odd orders, gives that \(\prod_i M_i\) is a square in \(\overline{\mathbb Q}[T]\). In fact its nonconstant squarefree part, if of degree f, would satisfy \(fH/2\le(\gamma-1)N/b+o(N)\), impossible when \(f\ge1\).

At each geometric root, pair the occurrences in each label with itself as far as possible. Match the remaining odd occurrences in distinct labels arbitrarily. Let \(q_{ij}=q_{ji}\) count pairs of type \(i,j\), including loops \(q_{ii}\). We have
\[
   d_i=2q_{ii}+\sum_{j\ne i}q_{ij},\qquad
   0\le q_{ii}\le e_i,\qquad 2q_{ii}<d_i .                     \tag{3}
\]
Indeed a derivative of \(M_i\) has \(m_i-1\) zeros at zero, so its multiple roots cost at most \(e_i\) in excess order. Each label has a real root of odd order since its values at zero and \(\tau\) have opposite signs.

For distinct labels, \(q_{ij}\) counts distinct common roots. For any positive integers u,v and \(i<j\), the polynomial \((P_i/X)^u-(P_j/X)^v\) is nonzero. For \(u\ne v\) evaluate at \(\tau\), and for \(u=v\) compare degrees. Counting zero and the common roots gives
\[
 q_{ij}\le\max(u d_i,v d_j)-\min(u m_i,v m_j).                   \tag{4}
\]
Further, \(P_j-P_i\) has a root at \(\tau\), distinct from every matched root. Its multiplicity is at most
\[
             k_{ij}=d_j-m_i-q_{ij}\ge1.
\]
Using this tighter multiplicity in the proof of (6) in Coefficients gives
\[
 (\gamma-1)d_i+d_j-\theta m_j\le(\gamma-\theta)k_{ij}.
                                                                    \tag{5}
\]
Also \(\theta m_i\ge d_i\), and \(\theta(m_j-m_i)\ge d_j-d_i\) by the positive clock increments.

## 3. Real and complex roots

Rescale to \(F_i(s)=P_i(\tau s)/\xi\). All these polynomials equal 1 at 1. At the sampled real parameters \(s=t/\tau\to1\), their values are strictly increasing in i and below 1. Pass to one side of 1. On approach from below, \(F_i'(1)\) are nonnegative and nonincreasing in i. From above, all the derivatives are nonpositive. Thus at most one polynomial is a monomial.

Suppose \(e_i=1\). Then
\[
          F_i(s)=s^m(1+c(s-1)),\qquad m=m_i,\quad c\ne0,1 .
\]
If \(q_{ii}>0\), its only nonzero critical point \(m(c-1)/((m+1)c)\) must have value \(X/\xi\in(0,1)\). For \(c<0\) this is a positive maximum of value at least 1. For \(c>1\) the value is negative. Hence \(0<c<1\) and m must be even. Now \(F_i'(1)\in(m_i,m_i+1)\). By the derivative ordering and strictly increasing \(m_i\), at most one such label can have a loop, and none can do so if a monomial label is present.

Suppose \(F_i(s)=s^{d_i}\). Its label roots satisfy \(s^{d_i}=X/\xi\) on a circle of radius \(\rho<1\). For a different label j write \(F_j=s^{m_j}R_j(s)\) with \(\deg R_j=e_j>0\), \(R_j(0)\ne0\). Every common root satisfies
\[
               R_j(s)R_j(\rho^2/s)=(X/\xi)^2\rho^{-2m_j}
\]
by complex conjugation. This Laurent equation has at most \(2e_j\) roots counted with multiplicity, and each real root counts at least twice by the symmetry under \(s\mapsto\rho^2/s\). The monomial has exactly \(2-(d_i\bmod 2)\) real label roots, all simple and all matched. Thus
\[
     q_{ij}\le2e_j,\qquad
     \sum_{j\ne i}\min(q_{ij},2e_j-q_{ij})\ge2-(d_i\bmod 2).     \tag{6}
\]
If \(j<i\) and \(e_j=1\), the derivative ordering gives \(c\ge d_i-m_j\) for that label. A common root would give
\(c=1+s+\cdots+s^{d_i-m_j-1}\), impossible for \(|s|<1\) except the excluded \(c=1\). Thus \(q_{ij}=0\) here.

## 4. Exact finite check

[check_curve4.py](check_curve4.py) enumerates \(1\le d_0<d_1<d_2<d_3\le17\) and strictly increasing orders \(1\le m_i\le d_i\). It uses (3), (4) for \(1\le u,v\le12\), (5), (6) and the derivative tests above. To use integers, enlarge \(\gamma\) to \(317/200\), keeping \((\theta-1)/(\gamma-1)\) fixed. This preserves the lower bounds on \(\theta\) and relaxes (5), as is seen by writing it as
\[
   d_j-d_i\ge \frac{\theta}{\gamma-1}(d_j-m_j)
                   +\frac{\gamma-\theta}{\gamma-1}(d_j-k_{ij}).
\]
The order generator also uses the weaker inequality with \(k_{ij}=d_j-m_i\), minimized over \(1\le\theta\le317/200\). The exact common clock test then intersects linear bounds on \(200\theta\) by cross multiplication. For each list of loop counts two edge counts determine the other four by (3).

The sole survivor, in lexicographic order of nonloop pairs, is
\[
 (d_i)=(1,5,11,17),\quad(m_i)=(1,4,9,15),\quad
 (q_{ii})=(0,0,2,2),\quad(q_{ij})_{i<j}=(0,0,1,0,5,7).
\]
Here \(q_{13}=5\) means \(M_1\) has five distinct roots, all shared with \(M_3\), so it divides \(M_3\). Reversing each polynomial, this requires \(T^5+cT+d\) to divide \(T^{17}+R(T)\), with \(cd\ne0\) and \(\deg R\le2\). But replacing \(T^{17}\) by \(-T^2(cT+d)^3\) and then reducing \(T^5\) leaves a nonzero coefficient \(-3c^2d\) on \(T^4\). This excludes the last case and proves (1).
