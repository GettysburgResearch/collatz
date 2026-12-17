# Sparse lifts with a random duration for each step

**PROPOSED written estimates.** This adapts the early, middle
and late exits of [PR 231, Gaps][G] to the countably many
clock symbols of [Regeneration](REGEN.md). We use the finite
irrationality type of $\log2/\log3$ used in [Gaps §5][G].
The strict bound on real drift is deterministic here. The
clock lengths and possible labels are unbounded.

## 1. Setup

Write $a=\log2$, $b=\log3$. A clock $t$ has probability
$\pi_t>0$, duration $k(t)\ge1$ integral and grade $q(t)\ge0$
integral. Put $c(t)=-\log\pi_t$. Assume the following.

* The number of symbols of each duration is polynomially
  bounded in the duration. For some $c_*,C_*>0$,
  $c_* k-C_*\le c(t)\le C_* k$.
* For some $\gamma>0$, $ak-bq\ge\gamma k$. At some one
  duration there are two possible grades of positive probability.

Consider $n$ clock steps with real phases and integer labels
$$
 x_0=0,\qquad 3^{q_i}x_{i+1}=2^{k_i}x_i+l_i,\qquad
              -1/2<x_i\le1/2,\qquad l_0\ne0 .
$$
Here $(k_i,q_i)$ are the data of $t_i$. Necessarily $x_i\ne0$
for $i\ge1$. In fact $P_i x_i$ is an integer nonzero modulo
$3^{q_0}$ there, with $P_i=\prod_{j<i}3^{q_j}$,
since $0<|l_0|<3^{q_0}$. Jump means $l_i\ne0$.
A gap consists of all the zero steps after a jump up to the
next jump or the horizon, possibly empty. Its length $h$ is
in clock steps, and its duration $v$ is the sum of their $k_i$.

Use any finitely supported probability law on clocks and
admissible paths. Let $p_i$ be the conditional law of $t_i$
given both pasts, $D$ relative entropy, and define
$$
 K=\sum_{i<n}\mathbb E D(p_i\Vert\pi),\qquad
 J=\#\{\text{jumps}\},\quad B=\mathbb E J,\quad
 R_i=1+\log(1/|x_i|)\ \ (i\ge1),\quad R_0=1 .
$$
In particular the past includes the current phase. We prove
$$
 \begin{aligned}
 \mathbb E\sum_{\rm jumps}c(t_i)&\ll B+K+\log(n+1),\\
 \mathbb E\sum_{\rm jumps}\log(1+R_i)
      &\le C_\epsilon B+\epsilon K+C_\epsilon\log(n+1),\\
 \mathbb E\sum_{\rm gaps}\log(1+v)&\ll B+K+\log(n+1).             \tag{1}
 \end{aligned}
$$
Further, if $K=O(B)$ and $\log(n+1)=o(B)$ on a sequence,
$$
  \lim_{H\to\infty}\limsup_n\frac1B
        \mathbb E\sum_{i:\,l_i\ne0,\ R_i>H}\log(1+R_i)=0.        \tag{2}
$$

The following accounting rule from [Gaps (5)][G] will be used.
Take as reference a fresh independent clock at each step, using
the actual conditional label law given the past and this clock,
extended arbitrarily by admissible lifts on unused histories.
The first label need not be a jump under this reference. Relative
entropy from the reference is $K$. On successive disjoint,
adaptively scanned intervals suppose a nonnegative payment $u$
has conditional reference exponential moment at most $C$ with
fixed parameter $\lambda>0$ at each entrance. Then
$$
       \lambda\mathbb E\sum u\le K+(\log C)
                                \mathbb E\#\{\text{intervals}\}.  \tag{3}
$$
Indeed divide each exponential by $C$ and iterate, then use
the entropy inequality for the entire path. A proof by existence
of suitable labels under the independent future clocks suffices
for a reference probability bound.

## 2. Duration and depth at jumps

Put $s_i=\sum_{j<i}k_j$. We have $\mathbb E s_n\ll n+K$
by the entropy inequality and the exponential duration tail.
At a zero step $R_i-R_{i+1}\ge\gamma k_i$ for $i\ge1$.
In particular
$$
    \sum_{i<n}(1+R_i)^{-2}\ll J,\qquad
    \sum_{i:\,R_i>H}(1+R_i)^{-2}\ll J/H\qquad(H\ge2).            \tag{4}
