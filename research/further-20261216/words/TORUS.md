# A prime occurring once across four offsets with generic terminal pairs

**Proposed written theorem.** Assume rational abc and the rational-point
Vojta inequality of [Triples](../offsets/TRIPLES.md). Use its notation, writing
\(Z_n=2^{A_n}x_n/3^n=X+C_n/3^n\). Fix a positive odd launch X
whose odd states are distinct, and consider four dates
\(0<n_1<n_2<n_3<n_4=N\to\infty\).
If each of the three pairs \((Z_{n_i},Z_N)\) eventually avoids the zero
set of each fixed nonzero rational polynomial in two variables, then
\[
     \boxed{\displaystyle
       \liminf\frac1N\sum_{q\text{ prime}:\,\sum_i v_q(C_{n_i})=1}
                               \log_2 q\ >\ 0.}                 \tag{1}
\]
The single occurrence may be in any of the four offsets.
In particular this excludes small support for any exponent relation
modulo a prime with all four coefficients nonzero. The three earlier
coordinates may be algebraically dependent. The [quantitative version](../offsets/DIAGONAL.md#3-from-pair-costs-to-a-prime-occurring-once) permits a positive weight of primes occurring once. The starting threshold remains ineffective.

## 1. Three pair bounds

Suppose the weight in (1) is zero along a subsequence. Here and below
weights are limits of binary logs divided by \(H_*=\gamma N\), where
\(\gamma=\log_2 3\), taking subsequences as necessary. Use
\[
  Y_i=Z_{n_i}/X,\quad f_i=Y_i-1,\quad
  d=3691/10000>1-1/\gamma,\quad \alpha=1-d,\quad \Delta=3d-1.
\]
The \(f_i\) increase to the same strictly positive finite limit since
\(n_1\to\infty\), by [Regular §2](../offsets/REGULAR.md).
Put
\[
 L_i=\lim n_i/N=\operatorname{wt} C_{n_i},\quad
 K_i=\lim A_{n_i}/H_*,\quad H_i=L_i-K_i,\quad
 m_{ij}=\operatorname{wt}(Y_j-Y_i)^{-1}\quad (i<j).
\]
We write \(M=m_{14}=\min(m_{13},m_{34})\). We use
\[
 \begin{aligned}
 &L_4=1,\quad \tau_i:=K_i-\alpha L_i=d L_i-H_i\ge0,\qquad
   m_{ij}\ge H_j-d(L_j-L_i),\\
 &\operatorname{wt}\gcd(C_{n_i},C_{n_j})\le L_j-K_i-m_{ij}
                      \le L_j-L_i+\tau_j,\\
 &E_i:=\operatorname{wt}\big(C_{n_i} C_N/
       \operatorname{rad}(C_{n_i} C_N)\big)
       \le H_i+H_4-m_{i4}\le d-\tau_i \quad(i=1,2,3).            \tag{2}
 \end{aligned}
\]
For the first line use \(x_{t+1}+1\le(3/2)(x_t+1)\). The
gap is a sum of at most N positive
terms \((Z_t/X)/(3x_t)\), with \(Z_t/X\) bounded and
\(x_t+1\ge(x_{n_j}+1)(2/3)^{n_j-t}\) throughout the interval.
For the second line the gcd divides
\(3^{n_j}X(Y_j-Y_i)/2^{A_{n_i}}\) by offset composition, since the
offsets are odd. The last line applies the forest argument of
Triples §2 to each generic pair separately. In its displayed estimate
immediately before telescoping, the final state contributes \(H_4\),
the earlier state \(H_i\), and the real gap \(-m_{i4}\). Put
\(s_i=d-E_i\ge\tau_i\) and \(S=s_1+s_2+s_3\).

## 2. Counting primes

At a prime q set \(a_i=v_q(C_{n_i})\) for \(i\le3\),
\(b=v_q(C_N)\), \(A=a_1+a_2+a_3\). Define
\[
  c_i=(a_i+b-1)_+,\qquad
  \sigma=c_1+c_2+c_3-b=
  \begin{cases}
     A+2b-3 & b\ge1,\\
     \sum_{i=1}^3(a_i-1)_+ & b=0.
  \end{cases}                                                  \tag{3}
\]
Here \(c_i\) is the multiplicity charged in \(E_i\).
The case \(A+b=1\) costs zero weight by hypothesis, hence we can
drop such primes in all sums. We always have
\(\sigma\ge(b-1)_+\) on the remaining primes. Define
\[
 D=\operatorname{wt}(C_N/\operatorname{rad} C_N),\quad
 G=\sum_i E_i-1=\Delta-S,\quad J=G-D .
\]
Thus G is the total weight with multiplicities \(\sigma\), while
\(J\ge0\) counts the excess over \((b-1)_+\).
In particular primes with \(b\le1\) and \(\sigma>0\) together have
weight at most J.

Among primes with \(b=0\), \(A>0\), \(\sigma=0\), write
\(t_{12},t_{13},t_{23}\) for the weights with precisely the indicated
two indices present, and \(t_0\) for the weight with all three present.
The orders are all one on the indices present. Put
\[
            T=t_{12}+t_{13}+t_{23}+t_0 .
\]
Let \(u_i\le J\) be the weight of the primes with
\(b=0,a_i>0,\sigma>0\).
For \(\{i,j,l\}=\{1,2,3\}\), direct counting gives
\[
 \begin{aligned}
       L_i&=d-s_i-D+T-t_{jl}+u_i,\\
       t_{ij}+t_0&\le L_j-L_i+\tau_j\qquad (i<j).               \tag{4}
 \end{aligned}
\]
For the first equality, \(c_i-(b-1)_+=a_i\) at \(b\ge1\) and
\(c_i=(a_i-1)_+\) at \(b=0\). The second follows from the gcd
bound (2).

## 3. Two monomials and one new pair

For nonzero rational numbers, write \(W(g_1,\ldots,g_r)\) for the
limiting weight of the primes at which some \(g_j\) has nonzero
order. Define
\[
                R=\frac{f_1 f_2 f_3}{f_4},\qquad
                Q=\frac{f_1 f_2}{f_3 f_4}.
\]
We claim
\[
 \begin{aligned}
        K_1&\le W(R)\le T+G,\\
        K_1+M&\le W(Q)\le d-s_3+t_{12}+t_0+J,\\
        K_i+K_l+M&\le W(R,f_i)\le d-s_i+T+J                     \tag{5}
 \end{aligned}
\]
where the last line holds for at least one \(i\in\{1,2,3\}\), with
\(l=\min(\{1,2,3\}\setminus\{i\})\).

For the upper bounds, ignore the fixed primes dividing \(3X\).
If \(b=1,A=1\), the order of R is zero. For Q only the case
\(a_3=1\) contributes, counted by \(c_3\). For \((R,f_i)\) only
\(a_i=1\) contributes, counted by \(c_i\). When \(b\ge2\), each
\(c_i\) and \(\sigma\) is at least one. At \(b\le1\) and
\(\sigma>0\) charge J, or G for the first line. Of the primes in T,
only those counted by \(t_{12},t_0\) can contribute to Q.
These observations give the three upper bounds.

For the first two lower bounds, \(v_2(Y_i)=A_{n_i}\) are positive
and strictly increasing. Thus
\(v_2(R-1)=v_2(Q-1)=A_{n_1}\) exactly, by expansion at two. Also
\(|Q-1|\ll Y_4-Y_1\) at infinity. For either ratio \(U/V\) in lowest
terms use rational abc on \(U-V\) and
\[
      \operatorname{rad}(|U-V|)
                  \le 2V\,|U/V-1|\,2^{-A_{n_1}} .
\]
The heights are \(O_X(N)\), so the arbitrarily small loss disappears
in the limit.

For the last line, restrict to a sequence generic on an irreducible
locus as in Triples §1. The function R is nonconstant by its exact
order of approach to 1 at two. At least one pair \((R,f_i)\),
\(i\le3\), is generic in the plane. Otherwise all three earlier
coordinates are algebraic over \(\mathbb Q(R)\), and then so is
\(f_4=f_1 f_2 f_3/R\), contrary to genericity of the terminal pairs.

For that i, consider the generic pair
\[
                       u=-f_i,\qquad v=-R/f_i .
\]
Its two coordinates tend to 1 at two, with respective orders of
\(u-1,v-1\) equal to \(A_{n_i},A_{n_l}\), again by strict increase.
At infinity they tend to the same nonzero finite number, with
\(|u-v|\ll Y_4-Y_1\). The joint weight of their prime divisors
in numerators and denominators equals \(W(R,f_i)\).

Here is the geometric count for this pair, allowing denominators
away from two and three. On the product of two projective lines take
the reduced boundary at \(0,1,\infty\) on both lines and the diagonal.
Use a fixed resolution and the rational-point Vojta inequality as
in Triples §2. In the frame \((du/u)\wedge(dv/v)\), the logarithmic
wedges from \(u,v,u-1,v-1,u-v\) include the coefficients
\[
         1,\qquad \frac{uv}{(u-1)(v-1)},\qquad
         \frac{u}{u-1},\qquad \frac{v}{v-1},\qquad
         \pm\frac{v}{u-v}
\]
up to signs. Their projective height is bounded above by the
log canonical height plus \(O(1)\), by the same sections argument.
The constant coefficient 1 prevents any negative local contribution.
At two the second coefficient contributes at least \(K_i+K_l\)
in weight, and at infinity the last contributes at least M.
Outside a fixed finite set of places the truncated count charges
one copy for any boundary contact. At a prime with both coordinates
units, a contact occurs only at \(u=1,v=1\) or the diagonal in
reduction, meaning at least one of these three equalities holds.
One of the last three coefficients pays the charge in full.
Every other charged prime is counted in \(W(R,f_i)\).
This proves the last lower bound in (5).

## 4. If \(M=m_{13}\)

Now \(K_1+M\ge L_1-s_3\) by (2). The second line of (5) and
the expression for \(L_1\) in (4) give
\[
          t_{13}+u_1\le s_1+G .
\]
The gcd bound on the pair 2,3 therefore implies
\[
 t_{23}\le L_3-L_2+\tau_3
          \le s_2+t_{13}+u_3\le \Delta-s_3+J.                  \tag{6}
\]
For whichever i gives the last line of (5), we have
\(K_i+K_l\ge K_1+\alpha L_2\).
Thus by (4)
\[
      \alpha L_2\le d+T+J-L_1+s_3\le t_{23}+G+s_1+s_3 .
\]
Using \(L_2\ge d-s_2-D+t_{23}\) and then (6),
\[
 \begin{aligned}
     \alpha d&\le d t_{23}+G+s_1+s_3+\alpha(s_2+D)\\
              &\le d\Delta+G+s_1+\alpha(s_2+s_3+D)+dJ
                  \le 2\Delta .
 \end{aligned}
\]
Here \(G+s_1\le\Delta\), \(S+D+J=\Delta\) and \(d<\alpha\).
This is impossible for the stated d.

## 5. If \(M=m_{34}\)

In this case \(m_{i4}=M\) for all three i. Put
\(x=L_2-L_1\), \(y=L_3-L_2\). The last line of (2) and
\(H_4-M\le d(1-L_3)\) yield
\[
     d(x+y)\le s_1,\qquad dy\le s_2-\tau_2.                    \tag{7}
\]
We also have
\[
 \begin{aligned}
       t_{12}&\le x+\tau_2,\qquad t_{23}+t_0\le y+s_3,\\
       2t_{12}&\le s_1+\tau_2+u_3-u_1,\\
       t_{13}&=y+s_3-s_2+t_{12}+u_2-u_3 .                      \tag{8}
 \end{aligned}
\]
For the middle inequality add the consecutive gcd bounds (4),
then substitute \(x+y=s_1-s_3+t_{23}-t_{12}+u_3-u_1\).
The last identity follows from (4).

By the first line of (5) we have \(\alpha L_1\le T+G\).
Using (4), followed by the first and last lines of (8), gives
\[
 \begin{aligned}
   \alpha d&\le d(t_{12}+t_{13}+t_0)+t_{23}
                   +G+\alpha(s_1+D)-\alpha u_1\\
            &\le 2d t_{12}+(1+d)(y+s_3)-d s_2+d(u_2-u_3)
                   +G+\alpha(s_1+D)-\alpha u_1 .
 \end{aligned}
\]
Bound \(2t_{12}\) by the average with weights \(1/3,2/3\) of
\(s_1+\tau_2+u_3-u_1\) and \(2(x+\tau_2)\).
Use \(u_2\le J\), drop nonpositive terms involving \(u_1,u_3\),
and apply (7) to \((4d/3)(x+y)\) and \((1-d/3)y\).
The resulting coefficient of \(\tau_2\) is
\(5d/3-1/d+1/3<0\). Thus
\[
 \alpha d\le
  (\alpha+d/3+4/3)s_1+(1/d-1/3-d)s_2
             +(1+d)(s_3+J)+(1+\alpha)D
          \le (21/10)\Delta .
\]
This again contradicts \(\alpha d>(21/10)\Delta\).
The two cases exhaust the possible real gaps and prove (1).
