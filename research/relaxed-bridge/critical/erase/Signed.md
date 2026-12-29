# A common lower bound on simultaneous ordinary mergers

**Explore · PROPOSED.** Ordinary Collatz remains open. This is a
barrier to proofs using finite families of positive affine tests.
The argument uses the elementary first-crossing count of
[Kraft](../../eliminate/Kraft.md) and the short-fall argument of
[AllClocks](../../eliminate/AllClocks.md), restated here.
See [Tables](Tables.md) for the consequence even for strict decreases
with no prescribed fractional saving.

Use the shortcut $T(2v)=v$, $T(2v+1)=3v+2$. At date $j$ from $x$
a **donor** is any positive $m$ with $T^L m=T^j x$ for some $L\ge0$.

## 1. All slopes at once

Fix a positive integer $U$ and an integer $s$. Sample $n$ uniformly on
$$
       X\le n<2X,\qquad n\equiv s\pmod {2^B},
       \qquad 1\le B\le (\log_2 X)/300 .
$$
Take **all** launches
$$
         x=a(n-s)-u,\qquad 1\le a\le X^{1/300},\quad 1\le u\le U
                                                               \tag{1}
$$
with integer parameters. All are positive for large $X$. Uniformly
in this range of $B$, for fixed $0<\varepsilon\le1$,
$$
 \Pr\{\exists x\text{ in (1)},\ 0\le j\le B,\
             \text{donor }m\text{ with }m<\varepsilon n\}
          \ \ll_U\ \varepsilon^2+o_{X\to\infty}(1).              \tag{2}
$$
There is no restriction on $L$. The little-oh can depend on
$s,U,\varepsilon$. No uniformity in $U$ or effective computation
of the implicit constant is claimed.

For any fixed finite collection of forms $a_i n+b_i$ with positive
integer slopes and integer offsets, choose $s$ sufficiently negative
and $U$ sufficiently large to include all forms in (1). In particular
for small enough $\varepsilon>0$ a positive fraction within the
progression simultaneously resist all such donors. For
$B=\lfloor(\log_2 X)/300\rfloor$ this gives $\gg X^{299/300}$
examples in every large octave.

## 2. A signed estimate without a list of cycles

Write $S(v)=-T(-v)$ on positive magnitudes, so odd steps send
$v$ to $(3v-1)/2$. Write $q_j(v)$ for the number of odd departures
in $j$ signed steps and
$$
 D_j(v)=\prod_{0\le i<j,\ S^iv\ {\rm odd}}
                 (1-1/(3S^iv)),\qquad
 S^j v=vD_j(v)3^{q_j(v)}2^{-j}.
$$
For fixed $u\ge1$ there is a constant $c_u>0$ such that whenever
$$
       S^i d=S^j u,\qquad p=q_i(d)\le q=q_j(u),
$$
one has
$$
          \alpha=2^{i-j}3^{q-p}
               =\frac{dD_i(d)}{uD_j(u)}\ge c_u d.               \tag{3}
$$
When $p=q$ the ratio $\alpha$ is unique for the pair $d,u$.

First observe a uniform positive lower bound on $D_i(d)$ when the
departed states are distinct. For one signed orbit the number of
distinct states in $[2^k,2^{k+1})$ is $O(2^{(1-\eta)k})$ for
absolute $\eta>0$. Indeed both signs of the shortcut have uniform
length-$k$ parity words on every full block of $2^k$ consecutive
integers. Lifting a prefix by $2^l$ changes its $l$-step output by
an odd number. Thus at most $2^k e^{-k/50}$ elements of the octave
have more than $3k/5$ odd bits, by the binomial bound. The others
have $k$-step images at most $2\cdot3^{3k/5}$, with $3^{3/5}<2$.
On a nonrepeating orbit these images are distinct. On an eventually
periodic one the images from the cycle are distinct, as are those
from preperiodic states more than $k$ steps from it. At most $k$
further states occur. This proves the asserted bound and hence a
uniform bound for the sum of reciprocals over distinct states.
Since $-\log(1-1/(3v))\le 1/(2v)$, the product lower bound follows.

If $S^i d$ lies outside a cycle this already proves (3).
Otherwise the cycle is fixed by $u$. Let $\lambda\in(0,1)$ be its
product $D$ per lap and $p_0\ge1$ its number of odd steps.
Removing complete laps gives $D_i(d)\gg\lambda^{p/p_0}$ by the
distinct-state argument. On the $u$ side,
$D_j(u)\ll_u\lambda^{q/p_0}$ since the initial transient is fixed
and there is at most one residual lap. This proves (3), including
the case of a fixed point of $S$.

