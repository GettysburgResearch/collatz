# An integer test at the suffix and a ternary obstruction to late arrival

## Finite comparison

Let $y=2^r u-1$, $A=3^r u-1$, $Y=E_m A$, $q=Q_m A$ and $t=r+m$.
Use the following inequality at the suffix, with **all** positive
starts $W$ reaching $Y$ in $m$ steps.

$$
          3^r(2^mY+3^q)<3^r L_m(W)+4^r 3^q.                       \tag{1}
$$

**Theorem.** Under (1), $y$ minimizes $L_t$ against all arrivals
with count at most $r+q$ if and only if there is no $0\le k<r$ with

$$
        B=3^k u-1,\qquad E_m B=Y,\qquad k+Q_m B=r+q.             \tag{2}
$$

Such a deletion gives the strictly cheaper launch
$2^{r-k}(2^k u-1)$ with equal count. Conversely a cheaper launch
$w$ of count $r+q-j$ gives $v=3^j(y+1)-w>3^j$. Write
$V=-T^r(-v)$, $b$ for the zero count and $W=E_r w$.
The signed identity from [#252][signed] gives
$3^{Q_m W}(W+V)=3^q(A+1)$ and $Q_m W+j=q+b$.
Subtract the linear lower bound $2^mY\ge3^q A$ in (1)
and cancel to get $3^{r+b}V\le4^r3^j$. The signed estimate
forces $V=1$ and $j<b$. This gives (2) at $k=r-b+j$.

At $W=A$, (1) also gives $2^tY/3^{r+q}<y+2$.
Thus with $y\equiv1\bmod9$, no deletion, and all arrivals in at most
$m$ steps larger than $y$, the three unrestricted minima and no
smaller ancestor through $t$ follow. These implications are verified
in [Bridge.lean](Bridge.lean), theorems *cappedIff*, *closed* and
*isolate*. [Signed.lean](Signed.lean) is an unmodified copy of
[the proof on #252][signed], Git blob
`4da49450ecb621d150ad82f79de82603b213da8a`.
The local file lets the argument build without merging another branch.

The reciprocal condition in [Density §3](DENSITY.md) implies (1).
Indeed if $B=\min(L_m(W),L_m(A))$, then $2^mY\le B e^{C/3}$ and
$B\le3^q A$. Hence $2^mY-L_m(W)\le 3^q A(e^{C/3}-1)$.

## A deterministic late-arrival constraint

Suppose $y$ is odd, has the all-positive capped minimum at $t$,
$2^tY/3^{Q_t y}<y+2$, and $y+1$ does not reach $Y$ at $t$.
If $y\equiv1\bmod 3^l$, every smaller positive $z$ reaching $Y$ at
$t+d$ must satisfy

$$
                 Q_{t+d}(z)>Q_t(y)+l.
$$

In particular $d>l$. This is [Trit.lean](Trit.lean), *extraOdds*.

To see why, put $w=E_d z$, $a=Q_d z$, $j=Q_t(y)-Q_t(w)\ge0$ by
the even-padding argument in [Late](LATE.md). Then
$3^j y\le w<3^j(y+2)$. Suppose $a\le j+l$. Choose an integer
$b\ge0$ with $3^a b=3^j(y-1)$. Write $z=v+2^d b$.
The remainder must be positive since a smaller start than $2^d b$
has $d$-step image below $3^a b$, and equality is also impossible.
The low bits give $Q_d v=a$ and $E_d v=w-3^a b\in[3^j,3^{j+1})$.
Also $2^d b<y-1$ forces $2^d3^j<3^a$. The linear bound
$3^a v\le2^d E_d v$ now gives $v<3$. Thus $v$ lies on the trivial
cycle, forcing $j=0$. The image 2 would give $w=y+1$, excluded.
The image 1 violates the linear bound.

[signed]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/Signed.lean
