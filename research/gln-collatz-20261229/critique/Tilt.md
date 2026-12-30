# Counting how many high excursions have the same ordinary endpoint

**Explore · PROPOSED · elementary.** Let $T(2x)=x$,
$T(2x+1)=3x+2$, $Q_i(x)$ be the number of odd departures
through i steps, $Z=2^m$ and $Y>0$. For $x\in[Z,2Z)$ put
$$
    \gamma=\log_2 3,\qquad S_i=\gamma Q_i-i,
             \qquad u=3\gamma/4-1>0.
$$
At each integer $y\in[Y,2Y)$ count pairs $(x,k)$ with
$0\le k\le m$ and $T^k x=y$, subject to the barrier
$$
                     S_i\ge-B-\xi i \qquad(0\le i\le k).
$$
Denote this count by n(y). Take B fixed nonnegative.

* For $\xi=0$ and all $K\ge1$,
  $$
      \boxed{\displaystyle
       \sum_{y:\, n(y)\ge K} n(y)
               \ll_B (Z^2/Y)\exp(-c_B\sqrt K).}                  \tag{C94}
  $$
  In particular this applies if we count only pairs with
  $T^i x\ge cZ$ for $0\le i\le k$, with any fixed $c>0$.
* For each fixed $p\ge1$ and all sufficiently small
  $\xi\ge0$ depending on p,
  $$
          \boxed{\displaystyle
             \sum_y n(y)^p\ll_{p,B} Z^2/Y.}                     \tag{C95}
  $$
  These are moments of **all** the arrival dates together,
  with the exact integer endpoint retained.
* When $Z\le Y\le Z^{1+u}$, even the pairs satisfying
  $S_i\ge0$ and first arriving at or above Y at date k give
  $\gg Z^2/Y$ distinct endpoints. We allow date zero.
  No asymptotic constant is claimed.

The main point is that with positive drift on one tape,
a large lead in the grade is unlikely to be erased by an
affine competitor. This controls collisions at unequal
dates. For context, compare the fair-tape merger problem
in [Stages](Stages.md), the different-time duplicate count of
[PR 261, Crossing §§6–7][cross], and the tilted clocks of
[PR 266, Peak §§2–3][peak]. [PR 261, SharpPassage][sharp]
treats the upper branch of sparse changes over one
bit-length by a different use of the tilt. Its refinement A
supplies lower bounds on the lower branch. Our estimate
will remove the logarithmic loss from the upper bound on
that branch in [Edits](Edits.md).
Unlike the second-moment comparison of Crossing §6 after
a positive-slope deletion, (C95) keeps all pairs with even
a small negative slope allowed and covers every fixed moment
by choosing that slope sufficiently close to zero.

## 1. Visits under the positive tilt

The first m parities of a uniform x in the shell are
independent fair bits by the parity bijection. Let $\Pr_+$
be the iid law with one-probability $3/4$, of likelihood
ratio $2^{S_k}$ through date k. Continuation beyond depth
m under this probability uses fresh bits in the argument,
not a statement about the later parities of the integer x.
Under this law $\mathbb E_+S_i=u i$ and
$$
                    \Pr_+(S_i<u i/2)\ll e^{-c i}
$$
by exponential moments. For $H=Y/Z$ the number N of visits
to $\log_2 H+[-2,2]$ on this tape has
$\mathbb E_+N^2\ll1$ uniformly. After first arrival, the
chance of a visit j steps later is at most
$\Pr_+(S_j\le4)$, exponentially small in j. Sum over j
to bound the first moment. Summing over a first marked date
and the lag to a second gives the second-moment bound.

The exact affine formula is
$$
      y=2^{S_k}(x+C_k),\qquad
          C_k=\frac13\sum_{i<k}(Q_{i+1}-Q_i)2^{-S_i}.
$$
For every admissible pair, $C_k\le m2^{B+\xi m}=o(Z)$,
uniformly for $0\le\xi\le1/2$. Hence $S_k$ lies in
the visit interval when m is sufficiently large.
Throughout one can absorb bounded m into the constants,
since then the possible positive targets are bounded too.
The fixed physical floor in the first assertion gives
$2^{S_i}\ge(c/2)\exp(-m/(3cZ))$, so a fixed B suffices.

Stop the bits at the first violation of the barrier, with
$\tau=\infty$ on survival, and set
$V=\sum_{0\le i<\tau}2^{-S_i}$. It dominates $C_k$ for
every admissible pair. If $\xi=0$ it has an exponential tail
under $\Pr_+$. Indeed except for probability $O(e^{-c r})$
all $i\ge r$ have $S_i\ge u i/2$, so $V\le2^B r+O(1)$.
For any given $A\ge1$ it has bounded A-th moment if
$\xi\ge0$ is sufficiently small. Apply the triangle inequality
in $L^A$ to the summands, whose A-th moments are bounded by
$$
                2^{-A u i/2}+O(2^{A(B+\xi i)}e^{-c i}).
$$

Consequently, for $w\ge1$, the count of pairs with
$C_k>w$ is at most
$$
     \frac{4Z}{H}\mathbb E_+\big[N\mathbf1_{V>w}\big]
      \ll \frac{Z}{H}
       \begin{cases} e^{-c_B w}&(\xi=0),\\
                      w^{-A/2}&(\xi\text{ sufficiently small}).
       \end{cases}                                                 \tag{C96}
