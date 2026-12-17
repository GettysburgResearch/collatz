# A prime occurring once across five offsets on a curve

**Proposed written theorem.** Assume the rational-point Vojta inequality of [Triples](TRIPLES.md). For all but finitely many positive odd launches X with distinct states, there is no sequence of five comparable positive dates on which the five normalized coordinates are generic on an irreducible curve and
\[
        \sum_{q:\,\sum_{i=0}^4 v_q(C_{n_i})=1}\log_2 q=o(N)
                  \qquad(0<n_0<n_1<n_2<n_3<n_4=N).             \tag{1}
\]
The prime may belong to any of the five offsets. This excludes, for instance, violations involving five nonzero coefficients modulo an arbitrary prime. The proof is by hand and uses no numerical cutoff. It also gives a sufficient condition in arbitrary dimension in §5.

## 1. The curve and the clock

Suppose infinitely many distinct launches admit (1), and take one curve from each. Write \(Y_i(T)=P_i(T)/X\) for the polynomial parametrization given by Triples §3, and \(M_i=1-Y_i\). Use
\[
 d_i=\deg Y_i,\qquad m_i=\operatorname{ord}_0 Y_i,\qquad
 e_i=d_i-m_i,\qquad b=d_4 .
\]
The argument for integral points in Triples §3 works unchanged for five coordinates. As in [Curve4 §1](../words/CURVE4.md) there is a real \(\tau\) with \(Y_i(\tau)=\xi_X/X>1\) for every i. The \(m_i\) are strictly increasing and the \(d_i\) nondecreasing, by [Coefficients §2](../words/COEFFICIENTS.md). Set \(d_{-1}=m_{-1}=0\).

Every geometric root of \(\prod_i M_i\) has multiplicity at least two. Indeed let F be the product of all monic irreducibles of multiplicity one, of degree f. Apply the count of Triples §4 on the parameter line with boundary zero, infinity and the roots of F. Outside fixed bad primes, every order-one contact with F yields a prime occurring exactly once in the product of the offsets. Hence the truncated count at F is at most \(fH/2+o(N)\), with \(H=h(t)=\gamma N/b+o(N)\) and \(\gamma=\log_2 3\). The t-zero costs at most \(H-N/b+O(1)\) and infinity has no count. Thus \(f\gamma/2\le\gamma-1\), forcing \(f=0\).

We need the following sharpening of the clock estimate:
\[
                     e_j\le 0.4(d_j-d_i)\qquad(-1\le i<j).      \tag{2}
\]
Put \(k=\theta/\gamma\) in Coefficients (5)–(6), and \(a=0.63<1/\gamma\). We have \(a\le k\le1\), and
\[
       km_i\ge a d_i,\qquad
       k e_j+(1-k)m_i\le(1-a)(d_j-d_i).                        \tag{3}
\]
For \(x=d_i/d_j\), this gives
\[
   \frac{e_j}{d_j}\le
      \min\left(1-\frac a k,\,
        \frac{(1-a)(1-x)}k-\frac{(1-k)a x}{k^2}\right).
\]
If the first bound exceeds \(0.4(1-x)\), then \(x>x_0=(a-0.6 k)/(0.4 k)>0\). The second bound suffices when
\[
           (1-a-0.4k)k(1-x)\le(1-k)a x .
\]
This is immediate if the left coefficient is nonpositive. Otherwise check at \(x=x_0\) by monotonicity. After multiplying the difference of the two sides, right minus left, by \(0.4k\), we obtain, with \(u=k-0.9\),
\[
          0.4u^3+0.836u^2-0.009u+0.00324>0.
\]
Indeed \(u\ge-0.27\), so the first two terms are at least \(0.728u^2\) and the resulting quadratic has negative discriminant. This proves (2).

## 2. The joint root budget

Along our sequence of distinct launches we can take each pair of labels to have pairwise distinct plane image curves. If a fixed plane image occurred infinitely often, its intersection with the diagonal would be finite, since the two labels have different orders. This would give only finitely many possible values \(\xi_X/X\), hence only finitely many launches by [Uniform §4](UNIFORM.md). Restrict successively for the ten pairs.

At each geometric root write \(a_i=\operatorname{ord}_z M_i\). Put
\[
     D_i=\sum_z(a_i-1)_+,\qquad
     q_{ij}=\sum_z {\bf1}_{a_i a_j>0},\qquad
     E_{ij}=D_i+D_j+q_{ij}.
\]
By the derivative degree after removing the zero of order \(m_i-1\) at zero we have \(D_i\le e_i\). By [Uniform §2](UNIFORM.md) applied with both target polynomials \(1-T\),
\[
                         E_{ij}\le e_i+e_j+o(b).                 \tag{4}
\]
Indeed \(E_{ij}\) is the loss of degree upon taking the polynomial radical of \(M_i M_j\). This step evaluates the polynomials at powers of two, independently of where the orbit samples occur.

For \(R=M_0 M_1 M_2 M_3/M_4\), let W count the roots where \(\sum_{i<4}a_i\ne a_4\). The logarithmic derivative of R has a zero of order exactly \(m_0-1\) at zero since the orders of the \(Y_i\) strictly increase. It is a sum of W simple fractions, so
\[
                                W\ge m_0.                      \tag{5}
\]

