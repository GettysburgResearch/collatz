# Exception counts for polynomial predictions on one orbit

**PROPOSED, source-qualified written result.** This combines the
window construction of
[PR 233, LOCAL](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/LOCAL.md)
with the quantitative Subspace Theorem as in
[PR 233, SPANS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SPANS.md).
The estimate on the number of bad scales does **not** need the
OpenAI preprints. A separate conclusion about their locations uses
[short tangent vectors](../cycles/TANGENT.md). All logarithms are
binary except $\ln$.

Follow any positive odd start $x=X_0$ through n odd departures:
$$
   2^{1+u_j}X_{j+1}=3X_j+1,\qquad X_{j+1}\text{ odd}.
$$
Set $r_j=\sum_{i<j}u_i$, $s_j=\#\{i<j:u_i>0\}$ and
$B_n=2^{n+r_n}3^{-n}(X_n+1)$.

## Theorem

Fix the degree $d\ge1$. For every integer $K\ge1$ there is a set of at most
$$
                        2^{C K\log(2K)}                            \tag{1}
$$
dyadic scales, for an absolute effective C, with the following
property. For **any** integer scale parameter W outside those
scales, take any start x, duration n and degree d integer
polynomial f with height H (largest absolute coefficient)
and leading coefficient l satisfying
$$
 r_n+\log(2H)\le W,\qquad
      \log(x+1)+\log|l|\le W/K .                                   \tag{2}
$$
Here a dyadic scale is $[2^j,2^{j+1})$, $j\ge0$.
Writing $s=s_n$ and allowing infinite log precision at a zero,
$$
 \boxed{\displaystyle
 \min\{n,\log^+(1/|f(B_n)|)\}
       \ll_d W\left((s+1)^d+\frac{(s+1)^{d+1}}{K}\right).}          \tag{3}
$$
The constant is effective and independent of K. The bad scales
can be taken common to all d with a minor adjustment of (1) to
count scales in a rescaled parameter, specified below.

In particular, consider a fixed orbit with
$\liminf n^{-1}\log X_n>0$. Suppose its real corrected height
$$
                \xi=x\prod_{j\ge0}(1+1/(3X_j))
$$
is algebraic of degree d. Then, for every $K\ge2$, the inequality
$$
                       (1+r_n)^{d+2}<c K n                         \tag{4}
