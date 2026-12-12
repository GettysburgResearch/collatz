# What a typical binary expansion sees near the dyadic grid

**PROPOSED written theorem**, using the coalescence and arithmetic
inputs specified below. Use the shortcut T, the odd map S and the
odd clock $t_D$ of [CLOCK_ATOM](../backward/CLOCK_ATOM.md).
The test there used an exponentially decreasing seed. Here use
a **different** seed $\phi=\frac12 1_{(-1,1]}$ and take a **negative**
argument of the projected density. The objective is to determine
what happens in a typical single binary expansion, including the
size and spacing of the large values.

Let
$$
  \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
  \eta=\log_2(10/3),\qquad
  p=\text{natural density of positive inputs reaching 1}.
$$
Sample v on $[1,2)$ with density $1/(v\log 2)$, with natural
log in the denominator. For $j\ge0$ use the ordinary odd integers
$$
                x_j(v)=2\lfloor 2^j v\rfloor+1.
$$
For an odd $x>1$ reaching one let $q(x)$ count the odd departures
strictly before first arrival and let $l(x)=t_{q(x)}(x)$.
Write
$$
 k_j=j+2q(x_j)-l(x_j)
$$
on these hits and give $k_j$ a cemetery value otherwise. Put
$F_k(v)=\#\{j\ge0:k_j=k\}$. In particular this definition of the
histogram has no horizon parameter. We obtain three results.

1. For $k\ge0$ and $k+3<(2-\eta)D$, exactly
   $$
       O_D^\phi(-2^{k-2D}v)=F_k(v).                                 \tag{1}
   $$
   Here $O_D^\phi$ is the pointwise projected sum, with the
   specified half-open convention. The identity allows infinity on a null set of v.
2. As $N\to\infty$,
   $$
       \frac1N\sum_{0\le k<N} F_k(v)\ \longrightarrow\ p
                         \quad\text{in }L^1,\qquad
       \mathbb E\frac1N\#\{0\le k<N:F_k(v)>0\}\ \longrightarrow\ 0 . \tag{2}
   $$
   In fact the first convergence holds in every finite positive
   moment. Both apply also for ordinary uniform v. Thus most
   dyadic positions give zero while a set of vanishing proportion
   carries the limiting mean. Under the positivity input of
   [RENEWAL §4](RENEWAL.md), the first limit being one is equivalent
   to the Collatz conjecture. Its value is not determined here.
3. On the shorter scale $\sqrt N$, the whole local histogram has
   a random limit. As random measures in the vague topology,
   $$
        \boxed{\quad
        \frac1{\sqrt N}\sum_{k\in\mathbb Z} F_k(v)
                         \delta_{(k-N)/\sqrt N}
          \ \Longrightarrow\ \int_{\mathbb R}
                           B(u)\delta_{Z(u)}\,du .\quad}           \tag{3}
   $$
   Here $Z(u)$ are time-one positions of coalescing Brownian
   motions started at u with variance rate $1/\mu$. Each
   distinct final position receives an independent Bernoulli
   mark of parameter p, independent of the motions. $B(u)$ is
   that mark at $Z(u)$. The limiting measure is almost surely
   locally finite and purely atomic. Its mean is $p\,du$.

## 1. Stabilization for the box seed

By lifting each word separately exactly as in CLOCK_ATOM (2),
the left side of (1) counts signed odd x with
$$
               x-1\ \le\ 2^{t_D(x)+1+k-2D} v\ <\ x+1 .             \tag{4}
$$
This count excludes negative x and excludes one since
$t_D(1)=2D$. Thus $j=t_D(x)+k-2D$ is nonnegative and $x=x_j$.
If one has not been visited before departure D, the product
identity gives $t_D(x)\le\eta D+\log_2 x$. Now
$\log_2 x<j+2$ gives $k+2>(2-\eta)D$, impossible.
Otherwise $t_D(x)=l(x)+2(D-q(x))$, giving $k_j=k$.
Conversely, at a hit the same estimate through its first
arrival gives
$$
        k_j>(2-\eta)q(x_j)-2
$$
from the product between x and one. In particular $k_j=k$
forces $q(x_j)<D$ and gives (4). To see almost sure finiteness as
j varies, use the tail estimate below.

