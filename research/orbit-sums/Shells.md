# Small Fourier frequencies in physical units

**Explore · PROPOSED, written proof.** This gives the smoothing
step for the [progressions](Progressions.md) inside genuine
positive sumsets, and a rate for the high-order estimates
of [Energy](Energy.md) in bounded strips. All logs are binary.
Set $e(t)=\exp(2\pi i t)$.

## 1. Setup and results

Take $N$ consecutive positive odd states,
$2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1$, all in $[M,FM]$,
where $N^{1/2}\le M\le N^B$ for fixed $F,B$. Write
$$
     m_i=2^{\theta_i},\qquad\theta_i=\{\log x_i\},\qquad
     D\asymp_F M,\qquad v_i=Dm_i+O_F(1).
$$
The $v_i$ may be arbitrary real numbers in these ranges
with fixed constants. Put
$$
     n=\log N,\qquad
     \phi(\alpha)=\frac1N\sum_{i<N}e(\alpha v_i),\qquad
     A(s,r)=D\int_{-2^{-s}}^{2^{-s}}|\phi(\alpha)|^r\,d\alpha.
$$

For large $N$ and some constants $C_*,C>0$ depending only
on the fixed parameters put
$$
   L_*=C_*\log n,\qquad s_{\min}=\log L_* .
$$
There is a small fixed $\epsilon>0$ such that for
$s_{\min}\le s\le s_0=\log D-\epsilon n$,
$$
       A(s,r)\ll1,\qquad
       D\int_{N^\epsilon/D\le|\alpha|\le2^{-s}}
                     |\phi(\alpha)|^r\,d\alpha\ll2^{-s}          \tag{1}
$$
for integers $r$ as follows:
$$
 r\ \ge\ C(1+\log^+(n/s)).                                       \tag{2}
$$
Here $\log^+ y=\max(0,\log y)$. A fixed-order estimate in (1)
thus goes down to scale $N^{\exp(-c r)}$ in physical units
for a small $c>0$, and an order $O(\log\log N)$ reaches scale
$L_*$. These estimates use
[Oscillation](../edge-digits/Oscillation.md) and
[Rotation](../bulk-digits/Rotation.md). The argument in §3
prevents *near-unit* moduli in an extra part of the frequency
range where the bound of Oscillation might exceed one.

## 2. Lower frequencies

By the angular discrepancy estimate of Rotation there is
$c_0>0$ such that
$$
 \phi(\xi/D)=\psi(\xi)+O((1+|\xi|)N^{-c_0}),\qquad
           \psi(\xi)=\int_1^2 e(\xi t)\frac{dt}{t\ln2}.          \tag{3}
$$
Indeed the test as a function of angle has variation
$O(1+|\xi|)$ and the perturbation costs $O(|\xi|/D)$.
Shrink $c_0$ if necessary. Choose $0<\epsilon<c_0/4$, also
less than $1/10$. Then $A(s_0,2)\ll1$ by (3) and
$|\psi(\xi)|\ll(1+|\xi|)^{-1}$ from integration by parts.

In §3 use the notation $s=\log(1/|\alpha|)$ for the scale of
an individual frequency. If $L_*\le s\le s_0$, one has
$$
             |\phi(\alpha)|\le
                        2^{-c_1 s/(1+\log^+(n/s))}.             \tag{4}
$$
Apply Oscillation at $\xi=D\alpha$, with its lower exponent
$a=2\epsilon$ and gap $L=\log(M/|\xi|)=s+O_F(1)$.
The perturbation costs $O_F(2^{-s})$. Choose $C_*$ sufficiently
large to absorb the constants and ensure $|\phi|\le1/4$ in
this range. This does not require any distinctness.

## 3. Excluding moduli extremely close to one

We claim that for $s_{\min}\le s<L_*$,
$$
                     |\phi(\alpha)|\le1-c_2 s/L_* .              \tag{5}
