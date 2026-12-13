# A two-coordinate spectrum from finite rational squares

**PROPOSED written theorem.** On positive integers put
$T(2u)=u,\ T(2u+1)=3u+2$ and
$Q_n(x)=\#\{0\le t<n:T^tx\text{ odd}\}$.
Define a finite array for $n\ge0$ by

\[
 F_n(k,y)=\sum_{\substack{1\le x\le 4^n\\ Q_n(x)=k,\ T^nx=y}}\frac1x,
 \qquad (k,y)\in\mathbb Z\times\mathbb N_{>0}.
\]

Extend by zero for $n<0$. Keep every endpoint, including 1 and 2.
Use the time and grade difference
$G_n(k,y)=F_{n+2}(k+1,y)-F_n(k,y)$.
Then the limit

\[
                   \lim_n \sum_{k,y}G_n(k,y)^2                         \tag{1}
\]

exists and is zero **if and only if** every positive integer visits 1.
Its value remains open. More precisely, the limits of all finite Gram
matrices of time and grade translates of $G_n$ give a torus measure.
Escaping paths contribute exactly its absolutely continuous part.
Extra cycles contribute exactly its singular part. [Two filters](FILTERS.md)
derive separate formulas for both, with explicit constants, using
rational squares even when both types of failure coexist.

The motivating step in
[Lichtman's manuscript](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
is to extract different information from two representations of the same
count, in particular the location and strength of its spectral terms.
Here a one-sided binomial evolution controls approximation in the
physical variables. A quotient of the time and grade lattice then
determines support and the accessible poles. We do not transfer a
finite-field cancellation theorem to the integers. For related
square-sum approaches see
[PR 237, ENERGY](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/ENERGY.md)
and [SQUARE](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/SQUARE.md).
Our observable uses the unmodified $1/x$ and translates **both**
coordinates. The matched shift $(2,1)$ has two roles. It kills the
standard cycle and gives a summable second-order difference in the
evolution.

## 1. Signed source and lattice

Partition starts into components $C$ by whether trajectories intersect,
allowing different times. A component has either a simple escaping ray or
a unique cycle with primitive time period $p$ and $q$ odd departures.
Set

\[
 \Gamma_C=\begin{cases}
  \mathbb Z^2 &\text{for escape},\\
  \mathbb Z^2/\mathbb Z(p,q)&\text{for a cycle}.
 \end{cases}
 \qquad
 K_C=\begin{cases}
 \mathbb T^2&\text{for escape},\\
 \{(z,w)\in\mathbb T^2:z^p w^q=1\}&\text{for a cycle}.
 \end{cases}
\]

Here $\mathbb T$ is the unit circle. Use probability Haar measure $\mu_C$
on the whole group $K_C$, including every connected component. Choose
$o_C\in C$. At a meeting $T^j x=T^l o_C$ put

\[
       g_C(x)=(j-l,Q_j(x)-Q_l(o_C))\quad\text{in }\Gamma_C .
\]

Indeed two meetings can first be continued to the same date on the
$x$ path, after which any difference of dates on the reference path
accounts for whole laps. Thus this label is well defined, and
$g_C(T^r x)=g_C(x)-(r,Q_r(x))$.
In particular equal time, grade and endpoint imply equal component and
label.

The signed source is

\[
 b(x)=\frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}-\frac1{2x},
 \qquad D_C=\sum_{x\in C}b(x)\delta_{g_C(x)}.
\]

Take increasing cutoffs in $x$. These sums converge in the direct
$\ell^1$ sum of the group spaces. In particular $\sum_C\|D_C\|_1<\infty$.
Moreover, with $\widehat{\delta_{(a,b)}}(z,w)=z^aw^b$,

\[
       \widehat D_C(1,1)=\nu d_C>0,\qquad
       \nu=\log 2-\tfrac12\log 3,
\]

where $d_C$ is the logarithmic density of $C$.

Here are the precise written inputs. On any subinterval of
$[2^j,2^{j+1})$, grouping $b(x)$ by $(Q_r(x),T^r x)$ for $r=\lfloor j/4\rfloor$
gives a vector of $\ell^1$ norm $O_A((1+j)^{-A})$ for every $A>0$.
This follows by partial summation of
[PR 237, TAO (1)](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md)
since $b(x)=(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)+O(x^{-2})$.
For short subintervals of length below $2^{j/2}$ the trivial estimate
suffices. Grouping further to $(C,g_C(x))$ proves convergence.
The density identity and positivity follow from
[CURRENT §3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md)
and TAO (2), based on
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
These dependencies and the present argument are written mathematics.

## 2. The spectral identity

For any finitely supported complex array $c_{a,b}$ on $\mathbb Z^2$ put
$P_c(z,w)=\sum_{a,b}c_{a,b} z^{-a}w^{-b}$. Then

\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\ \sum_{k,y}\left|
 \sum_{a,b}c_{a,b}G_{n+a}(k+b,y)\right|^2
  =\int_{\mathbb T^2}|P_c|^2\,d\Lambda,}                              \tag{2}
\]
\[
 d\Lambda=\sum_C
  \left|\frac{1-(z^2w)^{-1}}{1-z(1+w)/2}\right|^2
       |\widehat D_C(z,w)|^2\,d\mu_C .
\]