[Prefix.lean](../backward/Prefix.lean) checks the per-input
stabilization in (4). More precisely, for $a=2^{k+1}v$ we have
$2a(5/6)^D<1$. For every positive odd $x>1$ the box condition
is unchanged on replacing $2^{t_D(x)-2D}$ by its limiting
value from CLOCK_ATOM. The lemma also gives an entry time
strictly less than D on either box condition. Build after
ClockAtom in the backward directory. The probabilistic parts
of this note are written arguments.

For the distinct positive states before first entry put
$$
  e(x)=\sum_{a<q(x)}\log_2(1+1/(3 S^a x)).
$$
By the single-orbit packing estimate in [CLOCK §3](CLOCK.md),
$0\le e(x)\le C$ absolutely. Multiplication gives
$$
        l(x)=\log_2 x+\gamma q(x)+e(x),\qquad
        k_j=2\mu q(x_j)+O(1).                                    \tag{5}
$$

There is no deterministic bound on j in terms of q alone.
Instead, for $j>C_1(N+1)$ with $C_1$ sufficiently large,
$$
             \Pr(k_j\le 2N,\ x_j\to1)\ll e^{-c j}.                 \tag{6}
$$
Indeed $l(x_j)>j$ on hits, so $q(x_j)\le j/4$ from (5)
would require at most $j/4$ odd departures on the first j
bits. With uniform v the odd source is uniform on a whole
period for those bits (with the first fixed equal to one).
Use the binomial tail and boundedness of the sampling
density. This proves almost sure finiteness and gives an
exponentially small contribution of the indicated j to
every fixed finite moment norm by the triangle inequality.

## 2. Several related prefixes in a square-root window

We give the dependence on prior results explicitly. Use the
[grid argument](GRIDS.md) and its cited inputs from
[PR 230, COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/COALESCENCE.md),
including the simultaneous equality of clocks in §5 of the
latter. As there these are written arguments, using the
Subspace Theorem and the indicated synchronization results.

For any fixed number of indices with $(j_i-N)/\sqrt N\to u_i$,
jointly
$$
  \left(1_{x_{j_i}\to1},
                   (k_{j_i}-N)/\sqrt N\right)
       \ \Longrightarrow\ (B(u_i),Z(u_i)),                       \tag{7}
$$
where the second entry on the right is replaced by the cemetery
value if the first is zero. Include all indicators of **exact**
equality of k on hits, with the corresponding equalities of Z
in the limit.

Here are details of applying the grid result with a shifted
raw start date. First take v uniform, and write $J=\min j_i$,
$h_i=j_i-J$. Put $w=\lfloor 2^Jv\rfloor$. Conditional on the
fractional part of $2^Jv$, all arms have the form
$$
       x_{j_i}=2^{h_i+1}w+r_i,\qquad 0<r_i<2^{h_i+1}
$$
with fixed odd remainders. Advance each arm by $h_i+1$ raw
steps. If the count is $a_i$, the resulting state is
$3^{a_i}w+c_i$ for an integer $c_i$ of log size
$O(1+\max h_i)$. The count is determined by $r_i$ alone,
and marginally $a_i-1$ is binomial with parameters
$h_i,1/2$. Thus simultaneously $a_i=1+h_i/2+o_{\Pr}(\sqrt N)$.
No small state occurs during this advance.

Use base $z=3w+2$ and grades $s_i=a_i-1$ in GRIDS. An arm
with $h_i=0$ starts precisely at z and the other initial
offsets $c_i-2\cdot 3^{s_i}$ have log size $o(N)$. The
spacing is three and w is uniform in a consecutive interval
of length $2^J$. Apply GRIDS conditionally on the remainders.
Its convergence holds along every sequence of parameters
with those limits, so this conditioning is legitimate by
subsequences. The same argument works on any fixed subinterval
of v, discarding at most two incomplete w cells. Approximating
the density by step functions proves (7) for the specified law.

