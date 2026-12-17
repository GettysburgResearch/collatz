# Four square factors force separated dates and a large terminal state

**Proposed written theorem.** Assume the inputs of [Mixed](../offsets/MIXED.md) and [Curve4](../words/CURVE4.md). Write \(x_n\) for the odd state at date n, \(C_n\) for the prefix offset, and \(\operatorname{sf}\) for the product of primes of odd valuation. Fix a positive odd launch X. There is a constant \(\delta_X>0\) such that for \(n_0<n_1<n_2<n_3=N\), all positive and with N sufficiently large,
\[
          \log_2\operatorname{sf}\!\left(\prod_{i=0}^3 C_{n_i}\right)
                                  \ \ge\ \delta_X N                 \tag{1}
\]
if at least one of the inequalities below is satisfied
\[
 \boxed{\quad n_0\ge N/4,\qquad
      n_1\notin(N/12,N/2),\qquad n_2\notin(N/8,2N/3),\qquad
                           x_N\le 3^{N/8}.\quad}                   \tag{2}
\]
In particular a four-date product with all dates in the last three quarters obeys (1), as does any four-date product whose last two dates are both in the last third.

We use the rational polynomials \(f_i=P_i/X\) of Curve4 and write
\(M_i=1-f_i\), \(d_i=\deg f_i\), \(m_i=\operatorname{ord}_0 f_i\), \(e_i=d_i-m_i\). A sequence violating (1) with log squarefree part \(o(N)\) gives, on a subsequence, a curve on which the product of the \(M_i\) is a polynomial square, by Mixed and Curve4. Use the pairing there. We prove that every such curve satisfies
\[
 \begin{gathered}
    d_0<d_3/4,\qquad d_3/12<d_1<d_3/2,\qquad
          d_3/8<d_2<2d_3/3,\qquad m_3<7d_3/8,\\
           q_{13}>d_1/4,\qquad q_{23}>d_2/3,\qquad q_{33}>d_3/8 .
                                                                    \tag{3}
 \end{gathered}
\]
This suffices. In Curve4, \(\gamma=\log_2 3\), \(n_i/N\to d_i/d_3\) and \(A_N/N\to\theta m_3/d_3\), with \(\theta\le\gamma\). Since \(2^{A_N}x_N/3^N\) tends to a positive real limit, (3) gives
\[
              \lim \frac{\log_2 x_N}{N}
                  =\gamma-\theta m_3/d_3>\gamma/8.
\]
These strict limits preclude (2). Extracting a sequence with the quotient in (1) tending to zero would be possible if no uniform constant existed.

The remaining proof concerns the polynomial square. It applies at arbitrary degrees, with no condition on the denominator of the first 2-adic slope. [Gauss](GAUSS.md) separately excludes odd denominators.

## 1. Characteristic-zero inequalities

At each geometric root pair the occurrences belonging to each label among themselves as far as possible, then pair the remaining occurrences. Write the result using constant-term-one polynomials
\[
 M_i=L_i^2\prod_{j\ne i}D_{ij},\qquad D_{ij}=D_{ji},\qquad
            \deg L_i=q_{ii},\qquad \deg D_{ij}=q_{ij}.
\]
Thus \(d_i=2q_{ii}+\sum_{j\ne i}q_{ij}\). No coprimality is needed. We use rows F, E, O, D, C, Q, P and W of [Odd](ODD.md) with these pairs as the atoms. The proofs there of the inequalities used here work for these atoms. In particular the logarithmic derivative for an integer vector v has a pole at a root only if some atom w there has \(v\cdot w\ne0\). The rows W for individual coordinates give \(q_{ii}\le e_i\). The rows S express strict growth \(0<d_0<d_1<d_2<d_3\).

We use \(d_i<2m_i\), \(d_i<m_{i+1}\), and \(e_j\le 2(d_j-d_i)/5\) for \(i<j\), as in [FiveCurves §1](../offsets/FIVECURVES.md). For the case with only label 3 active below, also split the relaxed clock \(z=200\theta\) into the intervals \([200,300]\) and \([300,317]\). As in Curve4, replace \(\gamma\) by \(317/200\) preserving \((\theta-1)/(\gamma-1)\). The clock inequalities in either interval \([a,b]\) imply
\[
 \begin{aligned}
  200d_i&\le b m_i,\qquad
  200(d_j-d_i)\le b(m_j-m_i),\\
  117(d_j-d_i)&\ge
    \min_{z\in\{a,b\}}\{z e_j+(317-z)(m_i+q_{ij})\}\quad(i<j).
 \end{aligned}                                                   \tag{4}
\]
These are T and J in the verifier.

For G use the following version of [Cube (10)](CUBE.md). For \(k\ge1\) and \(km_i<m_j\),
\[
 2q_{ij}+q_{ii}\le
        d_i+e_i+\max(kd_i,d_j)-\min((k+1)m_i,m_j).             \tag{5}
\]
Indeed take \(D=D_{ij}\), \(L=M_i/D\) in that proof. The same divisibility and order argument applies. The polynomial L contains \(L_i^2\), so it has at most \(d_i-q_{ij}-q_{ii}\) distinct roots, accounting for the improvement in the count of poles.

