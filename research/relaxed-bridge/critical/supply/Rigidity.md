# What the balanced count controls in the critical moment

**Explore · PROPOSED.** This applies [BridgeEnvelope][be] (3)
to the ordinary height moments in [Survival][surv] and
[Moment][mom]. The conclusion bounds the loss in the logarithmic
decay exponent by an inverse count at one *exact* total. It leaves
open even positivity of the global exponent. We use
[OptimalSupply][sup] (1) where specified below.

## 1. The two inputs

Use $L,D,\gamma,g,a_*,s_*=s_{a_*},a(s),\psi(s)$ from
[BridgeEnvelope][be]. Explicitly $L=\log2,\ D=\log3,\ \gamma=D/L$,
$g(v)=vL-D$, $a(s)=1/(1-2^{-s})$, $a(s_*)=a_*$, and
$\psi(s)=\log(2^s-1)-(s-1)D$.
For the odd return $Sx=(3x+1)/2^{v_2(3x+1)}$, set
$$
 W_n(x)=x\prod_{i<n}\left(1+\frac1{3 S^i x}\right).
$$
Take one of two domains of positive odd launches.

* All such $x$ at every $n$.
* Those with $S^n x=y$, at a fixed positive odd $y$ prime to three.

Use the same domain for both quantities below, and put
$$
 g(A)=\liminf_n\frac1n\log\min_x W_n(x),\qquad
 J(s)=\liminf_n-\frac1n\log\sum_x W_n(x)^{-s},\qquad s>1.
$$
The global domain gives precisely [Survival][surv] (8) and the
fixed domain gives $A_y,J_y(s)$ of [AboveFair][af]. Indeed in
the latter case $W_n(x)=y2^{u_n(x)}3^{-n}$, where $u_n$ is the
total number of shortcuts through those $n$ odd returns. In
either case $\gamma\le A\le a_*$ by positivity and
[OptimalSupply][sup] (1).

The second input $C(A)$ uses the *maximum* over all trit sources
of the number of integral $n$-letter inverse words with partial
totals $S_i\ge Ai$ and $S_n=\lceil An\rceil$, taking the limsup
of the natural log divided by $n$. It is defined independently
of which ordinary domain we chose. Put $b=b(A)$, the unique
$s\in[1,s_A]$ with $s g(A)-\psi(s)=C(A)$, as in
[BridgeEnvelope][be] §1. In fact $b\le s_*$, since at $s_*$
the left side is $s_*(g(A)-g(a_*))\le0$.

## 2. Bounds

In either domain,
$$
 \boxed{
 \begin{array}{ll}
 J(s)=\psi(s) & (1<s\le b),\\
 s g(A)-C(A)\le J(s)\le s g(A) & (s\ge b,\ s>1).
 \end{array}}                                                     \tag{1}
$$
One also has $J(s)\le\psi(s)$ throughout $1<s\le s_*$. If
$A=\gamma$, then $b=1$ and $J(s)=0$ for every $s>1$.
In particular at $s=2$, using [BridgeEnvelope][be] (1),
$$
 \boxed{ (2-h_2(1/A))g(A)\le 2g(A)-C(A)
                       \le J(2)\le 2g(A). }                     \tag{2}
$$
Here $h_2$ denotes binary entropy in bits. In the global case this
is the rate for the second moment of [Moment][mom] by its identity
(1) and the tail estimate there. The upper bound $2g(a_*)<D$
ensures the tail cannot affect the liminf exponent.

For a fixed target, one term gives $J(s)\le s g(A)$. The supplied
counts at $a(s)>a_*$ give $J(s)\le\psi(s)$ for $s<s_*$ and
then at $s=s_*$ by continuity, exactly as in [Survival][surv] §4.
Nonnegativity settles $A=\gamma$. For $\gamma\le\beta<A$,
the global minimum of $S_i-\beta i$ along any integral inverse
word from $y$ is attained within an initial segment of bounded
length, by the definition of $A$. Include index zero, so the
total at the cut is bounded too. The remaining suffix lies in
the cone of slope $\beta$. Summing over the finitely many possible
initial pieces as in [AboveFair][af] §3 gives
$$
                    J(s)\ge\psi(s)-F(s,\beta).
$$
Now let $\beta\uparrow A$. The functions $C,b$ are continuous by
[BridgeEnvelope][be] §5 and uniqueness of the root on
$[1,s_\beta]$. Apply (3) there to obtain (1).

For the global domain the same one-term upper bound and supplied
bound hold. If $A=\gamma$ we are done. Otherwise $J(s)>0$
for some $s$ by [Survival][surv] (8). Thus every launch reaches a
cycle and there are only finitely many cycles by §2 there. In
particular the global $J(s)$ is the minimum of the fixed-target
rates over all cycle points, and every such target has
$A_y\ge A$ by domain inclusion. We can use the same
$\beta<A$ at all of them, proving the claim. Alternatively the
identity (8) follows directly by setting $m_n=\min_x W_n(x)$ and
bounding the sum at $s>2$ between $m_n^{-s}$ and
$m_n^{2-s}\sum_x x^{-2}$.

## 3. A conditional exact formula and the remaining distinction

If $C(a_*)=0$, monotonicity in [BridgeEnvelope][be] §5 gives
$C(A)=0$ for either domain. Then the exact answer is
$$
              J(s)=
 \begin{cases}
     \psi(s)&1<s\le b,\\
     s g(A)&s\ge b,\ s>1.
 \end{cases}
$$
Here $b$ is the first intersection of the two branches on
$[1,s_*]$, including $b=1$ when $A=\gamma$. This implication
by itself would still permit a zero rate.

For the global domain, $A=a_*$ on its own would already force
ordinary convergence. Indeed $A>\gamma$ precludes escape as in
§2. Any cycle minimum $m$ yields
$g(A)\le\log(1+1/(3m))$ by starting on that cycle. Since
$1/(3g(a_*))<9$ only $1,3,5,7$ need be checked, and they all
reach one. If in addition $C(a_*)=0$, both branches are sharp
at every tilt of [Survival][surv] (9). We have established neither
of these two hypotheses.

[af]: AboveFair.md
[be]: BridgeEnvelope.md
[mom]: ../../eliminate/Moment.md
[sup]: ../../exceptions/OptimalSupply.md
[surv]: ../../grid/Survival.md
