# Which extra-depth ancestors of a prescribed word actually matter?

**PROPOSED.** This is an obstruction to proving pointwise descent by a
search confined to one initial word. The incoming time is unrestricted.
There is also a sufficient arithmetic test giving smaller peers on the
opposite side of the obstruction.

Let $U(n)=(3n+1)/2^{v_2(3n+1)}$ on positive odds, and let $T$ divide evens
by two and send odds to $(3n+1)/2$. An odd word $w$ specifies the first
$r\ge1$ valuations for $U$, of sum $S$. Its starts $x$ form a single
class modulo $2^{S+1}$. Call $x$ protected if **no positive odd**
$y<x$ ever reaches $U^r x$. This also excludes smaller positive even
starts and visits to any earlier state on the original path through that
endpoint. Removing initial twos and continuing to the odd endpoint
preserves such a visit.

## Hypotheses and sources

Use words with the following two properties.

1. No smaller positive odd reaches the endpoint in fewer than $r$ odd steps, including zero.
2. Every odd $z$ with $U^r z=U^r x$ is either $x$ or
   $z=2^h x+c$ with total division cost $S+h$, $h\ge1$ and
   $c$ odd in $[1,5(2^h-1)]$.

Use $(h,c)=(0,0)$ for $z=x$. Call a pair **active** if it occurs. This
depends only on $w$. Changing $x$ by a multiple of $2^{S+1}$ changes $z$
by a multiple of $2^{S+h+1}$, preserving its exact valuations and the
affine endpoint identity. These cylinder facts follow by lifting each
shortcut parity bit, since a shift of $2^t$ in the input shifts the
$t$-th output by an odd integer.

