# Omitting one factor by a Wronskian

**Proposed written restriction.** Continue with [Curve4](CURVE4.md). The following cut is effective in a region where the first degree is small. It uses only the polynomial identities, the strict inequalities for degrees, the root matching, and the fact that \(M_0\) is nonsquare. Write \(J_n\) for the sum of the n smallest entries, **with multiplicity**, in
\[
            (r_1m_1+r_2m_2+r_3m_3)_{r\in\mathbb Z_{\ge0}^3}.
\]
For instance if
\[
       3d_2-d_1<b<3d_1,\qquad b\ne4d_1-d_2,
\]
then
\[
 \boxed{\displaystyle J_{21}\le
     10(d_1+d_2)+8b+42(q_{11}+q_{22})+21q_{12}
           +108(q_{01}+q_{02})+87q_{03}.}                       \tag{1}
\]
There is no assumption on the size of b. This is only a necessary condition.

## 1. General inequality

Choose n exponent vectors \(a\) in the union of \(\mathbb Z^3\) and \((\frac12,\frac12,\frac12)+\mathbb Z^3\). Write I and H for their integral and half-integral sets, of sizes u and v. Assume both are nonempty, and that
\[
                 \delta_a=d_1a_1+d_2a_2+b a_3
\]
are distinct within each of the two sets. Put \(l_{ij}=\min_a(a_i+a_j)\), including \(l_{ii}=2\min_a a_i\). Put \(l_i^I=\min_{a\in I}a_i\), and similarly for H. Then
\[
  J_n\le \sum_a\delta_a
     - n\sum_{1\le i\le j\le3}q_{ij}l_{ij}
     + \sum_{i=1}^3 q_{0i}\big(uv-u l_i^I-v l_i^H\big).          \tag{2}
\]

Indeed take the functions \(f_a=\prod_{i=1}^3 M_i^{a_i}\), using the branch with constant coefficient 1 at zero. Within each set they are linearly independent over constants, by their distinct growth orders at infinity. Their union is independent as well. The first set is rational and the second is rational times \(\sqrt{M_0}\), by the polynomial square identity, and \(M_0\) changes sign. Let W be the ordinary Wronskian in the coordinate T, with derivative orders \(0,\ldots,n-1\). It is nonzero. For example, by constant column operations at zero one can arrange distinct initial orders, giving a nonzero initial determinant by Vandermonde. Also \(W^2\) is rational since every column contributes an integral or a half-integral power of \(M_0\). Take orders equal to half the orders of \(W^2\). Their sum on the base projective line is zero.

Put \(c_n=n(n-1)/2\). At infinity the order is at least \(c_n-\sum_a\delta_a\), since each differentiation raises the order by at least 1. At zero the order is at least \(J_n-c_n\). To see this, expand each column in the functions \(\prod_{i=1}^3 (1-M_i)^{r_i}\). Their orders are exactly the listed jet weights. In the multilinear expansion every choice using the same r twice gives zero, so the sum of the chosen weights is at least \(J_n\). Each derivative lowers the order by at most its index. This calculation works in formal series since only finitely many terms matter below any fixed order.

At a finite root, let \(s_{ij}\) be the numbers of matched pairs there. Every column has order at least
\[
                L=\sum_{1\le i\le j\le3}s_{ij}l_{ij}
\]
plus the contribution from pairs with label 0. There is at most one nonloop pair with label 0 because loops were taken first. If there is none, all orders are integers and at least L. By constant operations we can arrange distinct initial orders at least \(L,L+1,\ldots,L+n-1\), so W has order at least \(nL\). If there is one such pair, of type \(0,i\), the columns of I have integer powers starting no earlier than \(L+l_i^I\) and those of H have half-integer powers starting no earlier than \(L+l_i^H\). Apply the same operations separately in the two sets. The lower bound becomes
\[
          nL+u l_i^I+v l_i^H+c_u+c_v-c_n
           =nL+u l_i^I+v l_i^H-uv .
\]
There are no other poles. Summing all the orders proves (2).

## 2. The 21 columns

Take the following functions, with nonnegative i and j.

| Functions | Range | Count |
| --- | --- | --- |
| \(M_1^iM_2^j\) | \(i+j\le3\) | 10 |
| \(M_3 M_1^{i-1}M_2^{j-1}\) | \(1\le i+j\le2\) | 5 |
| \(\sqrt{M_3/(M_1M_2)} M_1^i M_2^j\) | \(i+j\le2\) | 6 |

The hypotheses imply \(d_2<4d_1/3\). Thus the first and third rows each have distinct orders by grouping by total i+j, then using \(d_1<d_2\) within a group. The second row contributes the two values \(b-d_2,b-d_1\), strictly between \(d_2\) and \(2d_1\), and the three values \(b-d_2+d_1,b,b+d_2-d_1\), strictly between \(2d_2\) and \(2d_1+d_2\). The only possible collision with the first row in this latter interval is at \(3d_1\), excluded by hypothesis.

Now \(\sum a=(10,10,8)\), \(l_{11}=l_{22}=-2\), \(l_{12}=-1\), and the other \(l_{ij}\) with \(i,j>0\) are zero. The three minima within the integral set are \((-1,-1,0)\), and those within the half-integral set are \((-1/2,-1/2,1/2)\). Substituting \(u=15\), \(v=6\) in (2) gives (1).