For uniqueness at $p=q$, continue both paths to the next odd
state, possibly already the shared endpoint. This gives equal
states at the same odd index, counting from zero. From that
index onward, times of corresponding odd states have a fixed
difference $i-j$. Any second meeting with the same number of
odd inputs on both sides therefore has the same time difference,
by comparing at a sufficiently late common odd index.

## 3. Peeling at equal odd count

Any earlier meeting extends to $B$ by following $T$ on both
sides. Write $Q=q_B(u)$, $z=S^B u$ and
$$
                Y=T^B x=3^Q a(n-s)/2^B-z .
$$
This holds because the signed input $-u$ shadows the whole
parity word. From $Y$ follow a specified inverse path of length
$L$ to $m$, using the two maps $v\mapsto 2v$ and $v\mapsto(2v-1)/3$,
the latter only when integral. Undo the same steps on $-z$ up to
the first $Q$ inverse odd steps, or to the end if fewer occur.
Use the empty path when $Q=0$. All steps so far are legal on the
negative input, because at every inverse odd step the difference
still contains a factor of three. The signed result is $-d$ for
a positive integer $d$. If $i$ steps have been undone, $p$ of them
odd, the ordinary value is
$$
              Z=\alpha a(n-s)-d,\qquad
              \alpha=2^{i-B}3^{Q-p}\ge c_u d .                 \tag{4}
$$
In particular $Z\ge\alpha a n/2$ for all large $X$. Let
$c=\min_{1\le u\le U}c_u$ and take $\varepsilon<c/4$, which
suffices for (2) by increasing the implied constant. Then $Z$
cannot yet be the proposed small donor. If the path has one,
we have $p=Q$ and $\alpha=2^{i-B}$ is fixed by $d,u$ independently
of the path, including the choice of date.

## 4. The inverse words to count

We handle $L< H=\lfloor(3/5)\log_2 X\rfloor$ first.
Continuing the inverse path from $Z$, a first crossing below
$\varepsilon n$ ends with an inverse odd step. Group every such
step with its preceding inverse even steps into the letter
$v\mapsto(2^h v-1)/3$, $h\ge1$. Until the first crossing each
letter costs a factor at least $(2^h/3)(1-1/(2\varepsilon X))$.
Thus for a prefix with $l\le H$ letters of total length $A$,
$$
         2^A3^{-l} \le
         \frac{2\varepsilon}{\alpha a}
           (1-1/(2\varepsilon X))^{-H}
          \le \frac{4\varepsilon}{\alpha a}=:w<1 .             \tag{5}
$$
Keep only the first prefix satisfying the last threshold $w$.
For fixed $d,u,a$ the retained words are prefix-free.

Integrality forces $Z$ into a single residue modulo $3^l$ by
clearing denominators. Since $n=s+2^B t$, (4) is
$Z=2^i a t-d$, so each prescribed word costs probability at most
$$
                 3^{v_3(a)-l}+O(1/J),\qquad J=X/2^B.
$$
If (4) also has earlier path restrictions we discard them.
Give a letter $h$ probability $3\cdot4^{-h}$. Under (5),
$3^{-l}$ is at most $w^2$ times the word probability, so the
prefix-free bound costs at most $3^{v_3(a)}w^2$ altogether,
apart from the sampling errors. Summing over all $d,a$ and the
finite set of $u$ gives $O_U(\varepsilon^2)$ by (3) and
$$
           \sum_{a\ge1}3^{v_3(a)}/a^2<\infty.
$$
For the errors use $r=3/8$ and $\gamma=\log_2 3$. The number
of considered words at depth $l$ is at most
$$
       w^{-\log_2 r}
          \left(\frac{r^{1-\gamma}}{1-r}\right)^l,
$$
by summing $r^A$ over all words and using $A\le l\gamma+\log_2 w$.
The base is below $57/20$ as in [Kraft §3](../../eliminate/Kraft.md),
and $-\log_2 r>1$, so the errors sum to
$O_U((57/20)^H/J)=o(1)$.

## 5. Long histories

