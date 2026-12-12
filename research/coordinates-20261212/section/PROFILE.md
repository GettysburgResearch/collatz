# A positive height profile across the entire real period

**PROPOSED written theorem**, using [MARKED](MARKED.md)
and the inputs of [SHALLOW](SHALLOW.md), including (S).
Let $q\ge1$ be prime to six. Use the continuous folds of
[UNSMOOTHED](../backward/UNSMOOTHED.md), $D_d^q$ of
[PLATEAU](PLATEAU.md), and write
$$
  U_D^q(u)=-\sum_{d=1}^D D_d^q(u)
   =q^{-1}\sum_{a=0}^{q-1}(B_D-B_0)(u+2\cdot3^D a/q).
$$
The equality follows by permutation on all the lower periods.
With $X_q$, the positive source s and survival factors of
[SURVIVAL](SURVIVAL.md), form a decreasing function for $u>0$,
$$
   H_D^q(u)=\frac1q\sum_{j=0}^{D-1}
         \sum_{x\in X_q}s(x)c_{j+1}(x)\,1_{u<S^j x}.
$$
Then, with either choice of sign and a common constant,
$$
  \boxed{\displaystyle
    \int_1^{3^D}|U_D^q(\pm u)-H_D^q(u)|\,\frac{du}u
                                          \ll D .}                 \tag{1}
$$
In particular for every measurable $|\omega|\le1$ the
integral against $\omega(u)\,du/u$ differs by $O(D)$ from
$$
   \frac1q\sum_{j<D}\sum_{x\in X_q}
     s(x)c_{j+1}(x)\int_1^{\max(1,\min(3^D,S^j x))}
                                             \omega(u)\,\frac{du}u.
$$
No smoothness or fixed support is required. For an integer
escape with odd states $y_i$, the main term with $q=1$,
$\omega=1$ is at least $c\sum_{i<D}\log y_i-O(D)$, hence
$\gg D\log D$. Indeed one may start the escape at a
sufficiently large trit unit of positive s-weight by SHALLOW.
Survival there has a positive limit by reciprocal packing
and $y_i+1\le(3/2)^i(y_0+1)$. A bounded shift of the dates
costs $O(D)$.

The estimate describes the real translation side of
[OFF_INTEGER](../backward/OFF_INTEGER.md). By itself it
does not control the sum of the arithmetic samples there.

## 1. The signed height profile of one layer

Use $j=d-1$, $a=A_j$, $y=S^j x$, $H=V_{j+1}$ and $b(v,x)$
as in PLATEAU. Thus $H\ge1/3$, $y+1/3=a(x+H)$.
Here H without indices is an additive correction.
For an odd signed input put
$$
 F_x(v)=\frac{b(v,x)}{v+H}\quad(v>0),
                 \qquad F_x(v)=0\quad(v\le0).
$$
The exact formula there is
$-D_d^q(\pm u)=q^{-1}\sum_x F_x(x\pm u/a)$.
It is summed in source octaves. Define
$$
      P_j^q(u)=q^{-1}\sum_{x>0}F_x(x)\,1_{u<y}.
$$
All input sums here use odd numerators over q. We claim
$$
       \int_1^{3^{j+1}}|-D_{j+1}^q(\pm u)-P_j^q(u)|
                                     \,\frac{du}u\ll1 .           \tag{2}
$$
We prove rapid summability in both signed octaves
$X\le |x|<2X$, $X=2^m$ large. More precisely their separate
errors in (2), with the absolute value outside the sum
on each octave, are $O_A(m^{-A})$ for any fixed A.
We can impose an extra upper cutoff on y in $P_j^q$
when proving convergence of that series, by the same
argument as PLATEAU (5) at zero with a terminal interval.

Here are elementary bounds used below. Uniformly for
$x\ge1$, $0<r<1/2$, and $|\delta|\le rx$,
$$
              |F_x(x+\delta)-F_x(x)|\ll r^\alpha/x               \tag{3}
$$
for some $\alpha>0$. Use the relative concentration
bound of [LOG_MULTIPLIER §5](../backward/LOG_MULTIPLIER.md)
for the stationary B, since the first-trit factor costs at
most three, and compare the denominators. Also
$|b(v,x)|\ll\min(v,1)$ for $v>0$ by the first gap.
For $0<|x|\le2$ the integrated error with $0<u<\infty$
is bounded individually. To see this, set $w=u/a$.
At $w<|x|/2$ use absolute Hölder concentration at distance
w for positive x, where $u<y$, and vanishing for negative
x. On $|x|/2\le w\le 4$ the integrand is $O(w)$.
Above four, any active first term costs $O(1/w)$, and
a retained step term also costs $O(1/w)$ since $y/a>w$.
This handles all bounded inputs with the given normalization.

