# Sharp order for trit collisions at the full closing denominator

**Explore · PROPOSED, source-qualified.** For halving schedules
in a fixed strip we bound all fixed moments of the counts in
**all** trit classes of [Nearest §3](Nearest.md). We get the
Cauchy lower bound up to a constant depending only on the
strip. The proof uses coalescence of stochastic rounding on
integers. A displacement between adjacent inputs starts at
one. If it has survived for a long time without growing large,
it has spent a positive fraction of the time at inputs with
positive rounding variance. We prove that fact deterministically.

The external number-theoretic input is finiteness of the
irrationality exponent of $\log_2 3$, for example by
[Baker–Wüstholz, Theorem 10][bw]. The interval argument
adapts the return method of [Signed §§3–4][signed].
We do not need the exponent-two hypothesis or the
Subspace Theorem.

## 1. The bound

Let $k\ge1$ and $g_0,\ldots,g_{k-1}$ be positive integers.
Put $A_j=\sum_{i<j}g_i$, $n=A_k$ and
$$
     D=2^n-3^k>0,\qquad \lambda=2^n/3^k,\qquad
             L_j=2^{A_j}3^{k-1-j}\quad(0\le j<k).
$$
Fix $F\ge1$ and assume that for every subinterval $[u,v)$
of $[0,k)$
$$
      F^{-1}\le 2^{A_v-A_u}/3^{v-u}\le F .                       \tag{1}
$$
For $a\in\mathbb Z/D$ let
$$
 N_a=\#\left\{ b\in\{0,1,2\}^k:\ \sum_{j<k} b_j L_j\equiv a
                                                       \pmod D\right\}.
$$
Then
$$
 \boxed{\qquad
   \frac{3^k}{D}\ \le\ \frac1{3^k}\sum_a N_a^2
                      \ \ll_F\ \frac{3^k}{D}.\qquad}             \tag{2}
$$
The lower bound is Cauchy. In particular $\gg_F D$ classes
are occupied, and the class containing a **uniform random
word** has mean size $O_F(3^k/D)$. Its size exceeds
$K3^k/D$ with probability $O_F(1/K)$, for any $K>0$.

In fact the tail is exponentially small. With $Q=3^k/D$,
there is $c_F>0$ such that
$$
             \frac1{3^k}\sum_a N_a\exp(c_F N_a/Q)\ll_F 1.       \tag{2a}
$$
Consequently $D^{-1}\sum_a(N_a/Q)^p\asymp_{F,p}1$ for every
fixed $p\ge1$. We prove this strengthening in §6.

All primitive ordinary positive cycles with odd maximum
at most $B$ times their odd minimum $M$ obey (1) with
$F$ depending only on $B$. Indeed the odd states $x_i$ are
distinct so $k\le BM$, and the ordinary equations give
$$
        2^{A_v-A_u}/3^{v-u}
           =\frac{x_u}{x_v}\prod_{u\le j<v}
                                     (1+1/(3x_j)).
$$
For these cycles $3^k/D\asymp_B M/k$ by the same product
over a lap. No ordinary closure assumption is used in (2).

The bound is on the mean over trit words. It allows exceptional
classes, in particular exceptional behavior of the class
$a=0$ containing the all-ones word under ordinary closure.
It does not exclude that closure.

## 2. Randomized monotone maps and the exact second moment

For each trit word $b$ the rational equations
$$
                 2^{g_i} y_{i+1}=3y_i+b_i
$$
have a unique periodic solution with $y_0=\sum b_j L_j/D$.
Given a second word $b'$, write $d_i=y'_i-y_i$. The two
words belong to the same class if and only if the $d_i$
are all integers. Indeed integrality at one cut propagates,
since every denominator divides $D$, coprime to six.
For integral differences the trit condition is exactly
$$
       d_i=\left\lfloor\frac{2^{g_i}d_{i+1}+b_i}{3}\right\rfloor,
 \qquad
       b'_i=2^{g_i}d_{i+1}+b_i-3d_i .                            \tag{3}
$$
Thus the class size of $b$ is the number of integer fixed
points of the backward lap in (3). Each fixed point yields
a word, and conversely the differences for a pair of words
are unique. The point zero is the original word. Positive
and negative differences give equal totals after summing
over words by swapping the pair.

