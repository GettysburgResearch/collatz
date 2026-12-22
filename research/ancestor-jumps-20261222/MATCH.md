# Matching a competing word to an infinite past

**PROPOSED.** Use [Walk](WALK.md) throughout. The alignment and
predictable mismatch idea comes from [PR 248, Ancestors §§2–4][align].
Here the input is the competing word, and the other arm includes an
infinite ternary past. A bound on the translation at the *first*
fusion will let us sum over translations without any length loss.

## 1. The best attainable score exists

For $\nu$-almost every history let $Y=\lim_{m\to\infty} F_{u_m}(0)$
in $\mathbb Z_3$. Each further extension agrees modulo $3^{q(u_m)}$,
and the exponent tends to infinity. A word $v$ is eligible if
$Y\in F_v(\mathbb Z_3)$, equivalently
$2^{|v|}Y\equiv D(v)\pmod{3^{q(v)}}$. Every suffix is eligible.
Dropping a negative-score prefix preserves eligibility and increases
score. By dropping through the minimum one obtains a positive word,
possibly empty. Set
$$
                M=\sup\{\sigma(v):v\text{ eligible}\}\ge C.
$$

Here is the spacing estimate used several times below. Fix $v$ of
length $m$, count $b$, score $s$, and the older past before $u_m$,
with ternary endpoint $Z$. For eligible $v$ and a fixed count $a$ of
$u_m=u$, we have
$$
                 D(u)\equiv D(v)-3^a Z\pmod {3^b}.               \tag{1}
$$
At fixed count the integers $D(u)$ are distinct by the binary valuation
at the first differing letter. If $B(u)\le K$ there are at most
$1+K3^{-s}$ choices. This bound uses the **whole** older past in (1),
also when $a<b$.

Restrict to $C\le h$ and $B_\infty\le K$ for fixed $h,K\ge0$.
At count $a$ put $z=a-pm\le h$. The older past has mass at most
$\bar U^+(h-z)\ll1+h-z$. Each $u$ weighs $P(v)\rho^{s-z}$.
For positive $v$ sum (1) first over $a$, using
$\sum_{z\le h}(1+h-z)\rho^{h-z}\ll1$ on the unit grid, then over $v$
by [Walk (1)](WALK.md). This bounds the integral of the number of
eligible positive words of length $m$ by $O_{h,K}(L_m)$.
Consequently almost surely there are only finitely many eligible
positive words in total, by exhaustion and summability. The maximum
$M$ exists. All maximizers are positive since a negative prefix would
improve the score. Irrationality forces a common length and count.
Select the one of greatest $D$ among ties and denote its length by $I$.
The specific tie rule will be used for counting only.

## 2. Equal-length matches and their first fusion

Fix $m\ge1$ and a positive eligible $v$ of length $m$ with
$s=\sigma(v)\ge C$. It need not be the winner. Write $u=u_m$,
$g=q(v)-q(u)\ge0$. If $Y=F_v(V)=F_u(Z)$, then
$$
 Z=3^g V+c,\qquad c=3^gR(v)-R(u)\in\mathbb Z,\qquad
                         Z\equiv c\pmod {3^g}.                    \tag{2}
$$
Indeed $c$ is both ternary integral and in $\mathbb Z[1/3]$.
The older past has ceiling $g$ because $s-\sigma(u)=g$.
Moreover for any prefix of $u$ its score is at least $-g$, since
the complementary suffix has score at most $s$.

Read letters of $v$ as fresh bits $f_i$. For fixed $(g,c)$ the bits
$e_i$ of $u$ are uniquely forced. Start $(K_0,c_0)=(g,c)$ and use
$$
 e_i\equiv f_i+c_i\pmod2,\quad K_{i+1}=K_i+e_i-f_i,\quad
 c_{i+1}=(3^{e_i}c_i+e_i-3^{K_{i+1}}f_i)/2 .                    \tag{3}
$$
Reduction modulo two is valid in $\mathbb Z[1/3]$. To see necessity,
the relation of the two coordinates evolves by the last two equations
under the branch maps. At any date the remaining tails give
$c_i=3^{K_i}R(v_{\rm tail})-R(u_{\rm tail})$, using the remaining count
difference, so the numerator has to be even. Conversely the first
time $j$ at which $(K_j,c_j)=(0,0)$, called fusion, makes the two
coordinates identical and forces every later letter to agree. With
(2)'s congruence this suffices for eligibility after appending any
common tail. In an actual match fusion occurs by $m$. At first fusion
$$
 c=3^g R(v_{<j})-R(u_{<j}),\qquad |c|\le j\,3^g.               \tag{4}
