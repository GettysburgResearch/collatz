# Four offsets for all but finitely many positive odd launches

**Proposed written theorem.** Assume the inputs of [Mixed](MIXED.md) and [Curve4](../words/CURVE4.md), including the rational-point Vojta inequality used in [Triples](TRIPLES.md). Under these assumptions there is a finite set of positive odd integers outside which every launch X has a constant \(\eta_X>0\) such that, for all sufficiently large N,

\[
   \boxed{\quad
      \log_2\operatorname{sf}\!\left(\prod_{i\in I}C_i\right)
                 \ge \eta_X N
      \quad\text{if }\quad
       \max I=N,\quad I\subset\mathbb Z_{>0},\quad 1\le |I|\le4 .
      \quad}                                                    \tag{1}
\]

Here \(\operatorname{sf}\) is the product of primes of odd valuation. The launch is fixed in (1), and its offsets use the start at that launch. In particular the conclusion holds for every sufficiently late fixed launch on any escaping orbit. The finite exceptional set is ineffective. The argument does not show that the set is empty or rule out escape.

The key is to evaluate the hypothetical parametrizations at powers of two. These auxiliary values need not be orbit coordinates. The rational-point inequality on a product of two lines can then be used again, even though all the original orbit coordinates were on curves.

## 1. Input on a single curve

Call a launch exceptional if (1) fails. By [Private](PRIVATE.md), [Triples](TRIPLES.md), [Torus](../words/TORUS.md) and [Mixed](MIXED.md) an exceptional launch has distinct odd states and admits a four-coordinate model on a single curve. We use the notation of Curve4 and normalize by the launch:
\[
       z_n=2^{A_n}x_n/3^n,\qquad
       \xi_X=\lim_n z_n,\qquad
       z_{n_i}/X=Y_i(t),\quad Y_i=P_i/X,\quad M_i=1-Y_i
       \qquad(0\le i\le3).
\]
Thus the \(Y_i\) are rational-coefficient polynomials, \(Y_i(0)=0\), and for a real \(\tau\) they all satisfy
\[
                         Y_i(\tau)=B_X=\xi_X/X>1.                \tag{2}
\]
The product of the \(M_i\) is a polynomial square. Put
\[
 d_i=\deg Y_i,\quad m_i=\operatorname{ord}_0 Y_i,\quad
 e_i=d_i-m_i,\quad b=d_3 .
\]
By Curve4 §§1–2, \(0<d_0<d_1<d_2<d_3\), \(m_i\ge d_i/\gamma\), where \(\gamma=\log_2 3<1.585\). At each complex root of the product first pair all possible occurrences within each label and then pair the remaining odd occurrences. If \(q_{ij}=q_{ji}\) counts matched pairs of type \(i,j\), then
\[
 d_i=2q_{ii}+\sum_{j\ne i}q_{ij},\qquad
 q_{ii}\le e_i,\qquad q_{ij}\le d_j-m_i\quad(i<j).             \tag{3}
\]

We record the useful estimate
\[
         e_j\le c(d_j-d_i)\quad(i<j),\qquad c=\frac{99}{200}<\frac12 .
                                                                    \tag{4}
\]
In fact if \(d_i\le d_j/4\), then \(e_j\le0.37d_j\) suffices. Otherwise use (6) of [Coefficients](../words/COEFFICIENTS.md). Its right side is linear in \(\theta\in[1,\gamma]\), so at least one endpoint gives
\[
     e_j\le(1-1/\gamma)(d_j-d_i)
   \quad\text{or}\quad
     e_j\le(\gamma-1)(d_j-d_i-m_i).
\]
In the second case \(m_i>0.63(d_j-d_i)/3\), so the coefficient can be bounded by \(0.585(1-0.63/3)<c\).

Along any sequence of such models the ratio \((b-d_2)/b\) stays bounded away from zero. Otherwise pass to limits after dividing the degrees, orders and pair counts by b. Write \(x,y,1,1\) for the limiting degrees. The limiting \(e_3/b\) is zero, so \(q_{33}/b\to0\) and \(q_{23}\le b-m_2\). Counting pairs within the last two labels gives
\[
    \frac{b+d_2-d_0-d_1}{2}\le q_{22}+q_{23}+q_{33}.
\]
Consequently \(1-y\le 1-(x+y)/2\le 2c(1-y)\), forcing \(x=y=1\). But then \(m_1/b,m_2/b,m_3/b\to1\). All pair counts within the last three labels are negligible by (3), while the first label cannot absorb their total degree. This proves the assertion.

