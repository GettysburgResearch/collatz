# A lower speed forcing the two minima to coincide

**Explore · PROPOSED.** This strengthens the speed condition in
[PR 252, Contact][old], using the residue of the smaller launch
during two successive blocks and a monotone comparison on the real
corrections. No probabilistic hypothesis or computational cutoff for
Collatz enters. The unknown here is a lower speed of *representatives*,
which may be less than the speed of the trajectory.

## 1. Statement

Use the ordinary shortcut and equal-time **unit** classes of an
escape from [Rivals §§1–2](Rivals.md). Thus $b_i$ is the least
integer prime to three in class $i$ and $p_i$ is the permanent
optimum for the score $3^{Q_n(x)}x$. Put
$$
 L_i=W(p_i)-p_i,\qquad u_i=\log_2(W(p_i)/L_i),\qquad
 \gamma=\log_2 3,\qquad \sigma=26/17,\qquad
 \nu=\gamma/\sigma-1 .
$$
Let $C_N$ count $0\le i<N$ with $p_i=b_i$ odd and $L_i<7$. Then
$$
 \boxed{\displaystyle
 u_N-u_0\le \nu N+8(1+C_N),\qquad
 \nu=\frac{\log_2(3^{17}/2^{26})}{26}=0.036321635\ldots .}       \tag{1}
$$
Consequently if $\alpha=\liminf_i(\log_2 b_i)/i>\nu$, these
coincidences have lower density at least $(\alpha-\nu)/8$. The
previous sufficient threshold is $\log_2(9/8)/3=0.05664166\ldots$,
with a stronger size restriction $L_i<5$ on the contacts there.

For the consequence, $u_i\le\log_2(b_i+1)$ since
$D(p_i)\ge D(b_i)\ge1/(b_i+1)$. Conversely
$D(p_i)\le\sum_{t\ge i}1/(3b_t)$ by [Rivals (2)](Rivals.md).
For any $0<a<\alpha$ the sum is $O_a(2^{-ai})$. This proves the
required equality of lower speeds when $\alpha>0$.

## 2. Dynamics away from the counted dates

Use $J_i,c_i$ from Rivals (2). On an even launch $p_i$ both are
zero, and on an odd one $J_i\ge1$ and $1\le c_i\le3^{J_i-1}$ with
$c_i$ odd and prime to three. In particular $c_i=1$ for $J_i=1,2$
and $c_i\le7$ for $J_i=3$. We have
$$
 2p_{i+1}=3^{J_i}p_i+c_i,\qquad
 2L_{i+1}=3^{J_i}L_i-c_i,\qquad
 0\le u_{i+1}-u_i\le\log_2\frac{3L_i}{3L_i-1}.                  \tag{2}
$$
Call an update with $J_i\ge2$ a skip. Otherwise $p_{i+1}=Tp_i$.
On an interval without counted dates an odd $p_i$ with $L_i<7$
has the special form
$$
         p_i=3m-2,\qquad W(p_i)=3W(m),\qquad
         L(m)=(L_i-2)/3,\qquad m=b_i\ {\rm odd}.                \tag{3}
$$
Indeed let $m$ be the least integer at the minimum corrected
height among units in the class, and write
$W(p_i)=3^d W(m)$. If $d=0$, optimality gives $p_i\le m$.
In this case $p_i=b_i$ since $D(p_i)\ge D(b_i)$ and
$W(p_i)\le W(b_i)$. This would count the date. Otherwise
$$
 L_i=3^d L(m)+(3^d m-p_i).
$$
The parenthesis is a positive integer by optimality and the unit
condition. Since $L(m)\ge1$ we have $d=1$. Even $m$ would give
$L(m)\ge2$. For odd $m$ the parenthesis is even and must equal two.
To check $m=b_i$ even at early dates, any $x$ at a higher level
satisfies $x/W(x)\ge p_i/W(p_i)$, whence $x\ge p_i=3m-2\ge m$.
In particular $L_i\ge5$ in (3).

