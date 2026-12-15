# Record cones with a ceiling, and a two-sided estimate for each tree

**Proposed theorem using the record count.** Use the height graph
of [EXIT](EXIT.md) on $1\le x<Y$, with $Y\ge3$. A record of
$D_j=22j-35Q_j$ means a strict new maximum, including date zero.
Put
$$
 A_u=\{x:T^t x=u\text{ at a record }t\},\qquad
 N_Y(u)=\#\{x\in A_u:T^j x<Y\text{ for }0\le j\le t\}
$$
for $3\le u<Y$. We use the unique record arrival at $u$.
All logarithms are natural.

* For every ternary unit $u$ one has $N_Y(u)\asymp Y/u$ with
  **absolute** constants. Thus an arbitrary unit target can collect
  this many sources by paths staying below the cutoff, even when
  $u$ moves.
* For every component $H$ we have
  $$
             \frac{1}{\min H}\ll \frac{|H|}{Y}
                              \ll (\min H)^{-\kappa},             \tag{1}
  $$
  with $\kappa=1-H_2(22/35)$ as in EXIT. More precisely if
  $1\notin H$, define $E_H$ to consist of all $u\in H$ with
  $D_i(u)\le0$ through the exit from the graph, or forever when
  there is no exit. Then
  $$
      |H|=\sum_{u\in E_H} N_Y(u),\qquad
      \boxed{\displaystyle\quad \frac{|H|}{Y}\asymp
                           \sum_{u\in E_H}\frac1u.\quad}          \tag{2}
  $$
* Every simple forward path $P$ in $H$ obeys
  $$
                      \sum_{x\in P}\frac1x\ll |H|/Y.             \tag{3}
  $$
  In particular a path with substantial log correction forces a
  large component **at the current cutoff**. This also applies to a
  path that eventually comes back down from an arbitrarily high
  excursion.

To force the second largest component to be sublinear it suffices
to bound all the nonstandard root sums in (2) by $o(1)$ on one
unbounded sequence of heights. This remains open. The terms
with $u>B$ are uniformly $O(B^{-\kappa})$ for each component by
the argument of EXIT §1, using the first hit of a cyclic target in
a cyclic component. The new issue in (2) is the matching lower
bound inside the height graph.

## 1. Record geometry and assumptions