For precision, the parts of the grid argument with the hitting
clocks retained are as follows. The common grades centered by
half the raw time converge before contraction to coalescing
motions with variance rate $1/4$ and starting positions
$\lim s_i/\sqrt J$. At the intermediate floor of log height
$\kappa J$ the grades centered by $(1-\kappa)J/(2\mu)$
have the limit divided by $\mu$, at time $(1-\kappa)/\mu$.
The menu comparison in GRIDS §3 uses the same anchor and
common raw dates as COALESCENCE §§2,5. On a merged landing
it preserves **both** elapsed times from the common start
and absolute grades, including the future up to one.
The remaining count on hits, centered by $\kappa J/(2\mu)$
and divided by $\sqrt J$, vanishes in probability as
$\kappa\downarrow0$ by COALESCENCE (7)–(8). Indeed the weighted
angular tests there apply to the smooth grid exactly as to
the coloring in GRIDS §3, first on each fixed landing bin.
The same independent marking of distinct particles applies
to ever hitting one. Hence on hits $q(x_{j_i})$ is one plus
the absolute count to one in the grid, and its fluctuation
about $J/(2\mu)$ in units of $\sqrt J$ has the time $1/\mu$
limit divided by $\mu$. Equal limiting positions on hits
give equal actual absolute counts and equal absolute raw times
with the joint equality convention of COALESCENCE §5.

Multiply by $2\mu$ using (5) and add $(J-N)/\sqrt N$.
This gives the variance and starts in (7). Equal absolute
times make $l(x_{j_i})-(h_i+1)$ equal, so equal absolute
counts then give identical k **before scaling**. Distinct
limiting positions cannot contribute a further equality
by convergence off arbitrarily small neighborhoods of the
diagonal. This proves the exact assertion in (7).


## 3. The long mean and the occupied positions

Let $I_j=1_{x_j\to1}$. The first part of (7) gives
$\mathbb E I_j\to p$. We claim
$$
                    N^{-1}\sum_{j<N} I_j\to p
                                 \quad\text{in }L^2.                \tag{8}
$$
First use a block of length $\lfloor A\sqrt J\rfloor$
beginning at J, with A fixed. For $0\le u,u'<A$ take
$j=J+\lfloor u\sqrt J\rfloor$ and likewise $j'$. The limit
covariance from (7) is
$$
       p(1-p)\operatorname{erfc}(\sqrt\mu\,|u-u'|/2),
$$
by the reflection principle for the difference motion.
Hence the limsup of the block mean square error is $O(1/A)$
for $A\ge1$ by bounded convergence and integration.
Partition the range $[\epsilon N,N)$ into successive such
blocks, discarding a final incomplete block of length
$O_A(\sqrt N)$. Apply the triangle inequality in $L^2$,
send A to infinity and $\epsilon$ to zero. This proves
(8), requiring no independence between different blocks.

The one-index assertion of (7) gives tightness of
$(k_j-j)/\sqrt j$ on hits, with misses omitted. Consequently
$$
  \mathbb E\left|\sum_{0\le k<N}F_k-\sum_{j<N}I_j\right|=o(N)
$$
by first keeping $j\le C_1(N+1)$ using (6), then omitting
$O(\epsilon N)$ positions near zero and N and applying that
tightness. The truncated counts divided by N are bounded,
while the tails are exponentially small in each fixed
moment norm. This proves the first part of (2).

For the support assertion consider a hit at j and count
how many $j'\in[j,j+\delta\sqrt j]$ have $k_{j'}=k_j$.
Divide this count by the length of the integer interval.
The expected shortfall from one **times the hit indicator**
has limsup $O(\delta)$ by (7), averaging the reflection
bound for $0\le u\le\delta$. Thus for every fixed A, the
probability of a hit at j with $F_{k_j}<A$ tends to zero:
use Markov on the shortfall and then decrease $\delta$.
Each occupied k with $F_k<A$ has such a contributing j.
Summing up through $C_1(N+1)$ and using (6) bounds the
expected number of those positions by $o(N)$. At the other
positions use the total count divided by A. Increase A to
finish (2).

## 4. The local mass and the remote prefixes

For bounded u the convergence in (7) already gives (3)
restricted on both sides to input parameters $|u|\le A$,
meaning $|j-N|\le A\sqrt N$ on the left. Indeed integrate
all mixed moments of bounded continuous compactly supported
tests of the outputs, putting $j=\lfloor N+u\sqrt N\rfloor$.
Use Fubini and bounded convergence, with an endpoint error
$O(1/\sqrt N)$ per test. The truncated masses are bounded,
so these moments give joint convergence.