$$
For each gap consider the dates from just after its jump through
the next jump, or through the last observed date. The depths
are separated by at least $\gamma$ in this list.

For a sufficiently small constant $c>0$ and an absolute
constant depending on the clock data $C_1$, at a jump $i\ge1$
and later step boundary $s_j$ with
$0<s_j-s_i\le c R_i$,
$$
                       R_j\le C_1(s_j-s_i).                       \tag{5}
$$
For large $R_i$ the product $2^{k_i}|x_i|$ is tiny in this
range. Thus $0<|l_i|<3^{q_i}$. Multiply $x_j$ by the grade
product from $i$ to $j-1$. The result is $2^{s_j-s_i}x_i$
plus an integer nonzero modulo $3^{q_i}$. The former term is
less than $1/2$ in absolute value, proving (5) by the bound on
the total grade. Choose $c$ still smaller so $C_1 c<1/4$ and
the range for bounded $R_i$ is empty if necessary.

For each jump $i\ge1$ integrate $du/(u-s_i)$ over
$1\le u-s_i\le c R_i$, taking empty intervals as zero.
This gives $\log(1+R_i)$ up to a bounded error. At any point
the distances to active centers are geometrically separated.
Indeed for $i<j$ both active, (5) gives $u-s_j\le(s_j-s_i)/4$.
Their sum of integrands is thus bounded by twice the nearest.
On a zero gap of duration $v$ beginning at $s_j$, any active
center satisfies $v\le R_j/\gamma\ll s_j-s_i$ by (5), so the
whole integral there is bounded. On a jump step $i$ it is
$O(1+\log(1+k_i))$, using distance at least one and the
distance to its left boundary. Beyond $s_n$ the total is
$O(\log(2+s_n))$ since all depths are $O(1+s_n)$ by the
ternary denominators. Hence
$$
 \sum_{\rm jumps}\log(1+R_i)\ll J+\sum_{\rm jumps}\log(1+k_i)
                                      +\log(2+s_n).              \tag{6}
$$

For any fixed $0<\lambda<1$,
$\sum_t\pi_t\exp(\lambda c(t))<\infty$. Conditional on both
pasts compare to the reference at step $i$. The exponential
of the single-step test
$$
                \mathbf1_{l_i\ne0}
                      \big(\lambda c(t_i)-2\log(1+R_i)\big)
$$
has reference expectation at most $1+C_\lambda(1+R_i)^{-2}$.
The entropy inequality and (4) give
$$
         \lambda\mathbb E\sum_{\rm jumps} c(t_i)
               \le K+2\mathbb E\sum_{\rm jumps}\log(1+R_i)
                                                  +C_\lambda B . \tag{7}
$$
Use (6), $\mathbb E\log(2+s_n)\ll\log(2+n+K)$, and
$\log(1+k_i)\le\epsilon c(t_i)+C_\epsilon$. First absorb
with small $\epsilon$ to obtain the first bound of (1).
Then return to (6) with arbitrarily small $\epsilon$ to
obtain the second, using $\log(2+n+K)\le
\log(2+n)+\epsilon K+C_\epsilon$.

For (2), retain only integrals starting at distance $H$
instead of one, so a jump at depth greater than $H^3$ still
pays a fixed fraction of its log depth for large $H$.
The zero-gap integral is now $O(\min(1,v/H))$ and a jump
step contributes $O(\log(1+k_i/H))$. The latter sum divided
by $B$ tends to zero in expectation by the first bound of
(1), using $\log(1+k/H)\le k/H$. The former sum has the
same property once the last bound of (1) is proved, by
splitting at $v=\sqrt H$. The overshoot beyond $s_n$ costs
$o(B)$ as before. This proves (2) subject to the gap bound.

## 3. Exit data under the reference clock law

From a scanned entrance at depth $R$ suppose $t$ zero steps
are followed by a jump. Use relative step indices from the
entrance. Put $u=\sum_{i<t} k_i$, $m=\sum_{i<t}q_i$, and
write $x$ for the entering phase. The exit phase and depth
before that jump are
$$
       x_t=2^u3^{-m}x,\qquad R_t=R-au+bm.
