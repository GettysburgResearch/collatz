# A deterministic two-sided formula for displacement capacity

**Proposed written theorem, source-qualified.** For $h\ge1$ integral let
$H(h)$ be the limiting mean absolute count difference of
[SPECTRUM](SPECTRUM.md). Compute a finite list from h alone:
$$
 A_i=\operatorname{nint}\big(h(3/4)^i\big),\qquad
 c_i=4A_{i+1}-3A_i,\qquad S(h)=\{2i:c_i\ne0\}.
$$
Either choice at half-integers works. For a finite set S of nonnegative
dates set $B_t=\sqrt{1+t}$ and
$$
 \mathcal C(S)=
 \max\left\{\sum_{t\in S}w_t:
        w_t\ge0,\quad
        \sum_{t\in S}\frac{w_t}{\sqrt{B_t+|t-y|}}\le1
                  \ \text{for every }y\ge0\right\}.
$$
It suffices to enforce the constraints at points of S. The potential
is convex between successive points, and decreases away from the
outermost points on either side. Then
$$
                 \boxed{\quad H(h)\asymp\mathcal C(S(h)).\quad}      \tag{1}
$$
The implied constants are uniform. This reduces a question about
simultaneous Collatz trajectories at unbounded times to the geometry
of rounding errors on $O(1+\log h)$ explicitly known dates.

The **upper bound** by this capacity uses just scalar absorption from
[SPECTRUM §1](SPECTRUM.md). The **lower bound** extends
[PR 230, LOGCAPACITY §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/LOGCAPACITY.md)
from one range of dates and one width to the whole list with local
widths. It uses that note, including its uniform lower bound, and
its cited inputs. [CarryCut.lean](CarryCut.lean) verifies the
arithmetic in the two directions. We have no unconditional lower
estimate $\mathcal C(S(h))\gg\sqrt{\log h}$ at every large h.

## 1. An upper estimate on a whole gap

Use the two arms from x and $x+h$, where x is Haar in $\mathbb Z_2$.
Use $D_r,M_r,Q_r,E_r,E'_r$ as in SPECTRUM. Write
$$
       a_r=\Pr(D_r=0,M_r=1),\qquad H(h)=\sum_{r\ge0}a_r .
$$
The second identity follows from the conditional drift of $|D_r|$.
For consecutive dates $t=2i,t'=2j$ of S, use $t'=\infty$ after
the last date. We claim
$$
               \sum_{t\le r<t'}a_r\ll (1+t)^{1/4}.                \tag{2}
$$
There is no cost before the first date. Indeed $A_0=h$ and the
vanishing of $c_l$ for $0\le l<i$ entails $4^i\mid h$, so the
first $2i$ parities agree.

Put $k=i+1$. The relevant displacement up to $t'$ can be replaced
by the number
$$
              u=h-(4/3)^k A_k,\qquad |u|\le(4/3)^k/2 .
$$
For $j<\infty$, $3^{j-k}A_k=4^{j-k}A_j$, hence $4^{j-k}\mid A_k$
and $h-u\in2^{t'}\mathbb Z[1/3]$. For the final gap $A_k=0$
by following the zero errors up to the first permanent zero.
The next argument does not apply any absorption theorem to a
nonintegral displacement.

Let $\rho$ be the first date at or after t with $Q_\rho(x)\ge k$.
The expected delay $\mathbb E(\rho-t)$ is $O(\sqrt{1+t})$
by the binomial variance and the mean waiting time two per
remaining odd departure. Since the gap martingale has increments
of magnitude at most one,
$$
 \sum_{r\ge t}\Pr(D_r=0,M_r=1,r<\rho)
   =\mathbb E|D_\rho|-\mathbb E|D_t|
   \le\sqrt{\mathbb E(\rho-t)}\ll (1+t)^{1/4}.
$$
For the identity and inequality first cap the stopping time,
then use the $L^2$ bound and monotone convergence of the drift.
Let $\tau$ be the first date at or after $\rho$ with $D_\tau=0$.
No further drift occurs before this tie.

On $\tau<t'$ the actual state gap $d$ at the tie is an ordinary
integer, and it can be replaced by an integer $d'$ satisfying
$$
 d'= 3^{Q_\tau(x)}2^{-\tau}u+E'_\tau-E_\tau,\qquad
                 d-d'\in 2^{t'-\tau}\mathbb Z                     \tag{3}
$$
for a finite gap, or $d'=d$ for the final gap. This follows
from $Q_\tau(x)\ge k$ and the divisibility just proved.
The lemma `smaller_tie` verifies (3) after clearing denominators.
Conditional on this prefix the first state is Haar. Parities
in the remaining $t'-\tau$ steps are unchanged by the replacement,
so the conditional cost from $\tau$ up to $t'$ is at most
$H(d')\ll\sqrt{\log(2+|d'|)}$.

