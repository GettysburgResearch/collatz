# Separating an individual positive input and date by two extra halvings

**PROPOSED written theorem.** A translate of one ternary
martingale difference recovers the ordinary endpoint, the odd
grade and the weighted mass at any prescribed raw date, in sum
norm with a rapidly decreasing error. The translate uses two
extra halvings on the signed fixed point. At explicitly selected
dates it can be replaced by the ordinary neighboring block
\(3^j+y\) for every tested entry. A positive sum over a sparse
set of these blocks has a limit proportional to the overall
surviving mass. We do not show that this limit vanishes.

Use [SIBLINGS](SIBLINGS.md), the value of c from [PEAK](PEAK.md)
and the separation argument of [RANKS §2](RANKS.md). The analytic
input for the sum-norm estimate is the LP comparison cited in
SIBLINGS §1. Only the existence, positivity and rapid convergence
of \(c_l\) from PEAK §1 are needed. The finite maximum certificate
is unnecessary for this result. The last section also uses
[TRIT §3](../harmonic/TRIT.md) and, for the interpretation of
the limit, the simple-path and positive-density inputs of TRIT.

## 1. The sum-norm statement

Use the positive shortcut
\(T(2u)=u,\ T(2u+1)=3u+2\), let \(Q_n(x)\) count odd departures,
and write
\[
 U_n(x)=\prod_{\substack{0\le t<n\\T^t x\ {\rm odd}}}
                   \frac{3T^t x}{3T^t x+1},
       \qquad U(x)=\lim_n U_n(x).
\]
Take the geometric-gap rows \(W_j\) of SIBLINGS and
\(\Delta_j=W_{j+1}-W_j\). For large l put
\[
 L=\lfloor\sqrt l\rfloor,\qquad
 a_1=\lfloor l/4\rfloor,\quad a_2=\lfloor l/2\rfloor,\qquad
 Z=-1+\tfrac12(3/2)^{a_1}+\tfrac14(3/2)^{a_2}.
\]
Only ordinary positive odd inputs \(1\le x\le2^L\) are used.
For any raw date \(n\ge L\) define a ternary shift and a window
of positive integer pairs by
\[
        s=2^{-n}(Z-x)\bmod3^{l+1},\qquad
 \mathcal W_{n,l}=\{(j,y):1\le j\le n,\quad
                   2^{-L}\le 3^j2^{-n}/y\le1\}.
\]
In this window \(y\le3^j\) automatically. Define an array
extended by zero to all other positive integer pairs,
\[
   K_{n,l,x}(j,y)=\mathbf1_{\mathcal W_{n,l}}(j,y)
      \left(\frac23\right)^l\frac{\Delta_{j+l}(y+3^j s)}{y}.
\]
All addresses can be computed with integers modulo \(3^{j+l+1}\).

For every \(B>0\), uniformly in x and n as above,
\[
 \boxed{\qquad
   \sum_{j,y\ge1}
    \left|K_{n,l,x}(j,y)-
       \frac{3c}{8}\frac{U_n(x)}x
                   \mathbf1_{(j,y)=(Q_n(x),T^n x)}\right|
                          \ll_B l^{-B}.
 \qquad}                                                         \tag{1}
\]
Here \(c=\lim_l(2/3)^l\Delta_l(-1)>0\). The same estimate
holds if each K entry is replaced by its absolute value or
its positive part. In particular for any fixed escaping odd x,
at all sufficiently large l, **simultaneously at every**
\(n\ge L\) the unique largest entry gives its exact grade and
endpoint. This uses that \(U(x)>0\) on escape. The estimate
has an additive error, so for very small masses it need not
identify the endpoint.

## 2. Summing all competitors in the window

Use \(b_l=(2/3)^l\Delta_l\), \(f_l=(2/3)^l W_l\). By
SIBLINGS (8) with the partial final gap, every entry within
the window is
\[
 \sum_{\substack{u>0\ {\rm odd},\ t\ge1\\
                   (Q_t(u),T^tu)=(j,y)}}
                 \frac{U_t(u)}u b_l(u+2^t s).                    \tag{2}
\]
There is absolute convergence for each pair, and the window
is finite. We use signed cancellation to discard the largest u,
then an absolute estimate for intermediate u.

