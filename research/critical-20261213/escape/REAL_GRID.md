# Late dates and real spacings

**Proposed consequence of [GRID](GRID.md).** For an ordinary shortcut
orbit from $x_0>0$ let $b=\lceil M/1000\rceil$ and let $H$ be the
set of even departure dates in $[b,M)$. Set $J=|H|$.
Unlike a condition on the entire prefix, this discards all early
dates. Suppose for every $h\in H$ one has
$$
 h=g_0+\sum_{i=1}^r n_i g_i + e_h,\qquad
 0\le n_i<L_i,\qquad |e_h|\le E
$$
with real generators and errors and integers $r,L_i\ge1,n_i\ge0$.
Then
$$
   (2000r)^r\left(\prod_i L_i\right)
      (J+E+\log M+\log(x_0+1))\gg M.                              \tag{1}
$$
For the set of $h\in[b,M]$ with $\|\xi(3/2)^h\|\ge1/5$,
$1\le\xi\le2$, the same bound holds with the last factor replaced by
$E+\log M$. In particular a fixed-rank progression of size $O(J)$
with bounded errors is impossible on the late Collatz dates when
$J=o(\sqrt M)$ and $x_0$ is fixed. The corresponding late fractional
part dates cannot be covered by any fixed-rank progression of volume
$o(M/\log M)$ with bounded errors.

## Real sampling lemma

Write $\beta=3/2$, $\lambda=\log_2\beta$. On $b\le t\le M$ let
$Y_t$ be nonzero integers and $b_t=Y_t-\beta Y_{t-1}$ for $t>b$, and take $A\ge0$.
Suppose
$$
        \beta^{-b}|Y_b|+\sum_{t>b}|b_t|\le 2^A .
$$
For real $d=o(M)$ with $A+\log M=o(d)$ it is impossible for all
nonzero increments to have their indices divided by $d$ in a single
arc of length $.01$ modulo one.

Indeed choose an integer $a$ in $[b+1,b+2d]$ so the phase of $a/d$
is $.03+O(1/d)$ past the beginning of the arc. Let $D=\lfloor.95d\rfloor$,
$K=\lfloor M/(3d)\rfloor$, $d_0=\lfloor d\rfloor$ and
$t_i=\lfloor id\rfloor=id_0+e_i$. All increments at indices
$a+t_i+j$ vanish for $0\le i\le2K$, $0\le j\le D$.
The same holds from $a+t_i+t_j+1$ through $a+t_i+t_j+D$ when
$i+j\le2K$, since $t_{i+j}-t_i-t_j\in\{0,1\}$.

The matrices with entries
$$
               U_{ij}=2^{-D}Y_{a+t_i+t_j}
$$
are integral by the following exact runs. With
$C=2^{-D}\beta^{a-M}Y_M$, the estimates of GRID (4)–(5) now read
$$
 \lambda a\ge .9d,\quad 1/2\le|C|\le2^{A+\lambda a},\qquad
 U_{ij}=C\beta^{t_i+t_j}+O(2^{A-(1+\lambda)D})
$$
with implied constant one. These follow by the same forward and
backward telescoping, starting at $b$. The rank-one determinant
estimate from GRID applies to $U$ since $t_i\le id$ and
$A+\log M=o(d)$. Hence the largest nonzero leading minor of order
$R\le K$ has $Rd\le6\lambda a$ and $R<K$.

Set $z_i=\beta^{-e_i}2^{-D}Y_{a+t_i}$. Exactly,
$$
 z_{i+j}=\beta^{-e_i-e_j}U_{ij},
$$
including the case $t_{i+j}=t_i+t_j+1$, by the vanishing increment
at $a+t_{i+j}$. Thus the same leading Hankel minors of $z$ vanish
or do not vanish. Let $P'_j$, $0\le j\le R$, be the signed integer
maximal minors of $U$ on rows $0,\ldots,R-1$ and columns $0,\ldots,R$,
deleting column $j$. As in GRID (7), $|P'_j|\le2^{10\lambda a}$.
The polynomial with coefficients
$$
                   P_j=2^R\beta^{e_j}P'_j
$$
has integer coefficients, degree $R$ and height at most
$2^{11\lambda a}$ since $e_j\le R$ and $R=o(\lambda a)$.
It annihilates $z$ in the first $R$ rows, hence through row
$K-1$ by the first-failure Hankel argument of GRID §3.

Now $z_i=C(\beta^{d_0})^i+O(2^{A-(1+\lambda)D})$.
As $(K-1)d_0>M/4\ge125a$ eventually, evaluation at row $K-1$
forces $P(\beta^{d_0})=0$ by the same denominator bound as GRID.
Write $P=(2^{d_0}X-3^{d_0})Q$ over the integers. Again
$\|Q\|_\infty\le\|P\|_\infty$.
The numbers $w_i=(Q(S)z)_i$ for $0\le i\le K$ satisfy
$w_{i+1}=\beta^{d_0} w_i$ for $i<K$. They have odd denominators,
and $3^R w_0$ is integral. Therefore $2^{Kd_0}\mid 3^R w_0$.
The estimate of GRID §3 gives
$$
    3^R |w_0|\le
    3^R R\cdot2^{11\lambda a}(|C|\beta^{(R-1)d_0}+1)
       \le2^{18\lambda a}<2^{Kd_0}.
