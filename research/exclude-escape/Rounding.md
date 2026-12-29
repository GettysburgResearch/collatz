# An oscillation alternative for the parity seen by incoming mass

**Explore · PROPOSED, written proof using the inputs below.** We
obtain a conditional dichotomy for **every ordinary escaping
component**. Two scalar statistics over the entire component
converge if and only if the additive correction tends to infinity
along its common forward trajectory. If so, their values are forced.
Otherwise even their separate convergence is impossible. The
rescaled curves of the first statistic recover the complete
limiting gaps between successive corrections.

Let $T(x)=(3^e x+e)/2$ on positive integers, $e=x\bmod 2$.
Suppose $C$ is the set of all positive integers eventually meeting
a fixed nonrepeating trajectory, allowing unequal times. On $C$
write
$$
 U(x)=\prod_{i\ge0:\ T^ix\text{ odd}}\frac{3T^ix}{3T^ix+1},
 \qquad P(x)=x/U(x),\qquad D(x)=P(x)-x.
$$
The inputs from [PR #246, Flux (3), (4) and §2][flux] and its
references are the ordinary incoming masses $h(x)$ there, with
their normalization, $U>0$ and the assertions about $a$ below.
No estimate uniform in the choice of component is needed.
Write
$$
 a(x)=h(x)/P(x),\qquad
 H=\nu\lim_{X\to\infty}\frac1X\sum_{\substack{x\le X\\x\in C}}U(x)>0,
       \qquad \nu=\log 2-\tfrac12\log3
$$
with natural logs. We have
$$
         a(y)=\sum_{Tx=y}a(x),\qquad
             a(T^i x)\longrightarrow H\quad(x\in C).            \tag{1}
$$
Indeed, by Flux (4) the value of $a(y)$ is $\nu$ times the
natural mean of $U$ restricted to starts that visit $y$. Each
such visit, except for the single start at $y$, uses exactly
one immediate predecessor. The disjointness uses no repeats.
The limit follows from Flux (3) since $U(T^i x)\to1$. In
particular $0\le a\le H$. Alternatively everything below applies
with any nonnegative incoming flow satisfying (1).

For real $k>0$ put
$$
 O(k)=\sum_{\substack{x\in C\\ x\ {\rm odd}}}
                 \frac{h(x)U(x)^k}{P(x)^2},\qquad
 V(k)=\sum_{x\in C}\frac{h(x)U(x)^k}{P(x)^2}.
$$
Fix any forward trajectory in $C$ and list its odd states $x_j$
in order. Define $r_j=1-U(x_j)$.

**Theorem.** The following three conditions are equivalent.

1. $D(x_j)\to\infty$.
2. $k O(k)/(3H)$ has a limit as $k\to\infty$.
3. $O(k)/V(k)$ has a limit as $k\to\infty$.

The limits, when they exist, are respectively $1$ and $3/4$.
There is no assumption on how fast the given trajectory grows.
Condition 1 suffices on the **one ray**, with no requirement on
its incoming branches.

## 1. Contributions on crossing a prescribed level

We have $P(Tx)=3^e P(x)/2$, $U(Tx)-U(x)=e/(3P(x))$ and
$D(Tx)=(3^eD(x)-e)/2$. In particular $D(x)\ge1$. Indeed,
writing $g_j=v_2(3x_j+1)$ so $2^{g_j}x_{j+1}=3x_j+1$, we have
$D(x_j)=(1+2^{g_j}D(x_{j+1}))/3$, and iteration from the
lower bound zero gives one. Even starts give the same lower
bound by removing powers of two. Thus
$$
 \Delta_j=r_j-r_{j+1}=\frac1{3P(x_j)},\quad
 \frac{r_{j+1}}{r_j}=1-\frac1{3D(x_j)}\ge\frac23,\qquad
             \frac{\Delta_{j+1}}{\Delta_j}=\frac{2^{g_j}}3 .
                                                                    \tag{2}
$$

For every odd $x$ in $C$ let $I(x)=(1-U(Tx),1-U(x)]$.
At a fixed $u\in(0,1)$ put
$$
          A(u)=\sum_{x:\ u\in I(x)}a(x).
$$
Vertices in this sum are pairwise incomparable along trajectories,
by monotonicity and disjointness of the successive intervals.
Hence $A(u)\le H$ by (1). More explicitly, any finite subfamily
has a common future vertex. Adding along the finite paths to that
vertex, (1) charges the subfamily at most the mass of the vertex.
For $0<u\le r_0$ exactly one odd vertex of the fixed ray
contributes. As $u\downarrow0$ its mass tends to $H$. Thus the
sum over **all other vertices** tends to zero.

Introduce
$$
    O^+(k)=\sum_{\substack{x\in C\\x\ \mathrm{odd}}}
                          \frac{a(x)}{P(x)}U(Tx)^k.
$$
Each summand of $O(k)$ or $O^+(k)$ is three times the integral
on $I(x)$ of $a(x)(1-v)^k$, where $v$ is respectively the
upper or lower endpoint. At either endpoint $v\ge 2u/3$ for
$u\in I(x)$, by (2). It follows that both sums are $O(H/k)$
and the parts off the fixed ray are $o(1/k)$ by dominated
convergence after setting $u=t/k$. Replacing $a(x_j)$ by $H$
on the ray costs another $o(1/k)$.

The even part of $V$ is finite too. Partition by first odd
destination $y$. The even terms with this destination have
$a(2^i y)\le a(y)$, $P(2^i y)=2^i P(y)$, $U(2^i y)=U(y)$.
Thus $O\le V\le 2O$. Using (1) on $V$ now gives
$$
   V=2(V-O)+\tfrac23 O^+,\qquad
                  V=2O-\tfrac23 O^+.                              \tag{3}
$$
In particular $3/4\le O/V\le1$ since $O^+\ge O$.

## 2. Recovery of the limiting closed set

Take any sequence $k_i\to\infty$ and form the closed sets
$$
             K_i=\{0\}\cup\{k_i r_j:\ j\ge0\}.
$$
On passage to a subsequence they converge locally to a closed
set $K\subset[0,\infty)$, in the sense of uniform convergence
on compact sets of their distance functions. Indeed these
functions are 1-Lipschitz and vanish at 0. For the limit,
nearest points at each fixed argument remain bounded, so a
limit of nearest points realizes the distance to its zero set.
By (2) the set $K$ has points arbitrarily close to zero from
above and arbitrarily large, meeting $[t,3t/2]$ for all $t>0$.

Write $\lceil t\rceil_K,\lfloor t\rfloor_K$ for rounding up
and down in $K$, keeping points of $K$ fixed. Along the
subsequence, for every $s>0$,
$$
 \begin{aligned}
   \lim_i \frac{k_i}{3H}O(s k_i)
             &=L_K(s)=\int_0^\infty e^{-s\lceil t\rceil_K}\,dt,\\
   \lim_i \frac{k_i}{3H}O^+(s k_i)
             &=R_K(s)=\int_0^\infty e^{-s\lfloor t\rfloor_K}\,dt.
 \end{aligned}                                                     \tag{4}
$$
Indeed the integrals from §1 on the single ray, rescaled by
$u=t/k_i$, use the rounded endpoints in $K_i$ for $t\le k_i r_0$,
up to a null set. Rounding converges except possibly at the
countably many endpoints of complementary intervals of $K$.
Inside such an interval, compact subintervals eventually contain
no points of $K_i$ while both endpoints are approximated.
At other points use approximations to points of $K$ on both
sides. The common integrable majorant is $e^{-2st/3}$.

The curve $L_K$ determines $K$ exactly. Indeed put $\lambda^+_K$
and $\lambda^-_K$ equal to Lebesgue measure pushed by upward
and downward rounding respectively. Their Laplace transforms
determine them. For example multiply either measure by $e^{-t}$
and push by $t\mapsto e^{-t}$ to the compact unit interval.
Its moments determine this finite measure by polynomial
approximation. Finally $\lambda^+_K$ has support exactly $K$
since every neighborhood of a positive point in $K$ receives
mass from immediately to its left.

## 3. Rigidity of the two limits

By (2), $D(x_j)\to\infty$ is equivalent to every limiting $K$
being the full half-line. Indeed in that case the relative
gap lengths tend to zero, so every positive $t$ is approached
in every sequence of rescalings. Conversely a bounded
subsequence of $D(x_j)$ gives a uniform gap immediately below
1 after taking $k_i=1/r_{j_i}$. The full half-line gives
$L_K(s)=R_K(s)=1/s$, proving both limits by (3)–(4). Conversely
if the normalized odd sum converges to $c$, every $K$ gives
$L_K(s)=c/s$ for every $s>0$. Thus $\lambda_K^+$ is $c$
times Lebesgue measure. Its support forces $K$ to be full.

For the parity fraction suppose the limit is $p$. By (3)–(4),
every limiting closed set satisfies
$$
         \lambda^-_K=\lambda\,\lambda^+_K,\qquad
             \lambda=\tfrac32(2-1/p),\qquad 1\le\lambda\le3/2.
                                                                    \tag{5}
$$
For $\lambda=1$ the two rounded values agree almost everywhere
by the equality of the integrals in (4) at $s=1$ and the
pointwise order, so again $K$ is full.

Assume $\lambda>1$. Every $K$ has a gap. Each gap gives a
downward atom at its lower end and an upward atom at its upper
end, both of mass equal to the gap length. All atoms arise this
way. Hence a gap is flanked immediately by two gaps, the one
above having $\lambda$ times its length and the one below
having $1/\lambda$ times its length. Iteration fills the
positive half-line above some $l\ge0$ by this sequence of
gaps and their common endpoints. There can be no gap below $l$
since its own upward continuation would cross $l$. Thus
$[0,l]\subset K$, forcing $l=0$ by (5) on its interior.
In particular every positive point of $K$ is isolated and
has gaps on both sides.

We verify explicitly that consecutive limiting gaps detect
consecutive **actual** steps. Choose a gap $(a,b)$ of $K$ with
$a>0$. The gap of $K_i$ containing its midpoint has endpoints
tending to $a,b$. Its immediate successor in the direction of
decreasing $t$ has length at least two thirds of its own length
by (2). This successor therefore converges to the gap immediately
below $a$. Indeed any subsequential limit of its lower endpoint
belongs to $K$ and the limiting open interval is disjoint from
$K$. In particular there is exactly one point of $K_i$ near $a$
for all large $i$. The ratio of the lower gap to the upper one
tends to $1/\lambda<1$. In (2) the only possible ratio below
one is $2/3$, forcing $\lambda=3/2$.

Apply this argument at $a=1$ along any rescalings
$k_i=1/r_{j_i}$ with $j_i\to\infty$, passing to a convergent
subsequence. The gap below 1 now has length tending to $1/3$
by the geometric progression of endpoints. Thus
$D(x_{j_i})\to1$ on that subsequence by (2). Since the original
indices were arbitrary, $D(x_j)\to1$ on the ray. Then
$3D(x_j)=1+2^{g_j}D(x_{j+1})$ forces $g_j=1$ eventually.
This is impossible for positive integers because consecutive
such steps multiply $x_j+1$ by $3/2$. This excludes $\lambda>1$
and finishes the theorem.

## 4. What the alternative detects

In the convergent case $\liminf_{j\to\infty}(\log x_j)/j=0$.
Indeed (2) gives $-\log r_j=o(j)$, whereas uniform exponential
growth would give exponential decay by summing
$r_j=\sum_{i\ge j}1/(3P(x_i))$. Thus every uniformly
exponentially growing escape would have to display persistent
oscillation in **both** statistics. No assertion of convergence
of either statistic has been obtained. Even their convergence
would leave open escape with slowly decaying $r_j$.

[check_rounding.py](check_rounding.py) verifies the identities
with explicit end terms on finite ordinary paths. It does not
test the existence of any escaping component.

[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
