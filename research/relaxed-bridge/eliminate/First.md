# A bounded-run family forcing the very first edit

**Explore · PROPOSED, computer-assisted finite potential.** The
positive integers here shadow a *rational* negative orbit for a
prescribed finite horizon. The rational orbit is not an ordinary
Collatz counterexample.

Use $T$ and the single edit $T(9x+4)$ of [Six](Six.md), with no
restriction on the parity of $x$. A meeting by $B$ means an endpoint
through $B$ halvings of this forward path equals $T^L(m)$ for some
$0<m<n$. The ordinary clock $L$ is unrestricted. Put

$$
   M=195045,\qquad D=117733,\qquad
   Dn+M\equiv0\pmod{2^B},\qquad B\ge13.
$$

**Theorem.**

1. No ordinary run of odd departures has length greater than nine
   through $B$. On the entire progression a first-step edit suffices
   for a meeting by 13. Specifically $n=8192k+2559$ and the endpoint
   after that edit followed by twelve ordinary shortcuts is
   $6561k+2050<n$.
2. If also $3^A\mid n$, any meeting with no edit or one edit **after**
   the first shortcut requires more than $a+A$ ordinary odd inputs
   on the other arm, where $a$ counts all multiplications in the
   forward path.
3. For $13\le B\le(\log_2 X)/100$, sample uniformly in this
   progression with $X\le n<2X$, without the restriction $3^A\mid n$.
   At least a fraction $13/96-o(1)$ have **no meeting by $B$ unless
   the first shortcut is edited**, even with the ordinary comparison
   clock unrestricted.

This distinguishes the initial slot from all later slots on an
actual family without long initial or subsequent odd runs during
the horizon. It rules out uniformly delaying a single edit in a
finite table even on such starts. [Three](Three.md) shows that
delaying is possible with a larger edit budget. None of these facts
forces a change of eventual ordinary behavior.

## 1. A signed potential

On negative rational values $-x/D$ use the numerator map

$$
     S_D(x)=\begin{cases}x/2&x\text{ even},\\
                          (3x-D)/2&x\text{ odd}.\end{cases}
$$

An edit first replaces $x$ by $9x-4D$. The odd denominator lets
these parities shadow the positive trajectory for $B$ steps, since
the initial difference in numerators is a multiple of $2^B$.

Let $\mathcal C$ be the set of positive integers reaching one of
two anchors under $S_D$. Give the anchors the values

$$
      w(1188133)=26,\qquad w(652933)=19.
$$

Extend by $w(x)=7-11[x\text{ odd}]+w(S_D(x))$ on $\mathcal C$.
The two anchor cycles are disjoint and each complete circuit has
$7l-11p=0$ for length $l$ and odd count $p$. Hence the extension
is well defined. All $x\in\mathcal C$ exceed $D$, since values at
most $D$ cannot grow above $D$.

The [finite checker](check_first.py), run with
`python -B check_first.py`, proves the following two facts.

* On the path from $M$ with no edit or one delayed edit, the signed
  endpoint $c$ after $b$ shortcuts with $a$ multiplications belongs
  to $\mathcal C$ and satisfies $7b-11a=-w(c)$.
* For all $Q\in\mathcal C$,
  $$
          w(Q)\ge0,\qquad Q\le M\,2^{w(Q)/7}.                 \tag{1}
  $$

Here are the finite reductions. For the first fact, the ordinary
numerators from $M$ have a preperiod of 20 and repeat after the
next 22 slots, with unchanged value of $7b-11a$. The parity words
are `11111111101111111100` and `1011011011000011111101`.
This proves the assertion about odd runs, also across boundaries.
Check the unedited path and the edit at each date from 2 through 42.
Continue each to an anchor and check its grade $7b-11a$ there,
counting two extra multiplications for the edit. This gives the
stated formula at all endpoints by the recurrence. The first-step
success in part 1 is a separate affine calculation in the checker.

For (1), the [last-failure test](Potential.md) with $a=7,b=11$,
$W=M$, $U=4203037$ leaves only twelve candidate edges. All are
excluded by following their signed trajectories. The checker also
offers an independent exhaustive reduction via
`python -B check_first.py --exhaustive`.

In the exhaustive version test every $D<Q\le U=4203037$ in increasing order. Stop
at a smaller state, an anchor, or a repeat. Smaller states have
already been classified. A repeat without an anchor cannot reach
one. There are 359 states in this range reaching anchors. The check
uses $Q^7\le M^7 2^{w(Q)}$ exactly. Now for $Q>U$,

