# Excluding cubic relations on a four-date curve

**Proposed written theorem.** In the polynomial case of [AllFour](../words/ALLFOUR.md), there is no choice of nonzero \(B_i\in\mathbb F_3\) with
\[
                  \sum_i B_i\operatorname{ord}_z M_i=0
                             \quad\text{at every geometric root }z. \tag{1}
\]
Together with [Odd](ODD.md) this excludes **every odd prime** on the individual four-date curves there. The orbit application uses the same inputs as Odd. The proof here leaves the square case and higher-dimensional loci separate.

We use the notation and rows (2)–(3) of Odd. In particular \(M_i=1-f_i\), the \(d_i=\deg f_i\) and \(m_i=\operatorname{ord}_0 f_i\) are positive and strictly increasing, and all \(f_i(\tau)\) are equal to the same number greater than one. Two important consequences of the widths are
\[
                d_i<2m_i,\qquad d_i<m_{i+1}.                  \tag{2}
\]
Scale the coefficients in (1) to \(B_3=-1\), and lift each earlier coefficient to \(+1\) or \(-1\).

## 1. Splitting and the first 3-adic radius

At any root split the vector of orders into pairs of opposite signs and triples of a common sign. This is possible by matching opposite signs until only one sign remains, then using (1). We call the resulting length-two and length-three vectors atoms. In every sum involving these vectors use one copy for each occurrence. Thus \(d=\sum_w w\) over atoms w. As in Odd §2 the rows there hold after splitting, with \(q_{ij}=\sum_w\min(w_i,w_j)\) and the W sums also taken over atoms. In fact the argument is easier here because we keep (1) on each atom.

Work over a finite extension of \(\mathbb Q_3\) containing all the roots and a scaling constant C with
\[
 v_3(C)=\max_{i,n:\ c_{in}\ne0}\frac{-v_3(c_{in})}{n},
                 \qquad c_{in}=[T^n]f_i .
\]
Write \(F_i=f_i(CT)\). Their coefficients are integral, and at least one is a unit. Overbars denote reduction to the residue field. A label is active when \(\overline{F_i}\ne0\).

We have
\[
              \overline{F_i}=g_i^3,\qquad
              \operatorname{supp}g_i\subset[m_i/3,d_i/3].         \tag{3}
\]
Indeed replace each \(B_i\) by its representative in \(\{1,2\}\). The product of the corresponding powers of \(1-F_i\) is a polynomial cube by (1) and normalization at zero. Its cube root is integral by the Gauss valuation. In the reduction of the product, the coefficients at degrees not divisible by 3 vanish. Inspect these degrees in increasing order. By (2) at most one block contains a given degree. Its new coefficient in the product has nonzero multiplier \(-B_i\), and every nonlinear term contributing to this degree uses some earlier coefficient at a degree not divisible by 3. This proves (3) since the residue field is perfect.

For an active i write \(r_i=\operatorname{ord}_0 g_i,\ s_i=\deg g_i\). These intervals are disjoint and ordered, by (2). Every \(1-F_i\) factors into linear polynomials with constant coefficient 1 and integral coefficients, by the Gauss valuation or by absence of roots of absolute value less than one. Its reduction has degree \(3s_i\) for an active label. This counts precisely the occurrences belonging to roots of absolute value one. All labels occurring at such a root must be active.

For the active set I define
\[
               a_i=\sum_{w:\ \operatorname{supp}w\subset I} w_i.
\]
The support condition allows all atoms on active labels, including any situated off this radius. Consequently
\[
            m_i\le 3r_i\le3s_i\le a_i\qquad(i\in I).             \tag{4}
\]
The rows \(A_i\) used below assert \(m_i\le a_i\).

The rational function \(R\) with
\[
          R^3=\prod_i(1-F_i)^{-B_i},\qquad R(0)=1
\]
exists by (1). It is a quotient of integral polynomials with constant coefficients 1, by factoring at the roots. Its formal series at zero is therefore integral. Reducing the identity gives
\[
                   \bar R=\prod_i (1-g_i)^{-B_i}.
\]
For \(j=\min I\), the order of \(\bar R-1\) is exactly \(r_j\). The order before reduction is \(m_0\), so \(r_j\ge m_0\). This rules out \(j=0\) by (2), and gives row K,
\[
                            3m_0\le a_j .                        \tag{5}
\]
There are seven nonempty active sets left, all subsets of \(\{1,2,3\}\). No denominator restriction on \(v_3(C)\) has been used.

