# A restriction on six offsets in dimension three

**Proposed written result, with an integer certificate.** Assume
rational abc and the rational-point Vojta inequality of
[Triples](../offsets/TRIPLES.md). Use the selection of
[Diagonal §§1–2](../offsets/DIAGONAL.md) on trajectories of distinct
states. Take six dates
\(0<n_0<\cdots<n_5=N\), with every \(n_i\to\infty\),
\(\log_2 X=o(N)\) and
\[
    Y_i=\frac{2^{A_{n_i}}x_{n_i}}{3^{n_i}X},\qquad
    M_i=1-Y_i=-\frac{C_{n_i}}{3^{n_i}X}.
\]
Suppose these coordinates are generic on an irreducible locus over
the rationals containing the entire diagonal, and every pair is
generic in the plane. Suppose further that
\[
       \sum_{\substack{q\ \mathrm{prime}\\
                         \sum_i v_q(C_{n_i})=1}}\log_2 q=o(N).    \tag{1}
\]
Then either the locus has dimension two, or its dimension is three
and the last five coordinates \(Y_1,\ldots,Y_5\) have transcendence
degree two. In the second case \(Y_0\) is transcendental over those
five and the locus is the product of their surface with an affine line.
This note leaves both cases open. The conclusion also applies when
the primes of odd order in the product have negligible log weight.

## 1. Independent subsets

Dimension at least four is excluded by
[Fold](../offsets/FOLD.md). Assume dimension three. Let
\(H_*=(\log_2 3)N\), pass to limits of logs in units of \(H_*\),
and use \(L_i,K_i,H_i,m_{ij}\) as in [Path §1](PATH.md). Put
\(T_i=100K_i-63L_i\), so that
\[
       0\le T_0\le\cdots\le T_5,\quad
       L_0\le\cdots\le L_5=1,\qquad
       100m_{ij}\ge37L_i-T_j\quad(i<j).
\]
Write \(a_i=v_q(C_{n_i})\) at each prime and \(\operatorname{wt}\)
for the limiting sum with weights \(\log_2 q/H_*\). Thus
\(\operatorname{wt} a_i=L_i\).

For any algebraically independent subset J of one, two or three
labels, with first and last indices i and j respectively, the
excess over the radical satisfies
\[
   100\operatorname{wt}\big(\textstyle\sum_{l\in J} a_l-1\big)_+
                           \le37L_j-T_i.                          \tag{2}
\]
For a singleton use rational abc as in Diagonal §3. Otherwise use
the forest on the independent coordinates as in Fold (2).
Before telescoping, its bound is the sum of \(H_l\) in J less
the real gaps between consecutive elements of J. Applying the
gap bounds gives (2). We also use the gcd bound of Diagonal §2,
\[
           100\operatorname{wt}\min(a_i,a_j)
                   \le100(L_j-L_i)-T_i+T_j \qquad(i<j).          \tag{3}
\]

Group the five earlier labels by algebraic dependence over
\(\mathbb Q(Y_5)\). Each single label is transcendental over this
field, so this is an equivalence relation. Suppose each class has
at most two labels. Arrange the five in a cycle with consecutive
labels always from different classes. Indeed the classes can be
merged to sizes \(2,2,1\), then placed in order A,B,A,B,C.
For each of the five edges, use (2) on its endpoints and label 5.
The five local excesses together pay at least \(2a_5\), except
possibly at a prime counted in (1). An order one shared with any
earlier label is paid by both incident edges, while \(a_5\ge2\)
is covered by \(5(a_5-1)\). Thus \(2\le5(0.37)\), impossible.

Consequently a class of size three or four exists. Adjoin label 5
to it and call the resulting set F. The coordinates indexed by F
have transcendence degree two. Each label outside F individually
is transcendental over their function field, since otherwise it
would belong to the class. In particular every triple containing
exactly two elements of F is independent. The last possibility
\(F=\{1,2,3,4,5\}\) will remain. The next two sections exclude the
other fourteen choices of F.

## 2. One and three monomials

Take either one vector or three vectors \(u_j\in\{-1,0,1\}^6\)
with nonempty, pairwise disjoint supports. Write \(U_j=M^{u_j}\),
let \(i_j\) be the first nonzero index of \(u_j\), and put
\(s_j=\sum_l (u_j)_l\).

In the three-vector case exactly one outside label occurs across
all the supports. Discard the vector containing it temporarily,
leaving vectors u and v. The tests require at least one of their
sums to be nonzero, and the first nonzero coefficient of
\((\sum v)u-(\sum u)v\) to be odd. Then \(M^u,M^v\) are independent
by [Five §3](FIVE.md). In detail their image closure contains the
torus curve \(t\mapsto(t^{\sum u},t^{\sum v})\), because the original
locus contains the diagonal. If the image closure had dimension one
that curve would force the indicated balanced monomial to equal 1.
At two its difference from 1 has order exactly \(A_{n_h}\), with h
the first active index, since all later clock orders are strictly
larger. This rules out the relation. The discarded monomial is
transcendental over the field of F since it involves one outside
coordinate with exponent \(1\) or \(-1\). Thus the three monomials
are algebraically independent.

