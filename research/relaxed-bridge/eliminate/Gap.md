# Outside the weight region, the clock gap grows at least logarithmically

**Explore · PROPOSED.** This strengthens the necessity part of
[Weights](Weights.md). The new count uses two kinds of substitutions
as in [Five](Five.md) and [TwentySeven](TwentySeven.md), with an
additional spacing estimate in the number of odd inputs. The five
finite marker tests are in [check_gap.py](check_gap.py).

## 1. Dichotomy and sampling convention

Use the ordinary shortcut $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for
odd $x$. Use $P,R_*,h$ and the two least forward clocks of
[Weights](Weights.md), with arbitrary comparison clocks and no edits.
Fix real weights $c,\lambda\ge1$ and

$$
                 F(n)=\min(n^2,\max(cP(n),\lambda R_*(n))).
$$

Inside the five-row weight region, $b_F=b_{\rm size}$ at every start.
**Outside it**, there are ordinary positive integers of unbounded size
with $h(n)\in\{2,3,4\}$ and

$$
              b_{\rm size}(n)=0,\qquad b_F(n)=\Theta(\log n).
$$

Thus on this family of orders a universal bounded additive overhead
would already imply equality of the two clocks everywhere.

Here is the quantitative version. Choose the **first failing row** in
the table, ordered as displayed. A row fails when both inequalities
are false. Write $r$ and $t$ for its numerical parameters and $D$ for
its spacing.

| Row | First alternative | Second alternative | $r$ | $t$ | $D$ |
|---|---|---|---|---:|---:|
| $H=3$ | $c\ge64/27$ | $\lambda\ge256/81$ | $16/27$ | 13 | 5 |
| $H=4$ | $c\ge256/81$ | $\lambda\ge1024/729$ | $32/81$ | 40 | 12 |
| $k=1$ | $c\ge(9/4)(64/81)^k$ | $\lambda\ge3(64/9)^k$ | $(8/9)^k$ | 22 | 12 |
| $k=2$ | same formula | same formula | $(8/9)^k$ | 238 | 53 |
| $k=3$ | same formula | same formula | $(8/9)^k$ | 2182 | 665 |

Take $X\to\infty$, $A_0\to\infty$ integers, $1\le B\le C$,
$2^C3^{2A_0}\le X^{0.005}$ and any $v\equiv-1\pmod{2^B}$.
First choose $A$ uniformly from $[A_0,2A_0)\cap\mathbb Z$. Then
sample uniformly in

$$
 X\le n<2X,\qquad n\equiv t\pmod{3^A},\qquad n\equiv v\pmod{2^C}.
                                                               \tag{1}
$$

**Theorem.** With probability at least $9/10-o(1)$ in this two-stage
sample, $b_F(n)>B$. Every member for large $X$ has $b_{\rm size}(n)=0$.
The lower bound averages over ternary precisions, with no assertion of
the same constant separately at each precision.

To see the logarithmic gap, choose $B=\lfloor(\log_2X)/1000\rfloor$,
$A_0=\lfloor(\log_2 X)/2000\rfloor$, $j=\lceil B/2\rceil$, $C=B+3j$.
Prescribe $B$ odd departures then $j$ copies of `100`, which gives one
binary class as in (1). All members have

$$
   m=T^C(n)\le (3/8)^j(3/2)^B(n+1)+1/5=o(n)
$$

by $(3/8)(3/2)^2=27/32<1$. Since $F(m)\le m^2$ and $F(n)$ has positive
limiting ratio to $n^2$ at the fixed center, all have $b_F\le C$ for
large $X$. This gives the claimed lower and upper order on starts with
a successful reduction. It does not establish a general upper bound.

## 2. Rank tests and long comparison paths

For $x>1$ use the coefficient

$$
   D_*(x)=\min_{0\le a\le\max(2,h(x))}
             (3^a-2^{a+1})^2/3^{v_3(Z_a(x))},
   \qquad Z_a(x)=3^a(x+1)-2^a(2x+1).
$$

This is the coefficient from (2) of [Weights](Weights.md). Put
$H=h(t)$ and $U=1/D_*(t)$. In the first two rows $U=9$. In the last
three $H=2$ and $U=t+5=3^{2k+1}$. For $A\to\infty$ the source
valuations are fixed by the center. The failing row gives

$$
         F(n)/n^2\longrightarrow f=\max(4c/3^H,\lambda/U)<r^2.
                                                               \tag{2}
$$

In particular the size clock is zero by the first inverse block of
[Weights](Weights.md), since $h(n)=H\ge2$.

