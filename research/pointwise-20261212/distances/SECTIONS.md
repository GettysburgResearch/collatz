# No bounded additive triple of rounded distances

**Proposed written theorem.** Fix any irrational $\alpha$ in $(0,1)$.
Let $u_{t+1}=\{u_t+\alpha\}$ and
$$
 b_t=1+\lfloor u_t+\alpha\rfloor,\qquad
 R_b(d)=\left\lfloor\frac{2^b d+1}{3}\right\rfloor .
$$
A path of distances satisfies $d_{t+1}=R_{b_t}(d_t)$. All paths in
a comparison use the same $u_0$. There is a finite, uniform $N(D)$
such that **any** identity
$$
                 \sum_{i=1}^k a_i d_t^{(i)}=0
                     \quad(0\le t\le N(D))                          \tag{1}
$$
among paths in $\{1,\ldots,D\}$ has $\sum_i a_i=0$. Here the
coefficients are real, and neither their number nor their size enters
the bound. In particular three positive paths cannot satisfy
$d^{(1)}_t+d^{(2)}_t=d^{(3)}_t$ over that interval. A bound for $N(D)$
is given in §2.

For the Collatz application take $\alpha=\log_2 3-1$ and read the
windings **backwards**. This rules out a cluster of three folded paths
of bounded diameter on a sufficiently long common rotation schedule.
It does not require an assumption on how the two tags are distributed.
The proof also applies to paths in the rounded recurrence unrelated
to any Collatz orbit.

## 1. A unit discrepancy at the cut

Suppose $f:[0,1)\to\{1,\ldots,D\}$ is constant on each of finitely
many intervals, has possible interior jumps only at $\{j\alpha\}$
for **positive** j, and satisfies
$$
    f(\{u+\alpha\})=R_{1+\lfloor u+\alpha\rfloor}(f(u))             \tag{2}
$$
away from the endpoints. We claim
$$
                         2f(1^-)-f(0^+)=1.                         \tag{3}
$$

The input $1-\alpha$ for the cut is not a jump, by irrationality.
Call the common input value v. Then $f(1^-)=R_1(v)$ and
$f(0^+)=R_2(v)$. The left side of (3) is $0,1,-1$ for v congruent
to $0,1,2$ modulo three, respectively. If it were nonpositive, we would
have
$$
 f(\alpha^-)=R_2(f(1^-))\le R_1(f(0^+))=f(\alpha^+).
$$
At every subsequent rotation of this point the same multiplier is
used on both sides, so the inequality propagates by monotonicity.
This accounts for **every** possible interior jump. Thus
$f(0^+)\le f(1^-)$, impossible since $0<2f(1^-)\le f(0^+)$.

[Seam.lean](Seam.lean) checks the arithmetic of the rounded difference,
the whole sign argument in (3) given the limit relations and a finite
list crossing the jumps, and the contradiction for an additive triple.
The construction of the profiles from arbitrary finite trajectories
below is written mathematics.

## 2. A finite bound via ranks of the ending distances

A word of length m records m consecutive values of b. Write $U(m)\ge m+1$
for a length such that **every** rotation word of length $U(m)$ contains
all rotation words of length m. Use $U(0)=1$. Such a length exists.
Indeed m-letter words are constant on the half-open arcs cut by
$\{-j\alpha\}$ for $0\le j\le m$. A finite initial orbit that meets
every open arc of length equal to the shortest gap works simultaneously
for every translate. For example take the first q orbit points where
q is a continued fraction denominator larger than four times the
reciprocal of the shortest gap, and use $U(m)=q+m$. Comparison to
the q-grid moves each point by at most $1/q$. Alternatively find
any q by checking the largest gap of a finite orbit.

For a word w let $A(w)$ be the possible final values of one path
reading w and staying in $[1,D]$ throughout, including its initial
value. Assume $D\ge1$. Every set contains 1. The maps are
nondecreasing. For words v,w and a letter b we have
$$
 A(vw)\subset A(w),\quad |A(vw)|\le |A(v)|,\quad
                  A(wb)=R_b(A(w))\cap [1,D].
