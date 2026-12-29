# A uniform obstruction to descriptions by repeated words

**Explore · PROPOSED, source-qualified.** This uses the interval
argument in [Scales](Scales.md) and the fixed point identity from
[Patterns](../eliminate/Patterns.md). The repeated words may be
different at every scale and need not belong to a fixed dictionary.
We allow all four relaxed slots here. All starts and all words at
a given scale share the same exceptional set of scales.

Fix $0<\rho<\log2$. There are constants $c,C>0$ depending only
on $\rho$ with this property. For each integer $k\ge1$, at most
$e^{Ck}$ dyadic lengths $B$ admit the following data simultaneously.

1. An integer $z$ between 1 and $e^{\rho B}$.
2. A legal word of $B$ slots $U^jD$, $0\le j\le3$, from $z$,
   with **no two equal states at slot boundaries**, including
   the initial and final states.
3. A partition of that word into $r\le k$ powers
   $w_1^{a_1}\cdots w_r^{a_r}$ with nonempty bases and positive
   integer exponents, satisfying
   $$
                    \sum_i |w_i|\le c B/k .                     \tag{1}
   $$

A free segment is allowed by taking exponent one. We charge
nothing for encoding the exponents. For the ordinary shortcut
this gives a test on the parity string itself. Loops have to be
excluded, as the trajectory from 1 demonstrates.

## 1. Two details of the scale lemma

We use §1 of Scales also for **arbitrary positive integer**
lengths $b$. The conclusion then counts occupied dyadic bands
$[2^j,2^{j+1})$. Indeed the same proof with $Q=\exp(Kb)$
places these $b$ either in the initial bounded range or in
intervals of ratio at most $\delta^{-1}\log(6n)$, each meeting
$O(1+\log n)$ bands. The bound is still exponential in the
number of terms. For a vector of just its positive integer
coordinate the divisibility and size conditions are incompatible.

A second version allows a nonzero rational $h_0$ in place
of the integer $z$, of log height $H_0$ included in the same
total height budget. Here log height of a rational is the log
of the larger absolute numerator or denominator in lowest terms.
The first row of the exponent array can be kept unchanged since
$\log p-\eta>0$. The estimates on all local maxima include the
additional $H_0$. In dimension one divisibility alone would require
$H_0\ge b\log p$. Neither version assumes the sum positive,
only that no nonempty subsum is zero.

## 2. Choosing where to cut

Let $0=t_0<t_1<\cdots<t_r=B$ be the piece boundaries and put
$l_i=|w_i|$, $l_0=0$. Choose $0<\epsilon<1/4$ so
$\rho/(1-2\epsilon)<\log2$, and choose
$0<\eta<\log2-\rho/(1-2\epsilon)$. Let $A$ be a sufficiently
large fixed constant and $c\le\epsilon/(2A)$. Charge at $t_{i-1}$
the amount
$$
         P_i=Ak(l_i+l_{i-1})+\epsilon B/k\qquad (1\le i\le r).
$$
By (1) these charges total at most $2\epsilon B$. Maximize
$t_j-\sum_{i\le j}P_i$ over the boundaries and put $t=t_j$.
Comparison with $B$ and every earlier boundary gives
$$
 t\ge(1-2\epsilon)B,\qquad
 t-t_{i-1}\ge\sum_{h=i}^j P_h\quad(1\le i\le j).               \tag{2}
$$
In particular $j>0$. The point of charging both adjacent bases
is that at a boundary we may have to retain only one of their
two contributions.

## 3. A sum that survives cancellation

Let $z_s$ be the state after $s$ slots, $a(s)$ the cumulative
number of multiplications and $\alpha_s=2^s/3^{a(s)}$.
A base of length $l$ with $u$ multiplications acts by
$(3^u x+D)/2^l$ with $0\le D\le 27^l$. For instance each
single digit $h$ gives numerator $3^h x+(3^h-1)/2$ and the
maximal numerator at $x=0$ occurs for all threes, giving
$13(27^l-2^l)/25$. Thus $\xi=D/(3^u-2^l)$ has odd denominator
and log height at most $l\log 27$ when nonzero. The affine map
multiplies $x+\xi$ by $3^u/2^l$. Denote the shifts by $\xi_i$.

For the prefix through $t$ this yields
$$
   z+\sum_{i=1}^j \xi_i \alpha_{t_{i-1}}
       -\sum_{i=1}^{j-1}\xi_i\alpha_{t_i}
                       =\alpha_t(z_t+\xi_j).                   \tag{3}
$$
The right side has 2-valuation at least $t$. It is nonzero,
since otherwise the last power would begin and end at its
fixed point. Delete zero terms and then any nonempty vanishing
subsum on the left until none remains. The surviving vector
is nonempty and its sum is unchanged.

If $z$ remains, use §1 with $b=t$, $p=2,q=3$ and the coordinates
in date order after $z$. We have $z\le e^{(\log2-\eta)t}$.
If $z$ disappeared, take the earliest surviving date $s=t_{i-1}$
and divide all terms by $\alpha_s$. Use the rational version
with $b=t-s$ and the first coefficient at $s$ as $h_0$.
The sum then has 2-valuation at least $b$. All date and
multiplication exponents are now nonnegative, nondecreasing
and at most $3b$. In either case (2) gives
$$
        \epsilon B/k\le b\le B,\qquad
        \sum H_i\le b\log(27)/(Ak).
$$
Indeed every retained coefficient at a date involves one of
the adjacent bases charged there. This includes both signs if
both terms survive. At most $2k+1$ coordinates remain, so
$A\ge 300\log(27)/\eta$ suffices for the height budget.
The possible $b$ occupy at most $\exp(O_\rho(k))$ dyadic
bands. Each such band gives at most $O_\rho(1+\log k)$
possible dyadic $B$. This proves the assertion.

## 4. Consequence for a single orbit

Put $R=2+n/(1+\log x)$ and let $R$ be large. In an ordinary
trajectory from $x$ with no repetitions through $n$, take
the $J\asymp\log R$ intervals $[B,2B)$ of Scales §3, and
$k=\lfloor c'\log J\rfloor$ with $c'>0$ sufficiently small.
All but at most $\sqrt J$ intervals have the following property:
every description by at most $k$ powers costs at least $c B/k$
in total base length.

In particular any partition of the whole word into powers of
bases of length at most $R^{1/3}$ needs
$\gg\log R\log\log R$ pieces. Indeed at least a fixed fraction
of the good intervals have $B\ge R^{1/2}$. Within any of these
a partition into $k$ such pieces would cost at most
$kR^{1/3}<c B/k$. Cutting the whole partition at the dyadic
boundaries adds $O(J)$ pieces, since each cut of a power can
leave full copies plus at most two partial copies, each of
length at most its original base. Summing proves the bound.
This applies in particular on every hypothetical escaping
ordinary trajectory. It does not imply that such trajectories
are impossible.
