# A positive first crossing from the leading ternary digit

**PROPOSED written theorem.** Use $T(2u)=u,\ T(2u+1)=3u+2$ on
positive integers and write $Q_n(x)$ for the number of odd inputs
on the first $n$ steps. Put $b(y)=\lfloor\log_3 y\rfloor$ and let
$L_n(x)$ count those same $n$ inputs whose **leading base-three digit
is 1**. Define an integer
\[
           K_m(x)=L_{2m}(x)-m-b(x).
\]

It starts at $-b(x)$ and each increment belongs to $\{0,1\}$. Set
$h_m=\lfloor m/8\rfloor$ and
\[
 X_m=\frac{(4/3)^m}{3^{h_m}},\qquad
 V_n(x)=\frac{2^n T^n x}{3^{Q_n(x)}}
        =x+\sum_{0\le j<n:\ T^j x\text{ odd}}\frac{2^j}{3^{1+Q_j(x)}} .
\]
Let $d_E$ be the logarithmic density of the starts never reaching 1
and $\nu=\log2-\frac12\log3$. Then for $m\ge1$

\[
 \boxed{\displaystyle
 \sum_{\substack{x>0\\ K_m(x)=h_m,\ K_{m+1}(x)=h_m+1}}\frac1x
      =\sum_{\substack{x>0\\ X_m<V_{2m}(x)<(4/3)X_m}}\frac1x
          \ \longrightarrow\ 2\nu d_E .}                           \tag{1}
\]

The first sum uses **only** the leading trits and the initial length.
Each qualifying $x$ crosses that level for the first and only time.
The second sum is an open interval test with no terminal exclusions.
Both are finite as $V_n(x)\ge x$. Their lower limit is zero if and
only if every positive orbit visits 1. **Proving this zero value is
open.** The right side is strictly positive even for just one
hypothetical violating start, by the written inputs of
[PRESSURE §1](PRESSURE.md).

Compare the positive future-minimum test in
[PR 237, BALLOT](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/BALLOT.md)
and the signed parity test in
[CURRENT](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md).
Here the level depends on the leading ternary code. The two-trit prefix
10 both supplies positivity and cancels the dependence on the drift
of each contributing trajectory. For the different observation of
integer modular counts in a band, see [BAND](BAND.md).

## 1. Why the first crossing is an open interval

Put $a(y)=\mathbf1_{y<2\cdot3^{b(y)}}$. Directly
\[
        b(Ty)=b(y)+(y\bmod 2)-a(y),\qquad
        L_n(x)-b(x)=Q_n(x)-b(T^nx).                               \tag{2}
\]
Indeed when $y$ is even, halving drops the length exactly at leading
digit 1. When $y$ is odd, $(3y+1)/2$ adds a trit exactly at leading
digit 2. A leading 2 is always followed by a leading 1. More precisely
\[
        J(y):=a(y)+a(Ty)-1
            =\mathbf1_{\{3^{b(y)}< y <(4/3)\,3^{b(y)}\}}
               +\mathbf1_{\{y=3^l,\ l\ge1\}}.                    \tag{3}
\]
This is one exactly for the prefix 10. For $l=b(y)\ge1$ with
leading 1, both parities give that the next leading digit is 1
precisely for $y<4\cdot3^{l-1}$, by substitution in $T$.
Check $1,2$ separately. Thus $K_{m+1}-K_m=J(T^{2m}x)$.

For an integer $\ell>0$ and $X=2^n/3^\ell$ the conditions
$Q_n(x)-b(T^nx)=\ell,\ J(T^nx)=1$ say exactly
$X<V_n(x)<(4/3)X$. In one direction any odd departure forces the
output to remain a unit modulo 3, so the powers in the second term
of (3) are impossible. Conversely the open interval forces
$Q_n(x)-\ell=b(T^nx)$ and the first term of (3). Use $n=2m$,
$\ell=m+h_m$ for (1).

## 2. The whole profile

Write $\alpha=\log_3 2,\ \rho=\log2/\log(10/3)$. Use the components
and densities of PRESSURE §1. Assign $\omega_C=\alpha$ to each
escaping component and $\omega_C=q/p$ to each extra cycle component.
Omit the standard basin from this list. Each $\omega_C$ is strictly
above $\rho>9/16$ and at most $\alpha$, with strict upper bound on
cycles. For cycles these follow by the product of step ratios:
odd inputs are at least 3, and at least one is greater than 3.

