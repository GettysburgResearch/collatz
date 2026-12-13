# Prime factors that disappear before the next low state

**PROPOSED written theorem.** Sample X uniformly from
$[N,2N)\cap\mathbb Z$ for any integer $N\ge Y$, and let
$Y\to\infty$ arbitrarily slowly. Write $x_j=T^j X$ with
$T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs.
Put $\sigma=\inf\{j\ge0:x_j\le Y\}$. Logs are binary.

For each $A>0$ there are $B,C>0$ such that, except with
probability $O_A((\log Y)^{-A})$, the following all hold.

1. The time $\sigma$ is finite.
2. At **every odd state** $z=x_i$ with $0\le i\le\sigma$,
   each prime $p>(\log z)^B$ dividing z has valuation one
   and divides none of $x_{i+1},\dots,x_\sigma$.
3. The product of those primes is at least
   $z\,2^{-C(\log\log z)^2}$.

In particular the odd states up to that time are linearly
independent in $\mathbb Q^\times/(\mathbb Q^\times)^2$ and
multiplicatively independent. For a nonempty product take the
first selected state and a prime from part 3. Its exponent in
the product is exactly one. The same argument gives independence
modulo every m-th power, $m\ge2$, by testing the first exponent
nonzero modulo m. For their product P,
$$
    \log\operatorname{rad}P
       \ge \log P - C\sum_{0\le i\le\sigma,\ x_i\text{ odd}}
                               (\log\log x_i)^2 .
$$
The restriction to odd states removes the deterministic reuse
of prime factors in a halving. A prime of a late small state
could have been a **small** prime relative to an earlier state.
The direction in part 2 matters.

This treats one full descending piece, even past the original
input bit length. The same conclusions hold for the ordinary
map that separates the multiplication and the next halving.
The first crossing of Y cannot occur at the newly inserted
even state $3z+1$, and its prime factors above two are exactly
those of the following shortcut state.

The analytic input is [TAO (1)](../harmonic/TAO.md), with
its cited dependence on Tao's Proposition 7.3. Sections 2–4
use elementary estimates. The proof does not invoke a radical
conjecture, random prime factors, or a finite-field analogue of
the dynamics. It uses a split between short and long separations
of possible repeated prime divisors, suggested by the
[affine character problem](README.md). There is no conclusion
about the survival of a prescribed exceptional start or about
a fixed floor.

## 1. A comparison summed over all dates above a log width

Use $L=\log N$, $\gamma=\log 3$ and
$$
  s=s_{j,q}=L-j+\gamma q,\qquad W=2^s,\qquad
  \pi_j(q)=2^{-j}\binom{j}{q}.
$$
At date j the actual grade $Q_j$ is the number of earlier
odd departures. Use $s_j=s_{j,Q_j}$ along the path. Stop on
first reaching $s_j<F$, where $F=\log Y-4$. Write $\tau$
for this time, possibly infinite. Until then retain only the
channels $(j,q)$ with $s\ge F$. For any integer $m\ge0$ let
$D_{j,q}^{(m)}$ be [INTERVAL (4)](../trace/INTERVAL.md)
with suffix length $l=\min(j,m)$, namely
$$
 D_{j,q}^{(m)}(y)=
    \sum_{w:\,|w|=l} \pi_{j-l}(q-|w|_1) 2^{-l}3^{|w|_1}
               \mathbf1_{y\equiv c_w\bmod 3^{|w|_1}} .
$$
Here $|w|_1$ counts ones, and $c_w$ is the residue of the
output along that word, well defined by (3) of [README](README.md).
The weight is periodic modulo $3^m$ with mean $\pi_j(q)$.
Take $m(s)=\lfloor s^{1/4}\rfloor$ and define a finite measure
at each date on retained grades and positive integer states,
$$
   R_j(q,y)=W^{-1}\mathbf1_{[W,2W)}(y)D_{j,q}^{(m(s))}(y).         \tag{1}
$$
Write K for the actual deterministic push from one retained
level to the next, killing at exit. We claim
$$
       \sum_{j\ge0}\|(KR_j-R_{j+1})_+\|_1\ll_A F^{-A}.             \tag{2}
$$
The positive part compares measures on the **next** retained
level. No bound on the number of dates depending only on F
is used.

Here are details. At every pair of consecutive dates the
transfer on the periodic weights, ignoring the real intervals,
is exact at every depth m,
$$
  D_{j+1,q}^{(m+1)}(y)
    =\tfrac12 D_{j,q}^{(m)}(2y)
     +\tfrac32\mathbf1_{y\equiv2\bmod3}
                    D_{j,q-1}^{(m)}((2y-1)/3).
