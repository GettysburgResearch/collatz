# Additive expansion of sparse even dates

**Proposed elementary result.** For the shortcut Collatz map on any
positive start $x_0$ let $H=\{0\le j<M:x_j\text{ even}\}$,
$J=|H|$, and
$$
       t_0=1+\lfloor\log_{4/3}(x_0+1)\rfloor .
$$
For $M\ge2t_0$, $H$ is nonempty. Write $K=|H+H|/J$ and
$k=\lceil\log_2 M\rceil$. Then
$$
 M+1\le18t_0 K^4 J\binom{k+2\lfloor K^3\rfloor}{2\lfloor K^3\rfloor}.
                                                               \tag{1}
$$
In particular, for any fixed $x_0$ and $0<\delta<1$, on every
sufficiently large prefix there is the alternative
$$
            J>M^{1-\delta}\qquad\text{or}\qquad
            |H+H|\gg_\delta J(\log M)^{1/3}.                     \tag{2}
$$
This excludes slow accumulation of even dates inside sets with small
additive doubling, whenever the set actually occupied has that small
doubling. The count alone might still be small.

A second restriction is on arbitrary covering progressions. Suppose
all $h\in H$ can be written
$$
       h=g_0+\sum_{i=1}^r n_i g_i + e_h,
       \qquad n_i\in\{0,\ldots,L_i-1\},\qquad |e_h|\le E
$$
with $r,L_i\ge1$ integers and $g_i$ real. Then
$$
       M<64(t_0+E)(20r)^r\prod_{i=1}^r L_i.                     \tag{3}
$$
In particular a fixed-rank progression of sublinear volume cannot
contain all even dates of arbitrarily large prefixes of a fixed
orbit, even with bounded errors. Neither these statements nor their
proof use an assumption of convergence or the determinant estimate.

## The elementary input from the orbit

Whenever $t_0\le t$ and $2t\le M$, there is an even date in
$[t,2t)$. Otherwise $x_t+1$ is divisible by $2^t$ by the $t$
successive odd steps, whereas $x_t+1\le(3/2)^t(x_0+1)<2^t$.
In particular every integer $n\in[2t_0,M]$ admits $h\in H$
with $0\le n-h\le\lceil n/2\rceil$, by taking $t=\lfloor n/2\rfloor$.
Iteration gives
$$
             [0,M]\cap\mathbb Z\subseteq
             \{0,\ldots,2t_0-1\}+\bigcup_{j=0}^k jH,             \tag{4}
$$
where $jH$ is a sum of $j$ copies, $0H=\{0\}$.

## A short growth estimate

Here are the needed finite sumset facts, following the minimal-growth
argument of [Petridis](https://arxiv.org/abs/1101.3507) and Ruzsa
covering. Choose a nonempty $A\subseteq H$ minimizing
$\kappa=|A+H|/|A|\le K$. Then $|A+C+H|\le\kappa|A+C|$
for every finite $C$. Indeed list the translates $A+c$ in order.
Write $A_c\subseteq A$ for the portion whose translate is already
covered by the earlier translates. The new contribution of $A+c$
has size $|A|-|A_c|$, and the new contribution after adding $H$
is at most $|A+H|-|A_c+H|\le\kappa(|A|-|A_c|)$ by minimality.
Summing proves the claim. In particular $|A+jH|\le K^j|A|$.
Also $|2H-2H|\,|A|\le|2H+A|^2$, by fixing one representation
$u-v$ of each difference with $u,v\in2H$ and using the injection
$(u-v,a)\mapsto(u+a,v+a)$.

Choose $X\subseteq3H$ maximal with $x+A$, $x\in X$, disjoint.
Then $|X|\le K^3$ and $3H\subseteq X+A-A\subseteq X+H-H$.
Replace triples of summands from $H$ by an element of $X$ and two
oppositely signed summands from $H$. Negate this rule for triples
from $-H$. Each step lowers the number of $\pm H$ summands by one,
so every element in the union of (4) is a sum of at most $k$
elements of $X\cup(-X)$ and an element of one of the nine sets
$uH-vH$, $0\le u,v\le2$. Each of the latter sets translates
inside $2H-2H$ and therefore has at most $K^4J$ elements. Counting
multisets of size at most $k$ gives (1).

For (2), if $K^3\le c\log M$ and $M$ is large then the natural
log of the binomial factor is at most
$2c\log M\cdot\log(e(1+1/c))$ by the standard binomial bound,
using $k\le2\log M$ and monotonicity. Take $c=c(\delta)>0$
small enough to make this less than $(\delta/2)\log M$.
The other factor $18t_0 K^4$ is then $M^{o(1)}$ for fixed $x_0$,
so $J\le M^{1-\delta}$ would contradict (1).

## Covering progressions

If (3) fails, apply simultaneous approximation to $(g_i/M)_{i=1}^r$
by partitioning the unit cube into $20rL_i$ intervals in coordinate
$i$. Two of the first $(20r)^r\prod L_i+1$ multiples are in the
same box. Their positive index difference $l$ satisfies
$$
     d=M/l\in[64(t_0+E),M],\qquad \|g_i/d\|\le1/(20rL_i).
$$
Here $\|\cdot\|$ is distance to the nearest integer. Hence
$\|(h-g_0)/d\|\le1/20+1/64$ for all $h\in H$.
But $t=\lceil d/16\rceil$ and $t=\lceil d/3\rceil$
give even dates in $[t,2t)$ whose phases modulo $d$ have
circular distance greater than $.16$ after division by $d$.
Indeed their phases lie in $[1/16,1/8+2/64]$ and
$[1/3,2/3+2/64]$ respectively. This contradicts the bound above.
