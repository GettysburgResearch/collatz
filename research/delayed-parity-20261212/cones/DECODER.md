# Separating an individual positive input and date by two extra halvings

**PROPOSED written theorem.** A prescribed translate of the ternary
martingale differences recovers the ordinary endpoint, the odd
grade and the weighted mass at any prescribed raw date, in sum
norm with a rapidly decreasing error. At dates up to
\(e^{0.4l}\) we obtain an elementary exponential error. At all
dates we use LP for a weaker, superpolynomial error. The translate
uses two extra halvings on the signed fixed point. At explicitly selected
dates it can be replaced by the ordinary neighboring block
\(3^j+y\) for every tested entry. A positive sum over a sparse
set of these blocks has a limit proportional to the overall
surviving mass. We do not show that this limit vanishes.

Use [SIBLINGS](SIBLINGS.md), the value of c from [PEAK](PEAK.md)
and the separation argument of [RANKS §2](RANKS.md). The analytic
input for unrestricted dates is the LP comparison cited in
SIBLINGS §1. Only the existence, positivity and rapid convergence
of \(c_l\) from PEAK §1 are needed. The finite maximum certificate
is unnecessary for this result. Sections 4–5 also use
[TRIT §3](../harmonic/TRIT.md) and, for the interpretation of
the overall limits, the simple-path and positive-density inputs of
TRIT and [CURRENT](../harmonic/CURRENT.md).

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
 L=\lfloor l/1024\rfloor,\qquad
 a_1=\lfloor l/4\rfloor,\quad a_2=\lfloor l/2\rfloor,\qquad
 Z=-1+\tfrac12(3/2)^{a_1}+\tfrac14(3/2)^{a_2}.
\]
Only ordinary positive odd inputs \(1\le x\le2^L\) are used.
For any raw date \(n\ge1\) define a ternary shift and a window
of positive integer pairs by
\[
        s=2^{-n}(Z-x)\bmod3^{l+1},\qquad
 \mathcal W_{n,l}=\{(j,y):1\le j\le n,\quad
                   2^{-L}\le 3^j2^{-n}/y\le1\}.
\]
If \(n\ge L\), then \(y\le3^j\) automatically. Define an array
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
Here \(c=\lim_l(2/3)^l\Delta_l(-1)>0\). There is also
an absolute \(\rho>0\) for which the left side is bounded by
\[
                   O(e^{-\rho l}+l n(2/3)^l)                    \tag{1a}
\]
without any mixing input. This gives exponential accuracy for
\(n\le\exp((\log(3/2)-\epsilon)l)\) at each fixed
\(\epsilon>0\). If the window and source range use
\(\lfloor\sqrt l\rfloor\) instead of L, the same proof by
restriction gives (1), with a possible additional
\(O(2^{-\lfloor\sqrt l\rfloor})\) in (1a) for omission
of the matching term.
The same estimates hold if each K entry is replaced by its
absolute value or its positive part. In particular for any fixed escaping odd x,
at all sufficiently large l, **simultaneously at every**
\(n\ge1\) the unique largest entry gives its exact grade and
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
This identity uses only inversion of the final j gaps at y,
which works at every positive y, including \(y>3^j\).
There is absolute convergence for each pair, and the window
is finite. For the all-date bound we use signed cancellation to discard
the largest u, then an absolute estimate for intermediate u.

For fixed u, \(3^{Q_t(u)}2^{-n}/T^tu=2^{t-n}U_t(u)/u\).
This quantity increases at every step by a factor in
\([3/2,2]\). Thus at most \(O(L+1)\) dates t contribute
in the entire window. Every such date has \(t-n\ge-L\).

### Two tail cutoffs

For (1a) use a purely elementary truncation. In an octave
\(2^i\le u<2^{i+1}\) with \(i\ge8n+4l\), a contributing date
must have \(t\ge i+n-L\) by the affine lower bound
\(3^j2^{-t}u\le y\le 3^j2^{L-n}\). Thus
\(Q_{\lfloor i/2\rfloor}(u)\le n\le i/8\).
The binomial tail on a complete binary period is exponentially
small in i. Using \(|b_l|\ll1\) by SIBLINGS (6) and summing over
the \(O(L+1)\) possible dates per u costs exponentially little
in l, even in absolute value.

For the uniform bound (1), (1a) suffices when \(n<L\).
For \(n\ge L\) we use signed cancellation. The contribution in
sum norm from \(u\ge2^{C_B l}\)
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

Put \(d=t-n\). In the octave a contributing date satisfies
\(d\ge i-L\), since \(2^d U_t(u)/u\ge 2^{-L}\).
Its weight is bounded by \(\min(2^{-i},2^{-d})\) by the upper
window condition. For given d, the translate
\(\xi=2^{n+d}s\) is fixed. Thus (3) bounds the absolute cost,
summed over all \(d\ge i-L\), by
\[
                      O((1+L)(2/3)^{h_i}).
\]
The sum on \(L\le i<C_B l\) is exponentially small in l.
For the elementary cutoff \(L\le i<8n+4l\), summing this bound
costs \(O(e^{-\rho l}+l n(2/3)^l)\) with some \(\rho>0\).
For \(1\le u<2^L\), terms with \(d>2L\) cost \(O(2^{-L})\)
in all by the bound \(2^{-d}\). Thus in (2) it remains to
consider only
\[
                   1\le u<2^L,\qquad -L\le d\le 2L .            \tag{4}
\]