Here is the short-fall argument from
[AllClocks](../../eliminate/AllClocks.md). All $Y$ in (1) are at
most $Z_*=100X^{1.006}$ since $a\le X^{1/300}$ and
$(3/2)^B\le X^{0.002}$. Put $R=\lfloor X^{0.98}\rfloor$.
Of the integers up to $Z_*$, only $O(X^{0.989})$ fail to reach
$[1,R]$ within $H$ ordinary shortcuts. Up to $2X$ the count
is $O(X^{0.983})$. Indeed the exceptional parity fraction with
more than $3H/5$ odd steps is at most $e^{-H/50}$ on full blocks
of $2^H$ starts, and one remaining block is negligible. Every
other start avoiding the low interval would end at most at
$Z_*3^{3H/5}2^{-H}\exp(H/(3R))=o(R)$.

Take as seeds all integers up to $R$ and the $O(X^{0.983})$
exceptions up to $2X$. Every point reached from $m\le2X$
at time at least $H$ lies in the forward union of their orbits.
Cut each seed path just before its next positive-time visit to
$[1,R]$, allowing an infinite segment. The union is still
covered since every new low state is a seed. Each segment has
at most $H$ points above $R$ within $H$ steps of its next low
visit. Counting the other points below $Z_*$ by the first
exceptional estimate bounds the size of this union below $Z_*$
by $O(X^{0.989})$. For each $a,u$ the map $n\mapsto Y$ is
injective on the progression. Thus all $L\ge H$ together cost
$O_U(X^{0.989+1/300}/J)=o(1)$. This proves (2).

## 6. All comparable donors lie on a finite list

There is a stronger conclusion for (1). Fix $C>0$ and $\delta>0$.
There is a finite list $\mathcal L$ of rational affine functions
with strictly positive slopes such that, for all sufficiently
large $X$ and the same uniform range of $B$, with probability
at least $1-\delta$ **every donor $m\le Cn$ at every date**
$0\le j\le B$ for **every launch** (1) equals $f(n)$ for some
$f\in\mathcal L$. The list can depend on $U,s,C,\delta$.
The functions on it can recur at many dates. We do not assert
that every listed function gives an integral donor.

As before it suffices to work at $B$. Choose a shortest inverse
path to each donor, so all its states are distinct. Section 5
discards $L\ge H$ with probability $o(1)$, using the exceptional
starts up to $2CX$ in place of $2X$ with only constant changes.

For an inverse path ending at (4), $\alpha a\le 2C$ and
$\alpha\ge c d$. Thus $a,d$ lie in a finite set. For each $u,d$
only finitely many such $\alpha$ in (3) are possible.
On an escaping signed orbit the shared states are nonrepeating,
so time and odd-count differences are fixed on the shared tail.
In the eventually periodic case the same holds before cycle
entry. On the cycle, the proof of (3) gives
$\alpha\gg_u d\lambda^{(p-Q)/p_0}$. Hence $Q-p$ is bounded.
Then $i-B$ also has bounded absolute value. This proves the
finite-list assertion for these paths.

For a path continuing beyond (4), $p=Q$ and $\alpha$ is unique
for the pair $d,u$. Group the remaining steps into $l$ inverse
odd letters as above, then $v$ final doublings. If $A$ is the
sum of the letters' lengths, forward expansion from $m$ gives
$$
 \frac{2^{A+v}}{3^l}
       =\frac mZ\prod_{\substack{0\le t<A+v\\T^tm\ {\rm odd}}}
                  \left(1+\frac1{3T^t m}\right)
       \le \frac{C'}{ad}.                                      \tag{6}
$$
Indeed the distinct-state reciprocal sum in §2 applies also
to the positive shortcut. For that count the $k$-step image
bound becomes $2\cdot3^{3k/5}+(3/2)^k$ since each additive
correction is at most $1/2$ before subsequent multipliers at
most $3/2$. Thus $C'$ is fixed by $U,C$. The case $l=0$ allows
only bounded $a,d,v$ and is already a finite list.

For $l\ge1$ count the words satisfying $2^A3^{-l}\le C'/(ad)$
without counting $v$, which has no effect on integrality.
By the last estimate in §4 their number at depth $l$ for
each $a,d,u$ is
$$
           O_{U,C}\big((ad)^{-\xi}(57/20)^l\big),
           \qquad \xi=-\log_2(3/8)>1 .
$$
All sampling errors still sum to $o(1)$. The main probability
is bounded by a constant times the convergent sum
$$
    \sum_{a,d,l\ge1}3^{v_3(a)}(ad)^{-\xi}(19/20)^l.
$$
For the $a$-sum split $a=3^j b$ with $3\nmid b$, giving a
geometric factor $3^{(1-\xi)j}$. Discard everything outside
a fixed finite box at cost less than $\delta/2$. Within that
box (6) bounds $A,v$, so composing (4) with the remaining
inverse operations gives just finitely many affine functions.
This proves the assertion.
