# Coding the lift phases at the two biases

**PROPOSED written lemmas.** This is the local part of the
proof in [BARRIER](BARRIER.md). We use [CLOCKS](CLOCKS.md),
including its finite component estimate (6) and the arguments
in [PR 231, FINITE][F]. Logs are natural.

## 1. Parameters and one clock

Suppose
$$
 \tfrac12<p<1,\qquad 1<v<2,\qquad
 (1-p)^v+3^{v-1}p^v=1,\qquad q_*=\frac v{v-1},\qquad
 \theta=3^{v-1}p^v>\alpha_0=\frac{\log2}{\log3}.                 \tag{1}
$$
In particular $p<\alpha_0$, by strict convexity in v as in
[TILTED](TILTED.md). For a bit frequency u write H for its
binary entropy, I for $D(u\Vert p)$, J for $D(u\Vert\theta)$,
and $c(u)=u\log3-H(u)$. The key cancellation is
$$
        c(u)-q_*I(u)=-(q_*-1)J(u).                              \tag{2}
$$

Take the clocks $t=(r,h)$ of [TILTED §2](TILTED.md) with L
bits, the first pair separately counted. Use $u=r/L$,
$M=2^L,\ Q_t=3^r,\ d_t=\binom{L-2}{r-h}$, and $\pi$ for
the clock law. The true squared Fourier mask is $w_t$.
The list of size $d_t$ fixes one choice of the initial
pair, and the swap mask can only decrease w from the squared
mask of this list. Uniformly over clocks,
$$
 \log d_t=L H(u)+O(\log L),\qquad
                    -\log\pi_t=L I(u)+O(\log L).
$$
In fact fixing two slots changes the count of words of a
specified weight by at most a factor $L^2$.