We need two arithmetic restrictions on such an odd launch $p_i$.
Words like $110$ refer to **actual** departure parities from that
launch. They control the sequence $p_i,p_{i+1},\ldots$ until a skip.

1. The actual word begins with $110$ or $1111$. In the second case
   $L_i\ge19/3$. Indeed $L(m)<5/3$ and the true odd update is
   $L(Tm)=(3L(m)-1)/2$. As even inputs have correction at least
   two, $m$ begins with at least two odd departures. If it begins
   with at least three, $m\equiv7\bmod8$, so $p_i\equiv3\bmod8$
   gives $110$. Otherwise $T^2m$ is even and
   $L(T^2m)=1+(9/4)(L(m)-1)<5/2$, forcing $T^3m$ odd.
   This means $m\equiv11\bmod16$ and $p_i\equiv15\bmod16$.
   In this case $L(T^2m)\ge2$ gives $L(m)\ge13/9$.
2. Suppose a true $110$ block connects two dates of form (3),
   with associated launches $m,m'$. Then
   $$
             m'=(9m+1)/8\equiv8\bmod9,\qquad m\equiv1\bmod3.
   $$
   The formula follows by iterating $T$ three times from $3m-2$.
   If $m\equiv2\bmod3$, take $x=m-1$, an even unit smaller
   than $m$. Its parities $011$ give $T^3x=m'$ since
   $m\equiv7\bmod8$. Hence $x$ belongs to class $i$, impossible.
   The two residues prohibit consecutive $110$ blocks connecting
   **three** such dates.

## 3. The comparison function

Write $a=13/2$. On $a2^k\le x<a2^{k+1}$ for integral $k$ put
$$
     G(x)=\min\{3x-2^k,\ (3a-1)2^{k+1}\}.
$$
This function is continuous, nondecreasing, $3$-Lipschitz, satisfies
$G(2x)=2G(x)$, and lies between $(37/13)x$ and $3x$. A short iteration
gives
$$
                  G^{17}(8)=539617664>2^{26}\cdot8 .             \tag{4}
$$
Thus for all $q\ge0$, $G^q(x)\ge2^{\sigma q-3/2} x$.
Indeed take a dyadic translate of 8 in $(x/2,x]$, iterate full
blocks of 17, then use $G(y)\ge (37/13)y$ for at most 16 remaining steps.
Here $16(\sigma-\log_2(37/13))<1/2$.

Starting at a date with $L=x$, after $t$ updates write $X=2^t L$
using the new correction. Its next update is
$$
                      X\mapsto3^J X-2^t c.
$$
Even dates leave $X$ unchanged. At any odd date with $L\ge a$
this update gives at least $3^{J-1}(3X-2^t)\ge G^J(X)$ by the
definition of $G$. We next prove that an odd date with $L<a$ also
initiates a short block satisfying
$$
                  2^t L_{\rm end}\ge G^{q}(x),                  \tag{5}
$$
where $q$ sums the $J$ values of the block. It suffices to have
the next nine dates, including the initial one, free of counted
dates. The block takes at most seven updates.

## 4. Low corrections

Start with $5\le x<a$ at an odd date of form (3). Use date zero
for the start of this block. With the updates and remainders
fixed, the left side of (5) is affine in $x$ with slope $3^q$.
Since $G^q$ is $3^q$-Lipschitz, a comparison at a lower endpoint
suffices. We may always remove an extra factor $3^r$ on the left
when lowering the comparison exponent $q$ by $r$, since
$G(y)\le3y$. The needed values are listed here.

| $x$ | $G(x)$ | $G^2(x)$ | $G^3(x)$ | $G^4(x)$ | $G^5(x)$ | $G^6(x)$ | $G^7(x)$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| $5$ | 14.5 | 41.5 | 120.5 | 345.5 | 1004.5 | 2885.5 | 8400.5 |
| $167/27$ | $325/18$ | $313/6$ | 148.5 | 429.5 | 1224.5 | 3545.5 | |
| $19/3$ | 18.5 | 53.5 | 152.5 | 441.5 | | | |