Use [PR 231, RECORD_CONES (3), §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its signed trit dependencies. We use only the count bounds
for $u\ge3$
$$
   \#(A_u\cap[1,X])\ll X/u,\qquad
   \#(A_u\cap[1,X])\gg X/u\quad (3\nmid u,\ X\ge C u).         \tag{4}
$$
The paths counted here need not stay below $X$. At date $t$, grade
$q=Q_t$, write $L=2^t/3^q$, $\gamma=\log2-(22/35)\log3>0$.
The elementary geometry is
$$
          L\ge e^{\gamma t},\qquad
      c_* uL\le x\le uL,\qquad uL-C_0L\le x,                  \tag{5}
$$
with absolute $c_*>0$, $C_0=1/(2(1-e^{-\gamma}))$.
Indeed every nonempty suffix of a record has odd fraction below
$22/35$. Summing the affine offsets gives the last inequality.
A record path ending at $u\ge3$ is simple. A repetition would put
a full cycle at its end with positive net $D$. This is impossible
as every nonstandard cycle is above 200 by direct iteration and
$(3+1/200)^{22}<2^{35}$. This also gives uniqueness of the record
arrival. Simple-path packing as in [LINEAR](LINEAR.md) bounds the
product of the factors $3v/(3v+1)$ at odd departures below by
$c_*$, giving the other lower bound. All suffixes are themselves
record paths to $u$.

## 2. A large-deviation bound at every intermediate date

Uniformly in $u\ge3$, $X>0$ and $i\ge1$, for any fixed $\epsilon>0$
one has
$$
 \#\{x\le X:x\in A_u,\ t\ge i,\ |Q_i-i/2|>\epsilon i\}
                      \ll_\epsilon (X/u)e^{-c_\epsilon i}.        \tag{6}
$$
In particular **there is no factor logarithmic in $X/u$**. First we
prove a statement for one cell $(t,q)$ and then stop at an intermediate
record to avoid paying for all cells. Only the upper part of (4) is used.

On a single record cell with $i\le t\le B i$, for any fixed $B$,
the count on the left of (6) is
$O_{B,\epsilon}(L e^{-c i})$. To verify this, assume $0<\epsilon<1/4$
and take $i$ sufficiently large. Set $h=\lfloor\epsilon i/4\rfloor$.
Choose a small fixed $\delta>0$ and $l=\lfloor\delta i\rfloor$ such
that $l\le h$ and $2^{2l}\le e^{\gamma h}$. Divide the prefix of
length $i-h$ into consecutive full blocks of length $l$, discarding its
final partial block. Unless at least one full block deviates from half
ones by more than $\epsilon l/2$, the total deviation is at most
$\epsilon i/2+(h+l)/2<\epsilon i$.

Fix such a block starting at date $a$. Let $j\le a$ be the last
record through $a$, with $z=T^j x$ and $p=Q_j(x)$. For fixed $j,p$
write $L_1=2^j/3^p$, $L_2=L/L_1$. By (5), $z$ is in an interval of
length $C_0 L_2$ and $L_2\ge e^{\gamma h}$. For each $z$, at most
$O(L_1)$ values of $x$ are possible since date $j$ is a record.
There are two cases.

1. If $a-j\le l$, the specified block is inside the first $2l$
   parities of $z$. Each parity word of this length specifies one
   residue modulo $2^{2l}$. Since $2^{2l}\le L_2$, the binomial
   deviation bound gives $O_\epsilon(L_2 e^{-c l})$ possible $z$.
2. If $a-j>l$, there is no larger $D$ for the first $l$ steps from
   $z$, requiring $Q_l(z)\ge22l/35$. The same estimate follows.

Multiplying by $O(L_1)$ and summing over the blocks and $O(i^2)$
choices of $j,p$ proves the cell statement, decreasing $c$ if needed.

Now for every source in (6) take the **first record date $s\ge i$**.
It exists since $t$ is one. Put $v=T^s x$, $p=Q_s$,
$L'=2^s/3^p$. If $s\le B i$ apply the cell statement just proved
to this initial record at $v$. When $s>B i$ take
$r=\lfloor\gamma s/(2\log2)\rfloor$ and choose $B$ large enough
that $r\ge 10i$ for large $i$. Then $r<s$ and $D_r\le22 i$ by
the first-record choice. Hence $Q_r\ge(22r-22i)/35>.55r$.
Since $2^r\le L'$, the same parity argument on (5) bounds the count
at this $v,s,p$ by $O(L'e^{-c s})$.

In either case $v\in A_u$ by the suffix condition and
$v\le X/(c_* L')$. Also $v\ge3$, since the final target is at least
three. Apply (4) to count at most $O(X/(u L'))$ possibilities for $v$.
The factors $L'$ cancel. Summing over $s,p$ costs a polynomial in $i$
for the first range and a convergent exponential tail for the second.
This proves (6), covering bounded $i$ directly by (4).

## 3. The ceiling

Let $\nu=\log2-(\log3)/2$. Outside the exceptions in (6) with
$\epsilon=\nu/(2\log3)$ we have
$$
                     T^i x\le c_*^{-1} X e^{-\nu i/2}
                     \qquad(x\le X,\ i\le t)
$$
by the same simple-path product bound. Fix a large absolute $K$
and use sources at most $X=Y/K$. Since $T^i x+1\le(3/2)^i(x+1)$,
a visit to $[Y,\infty)$ for $X\ge1$ requires
$i\ge\log(K/2)/\log(3/2)$. For $K>1/c_*$ the displayed bound
cannot allow this visit. Summing (6) from that date on gives
$O(K^{-c}X/u)$ bad sources for some $c>0$. Take $K$ sufficiently
large compared to the constants in (4). For $Y/u\ge K C$ we retain
$\gg X/u\gg Y/u$ sources. For smaller $Y/u$, the empty path at $u$
suffices. This proves $N_Y(u)\asymp Y/u$ on units.

For the lower part of (1), if $m=\min H\ge3$ then $m$ must be odd.
When $3\nmid m$ apply the result at $m$. Otherwise $Tm$ is a unit
at most $2m$. If it is outside the graph, $|H|\ge1$ suffices,
and otherwise apply the result at $Tm$. The standard component
uses $u=4$ for $Y>4$ and is immediate for smaller heights. The
upper part of (1) is [EXIT (2)](EXIT.md).

## 4. The exact partition and the price of paths

If $1\notin H$, stop each trajectory at the first maximum of $D$
through its exit or on the whole future for cyclic $H$. The latter
exists by negative lap increment. An exit is an odd step and decreases
$D$, so the stop lies in $H$. It is a record ending at a member of
$E_H$. Conversely every path counted by $N_Y(u)$ for $u\in E_H$
has exactly this stop, giving the disjoint identity in (2). Its
upper bound follows from (4). The lower bound is proved for the
unit roots. We compare all the others to those.

A root $u$ is odd since an even step increases $D$. If $3\mid u$,
then $w=Tu$ is a unit. There is at most one immediate exit in $H$,
which would cost $1/u\ll1/Y\le |H|/Y$. Otherwise cut the path from
$w$ at the same first maximum rule. Its record ends at a unit
$v\in E_H$ since a forward path from a unit consists of units.
The record has score in $[0,13]$ because the initial step from $u$
contributed $-13$.

For fixed $v$, all $w$ with record arrival at $v$ of score at most
13 have $\sum 1/w\ll 1/v$. Indeed, at date $j$ and grade $p$, take
$r=\lfloor\gamma j/(2\log2)\rfloor$. For large $j$ we have
$D_r(w)\le13$ and $Q_r(w)>.55 r$. By (5) and $2^r\le2^j/3^p$,
the number in this cell is $O((2^j/3^p)e^{-cj})$ by parity counting.
Use the first lower bound in (5) and sum over dates and grades,
including bounded dates directly. As $w=(3u+1)/2$ is injective on
these roots, the comparison follows. This proves (2) including
nonunits.

For (3), assign each $x\in P$ to its stop $u\in E_H$. A record
of length $j$ to $u$ costs $1/x\le c_*^{-1}e^{-\gamma j}/u$.
For each $u,j$ there are at most two such $x$ on the simple path.
Indeed the path divides into transient and cyclic sites. From the
transient sites, a prescribed target off the cycle is reached at one
common position on the continued path. For a cyclic target use the
first lap after entry, since record arrival cannot include a repetition.
Thus at fixed $j$ at most one transient site can contribute. At most
one cyclic site can contribute since the map permutes the cycle.
Summing the geometric bounds and applying (2) proves (3).
The component of one uses simple-path packing and (1). The same
conclusion with a changed constant holds on a simple undirected path
by dividing it into at most two forward arms, since outdegree is at
most one.

[check_interior.py](check_interior.py) checks the finite partition,
including the score bound on the second stop, and the multiplicity
bound for simple paths. It does not evaluate any implicit analytic
constant.
