# Three edits at odd runs of length at least two

**Explore · PROPOSED.** The upper bounds are finite computer-assisted
proofs. The lower bounds use signed elementary arithmetic. The
ordinary Collatz conjecture remains unresolved.

Use the ordinary shortcut $T$ and odd edit of [Two](Two.md). The edit
at $x$ replaces $(3x+1)/2$ by $(27x+13)/2$ using one extra
multiplication at the even site $3x+1$. Restrict edits to
$x\equiv3\pmod4$. This says that both the current departure and its
ordinary successor would be odd.

## Two uniform guarantees

For every $n>1$ a forward path $P$ with at most **three** such edits
has $P(n)=T^L(m)$ with $0<m\le49n/50$, $L\le36$, and at most twelve
odd departures on the ordinary arm. Both versions hold.

| Version | Forward halvings | Allowed edited departures $x$ |
|---|---:|---|
| Immediate | $\le59$ | $3\bmod4$ |
| Delayed | $\le82$ | $7,11\bmod12$, after an ordinary first shortcut |

In particular, at the least ordinary exception, if one exists,
following either meeting by the ordinary continuation from the
meeting gives a path to 1. In the delayed version the source itself
has a forward repair despite an ordinary first move. The edits occur
only at raw even sites $3x+1\equiv22,34\pmod{36}$.

As a consequence, with $G(x)$ meaning ordinary arrival at 1, ordinary
Collatz is equivalent to

$$
          G(9x+4)\implies G(x)
        \qquad (x>0,\ x\equiv 7,11\pmod{12}).
$$

Indeed after the extra multiplication the value is $9x+4$. Apply
the implication backwards from the last edit of a repair of a least
exception and erase all edits. The reverse implication from ordinary
Collatz is immediate. The restricted implication is still open.

The number three is sharp even for arbitrary finite mixed-modulus
tables with these restrictions and otherwise unbounded fixed clocks
per row. Also, **neither allowed residue modulo 12 can be dropped**
in the delayed version in that model, even if more edits are allowed.
These sharpness claims concern uniform meeting certificates. They do
not imply that deleting either class invalidates the logical
equivalence above.

## Replaying the finite proofs

With GCC or Clang supporting unsigned 128-bit integers, run

```sh
g++ -O3 -std=c++17 check_three.cpp -o /tmp/check_three
/tmp/check_three
```

The [checker](check_three.cpp) uses no external data. The counts below
are leaves of binary partitions of all **odd** starts, classified by
the number of edits in the certificate found. Even starts take one
ordinary halving. A count does not imply the certificate uses the
minimum possible number of edits.

| Version | 0 | 1 | 2 | 3 | Total |
|---|---:|---:|---:|---:|---:|
| Immediate | 10,051 | 24,982 | 28,084 | 14,439 | 77,556 |
| Delayed | 138,158 | 334,179 | 348,886 | 201,755 | 1,022,978 |

The verification consists of `cover` and `replay`. Each surviving
class is replaced by its two dyadic children. On each proposed leaf
$n=2^b k+r$, `replay` checks the actual affine operations on slope
and intercept, starting at $(2^b,r)$. Before an edit it requires a
slope divisible by four and an intercept equal to three modulo four.
The delayed version also checks the date, divisibility of the slope
by three and nondivisibility of the intercept by three. Raw
multiplications and exact halvings give the left endpoint.

From that endpoint `replay` undoes at most twelve ordinary odd inputs
using blocks $(2^h y-1)/3$ for $h\in\{1,2,3\}$ as in [Two](Two.md).
It checks every division, odd input, edit budget, positive output and
size bound at the slope and first permitted launch. For $r=1$ that
launch uses $k=1$. The replay checks for overflow before each
arithmetic update, and the width and launch comparisons fit since
$b\le82$. Success requires that no class remains open.

For search speed, candidate words are generated in blocks of eight,
using one further bit to test eligibility. For $d\le12$ the search
tabulates the minimum $2^L3^{d-p}$ obtainable by at most $d$ inverse
blocks, with $p$ blocks used and $L$ their total length. The table
depends only on $y\bmod3^d$. Neither search optimization is needed
for the validity of a successful replay.