External examples are words starting with one over $\{1,2\}$ without
consecutive twos by [Weaver 1/v3](https://rstation.ai/problems/collatz/papers/1/v3),
Lemma 1 and Theorem 2, and the concatenations satisfying the cone and
shorter-depth conditions of [148/v1](https://rstation.ai/problems/collatz/papers/148/v1),
Lemma 4.6. The argument below needs only the two stated properties.
[1/v3](https://rstation.ai/problems/collatz/papers/1/v3) already uses
positive anchors for bounded additional depth. The first-crossing bound
and the need to control late visits are in
[100](https://rstation.ai/problems/collatz/papers/100),
[177](https://rstation.ai/problems/collatz/papers/177) and
[178/v1](https://rstation.ai/problems/collatz/papers/178/v1).
The last also treats fixed positive target concentration and special
periodic ascents. Here we center the **start**, allowing all matched
offsets at once, and bound ordinary errors for changing words and depths.

## Anchor dichotomy

Fix a positive odd $R$ and a word as above. Test for an active $(h,c)$
and an odd $j<R+5$ with
$$
 U^d j=2^h R+c,\qquad 3^d>2^{Q+h},\qquad d\ge1,
$$
where $Q$ is the total division cost from $j$. The bound on $j$ is
automatic by the strict inequality and the positive additive term.

* A hit gives a smaller peer for every sufficiently large start of this
  word with $x\equiv R\pmod{3^d}$. Indeed
  $y=j+2^{Q+h}(x-R)/3^d$ is odd, shares the first $d$ valuations of $j$,
  and reaches $2^h x+c$. Its slope is below one.
* In the absence of a hit, the protected fraction of starts
  $X\le x<2X$, $x\equiv R\pmod{3^K}$, tends to one as $K\to\infty$ and
  $X\to\infty$ with $2^{S+1}3^K\le X^{1/32}$.

The test has finitely many seeds but does not assume a stopping bound
on their orbits. When all those seeds reach one it is a finite test.

**Positive example.** For $R=45$, $U^8(27)=91$ with cost 11. The pair
$(1,1)$ is active on every word $1^L,2,1$ with $L\ge1$. Along the ones
$2x+1$ preserves this relation, then the two costs $2,1$ are replaced by
$1,3$ and the states agree. This is the classical merging relation also
used by 1/v3. Thus all such starts $x\equiv45\pmod{6561}$ have the
smaller peer $27+4096(x-45)/6561$.

**Uniform obstruction.** Even allowing the word to vary arbitrarily
under the size bound above, for $K=4$ the protected fractions at
$R=1,3,127$ are at least $0.19,0.40,0.28$ respectively up to
$O(X^{-1/200})$. For every $K\ge256$ at $R=1,3$ the lower bound is
$0.999-O(X^{-1/200})$. These cover units and exact ternary valuation one.
The conclusion concerns each prescribed word separately.

## Integer count at unrestricted incoming time

For $v$ modulo $3^K$, let
$$
 C_K(v)=\sum (3^K/2^q)^2,
$$
over legal $K$-step inverse words at $v$ using $I_a(v)=(2^a v-1)/3$,
$a\ge1$, with sum $q$. Legality means integrality at each step. At a
positive odd root every legal step gives a positive odd parent of that
exact valuation. Each word is legal on one class modulo $3^K$, and
$\sum_{v\bmod 3^K}C_K(v)=3^K$ by $\sum_{a\ge1}4^{-a}=1/3$.

Suppose the hit test fails through $d=K$. Define
$$
 B_K=\sum_{(h,c)\text{ active}}4^{-h}C_K(2^hR+c).
$$
We claim the unprotected fraction is at most
$B_K+O(X^{-1/200})$ with an absolute constant. It suffices to consider
$B_K\le1$. One may enlarge the set of pairs if they too pass the early
exclusion. Write $N$ for the sample size, so
$N=X/(2^{S+1}3^K)+O(1)$, and put
$M=\lfloor(\log_2 X)/2\rfloor$.

For each failure take the **last** odd $y<x$ before a visit to the
endpoint. The path has $t+r$ odd steps with $t>0$, all states after
$y$ at least $x$, and $U^t y=2^h x+c$ for an active pair.

If $t\le K+M$, with cost $q$, then
$$
 2^{q+h}\le 3^t\exp(t/(3x))<3^t+1
$$
for large $X$, by the product of the factors $1+1/(3u)$ after the
first step and $3y+1<3x$. The last estimate uses
$3^{K+M}\le X^{1/32+(\log_2 3)/2}$. So $2^{q+h}<3^t$.
Read this path backwards until the first strict crossing. The first
$K$ inverse steps at $2^h x+c$ are legal also at $2^hR+c$, so crossing
occurs later, at $K+m$ with $1\le m\le M$.

Fix these $K$ steps of cost $q_0$. A specified continuation of $m$
steps gives one ternary class modulo $3^m$ for $(x-R)/3^K$, since its
input varies with coefficient $2^{h+q_0}$. Its fraction is at most
$(1+3^M/N)3^{-m}$. For a first-crossing continuation of cost $p$,
$$
 3^{-m}<4^{-h}(3^K/2^{q_0})^2\,3^m4^{-p}.
$$
Such continuation words are prefix-free, so the sum of $3^m4^{-p}$
is at most one, since the letter weights $3/4^a$ sum to one. Summing
gives the claimed main term.

For arbitrarily late arrivals, we count two exceptional sets. Put
$\rho=\sqrt3/(2\sqrt2-1)<2^{-0.077}$. The number of $y<2X$ whose next
$M$ odd iterates are all at least $X$ is $O(X\rho^M)$. Indeed the
$M$-step cost is $q\le M\log_2 3+2$ by the same product bound,
each word costs $O(X2^{-q})$ starts, and
$$
 \sum_{q\le M\log_2 3+D}2^{-q}
 \ \le\ 2^{D/2}\rho^M
$$
where the sum is over words of length $M$, by weighting each with
$2^{(M\log_2 3+D-q)/2}$. Likewise the number of original endpoints
whose next $M$ iterates are all at least $X$ is
$O(N(3/2)^{r/2}\rho^M)$. They are an injective progression with step
$2\cdot3^{K+r}$, are bounded by $(3/2)^r(2X+1)$, and use
$D=2+r\log_2(3/2)$. A word then occupies at most $N2^{-q}+1$ places,
with $2^q\le N$ for large $X$ by $r\le(\log_2 X)/32$.

Every remaining $y$ with $t>K+M$ is in the first exceptional set and
accounts for at most $M$ distinct nonexceptional endpoints. After the
first such endpoint the path dips below $X$ within $M$ steps, which
precludes every later qualifying arrival from this $y$. Dividing by $N$
gives $O(X^{-1/200})$ as claimed, including the factor $M$.

## Bounds and the limit

The full cone with $R=1,3$ has no early hit at any depth. Check only
odd $j<R+5$ on $1\to1$, $3\to5\to1$, and
$7\to11\to17\to13\to5\to1$. For $K=4$ the companion
[check_peers.py](check_peers.py) checks the early inequality and computes
$B_K$ for the full cone through $h=8$ by rational arithmetic. At depth
$k$ the first exponent is periodic modulo $2\cdot3^{k-1}$ for legality
and the remaining residue, with weights decaying geometrically. The
tail after $H=8$ is at most $5/(2\cdot2^H)+3^K/(3\cdot4^H)$ by
splitting consecutive odd offsets into full periods and one remainder.

For the limiting assertion regroup $B_K$ by the actual integer $j$
at the end of the $K$ inverses. Write $v=U^Kj$ and $q_K$ for its
division sum. For each $h$ at most one pair contributes, with weight
$(3^K/2^{q_K+h})^2\le ((R+5)/j)^2$ since $v\le2^h(R+5)$.
The weights over $h$ sum to at most $4(R+5)^2/(3j^2)$.

For fixed $j$ entering a cycle, $3^K/2^{q_K}\to0$ by the positive
affine offset around the cycle. Otherwise $v\to\infty$. Write
$U^r x=(3^r x+A)/2^S$. If $(h,c)$ is active, $T^h c\le A$ for
$h>0$. Indeed $T^h(2^h x+c)=3^p x+T^h c$ for some $p$, and composing
the remaining $S$ shortcuts gives the original numerator with a
nonnegative added offset. More directly the same first $h$ bits on
$c$ give this identity, with $p$ odd departures and $r-p$ remaining.
For the anchor $v=2^hR+c$ we obtain $T^h v\le3^r R+A$, impossible
arbitrarily late on this escaping orbit. The principal $v=R$ is also
impossible late. Thus every fixed seed's contribution tends to zero,
and the summable bound proves the limit.

Uniformly in the word for $R=1,3$, the terms $j>50000$ total at most
$256/(3\cdot100000)$ by midpoint integration on the odds. The script
checks every smaller odd reaches 1 by 120 odd steps. For $K\ge256$
their total is at most $(8/3)(3/4)^{2(K-120)}$ since
$3^{120}/2^{q_{120}}\le1/j$. This proves the stated uniform bound.

**Open.** The test never forces the true orbit of one fixed ordinary
start to activate a contracting pair. Protection to a varying finite
endpoint is compatible with eventual convergence. No assertion about
a least counterexample surviving forever follows.