For a potential meeting it suffices to consider the endpoint
$Y=T^B(n)=(3/2)^B(n+1)-1$. An earlier meeting continues to this one.
Take $T_*=\lfloor0.6\log_2 X\rfloor$. As in [Center](Center.md), the
long histories $T^L(m)=Y$ with $L\ge T_*$ cost $o(1)$ uniformly in
$A$. Indeed $F(m)<F(n)$ implies $m<n$ or $P(m)<n^2$. The same count
of large donors and small-return segments therefore gives at most
$O(T_* X^{0.994})$ possible endpoints below $100X^{1.006}$. Here $Y$
is injective in $n$ and in that range, and (1) has sample size
$N\gg X^{0.995}$ for each $A$.

For $L<T_*$ let $p$ be donor odds, $q=p-B$ and
$s=2^{L-B}3^{-q}$. The donor affine offset is at most $X^{0.36}$, so
$m=(1+o(1))s n$ with $m\to\infty$ uniformly. By (2) a reduction
requires either

$$
      s<r,\qquad\text{or}\qquad
      3^{h(m)}>4s^2/r^2.                                    \tag{3}
$$

In the latter alternative, when $m^2\ge F(n)$, we also need
$\lambda R_*(m)<F(n)$. For the last three rows this requires some
$Z_a(m)=g m+c_a$ with $G=|g|$ satisfying

$$
                 3^{v_3(gm+c_a)}>(9/64)UG^2s^2,               \tag{4}
$$

since $\lambda\ge3(64/9)^{k-1}$ by the earlier rows and $f<r^2$.
All uses of (3) and (4) below take $X$ sufficiently large at the fixed
weights. Rounding errors are $o(1)$ as in [Center](Center.md): each
congruence in $u=(n-t)/3^A$ costs the reciprocal modulus plus $1/N$,
with at most $O((1+\log X)2^{T_*})$ word and mode choices. A successful
moving component has $|gm+c_a|<n^2$ and hence $a=O(\log X)$.

### A finite comparison rule

For a physical formula $m=x+s(n-t)$ with fixed $x>1$ integral and
fixed positive rational $s$, the limiting ratios relative to $n$ are

$$
       s,\qquad p'=s^2 3^{H-h(x)},\qquad R'=s^2 U D_*(x).
$$

Indeed $m$ eventually agrees with $x$ to arbitrary ternary precision
and only the indicated finite indices are needed for the minimum.
The following checks exclude a reduction for all sufficiently large $X$.
First require $s\ge r$. Then use the criterion appropriate to the row:

* For $H=3$ require $p'\ge64/27$. For $H=4$ require $p'\ge4/3$.
  These give a limiting coefficient of $cP(m)$ at least $r^2$, using
  $c\ge64/27$ in the second case by the first passing row.
* For a $k$ row require either $p'\ge(9/4)r^2$ or both $R'>1$ and
  $(p'>1\text{ or }R'\ge64/9)$. In the first case the limiting
  coefficient of $cP(m)$ is at least $r^2$. In the second either both
  ranks have strictly increased or the limiting coefficient of
  $\lambda R_*(m)$ is at least $r^2$ by the lower bound on $\lambda$.

In each case the limiting coefficient of $F(m)$ exceeds $f$. The
identity $m=n$ is excluded separately.

## 3. Signed substitution for $q\le0$

Undo the comparison word also from $-1$. The initial difference
$Y+1$ contains $3^B$ so the first $B$ odd inverses can be undone
integrally. On magnitudes use $S(Q)=Q/2$ if even and $(3Q-1)/2$ if
odd. If the signed start is $-Q$ with $w$ even departures to 1, then
$1\le Q\le2^w$, since every odd inverse on magnitudes is nonincreasing.
The value of $w$ is unique, as reaching 1 earlier only adds odd
self-loops.

When $q\le0$ this covers the entire path. Write $d=-q$, $w=L-p$.
Then

$$
         s=2^w(3/2)^d,\qquad m=s(n+1)-Q\ge s n.
$$

Thus we need the second test in (3). Since $v_3(n+1)=0$, unless
$v_3(2Q-1)=d$ we have $3^{h(m)}\le2Q-1<2s$, contradicting (3).
In the remaining case $3^d\le2^{w+1}-1$, hence $d\le w$. Put
$x=s(t+1)-Q$, a positive integer, and let $i$ be the least nonnegative
integer with $3^i>4s^2/r^2$.

