# Repeated binomial randomness at count ties

**Proposed theorem.** This strengthens the order in [Uniform](../dual/UNIFORM.md)
by an elementary argument. It uses the same binary Haar experiment and
active intervals. Neither the affine pair theorem nor a subspace theorem
is needed.

Let $T(x)=(3^{x\bmod 2}x+(x\bmod2))/2$, take binary Haar $X$, and let
$p_t$ count odd steps before date $t$. For a nonzero ordinary integer $D$
put
$$
 \Delta_t=p_t(X+D)-p_t(X),\qquad
 K(D)=\lim_{t\to\infty}{\mathbb E}|\Delta_t|,\qquad
 L=\log_2(2+|D|).
$$
Write $J$ for the number of departures of $\Delta$ from zero over all
dates. Use natural logarithms except for the indicated base two. For
$$
      0<c<\frac1{2\log2},\qquad
      f_c(u)=\exp\big(c(\log\log(e^e+u))^2\big),
$$
and any $0<\epsilon<1/2$ we propose
$$
 \boxed{\qquad
     \Pr(J<f_c(L))\ll_{c,\epsilon} L^{-1/2+\epsilon},
     \qquad K(D)\ge(1-o(1)) f_c(L) .
 \qquad}                                                        \tag{1}
$$
The estimate grows faster than every fixed power of $\log L$.
It still falls short of the square root of $L$. It concerns a random
binary source, with no implication of descent at an individual launch.

The mechanism is recursive. After $H$ consecutive shared steps at a
count tie the new difference is $3^A m$ with $A$ binomial and $m$ fixed
odd. A long subsequent interval of inactivity confines $A$ to a small
part of each block of exponents at a corresponding scale. Many such
restrictions on **the same** $A$ are unlikely by deterministic counting.
So there are typically $\gg\log H$ disjoint windows containing activity.
If there are few departures, most of each preceding window must be spent
at a count tie, giving new long holds in which fresh binomial counts can
be used again.

## 1. Conditional laws and the active time

At a date with the same counts, the signed difference of the two
states is an ordinary integer. The two slopes on $X$ cancel, and the
dyadic rational remaining is binary integral. If the difference is
$d\ne0$, there are exactly $v_2(d)$ consecutive shared steps before
the next departure. Each shared step divides the difference by two
and multiplies it by one or three. Call these consecutive steps a
hold. When the difference is zero the count tie is permanent.

Given the bits up to any finite stopping date, each state separately
is Haar, since the slope in the unread quotient is odd. At a tie the
future parities in the first arm form a fresh sequence of fair bits.
In particular if the difference is $2^H m$ with $m$ odd, the $H$
shared steps leave difference $3^A m$ with
$A\sim\operatorname{Bin}(H,1/2)$.

Call a step active if it starts with nonzero gap or is a departure
from zero. Let $J_w,U_w$ count departures and active steps among the
first $w$ steps, starting with tied counts. The pair at this starting
date may have any integer difference. We use
$$
     K(D)=\mathbb E J,\qquad
     \Pr(J_w\le k,\ U_w>V)\ll k/\sqrt V
               \quad(k,V\ge1,\ w\le\infty).                   \tag{2}
$$
For the identity, the signs at a mixed step are fair, while the
decision to mix is predictable. The drift of the absolute gap is
one at a departure from zero and zero elsewhere. For the second
bound, [Uniform §2](../dual/UNIFORM.md) proves that the conditional
length of each excursion from zero has tail $O(1/\sqrt n)$ at $n$
by reflection of the embedded simple random walk and a valuation
bound on the waits. Thus each of the first $k$ lengths, set to zero
if never begun and truncated at $\lceil V\rceil$, has expectation
$O(\sqrt V)$. Their sum is at least $V$ on the event in (2), also
when the final excursion is incomplete.

## 2. What one window forces on the binomial count

Condition just before a hold of length $H\ge1$ with starting
difference $2^H m$, $m$ odd. Reset the dates so that date zero is the
**end** of the hold. The difference there is $3^A m$. Let $b$ be a
sufficiently large fixed integer, and take $R$ divisible by $8b$.
Put $S=R/b$. If there is no active step in $[S,R)$ then
$$
   3^{A+q}m+C\equiv0\pmod{2^R},
   \qquad 0\le q\le S,\quad C\text{ odd},\quad |C|\le3^S .       \tag{3}
