# Entire intervals of first visits at two common clocks

**PROPOSED, source-qualified written theorem.** Use
$T(2x)=x,\ T(2x+1)=3x+2$ on positive ordinary integers.
Let $Q_j$ count odd departures through j steps. For a target y,
let $\tau_y$ be the first visit time, infinite if y is never
visited. All logarithms are natural except where a base is shown.

**Main consequence.** For an absolute $\sigma>0$ and every
$\epsilon>0$ there is a $\delta>0$ with the following property
at every sufficiently large X. For every integer $1\le y\le
X^\delta$ prime to three, there are two clocks $L_*,q_*$.
For every progression $u\bmod d$, $1\le d\le X^\delta$,
there are at least $X^{1-\epsilon}$ **disjoint** intervals
$$
           [x-\lfloor X^\delta\rfloor,x+\lfloor X^\delta\rfloor]
              \ \subset\ [X,X(1+(\log X)^{-\sigma}))
$$
with integer centers $x\equiv u\bmod d$, on each of which
**every integer** first visits y at time $L_*$ with exactly
$q_*$ odd departures. The two clocks are common to all the
progressions, intervals and points. Disjointness is asserted
within each progression's list. The target can be 1.
The argument also gives a simultaneous statement for dilates
and a range of time constants below.

This supplies whole runs at some positive power of X.
For comparison, [PR 225, POWER_LENGTH_INTERVALS_AND_COMPONENTS](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/POWER_LENGTH_INTERVALS_AND_COMPONENTS.md)
gives positive fractions of locations for *near*-pure runs at
every fixed power below one. Our lower count is a power count
and need not be a positive fraction.

## 1. More general clocks and inputs

Let $a_*>1$ be the solution of $f(a_*)=0$ for
$$
 D(a)=a\log2-\log3,\qquad
 f(a)=a\log a-(a-1)\log(a-1)-\log3,\qquad E(a)=f(a)/D(a).
$$
Fix $a>a_*$ and $\epsilon>0$. The assertion holds with
$X^{E(a)-\epsilon}$ intervals, a sufficiently small
$\delta=\delta(a,\epsilon)>0$, and
$$
     q_*=\frac{\log(X/y)}{D(a)}+O(\sqrt{\log X}),\qquad
     L_*=\frac{a\log(X/y)}{D(a)}+O(\sqrt{\log X}).                 \tag{1}
$$
In particular $E(2)=1$. For $H=\lfloor\delta\log X\rfloor$
we can simultaneously require at **every selected center** x
$$
 \begin{split}
     \tau_y(2^i3^j x+b)&=L_*+i,\\
     Q_{L_*+i}(2^i3^j x+b)&=q_*-j
 \end{split}
 \qquad
       (0\le i,j\le H,\quad |b|\le X^\delta,\quad i,j,b\in\mathbb Z).
                                                                    \tag{2}
$$
The first $L+i$ steps for a common $L=O(\delta\log X+1)$
already bring these inputs to a single value for each center.
The choice of $L_*,q_*$ can be made from $a,X,y$ alone.

## 2. Source boundary

We use the proposed written theorem [LINEAR](LINEAR.md) for
the simultaneous affine prefix. The rest adapts
[PR 231, RATES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/RATES.md).
The three imported statements, including their source
qualifications, are as follows.

* The fixed-length regular blocks in
  [ORDINARY §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ORDINARY.md)
  from [MULTIPLICITY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md).
  Given small $\epsilon_1>0$ there are fixed lengths N and $N+1$
  in odd gaps. For either length t and any integer cost h with
  $h/t$ in a common neighborhood of a, every odd unit admits at
  least $\exp(t(f(a)-\epsilon_1))$ legal inverse blocks ending at
  an odd unit. Here a unit means prime to three. The gaps specify
  $v\mapsto(2^g v-1)/3$, g raw steps and one odd step at a time.
  All blocks have expansion $2^h/3^t$ at least a fixed $R>1$.
* [LOGARITHMIC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LOGARITHMIC.md)
  gives two clocks $p\le B=O(\log(2D_0))$ that take some positive
  integer from **each** prescribed residue class of **each**
  modulus $\le D_0$ to **each** positive unit, in B steps with
  p odd departures. The clocks are independent of all three.
* The finite Diophantine type of $\log_2 3$ used in
  [LIFTS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LIFTS.md)
  and RATES. Thus the multiples of $\log_2 3$ through
  $\sqrt{\log X}$ form an $o(w)$-net modulo one for
  $w=(\log X)^{-\sigma}$ and some fixed small $\sigma>0$.

These statements are used for existence and counting. There
is no numerical threshold claimed for the first eligible X.

## 3. The initial synchronization

Fix one progression. Prescribe the initial $v_2(d)$ binary
digits of x. For each arm in (2) first take i steps. Its state
becomes $3^{j+Q_i(b)}x+T^i b$, using the shortcut on signed
integers for the affine arithmetic. The starting effective grade
was j. Read the prescribed digits of x next. This gives affine
arms in the unread quotient, with grade and log intercept size
$O(1+H)$, uniformly since $v_2(d)=O(1+H)$.

By LINEAR choose a further binary prefix giving common state
and common effective grade. The number of fixed digits of x
is $O(1+H)$. We can pad to a single length L and grade Q
independent of the progression, with $L+Q=O(1+H)$ and
$2^L>3X^\delta$. Indeed, if $C_0(1+H)$ bounds both the spent
length and grade, take L at least four times that bound and
$Q=\lfloor L/2\rfloor$. After fusion each desired next parity
can be set by one more bit, as the coefficient is odd.
Increase the constant in L to ensure the spacing requirement.