## 2. The only case requiring more rows

For the remaining calculations suppose \(B=(1,1,1,-1)\) and \(I=\{1,2,3\}\). Write \(u\) for the number of triple atoms on labels 1 and 2 alone, allowing repetitions, and \(v\) for the number of triple atoms on label 3 alone. The opposite pairs make no contribution to R. Each triple atom contributes one linear factor of the root in question to its numerator or denominator. After reduction this gives
\[
  \bar R=\frac VU=\frac{1-g_3}{(1-g_1)(1-g_2)},\qquad
              \deg U\le u,\quad\deg V\le v,\quad U(0)=V(0)=1. \tag{6}
\]
All triple atoms meeting 0 are lost in reduction since label 0 is inactive. No coprimality of U and V is needed.

Put \(h=\min(m_1,3m_0)\). At zero,
\[
         \bar R\equiv1+H+2H^2\pmod{T^h},\qquad
                    \operatorname{supp}H\subset[m_0,d_0].       \tag{7}
\]
Indeed through degrees below h the characteristic-zero expansion is that of \((1-F_0)^{-1/3}\), giving \(1+F_0/3+2(F_0/3)^2\). All coefficients of \(F_0/3\) are integral since \(d_0<\min(2m_0,m_1)\) and the coefficients of R in that block are integral. Reduce with \(H=\overline{F_0/3}\). In particular, whenever \(r_1<h\), H has order \(r_1\) and the same initial coefficient as \(g_1\).

Here are five rows derived from (6)–(7). Every displayed implication supplies one disjunction in the checker. Each failed strict inequality is an alternative.
\[
\begin{array}{ll}
 R:& m_2\le3v+a_1,\\
 N:& m_2>3d_0,\ a_2<9m_0 \quad\Longrightarrow\quad a_2\ge2m_1,\\
 J:& m_2>3d_0,\ a_2<3h \quad\Longrightarrow\quad
                                      2m_1\le\max(3v,3u+a_1),\\
 L:& m_3>2a_1,\ 3h>2a_1 \quad\Longrightarrow\quad a_2\ge6m_0,\\
 Z:& m_3>2a_1,\ a_2<2m_1 \quad\Longrightarrow\quad
                                      3h\le\max(3v,3u+a_2).
\end{array}                                                     \tag{8}
\]

