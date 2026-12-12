# A signed harmonic sum for every first-visit clock

**PROPOSED written proof.** This uses the trit comparison in
[MARKED](MARKED.md), hence Tao's white-point estimate. The inverse-row
sums range over the **actual** inverse tree, including unbounded
times. The statement controls all clock
levels and all targets simultaneously.

Use [the binary section](RULES.md), representing the positive odd
integer $2x+1$ by $x\ge0$. Take a set $V$ of nonnegative integers
with the following sparsity for some constants $C,\eta>0$:
in every interval of N consecutive nonnegative integers there are
at most $CN^{1-\eta}$ points of V. Allow V to be infinite.
From x, stop at the first visit to V, including at time zero.
Let $L(x)=(y,d)$ record the point hit and the number of C moves
strictly before arrival. If no visit occurs use a null mark.
Use $\mathbf e_{L(x)}$ for the corresponding unit vector in
$\ell^1(V\times\mathbb N)$ and the zero vector for a null mark.
Write $J$ for shifting a mark up one in the second coordinate
and $c(x)=1_{x\bmod4=2}$. Let $H(x)=3x+2$.

Set
$$
 A_{yd}=\sum_{x:L(x)=(y,d)}\frac1{H(x)},\qquad A_{y,-1}=0.
$$
Then
$$
          \sum_{y\in V}\sum_{d\ge0}|A_{yd}-A_{y,d-1}|
                              \ \ll_{C,\eta}\ 1 .                   \tag{1}
$$
In particular the vectors $A_{\cdot d}$ have a limit in
$\ell^1(V)$, and $\sum_y\sup_d A_{yd}$ is bounded. In
[the renewal calculation](RENEWAL.md) the limit is identified
with the natural first-hit frequencies multiplied by $\log(4/3)$.
All logarithms without a subscript here are natural.

## 1. Which targets are allowed?