Here the potentially late date $\tau$ must be controlled **without
a loss depending on h**. We have
$$
                       \mathbb E\log(2+\tau)\ll\log(2+t).           \tag{4}
$$
To see this, condition at $\rho$ with absolute gap $d_0\le\rho$.
At a nonzero level d the conditional mean cost in physical steps
of reaching the next mixed departure is at most $2+v_2(3^{|d|}-1)$,
as in SPECTRUM §2. Through l mixed departures or the first zero
the expected physical duration is therefore
$O(l\log(2+d_0+l))$. The probability of avoiding zero through
l mixed steps is $O(d_0/\sqrt l)$ by reflection for the simple
walk. With $l=\lfloor\sqrt R\rfloor$, $R\ge4$, the conditional
tail at physical delay R is at most
$$
            C\big(d_0 R^{-1/4}+R^{-1/2}\log(2+d_0+R)\big).
$$
Summing this bound capped at one at dyadic R gives expected
logarithm $O(\log(2+\rho))$, proving (4) by Jensen.

The two intercepts in (3) have expected positive logarithm
$O(\log(2+t))$ by (4) and the simultaneous bound of SPECTRUM §1.
At date t the positive part of
$\log_2|u|+\gamma Q_t(x)-t$ has expectation $O(\sqrt{1+t})$
since $\log_2|u|\le(2-\gamma)k$ when u is nonzero.
The maximal further increase has bounded mean by the same
negative drift estimate as there. Thus
$\mathbb E[1_{\tau<t'}\log(2+|d'|)]\ll\sqrt{1+t}$,
with $d'$ set to zero off the event. Taking a square root
by Cauchy proves (2).

## 2. From one-sided excursions to a symmetric energy

For every physical date n,
$$
                   \sum_{r\le n}\frac{a_r}{\sqrt{1+n-r}}\ll1.      \tag{5}
$$
Indeed a mixed departure from zero at r initiates an excursion.
The conditional probability that it has not returned by date
$n+1$ is at least the simple-walk survival probability from one
through $n-r$ steps. This is at least $c/\sqrt{1+n-r}$ by
reflection and the central binomial estimate. The actual walk
can only use fewer steps, and one can complete unused signs
independently. At most one excursion can cover the chosen date.

