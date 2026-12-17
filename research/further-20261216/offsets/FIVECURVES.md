# Five offsets on polynomial curves, with arbitrary exponents

**Proposed written result.** Assume the inputs for [Coefficients](../words/COEFFICIENTS.md) and the rational-point Vojta inequality of [Triples](TRIPLES.md). Consider sequences of five dates on a fixed positive odd trajectory of distinct states, with all dates comparable to the terminal date N, tending to infinity and their five normalized coordinates generic on an irreducible curve. Suppose some prime p and five nonzero coefficients in \(\mathbb F_p\) give
\[
 \sum_{q:\,\sum_{i=0}^4 B_i v_q(C_{n_i})\ne 0\bmod p}\log_2 q=o(N)
                  \qquad(0<n_0<n_1<n_2<n_3<n_4=N).              \tag{1}
\]
The prime p and the coefficients may vary with the tuple.

**Only finitely many launches X can admit such a sequence.** There is no numerical cutoff. All inequalities are checked below by hand. It leaves open the case of a two-dimensional locus. The higher-dimensional argument of [Fold](FOLD.md) is separate.

## 1. The curve and the clock

Write \(Y_i(T)=P_i(T)/X\) for the polynomial parametrization given by Triples §3, and \(M_i=1-Y_i\). Use
\[
 d_i=\deg Y_i,\qquad m_i=\operatorname{ord}_0 Y_i,\qquad
 e_i=d_i-m_i,\qquad b=d_4.
\]
The argument for integral points in Triples §3 works unchanged for five coordinates. As in [Curve4 §1](../words/CURVE4.md) there is a real \(\tau\) such that \(Y_i(\tau)=\xi_X/X>1\) for every i. The \(m_i\) are strictly increasing and the \(d_i\) nondecreasing, by Coefficients §2. Set \(d_{-1}=0\).

The argument of Coefficients §1, forming the product of the distinct irreducibles with surviving weighted order and counting on the parameter line, applies with any fixed number of labels. It shows that on the curve we must have, for some p and nonzero coefficients,
\[
          \sum_i B_i\operatorname{ord}_z M_i=0\pmod p             \tag{2}
\]
at every geometric root z. Indeed a nonempty surviving polynomial of degree f would require \(f\gamma/2\le\gamma-1\) with \(\gamma=\log_2 3\). If \(p=2\), (2) says the product of the five \(M_i\) is a square up to a constant. This is impossible since it has opposite signs at 0 and \(\tau\). Thus \(p\ge3\).

We need the following strengthening of the clock estimate:
\[
                    e_j\le \frac25(d_j-d_i)\qquad(-1\le i<j).   \tag{3}
\]
For \(i=-1\) use \(m_j\ge d_j/\gamma\). Otherwise put \(k=\theta/\gamma\) in Coefficients (5)–(6), \(a=0.63<1/\gamma\) and \(x=d_i/d_j\). We have \(a\le k\le1\), \(k m_i\ge a d_i\), and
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
Indeed \(u\ge-0.27\), so the first two terms are at least \(0.728u^2\) and the resulting quadratic has negative discriminant. This proves (3).

## 2. The joint root budget

Suppose infinitely many distinct launches admit (1), and take one curve from each. For each pair of labels the corresponding plane image curves can be assumed pairwise distinct after passing to a subsequence. To see this, if a fixed plane image occurred infinitely often, its intersection with the diagonal would be finite, since the two labels have different orders. Thus only finitely many common values \(\xi_X/X\) could occur there, giving only finitely many launches by [Uniform §4](UNIFORM.md). We can therefore restrict successively for the ten pairs.

At a geometric root write \(a_i=\operatorname{ord}_z M_i\). Put
\[
     D_i=\sum_z(a_i-1)_+,\qquad
     q_{ij}=\sum_z {\bf1}_{a_i a_j>0},\qquad
     E_{ij}=D_i+D_j+q_{ij}.
\]
By the derivative degree after removing the zero of order \(m_i-1\) at zero we have \(D_i\le e_i\). By [Uniform §2](UNIFORM.md) applied with both target polynomials \(1-T\),
\[
                         E_{ij}\le e_i+e_j+o(b) .                \tag{4}
\]
Here \(E_{ij}\) is precisely the loss of degree upon taking the polynomial radical of \(M_i M_j\). This step uses the shifted argument at powers of two, independent of where the orbit samples occur.