For fixed u, \(3^{Q_t(u)}2^{-n}/T^tu=2^{t-n}U_t(u)/u\).
This quantity increases at every step by a factor in
\([3/2,2]\). Thus at most \(O(L+1)\) dates t contribute
in the entire window. Every such date has \(t-n\ge-L\).

### The signed tail

The contribution in sum norm from \(u\ge2^{C_B l}\)
is \(O_B(l^{-B})\) for an appropriate integer \(C_B\).
Here are the changes to the proof of SIBLINGS §3 needed for
the sum norm. Use any test \(\omega(j,y)\) bounded by one
on the window, and an octave \(2^i\le u<2^{i+1}\).
For a contributing date with \(j=Q_t(u)<i/3+2\) we have
\(t\ge i\) because the affine lower bound
\(3^j 2^{-t}u\le y\le3^j\) holds. Hence \(Q_i(u)\le i/3+2\),
which costs exponentially little by the complete binary period,
even allowing the \(O(L+1)\) terms per u.

For other contributing dates use \(r=\lfloor i/3\rfloor\le t\).
The pair \((Q_r(u),T^r u)\) determines the continuation,
including the whole list of contributing dates with
\(Q_t(u)\ge i/3+2\), their endpoints, grades and products
after r. Dropping \(U_r\) costs \(O((L+1)2^{r-i})\)
in reciprocal weight on the octave, as in SIBLINGS §3.
The remaining test, before the \(1/u\) weight, is bounded by
\(O(L+1)\) by SIBLINGS (6). At fixed pair it has mean zero
in \(u\bmod3^{l+1}\), since each \(b_l(u+2^t s)\) does.

Apply the conditional LP comparison of SIBLINGS §3 at this
same r on every subinterval of length at least \(2^{i/2}\).
In detail, splitting the odd inputs by \(u\bmod3^{l+1}\)
and taking one odd step gives classes modulo \(3^{l+2}\),
and the full odd set gives one class modulo three. For
\(i\ge C_B l\) the pair laws conditionally and unconditionally
on the odd inputs differ in total variation by
\(O_B((1+i)^{-B-4})\) by LP twice. Replace the conditional
laws by the common law, and class frequencies by equal weights,
the latter costing \(O(3^{l+1}2^{-i/2})\) in total variation.
The mean-zero test then contributes zero. Shorter intervals
are bounded trivially. Partial summation for \(1/u\) costs
in total \(O_B((L+1)(1+i)^{-B-4})\) on the octave, enlarging
\(C_B\) as necessary. Sum in i and take the supremum over
\(\omega\). This proves the signed tail bound.

### A local absolute estimate

For any ternary translate \(\xi\) we have
\[
       2^{-i}\sum_{2^i\le u<2^{i+1}} |b_l(u+\xi)|
          \ll (2/3)^{h_i},\qquad
          h_i=\min(l,\lfloor\log_3(2^i)\rfloor).                 \tag{3}
\]
Indeed expose \(h_i\) outer gaps and bound the remaining
signed row in supremum norm by SIBLINGS (6). The resulting
majorant is a constant times \(f_{h_i}\). Its mean on each
period of length \(3^{h_i}\le 2^i\) is \((2/3)^{h_i}\).

Put \(d=t-n\). The weight for a contributing date in this
octave is bounded by \(\min(2^{-i},2^{-d})\) by the upper
window condition. For any given d, the translate
\(\xi=2^{n+d}s\) is fixed, so (3) bounds the absolute cost,
summed over all \(d\ge-L\), by
\[
                      O((1+i+L)(2/3)^{h_i}).
\]
The sum on \(L\le i<C_B l\) is exponentially small in L.
For \(1\le u<2^L\), terms with \(d>2L\) cost \(O(2^{-L})\)
in all by the bound \(2^{-d}\). Thus in (2) it remains to
consider only
\[
                   1\le u<2^L,\qquad -L\le d\le 2L .            \tag{4}
\]