$$
This uses positivity of $v$ and the lower bound $-g$ on the prefixes
of $u$. Conversely for fixed $u,g,c$ the other word is unique by
the same parity recursion.

### A summable bound for late fusion

For $j$ large, $0\le g\le j^{1/8}$ and $|c|\le j3^g$,
under independent $P$ letters of $v$,
$$
               P(\text{first fusion at }j)\ll e^{-c_* j^{1/4}}   \tag{5}
$$
for some $c_*>0$ independent of the parameters. Here are details
since bounding a first fusion is stronger than estimating a final
coincidence after earlier fusion.

A mismatch is predictable before seeing $f_i$. At such dates $K$ jumps
up with probability $1-p$ and down with probability $p$. For sufficiently
small fixed positive $\tau,\epsilon$ the process
$\exp(\tau(K_i-g)+\epsilon N_i)$, with $N_i$ the number of mismatches,
is a supermartingale. At $K_j=0$, the case $N_j\ge j^{1/4}$ costs at
most $\exp(\tau g-\epsilon j^{1/4})$. By Hoeffding and a union bound
we may discard any prefix deviation of $v$ exceeding $j^{2/3}$ in
absolute value, at cost $O(j e^{-c_1 j^{1/3}})$.

On the rest, every prefix score of $u$ is $O(j^{2/3})$ in absolute
value as well. At a visit with $K_i=0$, $c_i$ is an integer for a
successful match by the remaining-tail formula through $j$. Its
absolute value is at most $\exp(O(j^{2/3}))$, by the prefix identity
$$
       c_i=3^{\sigma(u_{<i})}
                      (c+R(u_{<i})-3^g R(v_{<i})).
$$
Before fusion it is nonzero. Consecutive agreements divide out a factor
of two per date, multiplying by an odd number, so such a run at zero
lasts only $O(j^{2/3})$ letters.

At a nonzero $K_i$, conditional on the past, agreement for $r$ letters
forces the binary residue $x$ for the next $r$ letters of $v$ to solve
$(3^{K_i}-1)x\equiv -c_i\pmod{2^r}$. Indeed the branch maps on the two
binary inputs $x,3^{K_i}x+c_i$ generate (3), and equal parity words
give the same binary residue by the parity bijection. There are at most
$2^{v_2(3^{K_i}-1)}\le4|K_i|$ solutions, by factoring powers of three
(the same valuation for the absolute exponent). Each word has
probability at most $p^r$. Union over the $j$ possible starts with
$0<|K_i|\le g+j$ and take $r=\lceil j^{2/3}\rceil$.
With these long runs excluded, at most $1+j^{1/4}$ agreement runs and
$j^{1/4}$ mismatches cannot fill $j$ dates for large $j$. This proves (5).

## 3. Cost of all matches above the true suffix ceiling

For each possible $s>0$ at length $m$, integrate over $\nu$ the number
of positive eligible words at that score with $s\ge C$. The result is
$$
                  \ll (1+s)L_m.                                 \tag{6}
$$
If restricted to $g>J$ or first fusion $j>J$, the right side gains
a factor $\epsilon_J\to0$ uniform in $s,m$.

To verify this, fix $g,j$ and the older past of ceiling at most $g$.
There are at most $2j+1$ translations from (2),(4) for that past.
Each candidate $v$ generates at most one $u$ and its weight is
$P(u)=\rho^g P(v)$. Integrating the past costs at most
$\bar U^+(g)\ll1+g$. For $g>j^{1/8}$ use the positive word bound
$O((1+s)L_m)$ directly. The factors
$(1+g)(2j+1)\rho^g$ are summable on this region.
For smaller $g$ use (5) on the first $j$ letters. When $j\le m/2$,
completion to a positive word of score $s$ costs
$O((1+j)(1+s)L_m)$ by [Walk (1)](WALK.md).
For $j>m/2$ the trivial completion bound costs at most
$O((1+j)^{3/2}(1+s)L_m)$. These estimates are summable in both indices
after dividing by $(1+s)L_m$, adjusting constants for bounded $j$.
This proves the uniform tails.

In particular if $J_m$ denotes the **weighted** winning mass, then
$$
             J_m:=\int_{\{I=m\}}\rho^M\,d\nu\ll L_m.             \tag{7}
$$
The same upper bound for $m=0$ follows from $\eta$ having mass one.
For $m>0$ the portion with $M>A$ is
$O((1+A)\rho^A L_m)$. These are statements under the history measure.
Ordinary launch counts require the separate transfer in the [guide](README.md).

[align]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/ANCESTORS.md