A single target, or any subset of the odd representatives of
a single shortcut trajectory, is allowed. For the latter use the
elementary interval packing argument of [CLOCK §3](CLOCK.md#3-the-only-analytic-input-and-a-transfer-inequality).
We need no second moment estimate here.

Most importantly take
$$
               V_*=\{x:F^j x\ge x\ \text{for every }j\ge0\}.
$$
Every path has a first global minimum, even an unbounded escaping
path. The stop at $V_*$ is exactly that visit. To check sparsity,
use $q=\lfloor(\log_2 N)/8\rfloor$ complete odd transitions.
Except at $O(N^{1-\epsilon})$ inputs their total division count S
satisfies $1.9q\le S\le 4q$, by the fair-bit period comparison
and geometric tail argument in [MARKED §4](MARKED.md#4-from-the-marked-law-to-ordinary-odd-inputs).
For the lower bound on S, apply a lower-tail estimate to the sum
of q positive geometric variables. At the resulting complete
epoch the represented odd integer is at most
$$
              (3/2^{1.9})^q(2x+1)+(3/2)^q .
$$
For large N this is less than $2x+1$ if $x\ge\sqrt N$. The
remaining small inputs are sparse as well. All estimates are
uniform in the translation. This proves the assertion for $V_*$.

## 2. A vector-valued cancellation

For any $I$ of N consecutive inputs and each trit $r$, we have,
for all $B>0$,
$$
 \left\|\sum_{x\in I}(1_{x\bmod3=r}-1/3)\,\mathbf e_{L(x)}
                      \right\|_1
        \ll_{B,C,\eta} N(1+\log N)^{-B}.                            \tag{2}
$$
Use $q=\lfloor\delta\log_2 N\rfloor$ with a sufficiently small
positive constant $\delta\le1/8$. If no visit takes place strictly
before the q-th complete odd transition, then
$$
                 \mathbf e_{L(x)}=J^D\mathbf e_{L((Y-1)/2)}
$$
in the notation of MARKED. The right side is an arbitrary function
of the actual endpoint and erasure count of norm at most one.
The model of MARKED makes the source trit exactly independent
and uniform.

For the cost of early hits, discard $S>4q$ at a power saving.
All initial F paths left have length at most $4q$ up to the
specified epoch, since a gap g takes at most g moves. For each
prefix, the output is injective as a function of x on its domain.
Its range lies in an interval of length at most
$2+N(3/2)^{4q}$. Use the sparsity of V and sum over at most
$3^{4q+1}$ prefixes. For sufficiently small $\delta$ this costs
$O_{C,\eta}(N^{1-\epsilon'})$ with $\epsilon'>0$ depending
only on $\eta$. This proves (2). In particular the early
exception estimate allows the true first-visit convention.

## 3. The defect of the independent walk

Let $\mu$ put the vector mass $\mathbf e_{L(x)}/H(x)$ at
$t_x=\log H(x)$ for each x. Its norm on any unit interval is
uniformly bounded, and it vanishes on the negative axis. Define
the probability kernel, acting by translation in the real coordinate
and by the indicated operator on marks,
$$
 K=\tfrac14\delta_{\log(4/3)} I+
   \tfrac12\delta_{\log(2/3)} I+
   \tfrac14\delta_{\log4} J,\qquad R=\mu-K*\mu .                    \tag{3}
$$
Here I denotes the identity operator. The atomic signed measure
R need not have finite total variation on the line. For every
compactly supported continuously differentiable scalar function f,
however, $g=f*R$ is continuous, vanishes sufficiently far to the
left, and obeys for every $B>0$
$$
               \|g(t)\|_1\ll_{f,B,C,\eta}(1+|t|)^{-B}.              \tag{4}
$$
For fixed support the constant can be taken proportional to
$\|f\|_\infty+\|f'\|_\infty$.

In fact the inverse branches at z are $E(z)$ and, if present,
$Q(z)$ from RULES. Their heights are respectively $4H(z)$
and $(H(z)-1/2)/a(z)$, with
$$
              a(z)=\begin{cases}3/4&z=0\bmod3,\\
                         0&z=1\bmod3,\\
                         3/2&z=2\bmod3.
                     \end{cases}
$$
Ignore the branch with $a=0$. At a source $x\notin V$ the
label satisfies $\mathbf e_{L(x)}=J^{c(x)}\mathbf e_{L(Fx)}$.
At $x\in V$ the error in putting the right side in its place is
the vector
$$
       B_x=\mathbf e_{(x,0)}-J^{c(x)}\mathbf e_{L(Fx)} .
$$
Its actual contribution to R is $B_x/H(x)$ at $t_x$.
This contribution after smoothing at t is $O_f(e^{-\eta t})$
at large t by sparsity. The E branch gives exactly the J term
of K. In the Q branch replace $H(z)-1/2$ by $H(z)$ in the
weight and logarithm. After smoothing the cost is
$O_f(e^{-t})$, since $H(z)\asymp_f e^t$ for contributing z.
Now (2) on each of the two trit classes gives the first two
terms of K with error (4). For clarity, on a block of length
$M\asymp_f e^t$, a prefix of length below $\sqrt M$ has
trivial discrepancy $O(\sqrt M)$. For longer prefixes use (2).
Partial summation costs $O_f(1/M)$ from the supremum and total
variation of $f(t-\log(H(z)/a))/H(z)$ for each fixed $a>0$.

## 4. Integrating the signed source

Suppose $\int f=1$. There is an explicit vector
$$
 \begin{split}
 r=\int_{\mathbb R} g(t)\,dt
   &=\sum_{z\ge0}\left(\frac{a(z)}{H(z)-1/2}-\frac{3/4}{H(z)}
                  \right)\mathbf e_{L(z)}
                 +\sum_{x\in V}\frac{B_x}{H(x)},                  \tag{5}\\
 4r_{yd}&= A_{yd}-A_{y,d-1}.
 \end{split}
$$
The first sum is in increasing z. Its tail from M on has norm
$O_{B,C,\eta}((1+\log(M+1))^{-B})$ for all B. To see this, the
replacement in the reciprocal costs $O((1+z)^{-2})$ and the
remaining coefficients are centered functions of one trit divided
by H. Apply (2) by partial summation over dyadic blocks, taking two
extra powers. The second sum is absolutely convergent by sparsity.

For a precise interchange in (5), group the smoothed Q and
subtracted I terms of §3 by dyadic z. Each group's support
has bounded length in t and (2) gives a summable bound for
its integrated norm, also for partial groups. Thus we may
integrate by groups. For the last equality of (5) each $A_{yd}$
is finite separately by [COVER](COVER.md), taking $t=4,r=7/4$
there and summing the geometric tail on dyadic blocks. Thus in
each coordinate we may also integrate (3) directly. This gives
the difference divided by four. Equation (4) now gives (1).

If $V=V_*$, summing (5) over all labels removes every boundary
term and every history indicator. The scalar sum equals
$\tfrac14\log(4/3)$, also obtained from the normalization in
RENEWAL. When $V=\{0\}$ the boundary term at zero vanishes
identically. The indicator in the first sum then restricts it
to inputs which eventually reach zero. Whether both sums have
the same value is the individual-orbit issue addressed next.