Take the $b_i$ independent uniform trits. In **reverse**
order set $h_j=g_{k-j}$, $U_j=b_{k-j}$ for $1\le j\le k$.
On the same random input for all nonnegative integers $s$
define
$$
 Z_0(s)=s,\qquad
 Z_j(s)=\left\lfloor\frac{2^{h_j} Z_{j-1}(s)+U_j}{3}\right\rfloor,
 \qquad
 B_j=2^{\sum_{r=1}^j h_r}3^{-j}.
$$
The maps $Z_j$ are nondecreasing, $B_k=\lambda$, and
$F^{-1}\le B_j/B_l\le F$ for every pair of dates by (1).
We have proved
$$
         \frac1{3^k}\sum_a N_a^2
            =1+2\,\mathbb E\,\#\{s>0:Z_k(s)=s\}.                 \tag{4}
$$

For each $s$, the process $Y_j=Z_j(s)/B_j$ is a martingale
with respect to the trits revealed so far. Its increments
are bounded in absolute value by $F$. The conditional
variance of its $j$th increment is
$$
       \frac{2}{9B_j^2}\,{\bf 1}_{3\nmid Z_{j-1}(s)} .            \tag{5}
$$
Indeed rounding an integer divided by three with the extra
uniform trit is unbiased, and the two nonintegral remainders
give variance $2/9$. Also for each adjacent pair the process
$Z_j(s+1)-Z_j(s)$ has the same law as $Z_j(1)$. To see this
subtract the two floor formulas and replace $U_j$ by
$(2^{h_j} Z_{j-1}(s)+U_j)\bmod3$, still a fresh uniform trit.
These differences stay zero after reaching zero.

## 3. Positive paths must have many active steps

Here is the needed deterministic fact. For a run of $t$
steps under (1), in reverse order as above, suppose the
positive integers $z_0,\ldots,z_t$ satisfy
$$
       2^{h_j} z_{j-1}=3z_j+e_j,\quad |e_j|\le2,\qquad
                          z_j\le F\sqrt t .
$$
Then for all sufficiently large $t$ at least $c_F t$ of
the $e_j$ are nonzero, with $c_F>0$. These are exactly
the steps for which $3\nmid z_{j-1}$, by the equation.
The bound is uniform over such lists and lengths.

Suppose otherwise and pass to a sequence with a vanishing
fraction of marks, where a mark means $e_j\ne0$.
Read the run in forward order, writing
$2^{a_i}m_{i+1}=3m_i+f_i$ for $0\le i<t$, with
$m_i=z_{t-i}$. All forward gains $3^l2^{-A}$ on subintervals
of length $l$ and total exponent $A$ lie in $[1/F,F]$.

For a uniform date $i<t$, $m_i$ tends to infinity in
probability. Indeed any fixed number $u$ of following steps
is unmarked with probability tending to one, and then
$2^u\mid m_i$. But almost every date must also have a short
exact return. Fix any small $\delta>0$. We show that
with probability tending to one,
$$
               m_{i+l}=m_i\quad\text{for some }
                       1\le l\le m_i^\delta,\quad i+l<t.         \tag{6}
$$
We can take $\delta<1$. For $2^{b-1}\le m_i<2^b$ use the
next $b$ steps, discarding the final $O_F(\log t)$ dates
if necessary. With $P_j=\sum_{0\le r<j}a_{i+r}$,
$$
       m_i\equiv-\sum_{j<b} f_{i+j}\,2^{P_j}3^{-1-j}\pmod{2^b}.
$$
If at most $\eta b$ dates are marked there, the possible
values in this octave number at most
$$
             \sum_{j\le\eta b}\binom bj^2 4^j
                            \le 2^{\delta b/2}                    \tag{7}
$$
for sufficiently small fixed $\eta>0$ and large $b$.
Record the two increasing lists of marked positions and
of their $P_j$ below $b$, together with the signed digits.
The binomial bound gives the last inequality.