To construct the limiting process it suffices to use
coalescing motions from rational starting points. The finite
systems are consistent by independent Brownian increments
until meeting and the strong Markov property. Their terminal
map is nondecreasing. On a bounded interval the expected
number of distinct positions on any finite ordered set is
at most one plus a constant times the length, by summing
adjacent nonmeeting probabilities. Exhaust by rationals.
The resulting locally finite collection **on each bounded
input interval** permits independent marking and extension
from one side. Each fixed real starting point has the same
finite-dimensional laws by the meeting estimate. Since the
one-point displacement is a centered Gaussian of fixed
variance, integration over u gives the mean measure
$p\,du$, proving local finiteness on the output line too.

We now show that no extra mass arrives from large
$|j-N|/\sqrt N$. This requires more than one-index tightness.
For the odd first arrivals set
$$
     A_q=\sum_{\substack{x>0\ {\rm odd}\\q(x)=q}}\frac1x,
                       \qquad A_0=1
$$
where $q(1)=0$. We use
$$
                    A_q\longrightarrow(\mu\log 2)p .             \tag{9}
$$
Here is a derivation. For a target y on row q its odd
predecessors are $(2^a y-1)/3$ for $a\ge1$ with
$2^a y\equiv1\bmod 3$, excluding the fixed loop at one.
Their total reciprocal weight is
$$
                  \frac{1+\psi(y)}y+O(1/y^2),
   \qquad \psi(y)=3\sum_{a\ge1}2^{-a}1_{2^a y\equiv1\bmod3}-1
$$
apart from that loop. The rows have finite weight by
induction. The trit function $\psi$ is centered. On each
octave $[2^m,2^{m+1})$ the sum of $\psi(y)/y$, in absolute
value **after grouping by q and then summed over q**, is
$O_B(m^{-B})$ for every B. Indeed take the first
$\lfloor m/32\rfloor$ odd steps on this octave. Except
on an exponentially small fraction they consume at most
$m/2$ raw steps, so one has not been reached. The remaining
row label or absence thereof is a function of the terminal
state. Test the sign for each row and freeze the reciprocal
weight on polynomially many subintervals as in [WINDOW
§2](WINDOW.md), applying [MARKED §4](MARKED.md) with its
stated external input from Tao. Thus $\sum_q|A_{q+1}-A_q|$
is finite.

For $s>0$ repeat this calculation with $y^{-1-s}$ and
row masses $A_q(s)$. The uncentered multiplier is
$m(s)=3^s/(2^{1+s}-1)$ by the trit mean. The errors and
centered sums have the same summable bounds uniformly on
$0\le s\le1$, since the new centered functions are uniformly
bounded and $y^{-s}$ may be included in the frozen weight.
In particular the limit at zero of
$$
  (1-m(s))\sum_q A_q(s)=A_0(s)+
                         \sum_q(A_{q+1}(s)-m(s)A_q(s))
$$
is $\lim_q A_q$. Odd hits have density $p/2$ among all
integers by subtracting even hits, whence
$s\sum_q A_q(s)\to p/2$ by partial summation.
Since $m'(0)=-2\mu\log 2$, (9) follows.

For any positive odd $x>1$ exactly one prefix length j
is possible, and its probability under our logarithmic law
is
$$
                 \frac1{\log 2}\log\frac{x+1}{x-1}
                   =\frac{2}{x\log 2}+O(x^{-2}).
$$
By (5) and (9), for every compact interval I,
$$
  \frac1{\sqrt N}\mathbb E\sum_{(k-N)/\sqrt N\in I} F_k
                                  \longrightarrow p|I|.           \tag{10}
$$
In fact the q interval has length $\sqrt N |I|/(2\mu)+O(1)$,
only boundedly many boundary rows can be split, and the
total square-reciprocal error is bounded. The truncated
convergence above holds for this same interval since at
each fixed u the Gaussian marginal avoids its boundary.
As A grows, the expected truncated limit increases to the
full value $p|I|$. Subtract from (10) and apply Markov.
This removes the truncation for any fixed collection of
tests. The uniform first moment on compact intervals gives
tightness for the vague topology, completing (3).

These arguments concern a histogram read along one ray.
They do not justify replacing a sparse set of large values
by its Haar mean on the circle. In particular (2) does
not evaluate p by quadrature.