## 2. Pairing on the first 2-adic circle

Take \(v_2(2)=1\), let \(\lambda=\max_{i,n:c_{in}\ne0}-v_2(c_{in})/n\) for \(c_{in}=[T^n] f_i\), and write \(\lambda=a/b\) in lowest terms with \(b>0\). Scale by \(C=2^\lambda\) in a finite extension containing the roots and set \(F_i=f_i(CT)\). All these polynomials are integral for the Gauss valuation, and at least one has a unit coefficient. Use bars for reduction modulo positive valuation after scaling. Write \(\prod_i(1-F_i)=S^2\) with \(S(0)=1\). Then S is integral by the Gauss valuation, and its coefficients at exponent n are rational multiples of \(C^n\) by formal expansion.

More strongly there are polynomials \(G_i\) integral for this valuation and with coefficients at exponent n rational multiples of \(C^n\), such that \(F_i-G_i^2\) has valuation at least 1. To see this work modulo the ideal of valuation at least 1, a ring of characteristic two. Inspect the coefficient of \(\prod_i(1-F_i)=S^2\) at each exponent in increasing order. There is at most one new coefficient from the disjoint blocks \([m_i,d_i]\). All other contributions from positive degrees use earlier coefficients. Inductively these individual monomials are squares, hence so are sums and products of them. The right side at that degree is also the square of an individual monomial or zero. This proves the assertion with the prescribed coefficients. In particular \(\bar F_i=g_i^2\) with \(g_i=\bar G_i\), and **every exponent in \(g_i\) is divisible by b**.

Call i active when \(g_i\ne0\) and put \(r_i=\operatorname{ord}_0g_i,\ s_i=\deg g_i\) for such i. Use \(r_i=s_i=0\) for inactive labels. Each scaled factor with constant term 1 has only roots of absolute value at least 1. Reduction keeps the degree contributed by those of absolute value exactly 1. Let \(y_{ij}\) count the pairs on this circle, using \(i=j\) for loops. They have only active endpoints. Hence
\[
  0\le y_{ij}\le q_{ij},\quad
  2s_i=2y_{ii}+\sum_{j\ne i}y_{ij},\quad
  m_i\le2r_i\le2s_i\le d_i\quad(i\text{ active}).               \tag{6}
\]
Since \(\bar S=\prod_i(1+g_i)\), the least active index j gives \(\operatorname{ord}_0(\bar S-1)=r_j\). Before reduction this order is \(m_0\), so \(r_j\ge m_0\). In particular 0 is inactive. These are the minimum, maximum and first rows.

Partition the active labels into P and Q, with j in P. Let \(w(P)\) count the pairs on this circle with both endpoints in P, including loops, and likewise for Q. The ratio
\[
                 \prod_{i\in P}(1+g_i)\Big/\prod_{i\in Q}(1+g_i)
\]
is the quotient of two polynomials of degrees \(w(P),w(Q)\) with constant term 1. Indeed square the ratio and cancel the crossing factors in the reduced pair decomposition. The ratio minus one has order \(r_j\), giving the height row
\[
                           r_j\le\max(w(P),w(Q)).                \tag{7}
\]

## 3. Dyadic support of the first coefficients

Every exponent \(N'\) of any \(g_i\) with \(N'<m_1\) satisfies
\[
       N'=2^k n,\qquad m_0\le n\le d_0,\qquad
                       N'\lambda\equiv-1\pmod {2^k}              \tag{8}
\]
for some integer \(k\ge0\). In particular \(N'\le d_0\) or \(N'\ge2m_0\), giving row Y for the endpoints \(r_i,s_i\). If \(d_0<N'<m_1\), then \(N'/b\) is odd.

Indeed, for degrees below \(m_1\) the formal expansion of S at zero is that of \((1-F_0)^{1/2}\). Let \(v_n=v_2([T^n] F_0)\) for each nonzero coefficient. In the binomial expansion the term with multiplicities \(l_n\) has valuation
\[
             \sum_n \bigl(l_n(v_n-1)-v_2(l_n!)\bigr).
\]
This follows by multiplying the binomial coefficient by the multinomial coefficient, since the successive half-integer factors have valuation \(-1\). As \(v_2(l!)\) is l minus the binary digit sum of l, the degree and valuation are additive over the contributions from the individual binary digits of the \(l_n\). A single digit \(2^k\) in position n gives
\[
             \text{degree }2^k n,\qquad
             \text{valuation }1+2^k(v_n-2).                     \tag{9}
\]

The intervals \(2^k[m_0,d_0]\) are disjoint because \(d_0<2m_0\). Hence at each positive degree there is at most one single-digit term. Each such term below \(m_1\) has nonnegative valuation. Otherwise take the first negative one. Every other contribution at that degree uses only digits at smaller degrees, so integrality of S would fail.