With the resulting residue $0\le r<2^L$ one has
$$
    x=r+2^L z,\qquad
    T^{L+i}(2^i3^j x+b)=T^L x=3^Q z+c,\qquad c=T^L r.            \tag{3}
$$
The actual odd count for that arm is $Q-j$.
To put x in the prescribed progression, it remains to require
$z\equiv z_0\bmod d'$ where $d'=d/2^{v_2(d)}$ and
$2^L z_0\equiv u-r\bmod d'$. Hence at the common endpoint
we need exactly one residue class,
$$
                       c+3^Q z_0 \pmod{3^Q d'} .
$$
Reserve the LOGARITHMIC clocks B and p for
$D_0=3^Q\lceil X^\delta\rceil$, so $B=O(1+\delta\log X)$.
The residue addresses a genuine integer z. We will check x
is large and positive after reversing the whole construction.

## 4. Filling the clocks backwards

Choose clocks as in (1) with
$$
     w/4<\log y+L_*\log2-q_*\log3-\log X<w/2 .                  \tag{4}
$$
This uses the net in §2 by varying $q_*$ from its nominal
integer part by at most $\sqrt{\log X}$ and then taking the
appropriate $L_*$. This choice needs none of the other clock
reservations.

From y go back one odd gap
$g=\sqrt{\log X}+O(1)$ so that
$$
                        v=(2^g y-1)/3
$$
is an odd unit. Indeed 2 generates the units modulo nine,
so a choice with $2^g y\equiv4\bmod9$ is available within
six successive gaps. This works also for even y.

Use regular blocks from v with total gaps and cost
$$
             k=q_*-Q-p-1,\qquad m=L_*-L-B-g .
$$
For $\delta$ sufficiently small these satisfy
$k\asymp_a\log X$ and $m/k$ is in the required neighborhood
of a. Write k as a sum of N and $N+1$ and distribute m over
the blocks proportionally to the lengths, rounding up or
down with exact sum. The fixed N in the regular-block
construction is chosen large enough to allow this rounding.
At each of the resulting at least $k/(N+1)$ blocks retain
all the regular choices.

From the resulting odd unit use LOGARITHMIC to reach the
residue specified after (3) in the inverse direction. From
that point undo (3) to obtain x. The forward time and grade
from x are now $L_*,q_*$, and those from the other arms
are as asserted in (2).

## 5. Location, first visit and counts

Any inverse word with h steps and t odd moves acts by
$$
            z\longmapsto (2^h/3^t)(z-C),
            \qquad 0\le C\le 3^t .
$$
This follows by composing $z\mapsto2z$ and
$z\mapsto(2z-1)/3$. The same bound applies to every partial
inverse word. On a fixed regular block the offset is bounded
by a constant A, so the entire regular part has offset
bounded by $A/(1-R^{-1})$ at v. Its expansion is at least
$R^{k/(N+1)}\ge X^\gamma$ for some $\gamma>0$ fixed before
the final small choice of $\delta$. The two terminal inverse
blocks B and L together have offset at most $3^{p+Q}$, whose
effect at v is $o(1)$ by decreasing $\delta$ if necessary.
For the L block we use the base arm x in (3). Thus
$$
               x=\frac{2^{L_*}}{3^{q_*}}\big(y-O(2^{-g})\big)
$$
with nonnegative correction. By (4) the resulting x and the
whole indicated interval around x lie strictly inside
$[X,X(1+w))$ for large X.

Before the common forward endpoint every required input is
at least $2^{-(L+H)}(X-X^\delta)>y$ at every date, by taking
$\delta$ small. Reversing from y, the g-step block has only
$2y,4y,\ldots,2^{g-1}y$ and v before y, all greater than y.
The regular blocks start at values at least $v-O(1)$ and have
fixed lengths and bounded partial offsets. Every intermediate
value there is at least a fixed positive constant times v,
hence greater than y. At the end of the regular blocks the
value is at least $X^\gamma(v-O(1))$. Throughout the B-step
routing block it is therefore at least
$$
           3^{-p}\big(X^\gamma(v-O(1))-3^p\big)>y
$$
by the small choice of $\delta$. This proves the **first**
visit assertion. These lower bounds apply regardless of
whether the target lies on a cycle.

Different regular words give distinct x. From x iterate
$L+B$ steps forward, then read the actual k odd-to-odd gaps
to recover the regular choices in reverse. All x for the one
progression have the same residue r modulo $2^L$, so the
intervals are disjoint. Finally there are at least
$$
   \exp(k(f(a)-\epsilon_1))
      \ \ge\ X^{E(a)-\epsilon}
$$
such choices, first taking $\epsilon_1$ small and then $\delta$
small, since $k=(\log X)/D(a)+O_a(\delta\log X)+o(\log X)$.
This proves the claims.

For a hypothetical failure take a ternary unit in its ordinary
future. The same theorem gives complete power-length intervals
of failures, as well as complete intervals of successes via
$y=1$. An independent argument excluding complete intervals of
failures at even one sufficiently small positive power would
therefore prove Collatz. The estimate on the number of disjoint
intervals does not show that the intervals for different
targets intersect. Indeed distinct equal-clock first targets
can be incompatible.
