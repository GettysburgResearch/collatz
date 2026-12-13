# Where the paths join when either clock can wait

**PROPOSED written theorem.** For $x$ uniform on
$1,\ldots,X$ use either $(x,y)=(x,5x)$ or
$(x,y)=(x,X+1-x)$. Take the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$. Set $t_*,s_*$ as in
[AFFINE](AFFINE.md), and $n=\lfloor t_*\rfloor$.
Then
$$
\boxed{\begin{split}
 \lim_{X\to\infty}
  \Pr\big(T^n x\ge3,\ T^n x\in\{y,Ty,\ldots,T^n y\}\big)
     =\frac14\sum_{C\ {\rm extra\ cycle}}d_C^2
       +\frac18\sum_{C\ {\rm escaping}}d_C^2 .
\end{split}}                                                       \tag{1}
$$
Here $d_C$ is the density of a component, with components defined
by eventual intersection. The standard component reaches one.
An extra-cycle component is any other periodic one.

Thus positive Collatz is equivalent to the left-hand probability
tending to zero, even on a subsequence and even just for one
of the two choices of y. One may also use independent starts.
This is a finite one-input test with a required upper bound.
It requires **neither** monitoring all starts for repeats
**nor** scaling a difference between two nonzero asymptotic
constants. We obtain no bound forcing this limit to vanish.

There is a refinement. The first common state of several paths,
after identifying all the vertices of each cycle, stays in a
tight set of actual integer labels on the event of any meeting.
We give its full limiting law and explain why the freedom to
wait contributes the factor $1/2$ on each escape in (1).
Inputs are [AFFINE](AFFINE.md) and [ROWS](ROWS.md) with
the dependencies there.

## 1. The tree at a specified point

Let $r_b(x)$ denote the first time x hits b, and let $\delta_b$
be the density of this hitting set. Write
$m_b=\min\{x:r_b(x)<\infty\}$. We need only
$$
 \delta_b\longrightarrow 0\quad\text{uniformly as }m_b\to\infty.
                                                                    \tag{2}
$$
For a direct argument that needs **no** condition after the hit,
we prove
$$
    \sup_{X\ge2}\frac1X\#\{x\le X:r_b(x)<\infty\}
                   \ll_A (1+\log m_b)^{-A}
$$
for every A. In ROWS (5) with target b sum in n. The log-width
walk $\log Y_k$ has bounded increments and negative drift, so
for any $a>0$
$$
 \sum_{k\ge0}
    \mathbb E\frac{\mathbf1_{Y_k\ge a}}{Y_k}\ll 1/a .
$$
Indeed for any interval of length one there is a bounded expected
number of visits. At first entrance, the probability of a visit
h steps later is at most the probability that the sum of h fresh
increments is at least $-1$, exponentially small for large h.
Sum on the intervals starting at $\log a$ with the geometric
weights. This bounds the initial contribution by $O(1/b)$.
Apply the same bound with $a=2^i/3$ to all the absolute signed
terms in octave i, using ROWS (4) for the sum over labels at
each k. The cost is $O_A((1+i)^{-A})$. Only $2^{i+1}>m_b$
need be included. Summing with larger A proves the estimate.

Suppose all r starts hit b. Consider their segments to first
arrival there. If they share a state at least h steps before b
then they also share the state exactly h steps before b.
For $h$ larger than the least period of b when periodic, all
such states belong to the finite list
$\mathcal P_h=\{z:r_b(z)=h\}$ of nonperiodic vertices.
Hitting a vertex on this list entails a later first visit to b.
In fact a previous visit to b would force b and z to be periodic.
Each arm can hit at most one member of the list.
Moreover $\min_{z\in\mathcal P_h}m_z\to\infty$ as $h\to\infty$,
ignoring empty lists. Indeed each fixed small ancestor hitting z
must therefore have its first visit to b no earlier than h.
It follows from (2) and $\sum_{z\in\mathcal P_h}\delta_z\le\delta_b$
that
$$
             \sum_{z\in\mathcal P_h}\delta_z^r\longrightarrow0
                    \qquad(r\ge2).                                \tag{3}
$$
For each fixed h the sum is exactly the limiting probability
of all r starts hitting a common member of the list, by
AFFINE §1. This order of limits is important. Individual
asymptotic independence on **fixed** targets suffices.

## 2. First common vertex

Use any family of r starts of AFFINE §§1,4 or r ordinary
independent starts. Collapse each cycle to one root and
stop paths on arrival at that root. Denote the earliest
vertex shared by **all** paths by w, or use a separate
symbol for no such vertex. On the sharing event define
$t_i(w)$ to be arm i's first arrival there.
For a nonperiodic vertex let $a_w=\delta_w$.
For a root let $a_w=d_C$. Write $z\prec w$ for distinct
immediate predecessor vertices of w after collapsing cycles.
Then
$$
 \boxed{\displaystyle
   \Pr(\text{first common vertex }=w)
              \ \longrightarrow\ b_w:=a_w^r-\sum_{z\prec w}a_z^r .}
                                                                    \tag{4}
