# Ordinary escape and a ternary cylinder test

**Explore · PROPOSED.** This uses the tilted inverse gaps of
[Slope](Slope.md) and the corrected height of
[Lags §2](../exceptions/Lags.md). It identifies a global minimum
in each hypothetical escaping component, and an exact criterion
on a single ternary probability law for the absence of escape.
The criterion is open. Even its positive resolution would still
leave the exclusion of nontrivial cycles.

## 1. Two ordinary quantities

Use $T(2v)=v,\ T(2v+1)=3v+2$, and let $Q_L(x)$ count odd
departures in $L$ steps. For positive ordinary integers $y$ put
$$
 \Phi(y)=\min_{T^Lx=y}2^L 3^{-Q_L(x)},\qquad A(y)=y\Phi(y).
$$
Include $x=y,L=0$. The minimum exists by [Slope §1](Slope.md).
For a given path from $x$ to $y$, expansion gives
$$
  2^L3^{-Q_L(x)}y
      = x+\tfrac13\sum_{\substack{0\le i<L\\T^i x\ {\rm odd}}}
                          2^i 3^{-Q_i(x)} .                    \tag{1}
$$
In particular $1\le A(y)\le y$. The left side always bounds the
ordinary launch $x$ from above.

Let $\nu$ be the law on $\mathbb Z_3$ of
$$
          \sum_{j\ge1}3^{j-1}2^{-(h_1+\cdots+h_j)}
$$
for independent gaps with probabilities $q(h)=3\cdot4^{-h}$
for $h=1,2,\ldots$. Write $B_d(y)$ for the cylinder
$y\bmod 3^d$, including the whole space at depth zero. Set
$$
   K_d(y)=3^d\nu(B_d(y)),\qquad P(y)=\sup_{d\ge0}K_d(y).
$$
This is also the weak limit law of a Haar endpoint conditioned
on $\Phi\le\epsilon$ as $\epsilon\downarrow0$. Indeed the first
$d$ inverse gaps determine its cylinder by [Slope §§1,5](Slope.md).

**Exact dichotomy.** The following two limits exist, the first
in the extended reals:
$$
 \lim_{X\to\infty}\min_{X\le y<2X} A(y),\qquad
 \lim_{X\to\infty}\max_{X\le y<2X}\frac{P(y)}{y^2}.               \tag{2}
$$
If every positive ordinary trajectory is eventually periodic,
they are $\infty$ and $0$. Otherwise they are finite and strictly
positive. In §§3–4 we identify their values, as well as every
finite accumulation value of $A$ and every positive accumulation
value of $P(y)/y^2$ as $y\to\infty$.

In particular **all positive ordinary trajectories are eventually
periodic if and only if**
$$
     \lim_{m\to\infty}\,
       \sup_{\substack{3^m\le y<3^{m+1}\\d\ge0}}
                        3^{d-2m}\nu(B_d(y))=0 .                 \tag{3}
$$
The supremum uses positive integers $y$. When $d>m+1$ the upper
$d-m-1$ specified trits are all zero. Each range $d\le(2-\delta)m$
for a fixed $\delta>0$ is harmless since $\nu$ is a probability.
This is a uniform test at large depths. Pointwise control at
fixed $y$ is much easier.

## 2. Cylinder mass at ordinary endpoints

For $d\ge1$,
$$
     K_d(y)=\sum_{\substack{T^L x=y,\ Q_L(x)=d\\x\ {\rm odd}}}
                              (3^d/2^L)^2 .                     \tag{4}
$$
Indeed by the cylinder identity of [Slope §1](Slope.md) a prefix
of $d$ gaps contributes exactly when it is legal. Its probability
times $3^d$ is $3^{2d}4^{-L}$. Odd ancestors index these words
exactly. The endpoint $y$ can be even.

For fixed $d$ each $x$ contributes at most once since two visits
with the same odd count would give a positive cycle of even steps
only. The minimum in $\Phi$ is achieved by an odd ancestor or
the empty word, as initial even steps on the forward path can
be dropped. Thus
$$
 \frac{1}{A(y)^2}\le\frac{P(y)}{y^2}
       \le\sum_{x\ge1}\min\{x^{-2},A(y)^{-2}\}
       \le\frac2{A(y)} .                                        \tag{5}