$$
This follows by appending one parity bit. It accounts for
the change in the factor $1/W$. The retained predecessors
of one target can have different depths. Take their common
comparison depth to be the target depth minus one.
Missing parents may be omitted for an upper bound.
Adjusting the affine endpoints in (1) changes at most a
bounded number of states per channel since the real odd
image is displaced by $1/2$ and the even image is exact.
The cost is $O(3^{m(s)+O(1)}2^{-s}\pi_j(q))$ per source.

To control the changes in depths define
$$
  E_{j,q,h}=\overline{|D_{j,q}^{(h+1)}-D_{j,q}^{(h)}|},
$$
with the bar denoting a full period mean. It vanishes
when $j\le h$. By the suffix formula,
$$
   E_{j,q,h}\le
       \sum_v\pi_{j-h-1}(q-v) E_{h+1,v,h},\qquad j\ge h+1 .
$$
Also
$$
                 \sum_v E_{h+1,v,h}\ll_D h^{-D}\qquad(D>0).      \tag{3}
$$
This is the one-depth comparison used in
[MULTISCALE §2](../renewal/MULTISCALE.md). To see it directly,
start on $[H,2H)$ and take $h+1$ actual steps. Compare with a
synthetic first step choosing either dilation $1/2,3/2$ fairly,
with the corresponding grade, and h actual remaining steps.
For the odd image the replacement of the residue
$2\bmod3$ by uniform integers with its mass costs $O_D(h^{-D})$
in sum norm, by TAO (1) on pieces of length $2^h$, with a
vanishing endpoint error as $H\to\infty$ for fixed h. The
even image already matches. In the two laws, expand the
actual words, discard the bounded real displacements for
fixed h and pass to period means as $H\to\infty$. The sum
norm converges to the left side of (3).

The fair log-width walk with increments $-1,\gamma-1$
has negative mean. Its expected number of visits to any
interval of length one is bounded by a constant uniformly
in the start and interval. After each visit a sufficiently
long fixed run of negative steps, followed by never rising
back to the interval, has a fixed positive probability, by
the strong law. One can count the next visit only after that
run length and pay this fixed length per trial. Equivalently
$$
        \sup_t\sum_{j,q:\ s_{j,q}\in[t,t+1)}\pi_j(q)<\infty .
$$
The same bound holds in the convolution for $E_{j,q,h}$
with h and v fixed, since the log-width interval is simply
translated. Thus on the unit band $a\le s<a+1$, the sum
of $E_{j,q,h}$ over **all** dates and grades is $O_D(h^{-D})$.
Only a bounded number of depth changes, all at
$h\asymp a^{1/4}$, can occur there since each step changes
s by at most one. On a source interval, the normalized
sum of each periodic absolute difference is at most twice
its period mean for large F. Pushing it on a chosen branch
cannot increase its sum norm. Hence summing the depth
errors over the bands costs $O_A(F^{-A})$ by choosing D
large in (3). The endpoint errors sum to even less by the
same walk estimate. This proves (2).

In particular, for **any** sets $B_{j,q}$ of integer states,
$$
 \Pr\{\exists j<\tau:\ x_j\in B_{j,Q_j}\}
   \le O_A(F^{-A})+
           \sum_{j,q}\sum_{y\in B_{j,q}}R_j(q,y).                  \tag{4}
$$
Indeed $R_0$ is exact. Carry the surviving path measure and
trim just enough at each next level to preserve domination
by $R_{j+1}$. The discarded mass over all dates is at most
(2). For finite horizons this gives (4) by a union bound,
then let the horizon tend to infinity. It also gives
$\Pr(\tau=\infty)\ll_A F^{-A}$, since the mass of $R_j$ is
at most twice the fair probability of $s_{j,q}\ge F$, tending
to zero for fixed L and F as j increases.
This argument uses only one-date domination. A set $B_{j,q}$
can test any future property of its current state, because
the actual future is deterministic.

## 2. Local size and the affine displacement on long gaps

Below a bad set with mass $O_A(F^{-A})$ may be removed at
each of the finitely many stages. Take F large enough in terms
of A. At a source of width $W=2^s$, test the next
$h=\lceil D\log s\rceil$ parities. Modulo $2^h$ these are in
bijection with the classes. On full periods $3^{m(s)}2^h$
in (1) they are fair by coprimality, and even an incomplete
last period costs at most its full mass. Thus for
$c=(1-\gamma/2)/2>0$, the $R_j$ mass in the channel with
$s_{j+h}-s_j>-ch$ is $O_A(\pi_j(q)s^{-A-4})$ by the fair
binomial tail on choosing D large. By (4) and the unit-band
estimate we may require this contraction at every
$j<\tau$. We may also require $W\le x_j<2W$ throughout
$j<\tau$ by the support of (1).

For any $i<j<\tau$ partition the interval $[i,j)$ from
the left into full blocks of the indicated lengths and one
possibly shorter piece. All the full blocks contract and
the remainder has length at most $1+D\log s_i$, since
the starting widths of successive blocks decrease.
Consequently
$$
  2^{s_j-s_i}=3^{Q_j-Q_i}2^{i-j}
                   \ll_A s_i^{C_1}2^{-c(j-i)}.                    \tag{5}
