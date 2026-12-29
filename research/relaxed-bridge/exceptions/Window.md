# Exactly how long an early intervention can persist

**Explore · PROPOSED written argument.** The scope is a finite binary prefix.
We use the pair estimate of [PR 248, Pair (2)][pair] for the upper bound.
The lower bound uses the restart mechanism from [PR 264, Timing][timing],
with no density, renewal or angular input. All constants below are absolute.

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$, on positive integers.
In raw operations $U(x)=3x+1$ is mandatory on odd arguments. Instead of
$D(x)=x/2$ at an even argument one may spend a violation to use $U$.
Count time by **divisions**, including both mandatory and optional
multiplications in the grade. Between successive divisions the choices are
exactly
$$
       x\longmapsto E^r(Tx),\qquad E(y)=9y+2,\qquad
       \Delta p=e+2r,\qquad r=0,1,\ldots .                        \tag{1}
$$
Indeed each $U$ on an even argument makes the next argument odd, forcing
one more $U$ before division. The costs add even when several violations
occur before one division.

## 1. The window law

Fix $1\le h\le n$ and $K\ge1$. Allow **every** schedule of at most $K$
violations during divisions $1,\ldots,h$, followed by ordinary steps up to
division $n$. Include the unmodified path. Take the low $n$ bits of the
launch uniformly at random. A merger means equality of both state and grade
with the unmodified path. It persists if both continue ordinarily.
Let $P(n,h,K)$ be the probability that at least one schedule is unmerged
at $n$. Then
$$
 \boxed{\displaystyle
    P(n,h,K)\asymp\min\!\left(1,\frac{\sqrt{hK}+K}{\sqrt n}\right).} \tag{2}
$$
If $(\sqrt{hK}+K)/\sqrt n\to\infty$ then $P(n,h,K)\to1$.
In particular the probability tends to zero **if and only if**
$K(h+K)=o(n)$. The estimates include schedules chosen with full hindsight.
The upper bound pays no logarithm of the budget or of the horizon.

The event depends on the residue alone. After $t$ divisions, writing
$x=2^t w+a$ with $0\le a<2^t$, every state has the form
$$
             3^p w+c=3^p 2^{-t}x+B,\qquad
             B=c-3^p a/2^t\ge0,\qquad c\in\mathbb Z.              \tag{3}
$$
Equal grade and state for one lift is therefore equality for **every**
lift. Unequal grades allow accidental state equality for at most one lift
per pair. In particular for $x$ uniform in $[2^n,2^{n+1})$, the upper
bound implies actual common continuation in the small-budget regime.
For a test of membership in an ordinary component, a common continuation
suffices. For a specific target $y$, take e.g. the octave
$[2^{n+b},2^{n+b+1})$ with fixed $2^b>y$, so no path can see $y$ by
division $n$. The lower bound alone does **not** force different eventual
components.

## 2. A cost for a set of paths

A label is the pair $(p,c)$ in (3). Keep one copy when labels coincide.
The residual $B$ is known on the revealed prefix. All labels with a
given $p$ have residuals spaced at least one apart. For a finite nonempty
set $\mathcal L$ put
$$
        M(\mathcal L)=\sum_{i\in\mathcal L}(1+\sqrt{B_i}),\qquad
        D(\mathcal L)=\max p_i-\min p_i .
