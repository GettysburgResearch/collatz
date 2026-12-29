# Ordinary survival over all powers and a test at the entropy threshold

**Explore · PROPOSED.** This connects the squared moment in
[Moment](../eliminate/Moment.md), pointwise trit masses in
[Local](Local.md) and ordinary tail bounds in
[Dichotomy](../exceptions/Dichotomy.md). Sharpness statements
using inverse supply inherit [OptimalSupply](../exceptions/OptimalSupply.md).
We do not prove a positive exponential decay rate.

## 1. A family of ordinary sums

Let $Sx=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers,
$D=\log3$, $\gamma=\log_2 3$, $g(a)=a\log2-D$. As in Moment put
$$
 W_n(x)=x\prod_{j=0}^{n-1}\left(1+\frac1{3 S^j x}\right).
$$
For $s>1$ define
$$
 Z_n(s)=\sum_{x\ {\rm odd},\ x>0} W_n(x)^{-s},\qquad
 J(s)=\liminf_{n\to\infty}-n^{-1}\log Z_n(s),\qquad
 \theta=1-2^{-s}.
$$
The tilt in the inverse gap law varies with the power on
the ordinary height. For $m_\theta(n,y)$ as in Local §1,
let $Y_n$ be the positive odd representative below $2\cdot3^n$
of the sampled residue. Then
$$
 \begin{aligned}
 Z_n(s)&=e^{nL_\theta(\gamma)}
        \mathbb E\sum_{k\ge0}(Y_n+2k3^n)^{-s},\\
 J(s)&=\liminf_n -n^{-1}\log\left(
         e^{nL_\theta(\gamma)}\mathbb E Y_n^{-s}\right).         \tag{1}
 \end{aligned}
$$
Indeed $L_\theta(\gamma)=sD-\log(2^s-1)$. Each gap string
of length $n$ and total $t$ has probability $(2^s-1)^n2^{-st}$.
For each positive odd target $y$ in its cylinder there is
exactly one corresponding $x$ with $S^n x=y$, and
$W_n(x)=2^t3^{-n}y$. The sum on $k$ is bounded above and below
by fixed positive multiples of $Y_n^{-s}$ since $Y_n<2\cdot3^n$.
This proves (1), specializing to Moment at $s=2$.

Each $Z_n(s)$ decreases in $n$ from a finite value. Its limit is
$\sum_{x\ {\rm odd,\ escaping}}W(x)^{-s}$ by dominated convergence
and [Calibration §3](../eliminate/Calibration.md). Each $J(s)$
is nonnegative. It is concave by Hölder followed by a liminf,
and $J(s)/s$ is nondecreasing by monotonicity of sequence norms.

## 2. Exact reduction to cycle cylinders

Write $d_\theta(y)=\liminf -n^{-1}\log m_\theta(n,y)$ as in
Local. Allowing even infinitely many cycles, one has
$$
 \boxed{\displaystyle
 J(s)=
 \begin{cases}
  0 & \text{if any positive trajectory escapes},\\
  \inf_{y\ {\rm odd,\ periodic}}(d_\theta(y)-L_\theta(\gamma))
                  & \text{otherwise}.
 \end{cases}}                                                   \tag{2}
$$
Here escape means a nonrepeating trajectory. An odd cycle point
is a unit. In particular if every trajectory reaches one, the
decay exponent is exactly $d_\theta(1)-L_\theta(\gamma)$.

The first case follows from the positive limit. For every fixed
positive odd unit $y$, the contribution from $S^n x=y$ is
$$
       y^{-s}\,e^{nL_\theta(\gamma)}m_\theta(n,y).               \tag{3}
$$
Thus $J$ is bounded above by every such exponent. On an odd
cycle with minimum $m$, even the single cycle launch gives
$$
             J(s)\le d_\theta(y)-L_\theta(\gamma)
                  \le s\log(1+1/(3m))                          \tag{4}
$$
for each point on that cycle, by taking multiples of the period.
This settles the case of infinitely many cycles since their
minima are unbounded.

Suppose that every orbit reaches a cycle and there are finitely
many cycle points. Let $U_n$ be the total (3) summed over the
cycle points. It has exponent given by the minimum in (2) since
this is a finite sum. Let $b(x)$ be the first odd clock of entry
into any cycle. There is an absolute $C$ such that
$$
                   W_{b(x)}(x)\le Cx .                         \tag{5}