The proportion of starts violating the mark bound tends to
zero even though $b$ varies. Select disjoint violating
intervals greedily by decreasing length. Their lengths sum
to at most the total number of marks divided by $\eta$,
and their threefold enlargements cover every violating
interval. For each individual possible value in (7), at
most $1+t/2^{\delta(b-1)}$ visits lack another visit within
the next $2^{\delta(b-1)}$ steps, by spacing. Sum these
bounds times (7) for $b\ge b_0$ through $b\le
\tfrac12\log_2 t+O_F(1)$, and divide by $t$.
The contribution is $O_\delta(2^{-\delta b_0/2})+o(1)$.
Bounded $b$ has vanishing probability. This proves (6).

Finally, on a return of length $l$, unrolling gives
$|m_i(1-3^l2^{-A})|\ll_F l$, since each additive
contribution is bounded by the gain bound. Yet
$$
                        |1-3^l2^{-A}|\gg_F l^{-C}
$$
for an absolute $C$, by the two-logarithm estimate cited
above, since $A=O_F(l)$ and the powers cannot coincide.
Choose $\delta<1/(C+1)$. Then (6) is impossible as
$m_i\to\infty$. This proves the deterministic fact.

## 4. Survival of one unit and a simultaneous deviation

We first prove
$$
                     \Pr(Z_t(1)>0)\ll_F 1/\sqrt t                 \tag{8}
$$
for $1\le t\le k$. Stop $Y_j=Z_j(1)/B_j$ at the first
visit to zero or to $[\sqrt t,\infty)$, or at $t$,
whichever occurs first. Denote this bounded stopping
time by $\tau$. The stopped value has mean one and lies
between zero and $\sqrt t+F$, so the probability of
reaching the upper barrier is at most $1/\sqrt t$.
Also, writing $v_j$ for the conditional variance (5),
orthogonality of the stopped increments gives
$$
       \mathbb E\sum_{j=1}^\tau v_j
               =\mathbb E Y_\tau^2-1\le\sqrt t+F.
$$
If the process survives to $t$ without reaching the
upper barrier, the original integer path is positive
and bounded by $F\sqrt t$. Thus §3 and (5) give
$\sum_{j=1}^t v_j\gg_F t$ for large $t$. This proves (8).