If a single-digit term below \(m_1\) has valuation zero, the first such term is the first surviving positive exponent of \(\bar S\), by the same argument. This exponent is at least \(m_1/2\), by (6). Thus below \(m_1\) every term with more than one digit has positive valuation. Now \(\bar S=\prod(1+g_i)\) and each positive exponent below \(m_1\) from a \(g_i\) occurs without cancellation in that product, by (6) and the disjoint blocks. Formula (9) forces \(v_n=2-2^{-k}\). Since \(v_n-n\lambda\) is integral, (8) follows.

## 4. Common roots after reduction

For active \(i<j\) put \(z=\deg\gcd(1+g_i,1+g_j)\). Then \(2z\ge y_{ij}\) by reducing the pair decomposition. For coprime positive u and v we have
\[
       z\le\max(us_i,vs_j)-\min(ur_i,vr_j)                      \tag{10}
\]
unless \(g_i^u=g_j^v\). Indeed the difference is divisible by the gcd and has the indicated bounds at zero and infinity. In the exceptional equality one has
\[
              ur_i=vr_j,\qquad us_i=vs_j,\qquad vz=s_i.        \tag{11}
\]
Over the algebraic closure the equality gives \(g_i=H^v,\ g_j=H^u\) by unique factorization and coprimality, including the constants by Bézout. The gcd of \(1+H^v\) and \(1+H^u\) is \(1+H\) up to a unit, by the Euclidean algorithm in characteristic two. These alternatives give rows L. For \(u=v=1\) equality of the two polynomials is excluded by the disjoint supports.

In the variable \(Z=T^b\), the equality in (11) comes from the same power decomposition in Z. If u is even, every exponent of \(g_j\) in Z is even. If v is even the same holds for \(g_i\). This is impossible if either endpoint of the corresponding support in T is strictly between \(d_0\) and \(m_1\), by (8). These are rows N.

We also have row R,
\[
  \left.
   \begin{array}{c}
     d_0<r_i,\quad s_i<m_1,\\
                      (u+1)r_i<vr_j
   \end{array}
  \right\}
 \quad\Longrightarrow\quad
         (u+1)r_i+2z\le s_i+\max(us_i,vs_j).                   \tag{12}
\]
Work in Z. Write \(t=r_i/b\), which is odd by (8), and \(g_i=Z^t A\). Every exponent of \(g_i\) in Z is odd by (8), so \(A'=0\). Let D be the gcd above in Z and write
\[
     1+g_i=D L,\qquad
      g_i^u+g_j^v=Z^{ut}D Q,\qquad
       U=\frac{Q}{L A^u}=\frac{1+g_j^v/g_i^u}{1+g_i}.
\]
By the strict order inequality, \(U-1\) has order exactly t. Hence the logarithmic derivative of U has order \(t-1\) at zero, since t is odd. Its only possible finite poles are simple poles at roots of Q and L, and it vanishes at infinity. Therefore
\[
        t\le \deg_Z L+\deg_Z Q
            \le (s_i-z+\max(us_i,vs_j)-ur_i-z)/b .
\]
This proves (12).

## 5. Exact replay

[check_band.py](check_band.py) and [band_weights.json](band_weights.json) use only Python integers. Run with assertions enabled, keeping [check_odd.py](check_odd.py) and [check_cube.py](check_cube.py) alongside. The seven nonempty active sets have masks \(\sum 2^i\) from 2 to 14 in steps of two. The verifier eliminates masks 2, 4, 6 and 8 outright, using (4) in two intervals for mask 8. For each remaining mask it eliminates each of
\[
 4d_0\ge d_3,\quad 2d_1\ge d_3,\quad 8d_2\le d_3,\quad
 12d_1\le d_3,\quad 8q_{33}\le d_3,\quad
               4q_{13}\le d_1,\quad 3q_{23}\le d_2 .
\]
In particular \(e_3\ge q_{33}>d_3/8\), giving the upper bound on \(m_3\). If \(d_2\ge 2d_3/3\), then \(m_2\ge200d_2/317>d_3-d_2\). Thus row C for 2 and 3 forces \(317 e_3\le117(d_3-d_2)\le39d_3\), impossible. This finishes (3).

The nonnegative variables are \(q_{ij}-y_{ij}\), the \(y_{ij}\) for pairs with both labels active, all \(m_i\), and \(2r_i\) for active i. A column sets its variable to one and the others to zero. The code uses twice the orders and degrees in (6)–(12), replacing \(2z\) by its lower bound \(y_{ij}\) where applicable. Each row requires some listed linear form to be nonpositive. The single-entry rows S are strict. The verifier from Cube checks each branch and each positive integer combination at the leaves. For all 26 cases the 379 leaf sums have nonnegative coefficients in every column while using a strict row. This is the required contradiction.

The argument leaves open the possibility of a curve satisfying all of (3).
