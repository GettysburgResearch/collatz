# Stopping the Fourier transport when an interval gets short

**PROPOSED written refinement of [INTERVAL](INTERVAL.md).**
Use that note's N, A, L, n, $\gamma,\mu$ and the same f.
We retain the sign tests at every date. For arbitrary tests
of grade and state take $n\ge L/\mu-C\sqrt L$ with any
fixed $C\ge0$. Choose
$$
  L^{1/40}\le K\le L^{1/30},\qquad F=L^{1/4},\qquad
  J=\min(n,\lfloor L/\mu\rfloor).
$$
We describe a stopped path of frequencies from the input
transform to a last frequency at a random date $\tau\le J$.
The error in the trit relation along the path is zero except
on an event of negligible probability, meaning smaller than
every fixed inverse power of L. We use
$S_{j,q}=\log_2 W_{j,q}=L-j+\gamma q$. Here are its properties.

1. At each $0\le j\le J$ we use all channels with
   $0\le q\le j$ and $S_{j,q}\ge F$. While present, the
   distribution at j of the grade q and padded frequency t
   is **dominated** by the squared transform of the vector
   $U_j$ of INTERVAL (5), up to negligible sum error.
2. We absorb all channels with $F\le S_{j,q}<F+1$ before
   the next step, and all remaining channels at J. On the
   good event every step through $\tau$ satisfies
   $$
       q_{j+1}=q_j+b,\qquad
              3^{K+1}(2t_j-3^b t_{j+1})=0\bmod1 ,
                              \qquad b\in\{0,1\}.                \tag{1}
   $$
   At each step we need only a partial coupling of the
   full squared transforms. In particular any such couplings
   below covering the continuing source probabilities
   suffice.
3. The expected cost in bits for the last frequency, to
   precision $1/W_{\tau,q_\tau}$, is $O_C(\sqrt L)$.
   This removes the endpoint cost $O(\sqrt L\log L)$ from
   INTERVAL §5. The interior cost in that proof separately
   depends on K.

All analytic dependencies are those of INTERVAL. The
construction avoids trying to track the real trajectory of
an input after it visits a short interval.

## 1. Widths

Use
$$
  R_{j,q}=\min(S_{j,q},n-j),\qquad R_j=\min(L-\mu j,n-j).
$$
Then $R_j\ge\mu(J-j)$, and
$$
 \sum_{q:S_{j,q}\ge F}\pi_j(q)(1+R_{j,q})^{-1/2}
                        \ll(1+R_j)^{-1/2}.                       \tag{2}
$$
To see this it suffices to replace R by S on the left
and by $D=L-\mu j$ on the right, since $(1+n-j)^{-1/2}$
can be added separately. At j zero this is immediate.
For $S\ge D/2$ it is trivial. Below $D/2$ the binomial
point bound is $O(j^{-1/2}\exp(-c_0 D^2/j))$ for some
absolute $c_0>0$. Summing the inverse square root over
the spaced values of S gives $O(\sqrt{1+D})$ before
that factor. This proves (2).

## 2. One-sided transfer

Define $D^{(K)}_{j,q}$ at **all** grades by INTERVAL (4),
including $j<K$, where every word of length j has its
exact grade. Use $M_{j,q}$ and $U_j$ of INTERVAL §§1–2
with the present K, on channels $S\ge F$. At every j the
total squared norm is at most one plus negligible error
by periodic averaging, and it equals one at j zero.
We do not assert that it is always close to one.

Let x be $U_j$ restricted to the continuing channels
$S_{j,q}\ge F+1$, and y be all of $U_{j+1}$. Use V
as in INTERVAL (6), restricted to these rows, but in the
denominator $r'$ include **both** possible incoming
channels with their full densities, retained or otherwise.
Grades outside $0,\ldots,j$ have density zero. For every
continuing row both target grades have width at least
$2^F$. In particular
$$
            \|V\|\le1,\qquad
            \|x-Vy\|_2\ \text{is negligible}.                    \tag{3}