$$
Thus $u\le R/\gamma$. Fix
$0<\alpha<\alpha'<\alpha''<\delta<1/4$, and consider
$R_t\le R^\alpha$ for large $R$.
Write $r=\mathbb E_\pi q/\mathbb E_\pi k$ and
$\lambda_0=a-br\ge\gamma$. Except on an event of conditional
reference probability $O(R^{-2})$,
$$
           u=R/\lambda_0+O(\sqrt{R\log R}),\qquad
           m=rR/\lambda_0+O(\sqrt{R\log R}).                      \tag{8}
$$
Indeed the sums of $q_i-r k_i$ obey exponential-moment
concentration for each $t\le R/\gamma$. Choosing a sufficiently
large constant in the square-root window and taking a union
bound gives (8), even with the exit chosen from the path.

For such $u,m$ the reference probability of a step boundary
at this pair of cumulative counts is $O(R^{-1/2})$. To see this,
bound $t<cR$ by the exponential duration tail, for small fixed
$c>0$. At larger $t$ the number of occurrences among the first
$t$ durations of the specified duration with two possible grades
is at least $c'R$ outside an exponentially unlikely event.
Condition on the durations. There is at most one $t$ for the
specified $u$, and the sum of the independent grades on the
repeated duration has maximum atom $O(R^{-1/2})$ by conditioning
on occurrences of two of its grades and applying the binomial
atom bound. This proves the claim. When testing data after that
boundary, one may multiply the atom bound by the probability of
a **specified future clock string** by independence, summing
over the possible boundary dates.

## 4. Middle exits

Take a small fixed $\lambda>0$. First suppose
$\lambda\log R<R_t\le R^\alpha$. Among the reference
exceptions of probability $O(R^{-c})$ for some $c>0$ include
an exit clock with $k_t>C\log R$ for sufficiently large $C$.
Also exclude $k_t>R_t/(2a)$. By (8) and the atom estimate,
sum the exponential tail over $m$ in increasing $R_t$
at fixed $u$. This costs $O(R^{-c})$ including the logarithm
from the square-root window.
Then $0<|l_t|<3^{q_t}$ since $2^{k_t}|x_t|$ is small.

There is another exit test of reference probability $O(R^{-c})$.
It excludes the existence of integers $j,z$ with
$$
 R^{\alpha''}\le j\le R^\delta,\qquad
 3^{L}\nmid z,\qquad |2^j x_t-z|<e^{-C_2 j},
                  \quad L=\lceil C\log R\rceil,                  \tag{9}