## 2. The resonant translations

Work on one large signed octave. Group the inputs by
$t=t_j$ and use $r=u/(aX)$ separately in each group.
We take absolute values after summing **within** t and
then sum the bounds over t. The upper cutoff is now
$r\le 3\cdot2^t/X$, independent of x in the group.
For $r<m^{-B}$ the error per input is $O(r^\alpha/X)$
by (3), or zero, and for $r>m^B$ it is $O(1/(rX))$
as above. Here B is a large power chosen in terms of A.
At intermediate r the error integrated against $dr/r$
is at most $O_B(m/X)$ per input even without cancellation.
Indeed the only possible singular range has
$v=x\pm rX$ close to zero, where $r\asymp1$ and
$\int_0^{4X}dv/(v+1/3)\ll m$.

Put $k=\lfloor m/16\rfloor$. If $j<k$, the intermediate
range requires $t_j>m/2$ for large m. Its proportion is
exponentially small by the parity test on $\lfloor m/2\rfloor$
bits and the complete binary periods in the octave.
The crude integrated estimate suffices here.

Now let $j\ge k$. Except on an exponentially small
proportion, $t_k\ge1.9k$, by the opposite binomial tail
on at most $2k$ bits. Consequently
$$
                 H\ge2^{t_k}3^{-k-1}\ge X^{1/100}
$$
on the good set, for large m. The part of the first
term with $0<v<X^{1/200}$ thus costs exponentially
little in m after integration and normalization,
using $dr=dv/X$ up to sign. On the exceptional set
use the crude integrated estimate for this part.
We need impose no exceptional-set restriction in
any of the following cancellations.

For the rest, fix r in the intermediate range and
partition $v=x\pm rX\ge X^{1/200}$ into dyadic intervals
$[W,2W)$ starting at $X^{1/200}$. There are $O_B(m)$
intervals and $W\ll (1+m^B)X$. On each one the first
term can be replaced by
$$
               \psi(x)\,\frac{a}{y\pm a rX+1/3},
             \qquad \psi(x)=\rho_1(x)-1.
$$
The error after summing over t and normalizing is
$O(W^{-1/2})$ per interval by the square-root moment
and the count $O(qW)$ of possible inputs.
The multiplier is at most $1/W$. The step term for
positive x similarly uses $\psi(x)a/(y+1/3)$ with
the test $y>a rX$ and multiplier at most $1/X$.