## 2. Distinct plane curves and powers of two

We spell out a specialization argument. Suppose each model in a sequence gives two nonconstant rational polynomials \(U(T),V(T)\) vanishing at zero, with degrees \(a,b'\) and orders \(h,k\). Assume that the image curves of these pairs are pairwise distinct. Fix squarefree polynomials \(F,G\in\mathbb Q[T]\) with nonzero constant coefficients, of positive degrees f and g. Write \(r=\deg\operatorname{rad}_{\rm pol}(F(U)G(V))\), counting distinct complex roots. Then
\[
        fa+gb'\le(a-h)+(b'-k)+r+o(a+b').                         \tag{5}
\]
Here the degrees need not tend to infinity. The little-oh is along the sequence of distinct image curves.

To see this, choose in each model \(T=2^s\) for a sufficiently large positive integer s. The pairs \((U(2^s),V(2^s))\) may be chosen generic on the product of two projective lines. Indeed any fixed proper closed subset contains only finitely many of the image curves. Enumerate the proper closed subsets defined over the rationals, and avoid the first n in model n whenever they do not contain its curve. This excludes only finitely many choices of s in that model.

On the product use the inverse images of zero, infinity and the roots of F and G on their respective lines. The log canonical height is \(f h_{\rm abs}(U(2^s))+g h_{\rm abs}(V(2^s))+O(1)\), where \(h_{\rm abs}\) is binary logarithmic height. The two heights are \(as+O(1), b's+O(1)\), with the constants here allowed to depend on the model. In the truncated count, ignore the fixed place two as in Triples. At other finite places, apart from a finite set depending on the model, all values are integral. The primes meeting the two zero divisors divide the values of \(T^{-h}U(T)\) or \(T^{-k}V(T)\), giving log weight at most \(((a-h)+(b'-k))s+O(1)\). The primes meeting either root divisor divide the value of the polynomial radical defining r, giving at most \(rs+O(1)\). These bounds follow by clearing fixed denominators for that model. The finitely many other primes contribute at most their summed log weight, independently of s, since the count is truncated. Choose s large enough that all model-dependent errors divided by s tend to zero, also avoiding any zeros under evaluation. The boundary itself is fixed. Apply the rational-point Vojta inequality (3) of Triples with the product polarization and divide by s to get (5).

## 3. Finiteness of the normalized curves

Suppose there are infinitely many distinct image curves for the quadruples \((Y_0,Y_1,Y_2,Y_3)\). For either \(i=1\) or \(i=2\) consider the projection to \((Y_i,Y_3)\). If this gives infinitely many distinct image curves, restrict to a subsequence of distinct ones and use (5) with \(F=G=1-T\). At least \(q_{ii}+q_{33}+q_{i3}\) degrees are lost from the product when taking its polynomial radical. Indeed at a root of total order v in those two labels the number of internal pairs is at most \(\lfloor v/2\rfloor\le v-1\) when \(v>0\). We conclude that

\[
                    q_{ii}+q_{33}+q_{i3}\le e_i+e_3+o(b).
\]

On the other hand the internal pairs in those two labels have number at least half the excess of their total degree over that of the complementary labels. Thus
\[
 \begin{array}{lll}
 i=1& (b-d_2+d_1-d_0)/2\le e_1+e_3+o(b)
     &\le c(b-d_2+d_1-d_0)+o(b),\\
 i=2& (b-d_1+d_2-d_0)/2\le e_2+e_3+o(b)
     &\le c(b-d_1)+o(b).
 \end{array}
\]
Both are impossible by §1. We can now take both plane projections fixed.