$$
can hold on at most $O_{x,\xi}(2^{C' K\log(2K)})$ dyadic **n**
scales. The positive c can depend on d and the growth rate.
Consequently outside a set of dyadic scales of density zero,
uniformly for n in the other scales,
$$
 \boxed{\displaystyle
   r_n\gg_{x,\xi}
      \left(n\,\frac{\log\log n}{\log\log\log n}\right)^{1/(d+2)} .} \tag{5}
$$
For comparison LOCAL gives $r_n/n^{1/(d+2)}\to\infty$ at
**all** sufficiently large n with no rate. We quantify the
gain on a large set of scales. Algebraicity of $\xi$ is an
open extra hypothesis. Nothing in (5) rules out an orbit with
positive growth and linearly many extra halvings.

## 1. The bad window lengths

Let $L\ge1$. Call L bad at K if there are nonzero integers
$z_0,\ldots,z_L$ satisfying
$$
  2z_i=3z_{i-1}+2\sum_{j:t_j=i} c_j2^{m_j},\qquad
  1\le t_j\le L,\qquad 0\le m_j\le L,\qquad
  k\le K ,
$$
where k counts all the nonzero signed integer terms in the
window, and
$$
             \log|z_L|\le L/8,\qquad \log|c_j|\le L/(8K).
$$
In fact it is enough to bound the odd part of the endpoint
and impose $v_2(z_L)\le L$. For clarity use the displayed
simpler conditions in the proof.

Expand and **read the window backwards**. Excluding the initial
term $3^L z_0$ leaves the list
$$
             -2^L z_L,\qquad c_j2^{m_j+t_j}3^{L-t_j}.             \tag{6}
$$
The sum has 3-order at least L. Its terms are signed integers
of the form $w_i2^{u_i}3^{a_i}$ with
$0=a_1\le\cdots\le a_{k+1}\le L$, $0\le u_i\le 2L$ and
$\sum_i\log|w_i|\le L/4$. Place the marked endpoint first.
The factor $2^{v_2(z_L)}$ can instead be included in its
binary exponent in the variant just stated.

A prefix through all exponents $a_i\le j$ for $0\le j<L$
sums to $-2^{L-j-1}3^{j+1} z_{L-j-1}$ by the recurrence.
It cannot vanish. This is the only prefix condition needed,
including at repeated dates. Partition into minimal vanishing
lists and a nonempty remainder with no vanishing subsum.
For each vanishing list take the interval from its first to
last ternary exponent, omitting the last term for the estimate.
For the remainder take its first exponent to L. The intervals
cover $[0,L]$ by the prefix condition. Each retained list has
no vanishing subsum, and its sum has 3-order at least its
interval's upper endpoint. This also explains why signed
coefficients and arbitrary ties of exponents are harmless.

Put $D=K+1$. After dividing each retained list by three to
its minimum ternary exponent, some list of length $h\le D$
and interval length b satisfies
$$
  Y_i=w_i2^{u_i}3^{e_i},\quad
  0=e_1\le\cdots\le e_h\le L,\quad
  v_3(\sum_iY_i)\ge b,\qquad
  \sum_i\log |w_i|\le b\log3-hL/(2D).                              \tag{7}
$$
Indeed the interval lengths sum to at least L and the total
charges, including $L/(2D)$ per retained term, are at most
$3L/4$. A singleton would contradict $v_3(w_1)\log3\le\log|w_1|$.

## 2. Counting the dyadic L scales

We specify the quantitative step to account for the possible
disorder of the binary exponents. Use
[Evertse–Ferretti, Theorem 2.3 and Lemma 15.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
with the same coordinate-and-sum family as in SPANS, exchanging
the places two and three. Thus at three use the sum instead of
the first coordinate. All other forms are coordinates. The
combined maximal minors are zero or units so both height
parameters are one, and we may use $R=2h$. The exceptional
subspace requires a nonempty vanishing subsum and therefore
does not contain Y.

Write $\gamma=\log3$, $M=100D$. Round
$$
 U_i=\lfloor Mu_i/L\rfloor,\quad
 E_i=\lfloor M e_i\gamma/L\rfloor,\quad
 Z_i=\lceil M\log |w_i|/L\rceil,\quad B=\lfloor M b\gamma/L\rfloor.
$$
Use log upper bounds $L w_{iv}'$ for the forms with
$$
  Mw_{i,\infty}'=U_i+E_i+Z_i+2,\qquad
  Mw_{i,2}'=-U_i,\qquad
  Mw_{i,3}'=\begin{cases}-B&i=1,\\-E_i&i>1,\end{cases}
$$
and zero elsewhere. Their sum **before** multiplication by L is
at most $-h/(2D)+(3h+1)/M\le-h/(4D)$ by (7).
Each weight has magnitude at most 5. Center each column over
the h forms and divide by 64, so the column sums are zero and
the sum of their maxima is at most $30/64$. For
$Q=2^{64L}$, the twisted height is at most
$2^{-L/(4D)}\le Q^{-1/(512D)}$. These estimates use respectively
the real sizes, integrality at the other places and the two
divisibilities in (7).

For fixed h and array take $\delta=1/(512D)$. By the cited
interval theorem Q lies below $h^{1/\delta}$ or in at most
$$
                  1+10^5 4^h h^{10}\delta^{-2}\ln(6h/\delta)
$$
intervals of the form $[Q_i,Q_i^{\delta^{-1}\ln(6h)})$.
Each contributes $O(\log(2D))$ dyadic L scales, also for the
initial bounded range. The arrays have $3h+1$ entries between
0 and $200D$, so summing over them and h gives at most
$2^{O(K\log(2K))}$ dyadic L scales. Here we have not assumed
a joint monotone ordering of both exponent lists.

Alternatively assume [TANGENT (1)](../cycles/TANGENT.md).
The vectors in (7) have coordinates of log size at most $4L$
by the original total charge $L/4$. The ordinary product over
the three places for the specified forms is at most
$2^{-hL/(2D)}$. In this route one must still descend on the
computed linear subspaces. Directly, use instead the effective
joint bound [TANGENT (8)](../cycles/TANGENT.md) on the retained
list at three with $\eta=1/(16D^2)$ in binary units. The loss
relative to the first term is at least
$b\log3-v_3(w_1)\log3$. The sum of outside charges plus the
subtracted valuation is at most $\sum_i\log|w_i|$, while
$\eta\sum_i h(Y_i)\le hL/(4D^2)$, using h here also for the
height function when applied to an argument. By (7) this gives
a computable bound on L. Thus under the external tangent input
the last possible exception is bounded as well.
## 3. From windows to polynomial predictions

Put $L=64(d+2)W$. Exclude all dyadic W scales that map into
an excluded L scale. Multiplication by the fixed factor takes
each dyadic range across at most two such ranges, in either
direction. Equivalently the universal list of §2 is applied
to $64(d+2)W$.

Use $q=2/3$. For the argument we recall the construction in
LOCAL §§2–3. Form the polynomial
$$
   F(t)=x+1+\sum_{j=1}^n(2^{r_j}-2^{r_{j-1}})t^j .
$$
It satisfies $F(q)=B_n$ by telescoping, and $F(1)=x+2^{r_n}$.
Choose the sign of f for positive leading coefficient and put
$G=F f(F)=\sum_i g_i t^i$. Then
$$
 \sum_i|g_i|\le M=(d+1)H(x+2^{r_n})^{d+1},\qquad
                      \log(1+M)\le L/8
$$
by (2). Also $v_2(G(q))\ge n$. Assume $|G(q)|\le q^N$
for some integer $0\le N\le n$. For $0\le i\le N$ the carries
$$
                    z_i=q^{-i}\sum_{j\le i}g_j q^j
$$
are integers of absolute value at most $1+M$, satisfying
$2z_i=3z_{i-1}+2g_i$ for $i\ge1$. Indeed only two can occur
in their reduced denominators, and all terms omitted from the
partial sum have 2-order greater than i. The absolute bound
uses the omitted tail and $q^{-i}|G(q)|\le1$.

Let A be the support of F, with $|A|=s+1$ and $0\in A$.
Cut at $0,N$ and every point of $dA$ strictly between, where
$dA$ denotes sums of d members of A. There are at most
$1+(s+1)^d$ gaps. On the interior of any gap $[a,b]$ only
the leading power $l F^{d+1}$ can contribute. All forcing
there is nonnegative.

Write $h=b-a$. Each gap of length $h>32(W+1)$ contains at
least $h/8-2$ consecutive **steps** with both ends nonzero
and forcing positions interior. Indeed $a\in dA$ and some
$v\in A$ lies in $(h/8,h/2]$. Otherwise the odd trajectory
has no interruptions from $i=\lfloor h/8\rfloor$ over
$k=\lfloor h/2\rfloor-i$ departures, and
$$
 2^k\mid X_i+1,\qquad X_i+1\le 2^i(x+1),
$$
which contradicts $k>i+W$. Thus $g_{a+v}>0$. If no zero
occurs from a through $a+v-1$, use that portion. Otherwise
$z_{a+v}$ is strictly positive and stays positive through
$b-1$.

Partition the selected portion into successive L-step windows,
discarding a remainder of fewer than L steps. At the leading
power expand each nonconstant factor of F into its two signed
binary powers. Across **all** windows together there are at most
$2^{d+1}(s+1)^{d+1}$ terms counted with multiplicity. Their
binary exponents satisfy $m_j\le(d+1)r_n\le L$, and their
coefficients have
$$
 \log |c_j|\le\log|l|+(d+1)\log(x+1)\le(d+1)W/K\le L/(8K).
$$
By the choice of L every window must contain more than K terms.
There is no double counting of forcing positions at shared
endpoints. Including the discarded steps and short gaps yields
$$
 N\ll L\left(1+(s+1)^d+
                          2^{d+1}(s+1)^{d+1}/K\right).
$$
If $|G(q)|\le1$ take N maximal. Passing to the precision of f
costs only an absolute factor and an additive $O(W)$ since
$0<B_n\le x+2^{r_n}$. When $|G(q)|>1$ the precision of f
is already $O(W)$. This proves (3).

## 4. Transferring the scale count to the orbit

Under the positive growth assumption the product defining $\xi$
converges and $|B_n-\xi|\le C_0 2^{-\alpha n}$ for some
$\alpha>0$, by following the product to date n and bounding the
tail and the last $1/X_n$ correction. Fix a minimal polynomial f.
For all large n the left side of (3) is therefore at least
$\alpha_0 n$ for some $\alpha_0>0$ independent of K.

For each n take
$$
                     W=\left\lceil (Kn)^{1/(d+2)}\right\rceil .
$$
When $n\ge C_1 K^{d+1}$ with $C_1$ sufficiently large depending
on the fixed data, W is at least a prescribed large multiple of K.
If $1+r_n<c_0 W$ for a sufficiently small fixed $c_0>0$,
both inequalities of (2) hold. On a good W scale the right
side of (3) is at most
$$
     C_d(c_0^d W^{d+1}+c_0^{d+1} W^{d+2}/K)
                 \le C'_d(c_0^d+c_0^{d+1})n ,
$$
using $W\ge K$ and $W^{d+2}\le 2^{d+2}Kn$.
Choose $c_0$ so this is smaller than $\alpha_0 n$. Thus (4)
with $c=c_0^{d+2}$ requires a bad W scale or a small n.
Each dyadic W scale has preimage meeting $O_d(1)$ dyadic n
scales. The small n contribute $O_{x,\xi}(\log(2K))$ scales.
This gives the asserted bound for (4).

Finally group dyadic **indices** j in $[J,2J)$ with $J=2^i$
and use $K=\lfloor c_2\log J/\log\log J\rfloor$ for large J.
Taking $c_2$ sufficiently small makes the number of bad indices
there $O_{x,\xi}(\sqrt J)$. Their union has density zero by
geometric summation. On the remaining scales the failure of
(4) gives (5). This transfer does not assume smooth variation
of $r_n$ over successive dates.