Use $q_L=q_*-1/L$ for large L. Consider any stationary ergodic
**probability** law of the lifted paths of [CLOCKS](CLOCKS.md),
with clock law $\gamma$ at one date. The lifts here may start
anywhere and have no first-jump condition. Write x for the
phase at date zero, $x'$ for the next phase, and a for the label
so $Q_t x'=M x+a$. Take the fields and realized entropies
$h_0,k_0$ of CLOCKS §2. Use the score
$$
 \Psi=\mathbb E[h_0-k_0+\log w_t(x')]
                          -(q_L-1)D(\gamma\Vert\pi).               \tag{3}
$$
A marked score omits $h_0$. Then
$$
 \Psi\le (\mathbb E_\gamma\log(Q/d))_+-q_L D(\gamma\Vert\pi)
       \le L[(\mathbb E c(u))_+-q_*\mathbb E I(u)]+O(\log L).     \tag{4}
$$
The first bound is [CLOCKS (6)](CLOCKS.md), the second uses
$H(\gamma)=O(\log L)$. In particular $\Psi\le O(\log L)$ by
(2). For a marked score we also have $\Psi\le-q_L D(\gamma\Vert\pi)$.

## 2. Local coding lemma

Take any sequence of such components with $L\to\infty$ and
$\Psi\ge-o(L)$. By (4), passing to subsequences if necessary,
one of two cases holds.

* Low frequency. The normalized grade u converges in probability
  to p.
* High frequency. It converges in probability to $\theta$.

Indeed when $\mathbb E c(u)\le0$ use I, and when positive use
J. Only the low case is possible for marked scores.

**Lemma.** Fix a sufficiently small $\epsilon>0$. There exist
two kinds of code for a phase $x'$ given t. A code uses one
of the following sets of cells of the circle. Here and below,
costs are lengths of binary prefix codes multiplied by $\log 2$.

* A low code requires $|u-p|<\epsilon$, $Q_t<M$. It specifies
  a cell of length $1/M$ at cost at most $\epsilon L$.
* A high code requires $|u-\theta|<\epsilon$, $Q_t>M$. It
  specifies a cell of length $1/Q_t$ at cost at most
  $$
             q_L(-\log\pi_t)-\log w_t(x')+\epsilon L .           \tag{5}
  $$

The sets where the codes are applicable may be taken **open**
in $x'$. In the low case the low code is applicable with
probability tending to one. In the high case the same holds
for the high code. For fixed $\epsilon$ the codes depend only
on L and the data (1). Both codes may use a uniformly bounded
extra cost for choices of representatives at the ends of cells.
One may require $x'$ to lie in a specified cell containing it,
using half-open cells for the coding and larger closed cells
when bounding the masks.

This also codes **labels** in a long segment. If both $x,x'$
can be coded with the same kind, then given the two cells
and t there are $O(1)$ possibilities for the integer a.
Indeed the input cell has length at most $1/M$ and the output
cell has length at most $1/Q_t$. Thus a consecutive string
of such labels needs only the individual phase codes once
each plus bounded overhead per date. This remains true when
the incoming phase of the segment is initially unknown.

## 3. Reveal some intermediate counts

Divide the last $L-2$ slots into m consecutive portions as equal
as possible. Choose m fixed and large, depending on $\epsilon$
and (1). Give the vector U of their counts, with conditional
law $\tau_U=d_U/d_t$ where $d_U$ is the product of the
corresponding binomial coefficients. Given U the digit list
is uniform with $d_U$ choices, always keeping the initial pair
fixed as for $d_t$. Its normalized Fourier mask in absolute
value is $A_U(x')$. This factors over portions, because a
portion's coefficients depend on the preceding counts and
its own bits. Write $A_{U,j}$ for each factor. Then
$$
  \sqrt{w_t(x')}\le A^+(t,x')=\sum_U\tau_U A_U(x') .
$$
Take the conditional probability $\lambda_U=\tau_U A_U/A^+$
at each date. On the null set of vanishing $A^+$ one can define
it arbitrarily, since we only use it for finite scores. Put
$D'=\mathbb E D(\lambda\Vert\tau)$. Adjoin U to the process by
sampling independently at all dates conditional on the path.
This extension is ergodic, being a factor of the original
process times an independent Bernoulli shift. Then
$$
 \mathbb E\log w\le\mathbb E\log A_U^2-2D',\qquad
          \mathbb E\log d_U
     =\mathbb E\log d_t-D'-\mathbb E H(\lambda).                 \tag{6}
$$
The extra factor two is useful.

Here is the entropy bound when we use the enlarged clock
$(t,U)$. For any list obtained by fixing whole portions in
the conditional list and leaving all the others free, with
size d' and absolute Fourier mask A', we have
$$
       \mathbb E h_0+\mathbb E\log (A')^2
              \le O_m(\log L)+(\mathbb E\log(Q/d'))_+.           \tag{7}
$$
In fact on l successive dates $l\mathbb E h_0$ is at most
the joint entropy of their labels and clocks conditional
on the original past including the initial phase. Give all
enlarged clocks at cost at most $l\,O_m(\log L)$. The entropy
of the remaining labels plus the expected sum of log squared
masks is bounded by the expected log unrestricted lift sum
from phase zero, by the variational inequality and maximality
at zero. Apply [CLOCKS (7)](CLOCKS.md) after division by l
and let l go to infinity. The enlarged clocks have an ergodic
marginal, the remaining lists have distinct residues modulo M,
and the grade-zero digit is still zero. The same proof ignores
$h_0$ for a marked score.

First take the full conditional list in (7). Since
$\mathbb E k_0\ge D(\gamma\Vert\pi)$, (6)–(7) give
$$
 \Psi\le O_m(\log L)+
   (\mathbb E\log(Q/d_t)+D')_+-2D'-q_L D(\gamma\Vert\pi).
$$
The right side is bounded by $O_m(\log L)-D'$ by (4)
and its estimates. Thus $D'=o(L)$ in either case. In
particular U is typical with high probability in the
following sense. For any fixed tolerance, every portion
has frequency within that tolerance of u. Indeed the
conditional reference weights $\tau_U$ have exponential
tails for failure at u bounded away from zero and one.
Use iid bits of mean u conditioned on the total and
the first-pair count, which costs only a polynomial. The
divergence $o(L)$ transfers the assertion to $\lambda$
by the binary event bound, and u converges in probability
to one of the two interior frequencies.

## 4. High frequency

Take m large and the tolerance in the preceding test small.
For every such typical U with u close enough to $\theta$,
$$
        \log d_U\ge L H(u)-\eta L,\qquad
                0\le d\le Q e^{\eta L}                           \tag{8}
$$
for each integer digit d of the list, where $\eta>0$ can
be arbitrarily small. The first inequality is the
binomial estimate and continuity. For the second, the
partial counts through i slots differ from ui by at most
the tolerance times L plus $L/m+O(1)$. Each term in the
digit is $3^{r_{i-1}}2^{L-i}$, with $r_{i-1}$ ones
preceding i. Since $u\log3>\log2$, its log is at most
$\log Q+O((1/m+\text{tolerance})L)+O(1)$. Sum over i.

Let $F_t(x')$ be the maximum of $A_U(x')^2$ over these
typical U, using zero for an empty maximum. Use the high code
on $w_t(x')>0,\ w_t(x')<9 F_t(x')$ in the allowed grade range,
shrinking the grade neighborhood if necessary. This has
probability tending to one. Otherwise the posterior
$\lambda$ on typical U has mass at most $1/3$, contradicting
its convergence in mean to one.

On cells J of length $1/Q$, let $m_J$ be the supremum
of $F_t$ over the cell. We have
$$
 \sum_J m_J\le
      \sum_{U\ {\rm typical}}
          (Q+4\pi Q e^{\eta L})/d_U .
$$
In fact for a trigonometric polynomial P of frequencies
bounded in absolute value by N, the sum of the suprema of
$|P|^2$ is at most $Q\int |P|^2+\int|(|P|^2)'|$.
The last integral is at most $4\pi N\int|P|^2$ by
Cauchy–Schwarz and orthogonality. Apply (8) to the normalized
digit sums, which have square integral $1/d_U$.
The log of the displayed sum is thus at most
$L c(u)+2\eta L+O_m(\log L)$. By (2) this is at most
$q_L(-\log\pi_t)+2\eta L+O_m(\log L)$.
A prefix code with probabilities proportional to $m_J$
gives (5) on taking $\eta<\epsilon/4$.
## 5. Low frequency

Now $c(p)<0$. In (7) remove one entire portion j by fixing
its bits to one permitted choice. The new mask is the
product of the other factors, and $\log d'$ decreases
from $\log d_U$ by at most $(L/m+1)\log2$. For m large
enough $\mathbb E\log(Q/d')<0$ by (6) and $D'=o(L)$.
Combining (6)–(7) again gives
$$
        -o(L)\le\Psi\le O_m(\log L)+\mathbb E\log A_{U,j}^2 .
$$
Thus the expected log of the product of all m factors is
$-o(L)$. By the identity $\mathbb E\log A^+
=\mathbb E\log A_U-D'$ we have
$$
                       \mathbb E[-\log A^+]=o(L).                 \tag{9}
$$
This holds also in the marked case.

We show that for sufficiently small $\xi>0$, the set
$A^+(t,x')>e^{-\xi L}$, with u in a fixed small neighborhood
of p, uses at most $e^{\epsilon L/2}$ cells of length $1/M$.
This will prove the low assertion by (9).

For a word of the list, with cumulative counts $r_i$, write
$$
       \varphi_i=\langle 2^{L-i}3^{r_i} x'\rangle ,
       \qquad 0\le i\le L ,
$$
where brackets choose the centered representative. In each
portion take disjoint successive pairs of positions starting
on the left, dropping the last position if needed. For a
pair $j,j+1$ put $z_j=2^{L-j-1}3^{r_{j-1}}x'$. Conditional
on the number of ones in each such pair, the Fourier
absolute value has a factor $|\cos(\pi z_j)|$ for every
mixed pair, by independent swaps. Consequently
$$
      A^+(t,x')\le
           \mathbb E_{\rm list}\prod_{j\ {\rm mixed}}
                                      |\cos(\pi z_j)| .           \tag{10}
$$
This is a bound for the upper mask itself since conditioning
on all pair counts and unpaired bits refines U.

Choose a small $\delta>0$. Call a pair active if
$\|z_j\|_{\mathbb R/\mathbb Z}>1/60$. This test is known
before the pair. Under iid bits of mean u, the expected
factor for an active pair conditional on the past is at most
a constant $a_0<1$ uniformly in the grade range. Thus the
expected product on paths with at least $\delta L$ active
pairs is at most $a_0^{\delta L}$. Indeed multiply the
product by $a_0^{-1}$ at each active test to obtain a
nonnegative supermartingale. Prescribing the total and the
first two slots costs $O(\sqrt L)$ by the binomial estimate.
By (10), if $A^+>e^{-\xi L}$ for small enough $\xi$ there
must exist a word with fewer than $\delta L$ active pairs.

On every inactive pair both $|\varphi_{j-1}|,|\varphi_j|$
are at most $1/10$, by the multipliers 4 and $2\cdot3^{b_j}$
on $z_j$. For this word the integers
$$
                c_i=2\varphi_i-3^{b_i}\varphi_{i-1}
$$
are bounded by 3 in magnitude and vanish except at
$O(\delta L+m+1)$ dates. Yet
$$
  \sum_{i=1}^L 2^{i-1}3^{r-r_i} c_i
      =M\varphi_L-Q\varphi_0
      =Q\,\operatorname{nint}(M x')-M\,\operatorname{nint}(Qx'),
$$
where nearest integers use the same centering convention.
The sum therefore determines the nearest integer to $Mx'$
modulo M by coprimality. Its possibilities number at most
$\exp(o_{\delta\downarrow0}(1)L+o_L(L))$ for fixed m.
Indeed give the sparse positions, their values, and the
nondecreasing prefix counts $r_i$ at just these positions.
For s positions the last list has at most $\binom{L+s}{s}$
choices. Taking $\delta$ small proves the cell bound and
completes the lemma.

[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