$$
The norm bound follows by summing the squared ratios
entering each target, which now gives at most one.
For approximation the full incoming sum at each target
is $D^{(K+1)}_{j+1,q}/W_{j+1,q}$ by [RECOVERY (5)](RECOVERY.md).
That formula holds by appending one step even when $j<K$.
Replace $D^{(K)}$ by $D^{(K+1)}$ in y. This changes y by
negligible norm by the proof of RECOVERY (6), applicable
here with auxiliary length $2^{10L}$ at any $j+1\le J$.
Indeed either cutoff there is between fixed positive
powers of L, every auxiliary width has binary log at
least $4L$ and the proof of INTERVAL (3) permits all
grades. Passing back from period averages on each present
channel costs negligibly since $K=o(F)$. Now V pulls
back to x on the continuing channels, except at the
interval boundaries as in INTERVAL (7). The $O(1)$
endpoints per channel cost negligibly by $3^{K+1}/2^F$.
The same argument bounds sources outside the real intervals
that map into target intervals, including the change of
representatives on the padded cyclic groups.

Take the squared transforms of x and y. The Hall estimate
of INTERVAL §3 needs no lower bound on their total masses.
For every subset of source coordinates the excess over
the mass of its neighbors is negligible by (3), so there
is a partial transport from the continuing sources into
the targets missing only negligible source mass. All used
edges satisfy (1) by the same periodicity as in INTERVAL (8).
Start with the mass-one transform at time zero. At each
date absorb on the specified channels, and restrict the
partial transport at each remaining source coordinate
in proportion to the mass present. The resulting mass
at each target is at most the full squared transform there.
Any uncovered mass can be marked as a failure. Summing
over dates leaves negligible failure probability. This
proves the domination and (1). The separate coupling to
the length-N input grid, INTERVAL (9), still costs
$O(L^{-5})$ in failure probability. It can be kept out
of the path until coding the input frequency.

## 3. Tail and description at exit

Put $a_j=\operatorname{center}(3^{K+1}t_j)$. Then
$$
  \Pr(j\le\tau,\ |a_j|\ge2^{-s})
      \ll\min\left(1,\sqrt{\frac{1+s+K}{1+R_j}}\right)
                               \qquad(s\ge1).                    \tag{4}
$$
Indeed at each retained grade use the argument of
INTERVAL §4 with $R_{j,q}$ in place of $R_j$ and
$m=\lfloor R_{j,q}/8\rfloor$. When $1+s+K$ is larger
than a sufficiently small fixed fraction of $1+R_{j,q}$,
use the total mass $\pi_j(q)$ plus negligible error.
Otherwise the periodic and translation boundaries cost
negligibly by $S\ge F$, and both the Haar no-fusion
probability and the final frequency bound are weighted
by $\pi_j(q)$. Summing by (2) proves (4).

Code $\tau$ and $q_\tau$ in $O(\log L)$ bits. At an
exit before J the precision to store $t_\tau$ modulo
one costs at most $F+O(1)$ bits. At J, if $n\ge L/\mu-C\sqrt L$,
the cost summed over present channels is bounded by
$$
             O(1)+\sum_q \pi_J(q)(S_{J,q})_+
                          \ll_C \sqrt L,                          \tag{5}
$$
using the first absolute moment of the binomial deviation.
The point-mass error from period averaging is negligible
even with a factor $O(L)$ on every grade. In the other
case $J=n$ with a terminal sign. Use INTERVAL §5 on each
channel. Even its entirety contributes negligible weight
outside the arcs specified there after summing the channels.
Specifying the arc and the offset at precision $1/W$
costs $O(K+1)$. If necessary one can handle those exceptional
frequencies literally for $O(L)$ bits. This proves the
expected cost bound. Multiplying the terminal frequency
by $3^{K+1}$ to code the centered value instead needs
at most $O(K+1)$ further bits of precision.

The proof uses any dominated flow on the stated channels.
The estimates (4)–(5) are marginal bounds and require
no conditional independence between adjacent edges.