The point $(1,1)$ may be assigned any finite value in each integrand.
The multiplier has modulus at most 2. Indeed write $w=e^{it}$,
$z=e^{i(s-t/2)}$. Then $z^2w=e^{2is}$ and
$|1-e^{is}\cos(t/2)|^2=\sin^2 s+(\cos s-\cos(t/2))^2$.
Consequently $\Lambda$ is finite. Polarization and uniqueness of Fourier
coefficients of finite measures show that the left sides determine it.

The standard pair has $(p,q)=(2,1)$ so its term vanishes. On any
other positive cycle, all odd states are at least 3. Taking the product
of step ratios gives $q/p\ge \log 2/\log(10/3)>1/2$. Thus on every
nonstandard $K_C$ the character $u=z^2w$ varies even locally at identity.
Positivity of $\widehat D_C(1,1)$ and continuity show that every such
term has positive mass. Cycle groups have ambient Haar measure zero and
there are at most countably many. Escape terms have densities in the
ambient torus. This proves the claims from (2).

## 3. Physical approximation

Write $H_n$ for the untruncated positive-start array. Each of its cells
has at most $2^n$ preimages, so Cauchy gives
$\|H_n-F_n\|_2^2\le2^n\sum_{x>4^n}x^{-2}\le 2^{-n}$.
Write $\pi_s(k)=2^{-s}\binom sk$ for $s\ge0$, extended by zero for
negative $s$ or grades out of range. Convolution below acts in the grade
coordinate. Prepending one step gives for $n\ge1$

\[
 H_n(k,y)=(\pi_1*H_{n-1})(k,y)+
  \sum_{x>0}b(x)\mathbf1_{T^{n-1}x=y}\mathbf1_{k=1+Q_{n-1}(x)} .
\]

Indeed the even predecessor of $x$ has weight $1/(2x)$ and the total
odd predecessor weight is $1/(2x)+b(x)$. Iterating and taking the
difference gives

\[
 H_{n+2}(k+1,y)-H_n(k,y)
 =\frac{L_n(k)}{y}
 +\sum_{x>0} b(x)\sum_{j\ge0}\mathbf1_{y=T^j x}\,
           L_{n-1-j}(k-1-Q_j(x)),                                  \tag{3}
\]
\[
                   L_s(k)=\pi_{s+2}(k+1)-\pi_s(k).
\]

All cellwise sums are finite. The key estimates are

\[
 \|L_s\|_1\le 2,\qquad
 B:=\sum_{s\ge-2}\|L_s\|_2<\infty .
\]

For $s\ge0$ the squared Fourier modulus of $L_s$ is
$\cos^{2s}(t/2)\sin^4(t/2)$, whose integral on $[-\pi,\pi]$ is
$O((s+1)^{-5/2})$ by Gaussian comparison. Hence also the first term
of (3) tends to zero in $\ell^2$.

The sum over $x$ in (3) can be cut off at bounded $x$ with arbitrarily
small $\ell^2$ error **uniformly in $n$**. To see this use one octave or
subinterval as in §1. For $j\ge r$ group first by
$(Q_r(x),T^r x)$. Each group has identical future summands per unit
source, with $\ell^2$ cost at most $B$ by summing over dates. Thus
the contribution costs $O_A(B(1+j_0)^{-A})$ on octave
$[2^{j_0},2^{j_0+1})$, $r=\lfloor j_0/4\rfloor$. For dates $0\le j<r$,
group $b$ instead by $(Q_j,T^j)$. The norm is bounded by
$2^{j/2}(\sum_{\rm octave}|b|^2)^{1/2}\ll2^{(j-j_0)/2}$ by Cauchy.
Convolution costs at most 2 by the first estimate. The sum over these
early dates is exponentially small in $j_0$. Both bounds are summable
over octaves, as required. Any fixed finite combination of translates
obeys the same truncation property by the triangle inequality.

## 4. Passing to the quotient

Now first retain finitely many sources $x$. Cut further to
$-2\le s=n+a-1-j\le S$ in the translate $(a,b)$. The cost for each
source per unit mass is at most $\sum_{s>S}\|L_s\|_2$ for each translate.
With these cutoffs fixed and $n$ large, all endpoints $y$ in a given
component lie on its cycle or on a common simple ray. The map

\[
              (k,y)\longmapsto (C,g_C(y)+(n-1,k-1))
\]

is then injective on the support in question. On the ray the first
coordinate separates states. On the cycle the first coordinate modulo
$p$ does so. For fixed $y$ no two grades differ by a nonzero lattice
vector of time coordinate zero.

The term $L_s(t)$ in the translate has $k+b=1+Q_j(x)+t$.
Its image is precisely $g_C(x)+(s-a,t-b)$. Thus the physical norm
equals the norm on the direct sum of the groups, with each source
convolved with the translates of $\sum_{s=-2}^S\delta_s\otimes L_s$
projected to its group. For each fixed $s$ projection preserves its
slice norm since grades remain distinct, so the kernel converges in
$\ell^2$ with norm at most $B$ on every quotient. Let $S$ grow and
then remove the source cutoff, using §3 on the physical side and
$\ell^1*\ell^2\subset\ell^2$ on the group side.

Finally at $w\ne1$ the geometric series for the kernel transform gives

\[
 \sum_{s\ge-2}z^s\widehat L_s(w)
           =\frac{z^{-2}w^{-1}-1}{1-z(1+w)/2}.
\]

The omitted set has Haar measure zero in every $K_C$ since $p>0$
for cycles. The $\ell^2$ convergence already proved identifies this
pointwise value almost everywhere. Parseval gives (2). In particular
this proof takes no limit of single-orbit odd frequencies.
