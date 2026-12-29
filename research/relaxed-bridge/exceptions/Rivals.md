# Smaller permanent rivals on an actual escaping path

**Explore · PROPOSED.** The shortcut is $T(2v)=v$,
$T(2v+1)=3v+2$, with $Q_n$ counting odd departures. This note is
about ordinary trajectories and uses no mixing theorem. It uses the
class and score ideas of [PR 250, Clock][clock] and
[PR 252, Contact][old]. We give the needed arguments here. There is
no proof excluding an escape or a cycle.

## 1. One third on every tail

Let $Y_i=T^iY_0$ be a trajectory escaping to infinity, with $Y_0$
prime to three. This last restriction costs at most an initial
segment. Call positive integers prime to three *units*. Class $i$
consists of the units $x$ meeting $Y_i$ at equal shortcut times,
so $T^n x=Y_{i+n}$ for some $n\ge0$. Call $p$ permanent if, on its
own path, at each time $n$ it minimizes $3^{Q_n(x)}x$ over all unit
launches $x$ with $T^n x=T^n p$. Write
$$
 W(x)=x\prod_{t\ge0:\,T^t x\ {\rm odd}}
              (1+1/(3T^t x)),\qquad D(x)=1-x/W(x).
$$

There is one permanent $p_i$ per class. Define the gain
$g_i=D(p_i)-D(p_{i+1})$. This is positive for odd $p_i$ and zero
otherwise. For every $N\ge0$,
$$
 \boxed{\displaystyle
  \sum_{\substack{i\ge N,\ p_i\ {\rm odd}\\W(p_i)\le W(Y_i)}}g_i
      \ \ge\ D(p_N)-\tfrac23D(Y_N)\ \ge\ \tfrac13D(p_N)>0 .}       \tag{1}
$$
Every launch counted has $p_i\le Y_i$. It meets $Y_i$ at equal
time and uses at least as many odd steps to do so. In particular
there are infinitely many such dates on the actual path. Either
the path itself visits infinitely many odd permanent launches
or infinitely many dates admit a **strictly smaller** permanent
rival, possibly both. This says nothing about a positive fraction
of unweighted dates or a bounded meeting time.

## 2. Details on heights and classes

For class minima $b_i$ over units, $\sum_{i\ge0}1/b_i<\infty$.
Here is an elementary version of the packing argument. The $b_i$
are distinct, even after the same number $k$ of shortcuts, since a
coincidence would force repetition on the escape. On the octave
$[2^k,2^{k+1})$, the first $k$ parities form a permutation of the
binary words. Adding $2^j$ to an input preserves $j$ parities and
changes the state after them by an odd power of three, proving this
by induction. The launches with more than $3k/5$ odd departures
therefore number $O(2^{(1-\epsilon)k})$ by a binomial tail, for
some $\epsilon>0$. The other minima have distinct images bounded
by $2\cdot 3^{3k/5}+(3/2)^k$, also a power saving. For the additive
term use the largest possible slope $3/2$ at every step. Summing
the reciprocal bound over octaves proves the assertion.

For all members $x$ of class $i$,
$$
 0<\log(W(x)/x)\le \tfrac13\sum_{j\ge i}1/b_j.
$$
This tends to zero uniformly as $i$ tends to infinity. For fixed
$i$ the logarithm also tends to zero as $x$ in the class tends to
infinity. Truncate at a large fixed time using the same tail bound,
then use $T^t x\ge x/2^t$ in the finite segment. We have
$W(Tx)=3^{x\bmod2} W(x)/2$. Thus in a class the $W$ ratios are
powers of three. At a common endpoint the score ratio is exactly
the ratio of $x/W(x)$, so the maximum of $D$ exists and is precisely
the permanent optimum. Equality of scores forces equal units by
removing powers of three. An improvement at an earlier meeting
would persist. Write $p_i$ for this optimum.

For later use set $L(x)=W(x)-x$. One has $L(x)\ge1$, and $L(x)\ge2$
for even $x$. Indeed, on odd steps
$(1+1/(3x))(1+1/Tx)=1+1/x$, and on even steps
$1+1/Tx=1+2/x$. Iterate and use $T^n x\to\infty$. In particular
$$
 D(x)-D(Tx)=\frac{x\bmod2}{3W(x)},\qquad
 2L(Tx)=3^{x\bmod2}L(x)-(x\bmod2).
