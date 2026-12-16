# A first-entrance count for each prescribed target

**PROPOSED corollary of [Every row §2](EVERY_ROW.md).** This uses its
construction at odd fraction tending to $1/2$, including the surplus
at all reverse gap boundaries. We obtain an exponent for **each**
permitted first landing point, even one chosen after the scale is
known. This concerns a finite time horizon. We use no claim of
positive natural density or uniform multiplicative constants.

## 1. Statement

Use the shortcut $T(x)=(3^{x\bmod2}x+(x\bmod2))/2$ and put
$\tau_Y(x)=\min\{j\ge0:T^j x\le Y\}$, infinite if the set is empty.
Fix $\delta\in(0,1]$ and $C>2/d$ where $d=2-\log_2 3$.
For real $X>Y\ge1$ let $R=X/Y\to\infty$. Take any nonempty set
$A$ of integers $z\in(Y/2,Y]$ prime to three. Uniformly in $Y,A$,
$$
\boxed{
 \#\{x\in[X,(1+\delta)X)\cap\mathbb N:
      \tau_Y(x)\le C\log_2 R,\ T^{\tau_Y(x)}x\in A\}
             = |A| R^{1+o(1)} .}                                 \tag{1}
$$
The same exponent holds with the extra restriction that $x$ be odd
and prime to three. Even $z$ are allowed. For the lower bound each
$z$ can be assigned one exact clock $t$ and one odd count $q$ with
$$
 q=d^{-1}\log_2 R+O_\delta(1),\qquad t=2q+O_\delta(1).
$$
In particular an arbitrary subset of eligible endpoints cannot gain a
fixed power of $R$ in the count per endpoint under this first-entrance
map, even if the subset consists of a single integer.

## 2. Upper bound with the time cap

For a fixed $z,t,q$ let $W=2^t/3^q$. All states $x_j$ before arrival
are above $Y$. Multiplying the one-step identities gives
$$
 x=Wz\prod_{j<t:\ x_j\ {\rm odd}}(1+1/(3x_j))^{-1},
 \qquad 0\le Wz-x\le Wz\,t/(3Y).
$$
If $Y\ge\log_2 R$, then $Wz\le (1+\delta)X\exp(C/3)$.
The possible starts therefore lie in one interval of length
$O_C(R\log R)$ for each clock pair. There are $O_C(\log^2 R)$ pairs.
For $Y<\log_2 R$ the entire launch interval has $O(R\log R)$
integers. Both give $O_C(R(1+\log R)^3)$ per endpoint.

## 3. A narrow family of starts with no previous entrance

Write $L=\log_2 3$ and $q_0=\lfloor(\log_2 R)/d\rfloor$. Choose
$q=q_0-j$ with $0\le j\le J_\delta$ and an integer $t$ such that
$$
 (1+\delta/3)X/z < W=2^{t-Lq} < (1+2\delta/3)X/z .
$$
Indeed the allowed log interval for $t-Lq$ has fixed positive
length. The fractional parts of $jL$ form a dense rotation since
$2^a=3^b$ is impossible for positive integers $a,b$. A finite initial
segment meets every arc of this length, also after any translation.
As $1\le Y/z<2$, we have $0\le t-2q=O_\delta(1)$. In particular
$t\le C\log_2 R$ for sufficiently large R.

Take the lower-bound family of [Every row §2](EVERY_ROW.md), with the
small policy tolerances fixed first. In reverse order write $T_i$
for the sum of the first $i$ gaps. That construction ensures
$T_i-Li\ge 2\epsilon q-O(1)$ for **every** $1\le i\le q$.
After those i inverse gaps the state is
$$
 y_i=2^{T_i-Li}\left(z-\sum_{j=1}^i3^{j-1}2^{-T_j}\right).
$$
The subtracted sum is $O(q2^{-2\epsilon q})=o(1)$ uniformly.
Every $y_i$ therefore exceeds $2z$ for large $q$. Within a gap the
intermediate reverse states before the inverse odd step are successive
doublings of $z$ or of an earlier $y_i$. These all exceed $Y$ because
$2z>Y$. The terminal $z$ is genuinely the **first** entrance.
The initial reverse gap also works at an even unit $z$, since an
integral $(2^a z-1)/3$ is positive and odd there as well.

The launch $x=y_q=W(z-o(1))$ lies in the required interval.
The construction in Every row, letting its tolerances tend to zero
after taking the lower limit, gives at least
$$
 2^{t h_2(q/t)-Lq-o(q)}=2^{dq-o(q)}=R^{1-o(1)}
$$
distinct odd unit launches per $z$. Here $h_2$ is binary entropy.
All choices were uniform, and the sets for different $z$ are disjoint
by first entrance. This proves (1).

## 4. What this changes for a fixed floor

If a positive integer never reaches 1, some odd unit $z$ also fails
by taking the odd part and making one next-odd step. Taking $Y=z$
and $A=\{z\}$ in (1) gives $X^{1-o(1)}$ failures in **every**
fixed relative interval at large X. This would include a nontrivial
cycle as well as an escape. A fixed certified floor has the same
consequence for eternal survivors above it. Thus a power saving for
actual survivors, even on a subsequence of such intervals, would
suffice under the proposed inverse estimates.

This sharpens the exponent comparison in the
[fixed-floor discussion](../../../integrated/exceptional-mass/README.md).
It gives no bound on the number of surviving endpoints and does not
cover a different stopping rule automatically. The external input of
[Passage §2](../renewal/PASSAGE.md) gives a positive lower density
for cumulative predecessor counts of a fixed odd unit. That input
alone gives neither the first-entrance restriction nor uniformity
in each prescribed relative interval. A count of only the initial no-descent roots cannot be
used for all their predecessors.