$$
The convergence for this countable law including the no-meeting
symbol is in total variation. Jointly with each fixed w the
normalized arrival clocks $(t_i(w)-t_*)/s_*$ have limiting law
$b_w$ times independent standard normals.

For fixed w first require that all arms hit it. Subtract the
disjoint events of all arms hitting a common immediate predecessor.
There are finitely many predecessors, also at a root. Apply
AFFINE §1. The arrival times for a predecessor shift by one,
and the arrival at a fixed point of the cycle differs from
arrival at the root by at most its period. These shifts
disappear upon scaling. This proves (4) and the clock assertion
on each fixed vertex.

It remains to check that no probability escapes to unbounded
vertices. The probability of all arms in component C tends to
$d_C^r$, by AFFINE. Components can be truncated to finite lists
with arbitrarily small limiting loss by the individual laws
and $\sum_C d_C=1$. For a fixed periodic component take b on
its cycle. For a fixed escaping one take b far enough along
the orbit of its least member that requiring all arms hit b
costs arbitrarily little, by AFFINE (3). With this requirement,
the common vertex has only finitely many possibilities if it
is at most h steps before b, and the remaining event has limiting
upper bound tending to zero by (3). For a periodic component,
the root itself may simply be included in the finite list.
This proves tightness and the asserted total variation conclusion.
In particular
$$
            \sum_{w\ \text{in }C} b_w=d_C^r .
$$

## 3. Requiring a particular endpoint

Choose arbitrary nonnegative integer dates $n_i$,
$u_i=(n_i-t_*)/s_*$. Require that $T^{n_1}x_1\ge3$
and that this very endpoint was visited on every other arm
by its assigned date. Then the probability is
$$
 \boxed{\begin{split}
   &\left(\prod_{i=1}^r\Phi(u_i)\right)
                 \sum_{C\ {\rm extra\ cycle}}d_C^r\\
   &\quad+\left(\int_{-\infty}^{u_1}\phi(v)
                 \prod_{i=2}^r\Phi(v+u_i-u_1)\,dv\right)
                 \sum_{C\ {\rm escaping}}d_C^r +o(1),
 \end{split}}                                                       \tag{5}
$$
uniformly over the dates. Here $\Phi$ and $\phi$ are the
standard normal distribution function and density.

By §2 one may first work at a fixed common vertex w.
In a periodic component the times from w to the cycle
and around that cycle are bounded constants. Reaching a
shared endpoint requires each $t_i(w)\le n_i$. If each
arm has this much time plus the two bounded lengths, every
arm visits the whole cycle, and the first arm's endpoint
is on the cycle. Thus except on bounded clock windows,
whose probabilities tend uniformly to zero by §2, one gets
the first term of (5) for the extra cycles and zero for
the standard cycle. On an escape the endpoint condition
is exactly
$$
 t_1(w)\le n_1,\qquad
       t_i(w)-t_1(w)\le n_i-n_1\qquad(2\le i\le r).
$$
This uses the uniqueness of the time from w to any later state.
The limiting normal probabilities give the integral in (5).
The vector of the first scaled time and the scaled differences
has a continuous limiting distribution function, so the
orthant convergence is uniform. This follows also by cutting
each coordinate into a fixed fine mesh in probability and
using monotonicity. Sum the finite list and remove the
truncation by §2.

At common date n the two factors become $\Phi(u)^r$
and $\Phi(u)^r/r$, respectively, where $u=(n-t_*)/s_*$.
This proves (1). For late dates one can separate the two
contributions. For example with $r=2$, dates
$(\lfloor3t_*\rfloor,\lfloor2t_*\rfloor)$ give just the
sum of extra-cycle squares in the limit, while
$(\lfloor2t_*\rfloor,\lfloor3t_*\rfloor)$ give both sums
with coefficient one.


## 4. Weighted consequences

In (1), subtract the constant on the right from the event
indicator as a function of x. The result has the full
[GOWERS (2)–(3),(6)](GOWERS.md) conclusions. This includes
all bounded multiplicative weights, all fixed orders of
Gowers norms and all polynomial phases of fixed degree,
allowing the dates in (5) and using the corresponding
centering there for these pairs.

Indeed (4) permits truncating the common vertex to a fixed
finite list in mean absolute error. For a prescribed vertex
require the two hits and subtract the finitely many
predecessor events as in §2. Apply the clock inequalities of
§3. On the subtracted events use the clocks of the predecessor,
whose shift by one is harmless by the joint continuous limit.
For a root use the clocks to a fixed point on the cycle in
the same way. The only functions needed on hits are therefore
indicators of orthants in the two scaled clocks or the first
clock and their difference. Pass to a subsequence of extended
limits for the thresholds. Trim the Gaussian tails and smooth
each finite cut, at arbitrarily small mean absolute cost by
AFFINE §1. Approximate as in GOWERS §4. The resulting terms
are products of fixed-target characters with time frequencies
$O(1/s_*)$. The deterministic terms in GOWERS (4) thus give
precisely the independent Gaussian evaluations to $o(1)$.
Remove the approximations as there. This proves the claim.
