# Fourth powers on a four-date curve

**Proposed written theorem.** In the polynomial case of [Curve4](../words/CURVE4.md) write \(f_i=P_i/X,\ M_i=1-f_i\). There are no signs \(b_i\in\{1,-1\}\) with
\[
              \sum_{i=0}^3 b_i\operatorname{ord}_z M_i
                       \equiv0\pmod4
                \qquad\text{at every geometric root }z.        \tag{1}
\]
This is the curve obstruction for [FourPower](../words/FOURPOWER.md). The proof uses just eleven integer sums. It is independent of the larger certificates for squares.

## 1. Splitting

Use \(d_i=\deg f_i,\ m_i=\operatorname{ord}_0 f_i\) and the clock and width conditions in [Odd §1](ODD.md). In particular degrees and orders are strictly increasing and positive, \(d_i<2m_i\), and \(d_i<m_{i+1}\) as in [FiveCurves §1](../offsets/FIVECURVES.md). Negate all signs if needed so \(b_3=-1\). At each root, match as many occurrences as possible of opposite sign into pairs. By (1), the remaining occurrences have just one sign and their number is divisible by four, so partition them into quartets.

Call the resulting vectors w of counts on the four labels atoms. They are nonnegative integer vectors with either \(\sum w_i=2,\ b\cdot w=0\) or \(\sum w_i=4,\ |b\cdot w|=4\). Summing over atoms with multiplicity, \(d_i=\sum w_i\). Rows (2) and (3) of Odd apply with \(q_{ij}=\sum\min(w_i,w_j)\) and the sum in (3) taken over atoms. Indeed splitting can only decrease the gcd counts and increase the counts of nonorthogonal vectors. The proof of these rows in Odd is independent of the prime there. Add the strict rows \(S_i=d_{i-1}-d_i<0\) with \(d_{-1}=0\).

For the seven choices of \((b_0,b_1,b_2)\ne(1,1,1)\), these inequalities alone are infeasible by §3.

## 2. All three earlier signs positive

Suppose \(b=(1,1,1,-1)\). Work in a finite extension of \(\mathbb Q_2\) containing all the roots and a scaling constant C with
\[
   v_2(C)=\max_{i,n:\,c_{in}\ne0}\frac{-v_2(c_{in})}{n},
                    \qquad c_{in}=[T^n]f_i .
\]
Write \(F_i=f_i(CT)\). They are integral for the Gauss valuation, and some coefficient is a unit. Call i active if the reduction \(\bar F_i\) modulo positive valuation is nonzero.

We claim \(\bar F_i=g_i^4\) with \(\operatorname{supp} g_i\subset[m_i/4,d_i/4]\). In fact
\[
               (1-F_0)(1-F_1)(1-F_2)(1-F_3)^3
\]
is a polynomial fourth power by (1) and normalization at zero. Its fourth root with constant coefficient 1 is integral by the Gauss valuation. In the reduction only degrees divisible by four can occur. Inspect the other degrees in increasing order. At most one new coefficient can enter in each degree by disjointness of the blocks. Its multiplier is odd, and every nonlinear contribution uses some earlier coefficient in a degree not divisible by four. This proves the claim by induction and perfection of the residue field.

Let S be the fourth root just used. The rational function \(R=S/(1-F_3)\) has integral series at zero, satisfies \(R(0)=1\), and
\[
        R^4=\frac{(1-F_0)(1-F_1)(1-F_2)}{1-F_3},
         \qquad \bar R=\frac{(1+g_0)(1+g_1)(1+g_2)}{1+g_3}.
\]
Before reduction \(R-1\) has order \(m_0\). After reduction its order is \(\operatorname{ord}_0 g_j\) for the least active index j, by the disjoint support intervals. Thus
\[
                         4m_0\le d_j .
\]
In particular label 0 is inactive. If 1 is active we get the row
\[
                         K=4m_0-d_1\le0 .
\]

For the other cases recall that \(1-F_i\) has no root of absolute value less than one. Factoring it into linear factors with constant coefficient 1 shows that its reduction has degree equal to the number of roots of absolute value one counted with multiplicity. Each atom at one of those roots has only active labels. For active i this degree is at least \(m_i\). Hence we have the following alternatives.

* If 1 is inactive and 3 is active, use \(A_3=m_3-\sum_{w:\,w_0=w_1=0}w_3\le0\).
* If 1 and 3 are inactive, only 2 is active. Use \(A_2=m_2-\sum_{w:\,\sum w_i=w_2}w_2\le0\).

The sums can include atoms off the chosen circle, which only weakens both inequalities.

## 3. Exact replay

Run [check_fourth.py](check_fourth.py) with Python 3 and assertions enabled, keeping [fourth_weights.json](fourth_weights.json), [check_odd.py](check_odd.py) and [check_cube.py](check_cube.py) alongside. Each column gives the contribution of one atom or one order variable to every linear form. The case suffix 0 denotes no extra row and suffixes 1, 2, 3 respectively add \(K,A_2,A_3\). Only the case with K branches, on the two alternatives for \(C_{23}\) from Odd. For the resulting eleven leaves in ten cases, the verifier checks each nonnegative integer combination of the rows. Its coefficients are nonnegative in every column and it uses at least one strict row S, a contradiction. This proves (1).
