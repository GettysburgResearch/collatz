# Bounded odd runs obstruct every finite one-edit table

**Explore · PROPOSED, finite signed certificates and counting.**
The constructions use two rational negative orbits with the same
denominator. They give ordinary **positive** witnesses for arbitrarily
long finite horizons. They give no positive witness for an infinite
horizon and do not resolve ordinary convergence.

Use $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. An edit
at a departure $x$ replaces $T(x)$ by $T(9x+4)$. This represents a
single extra multiplication at an even site, whether $x$ is odd or
even. A meeting by $B$ means that some endpoint through $B$ halvings
equals $T^L(m)$ with $0<m<n$. Unless stated otherwise the ordinary
comparison clock $L$ is unlimited.

## Results

Let $D=88519643=3^{19}-2^{30}$. In either row below take $n\ge1000$
with $Dn+M\equiv0\pmod{2^B}$, $B\ge1$. Odd runs refer to the first
$B$ ordinary departures.

| Family | $M$ | Longest possible ordinary odd run | Edits allowed |
|---|---:|---:|---|
| A | 319204443 | 9 | At most one, in any slot |
| B | 505553659 | 12 | Any number, at dates at least 114 apart |

**Arithmetic obstruction.** For either row, if $3^A\mid n-1$,
a meeting requires **more than $a+A$ ordinary odd inputs** on the
other arm. Here $a$ counts all multiplications in the chosen forward
path. For family A, even on every edited path the runs of odd
departures have length at most eleven. Its initial ordinary run has
length seven for $B\ge8$.

**Unrestricted comparison clock.** In each row, for $B\to\infty$
with $B\le(\log_2 X)/100$, sample the indicated progression within
$X\le n<2X$. The probability of **no meeting by $B$** tends to a
limit in $(0.456,0.486)$. The limits need not be equal. No condition
on $n\bmod3^A$ is imposed for this conclusion.

**Synchronization in family B.** If $B\ge127$ and the last edit
occurs by $B-126$, the endpoint at $B$ is exactly the ordinary endpoint
at $B$, with equal multiplication count. This holds even for multiple
edits at the prescribed spacing.

In particular, a plan to handle long odd runs separately via
[Six](Six.md) and cover everything else by a finite list of one-edit
meetings cannot work. For any bounds on the forward and comparison
clocks take $B$ and $A$ at least those bounds. The Chinese remainder
theorem supplies arbitrarily large positive witnesses with both
congruences. The same obstruction applies to bounded attempts to
reach a long odd run first. In family A, through the chosen horizon,
there are no such ordinary runs of length ten and no edited runs of
length twelve. There is no obstruction here to a genuinely unbounded
selector.

By [Two](Two.md), for $B\ge55$ the survivors in family A always
have meetings with two edits. In family B, **every** meeting by
the horizon for a survivor requires a pair of edits closer than
114 slots. The statement concerns access to smaller ordinary orbits,
not the number of violations needed to reach 1 without a time bound.

## 1. Two signed certificates

Use [Potential](Potential.md) with $a=19,b=30$ in that note, and
$U=7100000000$. Here the letters $a,b$ will instead denote actual
multiplication and halving counts. Let $S=S_D$ act on the numerator
of $-x/D$, and $J(x)=S(9x-4D)$ be the edited numerator map.
The following are the anchor grades.

| Family | $W$ | Values $w(C)$ | Last-failure candidates |
|---|---:|---|---:|
| A | $M$ | $w(1472628443)=49$, $w(1533374555)=50$, $w(4424268871)=78$ | 24 |
| B | $M+D$ | $w(1965172715)=41$ | 33 |

Run `python -B check_ghost.py`. The [checker](check_ghost.py) and
[common potential calculation](signed_potential.py) give

$$
            w(Q)\ge0,\qquad Q\le W2^{w(Q)/19}               \tag{1}
$$

for every $Q$ reaching one of the specified anchors of its family.
All anchors have period 30 with nineteen odd departures. The twist
in the modular calculation of [Potential](Potential.md) is 1 here.