$$

There are nonnegative integers $J_i,c_i$ such that
$$
 2p_{i+1}=3^{J_i}p_i+c_i,\qquad
 W(p_{i+1})=3^{J_i}W(p_i)/2,\qquad
 g_i=\frac{c_i}{3^{J_i} W(p_i)}.                                \tag{2}
$$
An even $p_i$ forces $p_{i+1}=Tp_i$ by doubling any better
competitor, with $J_i=c_i=0$. For an odd $p_i$ express
$W(p_{i+1})/W(Tp_i)=3^j$ with integral $j$. Optimality at
$i$ against $2p_{i+1}$ is strict by parity. Optimality at $i+1$
against $Tp_i$ gives
$$
            0<2p_{i+1}-3^{j+1}p_i\le3^j.
$$
A negative $j$ would on clearing denominators give a positive
multiple of three at most one. Hence $J_i=j+1\ge1$ and
$1\le c_i\le3^{J_i-1}$. The remainder $c_i$ is odd and prime to
three. For $J_i=1$ this is the ordinary odd step.

## 3. Tail comparison

The $g_i$ sum over the tail to $D(p_N)$ by the uniform convergence
in §2. Outside the indicated set in (1) the positive gains are
at most $1/(9W(Y_i))$ since the next possible height ratio is three.
Each odd date of the actual trajectory covers itself and its
immediately preceding even run with total reciprocal weight
less than twice that of the odd date, by exact halving. Thus
$$
 \sum_{i\ge N}\frac{1}{9W(Y_i)}
 \ \le\ \frac29\sum_{i\ge N,\ Y_i\ {\rm odd}}\frac1{W(Y_i)}
 \ =\ \frac23 D(Y_N).
$$
This proves (1) since $D(p_N)\ge D(Y_N)$. At a counted date the
same optimality and the height inequality give $p_i\le Y_i$.
At a meeting $3^{Q_n(p_i)-Q_n(Y_i)}=W(Y_i)/W(p_i)\ge1$ as claimed.

The argument through a fixed endpoint also works on any finite
unit trajectory $Y_0,\ldots,Y_n$ without escape. For each $i$ take
the class $T^{n-i}x=Y_n$, and truncate the defining product just
before reaching the endpoint. Then $D(p_n)=D(Y_n)=0$. In the
grouping of even runs a final run might lack its odd end, so for
this version assume **the final departure is odd**, or pay the
explicit error $\sum 1/(9W(Y_i))$ over just the unpaired final
even run in (1). The optimizers here are only for this endpoint.
Their existence and (2) use finite sets and the same comparisons.

## 4. If class minima fail to coincide with winners

It would be stronger to have $p_i=b_i$ at infinitely many odd dates.
[Coincidence](Coincidence.md) proves this with positive lower
density for sufficiently rapid growth of the minima. Here is a
weighted alternative **without** that growth hypothesis.

Allow multiples of three temporarily in the equal-time classes.
Write $w_i$ for the minimum corrected height there and $m_i$
for the smallest launch attaining it. The height assertions in §2
apply to these enlarged classes by the same packing proof. In
particular $m_i$ is also the least ordinary integer in the class
at all sufficiently late dates, since a higher corrected level is
at least three times as large while $W(x)/x\to1$ uniformly. The
same observation applies to $b_i$ in the unit classes.

Since a minimizer can move forward and the next one can be
doubled backward, there are $k_i\in\{0,1\}$ with
$2w_{i+1}=3^{k_i}w_i$. For $k_i=1$, all launches at height $w_i$
are odd. The nonnegative integer
$$
                  \ell_i=Tm_i-m_{i+1}\qquad(k_i=1)
$$
measures how much a smaller launch at **the very same corrected
height** replaces the ordinary successor. When positive it
certifies that $Tm_i$ and $m_{i+1}$ merge with equal time and
equal odd count. Moreover $m_{i+1}\not\equiv2\bmod3$, since an
odd predecessor would improve $m_i$ at height $w_i$.