$$
    2S_D(Q)\ge 2^{(11/7)[Q\ \mathrm{odd}]} Q,
$$

since $(3U-D)^7\ge2^{11}U^7$. This propagates the size bound
backwards along any trajectory to the first state below or at $U$,
which must exist on $\mathcal C$. Nonnegativity follows at these
larger points from $Q>M$. This proves (1) everywhere.

## 2. Excluding short ordinary histories

At date $b\le B$ with no first edit, the physical endpoint is

$$
                 Y=\frac{3^a}{2^b}(n+M/D)-c/D.
$$

Suppose an ordinary path from $m$ reaches $Y$ with $p=a-d\le a$
odd inputs in $L$ steps. Undo the path also from $-c/D$. Its
numerators are integral, since the initial difference in numerators
is divisible by $3^a$ and each odd inverse consumes one factor.
Thus its signed start is $-Q/D$ with $S_D^L(Q)=c$. In particular
$Q\in\mathcal C$. We have

$$
\begin{aligned}
  w(Q)&=7(L-b)+11d,\\
  \alpha&=2^{L-b}3^d=2^{w(Q)/7}(3/2^{11/7})^d\ge1,\\
  m&=\alpha(n+M/D)-Q/D\ge n
\end{aligned}
$$

by (1). Consequently a smaller meeting requires $p>a$.

Peel exactly the last $a$ odd inputs backwards, stopping on the
last odd inverse. For $a=0$ do nothing. Call this value $z$. The
same calculation with $d=0$ gives

$$
    z=2^E n+H,\qquad
    E\ge0,\qquad H=(2^E M-Q)/D,\qquad 0\le H<2^E M/D-1.       \tag{2}
$$

Here $E$ is the peeled length minus $b$. The integer $z$ is odd,
as is $n$, so $H$ is odd for $E\ge1$.

Suppose at most $A$ odd inputs remain and $3^A\mid n$. Undo the
remaining prefix also from $H$, using the difference $2^E n$ as in
[Mixed](Mixed.md). If $H=0$ even the first odd inverse is impossible.
Otherwise the second start $m_*$ is a positive integer. With the
full inverse slope relative to $n$ denoted by $\beta$, the two starts
satisfy

$$
   m=\beta n+m_*,\qquad m_*=\beta M/D-V,\qquad V>1.
$$

Indeed the full inverse evaluated at $-c/D$ is $-V$, strictly below
$-1$ since both rational inverse branches preserve this interval.
Thus $\beta>2D/M>1$, proving part 2.

## 3. Unrestricted comparison clocks

Continue any earlier meeting ordinarily to date $B$. Each endpoint
is injective on the given progression and bounded by
$9(3/2)^B(n+2)$. As in [AllClocks](AllClocks.md), comparison clocks
of length at least $\lfloor0.6\log_2 X\rfloor$ affect only a relative
$o(1)$ of the progression, even after summing over the edit dates.

For shorter clocks use the prefix count of [Kraft §§2–3](Kraft.md).
Equation (2) gives $z\ge2^E n$ and $O(2^E)$ possible signed data
$(E,H)$ per $E$. For each such datum the later first crossing below
$n$ costs at most $4^{-E+o(1)}$ in ternary mass, with product
weights $3\cdot4^{-h}$ on inverse gaps $h\ge1$. The sum of the
integer sampling errors is $o(1)$ as before.

Charge $n\equiv2\pmod3$ once at cost $1/3$. For $E=0,1$ the only
$H$ allowed by (2) is respectively 0 or 1. In both cases odd
first gaps require $n\equiv2\pmod3$. The remaining even gaps have
weight $1/5$, costing a further $(1+1/4)/5=1/4$.

For larger $E$, every triple of consecutive odd $H$ costs at most
$2\cdot4^{-E}$ up to a uniform $1+o(1)$ factor. Indeed for one
residue of $H$ the odd first gaps have already been charged, and
for another the even first gaps have. For $E=2,3$ we need at most
the first three and six positive odd $H$ respectively, by (2).
This costs $2/16+4/64=3/16$. For $E\ge4$ take the first $2^E$
positive odd $H$. At least $2^{E-2}$ complete triples fit,
so these cost at most

$$
              \tfrac34\sum_{E\ge4}2^{-E}=3/32.
$$

Subtracting all charges gives $1-1/3-1/4-3/16-3/32=13/96$,
as claimed.