The triple \((Y_1,Y_2,Y_3)\) then also has fixed image after a subsequence. Both earlier coordinates are algebraic over the third by the fixed pair equations, and only finitely many irreducible curve components occur over the nonconstant third coordinate. This triple has a fixed polynomial parametrization \(R_i(U)\) over the rationals, through which every model factors as
\[
                    Y_i(T)=R_i(H(T))\qquad(i=1,2,3).
\]
For details, use one model and Lüroth's theorem on the subfield generated by its three polynomials. A generator can be chosen with its sole pole at infinity in T. Indeed the outer rational function for \(Y_3\) has a single pole since its composition does, and this pole is rational. Move it to infinity. Then the generator and all three outer functions are polynomials. In any other model pull the same generator back as a rational function of the triple. It has no finite pole since \(R_3(H)\) has none, so H is again a polynomial. Pass to a fixed value of \(H(0)\), one of finitely many roots of \(R_3\), and translate it to zero.

Write \(a=\deg H\), \(h=\operatorname{ord}_0H\). Then \(h\ge a/\gamma\) by \(m_3\ge d_3/\gamma\) and composition. The fixed product \(\prod_{i=1}^3(1-R_i(U))\) has nonconstant squarefree part F retaining the odd orders. Indeed it is positive at 0 and negative at \(H(\tau)\) by (2). The pair \((H,Y_0)\) still has infinitely many distinct image curves, since its image determines the full quadruple image. Use (5) on a distinct subsequence with this F and \(G=1-T\). The polynomial \(F(H)(1-Y_0)\) is a square up to a constant, by the original fourfold square. Hence
\[
            (fa+d_0)/2\le (a-h)+e_0+o(a+d_0)
                          \le0.37(a+d_0)+o(a+d_0),
\]
which is impossible since \(f\ge1\). This proves finiteness of the normalized image curves.

## 4. Back to the launches

On each fixed curve the equalities of all four coordinates cut out a finite set, since the coordinates have different degrees and hence are not identical. By (2) there are therefore only finitely many possible \(B_X>1\) for exceptional launches, independent of X.

On a distinct orbit the state count in \([Y,2Y)\) is \(O(Y^\rho)\) for an absolute \(\rho<1\), with an absolute constant, by the shortcut-word argument recalled in Curve4 §1. Thus the sum of reciprocals of odd states on an orbit staying above L is \(O(L^{\rho-1})\), uniformly, by dyadic summation. Since
\[
              B_X=\prod_{n\ge0}(1+1/(3x_n)),
\]
the finite list bounded away from 1 implies that every exceptional launch must visit some state y in a fixed finite set.

Suppose the visit is at date n. By the same normalization,
\[
                       B_X=\frac{2^{A_n}\xi_y}{3^n X}.
\]
Fix y and a value B from the finite list. The constant \(C=\xi_y/B\) must be rational for any such launch. Since \(X=C2^{A_n}/3^n\) is odd and integral, \(A_n=-v_2(C)\) and \(n\le v_3(C)\). This gives only finitely many possible X for that choice of y and B. There are finitely many choices, proving (1).

## 5. Lean scope and an absolute visit bound

There is a separate elementary proof of the last step in
[Visits.lean](Visits.lean), [Launch.lean](Launch.lean) and
[Heights.lean](Heights.lean). In shortcut time let q count odd
departures through n steps. The formalized limit is
$$
     B_X=\lim_n \frac{2^n T^n X}{3^{q(X,n)}X}
$$
for odd X with an injective shortcut orbit. At odd returns the
expressions are exactly $z_i/X$, so the limit agrees with (2).

The count is unconditional. Over a full binary period of length
$2^n$, the weights $2^q$ have sum $3^n$. Pairing the two lifts of
each residue proves this by induction. Among visits below $32^k$
use $n=5k$. Visits with $q\ge 3k$ contribute at most
$(243/8)^k$ dates. All others have distinct images below
$2\cdot 27^k$. In particular any finite set of dates whose
states are at least $32^k$ has reciprocal sum at most
$2976(31/32)^k$, by summing over successive shells.

The theorem **LaunchCount.finite_preimage** proves that among
odd starts with injective shortcut orbits, the map $X\mapsto B_X$
has finite inverse images of finite sets. Indeed the normalized
sequence is nondecreasing, exceeds one after the first step and is
bounded by the exponential of the reciprocal sum. A fixed limit
above one therefore forces entry into a bounded interval. Two
starts of the same limit meeting the same y must take the same
number of shortcut steps to reach it, by comparing the powers of
two after cancelling the common tail. The number of starts at
one time and target is finite. This proof does not require an
arithmetic input. The finiteness of the set of candidate limits
in §§1–3 and its application to offset factorization are written
mathematics, outside this formal proof.
