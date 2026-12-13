# Uniform variation of a marked first-visit row

**PROPOSED written theorem.** We use the shortcut map
$T(x)=(3^b x+b)/2$, $b=x\bmod2$, and the odd count $q_t$
through t steps. All starts and targets are positive integers.
The external analytic input is [TAO (1)](../harmonic/TAO.md)
from [Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
We combine the first-visit recurrence of
[FIRST §3](../harmonic/FIRST.md) with the interval argument of
[CORRECTION](../bit/CORRECTION.md). We need no estimate of
the time of the first visit. Logarithms are natural except
where a base is indicated.

At y equal to 1 compare [PR 229, ANNULUS §§1–2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md)
on the same first-visit limit. Here the argument applies
simultaneously with a uniform bound to each odd target.

## 1. Statement

Fix an odd target y. Use $\tau(x)$ for its first hitting time
(allow zero) and $H_y$ for the starts that hit y. On $H_y$ let
$$
    k(x)=q_{\tau(x)}(x),\qquad
    V(x)=\frac{3^{k(x)}x}{2^{\tau(x)}y}
        =\prod_{\substack{i<\tau(x)\\T^i x\text{ odd}}}
                         \frac{3T^i x}{3T^i x+1}.
$$
Uniformly $c_0\le V(x)\le1$ with an absolute $c_0>0$ by
the simple-path reciprocal bound in
[ONE_GRADE §1](../renewal/ONE_GRADE.md). Define the measure
$$
     C_{k,y}=\sum_{\substack{x\in H_y\ \mathrm{odd}\\k(x)=k}}
                                       x^{-1}\delta_{V(x)}
              \qquad(k\ge0)
$$
and $C_{-1,y}=0$. These are finite measures. For fixed k
one may sum by $\tau=t$ since $1/x\le 3^k/(c_0 2^t y)$
and there are at most $\binom tk$ words of that type at y.

For a signed measure use $\|\mu\|_I=\sup_I|\mu(I)|$ over
all intervals, allowing either endpoint convention. Then
$$
         \sup_{y\ \mathrm{odd}}\ \sum_{k\ge-1}
                \|C_{k+1,y}-C_{k,y}\|_I<\infty.                  \tag{1}
$$
At each fixed odd y the rows converge in this interval norm
to a positive atomless measure $C_y$ on $[c_0,1]$. Put
$\nu=\frac12\log(4/3)$. For every interval I,
$$
           C_y(I)=\nu\lim_{X\to\infty}\frac{1}{\log X}
               \sum_{\substack{x\le X,\ x\in H_y\\ V(x)\in I}}
                                                 \frac1x .        \tag{2}
$$
In particular $C_y(\mathbb R)=\nu d_y$ for the logarithmic
density $d_y$ of $H_y$. The limit is zero at multiples of
three since their predecessors are only dyadic lifts.
The uniform variation bound does not give a uniform rate of
approach in k. The norm in (1) is weaker than total variation.

## 2. Signed terms

If y is periodic, use L for the least positive return time,
$p=q_L(y)$ and $v=3^p2^{-L}<1$. Omit the term involving p and
v otherwise. For $x\in H_y$ form the signed measure
$$
  A_x=
   \frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}
                      \delta_{(1-1/(2x))V(x)}
       -\frac1{2x}\delta_{V(x)} .
$$
Then
$$
       C_{0,y}=y^{-1}\delta_1,\qquad
       C_{k+1,y}-C_{k,y}
             =\sum_{\substack{x\in H_y\\ k(x)=k}} A_x
                       -\frac{\mathbf1_{k=p-1}}y\delta_v.         \tag{3}
$$
Indeed the initial odd step from $(2x-1)/3$ changes the
product by the indicated factor. It fails to give a first
visit only if that predecessor is y itself. Also summing
$1/(2x)$ over all visits of grade k counts precisely the
reciprocal mass of odd starts at that grade, because all
dyadic lifts of an odd start have the same grade and
product at an odd target.

