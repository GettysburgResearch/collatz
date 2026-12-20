# First descent as a sum of powers with no time bound

**PROPOSED.** Use the shortcut $T(2v)=v$, $T(2v+1)=3v+2$ on positive integers and count odd departures by $Q_t$. Write $\ell$ for binary length. The sole orbit question in this note is
$$
 G(x)=[\exists\ 1\le t\le\ell(x):T^t x<x].
$$
Consider a second problem on two positive binary integers,
$$
 \mathcal A(q,C)=
 \left[ C=\sum_{j=0}^{q-1}3^{q-1-j}2^{a_j}
                    \quad\text{for some }0\le a_0<\dots<a_{q-1} \right].
$$
No maximum exponent or final date is specified. There is a single deterministic query from $\mathcal A$ to $G$, and a deterministic OR of queries from $G$ to $\mathcal A$. Both encoders are uniform $\mathrm{TC}^0$, using [iterated arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9) and the first question of [Records](../oracle/RECORDS.md). There is also a single query from $\mathcal A$ to the [short rational period test](PERIOD.md).

The sum is the familiar parity-word constant. Its use here isolates the question of **positive** descent as membership in a set with a unique representation at each fixed count. Testing membership in polynomial time is easy. For example, find the lowest one bit of $C$, subtract the corresponding power of two times $3^{q-1}$, and continue with decreasing $q$ and strictly increasing positions. An algorithm for testing membership in smaller complexity classes could instead use the two reductions. No such improvement is proved here.

## 1. Turning an unbounded representation into one descent question

Necessarily $C\ge 3^q-2^q\ge3^{q-1}$ and $3\nmid C$. The first inequality takes the positions $0,\ldots,q-1$. In particular $q\le\ell(C)$, which can be checked before expanding any powers.

On the rationals with odd denominator, parity is defined by reduction modulo two and the same two affine rules are used. We have
$$
 \mathcal A(q,C)\quad\Longleftrightarrow\quad
 -C/3^q\text{ reaches zero using exactly }q\text{ odd departures}
$$
provided $3\nmid C$. Indeed the affine formula over the proposed word gives zero. To check the word, at each positive length $k$ it selects the unique input residue modulo $2^k$ on which the formula is integral at 2. These residues determine the physical word because changing the next bit changes the next parity by an odd coefficient. Conversely a trajectory to zero gives the displayed representation by the affine formula. With $3\nmid C$, using fewer than $q$ odds is impossible by the uncancelled factor of three in the denominator. This argument also shows uniqueness at fixed count by extending any shorter word with terminal zeros.

Take the initial, unperturbed question in [Records §§1–2](../oracle/RECORDS.md) with
$$
           x=2^q,\quad t=q,\quad y=3^q+C,\quad
           \text{claimed odd count }q.
$$
Here the actual count is zero and the actual state is one. Thus the auxiliary rational in that test is $-C/3^q$. If the answer is yes, the proof in Records forces this rational to reach zero in at most $q$ odd departures. Conversely if the representation exists, the last odd position is at most $\ell(C)-1$, so the prescribed suffix of length $L>\ell(C)$ contains exactly those $q$ odds. At the penultimate date the total multiplier is the scheduled $B\le19/20$. The same relative error estimate as in Records forces a yes. Obvious no instances, including $3\mid C$, can map to $G(1)=0$. This is one ordinary positive launch of polynomial bit length.

## 2. Descent by an OR of sums

Write $n=\ell(x)$. If $x$ is even then descent occurs in one step and we may use a fixed yes instance. For odd $x$ try all
$$
 1\le t\le n,\quad 1\le q\le t,\quad
 y=\left\lfloor 3^q x/2^t\right\rfloor+j,\qquad 0\le j\le t,
$$
retaining $1\le y<x$ and $C=2^t y-3^q x>0$. Ask $\mathcal A(q,C)$ on all retained pairs.

If first descent is at $t$, take $q=Q_t(x)$. The cumulative multiplier $\lambda_i=3^{Q_i(x)}2^{-i}$ obeys $T^i x/\lambda_i$ nondecreasing. In particular $\lambda_t\le\lambda_i$ at a new low for every $i\le t$. Hence
$$
 0\le T^t x-\lambda_t x
 =\frac12\sum_{i<t} (T^i x\bmod 2)\,\lambda_t/\lambda_{i+1}\le t/2 .
$$
The true $y$ is on the list and its parity word represents $C$.

Conversely a representation may put some positions **at or after** $t$. Let $p$ of its positions be below $t$ and let $C_0$ be their count-$p$ constant (zero for $p=0$). Then
$$
 2^t y=3^q x+C=3^{q-p}(3^p x+C_0)+2^t C_1
$$
with $C_1\ge0$. Divisibility forces the first $t$ departures from $x$ to be exactly the designated prefix, so $y=3^{q-p}T^t x+C_1\ge T^t x$. A yes therefore certifies descent, including in the presence of extra positions. Taking the least $t$ from all positive answers returns the first descent date. The same argument gives the exact running minima by prefix minima of accepted $y$ together with $x$, as in Records. For general minima on even inputs allow $q=0$ with the separate test $C=0$.

## 3. A many-one hardness transfer with no list of candidates

This part has two levels.

* The [three-row construction](../descent/Collatz_first_descent.md) gives $\mathrm{NC}^1$ hardness under nonuniform $\mathrm{TC}^0$ many-one reductions.
* Conditional on the [polynomial-width switch input and its readout](../programs/REDUCTION.md), the conclusion extends to $\mathrm L$.

Both transfers use the same calculation. The source reductions give a positive integer $X$, a prefix of $r$ odd departures, a body of length $m$, an acceptance count $s\le m$ for this body, and a final reservoir of $p$ steps. Write
$$
 t=r+m+p,\quad q=r+s,\quad 1/2<R=3^q/2^t<3/4 .
$$
All these parameters are independent of the answers. On acceptance the body has count $s$ and all $p$ remaining steps halve. On rejection the total count through $t$ strictly exceeds $q$. In the first transfer $m=59w,p=64w$ for $w\ge1$ letters. In the second $p\ge32m$.

Compute, by parallel arithmetic, the integer $y$ nearest $R(X+1)$ with either tie convention. On acceptance,
$$
 T^t X=R(X+1)+2^{-p}(E-3^s2^{-m}),\qquad
                  0\le E\le(3/2)^m-1 .
$$
This uses $T^r X=3^r2^{-r}(X+1)-1$. The body contributes at most the given geometric sum by replacing every step in the additive recurrence by its larger branch. The absolute error is at most $2^{-p}(3/2)^m<1/2$ for both schedules. Thus $y$ is the correct state and $\mathcal A(q,2^t y-3^q X)$ accepts. On rejection no representation exists, since §2 shows that **any** such representation forces $Q_t(X)\le q$. The integer $2^t y-3^q X$ is positive since $R>1/2$ and rounding costs at most $1/2$. Its bit length is at most $t+1$. No answer is needed to choose this sole query.

The hardness concerns the decision problem. It does not imply that extracting a long parity word is inherently sequential or that any large input escapes.

## Replay

[check_sums.py](check_sums.py) compares the greedy test with exhaustive increasing positions on small integers, the descent OR with direct orbits, and a selection of membership tests with the actual first question of Records. It also checks the nearest-integer formulas in the three-row case and the rational period applications in [Period](PERIOD.md). Use Python 3 with assertions enabled. These tests concern finite inputs only.