## 3. A weighted inequality for the degrees

Put
\[
   w=(5,13,21,13,21),\quad \Delta_i=d_i-d_{i-1},\quad
   T=\sum_i w_i m_{i-1}.
\]
We claim that
\[
                       w\cdot e\le \tfrac38 w\cdot\Delta+o(b).  \tag{6}
\]
First count the terminal roots. Those with order at least two cost at most \(2D_4\) in full multiplicity. Those of order one must appear on another label. By (4),
\[
  b\le2D_4+d_0+d_1+q_{24}+q_{34}
      \le d_0+d_1+e_2+e_3+2e_4+o(b).
\]
By (2) this gives
\[
     0.2b\le d_0+0.6d_1-0.4d_3+o(b)\le d_0+0.2d_1+o(b),
     \qquad d_1\ge b/6-o(b).
\]
Consequently
\[
   kT\ge0.63(13d_0+55d_1)
       \ge0.63(2.6b+52.4 b/6)-o(b)=7.14b-o(b).
\]
Write \(r=1-k\). Summing (3) over consecutive labels with weights w yields
\[
 k\big(w\cdot e-\tfrac38 w\cdot\Delta\big)
      \le (0.375r-0.005) w\cdot\Delta-rT .
\]
If the parenthesis on the right is positive, use \(w\cdot\Delta\le21b\). The right side divided by b is then at most
\[
        7.875r-0.105-7.14r/(1-r)+o(1)
        \le 0.735r-7.14r^2-0.105+o(1)<0 .
\]
This proves (6) in either case.

## 4. A five-label inequality, root by root

For the pairs in the following table use weights v.
\[
 \begin{array}{c|rrrrrr}
      ij&12&13&14&23&24&34\\ \hline
      v_{ij}&5&3&5&5&11&5
 \end{array}
\]
Set \(S=\sum v_{ij} E_{ij}-5W\). We have
\[
          S+8d_0+3d_1-3d_2+3d_3-8d_4\ge0 .                    \tag{7}
\]
At a single root write the five orders as \((a,b',c,d,e)\), using these letters locally. Put \(A=a+b'+c+d\), so \(A+e\ge2\). Each pair term in (7) contributes \(v_{ij}(a_i+a_j-1)_+\).

If \(e\ge1\), the three pairs involving the last label together with the signed linear terms contribute exactly
\[
             8A+13e-21 .
\]
This pays the subtraction \(5{\bf1}_{A\ne e}\), since \(A\ge1\) when \(e=1\). The remaining terms are nonnegative.

If \(e=0\), then \(A\ge2\). Before subtracting 5, the contribution is
\[
   8a+3b'-3c+3d
     +13(b'-1)_++21(c-1)_++13(d-1)_+
     +5{\bf1}_{b'c>0}+3{\bf1}_{b'd>0}+5{\bf1}_{cd>0}.
\]
For \(c\ge2\) the c terms alone suffice. For \(c=1\) one other occurrence supplies at least 8, using the corresponding pair if needed. For \(c=0\) two occurrences each contribute at least 3. This proves (7).

On the other hand (4) and (5) give
\[
             S\le w\cdot e-5d_0+o(b).
\]
By (6), substituting into (7) now gives \(0\le-b/8+o(b)\), impossible. This proves the theorem.

## 5. An arithmetic consequence in arbitrary dimension

In the notation of [Fold](FOLD.md), consider five dates with all pairs generic in the plane. The launch may vary with \(\log X=o(N)\). Relabel from zero and take subsequential limits after dividing logs by \(\gamma N\). Write L for the date ratios to N, H for the normalized state log sizes, K for the normalized clocks and \(m_{ij}\) for the negative normalized logs of the real gaps. Put \(L_{-1}=0\), \(\Delta_i=L_i-L_{i-1}\), and let J be the normalized log weight of primes occurring exactly once across the product. Then
\[
 \boxed{\quad
       13J\ge \tfrac18+\tfrac38 w\cdot\Delta
                 -w\cdot H+\sum v_{ij}m_{ij}.\quad}             \tag{8}
\]
Indeed at a prime of total order one the local inequality in §4 loses at most 13. Sum it over the prime valuations with their normalized weights. The arithmetic \(E_{ij}\) are bounded above by \(H_i+H_j-m_{ij}\) by [Torus (2)](../words/TORUS.md). For \(M_i=1-Y_i\), the arithmetic ratio R of §2 satisfies \(v_2(R-1)=A_{n_0}\) by the strictly increasing clock. The one-variable Vojta count of Torus §3 gives \(W\ge K_0=L_0-H_0\) for the support weight of R, ignoring the primes of \(3X\) of negligible total weight. If \(K_0=0\) this is automatic. Substitution proves (8).

In particular, if all the consecutive real gaps have negative log \(o(N)\), then \(H_i\le(1-1/\gamma)\Delta_i\) by Torus (2), including the first label. Thus \(J\ge1/104\), with no assumption on the dimension beyond pair genericity.