From $M$ the two ordinary signed paths have preperiods 19 and 7
respectively, both followed by period 30. The checker verifies the
run bounds, with an extra repetition for runs crossing a boundary.
On every allowed path the signed endpoint $c$ has

$$
                        w(c)=30a-19b.                        \tag{2}
$$

Indeed $w(M)=0$. The recurrence for an ordinary step gives (2).
For family A test every position in the preperiod and one complete
period, checking
$w(J(x))=w(x)-19+30(2+[x\text{ odd}])$. The subsequent ordinary
path again satisfies the recurrence. All three anchors are reached
by some allowed paths.

For family B start with the ordinary signed path and close its set
of numerators under $S$ and $S^{113}J$. The checker finds a closed
set of 50 possible numerators at which editing is permitted by the
spacing rule. Including the waiting positions after an edit gives
819 states. Check the same grade identity at all 50 eligible states.
At each such state, the edited and ordinary continuations synchronize
with the same multiplication count within at most 127 slots including
the edited one. This is checked by direct iteration. Thus the last
edit through $B-126$ can be erased at date $B$, then the preceding
edit, and so on. This cancellation in reverse order does not require
disjoint synchronization intervals.

These signed calculations lift to the physical path for the entire
specified horizon. The initial difference in numerators is divisible
by $2^B$, and $D$ is odd. Hence the parities agree at each departure,
and after $b\le B$ halvings the physical value is

$$
                  Y=3^a(n+M/D)/2^b-c/D.
$$

In particular equal signed endpoints with equal clocks and
multiplication counts give an actual equality at the positive start.

## 2. Smaller meetings require extra odd inputs

Suppose the ordinary comparison from $m$ to $Y$ has $p=a-d$
odd departures with $d\ge0$ in $L$ steps. Undo that path also
from $-c/D$ as in [First](First.md). The starting difference in
numerators at $Y$ contains $3^a$ and each odd inverse consumes one
factor. With signed start $-Q/D$ the numerator $Q$ is integral,
$S^L(Q)=c$, and (2) gives

$$
\begin{aligned}
   w(Q)&=19(L-b)+30d,\\
   \alpha&=2^{L-b}3^d=2^{w(Q)/19}(3/2^{30/19})^d,\\
   m&=\alpha(n+M/D)-Q/D\ge \alpha(n-1).
\end{aligned}
$$

The inequality follows from (1) and $W\le M+D$. For $d\ge1$ we
have $\alpha\ge3/2^{30/19}>1000/999$, so $m>n$. At $d=0$,
$L-b\ge0$. If $L>b$ then $m\ge2(n-1)>n$. For $L=b$ the bound
$Q\le M+D$ gives $m\ge n-1$. Equality at $n-1$ would give
$Q=M+D$ even and $w(Q)=0$, impossible since an even input has
$w(Q)=19+w(S(Q))$. Thus a smaller meeting requires $p>a$.

Peel the last $a$ ordinary odd inputs backwards, including
intervening even steps and stopping on the last odd inverse.
For $a=0$ do nothing. With $E$ the peeled length minus $b$, the
result above gives an odd start

$$
  z=2^E n+H,\quad w(Q)=19E,\quad
  H=(2^E M-Q)/D,\quad
  -2^E\le H < 2^E M/D-1.                                    \tag{3}
$$

Here $E\ge0$, $Q>D$ is odd and $H$ is integral. For $E=0$ the only
possibility is $H=0$. Indeed $H$ is even, $M<6D$, and the checker
rules out $w(M-hD)=0$ for $h=2,4$. For $E\ge1$, $H$ is odd, giving
$z_*=2^E+H>0$.

## 3. A second ordinary evaluation

If $3^A\mid n-1$ and at most $A$ ordinary odd steps remain to undo,
do so also from $z_*$, since $z-z_*=2^E(n-1)$. This produces a
positive integer $m_*$. Write $l$ for the remaining length and $s$
for its odd count. The affine relation is

