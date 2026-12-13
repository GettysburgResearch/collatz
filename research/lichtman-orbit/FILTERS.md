# Two rational filters separating extra cycles and escape

**PROPOSED written theorems**, with the notation and dependencies of
[PRESSURE](PRESSURE.md). Both formulas hold without ruling out either
type of failure in advance. For integers $h\ge1$ set

\[
 U_{n,h}(k,y)=F_{n+2h}(k+h,y)-F_n(k,y),\qquad m=\lfloor\sqrt h\rfloor,
\]
\[
 V_{n,h}(k,y)=\frac1h\sum_{\ell=0}^{h-1}
      \big[U_{n+2\ell,h}(k+\ell+m,y)-U_{n+2\ell,h}(k+\ell,y)\big].
\]

The limits $M_h=\lim_n\|U_{n,h}\|_2^2$ and
$E_h=\lim_n\|V_{n,h}\|_2^2$ exist by telescoping and PRESSURE (2).
With $d_C$ the logarithmic density of component $C$, we obtain

\[
 \boxed{\displaystyle
 \lim_{h\to\infty}\frac{M_h}h
      =4\nu^2\sum_{\text{extra cycles }C}\frac{d_C^2}{2q_C-p_C},}
                                                                    \tag{1}
\]
\[
 \boxed{\displaystyle
 \lim_{h\to\infty}\frac{E_h}{\sqrt h}
      =c\nu^2\sum_{\text{escaping }C}d_C^2,}                         \tag{2}
\]
\[
 c=\frac1{(2\pi)^2}\int_{\mathbb R^2}
 \frac{|1-e^{2iS}|^2\,(\sin S/S)^2\,|1-e^{iT}|^2}
      {S^2+T^4/64}\,dS\,dT\in(0,\infty).
\]

These are separate tests for two open zero values. A single nonstandard
component makes its respective limit strictly positive. The order of the
limits matters in the proofs.

## 1. Long time shift

Write $u=z^2w$, $r=z(1+w)/2$ and $\psi_h=(1-u^{-h})/(1-r)$.
The expression for $M_h$ is
$\sum_C\int_{K_C}|\psi_h|^2|\widehat D_C|^2\,d\mu_C$.
Since $|\psi_1|\le2$ and $u$ is uniform on the circle under Haar measure
of each nonstandard $K_C$, integration of
$|\sum_{j=0}^{h-1}u^j|^2$ gives an upper bound $4h\|D_C\|_1^2$ per
component. The standard term is zero.

On the full torus first integrate in $z$ at fixed $w=e^{it}$,
$-\pi<t\le\pi$. Write $z=e^{i(s-t/2)}$. Then $u=e^{2is}$ and
$r=e^{is}\cos(t/2)$. By the geometric series in $e^{is}$, for
$t\ne0$ the normalized $s$ integral of $|\psi_h|^2$ is
$2(1-\cos^{2h}(t/2))/(1-\cos^2(t/2))$. Hence

\[
 \int_{\mathbb T^2}|\psi_h|^2\,d\mu
     =2\sum_{j=0}^{h-1}4^{-j}\binom{2j}{j}
     \sim4\sqrt{h/\pi}.
\]

In particular the normalized contribution at scale $h$ vanishes.

On a nonstandard cycle put $\delta=q/p-1/2$, so
$\delta_0:=\log 2/\log(10/3)-1/2\le\delta\le1/2$.
Haar measure corresponds to $t$ uniform and $s$ uniform among the
$p$ solutions of $s\equiv2\pi j/p-\delta t\bmod 2\pi$.
For fixed $p,q$ the only singularity occurs at $s=t=0$, where the
line $s=-\delta t$ gives

\[
 |\psi_h|^2
   =\frac{|1-e^{2ih\delta t}|^2}{\delta^2 t^2}\,(1+o_{t\to0}(1)).
\]

The denominator expansion is independent of $h$. Outside any fixed
neighborhood of identity the contribution is bounded independently of
$h$. At identity use continuity of $\widehat D_C$, the weight $1/p$
and $\int_{\mathbb R}|1-e^{iat}|^2t^{-2}dt=2\pi|a|$ by Parseval.
The limit after division by $h$ is
$2|\widehat D_C(1,1)|^2/(p\delta)$.
The summable majorant above completes (1).

## 2. The extra grade shift

The expression for $E_h$ has the same form with an additional squared
factor
\[
 |A_h(u)|^2 |1-w^m|^2,\qquad A_h(u)=h^{-1}\sum_{\ell=0}^{h-1}u^\ell .
\]
Call the resulting nonnegative multiplier
$W_h=|\psi_h A_h(u)(1-w^m)|^2$.
On the square $|s|,|t|\le\pi$ we have
$|1-e^{is}\cos(t/2)|^2\asymp s^2+t^4$ by Taylor expansion and
compactness. Outside $|s|\le\pi/2$, $W_h=O(1)$.
Inside that strip

\[
 W_h\ll \frac{B(hs)\min(h t^2,1)}{s^2+t^4},\qquad
 B(v)=\min(v^2,v^{-2}),\quad B(0)=0.                                  \tag{3}
\]

This follows from the geometric sum and $|\sin s|\gg|s|$.
On the full torus substitute $s=S/h,\ t=T/\sqrt h$. For each
$(S,T)\ne(0,0)$ the multiplier $h^{-2} W_h$ tends to the integrand
in $c$. It is majorized on the rescaled strip by
$O(B(S)/(S^2+T^4))$, integrable because integrating first in $T$
gives $O(B(S)|S|^{-3/2})$. The Jacobian is $h^{-3/2}$.
Continuity of $\widehat D_C$ therefore gives the limit
$c|\widehat D_C(1,1)|^2$ after division by $\sqrt h$, with uniform
bound $O(\|D_C\|_1^2)$. The integrand is positive on an open set.

## 3. Cycle estimates uniform in the period

The additional grade shift is used to suppress **all** cycles. To
interchange the component sum and the limit it is important to
handle even periods much larger than $h$.

Use the same lines $s=2\pi j/p-\delta t$ as in §1, now taking all
integer $j$ with $|s|\le\pi/2$, $|t|\le\pi$. Changing variables to
$s$ gives the weight $ds/(2\pi p\delta)$ per line. On $j=0$ we have
$|t|\le |s|/\delta_0$. The factor $\min(ht^2,1)$ in (3) thus gives
a bound $O(hB(hs))$ on this line. Its total cost is $O(1/p)$.

For $j\ne0$ drop the factor $\min(ht^2,1)$. The lines with
$|2\pi j/p|<2|s|$ number $O(p|s|)$, and the reciprocal of $s^2+t^4$
is at most $|s|^{-2}$. On the other lines $|t|\gg|j|/p$, so by
monotonicity

\[
 \frac1p\sum_{j\ge1}\frac1{s^2+(j/p)^4}
        \le\int_0^\infty\frac{dv}{s^2+v^4}\ll|s|^{-3/2}.
\]

Combining the bounds costs
$O(1+\int_{-\pi/2}^{\pi/2} B(hs)|s|^{-3/2}ds)=O(\sqrt h)$,
uniformly in $p,q$. For **fixed** $p,q$ the nonzero lines stay away
from $(0,0)$, so their cost is $O_{p,q}(1)$. Each cycle therefore
contributes zero in the limit (2), and summability of
$\sum_C\|D_C\|_1^2$ completes the proof.
