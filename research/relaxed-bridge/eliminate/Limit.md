# An exact ternary law for one-edit meetings

**Explore · PROPOSED.** The limiting law uses [Kraft](Kraft.md)
and [AllClocks](AllClocks.md). The numerical bounds use the exact
integer [checker](check_density.py). No analytic mixing or ordinary
convergence hypothesis enters.

Choose $n$ uniformly from $[X,2X)$ with $2^B\mid n+1$. Let $P(X,B)$
be the probability that, through the first $B$ halvings, **no**
endpoint obtained with zero or one violation has a smaller ordinary
predecessor. The ordinary comparison clock is unlimited. For
$1\le B\le(\log_2 X)/100$ we obtain

$$
        P(X,B)=p_B+o(1)
$$

uniformly in $B$. The numbers $p_B$ decrease weakly to a computable
limit satisfying

$$
   \boxed{\qquad 0.5005 < p_\infty < 0.52. \qquad}
$$

Thus for any such $B\to\infty$, strictly more than half the starts
in this progression require **two** violations to reach an ordinary
orbit of a smaller start during this horizon. Two always suffice from
date 55 onwards by [Two](Two.md). This is a statement about bounded
forward access to a smaller orbit. It says nothing about the
probability that a positive integer ever reaches 1.

## 1. The signed data

Set $N=n+1$. It is enough to use endpoints at date $B$. A meeting
at an earlier date continues to that date by following ordinary
steps on both arms. Choose the unedited path or a single edit
at $1\le t\le B$ and use $a,c$ as in [Kraft §1](Kraft.md).
The endpoint is $3^a N/2^B-c$. Write
$S(2v)=v$ and $S(2v+1)=3v+1$ for the map on magnitudes of
negative iterates.

Let $\mathcal A_B$ contain $(E,M)$ for $E\ge0$ and odd positive
$M$ such that for some choice above,

$$
         S^{B+E}(M)=c
    \quad\text{with exactly }a\text{ odd departures}.
$$

Then $M\le2^E$ by Kraft. Every such pair realizes an **ordinary**
path of $B+E$ shortcuts from $z=2^E N-M$ to the chosen endpoint.
Indeed $z$ and $-M$ agree modulo $2^{B+E}$. Conversely peeling
the last $a$ odd inputs from an ordinary competitor, stopping on
the odd predecessor, gives exactly such a $z$.

Continuing both paths one step shows
$\mathcal A_B\subseteq\mathcal A_{B+1}$. Their union $\mathcal A$
has the following description.

* If $M$ reaches 1 under $S$, retain just $E$ equal to the number
  of even departures to the first hit. Waiting at 1 adds only odd
  departures.
* If $M$ reaches 7 after $l$ steps with $q$ odd departures,
  put $e(M)=3q-2l$. Retain all $E$ with $e(M)+2E\ge7$.
  The edit date is $t=e(M)+2E-6$.
* Other $M$ do not occur.

Necessity follows from the cycle calculation in Kraft. For sufficiency
in the second case, note that
$t+E-l=3(q+E-l-2)$. For sufficiently large $B$, the position
$B+E$ on the orbit of $M$ has the same cycle phase as $B-t$ on
the orbit of 7. The odd counts differ by
$q+2(t+E-l)/3=t+2$ as required. This also proves that the
description is exact even when $t+E<l$.

## 2. A union of residue classes

Use the probability law on ternary integers that assigns mass
$3^{-d}$ to each class modulo $3^d$. For any set $\mathcal D$
of signed data, form the following union $\mathcal U(\mathcal D)$
of such classes in the variable $N$.

Start at $j=E,C=M,d=0$ for a datum $(E,M)\in\mathcal D$.
For any positive integer gap $h$, replace

$$
       (j,C,d)\longmapsto(j+h,\ 2^h C+3^d,\ d+1).
$$

Include the class $2^j N\equiv C\pmod{3^d}$ whenever $2^j<3^d$.
The update is precisely the inverse block $u\mapsto(2^h u-1)/3$
applied to $(2^j N-C)/3^d$. Final integrality forces all earlier
divisions to be integral, since a reduced denominator divisible
by three cannot disappear. Every legal inverse starting at a
positive integer remains positive. We claim that

$$
       p_B=1-\Pr(\mathcal U(\mathcal A_B)),\qquad
       p_\infty=1-\Pr(\mathcal U(\mathcal A)).
$$

