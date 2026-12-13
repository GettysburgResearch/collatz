# Consecutive primes at distance at most 246 in every component

**PROPOSED written theorem with a finite integer certificate.**
For the shortcut Collatz map $T(2v)=v,\ T(2v+1)=3v+2$ on the
positive integers, take any component C under meeting with
possibly different dates. There is a constant $c>0$ such that
for every sufficiently large N at least
$$
                        \gg_C N/(\log N)^{50}
$$
integers n in $[N,2N-246]$ have both properties below.

* The interval $[n,n+246]$ contains at least two primes.
* All the integers within $\exp(c\sqrt{\log N})$ of n are
  in C and share the same state and odd count at shortcut
  date $\lfloor(\log_2 N)/4\rfloor$.

In particular the prime pair can be taken consecutive, and
the gap bound does not depend on the component. One can
impose the additional arms and descendant intervals of
[CLUSTERS](CLUSTERS.md), and the whole
[PROGRESSIONS](PROGRESSIONS.md) result applies with
$m=1,\ k=50,\ D=246$. The inputs are as in
[SPLIT](SPLIT.md). This matches the classical span 246 of
[Polymath, Theorem 1.4(i)](https://arxiv.org/pdf/1407.4897v4)
in the proposed marked setting. No claim of a smaller global
prime gap or of a specified prime pair is made.

We use the bilinear split and auxiliary test in SPLIT, but
allow one large coordinate on both sides of the test. The
numerical argument uses a sum of just two products multiplied
by functions of the total. All integrals and upper bounds
in the certificate can be computed with integers.

## 1. Resolving one exceptional coordinate

Write $S(x)=\sum_j x_j$ and $g(x)$ for the largest gap
between successive subset sums, as in [SPLIT (1)](SPLIT.md).
Use constants
$$
     k=50,\quad n=1000,\quad e=36,\quad v=n+e=1036,\quad
     u=n-e=964,\quad b=640,\quad c=u-b=324,\quad z=2.
$$
Here n is a mesh parameter. All coordinates in §§1–4 will
be measured **in mesh units**. Take a real symmetric function
$F(t)$ of k nonnegative coordinates, supported on
$$
   S(t)\le v,\qquad \max_i t_i\le b,\qquad
                \#\{i:t_i>c\}\le1 .                              \tag{1}
$$
For $y=t_{\ne i}$ put $P_i(y)=\int_0^\infty F(t)\,dt_i$ and
let $y^-$ omit one largest coordinate of y. Restrict the
outer integral in $J_i=\int P_i^2$ to
$$
   S(y)\le u,\qquad g(y^-)\le z+2(u-S(y)),                         \tag{2}
$$
calling the result $J_i^*$. With $I=\int F^2$, the criterion
in mesh units is
$$
                  \frac{\sum_i J_i^*}{n I}>4+z/n.                 \tag{3}
$$

We justify the change from SPLIT. We may impose the last
two restrictions of (1) on y since otherwise $P_i=0$.
Write $x=t_{\ne i}$ for any projection of a point of the
original support. Let $X=S(x)$, $Y=S(y)$, $a=v-X$,
$d=u-Y$, both nonnegative. From (1) and $3b\le 2n$,
$$
           g(x)\le\max(c,2b-X)\le c+2a,\qquad
                           S(y^-)\ge c-d .
$$
The first inequality follows by adding the largest coordinate
last. Order the combined vector by first taking $y^-$,
then x, then the omitted largest coordinate of y. The first
gap bound is (2). Adding x contributes gaps at most
$g(x)-S(y^-)\le2a+d$, apart from the existing gaps and zero.
The last possible new gap is at most $b-X\le a$ since
$b\le v$. Thus
$$
                   2S(y,x)+g(y,x)\le 4n+z.                       \tag{4}
$$
For two allowed auxiliary vectors $y,y'$ start with $y^-,(y')^-$
and append their two largest coordinates at the end. The
gaps in the first two pieces are at most $z+2d+2d'$, with
$d'=u-S(y')$. The other gaps are at most
$b-2c+d+d'\le2e+d+d'$ by $3b\le2n$. This again gives (4).