For any sequence of positive integers $\ell=\ell_n$ put
$z_n=2(\ell-n/2)/\sqrt n$ and suppose
$|\ell-n\omega_C|\to\infty$ for each component on the list. Then
with $\Phi$ the standard normal distribution function
\[
 \boxed{\displaystyle
 \sum_{2^n/3^\ell<V_n(x)<(4/3)2^n/3^\ell}\frac1x
   =2\nu\!\left[1-\Phi(z_n)+
           \Phi(z_n)\sum_{C:\,\omega_C n>\ell}d_C\right]+o(1).}    \tag{4}
\]
The component restrictions are automatic for $\ell\le\rho n$.
At $\ell=\lfloor\alpha n-\log\log n\rfloor$ only the escaping
components survive in the limit by dominated convergence. At an
irrational slope between $\rho$ and $\alpha$ one reads the density of
escapes plus the density of basins with larger cycle fraction. At
$\ell=\lfloor n/2\rfloor$ the limit is $\nu(1+d_E)$. At the slope
in (1) the normal upper tail vanishes and the entire list contributes.

## 3. Physical expansion and tails

Write $H_n(k,y)=\sum_{T^nx=y,\ Q_n(x)=k}1/x$ and
$D(x)=3\mathbf1_{x\equiv2\bmod3}/(2x-1)-1/(2x)$.
Let $\pi_s(t)$ denote the fair binomial mass. By (2)–(3) sum
$J(y)H_n(\ell+b(y),y)$ over $y$. Use the untruncated expansion
from [PRESSURE §3](PRESSURE.md), before taking the difference:
\[
 H_n(k,y)=\frac{\pi_n(k)}y+
   \sum_{x>0}D(x)\sum_{0\le j<n}\mathbf1_{T^jx=y}
              \pi_{n-1-j}(k-1-Q_j(x)).                            \tag{5}
\]
The sums with nonzero terms are finite here. Keep the first $J_0+1$
dates $0\le j\le J_0$ in full. We show that the remaining dates can
be treated with finitely many sources, with error arbitrarily small
as the source cutoff and then $J_0$ increase.

On $2^l\le x<2^{l+1}$ write $r_l=\lfloor l/4\rfloor$. Grouping
$D(x)$ by $(Q_r(x),T^r x)$ costs $O_A((1+r)^{-A})$ in absolute
sum for every $0\le r\le r_l$. This is the translated interval
argument of [BAND (7)](BAND.md) without the product, using
$D(x)=(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)+O(x^{-2})$.

At the selected grade let $s=n-1-j$, $y=T^jx$,
$t=\ell+b(y)-1-Q_j(x)$ and $H=n\log2-\ell\log3$. Then
\[
   (\log3)(t-s/2)=\Delta_s+O(1),\qquad
   \Delta_s=\nu s+\log V_j(x)-H.
\]
Thus
$\pi_s(t)\ll(s+1)^{-1/2}\exp(-c\Delta_s^2/(s+1))$.
For $j>J_0$ with $j<r_l$ group at $r=j$. Here
$\log V_j(x)=l\log2+O(1)$ uniformly, since $T^i x\ge x/2^i$
and $V_j(x)/x$ is the product of $1+1/(3T^ix)$ on odd
departures. The exponential bound summed over all $l$ is
$O(\sqrt{s+1})$ before the factor $(s+1)^{-1/2}$. Hence the cost of
these dates is $O_A(\sum_{j>J_0}(1+j)^{-A})$.

For $j>J_0$ with $j\ge r_l$ group at $r=r_l$ once. The **whole**
remaining sum per group per unit mass is bounded by an absolute
constant. Indeed $J(y)=0$ if the standard pair has been reached.
Before that time each increase of $\log V_j$ is between zero and
$\log(10/9)<\nu$, because all odd states are at least 3. As $s$
increases on the relevant interval the increments of $\Delta_s$
are between $\nu-\log(10/9)$ and $\nu$. Thus
\[
     \sum_s(s+1)^{-1/2}\exp(-c\Delta_s^2/(s+1))=O(1).
\]
For example choose the point $S$ where the linear interpolation
crosses zero, or the endpoint closest to zero if there is no crossing.
Then $|\Delta_s|\gg|s-S|$. The part $s+1\asymp S+1$ has Gaussian
width $O(\sqrt{S+1})$, and the rest has exponential tails.
Summing the resulting $O_A((1+r_l)^{-A})$ over the discarded octaves
proves the cutoff claim.