$$
This forces all $w_i=0$, contradicting the nonzero Hankel minor at $R$.

## Application

Put $Y_t=3^{\#(H\cap[b,t))}(x_t+1)$. Its increments vanish except at
$h+1$ for $h\in H$, where they equal $3^{\#(H\cap[b,h+1))}/2$.
Since $x_b+1\le\beta^b(x_0+1)$ we may take
$A\ll J+\log M+\log(x_0+1)$. For the fractional parts take
$Y_t$ to be a nearest integer as in [POWERS](POWERS.md).
Here $A\ll\log M$ and every nonzero increment has an index in
$H\cup(H+1)$ using the fractional part set for $H$.

If (1) or the fractional parts version fails along a sequence, let
$V=(2000r)^r\prod L_i$ and take $T=A+E+\log M+1$.
We may suppose $VT=o(M)$. Put $d_*=\sqrt{MVT}$. Simultaneous
approximation to $g_i/d_*$ in boxes with $2000rL_i$ subdivisions per
coordinate gives $1\le l\le V$ with
$\|l g_i/d_*\|\le1/(2000rL_i)$. Thus $d=d_*/l=o(M)$,
$T=o(d)$, and every nonzero increment index after division by $d$
is within $1/2000+(E+1)/d$ of $g_0/d$ modulo one.
This contradicts the sampling lemma.

## Late additive doubling

Write $K_H=|H+H|/J$ with $J=|H|$ in either application. For fixed
$x_0$ and $0<\delta<1/2$, suppose $J\le M^{1/2-\delta}$
in the Collatz case. In the fractional parts case suppose
$J\le M^{1-\delta}$. Then for large $M$,
$$
  K_H\gg_\delta (\log M/\log\log M)^{1/3},\qquad
  K_H\gg_\delta
       \frac{\log M}{(\log\log M)^2\log\log\log M}.              \tag{2}
$$
The first estimate is elementary. The second uses Raghavan's
external theorem as in [FREIMAN](FREIMAN.md).

Set $T=A+\log M+1$ with $A$ as in the application. Eventually
$T=o(M)$ and $M/(TJ)\gg M^{\delta/2}$ when $J\ne0$.
The sampling lemma gives an absolute $C$ such that for all large
$M$, no spacing $CT\le d\le M/C$ puts all phases $h/d$,
$h\in H$, inside an arc of length $.005$. Indeed otherwise taking
$C\to\infty$ gives a sequence contradicting that lemma, since
the shift by one changes phases by $o(1)$. In particular $H$ is
nonempty. Put $U=M/C$, $N=\lfloor U/(CT)\rfloor$ and use the
spacings $d=U/l$, $1\le l\le N$.

Choose $X\subseteq H$ maximal with all subset sums distinct. Then
$m=|X|=O(\log M)$ because $2^m\le mM+1$. Every member of $H$
is a signed sum of distinct elements of $X$ by maximality.
For each $1\le l\le N$ some $x\in X$ therefore satisfies
$\|lx/U\|\ge.002/m$. In particular $m>0$. Thus
$$
 z_l=\frac12+\frac1{2m}\sum_{x\in X}\exp(2\pi i lx/U)
 \qquad\text{satisfies}\qquad
 |z_l|^2\le1-c/m^3
$$
for an absolute $c>0$, by $1-\cos(2\pi t)\ge8\|t\|^2$ and
$|(1+w)/2|^2\le(1+\Re w)/2$ for $|w|\le1$.

Take $k=\lceil c^{-1}m^3\log(N+2)\rceil=O((\log M)^4)$.
Expansion gives
$z_l^k=\sum_u p_u\exp(2\pi i lu/U)$ with nonnegative weights of
sum one on $S=\bigcup_{j=0}^k jH$. Since the Fejér kernel
$|\sum_{j=0}^N\exp(2\pi i jt)|^2/(N+1)$ is nonnegative and
takes value $N+1$ at zero, its sum at $(u-v)/U$ weighted by
$p_u p_v$ gives
$$
 (N+1)\sum_u p_u^2\le
  1+2\sum_{l=1}^N(1-l/(N+1))|z_l|^{2k}\le3 .
$$
Hence $|S|\ge(N+1)/3\gg M/T$ by Cauchy.

The sumset argument in [DOUBLING](DOUBLING.md) bounds
$|S|$ by $9 K_H^4 J (2k+1)^{\lfloor K_H^3\rfloor}$,
using at most $k$ signed generator terms. This gives the first
claim of (2) by taking logs. With the stronger input,
[FREIMAN](FREIMAN.md) gives
$$
  \log(|S|/J)\ll K_H\log(3K_H)\log\log(3K_H)\log(2k+1)
$$
by the same signed-generator bound there, valid for all $k$.
The second claim follows immediately if $K_H>\log M$,
and otherwise by bounding $\log(3K_H)$ by $O(\log\log M)$.