## 3. Every earlier coefficient must be opposite to the terminal one

Let \(I=\{i<4:B_i=-B_4\}\). Suppose \(|I|\le3\). Give each label of I weight 1. If exactly one earlier label is outside I give it weight zero. If at least two are outside I give each of these weight \(1/2\). Write \(w_i\) for these weights, so that \(\sum w_i\le3\).

At a root with \(a_4=1\) and all earlier orders at most one, (2) forces either an earlier label of I to be present or at least two earlier labels outside I. At every other root a repeated earlier order or twice the terminal excess pays for the terminal order. Thus, writing \(D'=\sum_{i<4}D_i\), we get
\[
              b\le2D_4+D'+\sum_{i<4}w_i q_{i4}.                \tag{5}
\]
Put \(x=d_3/b\). From (4), (3), and \(D_i\le e_i\), the right hand side is at most
\[
       2D_4+\sum_{i<4}e_i+3(e_4-D_4)+o(b)
            \le (1.2-0.8x)b-D_4+o(b).
\]
Hence \(D_4/b\le0.2-0.8x+o(1)\) and \(x\le1/4+o(1)\). But (5) also gives, since \(q_{i4}\le d_i\) and \(D'\le0.4d_3\),
\[
          1\le 2D_4/b+0.4x+3x\le0.4+1.8x+o(1)\le0.85+o(1).
\]
This excludes the case under consideration along any infinite subsequence.

## 4. The last coefficient pattern

We now have \(B_0=B_1=B_2=B_3=-B_4\). At each root write the five orders as \((a,b',c,d,e)\) and put \(A=a+b'+c+d\), using these symbols locally. Then \(A=e\) or \(|A-e|\ge3\) by (2). Set
\[
             R=\frac{M_0 M_1 M_2 M_3}{M_4},
             \qquad W=\sum_z {\bf1}_{A\ne e}.
\]
The logarithmic derivative of R has a zero of order exactly \(m_0-1\) at zero, since the orders of the \(Y_i\) strictly increase. It is a sum of W simple fractions. Thus \(W\ge m_0\).

Consider the expression
\[
 \begin{aligned}
    &8(E_{14}-e_1-e_4)+(D_2-e_2)+20(E_{23}-e_2-e_3)\\
    &\qquad+32(E_{24}-e_2-e_4)+18(E_{34}-e_3-e_4)+38(m_0-W).
 \end{aligned}                                                  \tag{6}
\]
It is at most \(o(b)\). We show it is at least \(14b/5\). Use \(e_i\le 2(d_i-d_{i-1})/5\) and \(m_0\ge3d_0/5\), replacing each with the indicated bound in (6). Substitute \(d_i=\sum_z a_i\). After subtracting \(14b/5\), the contribution at a root is
\[
 \begin{aligned}
 &26a+18b'-6c+8d-26e
    +8(b'-1)_++53(c-1)_++38(d-1)_++58(e-1)_+\\
 &\quad+8{\bf1}_{b'e>0}+20{\bf1}_{cd>0}
        +32{\bf1}_{ce>0}+18{\bf1}_{de>0}
        -38{\bf1}_{A\ne e}.                                    \tag{7}
 \end{aligned}
\]
If \(e\ge1\), this is at least \(26A+32e-58-38{\bf1}_{A\ne e}\), nonnegative both for \(A=e\) and for \(|A-e|\ge3\).

For \(e=0\) we need the positive terms, including the signed linear terms, to give at least 38 before the last subtraction. We have \(A\ge3\). At \(c\ge2\), the c contribution alone is at least 41. When \(c=0\), each of the a, \(b'\), d contributions is at least 18 per occurrence except for the first occurrence of d, which contributes 8. This gives at least 44. When \(c=1,d\ge1\), their first occurrences together contribute 22, and the third occurrence contributes at least 18. Finally if \(c=1,d=0\), the a and \(b'\) terms contribute at least 44 for two occurrences, enough after subtracting 6. Thus (7) is nonnegative.

This contradiction proves that only finitely many launches admit (1).