$$
These follow by restriction to a subpath and determinism. Let $r(m)$
be the minimum of $|A(w)|$ over rotation words of length m. This is
nonincreasing and $r(0)=D$.

Set $m_0=0$, $L_i=U(m_i)$, $m_{i+1}=L_i+1$ for $0\le i<D$. Then
for some i we have $r(m_i)=r(m_{i+1})=r$. Set $L=L_i$. Every rotation
word of length L or $L+1$ has exactly r ending values. In fact it
contains a minimizing $m_i$-word, so there are at most r. The reverse
inequality follows from the minimum at length $L+1$.

For a word w of length L and an allowed next b, $A(wb)$ thus equals
$A(w')$ where $w'$ is its L-letter suffix. Moreover $R_b$ maps
$A(w)$ bijectively onto that set **in increasing order**.

For each $1\le j\le r$ take the j-th smallest ending value of the
L-letter past of a point u on the circle and call it $f_j(u)$.
The preceding paragraph proves (2). The only possible interior
jumps of this past are at $\{h\alpha\}$ for $1\le h\le L$.
Thus every $f_j$ satisfies (3).

One uniform choice is now
$$
                      N(D)=\max_{0\le i<D}(L_i+U(L_i)).
$$
In any path of that length each distance follows a single rank
from time L onward. Every L-letter past occurs there, so (1) holds
for the corresponding profiles at all points of continuity.
Take twice the left limit at 1 minus the right limit at zero.
By (3) the result is $\sum_i a_i=0$ as asserted.

## 3. Folded Collatz paths

In backward order the integer labels of a common two-tag calendar obey
$$
                 2^{b_t}Y_t=3Y_{t+1}+c_t,\qquad c_t\in\{1,2\}.
$$
For any two with $Y_t<Y_t'$ the order stays strict, and subtraction
gives $Y_{t+1}'-Y_{t+1}=R_{b_t}(Y_t'-Y_t)$. Indeed the two tags differ
by at most one. The three distances between three ordered labels would
give the forbidden additive triple if the overall span remained at
most D through $N(D)$ transitions. No absolute size bound on the labels
is used.

For a direct example of the hypotheses, take forward odd segments
$x_{j+1}=(3x_j+1)/2^{a_j}$, $s\le x_j<4s$, folded to $Y_j=c_j x_j$
in $[2s,4s)$. If $g_j=\log_2 c_j$, the forward winding is
$b_j=a_j+g_j-g_{j+1}$ since $2^{b_j}Y_{j+1}=3Y_j+c_j$.
On **any fixed length** and for sufficiently large s, three such
segments with their labels at each common date within D of one another
have identical windings. Two candidate numerators differ by at most
$3D+1$, and their next labels differ by at most D, so two different
powers of two in the denominators are impossible. The range gives
$b_j\in\{1,2\}$.

For completeness, the common forward schedule over this fixed length
is a rotation word for large s. The partial sums of $b_j-1$ are the
floors of
$$
 \log_2(Y_0/(2s))+j\alpha+
       \sum_{i<j}\log_2(1+1/(3x_i)).
$$
The last term is uniformly $O(N(D)/s)$. The unperturbed breakpoints
are finitely many distinct points on the circle. For large s at most
one floor can change. Increasing the intercept by that date's error
gives all required floors together, including at date zero.
A finite rotation word is still a rotation word in reverse order.
Indeed choose an intercept off all breakpoints and reflect the terminal
angle through zero, using $\lfloor -v\rfloor=-1-\lfloor v\rfloor$
away from integers. This proves the assertion for the backward
schedule. Consequently the three segments cannot stay distinct and
so close over that length.

The argument uses the difference rounding from
[the fourfold rank calculation](https://github.com/GettysburgResearch/collatz/blob/0c3421e701ba3bb7b269a83c2076ef1175161b90/research/pursuit-20261211/orbit/ORDER.md).
Here the paths need no cyclic ordering or closure. The dependence of
$N(D)$ on D is large. The argument neither bounds growing gaps at
cycle scales nor excludes a single escaping path.