## Why two restricted edits cannot suffice

Take any $B\ge1$, set $N=n+1$ and impose $2^{B+1}\mid N$. The extra
bit fixes eligibility modulo four through date $B$. As in
[Sharpness](Sharpness.md), the path shadows the signed path from
$-1$. After the first edit at slot $t$, the magnitudes run

$$
                   7\to10\to5\to7.
$$

The second edit is possible only at magnitude 5, at slot
$s=t+3+3j$ for $j\ge0$. It changes the signed value to $-61$.
The multiplication count up to and including this second edit is
$a_0=t+6+2j$. We now need the negative orbit with magnitudes

$$
  17\to25\to37\to55\to82\to41\to61\to91
       \to136\to68\to34\to17.
$$

Its period is eleven with seven odd departures. Put $\mu=2^{11/7}$.
For the magnitude map $S(x)=-T(-x)$, any path into this cycle from
$M$ to a cycle point $c$, with $p$ odd departures in $L$ steps, obeys

$$
                 c\ge \tfrac45 M\mu^p/2^L.                 \tag{1}
$$

Indeed the magnitudes are all at least 17, since the first sixteen
positive starts go to 1 or to the cycle containing 5 by direct
inspection. Each odd step at $x\ge37$ has $3-1/x\ge110/37>\mu$.
At the ten smaller possible odd departures the ratio
$(3-1/x)/\mu$ exceeds $50/51$. Remove whole circuits at equality.
In the remaining simple path each smaller departure occurs at most
once, and $(50/51)^{10}>4/5$.

Take the date $B$ endpoint after two edits, putting $l=B-s$,
$c=S^l(61)$, and letting $q$ count the odd inputs on that last
segment. Thus $a=a_0+q$ multiplications have occurred and

$$
                      Y=3^a N/2^B-c.
$$

Applying (1) to the complementary path on the cycle back to 61 gives
$c\le(5/4)61\mu^q/2^l$. Suppose $T^L(m)=Y$ uses $p=a-d$ odd inputs
with $d\ge0$. As in [Mixed](Mixed.md), undo this path also from
$-c$, which is integral thanks to the available factors of three.
With signed start $-M$ we have $m=2^{L-B}3^d N-M$. Therefore

$$
\begin{aligned}
  2^{L-B}3^d
  &\ge \frac{16M}{25\cdot61}\frac{\mu^{a_0}}{2^s}(3/\mu)^d,\\
  \frac{\mu^{a_0}}{2^s}
  &=2^{(4t+45+j)/7}\ge128.
\end{aligned}
$$

Consequently $2^{L-B}3^d\ge(2048/1525)M$ and $m>n$.
With zero or one edit the $p\le a$ obstruction was already proved
in [Sharpness](Sharpness.md).

More generally if $3^A\mid n$, **every** smaller meeting at this
date requires $p>a+A$. For two edits, peel the last $a$ odd steps
as in [Mixed](Mixed.md). The bound just proved with $d=0$ gives
$z=2^E N-M$, $2^E>M$, $E\ge0$, for the peeled start. If at most
$A$ odd steps remain to undo, undo them also from $2^E-M>0$.
The second start is a positive integer and the full inverse evaluated
at $-c$ is strictly less than $-1$. Hence the coefficient of $N$ in
$m$ exceeds two, just as in that note, a contradiction. The same
argument holds at every earlier date by replacing $B$ by that date.

Given any finite table, choose $B$ at least its largest forward clock
and $A$ at least its largest ordinary clock, and choose arbitrarily
large positive launches by the Chinese remainder theorem. No row can
work on such a launch. For the claim about removing a class modulo 12,
also take $A\ge1$. The initial launch is divisible by three. Until
the first edit every subsequent departure is $11\bmod12$, since
it shadows $-1$ modulo four and is $-1$ modulo three. After the first
edit the only possible second edit is at $7\bmod12$, since it shadows
$-5$ modulo four and three. Removing either class leaves at most one
edit possible through the horizon, proving the claim.

For the corresponding positive proportions with unrestricted ordinary
comparison clocks see [ThreeDensity](ThreeDensity.md).