$$
To check uniformity, the preperiod has distinct states.
In a dyadic octave $[2^k,2^{k+1})$ the irregular inputs in
Calibration §3 are $O(2^k e^{-k/50})$. The regular inputs on
this segment have distinct $k$-shortcut images except for at
most $k$ points within $k$ shortcuts of cycle entry, which can
be discarded. Each such image is at most
$2\cdot 3^{3k/5}+(3/2)^k$. This bounds the sum of reciprocals
along the preperiod by an absolute constant, giving (5).
The argument also applies through any first visit, discarding
the last $k$ shortcuts of that segment.

For $b(x)>n$, one has $W_n(x)^{-s}\le C^s W_{b(x)}(x)^{-s}$.
Group by entry date to get
$$
                    U_n\le Z_n(s)\le U_n+C^s\sum_{j>n} U_j .
$$
If the exponent of $U_n$ is positive, this gives the reverse
inequality in (2) by a geometric majorant at any slightly
smaller positive exponent. If it is zero the upper bound on
$J$ already suffices. This proves (2).

## 3. The two extreme orders

Call the bounded-time condition $\mathcal B$ the existence of
a fixed finite set which every odd $x$ reaches in $O(1+\log x)$
odd returns. It implies finitely many cycles and no escape.
Every point in the set must return to it after a positive time,
by applying the condition to its successor. Finitely many
further steps suffice for these returns and for entry into cycles.

There is a sharp dichotomy at $s=1$,
$$
          \lim_{s\downarrow1} \frac{J(s)}{s-1}
             =\begin{cases}
                 \log(4/3)&\text{under }\mathcal B,\\
                 0&\text{otherwise}.
               \end{cases}                                      \tag{6}
$$
Under $\mathcal B$ one has $J(s)>0$ for every $s>1$.
Otherwise $J(s)=0$ for every $s>1$.

For the zero case it remains to consider finitely many cycles,
all launches eventually periodic, but unbounded $b(x)/\log x$
for $x\ge3$. Taking $n=b(x)$ along such a sequence gives $J(s)=0$
by (5). Under $\mathcal B$, entries later than $n/2$ come from
$x\ge\exp(cn)$ for some $c>0$. For earlier entries the height
grows exponentially after entry, uniformly on the finite set
of cycles. Summing against $x^{-s}$ gives positivity.

For the precise assertion put $g_2=\log(4/3)$. For any fixed
small $\delta>0$, apart from $O(X^{1-\epsilon})$ launches in
$[X,2X)$ one has
$$
                      b(x)\le\log x/(g_2-\delta)                \tag{7}
$$
under $\mathcal B$, for some $\epsilon=\epsilon(\delta)>0$.
Indeed use [Dichotomy §§4–5](../exceptions/Dichotomy.md) for
each of the finitely many cycle targets. Each launch reaches
one of them and the finite shortcut times are $O(1+\log x)$
by (5) and the exact clock identity
$t\log2=bD+\log(W_b(x)/S^b x)$ at entry. For any coefficient
strictly larger than $2/g_2$, the power-saving upper bound there
holds for the shortcut time to entry. The identity then gives
(7), taking the coefficient sufficiently close to $2/g_2$.

For $j\ge1$ put $B_j=\sum_{b(x)=j}x^{-s}$. Regular starts
in (7) have $x\ge e^{(g_2-\delta)j}$, and all starts with
$b(x)=j$ have $x\ge e^{c j}$ for large $j$. Dyadic summation
gives, for $1<s\le2$,
$$
         B_j\ll_{s,\delta}
          e^{-(s-1)(g_2-\delta)j}+e^{-c\epsilon j}.
$$
The post-entry contribution adds only convolution with a fixed
exponentially decaying sequence, since there are finitely many
cycles. Summing $B_j$ over $j\ge n$ handles all later entries.
Thus $J(s)\ge(s-1)(g_2-\delta)$ for $s$ close enough to one.
The reverse bound $J(s)\le(s-1)g_2$ follows from §4 at $a=2$.
Let $\delta$ decrease to zero.