For the comparison with physical integers, put
$L=\lfloor0.6\log_2 X\rfloor$ and truncate the union at $d\le L$.
A class in the truncated union gives a smaller competitor, because
$2^j/3^d\le1-3^{-L}$ and $N3^{-L}>1$. Conversely outside the
$o(1)$ exceptional fraction of [AllClocks](AllClocks.md), it
suffices to consider ordinary comparison clocks below $L$.
Stop the reverse path at the first crossing below $n$ as in
[Kraft §2](Kraft.md). Its extra $d$ odd steps satisfy
$1\le d\le L$ and

$$
          2^j/3^d\le(1-1/(2X))^{-L}=1+O(L/X).
$$

Since $3^L=O(X^{0.96})$ the right side is less than $1+3^{-L}$
for large $X$. Equality $2^j=3^d$ is impossible. Thus the
truncated union captures all remaining meetings.

There are $O((57/20)^d)$ candidate classes at depth $d$, uniformly
over the signed data taken together, by [Kraft §3](Kraft.md).
One may discard every class contained in another, leaving disjoint
classes. The sampling error in the progression is therefore
$O((57/20)^L 2^B/X)=o(1)$. The ternary probability of the omitted
tail is $O((19/20)^L)$ by summing the same count times $3^{-d}$.
This proves the first formula with uniform error. Monotonicity and
continuity of probability on increasing unions give the second.

## 3. Effectivity without a negative Collatz assumption

For a fixed depth $d$ the strict inequality requires
$E<(\log_2 3-1)d$. There are at most $2^{E-1}$ odd $M$ for $E\ge1$,
and one at $E=0$. An effective depth tail bound follows by taking
$s=3/8$ in the word count. The prefactor
$\sum s^E$ over the data is at most
$1+\sum_{E\ge1}2^{E-1}s^E=5/2$.
Hence the probability omitted beyond depth $D$ is at most
$50(19/20)^{D+1}$.

Even the infinite-horizon membership tests at fixed $E,M$ are finite.
Before the first visit to 1, every odd step increases the magnitude
by at least a factor $4/3$. A permissible first visit with $q$ odd
steps must satisfy $(4/3)^qM\le2^E$.

For a first visit to 7 use $W$ from [Sharpness](Sharpness.md).
Each factor $4W(Sv)/(8^{v\bmod2}W(v))$ along the path is at least
one. Except for a possible last odd departure at 5, each odd step
has $v\ge9$ and gives a factor at least $169/162$ by direct
substitution. Thus if $q\ge1$,

$$
     (169/162)^{q-1}
      \le 50\cdot 2^{-e(M)}/W(M)
      \le 50\cdot 2^{2E-7}/W(M).
$$

The length satisfies $2l\le3q+2E-7$. These estimates bound the
search for either kind of signed datum. They do not assume every
signed path reaches a known cycle.

## 4. Exact bounds at twelve trits

Run `python -B check_density.py` here. The program enumerates
all 189 signed pairs with $E<11$ by testing odd $M\le1024$.
Each reaches 1 or 7 or repeats before 200 steps. It marks the
union of all strict crossings by depth $D=12$, obtaining
$255611$ of $531441$ residue classes. To enumerate these crossings
it prunes a branch only if even appending gaps of one until depth
$D$ could not give a crossing. This is valid because each such
gap strictly decreases $2^j/3^d$.

For clarity, here is the entire infinite-tail bound implemented in
the checker. For a node $(j,C,d)$ in the inverse tree set
$w=3^d/4^j$. The child at gap $h$ receives $3\cdot4^{-h}w$.
The sum of child weights equals $w$. At a strict crossing
$3^{-d}<w$, so the probability of all first-crossing descendants
of any node is at most its weight.

1. Pairs with $E\ge11$ together cost at most
   $\sum_{E\ge11}2^{E-1}4^{-E}=2^{-11}$.
2. For each retained pair, stop without charge if the node's
   residue class is already entirely marked. Otherwise at depth 12
   charge its full weight. Before that depth traverse only children
   with new $j\le H=23$. The skipped children at that node together
   cost exactly $3^d/4^H$ in weight, by a geometric series.

The second charge totals $1261346064510/4^{23}$. Consequently

$$
  1-\frac{255611}{531441}-\frac{1261346064510}{4^{23}}-2^{-11}
       \ \le\ p_\infty\ \le\ 1-\frac{255611}{531441}.
$$

The displayed interval lies strictly inside $(0.5005,0.52)$.
These bounds use no independence between different residue tests.