Define tail sums
$$
 U_N=\sum_{i\ge N,\ k_i=1}\frac1{w_i},\qquad
 R_N=\sum_{i\ge N,\ p_i=b_i\ {\rm odd}}\frac1{w_i},\qquad
 B_N=\sum_{i\ge N,\ k_i=1,\ \ell_i\ge2}\frac{\ell_i}{w_i}.
$$
For every sufficiently late $N$,
$$
 \boxed{\qquad U_N\le5 R_N+15 B_N .\qquad}                        \tag{3}
$$
Thus if odd contacts cease, replacements of size **at least two**
must continue. Their heights and sizes satisfy (3). Here $U_N,R_N$
are finite. The loss sum $B_N$ may use
extended nonnegative values. In particular, arbitrarily late
noncontact alone does not justify transferring (1) to the sequence
of class minima.

**Upper bound.** At an odd noncontact $W(p_i)$ is at least three times
the unit minimum, hence at least $3w_i$. Always $W(p_i)\ge w_i$.
Using (2) and grouping each run of $k=0$ with the next $k=1$
gives
$$
 D(p_N)\le \tfrac19\sum_{i\ge N}1/w_i+\tfrac29 R_N
          \le \tfrac29 (U_N+R_N).
$$
There is always a next $k=1$ since otherwise $w_i$ would halve forever.

**Lower bound and the one-unit replacement.** If $k_i=0$, put
$d_i=2m_{i+1}-m_i\ge0$, by doubling the next launch. The exact
increments of $D(m_i)$ are
$$
 D(m_i)-D(m_{i+1})=
 \begin{cases}
  (1-2\ell_i)/(3w_i),&k_i=1,\\
  d_i/w_i,&k_i=0.
 \end{cases}
$$
If $k_i=1$ and $\ell_i=1$, the next minimum
$m_{i+1}=Tm_i-1$ is $1\bmod3$. It cannot be even, since then
$(m_{i+1}-1)/3$ would be a positive odd launch reaching
$m_{i+1}/2$ in one step at the smaller height $w_{i+1}/3$.
So $m_{i+1}$ is odd and $Tm_i$ is even at height $w_{i+1}$.
Consequently $k_{i+1}=0$ and $d_{i+1}\ge1$. Its contribution
covers the entire subtraction $2/(3w_i)=1/w_{i+1}$. Such pairs
are disjoint. Summation gives
$$
                 D(m_N)\ge U_N/3-2B_N/3.                         \tag{4}
$$

For (4) sum first over finite intervals, ending after the second
member if the proposed endpoint would split a pair. Use
$D(m_i)\to0$. The bound does not assume bounded variation of the
width of the set of launches at height $w_i$.

**Comparison.** Whenever $m_N$ is a unit,
$D(p_N)\ge D(m_N)$, so $U_N\le2R_N+6B_N$. Otherwise take the
first $t\ge N$ with $k_t=1$. We have $U_N=U_t$. If $m_t$ is a unit
we are done. If it is a nonunit and $\ell_t\le1$, then
$m_{t+1}=Tm_t-\ell_t$ is a unit. Use
$U_t\le(5/2)U_{t+1}$, since $1/w_t=3/(2w_{t+1})$ and the first
$k=1$ term at or after $t+1$ is at least $1/w_{t+1}$.
Finally if $\ell_t\ge2$, the unit $3m_t+1=2Tm_t$ has
$D(3m_t+1)=D(m_t)-1/(3w_t)$. The comparison with (4) then costs
an extra $1/w_t\le B_t/2$ in the bound for $U_t$. This proves (3).

## 5. Finite checks

Run `python -B check_rivals.py` in this directory. The script checks
2,814 finite unit paths of length 15 and all the corresponding
earlier-time inverses, including nonunits for the second comparison.
The final endpoints lie in $[2,128]$ and are $2$ or $8$ modulo nine,
so the last date has a unit odd predecessor. This takes care of the
terminal boundary in the finite version of (3). Specifically, in
the case $k_t=1$, $m_t$ a nonunit and $\ell_t\le1$, the date
$t$ cannot be the last departure. Replacement sizes observed
are $0,1,2,5,11$. The same script checks the exact arithmetic of
the scalar comparisons in [Coincidence](Coincidence.md). None of
these checks assumes or establishes an infinite escape.

[clock]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/synchronous/CLOCK.md
[old]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/CONTACT.md