For fixed $s$ write $H_t$ for the event $Z_t(s+1)>Z_t(s)$.
By the coupling and (8), $\Pr(H_t)\ll_F (1+t)^{-1/2}$
and the events decrease with $t$. For the martingale
$Y_j=Z_j(s)/B_j$, we claim the joint estimate
$$
 \Pr\{H_k,\ |Y_k-s|\ge u\sqrt k\}
                    \ll_F k^{-1/2}\exp(-c_F' u^2),\qquad u\ge0   \tag{9}
$$
for a constant $c_F'>0$. No independence of the two tests
is asserted. For $u\le1$ use (8). Otherwise put
$t_j=\lfloor k2^{-j}\rfloor$ from $j=0$ through the first
zero. On the deviation event some interval
$[t_{j+1},t_j]$ has increment of absolute value at least
$c u\sqrt k\,2^{-j/4}$, taking $c=1-2^{-1/4}$.
Condition on history through $t_{j+1}$ and keep only
$H_{t_{j+1}}$ of the survival requirements. The interval
length is at most $k2^{-j}$, so the conditional bounded
increments inequality gives a contribution at most
$$
               C_F\, 2^{j/2} k^{-1/2}
                             \exp(-c_F''u^2 2^{j/2}).
$$
This includes the interval beginning at zero since
$1+t_{j+1}\ge k2^{-j-1}$. Sum over $j$ to prove (9).

## 5. Charge each fixed value to the end of its plateau

For every positive fixed point $d$ of $Z_k$, let $s$ be
the **largest** integer input mapped to $d$. It exists
since $Z_k(a)=\lambda a+O_F(k)$ for all $a$ by the
bounded increments. Different fixed points use distinct
$s$. We have $s\ge d$, and
$$
           Z_k(s+1)>Z_k(s)=d,\qquad
            Z_k(s)/B_k-s\le -(1-1/\lambda)s .
$$
Thus (9) gives
$$
 \begin{aligned}
  \mathbb E\,\#\{d>0:Z_k(d)=d\}
      &\ll_F \frac1{\sqrt k}\sum_{s\ge1}
            \exp\left(-c_F'(1-1/\lambda)^2s^2/k\right)\\
      &\ll_F \frac{1}{1-1/\lambda}
       \ll_F \frac{3^k}{D}.
 \end{aligned}
$$
The last step uses $\lambda\le F$. Also $1\ll_F 3^k/D$.
Insert this in (4) to conclude (2).

The same argument shows that the expected number of
positive fixed points in $[1,R]$ is at most
$1+O_F(R/\sqrt k)$, without the exponential factor:
it is at most the number of distinct images of that
interval, and every strict step in the images costs one
survival event (8). For $R=u\sqrt k/(1-1/\lambda)$
and $u\ge1$, the expected number of fixed points above
$R$ is $O_F((3^k/D)e^{-c_F'''u^2})$ for some $c_F'''>0$
by restricting the sum over $s$.

## 6. Exponential tail for the class of a uniform trit word

Keep $Q=(\lambda-1)^{-1}$ and put $q=(1-1/\lambda)^{-1}$,
so $q\ge1$ and $Q\le q\le FQ$. We show that for $u\ge1$
$$
      \Pr\{\#\{d>0:Z_k(d)=d\}\ge 2uq\}\ll_F e^{-c u},             \tag{10}
$$
with a positive constant $c$ depending only on $F$.
Replacing every trit $U_j$ by $2-U_j$ and negating the
integer inputs and outputs preserves the rounding rule.
Thus negative fixed points obey the same estimate.
The total count, including zero, is the class size of the
random word by §2, so (10) implies (2a) upon summing the tails
with a sufficiently small exponent. The stated moments
follow by comparison with the exponential for the upper
bound and Jensen for the lower bound.

The pointwise bound $|Y_k-s|\le Fk$ shows that all positive
fixed values are at most $qFk$. Thus we may assume
$u\le Fk$. Set $R=q\sqrt{uk}$. By the final tail bound of
§5 and Markov, the probability of at least $uq$ positive
fixed values above $R$ is $O_F(e^{-c u})$. It remains to
treat $[1,R]$.

Let $I$ consist of the integers in this interval.
The number of distinct images of $I$ cannot increase as
we expose further trits. With probability $1-O_F(e^{-c u})$
all such images throughout the $k$ steps belong to
$[0,2FR]$. Indeed by monotonicity it suffices to control
the trajectory from $\lfloor R\rfloor$. The maximal
bounded increments inequality applied to its martingale
$Y_j$ gives a probability at most
$\exp(-R^2/(2F^2 k))$ that this martingale exceeds $2R$.

Divide the steps into $m=\lfloor\epsilon u\rfloor$ blocks
of lengths differing by at most one. Take $\epsilon>0$
sufficiently small depending only on $F$, so $m\le k/2$.
We may take $u$ sufficiently large that $m\ge\epsilon u/2$.
Given the history at the start of a block with current
images in $[0,2FR]$, the expected number of distinct
images after the block is at most
$$
                  1+C_F R\sqrt{m/k}
                       \ \le\ 1+C_F\sqrt\epsilon\,uq .
$$
Indeed we may start from all integers in the displayed
interval and count distinct images by strict increases.
Each strict increase costs survival of an adjacent
difference through at least $k/(2m)$ steps. The subinterval
hypothesis (1) allows (8) to be applied afresh on this block.
For sufficiently small $\epsilon$ and large $u$ this
expectation is at most $uq/2$.

Therefore the probability of starting each block in the
required range and having at least $uq$ distinct images
at its end, for all $m$ blocks, is at most $2^{-m}$.
This follows by conditional Markov and iteration, imposing
the range test only as each block is reached. At least
$uq$ fixed points in $I$ require that many distinct
images at every block endpoint. Add the exceptional
probability for the range, then the contribution from above
$R$, to obtain (10).

The finite replay [check_trit_mass.py](check_trit_mass.py)
checks the class identity, displacement coupling and
fixed-point assignment by enumeration. It does not certify
asymptotic estimates.

[bw]: https://me.aau.at/~cheuberg/publications/pdf/nt98.pdf
[signed]: ../adversarial/Signed.md