If $i\le A+d$, then $3^i\mid2x+1$, so $4s^2<2(t+1)s$ and $s<t+1$.
The finite test runs over all $2^w\le t+1$, $0\le d\le w$,
$s\le t+1$, $1\le Q\le2^w$ with $3^d\mid2Q-1$ and the correct
signed even count. Except for $(Q,w,d)=(1,0,0)$, which gives the
identity, every candidate passes the finite comparison rule.

If $i>A+d$, we have $3^{A+d}\mid2x+1$, so $2^{w-d}\ge3^A/(2(t+1))$.
For fixed $w,d$, this leaves at most $s/3^{A+d}+1$ choices of $Q$ by
the congruence. Each fixes one class of $u$ modulo $3^{i-A-d}$ and
costs at most $3^{A+d}/(4s^2)$ before rounding. Their product is at
most $(1+2(t+1))/(4s)$. Summing over $d\ge0$ and the indicated
$w-d$ costs $O_t(3^{-A})$ since $s=3^d 2^{w-d}$.

## 4. Positive substitution for $q>0$

Undo exactly the last $B$ odd inputs from $Y$, stopping on the last
odd inverse. Let $E$ count the even inverses in this part, and $-Q$
the corresponding signed start from $-1$. We obtain

$$
 z=2^E(n+1)-Q,\qquad z_*=2^E(t+1)-Q,\qquad
 Q\text{ odd},\quad 1\le Q\le2^E.
$$

The signed trajectory from $Q$ reaches 1 using exactly $E$ even
inputs. Call $z_*$ a marker. It lies in $[t2^E,(t+1)2^E)$, is odd
for $E>0$, and equals $t$ for $E=0$.

Continue backwards also from $z_*$ through $q'=\min(q,A)$ more odd
inverses. For $q<A$ use the entire remaining word. Otherwise stop on
the last odd inverse. Positivity and integrality persist since
$3^A\mid z-z_*$. Let $J$ be the length of this part, $x$ its positive
substituted start and $m'$ its physical start. Then