$$
         m=\beta(n-1)+m_*,\quad
         \beta=2^{E+l}/3^s,\quad
         m_*=\beta(1+M/D)-V,\quad V>1.
$$

The final inequality follows by applying the full inverse to $-c/D$,
strictly below $-1$. Both inverse branches preserve that interval.

If $m<n$ then $\beta<1$ and $m_*<M/D<6$. At $E=0$ we have
$z_*=1$. Undoing the prefix from 1 gives $m_*\le2^l/3^s=\beta$,
impossible. For $E\ge1$ we would need $3^s/2^l>2^E\ge2$ on the
ordinary path from $m_*\in\{1,2,3,4,5\}$. The only possibility is
$m_*=3,l=2$, by following each orbit to the cycle $1,2$. At this
position the output is 8, whereas $z_*$ is odd. This proves the
arithmetic obstruction.

## 4. The ternary law for the unrestricted comparison

Take all signed pairs $(E,H)$ in (3) with $E\ge0$, odd $Q>D$
reaching a designated anchor, $w(Q)=19E$ and
$Q=2^E M-DH$. Every such pair occurs at all sufficiently large
horizons. To see this, choose an allowed signed path to the same
anchor $C$ with counts $b_0,a_0$. If the path from $Q$ to $C$
takes $L$ steps and $p$ odd inputs, then

$$
                  19(L-E-b_0)=30(p-a_0).
$$

The clock difference is a multiple of 30. Continuing along the
anchor cycle therefore aligns the endpoints at clocks $B+E$ and $B$
with equal multiplication counts, for all sufficiently large $B$.
The ordinary start $z=2^E n+H$ shadows the required path since
$Dz+Q=2^E(Dn+M)$.

Apply [Limit §2](Limit.md) with variable $n$ instead of $n+1$
and initial data $(E,-H)$ in its inverse formulas. In particular
a sequence of $d$ inverse blocks of total length $l$ contributes
one ternary class whenever $2^{E+l}<3^d$. The complement of their
union has probability equal to the claimed limit. All estimates
transfer as follows.

* The bound $z\ge2^E(n-1)$ in (3) changes the first-crossing
  slack in [Kraft](Kraft.md) by $O(1/X)$ only. There are
  $O(2^E)$ available $H$ for each $E$.
* Family A has only $B+1$ edit choices at the final date. In family
  B the number of possible endpoints is at most **819**, even with
  many edits. Indeed $c$ belongs to that fixed set and (2) then
  fixes $a$ for fixed $B$. Each endpoint formula is injective in $n$.
  Equation (2) on the finite state set gives $a\le B+O(1)$.
  Thus the bound $Y=O(X^{1.006})$ needed for [AllClocks](AllClocks.md)
  still holds.
* Earlier meetings can be extended ordinarily. Every finite set of
  signed data is realized for all sufficiently large $B$ by the
  alignment argument. Truncation of the union at fixed depth and
  then passage to the limit is justified by the summable word bound
  of [Limit](Limit.md).

For the numerical bounds run `python -B check_ghost_density.py`.
The [checker](check_ghost_density.py) uses the rounded tail calculation
of [ThreeDensity](ThreeDensity.md), with identical cutoffs. For
$E\ge11$, the number of possible odd $Q\le W2^E$ congruent to
$M2^E$ modulo $D$ is at most $W2^{E-1}/D$ since $Q>D$.
This costs at most $W/(2^{11}D)$ in weight.

| Family | Signed pairs with $E<11$ | Crossed classes by depth 12, of 531441 | Outward rounded bounds |
|---|---:|---:|---|
| A | 701 | 274066 | $(0.4562,0.4843)$ |
| B | 736 | 273438 | $(0.4574,0.4855)$ |

These intervals concern the two stated path families only. In
particular, permitting two closely spaced edits always changes the
outcome for the survivors by [Two](Two.md).