## 4. Early dates and the normal upper tail

For fixed $J_0$ replace each $\pi_{n-1-j}(k-1-Q_j(x))$ through that
date by $\pi_n(k)$. The error in the full sum is $o(1)$.
Indeed for each fixed $j$ there are finitely many translations and
each binomial error has sum norm $o(1)$ by the Gaussian estimate and
local central limit theorem. The absolute source weight at each $y$
is $O_{J_0}(1/y)$ by the affine inverses, and the selected outputs
for each $k$ have bounded reciprocal mass.

With the first term of (5), the new expression at $y$ is
$\pi_n(k)\sum_{T^{J_0+1}x=y}1/x$ by (5) summed in grade at time
$J_0+1$. The reciprocal sum equals $R(y)/y+O_{J_0}(y^{-2})$, where
$R$ is periodic of mean one. Indeed for each word of length $J_0+1$
and grade $u$, the legal outputs form one class modulo $3^u$ and
the inverse has reciprocal
$3^u/(2^{J_0+1}y)+O_{J_0}(y^{-2})$ on that class.
The error summed against $\pi_n(k)$ is $O_{J_0}(n^{-1/2})$.
For $b(y)=l\ge1$, summing $J(y)R(y)/y$ gives
$\log(4/3)+O_{J_0}(3^{-l})$ by (3). Thus the early part equals
$2\nu[1-\Phi(z_n)]+o(1)$.

## 5. A finite source on any nonstandard path

Each fixed source reaching the pair contributes $o(1)$ after the early
dates since $J$ vanishes there. For a fixed $x$ in a listed component
write $\omega=\omega_C$, $\delta=\omega-1/2>0$. Then
\[
                         L_j(x)=\omega j+O_x(1).
\]
This follows on cycles by (2) and the lap count. On escape, the
reciprocal packing argument of
[CURRENT §4](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md)
gives $\log V_j(x)=O_x(1)$, so use
$L_j(x)-b(x)=\lceil j\alpha-\log_3 V_j(x)\rceil$.
It follows that on every interval of dates of length $u$
the sum of $J(T^jx)$ is $2\delta u+O_x(1)$.

Set $S=(\omega n-\ell)/\delta$. From (2) the required index satisfies
\[
       t=\ell+b(x)-1-L_j(x)=s/2+\delta(s-S)+O_x(1).
\]
For $S\to-\infty$ this gives vanishing total contribution by the
Gaussian bound. For $S\to+\infty$ restrict first to
$|s-S|\le C\sqrt S$ by that same bound, at a cost tending to zero
as $C\to\infty$. On this window
\[
       \pi_s(t)=\frac{2}{\sqrt S}
                \varphi\!\left(\frac{2\delta(s-S)}{\sqrt S}\right)
                    +o_x(S^{-1/2}).
\]
In the Riemann sum we may replace $J(T^jx)$ by $2\delta$ by its
bounded discrepancy and partial summation. The upper cutoff
$s=n-1-J_0$ gives the same limiting normal distribution function as
$z_n$: if $|n-S|=O(\sqrt n)$ use $S/n\to1$ and
$2\delta(n-S)=2(\ell-n/2)$, otherwise take the appropriate tail
on subsequences. The result per unit source is
$2\Phi(z_n)+o_x(1)$ since the mesh is $2\delta/\sqrt S$.
This is the cancellation of the drift by the leading digit pair.

Use the two cases on subsequences when the sign of $S$ varies.
By §3 we can remove the source cutoff, then let $J_0$ grow. The sum
of $D(x)$ over components chosen by $\omega_C n>\ell$ equals
$\nu\sum_{\omega_C n>\ell}d_C$, with cutoff errors uniform in the
chosen collection by PRESSURE §1. This proves (4) and hence (1).