**Early skip.** If one of the first three odd updates is a skip,
stop just after it. These odds occur at dates zero, one and
at latest three by §2. Before the skip the lower bounds on $X$
evaluated at $x=5$ are $5,14,40$ respectively. For $J=2$ the
three possible endpoint bounds are $44,124,352$, beating
$G^2,G^3,G^4$ at 5. For $J\ge3$ use
$3^{J-3}(27X-9\cdot2^t)$. The bounds before the extra factor
are $126,360,1008$, beating $G^3,G^4,G^5$ at 5.

**Four consecutive odd departures.** If the actual word starts
$1111$ and the preceding case does not apply, take all four dates,
including any skip on the last. Four ordinary odds give
$81x-65\ge448$ at $x=19/3$, enough for $G^4$. The last skip only
introduces an extra factor at least $3^{J-1}$ compared with the
ordinary formula.

**A first $110$ block.** In the remaining case the first three
updates are ordinary $110$. At date three the correction is
$(9x-5)/8<107/16$. The launch must be odd. Otherwise halving
repeatedly reaches an odd correction below five within two steps
since all corrections are at least one. This would count a date.
The launch at date three satisfies (3), with $m'\equiv8\bmod9$.
The third odd update, at date three, is ordinary by our first case.

Suppose the **fourth** odd update, at date four, is a skip.
Before it $X=27x-23$ (at $x=5$ this is 112).
For $J=3$ we get $27\cdot112-7\cdot16=2912$ at 5, enough for
$G^6$. For $J\ge4$ use $3^{J-4}(81\cdot112-27\cdot16)$,
with the parenthesis $8640$, enough for $G^7$.
For $J=2$ the expression $9(27x-23)-16$ is 1280 at $167/27$,
enough for $G^5$ on $x\ge167/27$. If $x<167/27$, the correction
at date three is below $19/3$. Its actual prefix must therefore
be $110$. The $J=2$ update at date four, $(9p+1)/2$, has opposite
parity to $(3p+1)/2$ for odd $p$. Thus date five is odd.
Include that update as well. The resulting bound at 5 is at least
$3\cdot992-32=2944$ before any extra factor, enough for $G^6$.

Finally suppose there is **no** skip through date four.
The actual word from date three cannot start $110$. Otherwise
date five is even, and at date six the correction would be below
$(9\cdot107/16-5)/8<7$. The launch at date six must again be odd
by the same halving argument, contradicting §2 part 2. So the
word from date three begins $1111$, and $x\ge167/27$. Count through
date six, stopping at a skip if there is one. At the lower endpoint
$x=167/27$ the ordinary values after the fifth and sixth odd
updates are 1216 and 3584 respectively. If the fifth is a skip
use $3\cdot1216=3648$ for $G^6$ before any extra factors.
Otherwise use $3584$ for $G^6$, also valid with a skip at the
last update. This proves (5) in every case.

## 5. Accounting

On any interval without counted dates, use these blocks or single
updates while at least nine dates remain. Monotonicity and dyadic
scaling allow the comparisons (5) to compose. For the resulting
prefix of length $t$ and total count $q$, (4) yields
$$
 t+\log_2(L_{\rm end}/L_{\rm start})\ge\sigma q-3/2.
$$
By (2), the increase in $u$ is at most $(\gamma-\sigma)q+3/2$.
Any remaining eight updates cost at most $8(\gamma-1)$.

Split $[0,N)$ at its $C_N$ counted dates. Each such date costs
at most $\gamma-1$. Thus at every $j\le N$, with
$Q=\sum_{i<j}J_i$ and $U=u_j-u_0$, we have
$$
      U\le(\gamma-\sigma)Q+6.78(1+C_N).
$$
At the last $j<N$ with $L_j<20$, use
$\gamma Q=j+U+\log_2(L_j/L_0)\le j+U+\log_2 20$
to get $U\le\nu j+7.2(1+C_N)$. The date itself costs at most
$\gamma-1$, and later dates cost at most
$\log_2(60/59)<\nu$ each. This proves (1). If no such $j$ exists the
last estimate covers the whole interval.

[old]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/CONTACT.md