$$
 T^J(x)=z_*,\qquad \beta=2^{E+J}/3^{q'},\qquad
 m'=x+\beta(n-t),\qquad 1<x<\beta(t+1).                     \tag{5}
$$

For given $q',x$ there is at most one such formula. At a prescribed
odd count there is at most one odd endpoint, and the only possible
even marker is $t$. If that even value occurs the following halvings
down to the next odd endpoint stay below $t$, so no other marker
can occur at that count. The marker fixes $E$ by its binary length.

Write $M=2^{22}$. For $x\le M$ the ordinary check of [Five](Five.md)
gives arrival at 1 within 222 odd inputs. Hence $q'=q<A$ for large
$A_0$, and $m'=m$, $\beta=s$. Each such path belongs to a fixed
finite set. In the first two rows it suffices to test $x\le(t+1)^2$:
for larger $x$, $s>x/(t+1)>1$ and (3) is impossible using
$3^{h(x)}\le 2x+1$. In the $k$ rows it suffices to test
$x\le8(t+1)+5$. Above this cutoff $s>1$ and (4) is impossible by
$|gx+c_a|\le G(x+5)$, $U=t+5$ and $x^2/(x+5)\ge x-5$.
All these exact-valuation arguments apply simultaneously on the finite
set by the stabilization of $P$ and $R_*$ used in Section 2.
The finite test follows each start up to its cutoff to 1, checking
all markers after a positive number of odd inputs. Every candidate
passes the finite comparison rule.

## 5. Spacing in odd departures

It remains to bound the cost of $x>M$ in (5). For a fixed positive
trajectory from $x$, consider all its marker visits before the first
visit to $[1,M]$. Their odd counts are separated by at least $D$.
Indeed for two visits $d>0$ odd inputs and $l$ shortcuts apart, the
ratio of their values is

$$
       3^d 2^{-l}\prod_{\text{odd departures }y}(1+1/(3y)).
$$

The product lies between 1 and $(1+1/(3M))^d$. After division by the
power of two from their two marker intervals, the ratio must be between
$t/(t+1)$ and $(t+1)/t$. For $1\le d<D$, put $b=\lfloor\log_2 3^d\rfloor$.
The checker verifies the strict inequalities

$$
    t3^d>(t+1)2^b,\qquad
    (t+1)3^d(3M+1)^d<t2^{b+1}(3M)^d.
$$

These exclude every possible integral power of two. After the first
visit to $[1,M]$ at most 223 odd counts can yield a marker, by the
same finite computation and $t>2$. Thus for **any** fixed integer
$j\ge0$ and $x$, the fraction of $A$ in our precision interval for
which a marker occurs with $q'=A-j$ is at most

$$
                         1/D+224/A_0.                        \tag{6}
$$

This deterministic spacing estimate is where the averaging over $A$
enters. There is no resampling along a trajectory.

## 6. Summing the large substituted starts

### Before the precision boundary

For $q<A$ put $j=A-q\ge1$. Here $m=x+2^{E+J}3^j u$ and
$s>x/(t+1)>1$. In the first two rows the rank test (3) requires
$3^j\mid2x+1$, since otherwise $3^{h(m)}\le2x+1$ is too small.
It costs at most $(t+1)^2 3^j/(4x^2)$ besides rounding, by the
single congruence for $u$ from (3). As in (10) of [Five](Five.md),
$\sum_{x>M}x^{-2}\sum_{j:\ 3^j\mid2x+1,\ j\ge1}3^j<27/M$.

For the last three rows (4) requires $3^j\mid gx+c_a$ by the same
size cutoff argument as in Section 4. Its main cost is at most

$$
               8(t+1)\frac{3^j}{G^2 x^2}.
$$

Here the reciprocal modulus estimate uses
$64(t+1)^2/(9U)<8(t+1)$. The sum of the last fraction over
$x>M$, all indices and all $j\ge1$ with $3^j\mid gx+c_a$ is below
$100/M$, by the progression estimate in Section 4 of
[TwentySeven](TwentySeven.md), before the prefactor in its (12).
In both cases apply (6) to each fixed $(x,j)$, using uniqueness of
(5). The average cost is at most

$$
               (1/D+224/A_0)\cdot800(t+1)/M,                \tag{7}
$$

since $t\le40$ in the first two rows.

### At and beyond the boundary

For $q\ge A$ we have $q'=A$, and $x$ is odd since the last inverse
was odd. In (5), $m'=x+2^{E+J}u$. For a remaining inverse word of
length $l$ and odd count $d$, $T^l(m)=m'$ and $s=\beta2^l3^{-d}$.
The affine identity forces one class of $u$ modulo $3^d$, and requiring
$3^i\mid2m+1$ fixes the class modulo $3^{d+i}$. Thus (3) gives the
following **single** main bound for each word:

$$
                \min\{3^{-d},\ r^2 3^d/(\beta^2 4^l)\}.
$$

When $s<r$ the first term suffices and is smaller. Otherwise the
second test in (3) gives even a factor $1/4$ on the second term.

Put $L_0=r(t+1)$ and $\xi=x/L_0>1$. Summing over all words with fixed
$d$ as in Section 5 of [Five](Five.md) gives both bounds

$$
 \tfrac43\xi^{-2},\qquad 1.7\xi^{-4/3}\rho^d,
          \qquad \rho=3^{1/3}/(4^{2/3}-1)<0.95.
$$

The second bound uses exponents $1/3,2/3$ on the two terms of the
minimum. Use the first estimate for $d<\lceil14\log\xi\rceil$ and
the second thereafter. With natural logs and
$0.95^{14\log\xi}\le\xi^{-0.7}$ this gives at most
$(36+19\log\xi)\xi^{-2}$ per $x$. The bound decreases for $\xi>1$.
Use (6) with $j=0$ and compare the sum over odd $x>M$ with half the
integral from $M-1$ to infinity. The average cost is at most

$$
    (1/D+224/A_0)\cdot\frac{L_0^2}{2(M-1)}
           \left(55+19\log\frac{M-1}{L_0}\right).            \tag{8}
$$

## 7. Replay and scope

Run `python -B check_five.py` and `python -B check_gap.py`. The
first supplies the small-orbit input. The second verifies all finite
profiles, the exact spacings, and the displayed upper bounds on
(7) plus (8) without the $o(1)$ terms. For the last step it uses
$\log((M-1)/L_0)\le b\log 2<0.7b$ with $b$ the least nonnegative
integer satisfying $2^b L_0\ge M-1$.

| Center | Signed tests | Positive tests | $b$ | Main cost below |
|---:|---:|---:|---:|---:|
| 13 | 7 | 209 | 19 | 0.0011 |
| 40 | 15 | 1107 | 18 | 0.0015 |
| 22 | 10 | 51 | 18 | 0.0016 |
| 238 | 36 | 68 | 15 | 0.0213 |
| 2182 | 172 | 88 | 12 | 0.0911 |

All costs are below $1/10$. Adding the uniform errors proves the
theorem. The gap obstructs bounded overhead for the stated weights.
It neither rules out unbounded successful rank selection nor implies
nonconvergence of any ordinary orbit.