For clarity, the interval on x just obtained is
independent of t. We can save every power of m in
the sum against $\psi(x)$ even with the t groups
kept separate. To check this for an interval of
width at most W, discard the interval if shorter
than $Wm^{-B'}$ for a sufficiently large $B'$,
at normalized cost $O(m^{-B'}+1/W)$. Otherwise use
[SURVIVAL §3](SURVIVAL.md) with
$h=\lfloor m/10000\rfloor$ initial gaps. This works
on any such translated interval, since
$W\ge2^{m/200}$, $2^{8h}\ll W^{1/2}$, and in that
argument the errors from moving the endpoints and
from incomplete periods depend only on the width.
Equivalently run it at exponent $16h$, divide a
longer interval into equal parts of comparable
width $2^{16h}$, and use the same bound on each.
The same reasoning uses W equal to X for the step.
The output $(t_h,S^h x)$ determines t and y, so
one may include arbitrary signs depending on t
to obtain the sum of the absolute values of all
groups. Clip the scaled test to the unit disk if
necessary off the observed support. Use this also
for the r cutoff depending on t. Taking all powers
large enough absorbs the number of intervals and
the $O_B(\log m)$ cost of integration. This proves (2).

## 3. Extending the layer comparison to the final period

The periodic mean of $|D_d^q|$ is $O_A(d^{-A})$.
By the triangle inequality it suffices to take $q=1$.
Here are details for the real cutoff in this assertion.
Uniformly in v,
$$
       \int_{\mathbb Z_3}
          |K^{[d]}(v,z)-K^{[d-1]}(v,z)|\,dz\ll_A d^{-A}.         \tag{4}
$$
In the real series retain only the first
$l=\lfloor d/4\rfloor$ gaps. Changing the cutoff costs
exponentially little on average by absolute Hölder
concentration and the exponentially small square-root
moment of the omitted tail. Conditional on those gaps,
the remaining trit class is given by the next $d-l$
gaps, after an affine identification of the cylinder.
The last trit can be made uniform by MARKED (1),
discarding the extra trit there. This proves (4).

Truncate the harmonic fold of the difference at
$v=2^{4d}$. Its mean absolute value is bounded by
half the integral of (4) against $dv/(v+1/3)$ up
to this cutoff. The tail costs $O(3^d2^{-2d})$
uniformly, by replacing the cumulative functions
by the unrestricted densities and summing the remaining
mean-zero periodic harmonic tail, as in OFF_INTEGER §1.
This proves the asserted bound on the periodic mean.

For $u>3^{j+1}$ the step in $P_j^q(u)$ requires
$x+1\ge (2/3)^j(y+1)>3\cdot2^j$. Therefore its
absolute sum **after grouping in octaves** is
$O_A((1+j)^{-A})$, by PLATEAU (5) with zero shift
and the terminal interval $y>u$. The same integral
bound up to a logarithmic length factor holds for
the periodic layer by its mean absolute value,
starting at half a period. Thus (2) gives
$$
 \int_1^{3^D}
   \left|U_D^q(\pm u)-\sum_{j<D}P_j^q(u)\right|\,\frac{du}u
             \ll \sum_{j<D}\big(1+D(1+j)^{-2}\big)\ll D .        \tag{5}
$$


## 4. Telescoping away the sign

Write $g(v)=G(v)/v$ on the positive axis and let
$\mathcal V$ be the weighted odd transfer of SURVIVAL.
On the grid
$$
   \frac{b(x,x)}x=\mathcal Vg(x)-g(x),\qquad
                  s(x)=\mathcal V M(x)-M(x).
$$
Moreover $F_x(x)=c_{j+1}(x)b(x,x)/x$ for $x>0$.
With a finite terminal interval $I=(u,Y]$, the
difference of the two cumulative step profiles is
therefore exactly
$$
   q^{-1}\sum_{y\in X_q\cap I} c(y)
           \big[\mathcal V^D(g-M)(y)-(g-M)(y)\big].               \tag{6}
$$
Indeed each date j transfers $j$ times and then tests
by $c(y)1_I(y)$. At fixed terminal y all these sums
are absolutely convergent, by the stationary identity
for g and monotone comparison for M in SURVIVAL.

We show that each endpoint in (6) costs $O(1)$ uniformly
in the interval, q and the date n of that endpoint.
In source coordinates it is
$$
 q^{-1}\sum_{x>0}(g(x)-M(x))c_{n+1}(x)\,1_I(S^n x).
$$
Bounded inputs cost $O(1)$. In a large octave $X=2^m$
replace $g-M$ by $(1-\rho_l(x))/x$ for
$l=\lfloor m/100\rfloor$, at normalized cost $O(m^{-3})$
by SURVIVAL (6). For $n\ge k=\lfloor m/16\rfloor$
use exactly the argument of SURVIVAL (7)–(8), telescoping
in the trit depth. The test at a lifted input w with
$S^i w=x$, $i<l$, after incorporating $c_i(w)$, is
$$
         c_{n+i+1}(w)\,1_I(S^{n+i}w).
$$
The first k factors may be replaced by one at the same
exponentially small cost as there on $t_k\le m/2$,
since the lifted input has size at least $X/3^l$
up to the small endpoint change. The remaining test
is bounded and determined by $(t_i,t_k,S^k w)$.
Thus the same one-extra-trit bound applies.

For $n<k$ discard $t_n>m/2$ using the complete binary
periods and the fair binomial tail. To include
$\rho_l$ in this estimate, the joint period in the
numerator, dividing $2^{\lfloor m/2\rfloor+1}3^l$,
is much shorter than $qX$. Its complete blocks give
exact independence and $\rho_l$ has mean one.
For each remaining word the input uses one progression
of numerator step $2^{t_n+1}$ restricted to an interval.
The partial sums of $1-\rho_l$ on this progression are
$O(3^l)$ by periodicity and nonnegativity. The other
factor $c_{n+1}(x)/x=1/(x+V_{n+1})$ decreases along it
since $V_{n+1}$ depends only on this word. Summation
by parts costs at most $O(3^l/X)$ per word and there
are $O(2^{m/2})$ words. This finishes the endpoint bound.

Letting Y increase in (6) is now legitimate by the
summable octave bounds, also for the signed steps.
It gives $|\sum_{j<D}P_j^q(u)-H_D^q(u)|\ll1$.
Together with (5) this proves (1).