$$
for a sufficiently large fixed $C_2$. Use dyadic intervals
$[V,2V]$ for $j$. Within any range of $R^{\alpha'}$ possible
grades $m$ in (8), two candidates passing (9) in the same
dyadic interval have grade difference $<L$.
Indeed order by $m_2\ge m_1$. Then
$2^{u_2-u_1}x_{t_1}=3^{m_2-m_1}x_{t_2}$ and
$|u_2-u_1|\ll R^{\alpha'}+R^\alpha$ by the exit depths.
Include the respective $2^{j}$ factors and clear negative
exponents of two. Since $V\gg R^{\alpha''}$, the error is
less than one with large enough $C_2$, giving an exact
integer equality. A grade difference at least $L$ forces the
first approximating integer to be divisible by $3^L$.
Now each $m$ allows $O(R^\alpha)$ possible $u$. By the atom
bound in §3, (9) therefore costs
$O(R^{\alpha-\alpha'}(\log R)^3)$ as claimed.

For all remaining middle exits the following payment for
$\log R$ applies to the actual paths. For each scanned exit
at absolute step $i$, integrate
$$
           \frac{ds}{s-s_i}\quad\text{on}\quad
          2R^{\alpha''}\le s-s_i\le R^\delta/2 .
$$
These integrals are comparable to $\log R$. Active centers
are separated geometrically at every point, since the scanned
zero run before any one such exit has duration $\gg R$ by
(8), and the scans are disjoint.

Consider a zero gap beginning at $s_d$ that intersects the
integration range for this exit. Put
$j=\max(s_d-s_i,\lceil R^{\alpha''}\rceil)$. The duration
$v$ of this gap is $O(j)$. Indeed otherwise $s_i+j$ is
inside it and the remaining zero duration is at least
$v-j$. At that point place a boundary by splitting the
intersected zero step of duration $k$ and grade $q$ into
single units with cumulative grades $\lceil u q/k\rceil$
after $u$ units, using zero labels. Every suffix has grade
at most its length times $q/k$, so backward interpolation
from the end gives phase of size at most
$e^{-\gamma(v-j)}$. Expanding from $s_i$ to $s_i+j$, the
product of all denominator factors is at most $3^j$.
The integer part from the labels is nonzero modulo $3^{q_i}$,
since $0<|l_i|<3^{q_i}$, and $q_i\le k_i\le L$. For $v/j$
large this gives (9), a contradiction. Here $j\le R^\delta$
by the intersection and $k_i\le C\log R< R^{\alpha''}$.
Thus every active distance on this gap is at least a
constant times $v$, up to harmless integer rounding.
The integral over each gap is bounded. Over a jump of
duration $k_i$ it is $O(1+\log(1+k_i))$ as in §2. The
overshoot beyond the horizon costs $O(\log(2+s_n))$ by
the same argument. This pays for the sum of the indicated
$\log R$ in expectation within $O(B+K+\log(n+1))$.

## 5. Near exits

Now suppose $R_t\le\lambda\log R$ and there are at least
$P=\lceil\log R\rceil$ steps beginning at the exit jump.
Use $\lambda<\gamma/4$. Under the reference law, the event
that the **sum of durations at jumps** in these $P$ steps
is at most $\epsilon P$ has probability $O(R^{-c})$ for
small fixed $\epsilon>0$, including the exit condition.

Indeed keep (8). Fix the next $P$ clocks from the exit.
There are $\le C_\epsilon e^{f(\epsilon)P}$ possible label
strings of the stated kind, with $f(\epsilon)\to0$. Choose
at most $\epsilon P$ jump positions, then use
$|l_i|\le 2^{k_i}$ there. For each string the possible
$x_t$ are in an interval of length $\le e^{-\gamma P}$
by the expansion. Since $|x_t|\ge R^{-\lambda}$ this
places
$$
             \frac{\log|x|+ua}{b}
                     =\frac{\log|x_t|}{b}\pmod1
$$
in an arc of length $O(R^{-\gamma+\lambda})$.
Use the finite irrationality-type estimate of [Gaps §5][G],
$\|j a/b\|\gg j^{-A}$ for a fixed $A$ and all $j\ge1$.
For some fixed $\chi>0$, $\chi<1/4$ and $A\chi<\gamma/2$,
the $u$-window of (8) may be split into intervals of length
$R^\chi$, each containing at most one value for this label
string. Every such $u$ has $O(1+\log R)$ candidate grades
$m$ by the exit depth. Apply the atom bound and the
independence statement of §3 for the fixed future clocks,
then average over them. The loss $e^{f(\epsilon)P}$ is
absorbed by the saving $R^\chi$ if $\epsilon$ is sufficiently
small. This proves the assertion.

## 6. Finishing the gap estimate

Scan from step one. From each entrance observe the zero run
and its exit jump. If there is no such jump before the horizon,
charge $\log(n+1)$ for the last run and stop. At a near exit
of §5 take the $P$ steps beginning at the exit, then resume,
otherwise resume just after the exit. Bounded entrance depths
require no extra steps. If fewer than $P$ steps remain at a
near exit, charge $\log(n+1)$ for the preceding run and at
most $P$ for the remaining sum of log lengths. This last
$P$ is $O(\log(2+s_n))$ by the denominator bound.

For the other scans the log length of the preceding zero
run is $O(1+\log(1+R))$ by the lower drift bound. In the
case $R_t>R^\alpha$ charge this to the second estimate of
(1) at the exit jump. For middle exits use §4. For near
exits charge the same quantity and the cost of all skipped
zero lengths, together $O(P)$, to the duration of jumps on
these $P$ steps if their sum is greater than $\epsilon P$.
These payments are covered by the first two bounds of (1).
All reference exceptions in §§3–5 have conditional probability
$O(R^{-c})$, so (3) pays for $\log R$ on these exceptions,
including the skipped lengths. The number of scans is at most
$J+1$. Splitting a zero run only increases the sum of
$\log(1+h)$. This proves the third bound of (1) with step
length $h$ in place of duration $v$.

Finally scan each gap separately through the next jump, including
the latter observation. Under the reference, $(v-C(1+h))_+$
has a bounded conditional exponential moment uniformly at
the entrance for sufficiently large $C$. Sum the ordinary
exponential-moment estimate of the durations over all
possible $h$ and drop the label restrictions. By (3)
these excesses have expected sum $O(B+K)$. Since
$\log(1+v)\ll 1+\log(1+h)+(v-C(1+h))_+$, this completes (1)
and hence (2).

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