Choose an index p with \(s_p\ne0\) in the three-vector case. For
each \(j\ne p\) let \(h_j,l_j\) be the first and last nonzero indices
of \(c_j=s_p u_j-s_j u_p\). Write
\[
   W=\operatorname{wt}{\bf1}_{\exists j:\ u_j\cdot a\ne0}.
\]
The required bounds are
\[
 \begin{aligned}
       W&\ge K_{i_1} &&\text{for one monomial},\\
       W&\ge\sum_j K_{i_j}+\sum_{j\ne p}m_{h_jl_j}
                                            &&\text{for three}. \tag{4}
 \end{aligned}
\]
Each monomial approaches 1 at two with exact order \(A_{n_{i_j}}\).
The one-variable estimate follows by rational abc, as in
[Torus §3](TORUS.md).

For three monomials use the product of three projective lines with
coordinates \(U_j\), adding to the boundary at \(0,1,\infty\) on
each the closures of the torus equations
\(g_j=U_j^{s_p}U_p^{-s_j}=1\) for \(j\ne p\).
Resolve with reduced inverse boundary and use the logarithmic
sections as in Torus §3. In the frame \(\bigwedge_j d\log U_j\),
the coefficient list includes 1, all products over subsets of
\(U_j/(U_j-1)\), and
\[
                        \prod_{j\ne p}\frac{g_j}{g_j-1}.
\]
For the last coefficient wedge \(d\log U_p\) with both
\(d\log(g_j-1)\) and divide by the signed nonzero constant
\(s_p^2\). At infinity each \(|g_j-1|\) is at most
\((Y_{l_j}-Y_{h_j})2^{o(N)}\) by balancing, and
\(\log_2 |g_j|=o(N)\), since each \(|M_i|\) and its reciprocal have
negligible real log size.

The section height is bounded by the log canonical height up to
\(O(1)\). At two and infinity the indicated coefficients give the
two sums on the right of (4). Away from fixed bad places and the
supports of the \(U_j\), every finite boundary contact pays its own
truncated count. Indeed all the \(U_j,g_j\) are units there, so a
contact with 1 is paid by the corresponding product. On the remaining
prime supports the count is bounded by W up to the negligible primes
of \(6X\). Apply rational-point Vojta on this fixed resolution,
with a big height \(O(N)\) by the rational inverse and genericity.
This proves (4).

## 3. The integer check

Use the following rows, each globally at most zero. As in Five §5,
sum the part depending on a over the primes in normalized weight
and add the part depending on T once.
\[
\begin{aligned}
 t_i &: T_i-T_{i+1},\qquad L_i\text{ row}: a_i-a_{i+1},\\
 G_{ij} &: 100\big(\min(a_i,a_j)-a_j+a_i\big)+T_i-T_j,\\
 E_J &:100\big(\textstyle\sum_{l\in J}a_l-1\big)_+-37a_{\max J}+T_{\min J},\\
 w &: \sum_j(63a_{i_j}+T_{i_j})
         -100{\bf1}_{\exists j:\ u_j\cdot a\ne0}
         +\sum_{j\ne p}(37a_{h_j}-T_{l_j}).
\end{aligned}
\]
The last sum for w is omitted in one variable. The singleton version
of E is coded D. For a w row the signed vector v in the file encodes
the exponent of label l in group \(|v_l|\) by its sign. A zero omits
that label. Groups have numbers \(1,2,3\), with just group 1 for a
single monomial. The last entry is the pivot group minus one, or
\(-1\) for one monomial.

The [certificate file](six_certificates.json) contains positive
integer combinations of these rows. The [checker](check_six.py)
verifies all fourteen choices of F, every support and independence
condition of §2, and the following inequalities for each combination.

* At \(a=0\) and T any standard basis vector the value is nonnegative.
* At \(T=0\) and a any order vector of total two or three the value
  is at least \(a_5\).

The second inequality holds for all orders of total at least two.
Indeed such a multiset splits into pairs and triples. Each row is
superadditive in a at \(T=0\), by the minimum and excess inequalities
and subadditivity of the support indicator. Order-one primes cost
zero limiting weight by (1). The combination is therefore at least
\(L_5=1\) globally, a contradiction. This proves the stated restriction.
The check uses only the Python standard library and runs without
optimization flags. It covers 111 terms, 1078 order columns, and
84 clock columns.