**R.** Writing \(v'=\deg V,u'=\deg U\), (6) gives \(v'+s_1+s_2=u'+s_3\), so \(v'+s_1>u'\). In \(V(1-g_1)(1-g_2)=U(1-g_3)\) the highest term of \(Vg_1\) therefore needs \(v'+s_1\ge r_2\). This proves the row.

**N and J.** If \(r_2>d_0\) and \(r_2<h\) then \(r_2\ge2r_1\). Otherwise the coefficient at \(r_2\) in (6) is the initial coefficient of \(g_2\) since \(s_1<r_2\). In (7) H stops earlier and \(H^2\) starts later. In N, a failure of the conclusion gives \(r_2<2m_1/3\le2r_1\), and its hypotheses also give \(r_2>d_0,\ r_2<h\). In J we have \(2r_1\le r_2<h\). Then \(\bar R-1-g_1\) has order \(2r_1\), by (6) through smaller degrees and (7) at \(2r_1\). Here \(s_1<2r_1\) and \(d_0<2r_1\) by (2) and (5) with \(m_0\le r_1\). Multiply by U and compare degrees of \(V-U(1+g_1)\) to get J.

**L and Z.** If \(r_3>2r_1\) and \(s_2<2r_1\), then (6) gives the coefficient of \(T^{2r_1}\) in \(\bar R\) as the square of the initial coefficient of \(g_1\). In (7) this would be twice that square if \(2r_1<h\). Thus \(h\le2r_1\). This proves L, since \(a_2<6m_0\) would give \(s_2<2r_1\). In Z the hypotheses give both \(r_3>2r_1\) and \(s_2<2r_1\). Also \(\bar R-1-g_1-g_2\) has order \(2r_1\). Multiplying by U gives \(h\le2r_1\le\max(v,u+s_2)\), as required.

## 3. One more support gap

Define
\[
\begin{aligned}
  L_0 &=\max(3v,3u+6d_0,3u+a_2), &L_1&=\min(3m_1,m_1+m_2),\\
  H_0 &=\max(3u+9d_0,3u+3d_0+a_2),&H_1&=\min(4m_1,2m_1+m_2,2m_2,m_3).
\end{aligned}
\]
Row B is the implication
\[
      a_1<\min(9m_0,2m_1),\quad L_0<L_1,\quad H_0<H_1
                      \quad\Longrightarrow\quad m_3\le2a_2.     \tag{9}
\]
Indeed the first condition gives \(s_1<\min(h,2r_1)\). Through degree \(s_1\) we have \(1+g_1\) in (6), and \(1+H\) in (7), so \(s_1\le d_0\).

Expand (6) in the form
\[
       V=U(1-g_3)\sum_{a,b\ge0} g_1^a g_2^b .
\]
Group the terms without \(g_3\) by \(a+2b\). Those with \(a+2b<3\), and V, have degrees at most \(L_0/3\). The terms with \(a+2b=3\) have support in \([L_1/3,H_0/3]\). All remaining terms, including those with \(g_3\), start at or above \(H_1/3\). Thus the two gaps in (9) force
\[
                          U(g_1^3+g_1g_2)=0,\qquad g_2=-g_1^2.
\]
If \(m_3>2a_2\), then \(r_3>2s_2=4s_1\). But (6) now gives
\[
                V\equiv U\,\frac{1+g_1}{1-g_1^4}\pmod{T^{r_3}}.
\]
The term at \(4r_1\) from \(U g_1^4\) is unmatched, since both V and \(U(1+g_1)\) have degree at most \(L_0/3<L_1/3\le m_1\le3r_1\). This proves (9).

## 4. A pair bound

We also use the following characteristic-zero inequality, row G. For \(i<j\), an integer \(k\ge1\), and \(km_i<m_j\),
\[
   2q_{ij}\le d_i+e_i+\max(kd_i,d_j)-\min((k+1)m_i,m_j).        \tag{10}
\]
The certificate uses only \(i=2,j=3,k=2\).

Take D to be the full gcd of \(M_i,M_j\), of degree q, and \(M_i=D L\). Write \(f_i=T^{m_i}A,\ f_j=T^{m_j}B'\). Since \(f_j-f_i^k\) is divisible by D, we have
\[
 f_j-f_i^k=T^{km_i}D Q,\qquad
                  \deg Q\le\max(kd_i,d_j)-km_i-q .
\]
All of \(L,A,Q\) are nonzero at zero. Multiplying the difference equation by L gives
\[
      L A^k+Q=T^{m_j-km_i}L B'+T^{m_i}A Q .
\]
The left hand side cannot vanish identically, since then \(f_j=f_i^{k+1}\), contradicted at \(\tau\). So \(L A^k/Q\) is nonconstant and differs from \(-1\) to order at least \(\min(m_j-km_i,m_i)\). Its logarithmic derivative has at most \(\deg L+\deg A+\deg Q\) simple poles, and vanishes at infinity. As in Odd (3),
\[
        \min(m_j-km_i,m_i)\le(d_i-q)+e_i+\deg Q .
\]
This gives (10) for q, hence also for the smaller sum \(q_{ij}\) after splitting.

## 5. Exact replay

[check_cube.py](check_cube.py) and [cube_weights.json](cube_weights.json) verify all 56 cases with Python integers. Keep [check_odd.py](check_odd.py) in the same directory and run with assertions enabled.

There are eight sign strings for the first three labels, followed implicitly by \(-1\). The active sets have masks \(\sum_{i\in I}2^i\), the seven positive even values below 16. The variables are the counts of all possible atoms and the four orders \(m_i\). All are nonnegative. As in Odd, a column for an atom w uses \(d=w,m=0\) and all the single-atom contributions to the indicated sums. A column for an order uses \(d=0\) and m the corresponding unit vector.

The rows from Odd (2)–(3), \(A_i\) and K are imposed in all cases. The strict rows \(S_i=d_{i-1}-d_i<0\) use \(d_{-1}=0\). Only the sign string +++ and mask 14 use (8)–(10). A disjunction lists expressions of which at least one is nonpositive. For instance the first gap \(L_0<L_1\) in (9) can fail only if at least one entry of the minimum defining \(L_1\) is no larger than an entry of the maximum defining \(L_0\). The verifier includes all six differences as alternatives in B.

The tree for each case has one child for every alternative in each selected disjunction. Each of the 391 leaves specifies a positive integer linear combination of the chosen inequalities and single-entry rows, including at least one strict S row. The verifier checks that every coefficient of the resulting linear form is nonnegative. This contradicts strict negativity and proves (1) impossible.
