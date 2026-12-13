# A large real endpoint biases the first part of the inverse word

**PROPOSED written theorem.** Let $f,c_m$ have the prescribed
grid versions of [GRIDS](GRIDS.md), with its inputs including
the exact density tail of
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
For every fixed nonnegative integer m, as $x\to\infty$ on
any ternary grid $x=v/3^d$ with $0\le d\le(\log x)^C$ for
fixed C, we have
$$
    \boxed{\displaystyle
     \frac{c_m(x)}{f(x)}
          \sim \frac1{m!}
                \left(\frac{\log x}{3\log 3-4\log 2}\right)^m.}    \tag{1}
$$
Logs without a base are natural. In [CLOCK (7)](CLOCK.md)
this describes the conditional time at a growing integer
endpoint. The inverse word here belongs to the real stationary
series. The bits of this word need not be admissible inverse
steps on ordinary positive integers.

## 1. The reverse process

Use
$$
 \lambda(z)=(1+z)/2,\qquad
 C_x(z)=\sum_{m\ge0}h_m(x)(z-1)^m,\qquad h_m(x)=c_m(x)/f(x).
$$
All computations are with **formal coefficients** at 1,
with $h_0=1$. They require no convergence in a neighborhood.
Start $Y_0=x>0$. From $y>0$ choose a bit b and update
$$
      Y'=\frac{2y-b}{3^b},\qquad
      p_b(y)=\Pr(b\mid y)=\frac{f((2y-b)/3^b)}{3^b f(y)}.