$$
For the first inequality, the events about the barrier,
$C_k$ and $S_k$ involve only the first k parities, so one
may pass to the tilted law separately for each k before
using the common bound V. The actual hit at y need not be
determined by this prefix. The same calculation with no
restriction on $C_k$ gives $\sum n(y)\ll Z/H$.

## 2. A collision with a shorter path

Suppose two arrivals at the same y come from $(x,k)$ and
$(x',k-j)$ with $j\ge0$, both with correction $C\le w$.
Put $d=Q_k(x)-Q_{k-j}(x')$. Then
$$
    \theta=3^d2^{-j}
       =\frac{x'+C_{k-j}(x')}{x+C_k(x)}\in(1/3,3),\qquad
     x'=\lfloor\theta x\rfloor+b,\quad |b|\le5w.                 \tag{C97}
$$
In particular $d\ge0$ and there are at most three possible
d for each j. The estimate uses $C=o(Z)$ for the ratio,
independently of w. For any fixed j,d,b of this form let
$g=Q_j(x)-d$. When $g>0$, after the first j steps of the
longer path there is an identity
$$
                T^j x=3^g x'+D
$$
with integer D determined by the first j parities alone.
Indeed adding $2^j$ to x adds $3^{Q_j(x)}$ to the left
side and $3^d$ to $x'$. Those parities fix $x\bmod2^j$.

Continue the two arms at equal shortcut speed. While the
grade lead G is positive the relation between the states
is $v=3^G v'+D$. The parity e of v is fresh under $\Pr_+$.
The parity $e'$ of $v'$ agrees or disagrees according to
the already determined parity of D. The new lead and
offset are
$$
          G'=G+e-e',\qquad
          D'=(3^e D+e-3^{G'} e')/2 .
$$
These updates are integral through a first tie, and signed
candidates $x'$ can be included as well. Therefore $3^{-G}$
is a martingale stopped at zero. On a disagreement the
expected ratio is $(3/4)/3+(1/4)3=1$.
The conditional probability of ever reaching zero is at
most $3^{-g}$, by first stopping at a finite date.

Let E be the event $g\le0$ or a subsequent tie. For each
fixed j,d,b as in (C97),
$$
                         \Pr_+(E)\ll e^{-c j}.                     \tag{C98}
$$
In fact $d=j/\gamma+O(1)$, while $Q_j$ has mean $3j/4$
under the tilt. Except for exponentially small probability
$g\ge c'j$ for all large j, so the martingale applies.
For a collision with the specified d, the grade lead at
the terminal time is exactly zero. The necessary event
that $g\le0$ or a tie occurs **by** that date is measurable
on the first k parities of the long arm. This last
measurability is important for the change of measure.

## 3. Multiplicity tail

Call pairs with $C_k\le w$ light. There are $O(w)$
possible shorter or equal length light competitors per
lag j at a light arrival, by (C97). Count light arrivals
having at least one such competitor with lag $j\ge J$.
For each fixed j,d,b the count is at most
$$
           \frac{4Z}{H}\mathbb E_+[N\mathbf1_E]
                    \ll (Z/H)e^{-c'j}
$$
by Cauchy–Schwarz and (C98). As in (C96), first change
measure using only the necessary event measurable by date k.
Thus the total is $O((Z/H)w e^{-c'J})$.

At an endpoint with $n(y)\ge K$ either at least half
the arrivals have $C_k>w$, or at least half are light.
In the latter case sort the light arrivals by length.
Those in the last half have $\gg K$ shorter or equal
competitors, for sufficiently large K. With $w=\sqrt K$
at least one lag must be $\gg\sqrt K$. Hence the count
on all these endpoints costs
$$
            O((Z/H)\sqrt K e^{-c''\sqrt K})
                  + 2\,\#\{\text{arrivals with }C_k>\sqrt K\}.
$$
Absolute constants in the first term include the factor
for passing from the last half of the light arrivals to
all arrivals at the endpoint. This proves (C94) by (C96).
For small $\xi$ take $A>4p$ in (C96) and sum the
multiplicity tail on dyadic K with weights $O_p(K^{p-1})$.
This proves (C95).

## 4. Lower bound on distinct outputs

Under $\Pr_+$ a positive fraction of tapes stay at
$S_i\ge0$ up to m and have $S_m\ge u m$. Indeed prescribe
a fixed sufficiently long all-ones prefix. The chance
of a later dip below zero is less than $1/4$ by positive
drift and the exponential bound, and the conditional
terminal probability tends to $1/2$ by the central
limit theorem. Stop at the first $S_i\ge\log_2 H$.
Since $1\le H\le2^{u m}$, the fair probability of such
a crossing through m with nonnegative prefixes is
$\gg1/H$ by the likelihood ratio at the stopping date,
whose value is at most $3H/2$.

The ordinary integer path reaches at least Y by this
crossing, since $T^i x\ge 2^{S_i}x$. Its first such
state lies in $[Y,2Y)$ by the one-step ratio, including
a possible date zero. Thus we have $\gg Z/H$ pairs
in the asserted subset. Apply (C95) for $p=2$ and
Cauchy–Schwarz to count the distinct outputs.

[check_tilt.py](check_tilt.py) tests the unequal-date
offset recursion and the martingale with integer arithmetic.

[peak]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/excursions/Peak.md
[sharp]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/SharpPassage.md
[cross]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/paper/crossing.tex
