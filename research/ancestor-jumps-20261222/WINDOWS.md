# Localizing competitors at the two ends

**PROPOSED.** This is the tightness argument for [Jump sizes](SIZES.md).
Lengths of incoming histories can be arbitrarily large. The long side
of the following estimate uses the negative drift *in height along a
conditioned past*, in the precise form of [Walk (6)](WALK.md).
The short side adapts [PR 248, Profile §4][profile].

Fix a candidate score $s>0$ and an integer $g\ge0$. Look at histories
with
$$
                    C\le s,\qquad \sigma(u_n)=s-g.                \tag{1}
$$
Thus all prefixes of $u_n$ have score at least $-g$, and the past
before this word is under $\bar\nu_g$. A rival will mean an eligible
positive word of length $m$ and score $h\ge s$, including score ties.

## 1. Localization lemma

For fixed $G,A$ and $0\le g\le G$, $0<s\le A$, the $\nu$ mass in
(1) having any rival outside
$$
                m\le D\quad\text{or}\quad |m-n|\le D             \tag{2}
$$
is $o_D(1)L_n$ uniformly in $n$. Here $o_D(1)$ tends to zero as
$D\to\infty$. We first make two restrictions at arbitrarily small cost
in units of $L_n$.

* Require $R(u_n)\le K$ for a large fixed $K$. The bound (7) of
  [Walk](WALK.md) applies with a constant depending on $G,A$, by
  shifting the start to $g$ and the end to $s$ and using the weak
  version of (1) there. The bound for the sum is
  $O_G((1+s)L_n)$, since shifting contributes a factor $3^g$.
  Multiply by $\bar U^+(g)$ and use Markov.
* For the older past require $B_\infty\le K$ and, for all $d>D$,
  its last $d$ letters $a$ to satisfy $\sigma(a)\le-d^{1/10}$.
  The loss is arbitrarily small on increasing $K,D$ by integrability
  and the bound
  $O_G(\sum_{d>D}(1+d^{1/10})^3L_d)=o_D(1)$ from Walk (6).
  Independently the allowed $u_n$ have mass $O_G((1+s)L_n)$.

In particular $B(u_m)\le 2K3^s$ for every $m$, by concatenation and
nonnegativity. All ensuing estimates first fix $K$.

### Shorter arrivals

For $m\le n$ write $u_n=z u_m$ and $d=|z|=n-m$. Fix the older past
before $u_n$, the word $z$ and a rival $v$ of length $m$.
The count of $u_m$ is determined. By [Matching (1)](MATCH.md) and
$B(u_m)\le K3^s$ there are at most $1+K$ choices. Moreover
$$
             P(u_n)=P(z)P(v)\rho^{h-s+g+\sigma(z)}.
$$
Sum over the possible $z$ using the weak ballot bound with initial
height $g$ and final height $g+\sigma(z)\ge0$, weighted by
$\rho^{g+\sigma(z)}$. This costs $O_G(L_d)$.
Put $W_m(s)=\sum_{v\ {\rm positive},\ |v|=m,\ \sigma(v)\ge s}
P(v)\rho^{\sigma(v)-s}$. By (1) of Walk,
$W_m(s)\ll(1+s)L_m$. Thus the cost is
$$
                   O_G((1+K)L_{n-m} W_m(s)).                    \tag{3}
$$
For $D<m<n-D$ summing gives $O_{G,K}((1+s)L_n/\sqrt D)$.
For later use note a refinement. If $g=0$ and $u_n$ starts with
$r$ ones followed by a positive word, and $n-m\ge r$, then in (3)
we may replace $L_{n-m}$ by
$$
                       p^r\rho^{(1-p)r}L_{n-m-r}.               \tag{4}
$$
Indeed the remaining part of $z$ is positive or empty and the initial
ones give exactly these two weights.

### Longer arrivals

For $m=n+d$, $d>D$, write $u_m=a u_n$ with $\sigma(a)=z\le-d^{1/10}$.
Fix $z$, the past before $a$, and the rival $v$. Now use the spacing
bound for the **entire** $u_m$, at its determined count. There are
at most $1+2K$ choices, since $h\ge s$. Each has weight
$P(v)\rho^{h-s+g-z}$. The past before $a$ has mass at most
$\bar U^+(g-z)\ll1+g-z$. This gives
$$
 O\left((1+2K)W_{n+d}(s)
               \sum_{z\le-d^{1/10}} (1+g-z)\rho^{g-z}\right),    \tag{5}
$$
where $z$ runs on a unit grid. The parenthesized grid sum decays
stretched exponentially in $d$, and $L_{n+d}\le L_n$.
This proves the lemma. In particular an infinite incoming clock was
not replaced by a clock proportional to $n$.

## 2. A positive mass of winners near any large date

There exist fixed $D$ and $c>0$ such that for every sufficiently large
$n$,
$$
                         \sum_{|m-n|\le D} J_m\ge c L_n.          \tag{6}
$$
The main issue is the possibility of a very short rival. We arrange
an initial reserve as in [Profile §6][profile], now with an independent
conditioned past.

Take $r$ fixed and $N=n-r$ large. Use $u_n=1^r b$, with $b$ positive
of count $\lceil pN\rceil$, and older past under $\eta=\bar\nu_0$.
Then $C=s=\sigma(u_n)=(1-p)r+\lceil pN\rceil-pN$ and $g=0$.
By (2) of Walk, or rotation, the $b$ have mass at least $c_0 L_N$
for an absolute $c_0>0$. By (7) there we can retain at least half
with $R(b)\le K_0$ for fixed $K_0$ independent of $r$. Then
$R(u_n)\le1+K_0$. No restriction on the older past beyond $\eta$
is needed for (3).

Any rival of length $m\le n/2$ costs in total at most
$$
 C(1+K_0)(1+s)p^r\rho^{(1-p)r} L_N
$$
by (3)–(4), since $n/2\le N$ for large $n$ and the convolution of two
$L$ sequences is $O(L_N)$. Fix $r$ so large this is smaller than
$c_0 p^r L_N/4$. With this $r$ fixed choose $D$ from §1 to remove
the other rivals outside $|m-n|\le D$ at cost at most
$c_0 p^r L_N/8$. There remains mass $\gg_r L_n$ on which the winning
length lies in that window. Using [Matching (6)](MATCH.md) at each
of its finitely many lengths, we can bound the winning score by a
fixed constant at a further loss smaller than half this mass.
Here one must justify a tail bound for **unweighted** mass, since (6)
of Matching by itself has a growing factor $1+s$. At $|m-n|\le D$
we have $\sigma(u_m)\le C\le (1-p)r+1$. A winning score $h$ thus
requires a count difference at least $h-(1-p)r-1$. In the summation
in Matching §3 one may keep $\rho^{g/2}$ outside throughout, since
all the summability statements there hold also for $\sqrt\rho$.
The resulting bound is exponentially summable in $h$. The retained
weight $\rho^M$ is now bounded below by a positive constant, proving
(6).

[profile]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PROFILE.md
