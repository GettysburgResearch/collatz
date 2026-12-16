# A gap estimate for the four polynomial factors

**Proposed written result.** Use the remaining one-parameter case of [Curve4](CURVE4.md), with its degrees, orders and geometric root matching. The inequalities below apply to arbitrarily large degrees. They give necessary conditions, leaving some configurations open.

Put
\[
 p=\sum_{0\le a\le c<3}q_{ac},\qquad q=q_{33},\qquad
 g=e_3-q,\qquad s_i=d_i-q_{i3},\qquad u_i=2s_i-q_{ii}.
\]
For \(1\le i<3\) and any integer \(k\ge1\) define
\[
 H_i=\max(kd_i-m_3,e_3-d_i),\qquad \rho_i=(k+1)m_i-m_3.
\]
Then whenever \(\rho_i>0\) and \(1\le j\le i\), we have
\[
 \boxed{\displaystyle
    \min(m_j,\rho_i)\le H_i+u_i+p+g+\sum_{a<j}q_{a3}.}           \tag{1}
\]
For every i there is also the test
\[
 \boxed{\displaystyle
    m_0<\rho_i\quad\Longrightarrow\quad
           m_0\le u_i+\max(H_i,p+g).}                           \tag{2}
\]
The proof uses the nonsquare of \(M_0 M_1\) for \(j=2\). This follows from [Distance](../offsets/DISTANCE.md). Indeed a polynomial square over the algebraic closure with constant coefficient 1 is a rational square if its coefficients are rational, by taking its formal square root at zero. Evaluating would make \(C_{n_0}C_{n_1}\) a square up to a power of 3. For \(j=1\) only the change of sign of \(M_0\) is required. The proof of (2) uses neither arithmetic input.

## 1. A sparse terminal derivative

All polynomials live over the algebraic closure. Express the matching by polynomials of constant coefficient 1,
\[
   M_a=L_a^2\prod_{c\ne a}D_{ac},\qquad D_{ac}=D_{ca},\quad
   \deg L_a=q_{aa},\qquad \deg D_{ac}=q_{ac}.
\]
Repeated occurrences are included. In particular
\[
     M_3 R^2 = M_0 M_1 M_2 L_3^2,\qquad
     R=\prod_{a<3}L_a\prod_{a<c<3}D_{ac},\qquad \deg R=p.
\]
The polynomial \(E=T^{1-m_3}M_3'\) has degree \(e_3\) and nonzero constant coefficient. At a root of multiplicity a in \(M_3\) the derivative has order \(a-1\ge\lfloor a/2\rfloor\). Hence
\[
                        E=L_3 B,\qquad \deg B=g.
\]

Fix i and k. Write \(M_i=S D_{i3}\), so \(\deg S=s_i\), and put \(f=1-M_i\), \(r=\min(km_i,m_3)\). The difference \(M_3-(1-f^k)\) is divisible by both \(D_{i3}\) and \(T^r\). Thus
\[
        M_3=1-f^k+D_{i3}T^r Q,\qquad
        \deg Q\le\max(b,kd_i)-q_{i3}-r.
\]
Use degree minus infinity for zero. Put \(h=m_i+r-m_3=\min(m_i,\rho_i)\). We can assume \(h>0\) for both tests. With \(F=T^{-m_3}(M_3-1)\), the equation becomes
\[
   S F=V-T^{r-m_3} fQ,\qquad
   V=T^{-m_3}(-Sf^k+T^r Q).
\]
The subtracted term has order at least h. Thus V is a polynomial, and \(\deg V\le H_i+s_i\). In the following congruences the modulus is \(T^h\). Applying \(m_3+T\,d/dT\) to \(F\equiv V/S\) gives
\[
       S^2 E\equiv(m_3 S-TS')V+TSV'.
\]
Let \(W=S^2/L_i\), a polynomial of degree \(u_i\). The right hand side is divisible by \(L_i\) since both S and \(S'\) are. It follows that
\[
            W E\equiv J,\qquad \deg J\le H_i+u_i,                \tag{3}
\]
where J is a polynomial with nonzero constant coefficient. Every root of W is a root of R.

## 2. Counting zeros after approximation

Since \(m_0<m_1<m_2<m_3\), the relation involving \(L_3^2\) implies that \(L_3-R\) has order exactly \(m_0\) at zero. The sum \(L_3+R\) has constant coefficient 2. Therefore if \(m_0<h\), then \(J-WBR\) has order exactly \(m_0\). By the degree bound and \(m_i>m_0\), this proves (2).

For (1), take \(1\le j\le i\). The rational function
\[
          U=\frac{J^2\prod_{a<j}M_a}{(W B R)^2}
\]
differs from 1 to order at least \(\min(m_j,h)=\min(m_j,\rho_i)\). In fact (3) replaces U by \(M_3/\prod_{j\le a<3}M_a\) to precision h. By the nonsquare property U is nonconstant. The logarithmic derivative \(U'/U\) has only simple finite poles, at roots of \(J,B,R\) and of \(D_{a3}\) for \(a<j\). This lists every possible pole since W is supported on R. Its numerator degree in lowest terms is strictly below the number of possible poles. Its order at zero is at least \(\min(m_j,h)-1\). Counting the poles proves (1) for \(h>0\).