Apply [SPLIT §2](SPLIT.md#2-an-asymmetric-variational-criterion)
to the normalized test $F(nt)$, using (2) in mesh units for
the auxiliary test. Its ratio of integrals is the left side
of (3). Both modulus checks in that proof now follow from
(4), since one may scale by a further factor strictly below
$1/(4+z/n)$ with positive margin. The support bounds on
the untested square and on both prime terms use the same
$e/n$ enlargement as there. Taking the tuple displayed in
[check_246.py](check_246.py) therefore suffices.

## 2. The exact test

Use the integer arrays $p_l(j),f_l(j)$ for $l=0,1$ defined
by P0, G0, P1, G1 and the two interpolation grids in
[check_246.py](check_246.py). Each array is specified by knots.
At indices between knots take linear interpolation rounded
down, **including** at negative values. Regard the arrays
as functions constant on each $[j,j+1)$, zero outside
$[0,v)$ and $[0,b)$ respectively. On (1) take
$$
                   F(t)=\sum_{l=0,1}
                         p_l(S(t))\prod_i f_l(t_i),
$$
zero elsewhere. The values arose by optimizing a discretized
two-product model with a free function of total height in
each term. The certificate uses just the listed integers.

For an ordered pair $l,h$ of terms let
$$
     R(t)=f_l(t)f_h(t)\mathbf1_{0\le t<c},\qquad
     U(t)=f_l(t)f_h(t)\mathbf1_{c\le t<b}.
$$
Use A and B for the two polynomials whose coefficients are
the first differences of their cell values, taken from zero
and returning to zero. For any polynomial C define
$$
     V_j(C,s)=\sum_{i<s} [X^i]C(X)\,(s-i)^j,\qquad s\ge0.
$$
In particular $V_0(1,s)$ is 1 for $s>0$ and 0 at zero.
For a product of j step functions, with C the product of
their difference polynomials, its integral where the sum of
the j inputs is below s equals $V_j(C,s)/j!$. Indeed expand
the step functions as sums of indicators of half lines and
translate the corresponding simplices.

On k coordinates at most one can be large, so use
$D=A^{k-1}(A+k B)$. This pair of terms contributes
$$
        \sum_{j=0}^{v-1} p_l(j)p_h(j)
                 (V_k(D,j+1)-V_k(D,j))                            \tag{5}
$$
to $k! I$.

## 3. Integrating the marginals

For $s=S(y)$ let $Q_{l,t}(s)=\int_0^t f_l(x)p_l(x+s)\,dx$
for $t=b,c$. These are continuous piecewise linear functions,
with values at integer j given by
$\sum_{i=0}^{t-1} f_l(i)p_l(i+j)$. They correspond respectively
to no large coordinate or exactly one large coordinate among
the remaining $k-1$ inputs. Integrate over $S(y)\le u$ for
now, ignoring the gap test. The two cases use polynomials
$$
                    C_0=A^{k-1},\qquad
                    C_1=(k-1)A^{k-2}B .
$$
Write $Q,W$ for $Q_{l,t},Q_{h,t}$ and C for the appropriate
polynomial. In this case the contribution to $(k+1)!$ times
the marginal integral for one i is
$$
 \begin{split}
     &k(k+1)Q(u)W(u)V_{k-1}(C,u)\\
     &\quad +(k+1)\sum_{j=1}^u
         \Delta (QW)'(j)\,V_k(C,j)\\
     &\quad +2\sum_{j=1}^u
           (Q'_{j-}W'_{j-}-Q'_{j+}W'_{j+})V_{k+1}(C,j).            \tag{6}
 \end{split}
$$
Here $\Delta$ denotes the right derivative minus the left
derivative, using zero right derivatives at u. To see this
integrate $QW$ against $d V_{k-1}(C,s)/(k-1)!$ on $[0,u]$.
Integrate by parts, then separately on each unit interval
twice more. The first boundary gives the first line.
The internal boundaries from the first derivative and the
terminal left derivative give the second line. On each interval
the second derivative equals twice the slope product, giving
the last line. Sum (5) and (6) over all ordered pairs, using
both cases in (6).

## 4. An upper bound on the excluded part

If (2) fails through its gap test, order the $k-1$ coordinates
of y from largest to smallest, ignoring ties of measure zero.
For some $q\ge2$ the q-th largest coordinate $t$ satisfies
$$
        t>w+z+2\rho,\qquad w=\sum_{j>q}y_j,\quad
                                   \rho=u-S(y)\ge0                \tag{7}
$$
in the sorted notation, by SPLIT (1). In particular $t\le c$.
With $s=\lfloor w\rfloor$ we have
$$
    s<\min(c-z,u/(q+1)),\qquad
    \rho<L_{q,s}:=
        \left\lceil\frac{u-(q+1)s-qz}{2q+1}\right\rceil .
$$
These follow from $qt+w\le u-\rho$.

For an upper bound use the elementary inequality
$(a+b)^2\le2a^2+2b^2$ on the two terms of $P_i(y)$.
Consider term l separately, using $A$ with $h=l$.
The squared value of either marginal function is bounded by
$$
       M_{q,s,l}=
        \max_{\substack{u-L_{q,s}\le j\le u,\ j\ \mathrm{integer}\\
                        t'\in\{b,c\}}} Q_{l,t'}(j)^2 ,
$$
since the functions are piecewise linear. Put
$R_l(j)=\sum_{i=j}^{b-1} f_l(i)^2$.
For $q\ge3$ bound the integral over the q large coordinates
by $B_{q,s,l}=R_l(s+z)^q$. At $q=2$ one can save by using
the lower bound on the **largest** coordinate forced by (7).
For $j=\lfloor t\rfloor$ and largest coordinate y' we have
$2y'>2u+z-3t-w>2u+z-3j-s-4$. Also $y'\ge t$ and
$y'\le u-s-j$. Thus we may take
$$
  B_{2,s,l}=2\sum_{s+z\le j<c} f_l(j)^2
                  (R_l(a_j)-R_l(b_j)),
$$
where $a_j=\max(j,\lfloor(2u+z-3j-s-4)/2\rfloor)$,
$b_j=\min(b,u-s-j)$, omitting terms with $a_j\ge b_j$.
The factor 2 accounts for the two orders.

For the $r=k-1-q$ smaller coordinates use the bin on w
and ignore all other restrictions except that these entries
are at most c. The total cost for a single i, after multiplying
by $(k+1)!$, is at most
$$
  2\sum_l \sum_{q=2}^{k-1}
       \binom{k-1}q \frac{(k+1)!}{r!}
       \sum_s
          \big(V_r(A^r,s+1)-V_r(A^r,s)\big)
                                   M_{q,s,l} B_{q,s,l}.            \tag{8}
$$
Use the stated range of nonnegative s with $L_{q,s}>0$.
When $r=0$ the convention on $V_0$ counts the mass at zero.

## 5. Reproduction

Run from this directory with either command.

~~~sh
python3 -B check_246.py
python3 -O -B check_246.py
~~~

Both gave the same output.

~~~text
independent small box integrals agree
raw ratio, loss bound and lower bound in billionths (4004021860, 1596088, 4002425771)
~~~

The script computes polynomial powers by the derivative
recurrence in SPLIT, and the $V_j$ by convolution with the
sequence of positive integer j-th powers. For this sequence
the generating function has denominator $(1-X)^{j+1}$,
with the numerator obtained by applying $X\,d/dX$ j times
starting from $X/(1-X)$. The small controls compare directly
with convolution, and for $k=4$ independently integrate a
signed example on unit boxes. The script checks admissibility
at every modulus through k.

The first two printed integers on the last line are the floors
of $10^9$ times the ratio from (6), summed over i and normalized
by $nI$, and the corresponding upper bound on the loss from
(8). The final value uses the difference **before rounding**.
The resulting lower bound $4.002425771$ exceeds
$4+2/1000=4.002$, as required. This checks a finite inequality.
Analytic transfer to components and the asymptotic sieve
estimates remain written or external arguments.