Move all mass in each gap $[t,t')$ to t, giving weights $w_t$
on S of total mass $H(h)$. Use
$K(u,t)=(B_u+|u-t|)^{-1/2}$. For fixed t in S,
$$
                   \sum_{u\in S,\ u\le t} w_u K(u,t)\ll1
$$
because the diagonal is bounded by (2) and earlier gaps are
covered by (5) at n equal to t. Indeed an original charge at
$r\in [u,u')$ with $u'\le t$ only moves farther away.
The kernels $K(t,u)$ and $K(u,t)$ are uniformly comparable,
as $B_t\le B_u+\sqrt{|t-u|}$. Thus the full symmetric sum
$\sum_{t,u} w_t w_u K(u,t)$ is $O(H(h))$. Discard points of
potential above twice the implied constant, retaining at least
half the mass. On the remaining support the new potential is
bounded, so it is bounded everywhere by convexity on the gaps.
Normalize by an absolute constant to get
$\mathcal C(S)\gg H(h)$.

## 3. Lower bound with all dates available

This part uses the analytic and arithmetic inputs of LOGCAPACITY.
Take h large and put $m=\log_2 h$, $N=m/\mu$. The last possible
date is $N+O(1)$, since $A_i=0$ once $h(3/4)^i<1/2$.
For admissible weights, the mass of the dates within $C\sqrt N$
of N is $O_C(N^{1/4})$ by testing at N. It is $O_C(H(h))$ by
[LOGCAPACITY (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/LOGCAPACITY.md).
A fixed number of initial dates also costs $O(H(h))$, since
$H(h)\ge1$ by the first mixed step. Take C a sufficiently large
absolute constant and the initial cutoff sufficiently large as well.

At each remaining $t=2i\in S$ we claim
$$
                    1\ll\sum_{s\ge0}\frac{a_s}{\sqrt{B_t+|s-t|}}.  \tag{6}
$$
Since $c_i\ne0$, the distance of $h(3/4)^n$ to an integer is at
least $1/7$ for $n=i$ or $i+1$, by the triangle inequality
with multipliers 3 and 4. This is `signals` in the Lean file.
The first three fractional binary digits cannot all agree.
There is a change at bit position $p=2n-1$ or $2n-2$ of $h3^n$,
where a change compares p to $p-1$, counting from bit zero.

**Moving the start of the array.** Instead of starting with
$2^{-m}h$ and observing only high bits, set $l=\lfloor\log_3 h\rfloor$
and choose $d\in\{0,1\}$ with $X=2^{-d}3^{-l}h\in[1,2)$.
On the array of $\lfloor X3^q\rfloor$ the same change occurs on
row $q=n+l$ at position $p-d$. In the coordinates of
[QUADRATIC](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md)
it is at
$$
 u=(p-d)/\gamma=t/\gamma+O(1),\qquad
 v=n+l-u=(m-\mu t)/\gamma+O(1).
$$
Hence $u,v$ exceed a large multiple of **the local width**
$B=B_t$. Use an array with $\lceil 10N\rceil$ rows.
The change is outside all open run triangles. As in
LOGCAPACITY §1, there is an admissible rectangle of width
comparable to B within $O(B)$ of the change. Use a centered
one if it meets no triangle of side larger than B, and
otherwise the protected placement just outside a nearby long
edge. These constructions use only the margins just verified.

By [SLICES (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md)
with $\alpha=3/4$, after undoing the shifts in row and bit
position we obtain a probability on changes at $(p',q')$ of
$h3^{q'}$. Here $|p'-t|+|z|\ll B$ with $z=q'-p'/2$, and
an interval of length R in $p'$ and of length W in z has mass
$$
                  \ll \min(1,R/B)^\alpha\min(1,W/B)
                                  \quad(R,W\ge1).
$$
Indeed the second array coordinate $v+\mu u$ differs from z
by the fixed translation $l+d/2$ on these rows. All rows and
positions after undoing the shifts are positive by the initial
cutoff and the $O(B)$ support bound.

Use [CAPACITY (7)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md)
at each change. Its proof needs $p'\asymp B^2$ and $|z|\ll B$,
independently of h. In fact the marginal conditional intercept
bound and the excursion estimate there depend only on the dates
and grades. Splitting $a_s=\sum_r a(s,r)$ according to $Q_s(x)=r$,
it gives
$$
 \frac1B\ll\sum_{s,r}\frac{a(s,r)}{1+|p'-s|}
             \exp\left(-c\frac{(z-r+s/2)^2}{1+|p'-s|}\right).
$$
For $|s-t|$ larger than a sufficiently large multiple of B, integrating
the kernel against the probability just constructed costs
$O(1/(B\sqrt{|s-t|}))$, by splitting z into strips of width
$\sqrt{|s-t|}$. For $|s-t|=O(B)$ split $1+|p'-s|$ into dyadic
ranges R and use strips of width $\sqrt R$. The total cost is
$O(B^{-1-\alpha}\sum_{R\ll B}R^{\alpha-1/2})=O(B^{-3/2})$
on this dyadic sum. This proves (6).

Multiply (6) by admissible $w_t$ and sum over t. At each s the
coefficient charged to $a_s$ is bounded by one up to an absolute
constant. Restoring the two end pieces proves the other direction
of (1). A change of constants covers bounded h since S is
nonempty and $H(h)\ge1$.

## 4. An equivalent uniform arithmetic question

One may pass from integer h to **any** real $1\le C<4/3$.
Write $B_j^*=\operatorname{nint}(C(4/3)^j)$ and form the reversed set
$$
 S_{C,n}=\{2(n-1-j):0\le j<n,\quad
                              3B^*_{j+1}\ne4B^*_j\}.
$$
The following statements are equivalent for all sufficiently large
parameters, with uniform implied constants.

1. $H(h)\gg\sqrt{\log h}$ for every positive integer h.
2. $\mathcal C(S_{C,n})\gg\sqrt n$ for every $C,n$ as above.

For the reverse implication use $n=\lfloor\log_{4/3}h\rfloor$ and
$C=h(3/4)^n$, choosing ties consistently. For the forward one
take $h=\operatorname{nint}(C(4/3)^n)$. At integer i the two numbers
being rounded differ by at most $(3/4)^i/2$. If they give different
nearest integers and i is at least 6, the distance of the original
real value to the integers is at least $1/2-(3/4)^i/2>3/8$.
Such a distance forces a carry between that value and the next
one in the **increasing** direction, since with zero carry the
rounding error would grow by $4/3$ and exceed $1/2$. Consequently
each integer carry away from the first six indices and the last
$O(1)$ indices is within bounded distance of a member of $S_{C,n}$.
The omitted weight is $O(n^{1/4})$ by the point constraints.
Move the remaining weights to these nearby dates and aggregate.
All kernel denominators change by at most constant factors since
they are at least one. This transfers the lower estimate
$\gg\sqrt n$ by (1). If one imposes a single convention for ties,
the same argument compares any two such conventions.

In particular a uniform lower bound would require at least
$\gg n^{1/4}$ nonzero carries, since each weight is $O(n^{1/4})$.
On the other hand, covering all active dates by intervals of lengths
$L_i$ gives an upper bound $O(\sum_i\sqrt{L_i+\sqrt n})$ by
testing at one point of each interval. Thus very sparse covers
are genuine obstructions, in addition to being a limitation of the
lower-bound method.