For every interval of integers $J\subseteq[2^i,2^{i+1})$,
uniformly in y and every $B>0$, we claim
$$
   \sum_{k\ge0}\left\|
              \sum_{\substack{x\in J\cap H_y\\k(x)=k}} A_x
                 \right\|_I\ll_B(1+i)^{-B}.                      \tag{4}
$$
This implies (1) by summing octaves, with the two explicit
boundary masses in (3).

## 3. The interval estimate

Put $Y=2^i$. We first show that, for an interval of length
$\le Y^{-15/16}$ selected separately at each k, the number
of x in $J\cap H_y$ with V in the selected interval is
$O(Y^{1-\zeta})$ for an absolute $\zeta>0$.

Take $t=\lfloor i/2\rfloor$. Visits before t involve at most
$\sum_{j<t}2^j$ starts. The parity bijection on complete periods
and the binomial tail discard $O(Y^{1-\zeta})$ starts with
$q_t> .54t$. On the rest the number of pairs $(q_t,T^t x)$
is $O((1+i)Y2^{-t}3^{.54t})$ by the affine formula, since
the additive term is below $(3/2)^t$, less than the indicated
range. Each pair specifies membership in $H_y$ and k for the
remaining starts. In such a pair V is proportional to x and
the proportionality factor is at least $c_0/(2Y)$ whenever
the pair contributes. Thus there are $O(Y^{1/16})$ possibilities
per pair. Here $(1-.54\log_2 3)/2>1/16$, as needed.

Now test the inner sums in (4) against arbitrary intervals
$I_k$ and signs depending on k. Set $r=\lfloor i/32\rfloor$.
Exclude hits before r at negligible cost. Replacing both
arguments of $A_x$ by $V(T^r x)$ costs $O(Y^{-\zeta})$
after decreasing $\zeta$ if necessary. Indeed the total shift
is $O(2^r/Y)$ by the product formula and $T^j x\ge x/2^j$,
so a change in the interval test requires V near one of
the two endpoints. Apply the preceding count to each
family of endpoints.

The remaining signed test can be read from $(q_r,T^r x)$,
including the zero value for missing the target, allowing
the previously discarded early hits as errors. Its coefficient
is $(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)+O(Y^{-2})$.
Apply TAO (1) on pieces of $2^{4r}$ consecutive integers,
with one remainder, and use partial summation in $1/x$.
The resulting bound is $O_B((1+i)^{-B}+2^{4r}/Y)$.
Taking the supremum proves (4).

## 4. The limit and its mass

The distribution functions converge uniformly by (1).
Since all support is in a fixed compact interval this defines
a positive limiting measure, and taking left limits gives
convergence for all intervals. For a fixed y put
$$
   D(X,I)=\sum_{\substack{x\in H_y,\ x\le X\\V(x)\in I}}1/x,
 \quad F(X,I)=y^{-1}\delta_1(I)-y^{-1}\delta_v(I)
                           +\sum_{\substack{x\in H_y\\x\le X}}A_x(I),
$$
with the same periodic convention as in (3). We may sum
(3) by octave by (4). Thus
$F(X,I)=C_y(I)+O_B((1+\log X)^{-B})$ uniformly for $X\ge2$.
For integer $Y\ge y$ we have
$$
                 2F(3Y,I)=2D(2Y,I)-D(Y,I)-D(3Y,I).               \tag{5}
$$
Indeed the positive terms summed through $3Y$ give all odd
starts up to $2Y$, including y with its correct mark after
the two boundary terms. Remove the even starts in $D(2Y,I)$
using $D(Y,I)/2$. Rounding costs $O(1/Y)$ for real Y.
Integrate (5) at $Y=e^u$ up to $u=\log X$. Each difference
$D(ae^u,I)-D(e^u,I)$ integrates to $(\log a)D(X,I)+O_{a,y}(1)$
by bounded harmonic mass over fixed ratios. This gives (2).

Finally, the right side of (5) uses only starts in $[Y,3Y]$.
The interval count in §3 shows that it tends to zero for
every singleton I. Letting Y grow proves atomlessness.
In particular (1)–(2) apply also to targets on an unknown
cycle without assuming that its period is short.