$$
When continuing ordinarily for $l\ge1$ fresh bits,
$$
 \mathbb E(\#\text{ distinct labels afterwards}\mid\mathcal L)
                  \le 1+C(D(\mathcal L)+M(\mathcal L))/\sqrt l .   \tag{4}
$$
The conditioning includes the entire prior prefix. Sort by grade.
For neighbors with grades $p,p+g$, their states satisfy $Y=3^g X+d$
with $d=c_Y-3^g c_X=B_Y-3^g B_X\in\mathbb Z$. The lower state has
odd slope in the unread digits. [Pair (2)][pair] bounds their probability
of failing to merge by $C(1+g+\sqrt{|d|/3^g})/\sqrt l$.
Sum over neighbors, using $\sqrt{|d|/3^g}\le\sqrt{B_Y}+\sqrt{B_X}$.
One plus the number of unmerged neighbor pairs bounds the remaining count,
whether or not their order changes.

During (1) a fixed label has fresh fair parity and
$$
         B'=9^r(3^e B+e)/2+(9^r-1)/4.
$$
For $r=0$, the coefficient of $\sqrt B$ in the expectation of the
square-root bound is $\chi=(1+\sqrt3)/(2\sqrt2)<1$.

We will also need a version for branching. Within a block allow a total
of at most $b$ new violations. At its start give every label cost zero.
At each subsequent date retain the least cost $j_i$ to get each label,
and give it weight $\lambda^{j_i}$ for a small fixed $\lambda>0$.
Let $d_i$ denote its grade minus a deterministic center increasing by
$1/2$ per step. Fix $W\ge1$ and let
$$
     N_t=\sum_i \lambda^{j_i}\exp(\theta |d_i|/W)(1+\sqrt{B_i}).
$$
For some fixed $\lambda,\theta_0>0$, $0\le\theta\le\theta_0$,
and fixed $\eta<1$ we have
$$
  \mathbb E(N_{t+1}\mid\text{prefix})
      \le \eta N_t+C\sum_{p\ {\rm occupied}}\exp(\theta|d(p)|/W).
                                                                    \tag{5}
$$
Indeed retain all children for an upper bound, summing even over
$r\ge0$ without a cap. For each parent the coefficient of $\sqrt B$
after removing its weight and exponential is at most
$\chi e^{\theta_0/2}/(1-3\lambda e^{2\theta_0})<1$ on choosing the
parameters small. The constant term is bounded. Above a fixed residual
this gives contraction with a slightly enlarged coefficient $\eta<1$.
Below that residual only boundedly many labels occur per grade. This
proves (5). For ordinary propagation alone one can take $\theta=0$
and unit weights.

## 3. A block with potentially many arriving labels

Take a block of $u\ge1$ divisions, $W=\lceil\sqrt u\rceil$.
Start with any given nonempty list in one grade cell $[p_0,p_0+W)$
and write $M_0$ for its cost $M$, $A=1+M_0/W$. Allow $b\ge0$
violations in the block. For $t$ within this block measure displacement
from $p_0+t/2$. Set
$$
      S=\max_{0\le t\le u}\max_{i\ {\rm present}}|d_i|,
              \qquad L=\mathbb E S/W .
$$
All probabilities here are conditional on the entering list. We claim
that for a sufficiently small absolute $\theta>0$
$$
    \mathbb E\exp(\theta S/W)\le e^{C(b+1)} A .                   \tag{6}
$$
The maximum includes all schedules. Keeping only the least cost for a
label loses no future state since every continuation of a more expensive
copy remains available.

First apply (5) with $\theta=0$, using at most $1+2S$ grades at any date.
Since $j_i\le b$, at every date
$$
     \mathbb E M(\mathcal L_t)\le C e^{Cb}W(A+L).
$$
The corresponding bound for the expected span is immediate from $S$.

Use aligned dyadic intervals $[s,s+l]$ in the block, $l=2^j$, with
$s\ge l$. Consider the ordinary increments on such an interval only
for labels which have an ordinary history also on $[s-l,s]$ from a
permitted label at $s-l$. By (4) the expected number of candidates at
$s$ is bounded by
$$
                   1+C e^{Cb}W(A+L)/\sqrt l .
$$
Given the prefix through $s$, each candidate continued ordinarily
has binomial increment over the next $l$ divisions. Independence among
candidates is unnecessary. A union bound over at most $u/l$ intervals
of each length, followed by summation over the lengths, shows that
outside probability at most $e^{-z}$, $z\ge0$, all the tested increments
differ from $l/2$ by at most
$$
            C\sqrt{l\{b+1+\log(A+L)+\log(u/l)+z\}}.               \tag{7}
$$
Here one takes $C$ sufficiently large in the subgaussian bound
$2\exp(-2v^2/l)$, using $W/\sqrt l\le2\sqrt{u/l}$.

On any path ending at any date, split off the steps which spend a positive
number of violations. Their total centered displacement in absolute
value is at most $5b/2$. There are at most $b+1$ remaining ordinary
segments. On each such segment take maximal dyadic subintervals contained
in the segment whose preceding interval of equal length is also in the
segment. They cover all except the first step, since length one is
eligible elsewhere. There are boundedly many per length on one segment:
the double-length parent must either cross the right end or have its
left end or its predecessor to the left of the segment. Thus throughout
the path there are at most $C\min(b+1,u/l)$ of length $l$.
Every one is tested in (7), including if a cheaper copy was retained.

Summing (7), adding the omitted steps and the initial width, gives
$$
  S/W\le C\left(1+b+
      \sqrt{(b+1)\{b+1+\log(A+L)+\log(b+1)+z\}}\right)
    \le C'\{b+1+\log(A+L)+z\}.
$$
Indeed split the dyadic sum at $u/(b+1)$. On either side the
coefficients $\min(b+1,u/l)\sqrt{l/u}$ decay geometrically from at
most $\sqrt{b+1}$, with the logarithm growing at most linearly in
the number of scales. This works also if $b\ge u$.
Integrate the tail to get $L\le C(b+1+\log(A+L))$.
Using $\log(A+L)\le\log A+\log(1+L)$ and absorbing the latter term
gives $L\le C'(b+1+\log A)$. Return to the tail and decrease $\theta$
to obtain (6), with power at most one on $A$.

Apply (5) again with this $\theta$. The sum over occupied grades is
bounded by $C_\theta W\exp(\theta S/W)$ by geometric summation.
Iteration, (6) and removal of weights at the end give
$$
    \mathbb E\sum_{i\ {\rm final}}
            e^{\theta |d_i|/W}(1+\sqrt{B_i})
                  \le e^{C(b+1)}(W+M_0).                          \tag{8}
$$
One may charge an extra $W$ per occupied final cell of width $W$,
with the exponential evaluated at its left endpoint. This follows
from (6) by the same geometric summation, now on a grid of mesh $W$.

## 4. Composition and erasure

Put $u=\lceil h/K\rceil$, $W=\lceil\sqrt u\rceil$ and $H=Ku$.
Increase the editable window to $H\le h+K$. In the upper bound we
can assume $n$ exceeds a sufficiently large absolute multiple of
$(KW)^2$, or the estimate is trivial. Partition the window into $K$
blocks. At block boundaries measure
$$
  \Psi_t=\sum_{a\ {\rm occupied}}e^{\theta|aW-t/2|/W}
          (W+M(\mathcal L_t\cap\{aW\le p<(a+1)W\})).
$$
For a block budget $b$, (8) and its cell version give
$\mathbb E(\Psi_{t+u}\mid\text{prefix})\le e^{C(b+1)}\Psi_t$.
Indeed apply them separately from each initial cell, with local center
starting at $aW$, and use the triangle inequality to return to the
global center. Moving from a label to its cell endpoint costs at most
$e^\theta$. Adding the cell charges several times only overcounts.

Take the union over the at most $\binom{2K}K\le4^K$ allocations
of nonnegative block budgets with sum at most $K$. Hence
$$
      \mathbb E\Psi_H\le W e^{CK},\qquad
      \mathbb E D(\mathcal L_H)\le C K W .
$$
The latter follows by taking a logarithm using the cell charge $W$,
then Jensen's inequality. Also $\mathbb E M(\mathcal L_H)\le W e^{CK}$.
Run $r=\lceil C_1 K\rceil$ ordinary divisions. The span increases by
at most $r$. By the ordinary form of (5), for $C_1$ sufficiently large
the expected $M$ is now at most $C K W$. Apply (4) to the remaining
at least $n/2$ digits and subtract one from the expected remaining
cardinality. This bounds the probability of any failure by
$CKW/\sqrt n$ and proves the upper bound of (2).

## 5. Steering in the opposite regime

In a fresh block of length $u$ a choice of at most one violation can
give grade increment $Z$ with
$$
       \mathbb E(Z-u/2)\ge c\sqrt u,\qquad
       \mathbb E(Z-u/2)^2\le C u.                                \tag{9}
$$
For large $u$ run ordinary steps and start a hypothetical comparison
by spending one violation at the next division, giving gap two
against this ordinary arm. At each future date before gap zero the
comparison is $3^g$ times the ordinary state plus an integer, and
the current gap is $g$. At unequal parities the gap moves by a fresh
fair sign since disagreement is predictable and the lower parity is
fresh. At equal parities it holds. Stop at zero or at an integer
$J=\lfloor c_0\sqrt u\rfloor>2$. On zero discard the comparison and
retry at the next division, staying on the original arm. Keep the
first path to hit $J$, continuing ordinarily, or the original path
if no such hit has occurred by the end of the block. Only the retained
path spends a violation.

For completeness, until a change the expected time at a visit to $g$
is at most $2+v_2(3^g-1)$. Agreement for $l$ steps requires the two
states to coincide modulo $2^l$, which has conditional probability
at most $2^{-\max(0,l-v_2(3^g-1))}$. This follows from the ordinary
parity bijection and odd unread slope. The mean bounds sum to $O(J)$
over $1\le g<J$, by factoring differences of squares. The moving walk
in one trial reaches $J$ with probability $2/J$ and has expected visits
to each intermediate level at most four. Indeed the probability to
reach a level $g\ge2$ is $2/g$ and from that level the chance of exiting
before returning is at least $1/(2g)$. A whole trial including the
first division therefore costs $O(J)$ in conditional expectation.
By summing over trials the expected time to success is $O(J^2)$.
These calculations can use an unlimited fair tape, stopped at the
block boundary for the actual choice. Taking $c_0$ small, success
within the block has probability at least $1/2$.

From a success to the end, the signed grade difference is a martingale
with increments bounded by one, even after possible ties. Thus the
expected gain over the ordinary grade is at least $J/2$, and its second
moment at most $J^2+u$. The ordinary grade has mean $u/2$ and variance
$u/4$. This proves (9). For bounded lengths spend one violation at
the final division and adjust constants.

If $K\le h$, divide the window into $K$ blocks of lengths differing
by at most one and concatenate the choices in (9). Each selection
depends only on bits already exposed by the block end, leaving an
odd affine slope in the unread input. Thus the successive conditional
means sum to at least $c\sqrt{hK}$ above $h/2$, and the centered
martingale part has variance $O(h)$. The unchanged arm separately
has centered variance $h/4$. For $D$ the resulting signed gap,
$\mathbb E D\ge c\sqrt{hK}$ and $\mathbb E D^2\le C hK$ by (9) and
Cauchy–Schwarz. Consequently $D\ge c'\sqrt{hK}$ with probability at least
$c'>0$, by bounding the expectation on the upper tail by Cauchy–Schwarz.
If $K\to\infty$ this probability tends to one for small fixed $c'$,
by the martingale variance bounds. For $K>h$, spend all violations at
the last division to get $D=2K$ deterministically.

Conditional on the prefix, to tie a positive gap $D$ in the remaining
time requires a simple symmetric walk started at $D$ to hit zero in
at most $n$ moves. Fill missing signs by independent fair signs.
By reflection the chance of avoiding zero is bounded below by
$c\min(1,D/\sqrt n)$, and tends to one for $D/\sqrt n\to\infty$.
For instance the reflection difference is the mass of the central
interval $(-D,D]$ for the walk started at zero, with the corresponding
parity. This proves both lower assertions in §1.

## 6. Boundary of the result

The almost-everywhere destination theorem of [PR 264][one] allows
an intervention sufficiently late on the ordinary path. In contrast,
even an omniscient selection among all early alternatives here has
no effect after their common merger. With one violation a sublinear
number of early chances is insufficient on typical inputs. This
distinguishes *where* one spends a violation from how many are allowed.
Persistence in (2) is a finite adjusted-count statement. The first
unsupported extrapolation would be that each persistent alternative
changes the ultimate answer, or that the typical merger controls all
positive launches.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[timing]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Timing.md
[one]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/One.md