## 3. Why two separated extra halvings suffice

For (4) the argument of \(b_l\) in (2) can be represented by
the exact dyadic \(z'=u+2^d(Z-x)\), since \(b_l\) has period
\(3^{l+1}\). We claim uniformly that, for any \(B'>0\),
\[
          b_l(z')=\tfrac38 c\,\mathbf1_{(u,d)=(x,0)}
                             +O_{B'}(l^{-B'}).                   \tag{5}
\]
The key here is to exclude competitors at **earlier** dates,
including \(d<0\), not covered by RANKS (6).

Use chronological gaps \(F_g(v)=(3v+1)2^{-g}\).
Truncate at \(R_0=\lceil C_{B'}\log l\rceil\) total excess
in the l-gap expansion of \(b_l(z')\) from its bounded initial
row \(b_0\). This costs \(O_{B'}(l^{-B'})\) by SIBLINGS (6).
Every retained word has a suffix w of exactly
\(k=l-\lfloor l/4\rfloor\) gaps satisfying
\[
                            F_w(-1)=z'                           \tag{6}
\]
as dyadics. To see this, take \(H=32L\). Among the first
\(l-k\) gaps there must be H consecutive gaps one for large l,
since \(H(R_0+1)=o(l)\). The suffix v after this run has length
\(i\ge k\), and \(F_v(-1)\equiv z'\bmod3^{i+H}\).
The binary denominator of \(z'\) divides \(2^{a_2+2+L}\),
and \(|z'|\ll 2^{3L}(3/2)^{a_2}\).
Consequently \(2^{i+r(v)}\) clears both denominators and
the absolute difference afterwards is bounded by
\[
        2^{R_0}3^i(1+O(2^{3L}(2/3)^{i-a_2}))<3^{i+H}.
\]
Hence \(F_v(-1)=z'\). Starting with the first raw zero from
\(-1\), each step doubles the reduced denominator. Therefore
all extras of v lie in its last \(a_2+2+L<k\) raw steps.
This proves (6), also when v has no extras.

### The three groups of positions

Write \(e_h\) for positive excesses in w at distances \(b_h\)
from its output end, ordered by increasing distance, and
\(E_{h-1}=\sum_{i<h} e_i\). Equation (6) becomes
\[
 \sum_h (1-2^{-e_h})2^{-E_{h-1}}(3/2)^{b_h}
     = 2^d\left(\tfrac12(3/2)^{a_1}
                 +\tfrac14(3/2)^{a_2}\right)+m,\qquad
                 m=u+1-2^d(x+1).                                \tag{7}
\]
This is RANKS (4). Group the positions \(0,a_1,a_2,b_h\)
by starting a new group after each gap larger than H.
The identity holds separately on each group as in RANKS §2.
Indeed at any cut after position b, the terms through b have
denominators dividing \(2^{b+2L}\) for large l and absolute
sum \(O((R_0+1)2^{3L}(3/2)^b)\).
After clearing denominators the partial difference is an integer
of magnitude \(<3^{b+H}\) divisible by \(3^{b+H}\) when
the next group is farther than H away. Since there are at
most \(R_0+3\) positions and \(H(R_0+3)=o(l)\), the positions
\(0,a_1,a_2\) belong to three different groups. There are no
other groups by positivity of the terms on the left.

Let \(r_0,r_1,r_2\) count the individual extras in those three
groups. Both \(r_1,r_2\) are positive. Erasing the extras
of the other two groups from w, the word \(w_i\) for group
\(a_i\) satisfies
\[
 F_{w_i}(-1)+1=2^{t_i}(3/2)^{a_i}/2,\qquad
              t_1=d+r_0,\qquad t_2=t_1+r_1-1 .                   \tag{8}
\]
The denominator exponent on the right is
\(D_i=a_i+1-t_i>0\). Starting with the first raw zero, the
maximal output plus one in \(D_i\) steps equals
\((3/2)^{D_i-1}/2\), as shown in PEAK §4. Thus \(t_i\le0\)
for both i.

If \(t_1<0\), the first group in (8) would require
\(r_1>1-t_1\). Indeed start counting with the first raw zero,
and let N be the integer numerator of the current value plus
one with denominator \(2^h\) after h raw steps. It starts at
\(N=1\) at \(h=1\). Each further one multiplies N by three,
and each further zero increases N by \(2^h\). Thus at the end
\[
                 3^{a_1}=N\ge3^{D_1-r_1},
\]
strictly if \(r_1>1\). A single zero is impossible when
\(t_1<0\), and the strict inequality then gives the required
\(r_1>1-t_1\). This would force \(t_2>0\).
Hence \(t_1=0\).

Now \(d=-r_0\). If \(r_0>0\), the origin group on the left
in (7) has exact binary denominator exponent at least \(r_0\)
by the last nonzero term, or equivalently by counting from
its first raw zero. But \(m=u+1-2^{-r_0}(x+1)\) has denominator
dividing \(2^{r_0-1}\) since x is odd. This is impossible.
Thus \(r_0=d=0,\ u=x\).

The only remaining suffixes have one extra at \(a_1\), and
either one extra at \(a_2\) or two at \(a_2-1\).
Indeed \(t_2=r_1-1\le0\) forces \(r_1=1\), and both maxima
in (8) are attained. The only freedom after a first zero in
a maximizing word is the second raw bit at \(-1/2\).
Both suffixes are legal at Z, with inverse \(-1\).
Restoring all prefixes costs only the original excess tail.
The resulting sum is exactly
\[
                       (2^{-2}+2^{-3})b_{l-k}(-1)
\]
for the matching pair and zero otherwise, up to the tail.
Exponential convergence in PEAK §1 proves (5).

The weights in (4) sum to \(O((1+L)^2)\) by \(U_t(u)/u\le1/u\).
Apply (5) with \(B'>B+2\). The desired term at \(u=x,\ t=n\)
belongs to the window unless \(U_n(x)/x<2^{-L}\), by the
identity \(3^{Q_n(x)}2^{-n}/T^nx=U_n(x)/x\). In that case
its omission costs \(O(2^{-L})\). This finishes (1).

### Why a single extra can give a false algebraic match

For comparison, replace Z by \(-1+(3/2)^a/2\), with one extra
at distance \(a\ge12\). Set \(x=127,\ u=1,\ d=-6\).
Then \(m=0\) in (7), and the resulting right side
\(2^{-6}(3/2)^a/2\) is represented exactly by extras at
\[
 \begin{array}{c|ccccc}
  \text{distance}&a-12&a-11&a-10&a-8&a-6\\
  \hline
  \text{multiplicity}&6&2&2&2&1 .
 \end{array}
\]
This follows by substitution into (7), factoring out
\((3/2)^{a-12}\). It is a collision in the inner trit argument
alone. For this particular competitor the ordinary survival weight
decays. [Finite controls](check_decoder.py) check the identity
and compare two-position tests with all competing words up to
specified excess caps. At smaller separations extra collisions are
possible even in the two-position test. The separation argument
above uses growing depth.

## 4. A fixed neighboring block and a sparse family of sums

For \(x\) with \(3\nmid x+1\), the number \(Z-x\) is a
ternary unit. There is a unique integer \(n_l(x)\) satisfying
\[
             3^l\le n_l(x)<3^{l+1},\qquad
             2^{n_l(x)}\equiv Z-x\pmod{3^{l+1}}
\]
by the primitive-root property in SIBLINGS §5. This gives
the same prescribed shift \(s=1\) in (1). In particular put
\[
 C_l(n)=\sum_{(j,y)\in\mathcal W_{n,l}}
               (2/3)^l\frac{|\Delta_{j+l}(3^j+y)|}{y}.
\]
The absolute value can alternatively be replaced by positive
part or the signed increment throughout the following statements.
For any \(X_l\to\infty\) with \(X_l\le2^L\),
\[
     \lim_{l\to\infty}
        \max_{\substack{1\le x\le X_l,\ x\ {\rm odd}\\
                         3\nmid x+1}} C_l(n_l(x))
                              = \tfrac38 c M,                    \tag{9}
\]
where \(M=\sup_{x>0\ {\rm odd}} U(x)/x\). Indeed use (1),
truncate x at a fixed large cutoff by \(U_n(x)/x\le1/x\),
and take the limit on the finite set. Any maximizer with
positive M has \(3\nmid x+1\) by SIBLINGS §5.

An average of the same entries recovers the overall survival mass. For every
fixed \(a>0\) take \(X=l^a\). Then
\[
 \boxed{\displaystyle
   \lim_{l\to\infty}\frac1{\log X}
        \sum_{\substack{1\le x\le X,\ x\ {\rm odd}\\3\nmid x+1}}
                         C_l(n_l(x))
            =\frac c8\,\bar U,\qquad
      \bar U=\lim_{Y\to\infty}\frac1{\log Y}
                       \sum_{x\le Y}\frac{U(x)}x .
 }                                                               \tag{10}
\]
This samples at most polynomially many raw dates among
\(2\cdot3^l\), each specified only by modular arithmetic.
Existence of \(\bar U\) and positivity on escape are from
TRIT. The estimate needed for the varying dates is given next.

### A uniform comparison for the finite product

For any \(X,N\to\infty\) with \(N/\log X\to\infty\),
\[
                h_N(X):=\sum_{x\le X}\frac{U_N(x)-U(x)}x
                                  =o(\log X).                    \tag{11}
\]
Here all positive inputs are included. Set
\(D(x)=(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)\) and
\(E_j(Y)=\sum_{x\le Y} D(x)(U_j(x)-U(x))\).
Then \(\sup_Y|E_j(Y)|\to0\). On each fixed set this follows
by convergence of the product, and the tail is uniformly small
by the argument of TRIT §3. Specifically on a high octave
\([W,2W)\) drop the first \(r=\lfloor(\log_2 W)/4\rfloor\)
factors at cost \(O(2^r/W)\), or all j factors if \(j<r\).
The remaining difference is a bounded test of \(T^r x\).
Use the one-trit estimate there and partial summation on all
subintervals, for a summable octave bound.

The predecessor identity used in TRIT §3 gives
\[
          2E_j(3Y)=2h_{j+1}(2Y)-h_j(Y)-h_j(3Y)+O(1/Y).
\]
It is exact for integer Y by \(U_{j+1}(2x)=U_j(x)\) and
the odd predecessor weight \(3/(2x)\). Integrate in \(dY/Y\)
from 1 to X and put \(I_j=\int_1^X h_j(2Y)\,dY/Y\).
Using \(0\le h_j(vX)-h_j(X)\ll1\) for \(1\le v\le3\) gives
\[
 (2\log2-\log3)h_j(X)
     \le 2(\log X)\sup_Y|E_j(Y)|+O(1)+2(I_j-I_{j+1}).
\]
Average over \(\lfloor N/2\rfloor\le j<N\).
By monotonicity \(h_j(X)\ge h_N(X)\). The integral differences
telescope and \(0\le I_j\ll (1+\log X)^2\). This proves (11).

Finally, among odd x the reciprocal U-mass through X is
\((\bar U/2+o(1))\log X\) by subtracting the even terms using
\(U(2x)=U(x)\). This odd mass splits equally to leading order
among the three trit classes. Indeed on each high octave repeat
the fixed first-trit comparison on odd inputs in SIBLINGS §3,
dropping the first third of the binary log in the product at
exponentially small cost. The retained mark is \(U\) of the
endpoint, so the conditional and unconditional averages differ
by a summable negative power of the binary logarithm, also
after partial summation. Thus the indicated two classes in (10)
have mass \((\bar U/3+o(1))\log X\). By (11) and monotonicity,
replacing U by \(U_{n_l(x)}\) costs \(o(\log X)\) in the sum,
using \(N=3^l\). Equation (1) with \(B>a+1\) now proves (10).
An upper bound making either (9) or (10) vanish is still needed.