$$
This is a probability on updates with positive output by the
pointwise density equation. By the word formula GRIDS (1),
$\mathbb E_x z^{Q_s}=F_s(x,z)/f(x)$ where $F_s(x,z)=
\sum_q f_{s,q}(x)z^q$ and $Q_s$ counts ones in these s steps.
By the coefficient construction in MARKS §3 and GRIDS §3,
$F_s(x,z)/(\lambda(z)^s f(x))$ tends coefficientwise to
$C_x(z)$ at each positive ternary grid point. Conditioning
on one step thus gives
$$
             C_x(z)=\mathbb E_x\!\left[
                        z^b\lambda(z)^{-1}C_{Y'}(z)\right].         \tag{2}
$$

We detail two regularity estimates to justify stopping this
identity. All constants can depend on m. For $y=v/3^d>0$
and every $\epsilon>0$,
$$
           |h_m(y)|\ll_\epsilon (1+d)^{4m}(1+y)^\epsilon .         \tag{3}
$$
Also let $H$ be fixed and large, $H/2\le y\le H$.
At precision I call a point sparse if $\lfloor2^I y\rfloor$
has at most $I^{1/2}+\lceil I^{2/3}\rceil$ binary ones.
For fixed $B>0$, if $d\le I^B$ and y is **not** sparse,
$$
                 |h_m(y)|\ll_{B,H} (1+I)^m.                      \tag{4}
$$

To prove these, set $A_s=F_{s+1}-\lambda F_s$ and use the
sum norm on polynomial coefficients at zero, denoted by
$\|\cdot\|$. By the pointwise argument for GRIDS (7), (8),
for $d\le s^{1/4}$ and $0<y\le s^B$ we have
$$
                     \|A_s(y,\cdot)\|\ll_{B,N}s^{-N}              \tag{5}
$$
for every N. To spell out the pointwise step, replace both
vectors by their left averages $P_I$ at
$I=\lfloor c s\rfloor$ with c small. A positive integer
uses the extra assertion of GRIDS (5). A noninteger of
denominator $3^d$ has $\gg s^{3/4}$ ones through this
precision by its bound on every zero run. Thus GRIDS (5),
on a sufficiently large polynomial range, gives every
inverse power **pointwise**. The coupling at the end of
GRIDS §3 bounds $\|P_I A_s(y,\cdot)\|$ exponentially.

The coefficient of degree m at 1 of
$F_l(y,z)/(\lambda(z)^l f(y))$ is $O_m((1+l)^m)$ directly
by its probability representation. The remaining series
from $s=l$ on has absolute bound
$$
       \frac{C_m}{f(y)}\sum_{s\ge l}
                     (1+s)^m\|A_s(y,\cdot)\| .                   \tag{6}
$$
Choose $l=\lceil (1+d)^4 (1+y)^{\epsilon/(m+1)}\rceil$.
Use (5) with sufficiently large B and N, and
$f(y)\gg(1+y)^{-2}$, to get (3).
For (4) instead take $l=\lceil K I\rceil$ with K large.
If $s\ge l$, at precision I the coupling bound on $P_I A_s$
is exponentially small in s. For $l\le s\le (1+I)^{4B+4}$
use nonsparsity at I and GRIDS (5) with N arbitrarily
large to bound $\|A_s(y,\cdot)\|$ by $O_{H,N}(I^{-N})$.
For larger s apply (5) here. Formula (6) proves (4).

## 2. Hitting a fixed compact interval

Put $\beta=3(\log3)/4-\log2>0$. The density tail gives
$$
 p_1(y)\to3/4,\qquad
 \mathbb E(\log(Y'/y)\mid y)\to-\beta\qquad (y\to\infty).
$$
Choose H so large that above H the log drift is at most
$-\beta/2$ and both bit probabilities are at most $4/5$.
The log increments are bounded there. Start at $x>H$,
write $L=\log x$ and $\tau=\inf\{t:Y_t\le H\}$.
Then $H/2\le Y_\tau\le H$. For small fixed $\eta>0$ there
is $\kappa<1$ with $\mathbb E((Y'/y)^\eta\mid y)\le\kappa$
for $y>H$, by the log drift and bounded increments. Thus
$$
                 \Pr_x(\tau>t)\le(x/H)^\eta\kappa^t .             \tag{7}
$$
In every fixed positive moment, as $x\to\infty$,
$$
         \tau/L\longrightarrow 1/\beta,\qquad
         Q_\tau/L\longrightarrow 3/(4\beta).                      \tag{8}
$$
Indeed the time from first falling below any fixed $H'>H$
to $\tau$ has bounded expectation by (7) restarted there.
Its fraction of L vanishes. Above $H'$ the conditional
expectations are arbitrarily close to the two limits by
taking $H'$ large. The centered log increments and centered
bits summed to $\tau$ have second moments $O(L)$ by the
martingale difference identity and (7). Hence
$\log Y_\tau-L=-\beta\tau+o_{\Pr}(L)$ and
$Q_\tau=3\tau/4+o_{\Pr}(L)$. Use (7) again for convergence
in moments.

Iterate (2) to get
$$
              C_x(z)=\mathbb E_x\!\left[
                        z^{Q_\tau}\lambda(z)^{-\tau}
                                      C_{Y_\tau}(z)\right].       \tag{9}
$$
Indeed first stop by time t. The denominator exponent is
at most $d+t$ and $Y_t\le2^t x$. The residual on $\tau>t$
tends to zero in each fixed degree by (3), (7), choosing
$\epsilon$ sufficiently small. The terms on actual stops
are absolutely integrable by the same bounds.

## 3. Excluding exceptional terminal bits

The endpoint in (9) is on a varying grid. Boundedness
of f alone would not bound all its marked coefficients.
Put $I=\lfloor\sqrt L\rfloor$. We claim for some $c>0$
$$
           \Pr_x(Y_\tau\text{ sparse at }I)\ll e^{-c I}.          \tag{10}
$$
First discard $\tau>C_0 L$ by (7) with $C_0$ large. Put
$l=\lfloor I/(2\log_2 3)\rfloor$. For a possible stopping
time $t\le C_0 L$ we have $t\ge l$ for large x. Indeed
$Y_i+1\le(3/2)(Y_{i+1}+1)$ on the reverse path. Condition
on the first $t-l$ steps and consider l-bit completions
that first hit at t. Each has probability at most $(4/5)^l$
by construction. Among words with q ones the distinct
endpoints are spaced at least $3^{-q}\ge3^{-l}$, by the
integer offsets in GRIDS (1) and the distinctness argument
in MARKS §1. Thus at most one word per q lands in any
particular half-open interval of length $2^{-I}$.
The sparse cells on $[H/2,H]$ number $2^{o(I)}$ by the
binomial bound, so the total over all q and all t is
$O(L(l+1)2^{o(I)}(4/5)^l)$. This proves (10).

For each fixed $j\ge1$ and fixed $p\ge1$, (3), (4),
(7) and (10) imply
$$
           \big(\mathbb E_x |h_j(Y_\tau)|^p\big)^{1/p}
                                      \ll_{j,p,C,H} L^{j/2}.
$$
Indeed the terminal denominator exponent is at most
$L^C+\tau$. On $\tau\le C_0 L$ use (4) with B large,
and (3) on sparse cells at exponentially small total cost.
Larger times use (3) and the exponential tail in (7).

Finally extract degree m at 1 in (9).
The coefficient of degree i of $z^{Q_\tau}\lambda^{-\tau}$
is bounded by $O_i((1+\tau)^i)$, and for $i\ge1$ equals
$$
        \frac{(Q_\tau-\tau/2)^i}{i!}+O_i((1+\tau)^{i-1})
$$
by the Taylor series of its logarithm. All contributions
from $h_j(Y_\tau)$ for $j\ge1$ cost $O_m(L^{m-1/2})$
by Cauchy–Schwarz and (7). The $h_0$ term gives exactly
(1) to leading order by (8) and $4\beta=3\log3-4\log2$.