$$
Indeed the counts agree at $S$, say at $q$. If the difference then
is $d_S$, the first $S$ steps give
$2^S d_S=3^{A+q}m+C$. Each intrinsic offset numerator is between zero
and $3^S-2^S$ by the affine recurrence. The difference $C$ is odd
because $m$ is odd. The inactive run requires divisibility of $d_S$
by $2^{R-S}$, including when it is zero.

Consider all nonnegative integer exponents $A$ admitting any $q,C$
as in (3) with the same $m$. In every block of $R/4$ consecutive
integers these $A$ have span at most $2S$. In fact for two possibilities
take $a=A+q\le a'=A'+q'$. Then
$$
     3^{a'-a}C-C'\equiv0\pmod{2^R},\qquad
     |3^{a'-a}C-C'|\le2\cdot3^{R/4+2S}<2^R .
$$
It follows that $C'=3^{a'-a}C$ and $a'-a\le S$ since $C\ne0$.
Hence $|A'-A|\le2S$. The comparison allows all possible intervening
paths and different values of the two entering counts.

## 3. Simultaneous restrictions on a single exponent

Fix
$$
                0<\gamma<\alpha<\beta<1/2 .
$$
Use all $M$ powers $R=(8b)^j$ in $[H^\alpha,H^\beta]$.
Then $M\asymp\log H$ for large $H$, and the padded windows
$$
                     [S/2,2R)
$$
are disjoint and end by $\lfloor\sqrt H\rfloor$. A window is missed
when there is no activity in $[S,R)$.

For any list of $l\ge1$ specified windows the probability all are
missed is at most $C_0(10/b)^l$ with an absolute $C_0$. To prove this,
use aligned blocks of length $R/4$ at each level from largest to
smallest, including an extra level just below the smallest one.
The blocks nest, with $8b$ children each. At any restricted level
the possible $A$ in a parent lie in a span of at most $2R/b$ by §2.
They therefore meet at most $66$ children of length $R/(32b)$.
At unrestricted levels keep all children. Thus the fraction in
every largest block is at most $(10/b)^l$.

For the binomial mass $p(k)$ extended by zero to all integers and the
largest block length $w\le\sqrt H$, we have
$$
       \sum_{\text{largest blocks }B} w\max_{k\in B}p(k)
          \le1+w\sum_{k\in\mathbb Z}|p(k+1)-p(k)|
          =1+2w\max_k p(k)\ll1 .
$$
This uses unimodality and the binomial point bound. It proves the
claimed probability bound. The union over lists gives
$$
    \Pr(\text{at least }M/4\text{ missed})
             \le C_0\,2^M(10/b)^{M/4}\ll H^{-\eta_1}             \tag{4}
$$
for some $\eta_1>0$, choosing $b$ large enough. There is no
independence assertion among the windows in this step.

## 4. Iteration after one hold

For any fixed $c<1/(2\log2)$ as in (1), choose $\gamma$ close enough
to $1/2$ that $2c\log(1/\gamma)<1$, and then choose $\alpha,\beta$
as in §3. Write $g(H)=a_0 f_c(H)$ with a small constant $0<a_0\le1$.
We claim that for **every** odd $m$ and integer $H\ge1$, conditional on
the history before a hold with difference $2^H m$, the probability
of fewer than $g(H)$ departures in the first $\lfloor\sqrt H\rfloor$
steps **after** the hold is bounded by
$$
                  1/8 \quad\text{and by}\quad C H^{-\eta}        \tag{5}
$$
with $\eta>0$. Both constants may depend on $c$. The first probability
bound is used inductively. The second records the decay achieved in
the induction.

Let $h=\lfloor H^\gamma\rfloor$, and suppose the first bound in (5)
is available at all smaller lengths. In each padded window, scan
$t\in[S/2,R)$ for the **first** tie with nonzero difference and
finite remaining hold length $v$ satisfying
$$
                     v\ge h,\qquad e=t+v\le R .                \tag{6}
$$
This is a stopping rule since $v$ is known at a tie. When found,
use the last $h$ shared steps of this hold as the child hold, and
count its departures in $[e,e+\lfloor\sqrt h\rfloor)$. This interval
lies within the padded window for large $H$. Mark a failure only if
a child is found and its count is below $g(h)$.

Conditionally at the beginning of the padded window, the failure
probability is at most $1/8$. Indeed the rule (6) can advance to
$e-h$ without reading the last $h$ shared bits, and at $e-h$ the
difference is $2^h$ times a known odd integer. Apply the induction
hypothesis there. Each failure is determined by the end of its
padded window. Consequently for their total $B$,
$$
                 \Pr(B\ge M/4)\le 2^{-M/4}(9/8)^M
                              \ll H^{-\eta_2}                   \tag{7}
$$
for some $\eta_2>0$, by iterating the bound on the conditional
expectation of two to the power of a failure indicator. We use
no conditioning here on the missed-window list from §3.

For $w=\lfloor\sqrt H\rfloor$ the event that $J_w<g(H)$ but
$U_w>H^\alpha/(8b)$ costs $O(f_c(H)H^{-\alpha/2})$ by (2).
Suppose $J_w<g(H)$ without this active-time exception. In any window
that is not missed, $[S/2,S)$ has at least $3H^\alpha/(8b)$ inactive
steps. There are at most $J_w+1$ inactive runs in this interval.
Since $(f_c(H)+1)h=o(H^\alpha)$, some run has length at least $h$.
It must terminate by $R$ because there is activity in $[S,R)$.
Thus (6) finds a child.

Outside (4), (7) and the active-time exception, there are therefore
at least $M/2$ successful children if $J_w<g(H)$. Their disjoint
intervals give
$$
       J_w\ge(M/2)g(h)\ge g(H),
       \qquad
       \frac{f_c(H)}{f_c(h)}
                 =(\log H)^{2c\log(1/\gamma)+o(1)}=o(M).
$$
This contradiction bounds the failure probability in (5) by
$O(H^{-\eta})$ with some $\eta>0$, uniformly in $a_0\le1$.
Choose $H_0$ so large that all estimates apply and this is at most
$1/8$ for $H>H_0$. Then decrease $a_0$ to make $g(H)\le1$ through
$H_0$. At least one departure at post-hold date zero is certain.
This proves (5) by strong induction.

## 5. From the first merger to the original displacement

Fix $c$ from (1), and use (5) with an exponent $c'$ strictly between
$c$ and $1/(2\log2)$. Set $H=\lfloor L^{1-\epsilon}\rfloor$.
On $J<f_c(L)$ an active total $U_\infty>H$ costs
$$
                       O(f_c(L)/\sqrt H)\ll L^{-1/2+\epsilon}.   \tag{8}
$$
If $J$ is finite, almost surely there is a finite first merger in
both count and value at a date $T_*$, since every excursion is finite
almost surely and any nonzero difference at a tie has finite valuation.
At such a merger the two words have equal odd count. A word of length
$n$ has intrinsic correction divided by its slope in $[0,2^n)$, by
summing the terms $u_j 2^j/3^{p_{j+1}}$ over its steps. Hence
$|D|\le2^{T_*}$, in particular $T_*\ge L/2$ for large $L$.

Before that merger, consider every hold of length $v\ge2H$. With
probability of exception at most $O((f_c(L)+1)e^{-c_1 H})$ on the
event under consideration, each such hold has at least $v/4$ odd
steps. Indeed the lengths are known at their starts, so use the
binomial tail at each of the first $\lceil f_c(L)\rceil+1$ holds
before a merger, allowing any holds that never begin.

If $e$ is the end of such a hold, the magnitude of the new integer
difference is at least $3^{v/4}$. Apply the same normalized correction
bound to the remaining words from this tie to first merger:
$$
                     3^{v/4}\le2^{T_*-e},\qquad v\le3(T_*-e).
                                                                    \tag{9}
$$
Thus for **any fixed** $r$, on $J<f_c(L)$ and $U_\infty\le H$ with
the stated binomial exceptions removed, there must be at least $r$
holds of length $\ge2H$ for large $L$. If there were fewer, all
other dates before merger would total at most
$H+2H(f_c(L)+1)$. Read the timeline backward. Each long hold can
multiply the suffix length accumulated so far by at most four by
(9). This would give
$T_*\le4^r(H+2H(f_c(L)+1))=o(L)$.

Select the first $r$ such long holds and use the last $H$ steps of
each. The start of each selected portion can be detected from its
past. Each test window of length $\lfloor\sqrt H\rfloor$ after a
selected hold ends before the last $H$ steps of the next one begin,
even if those windows reach into the next hold. By (5) and iterated
conditioning, the probability all $r$ portions exist and all tests
fail is at most $(C H^{-\eta})^r$. But
$a_0 f_{c'}(H)>f_c(L)$ for large $L$, so $J<f_c(L)$ entails failure
of every test that exists. Taking $r$ sufficiently large, (8) and
the binomial error now give (1) by (2).

The repeated restrictions in §3 use ordinary sizes and binary
congruences simultaneously. A single attractive congruence can
allow another long shared run. The estimate comes from imposing
many different precisions on the exponent and repeating with
new, predictably located sources of randomness.