At the other end of the family one has the exact formula
$$
         \lim_{s\to\infty}J(s)/s
             =\liminf_n n^{-1}\log\min_{x\ {\rm odd}} W_n(x).
                                                                    \tag{8}
$$
For $s>2$, set $m_n=\min W_n$. Then
$m_n^{-s}\le Z_n(s)\le m_n^{2-s} Z_n(2)$, which proves (8).
When all trajectories reach one the value is $g(A(1))$ by
(2) and [Local (6)](Local.md), since $t_\theta=s\log2$.
It can be zero. See §5 for its meaning in the forward problem.

## 4. The upper envelope and one critical test

Let $a_*$ solve $H(a_*)=D$ as in Spectrum and set
$$
       s_*=\log_2(a_* /(a_*-1))=1.35509074\ldots,\qquad
       g_*=g(a_*)=0.0393926772\ldots .
$$
Then
$$
       J(s)\le
       \begin{cases}
          \log(2^s-1)-(s-1)D & 1<s\le s_*,\\
          s g_* & s\ge s_* .
       \end{cases}                                               \tag{9}
$$
Indeed for any $a>a_*$ the inverse words in OptimalSupply
ending in forward time at $y=1$ contribute at least
$\exp(n(H(a)-D-sg(a)-O_s(\delta)))$ to $Z_n(s)$ at cost
and count tolerance $\delta$ for large $n$.
Thus $J(s)\le sg(a)-H(a)+D$. Minimize on $a\ge a_*$ using
$H'(a)=\log(a/(a-1))$. This yields (9). At $s=s_*$ the two
pieces have equal value and derivative.

A single test at $s_*$ suffices for the whole upper branch,
$$
 \begin{aligned}
   J(s_*)=s_*g_*
   &\ \Longleftrightarrow\
           J(s)=sg_*\text{ for all }s\ge s_*\\
   &\ \Longleftrightarrow\
       \text{all positive starts reach one and }d_{\theta_*}(1)=D.
                                                                    \tag{10}
 \end{aligned}
$$
Here $\theta_*=1/a_*$. For the first equivalence use (9) and
monotonicity of $J(s)/s$. For the second, equality precludes
escape and forces every cycle minimum to be at most
$1/(3g_*)<9$ by (4). The odd starts $1,3,5,7$ all reach one
by direct iteration. Thus (2) reduces the condition to
$d_{\theta_*}(1)=D$, since $D-L_{\theta_*}(\gamma)=s_*g_*$.
The same identity proves the converse. By [Local (2)](Local.md)
the indicated local exponent, if attained, is an exact limit.
Neither side of (10) has been established here.

## 5. The fixed target problem

Independently of whether all starts reach one, let $a=A(1)$.
Among starts which **do** reach one,
$$
       \limsup_{\substack{x\to\infty\\\tau_1(x)<\infty}}
                \frac{\tau_1(x)}{\log x}
                =\frac{a}{g(a)},                                \tag{11}
$$
where the shortcut time is used and the right hand side is
infinity at $a=\gamma$. For a first visit from an odd $x$ with
$n$ odd departures and shortcut time $t$,
$$
            t\log2=nD+\log x+O(1)
$$
by (5) up to first visit. One has $t\ge C_n(1)-5$, allowing a
nonunit launch as in Local §1. This gives the upper bound for
$a>\gamma$. Leading even steps can only interpolate this ratio
with $1/\log2$ at an even start.

Conversely take minimizing inverse words with totals
$C_n(1)=(a+o(1))n$. If a first visit leaves $k$ further odd
departures, those departures are repetitions of the gap two at
one, so the first part has cost at least $C_{n-k}(1)$ with
$C_0=0$. Since $a\le a_*<2$, this forces $k=o(n)$ by the
definition of the liminf. The resulting first visits have
$n-o(n)$ odd departures, shortcut time $(a+o(1))n$ and
$\log x=n g(a)+o(n)$. They tend to infinity in launch size
since a bounded set has bounded finite first times. This
proves (11).

In particular the test (10) would imply a sharp upper
coefficient $a_*/g_*=41.67764765565\ldots$ for all starts.
Knowing only the local exponent at one would control its
basin. Showing that every positive start belongs to that
basin is a separate requirement in (10).
