# Fixed ternary depth two already forces unbounded forward clocks

**Explore · PROPOSED, with a bounded computation.** This addresses the
ordinary merging obligation in [the research map](../../open-obligations/README.md#complete-merging).
Use $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. As in
[Rank](Rank.md), write

$$
 Z(x)=2x+1,\qquad h(x)=v_3(Z(x)),\qquad P(x)=Z(x)^2/3^{h(x)}.
$$

A reduction means $T^b(n)=T^L(m)$, $m>0$, $P(m)<P(n)$. There are
no edits. The two clocks are independent and may be zero. Unlike
[Rank](Rank.md), this result keeps $h(n)=2$ throughout. The small
orbit calculation is reproduced by `python -B check_five.py`.

## 1. Statement and consequence

Take $X\to\infty$, positive integers $k,C,A$ with

$$
        3k\le C,\qquad A\ge240,\qquad 2^C3^A\le X^{0.005}.
$$

Sample uniformly from a single progression

$$
  X\le n<2X,\qquad n\equiv r\pmod {2^C},\qquad
  r\equiv -5\pmod {2^{3k}},\qquad n\equiv4\pmod {3^A}.      \tag{1}
$$

All members have $h(n)=2$. Their initial word is $k$ copies of `110`.

**Theorem.** A relative fraction at least $319/320-o(1)$ have no
reduction at any forward date $b\le3k$, **even allowing every finite
comparison clock** $L$. The error is uniform in the displayed range.

**Corollary.** There is no finite forward-clock bound depending only on
$h(n)$ for lower-$P$ mergers. This already fails on a family where a
successful finite ordinary reduction is guaranteed, and both odd and
even runs have length at most two through that reduction.

Indeed choose $A=240$, $k\to\infty$, $j=\lceil k/8\rceil$,
$C=3(k+j)$, and prescribe the word `(110)` repeated $k$ times then
`(100)` repeated $j$ times. The parity bijection supplies one such
$r$ modulo $2^C$. Since the two words send $x$ respectively to
$(9/8)(x+5)-5$ and $(3x+1)/8$, all members satisfy

$$
  m=T^C(n)\le (3/8)^j (9/8)^k(n+5)+1/5.
$$

Here $3\cdot9^8<8^9$, so $P(m)/P(n)\le9(Z(m)/Z(n))^2=o(1)$.
This gives a reduction at date $C$ with clock $L=0$. Thus for at least
the stated fraction, the **least** forward clock belongs to $(3k,C]$.
One may take $k=\lfloor(\log_2 X)/1000\rfloor$ for large $X$.
Then the least forward clock is of order $\log n$ at fixed depth two.
This sharpens a clock obstruction in
[CLOCK_DEFECT](../../astra-critical-mass/CLOCK_DEFECT.md), where the
ternary depth can itself grow and both clocks are charged.

## 2. Long histories and a necessary rank inequality

It suffices to study the single endpoint

$$
               Y=T^{3k}(n)=(9/8)^k(n+5)-5.                   \tag{2}
$$

An earlier merger continues to this endpoint by following both arms
ordinarily. The initial word is forced by the cycle $-5,-7,-10,-5$
and the dyadic condition in (1). Its formula gives (2) directly.

Let $T_*=\lfloor 0.6\log_2 X\rfloor$, $R=\lfloor X^{0.98}\rfloor$
and $V=100X^{1.006}$. The sample has size
$N=X/(2^C3^A)+O(1)\gg X^{0.995}$. Only $o(N)$ members have any
reduction at (2) with $L\ge T_*$. To see this, use the short-fall
estimate of [AllClocks](AllClocks.md). At most $O(X^{0.989})$ starts
up to $V$ avoid $[1,R]$ through $T_*$. For $m>V$ with $P(m)<P(n)$,
write $Z(m)=3^i u$ to get

$$
                 u<2X3^{-i/2},\qquad 3^{i/2}>V/X.
$$

Summing over $i$ gives $O(X^2/V)=O(X^{0.994})$ possible such donors.
Take them, the short-fall exceptions and all starts up to $R$ as seeds.
Every eligible endpoint at clock $L\ge T_*$ lies in their forward
union. Follow each seed until just before its next positive-time low
visit, possibly forever. Each finite segment contributes at most $T_*$
positions above $R$ within $T_*$ steps of the next low visit, and an
infinite segment contributes none. All remaining points above $R$ and
up to $V$ belong to the short-fall exceptions. This counts at most
$O(T_* X^{0.994})=o(N)$ distinct points in the union up to $V$, even
allowing cycles. Now $Y\le V$ and is injective in $n$.

For $L<T_*$ let $p$ count the odd inputs on the comparison arm and set

$$
             q=p-2k,\qquad \alpha=2^{L-3k}3^{-q}.
$$

The affine constant of a length-$L$ shortcut word is between zero and
$(3/2)^L\le X^{0.36}$ by direct iteration. Thus (2) implies
$m\ge (1-o(1))\alpha n$ uniformly. Since $P(n)=Z(n)^2/9$, every
reduction must satisfy, for large $X$,

$$
                       3^{h(m)}>8\alpha^2.                   \tag{3}
$$

## 3. Backwards from the negative cycle

Read the comparison path backwards also from $-5$ for as many as $2k$
odd inverses. The initial difference is divisible by $3^{2k}$ and an
odd inverse consumes at most one factor, so the signed path stays
integral. On positive magnitudes use

$$
             S(x)=\begin{cases}x/2&x\text{ even},\\
                          (3x-1)/2&x\text{ odd}.\end{cases}
$$

If $S^t(Q)=5$ with $p'$ odd departures, put $w=2t-3p'$. Then

$$
                   5\le Q\le5\cdot 2^{w/2},\qquad w\ge0.    \tag{4}
$$

The values below 5 never reach 5. Stop at the first hit of 5, since
the cycle `110` contributes zero to $w$. Before this hit every value
$x$ is at least 6. An odd step has $3x-1\ge\sqrt8\,x$, and applying
that inequality and the exact even step proves (4).

### No more than $2k$ donor odds

If $q\le0$, set $d=-q$ and undo the whole path in this way. Then

$$
 E=L-3k,\qquad w=2E+3d,\qquad
 \alpha=2^E3^d=2^{w/2}(3/\sqrt8)^d,\qquad
 m=\alpha(n+5)-Q.                                          \tag{5}
$$

Since $v_3(n+5)=2$, if $v_3(2Q-1)\ne d+2$, then
$3^{h(m)}\le 2Q-1$. For $w\ge1$, this is less than $8\alpha^2$
by (4). For $w=0$ one has $Q=5$ and $d$ even. Here $d=0$ gives
$m=n$, and $d\ge2$ gives $3^{h(m)}=9<8\alpha^2$. This excludes
all those cases.

In the remaining case $3^{d+2}\le 2Q-1<10\cdot 2^E(\sqrt8)^d$
forces $E\ge0$. Substituting 4 for $n$ in (5) gives the integer
$x=9\alpha-Q$, with

$$
       4\alpha\le x<9\alpha,\qquad m=x+\alpha(n-4).         \tag{6}
$$

### More than $2k$ donor odds

For $q>0$ first undo exactly $2k$ odds from $Y$, stopping on the last
odd inverse. With $t$ the peeled length, (4) gives
$E=t-3k\ge0$, $w=2E$, and the resulting physical and substituted
values are

$$
       z=2^E(n+5)-Q,\qquad z_*=9\cdot2^E-Q,\qquad
                       4\cdot2^E\le z_*<9\cdot2^E.          \tag{7}
$$

Here $Q$ is odd. Thus for $E>0$ the value $z_*$ is odd, and for
$E=0$ it is 4.

Continue backwards also from the **positive** integer $z_*$ through
$s=\min(q,A)$ further odd inverses. If $q<A$, take the whole
remaining path. Otherwise stop on that last odd inverse. Every step
on the substituted path is integral since $3^A\mid z-z_*$, and
positivity is preserved. Let $J$ be the length of this part and $x$
its substituted starting value in the forward direction. With $m'$
the physical one,

$$
 T^J(x)=z_*,\quad \beta=2^{E+J}/3^s,\quad
 m'=x+\beta(n-4),\qquad 1\le x\le 2^J3^{-s}z_*<9\beta.     \tag{8}
$$

For $q<A$ we have $m'=m$ and $\beta=\alpha$.

## 4. Counting substituted values

For any fixed $q<A$ and $x$ there are at most three different
formulas for $m=x+\alpha(n-4)$ in (6) and (8) together. In (6),
$4\alpha\le x<9\alpha$ gives at most two exponents $E$ for fixed
$d$. In (8), along the positive trajectory from $x$, with a
specified number $s$ of odd departures already taken, there is at
most one odd endpoint. Indeed even departures continue only until
that endpoint, whose departure increases the odd count. Its value
fixes $J$ and permits at most two $E$ by (7). The even endpoint 4
can occur at most once with that odd count and requires $E=0$.
The same argument gives at most three formulas (8) per $x$ at the
boundary $s=A$, regardless of how many additional odds are undone.
This bounded multiplicity is important when the clock is growing.

For $q<A$ a necessary condition for reduction is

$$
                  3^{A-q}\mid 2x+1.                         \tag{9}
$$

Indeed otherwise $h(m)=h(x)$ by (6) or (8). Since $x<9\alpha$,
(3) would imply $3^{h(x)}>8x^2/81$. This forces
$x\in\{1,2,3,4,13\}$, by $3^{h(x)}\le 2x+1$ for $x\ge23$ and a
direct check below 23. In (6), $\alpha$ is an integer at least one,
so the only possibilities are $x=4$ with $\alpha=1$ giving $m=n$,
or $x=13$ with $\alpha\ge2$ contradicting (3). In (8), $s=q>0$.
The starts 1, 2 and 4 cannot reach a value at least 4 after an odd
departure. From 3 and 13 the paths to 1 are respectively

$$
 3,5,8,4,2,1\qquad\text{and}\qquad13,20,10,5,8,4,2,1.
$$

Among these paths (7) allows only the endpoint 4 after a positive
number of odds, because $E>0$ requires an odd value at least 8.
This gives $\alpha=8/9$ or $32/9$ respectively, both contradicting
(3) with $h(m)=h(x)$. This proves (9).

Put $M=2^{22}$. **Every remaining substituted start has $x>M$.**
For $1\le x\le M$, the [finite check](check_five.py) verifies that
$T$ visits 1 using at most 222 odd departures. It counts odd inputs
up to the first smaller value, then uses the previously checked
count at that value. The maximum first occurs at 3732423.
A path to $z_*\ge4$ must therefore have $s\le222$. This is
impossible at $s=A$, while for $q<A$ we would have $q\le222$ in
both cases and (9) would imply $2x+1\ge3^{18}>2M+1$.

## 5. Summing the remaining ternary conditions

Let $u=(n-4)/3^A$. In (1) this ranges over $N$ consecutive terms of
an arithmetic progression with step $2^C$, so a single class modulo
$3^i$ costs at most $3^{-i}+1/N$ of the sample. Every congruence
below comes from a fixed comparison word. Even counting duplicates
across words, the rounding terms cost at most $2^{T_*}/N=o(1)$
in total. We can therefore group identical formulas when summing
the main terms.

**Before the boundary, $q<A$.** The coefficient of $u$ in
$m=x+\alpha(n-4)$ is $2^{L-3k}3^{A-q}$ with $L-3k\ge0$ in every
remaining case. Condition (3) costs at most $3^{A-q}/(8\alpha^2)$
besides rounding. To see this, take the least nonnegative integer $i$
with $3^i>8\alpha^2$. If $i>A-q$, the required congruence on $Z(m)$
fixes one class modulo $3^{i-(A-q)}$. Otherwise the bound is trivial.
By (9), the multiplicity bound and $\alpha>x/9$, the total main
cost here is at most

$$
       \frac{3\cdot81}{8}\sum_{x>M}x^{-2}
                 \sum_{j\ge1:\ 3^j\mid2x+1}3^j.             \tag{10}
$$

For $j\le14=\lfloor\log_3(2M+1)\rfloor$, summing $x^{-2}$ over
that progression costs at most $M^{-2}+1/(3^jM)$ by the integral
test. For $j>14$ its first term is at least $3^j/3$, so the same
estimate gives $12\cdot3^{-2j}$. Weighting by $3^j$ and summing gives
less than $27/M$ before the prefactor in (10). In detail the three
parts are bounded by $3(2M+1)/(2M^2)$, $14/M$ and $6/3^{14}$,
respectively.

**At and beyond the boundary, $q\ge A$.** Now $m'=x+2^{E+J}u$ in
(8). Let $l$ be the length and $d$ the odd count of any remaining
inverse word, so $T^l(m)=m'$, $\alpha=\beta 2^l/3^d$. The shifted
identity $2^l Z(m')=3^d Z(m)+B$ for a fixed integer $B$ and (3) fix
one class of $u$ modulo $3^{d+i}$, with $i$ as above. Thus the main
cost per word is at most

$$
                   \min\{3^d/(8\beta^2 4^l),\ 3^{-d}\}.    \tag{11}
$$

For fixed $d$ sum over all words, even ignoring legality. Read each
word backwards in $d$ blocks of $h-1$ even inverses followed by one
odd inverse ($h\ge1$), then any number of even inverses. The first
bound in (11) sums to $1/(6\beta^2)$, since
$\sum_{h\ge1}3\cdot4^{-h}=1$ and the trailing weights sum to $4/3$.
Alternatively multiply the first bound to power $2/3$ by the second
to power $1/3$. Summing the resulting geometric series gives at most

$$
 \frac{(8\beta^2)^{-2/3}}{1-4^{-2/3}}\rho^d
       <\tfrac12\beta^{-4/3}\rho^d,\qquad
 \rho=3^{1/3}/(4^{2/3}-1)<0.95.
$$

Use the first estimate for $d<\lceil16\log x\rceil$ and the second
thereafter, with natural logarithms. Since $\beta>x/9$ and
$0.95^{16\log x}\le x^{-0.8}$, the cost for each formula (8) is at
most

$$
  \frac{81(16\log x+1)}{6x^2}+10(9/x)^{4/3}x^{-0.8}
          \le 220(1+\log x)/x^2.
$$

Summing over $x>M$ and at most three formulas per $x$ gives
$660(2+\log M)/M$ by the integral test. Together with (10), this is
less than

$$
          (31\cdot27+660\cdot18)/2^{22}<1/320.
$$

Restoring the rounding and long-history errors proves the theorem.

The result prevents bounded forward-clock coverage at fixed depth,
even with a donor search of unbounded duration and controlled parity
runs. It leaves open a terminating adaptive selector. These are
changing finite witnesses, with an explicit later reduction in the
corollary. No infinite positive realization of the signed cycle and no
ordinary nonconvergence are inferred.