$$
For the upper bound apply (1) to every term, and bound the sum
by the integral from zero. The case $K_0=1$ also satisfies it.

At every fixed positive integer $y$ we even have
$$
                           \sum_{d\ge0}K_d(y)<\infty.            \tag{6}
$$
If $y$ is nonperiodic, each $x$ in (4) occurs at most once
across all depths, giving a bound $1+y^2\sum_x x^{-2}$.
If $y$ is periodic, repeated visits by the same $x$ multiply
its contribution on each return by the square of the forward
cycle slope, strictly below one by (1). The resulting geometric
factor is fixed at this $y$.

For example (6) gives an ordinary differentiation result for the
slope at **every** positive integer, including cycle points.
With $\mu$ ternary Haar probability as in Slope,
$$
      \sum_{d\ge0}\mu\{\Phi\ne\Phi(y)\mid B_d(y)\}<\infty .
$$
Indeed once $d$ reaches the depth of a minimizing word, every
point in the cylinder admits that word. Any strict improvement
requires more than $d$ gaps. For each legal prefix at $y$ of
depth $d$ and slope $\alpha\ge\Phi(y)$, the remaining endpoint
is Haar conditional on the cylinder. The cost of finding a better
continuation is at most $(\Phi(y)/\alpha)^2$ by [Slope §2](Slope.md),
using the trivial bound at equality. Summing over prefixes costs
at most $\Phi(y)^2 K_d(y)$ by (4). This is a pointwise estimate,
with no uniform decay rate in $y$.

## 3. A global minimum in an escaping component

Call positive integers equivalent if their forward trajectories
meet, allowing different clocks. A component is escaping when
any, hence every, trajectory in it is nonrepeating. Such trajectories
tend to infinity since they visit each finite set only finitely
often. On such a component $C$ let
$$
 W(x)=x\prod_{i\ge0:\ T^i x\ {\rm odd}}
                     \left(1+\frac{1}{3T^i x}\right).
$$
This is the corrected height of [Lags](../exceptions/Lags.md).
For the specific properties used here one can see convergence
directly. On a single nonrepeating trajectory, an octave
$[2^k,2^{k+1})$ contains a power-saving number of visits.
Only $O(2^k e^{-k/50})$ of all integers in the octave have more
than $3k/5$ odd departures through $k$ steps by the parity bijection
and binomial estimate in [AllClocks](AllClocks.md). The others
on the trajectory have distinct images after $k$ steps, each at
most $2\cdot3^{3k/5}+(3/2)^k$ by the affine formula. Both bounds
are $O(2^{(1-\delta)k})$ for some $\delta>0$. Thus reciprocals
on the trajectory are summable. In particular
$$
 W(x)\ge x,\qquad W(Tx)=3^{x\bmod2}W(x)/2,\qquad
 W(y)/y\to1\text{ along any one escaping trajectory}.
$$

Let $m_C=\min_{x\in C}W(x)$. This is attained and has finitely
many minimizers because $W(x)\ge x$. Across all escaping components
there are only finitely many such minima below any fixed bound.
For any $y\in C$ we have the exact identity
$$
           \Phi(y)=\frac{\min_{x:\ \exists L,\ T^L x=y} W(x)}{W(y)} .
$$
Every trajectory in $C$ eventually meets the forward path of a
global minimizer. From then on $A(y)=m_C y/W(y)$, increasing
weakly to $m_C$, strictly at odd departures.

Conversely a sequence $y\to\infty$ with bounded $A(y)$ has a
subsequence reached from a **fixed** launch $x$, by (1). This $x$
must escape since its orbit is unbounded. All finite accumulation
values of $A$ are therefore precisely the $m_C$.

## 4. A phase profile for the second limit