$$
Every width from i to j is at most $s_i+O_A(\log s_i)$
in logs. Applying (5) also to each suffix and summing a
geometric series in the affine formula gives
$$
     0\le x_j-2^{s_j-s_i}x_i\le s_i^{C_2}.                        \tag{6}
$$
In detail, the contribution of an odd departure at t is
$2^{s_j-s_{t+1}}/2$, with the empty suffix allowed.
We can use $\sigma<\tau$ on these paths. If $\tau$ is
finite, its parent has $s_{\tau-1}<F+1$ and hence
$x_{\tau-1}<2^{F+2}<Y$.

## 3. Repetition of a large prime

Fix a source with $s=s_i$, $W=2^s$ and write $m=m(s)$.
We count odd integers $z\in[W,2W)$ which could share
a prime $p>s^B$ with a later state before $\tau$. By
(5) such a delay $\ell$ is $O_A(s)$, since $s_j\ge F>0$.
Take B large enough in terms of A and the constants above.

For $1\le\ell\le s/2$ fix the actual parity word w of
length $\ell$, beginning with one. Any common p must divide
$C(w)$ in [README (3)](README.md). This is a positive integer
at most $3^\ell$, so there are $O(s)$ candidates.
For each of them, count the integers z in the prescribed
binary class which are also zero modulo p. In each class
modulo $3^m$ this imposes one class modulo $2^\ell p$ on
the progression parameter. Using the period mean of (1),
the total mass is at most
$$
        \pi_i(q)\left(2^{-\ell}p^{-1}+3^m/W\right).
$$
Summing over words, candidates and short delays costs
$O_A(\pi_i(q)s^{-A-4})$.

For $\ell>s/2$, prescribe only the later grade increment
$0\le h\le\ell$. Write $r=3^h2^{-\ell}$, so $rW\ge1$,
$r\le s^{C_3}2^{-cs/2}$ and the later state is at most
$2rW$ by its channel support. By (6), if that state is
a multiple w of p, then
$$
                     |z-w/r|\le s^{C_2}/r .
$$
There are at most $2rW/p$ positive choices of w. In each
of these intervals count multiples of p, again separately
on the trit progressions. After averaging (1) the mass
for this triple $(\ell,h,p)$ is at most
$$
      O_A\left(\pi_i(q)
             \left[\frac{s^{C_2}}{p^2}+\frac{3^m r}p\right]\right).
$$
Sum over $s^B<p\le2rW$ using
$\sum_{u>s^B} u^{-2}\ll s^{-B}$ and
$\sum_{u\le2rW}u^{-1}\ll s$, then over $O_A(s^2)$ choices
of delay and grade. Since $m\le s^{1/4}$ the second term
is exponentially small. This gives the same total bound
as for short delays. By (4) and summation over log-width
bands the probability of any such repetition is
$O_A(F^{-A})$.

## 4. Multiplicities and the retained part of each state

At the same source the mass with $p^2\mid z$ for some
$p>s^B$ is at most
$$
  \pi_i(q)\sum_{s^B<p\le\sqrt{2W}}
          (p^{-2}+3^m/W)
             \ll_A \pi_i(q)s^{-A-4} .
$$
We may increase B and absorb this cost by (4).

For the remaining small prime factors first exclude three.
Let $R=2^B s^B$ and consider the product of all powers
of primes $p\le R$, $p\ne3$ in z. If this product exceeds
$H=2^{D'(\log s)^2}$, it has a divisor d with
$H<d\le HR$ supported on those primes, by multiplying
one prime at a time. For each d the mass is at most
$\pi_i(q)(1/d+3^m/W)$ by coprimality.
The sum of the boundary terms is negligible since
$HR=2^{o(s)}$. For $\theta=1/\log R$, the sum of the
reciprocal terms is bounded by
$$
      H^{-\theta}\prod_{p\le R}(1-p^{-1+\theta})^{-1}
                   \ll H^{-\theta}(\log R)^{O(1)} .
$$
Here $p^\theta\le2$, and the logarithm of the product
is $O(1+\sum_{p\le R}1/p)=O(\log\log R)$ by the elementary
prime reciprocal bound. Choose $D'$ large enough for
the right side to be $O_A(s^{-A-4})$. Again (4) applies.

Only the first odd state can be divisible by three. It
is X divided by a power of two, and
$\Pr(v_3(X)>D''\log L)\ll_A L^{-A}$ for sufficiently
large $D''$. The first odd state, if reached by $\sigma$,
has log height at least $L-O_A(\log L)$ by
discarding $v_2(X)>D''\log L$ at the
same cost. Thus this power of three is harmless.
Finally $s\le\log z<s+1$ on the retained path, and
$(\log z)^B\le R$. The asserted conclusions now follow.