$$
It suffices to prove this for
$\phi_0(\alpha)=N^{-1}\sum e(\alpha D m_i)$, since
$2^{-s}\le L_*^{-1}=o(s/L_*)$ in this range.
The key is that a centered mean square can be propagated
to one *pairwise* phase difference at cost about two,
using many shifts. A single predetermined difference would
cost four by the triangle inequality.

Fix $\alpha_0=\alpha$ and $s_0'=s$. Write
$s_j'=\log(1/|\alpha_j|)$ and stop at the first $j=J$
with $s_j'\ge L_*$. Before stopping set
$$
  K_j=(j+2)^2,\qquad
  H_j=\left\lfloor 2^{s_j'}\,c_3
                \frac{\sqrt{2^j s/L_*}}{(j+1)^2}\right\rfloor    \tag{6}
$$
with a small fixed $c_3>0$ to be chosen.
For $\beta=\log 3-1$, Dirichlet approximation gives
$1\le q_j\le H_j/K_j$ with
$$
   z_j=q_j\beta-p_j,\qquad
   H_j^{-D_0}\ll |z_j|\ll K_j/H_j
$$
for an integer $p_j$, by the fixed finite exponent $D_0$
from Rotation §2. At each step some distinct
$0\le a,b<K_j$ will be chosen and we set
$$
               \alpha_{j+1}=\alpha_j(2^{a z_j}-2^{b z_j}).
$$

For every sequence of these choices one has
$$
     2^{-j}s_j'\ge s/3,\quad J\le\lceil\log(3L_*/s)\rceil,
           \qquad s_J'\le (1+D_0)L_*+O(1).                     \tag{7}
$$
Indeed $|2^{a z_j}-2^{b z_j}|\asymp |a-b||z_j|$, so
$$
 s_{j+1}'\ge 2s_j'-\tfrac12\log(L_*/s)
                                      -O_{c_3}(1+\log(j+2)).
$$
Summing after division by $2^{j+1}$ yields
$2^{-j}s_j'\ge s-\tfrac12\log(L_*/s)-O_{c_3}(1)\ge s/3$.
This induction is valid up to the claimed stopping bound.
Indeed while $s_j'\ge s$ one has $H_j\gg_{c_3}\sqrt{L_*s}$,
since $2^{j/2}/(j+1)^2$ is bounded below, and
$K_j^2/H_j=o(1)$ uniformly up to that bound. This justifies
the comparison of exponentials and gives $s_{j+1}'\ge s_j'$.
Thus one does stop as claimed. Before stopping,
$2^j s/L_*<3$ by the first assertion, so take $c_3<1/3$
for $H_j\le2^{s_j'}$. The lower bound for $|z_j|$ now gives
the last estimate.

Start with $E_0$ all dates. At each step shrink the allowed
angle interval at both ends by $C(K_j^2/H_j+H_j/M)$ with
a large absolute $C$, initially using $[0,1)$. Also shorten
the time interval by $H_j$ at the right. Let $E_{j+1}$ be
the dates satisfying the new restrictions. For all
$i\in E_{j+1}$ and $0\le b<K_j$, $i+bq_j\in E_j$ and
$$
                    m_{i+bq_j}=2^{b z_j}m_i+O(H_j/M).
$$
Indeed the error in the accumulated angle is a sum of
$bq_j$ terms $\log(1+1/(3x_l))$, and the allowed starting
angle prevents wraps. The combined losses in both normalized
lengths are $o(1)$ by (6)–(7), $H_j\le2^{L_*}$
and $\sum_{j<J}K_j^2/H_j=o(1)$. Thus $|E_J|=(1-o(1))N$
by discrepancy.

Take $u_0$ a unit complex number in the direction of
$\phi_0(\alpha_0)$, arbitrary if zero, and put $u_j=1$ for
$j>0$. Define
$$
    d_j^2=\frac1N\sum_{i\in E_j}
                    |e(\alpha_j Dm_i)-u_j|^2.
$$
On $E_{j+1}$ the vectors $f_b(i)=e(\alpha_j D 2^{b z_j}m_i)$
all satisfy $\|f_b-u_j\|_2\le d_j+O_F(|\alpha_j|H_j)$,
using squared norm normalized by $N$. Now
$$
     \sum_{a,b}\|f_a-f_b\|_2^2
         \le 2K_j\sum_b\|f_b-u_j\|_2^2
$$
by expanding about the mean. Choose a distinct pair with
squared distance at most the corresponding average among
distinct pairs. Since $f_a\overline{f_b}$ is the new phase,
$$
              d_{j+1}\le
       \sqrt{2K_j/(K_j-1)}\big(d_j+O_F(|\alpha_j|H_j)\big).
$$
The product of the factors $K_j/(K_j-1)$ is bounded.
Consequently $d_J\ll_F 2^{J/2}(d_0+c_3\sqrt{s/L_*})$.
At the stopped frequency $d_J\ge1$ by (4) applied to $\phi_0$,
(7), and the bound on omitted dates. Fix $c_3$ so small
that its term contributes below $1/2$, using
$2^J\le6L_*/s$. Hence $d_0\gg\sqrt{s/L_*}$.
Since $d_0^2=2(1-|\phi_0(\alpha_0)|)$ this proves (5).

## 4. Packing frequencies

Fix $s_{\min}\le s\le s_0$ and write
$L=1+\log^+(n/s)$. By (4)–(5), for some fixed $c>0$
$$
   |\phi(\alpha)|\le|\alpha|^{c/L}
            \qquad(N^\epsilon/D\le|\alpha|\le2^{-s}).           \tag{8}
$$
Let $E(\rho)$ be the part of this region on which
$|\phi|\ge\rho$, for $N^{-\epsilon/10}\le\rho<1$.
We show
$$
                D\,|E(\rho)|\ll2^{-s}\rho^{-6-4L/c}             \tag{9}
$$
with Lebesgue measure. We may suppose $\rho\le 2^{-cs/L}$.
Partition $[-2^{-s},2^{-s}]$ into $O(2^{-s}\rho^{-4L/c})$
intervals of length at most $\rho^{4L/c}\le 2^{-4s}$.
On any one take a maximal subset of the peaks
$E(\rho)$ separated by $C'/(D\rho^4)$ with $C'$ large.
The difference $\tau$ of two different selected frequencies
satisfies
$$
                          |\phi(\tau)|\le\rho^4 .
$$
For $|\tau|\ge N^\epsilon/D$ use (8), and for smaller
differences use (3) and $|\psi(\xi)|\ll(1+|\xi|)^{-1}$.
The discrepancy error is $o(\rho^4)$.

If $m>0$ frequencies have been selected, phase-rotate each
vector $(e(\alpha v_i))_{i<N}$ to have real mean at least $\rho$.
By Cauchy–Schwarz on their sum and the bound on pairwise
inner products,
$$
              m^2\rho^2\le m+m(m-1)\rho^4 .
$$
Thus $m\le1+\rho^{-2}$, even when $\rho$ tends to one.
Maximality covers the remaining peaks by intervals of radius
$C'/(D\rho^4)$ around these points. This proves (9).

Integrating (9) against $r\rho^{r-1}$ gives $O(2^{-s})$ when
$r\ge 12+8L/c$. The contribution from smaller $\rho$
is $O(D2^{-s}N^{-r\epsilon/10})$, also $O(2^{-s})$ for
$r$ large enough in terms of $B,\epsilon$. This proves
the second assertion of (1), and the first follows from
$A(s_0,2)\ll1$.

The use of $\rho^4$ instead of a fixed fraction of $\rho^2$
is important at the upper end. An extra constant factor
inside the bound for a difference could cost an exponential
in $L$ when solving (8) for the interval length.