Fix an escaping component $C$ and a reference $z\in C$. To each
$x\in C$ assign the integer
$$
                 j(x)=Q_b(z)-Q_a(x)\quad\text{if }T^a x=T^b z .
$$
It is independent of the meeting by nonrepetition, and
$j(Tx)=j(x)+[x\ {\rm odd}]$. Changing the reference just shifts
the labels. Define
$$
 L_C=\max_{k\in\mathbb Z}
             \sum_{\substack{x\in C,\ x\ {\rm odd}\\j(x)=k}} W(x)^{-2}.
$$
This maximum is positive and attained by summability over all
positive integers. Also $\sum_C L_C\le\sum_{x\ge1}x^{-2}$.

For $y\in C$ and $d\ge1$, (4) gives
$$
   \frac{K_d(y)}{W(y)^2}
       =\sum_{\substack{x\ {\rm odd},\ \exists L,\ T^L x=y\\j(x)=j(y)-d}}
                                               W(x)^{-2}.
$$
Along any fixed trajectory in $C$, this is at most $L_C$, and
$K_0/W(y)^2\to0$. Choose one maximizing phase $k$. As $y$
moves along the trajectory, $d=j(y)-k$ becomes positive and
tends to infinity. The terms on the right increase by inclusion
to all odd starts of phase $k$, because every start of the
component eventually meets the trajectory. Thus
$$
               P(y)/y^2\longrightarrow L_C
$$
along the trajectory. Conversely (5) bounds $A(y)$ whenever
$P(y)/y^2$ is bounded below by a positive constant. The fixed-launch
argument in §3 proves that all positive accumulation values are
precisely the $L_C$.

Each escaping trajectory meets every sufficiently large octave,
since a step from below $X$ is at most $(3X+1)/2<2X$ for $X>1$.
Consequently the two limits in (2) equal respectively
$\min_C m_C$ and $\max_C L_C$ if escaping components exist.
The accumulation arguments and (5) give the other case and (3).

## 5. A formulation by exact inverse optimality

There is an escaping component if and only if some $x>0$ has
$$
            \Phi(T^b x)=2^b 3^{-Q_b(x)}
                              \qquad\text{for every } b\ge0.     \tag{7}
$$
Indeed take a global minimizer of $W$ in that component. Conversely
the right side would become unbounded on an eventually periodic
trajectory by the cycle slope, whereas $\Phi\le1$.

Every such $x$ is odd, since one even departure already contradicts
(7). The condition $\Phi(x)=1$ rules out $x\equiv2\bmod3$ by
the inverse letter one, and $x\equiv4\bmod9$ by inverse gaps
two then one, of combined slope $8/9$. More generally (7)
requires optimality against **every** ordinary comparison clock,
with no allowance for a gain in forward time against a worse
odd count.

A short verification of (7) is insufficient even on starts with
bounded parity runs. On the progression of [TwentySeven §1](TwentySeven.md),
a relative fraction at least $9/10-o(1)$ satisfy (7) through
$b=B$, and the suffix family there fails it by date $C$ with
$C/B\to121/120$. To check the lower bound it suffices to exclude
strict improvement at date $B$, since any earlier improvement
persists under ordinary continuation. Write $f=Q_B(x)$.
In the notation of TwentySeven, a better donor $T^L(m)=T^B x$
with $p=Q_L(m)$ would have
$$
       \alpha=2^{L-B}3^{f-p}<1,\qquad
             m\le\alpha(x+M/D)
$$
by the signed endpoint formula there. Clocks
$L\ge\lfloor0.6\log_2 X\rfloor$ cost $o(1)$ relatively by the
same segment argument, using $m\le x+M/D<3X$ as the seed bound.
For shorter clocks $1-\alpha\ge2^{-B}3^{-p}\gg X^{-0.96}$,
so $m<x$ for large $X$. The claimed fraction now follows from
the numerical-size part of TwentySeven. On its suffix family
$3^{Q_C(x)}2^{-C}=o(1)$, which violates (7) by the empty word.
The forward horizon can grow on the order of $\log x$. This
finite obstruction gives no infinite witness.