## 3. Why two separated extra halvings suffice

For (4) the argument of \(b_l\) in (2) can be represented by
the exact dyadic \(z'=u+2^d(Z-x)\), since \(b_l\) has period
\(3^{l+1}\). We claim uniformly that, for some absolute \(\rho'>0\),
\[
          b_l(z')=\tfrac38 c\,\mathbf1_{(u,d)=(x,0)}
                             +O(e^{-\rho' l}).                   \tag{5}
\]
The key here is to exclude competitors at **earlier** dates,
including \(d<0\), not covered by RANKS (6).

Use chronological gaps \(F_g(v)=(3v+1)2^{-g}\).
Set \(k=l-\lfloor l/4\rfloor\). Expose the final k gaps
of \(b_l(z')\), truncating their total excess at L.
This costs \(O(e^{-c'L})\) for some absolute \(c'>0\)
by SIBLINGS (6) and boundedness of the remaining row.

For a retained legal suffix w, the inverse \(v=F_w^{-1}(z')\)
is a **signed odd integer**. Indeed the denominator of \(z'\)
divides \(2^{a_2+2+L}\), so \(2^{k+r(w)}z'\) is even.
Subtracting the odd intercept numerator and dividing by \(3^k\)
is integral by legality. Moreover
\[
  |z'|\ll2^{3L}(3/2)^{a_2},\qquad
  |v|\le 2^L(1+(2/3)^k |z'|)\le2^{L+1}
\]
by the intercept bound of SIBLINGS §2. If \(v\ne-1\),
\(b_{l-k}(v)\) is exponentially small by SIBLINGS (7) since
\(|v|\le e^{(l-k)/10}\). All coefficients sum to \(O(1)\).
Hence only suffixes satisfying
\[
                       F_w(-1)=z'                                \tag{6}
\]
as dyadics can contribute beyond the exponential error.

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
This is RANKS (4). We show exact equality separately on the
three groups of distances cut at
\(h_0=\lfloor l/8\rfloor,\ h_1=\lfloor3l/8\rfloor\),
putting distances strictly below a cut on its lower side.
The argument here also handles a number of extra halvings
linear in l.

Put \(a_0=0\),
\(z_0=m-1,\ z_1=m-1+2^{d-1}(3/2)^{a_1}\). For \(i=0,1\),
\(z_i\equiv z'\pmod{3^{a_{i+1}}}\). Thus the final
\(a_{i+1}\) gaps of w are legal at \(z_i\).
After the last \(h_i\) inverse gaps the argument \(v_i\)
is a signed odd integer. In fact the denominator of \(z_i\)
divides \(2^{a_i+1+L}\), and \(h_i>a_i+1+L\). Also
\[
  |v_i|\le 2^L(1+(2/3)^{h_i}|z_i|)\le2^{L+1},
                   \qquad |z_i|\ll 2^{3L}(3/2)^{a_i}.
\]
There remain \(q=a_{i+1}-h_i\) legal inverse gaps with
excess at most L at this signed integer. If \(v_i\ne-1\)
their normalized coefficient is at most
\[
                          (3/4)^q|v_i|<2^{-L}.
\]
Indeed as in SIBLINGS (7) the product along this inverse
word is at most \((9/8)^q\), since a negative path ending
away from \(-1\) avoids it. Dividing by the source magnitude
and normalizing by \((2/3)^q\) gives the bound.
But the coefficient is \(2^{-r}\) with \(r\le L\).
This contradiction gives \(v_i=-1\). Consequently the terms
at distances below \(h_i\) on the left of (7) sum exactly to
\(z_i+1\), proving the two partial identities. Subtraction
gives the group identities.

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
The remaining \(l-k\) gaps for these suffixes therefore give
exactly
\[
                       (2^{-2}+2^{-3})b_{l-k}(-1)
\]
for the matching pair and zero otherwise, up to the exponential errors.
Exponential convergence in PEAK §1 proves (5).

The weights in (4) sum to \(O((1+L)^2)\) by \(U_t(u)/u\le1/u\).
Thus the errors in (5) remain exponentially small.
The desired term at \(u=x,\ t=n\)
belongs to the window unless \(U_n(x)/x<2^{-L}\), by the
identity \(3^{Q_n(x)}2^{-n}/T^nx=U_n(x)/x\). In that case
its omission costs \(O(2^{-L})\). This proves (1) and (1a), decreasing \(\rho\) as needed.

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

## 5. A trit threshold distinguishing the standard cycle

The elementary exponential estimate also permits a threshold
which distinguishes extra cycles from convergence to 1. This uses
a source-dependent translate. It is a finite trit representation,
with no computational speed advantage claimed over iteration.

Take \(l=n^2\) and any odd \(x\le 2^{n/2}\). Use the shift s
from §1 and form
\[
 B_n(x)=x\sum_{j=1}^n\sum_{3^j 2^{-n}\le y\le3^j}
             (2/3)^l \frac{|\Delta_{j+l}(y+3^js)|}{y}.
\]
There is an absolute \(c_1>0\) such that uniformly in these x,
\[
       B_n(x)=\tfrac38 c U_n(x)+O(e^{-c_1 n^2}).                  \tag{12}
\]
Indeed \(L\ge n\) for large n, so this is a restriction of
(1a) multiplied by x. It retains the matching pair since
\(U_n(x)/x\ge(3/4)^n2^{-n/2}\ge2^{-n}\).
The absolute error in (1a) absorbs the factor x. The same
argument shows that **the unique largest absolute entry** in
this restricted sum is at \((Q_n(x),T^n x)\) for all sufficiently
large n, uniformly over all these odd inputs.

Put \(I_n(x)=\mathbf1_{B_n(x)>(7/8)^n}\). For large n we have
\[
 \begin{array}{c|c}
 \text{No visit to 1 through n}&I_n(x)=1\\
 \text{A visit to 1 by }\lfloor n/32\rfloor&I_n(x)=0 .
 \end{array}                                                     \tag{13}
\]
Indeed a trajectory missing 1 has all odd states at least three
and hence \(U_n(x)\ge(9/10)^n\). Upon reaching 1 it alternates
between 1 and 2. Arrival by the earlier cutoff gives
\(U_n(x)\le(3/4)^{\lfloor31n/64\rfloor}\), enough since
\((3/4)^{31}<(7/8)^{64}\). Apply (12).
In particular \(I_n(x)\) tends for every fixed odd x to the
indicator of never reaching 1, including both other cycles
and escape. No LP or asymptotic counting assumption is used
through (13).

### Ordinary proportion

Write E for all positive starts never reaching 1. For any
\(X_n\to\infty,\ X_n\le2^{n/10000}\) we have
\[
          \#\{x\le X_n,\ x\ {\rm odd}:
                    I_n(x)\ne\mathbf1_E(x)\}=o(X_n).
                                                                    \tag{14}
\]
Here we use only the record-cone upper count
[FLOOR (4)](../slopes/FLOOR.md) at the fixed slope \(3/5\),
whose proof uses [TAO (1)](../harmonic/TAO.md).
With the existence of the ordinary density and positivity
on failure from [RC as cited in OCTAVE §1](OCTAVE.md), this gives
\[
              \lim_n\frac2{X_n}
                 \sum_{\substack{x\le X_n\\x\ {\rm odd}}} I_n(x)
                                  =d_E,                            \tag{15}
\]
since \(2x\in E\) exactly when \(x\in E\).

Here are details of (14). Let \(\beta=3/5\),
\(\gamma=\log2-\beta\log3\), \(D_j=\beta j-Q_j\)
and \(N=\lfloor n/64\rfloor\). Take a large fixed m.
On a trajectory staying above m through N,
\[
    (\log3)D_j\le\log(x/m)-\gamma j+j/(3m)\qquad(j\le N)
\]
by multiplying the real corrections. Take \(m\ge1/\gamma\),
so \(D_j<0\) for \(n/128\le j\le N\) because
\((\log 2)/10000<(2\gamma/3)/128\).
At the first maximum through N, the state z therefore has
at least \(n/128-1\) steps left with \(Q_i(z)\ge\beta i\)
at every such prefix. The preceding segment is strict in
the sense of FLOOR §2. In particular
\(m\le z\le X_n+C_\beta\), by the bounded additive correction
at a strict record.

In an octave \([Y,2Y)\) of possible z, take \(k=\lceil\log_2 Y\rceil\),
which is at most \(n/128-1\) for large n. The binomial tail
at k over a complete parity period bounds the number of z by
\(O(Y^{1-\eta})\) with \(\eta=1-H_2(\beta)>0\) and binary
entropy \(H_2\). At each candidate, FLOOR (4) bounds the
preceding sources by \(O(X_n/z)\). Summing over octaves
shows that the trajectories staying above m through N cost
\(O(X_n m^{-\eta})\).

Every convergent input visiting a state at most m by N reaches
1 by \(\lfloor n/32\rfloor\) for sufficiently large n, since
the finite set of convergent states through m has a finite
largest hitting time. The failed inputs are always detected by
(13) for large n. Thus the upper proportion of disagreements
is \(O(m^{-\eta})\). Let m tend to infinity to prove (14).

The remaining problem is an upper bound making the left side
of (15) small. Formula (12) separates the potential limiting
behaviors with an explicit trit statistic and does not decide
which behaviors occur.
