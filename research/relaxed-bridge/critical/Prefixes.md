# The odd counts seen among all binary prefixes

**Explore · PROPOSED, source-qualified.** Here is an ordinary
integer interpretation of [Maxwell](Maxwell.md). The quantities
in the theorem use only binary prefixes and the ordinary shortcut
$T(2v)=v$, $T(2v+1)=3v+2$, including $T(0)=0$. There is **no
conditioning on eventual behavior**. In the proof we use
Maxwell, [Information](Information.md), separation of integer
translates from [AffineCoding](supply/AffineCoding.md) and the
[Ties estimate][ties] as in Information (6).

[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md

## 1. What one random real number sees

For $u$ uniform on $[0,1)$, use **the same** $u$ at every date.
Put $x_s=\lfloor2^s u\rfloor$, let $Q_s(x)$ be the number of odd
departures in the first $s$ shortcuts from $x$, and put
$$
     A_s(u)=Q_s(x_s),\qquad
     K_j(u)=\#\{s\ge j:A_s(u)=j\},\qquad j\ge1.
$$
We claim
$$
 \boxed{\qquad
             \mathbb E K_j=2,\qquad
             \Pr(K_j>0)\asymp j^{-1/2}.
       \qquad}                                                     \tag{1}
$$
Thus a single specified large odd count is rarely attained, even
though its expected multiplicity is constant. There is a limit
law for the multiplicity when **sampling a match**. Give $u$
the density $K_j/2$ instead of the uniform density. Under that law
$$
       K_j/(2\sqrt{2j})\ \Longrightarrow\ M,\qquad
       \Pr(M\in dx)=4x^2 e^{-x^2}\,dx/\sqrt\pi\quad(x>0).         \tag{2}
$$

Moreover, for almost every $u$, the number of different counts
$A_1,\ldots,A_N$ is $N^{1/2+o(1)}$. The same exponent holds
for the number of distinct **pairs**
$(A_s,T^s x_s)$, and for the number of constant runs of those
pairs. A fixed dyadic rational is very different. Its pairs
are eventually constant by the forced extra halvings.

## 2. Entries into a specified grade

The parity bijection gives
$\Pr(A_s=j)=2^{-s}\binom{s}{j}$. These weights sum to two by
the negative binomial series. This proves the first equality
and almost sure finiteness. We need a bound on consecutive
prefixes,
$$
  \Pr(A_s=j,\ A_{s-1}\ne j)
          \ll s^{-1}\exp\{-c(j-s/2)^2/s\}\qquad(s\ge2).           \tag{3}
$$
Indeed write $x_s=2x_{s-1}+b$ with a fresh fair bit $b$.
For $b=0$ the pairs agree. For $b=1$ compare the two arms
$x_{s-1}$ and $3x_{s-1}+2$ for $s-1$ steps with initial grades
zero and one. These are the actual counts after removing the
first step of the longer path. By Ties, the probability of
nonmeeting through $h$ steps is $O((1+h)^{-1/2})$. Nonmeeting
by halfway is necessary. Reserving the second half for the point
probability gives $O(1/s)$ as in Information (6).

For clarity, the Gaussian gain follows by a block split as in
[Translations (7)](supply/Translations.md). Put $l=s-1$ and
$w=|j-1-l/2|/\sqrt l$, taking $w>1$. On the longer arm after
its initial departure, if the count through $h_0=\lfloor l/2\rfloor$
is within $w\sqrt l/2$ of its mean, the remaining point probability
is $O(e^{-c w^2}/\sqrt l)$ by the binomial estimate.

Otherwise split $(0,h_0]$ by $h_i=\lfloor l/2^{i+1}\rfloor$
down to zero. Some block $(h_{i+1},h_i]$ has absolute deviation
at least $c_0 w\sqrt l\,2^{-i/4}$, for small fixed $c_0>0$.
For each possible block pay for nonmeeting through $h_{i+1}$,
then for this deviation in the longer arm, then for the final
atom after $h_0$. Conditional on each prefix the remaining bits
in this one arm are fair. These costs multiply to at most
$C2^{i/2}l^{-1}\exp(-c w^2 2^{i/2})$, including the last block
by the trivial initial cost. Summing gives (3).

Every occurrence has a first one, so summing (3) gives the upper
bound in (1). A single central binomial atom at $s=2j$ proves
the lower bound. The same calculation gives
$$
 \lim_{L\to\infty}\limsup_{j\to\infty}\sqrt j\,
   \Pr\{\exists |s-2j|>L\sqrt j:A_s=j\}=0,                       \tag{4}
$$
using the single-date bound at the start of the right tail in
addition to the entries. Also the expected number of pair changes
through $N$ is $O(\sqrt N)$ by Ties alone. By Markov and
Borel–Cantelli along dyadic $N$, the number of runs is almost
surely at most $N^{1/2+o(1)}$. Almost surely the binomial
bound gives $|A_s-s/2|\le C\sqrt{s\log s}$ eventually. Hence
any one count occurs at most $O(\sqrt{N\log N})$ times through
$N$ and the lower bound on the number of different counts follows.

## 3. From the circle to this deterministic count

We claim, for the density in [Information (3)](Information.md),
$$
                  \|p_j-K_j/2\|_{L^1[0,1]}\longrightarrow0.      \tag{5}
$$

Retain $|s-2j|\le L\sqrt j$ for fixed $L$, sending $L$ to
infinity last. The omitted mass vanishes in this order on both
sides by the negative binomial tails. Write $x=x_s+v$ in the
formula for $p_j$. We can replace $Q_s(x_s+v)$ by $Q_s(x_s)$
in the grade test, retaining the condition $x_s+v$ odd.
Indeed the cost for either count to equal $j$ and the other to
differ is $O((1+\sqrt{\log(2+v)})/s)$ by Information (6).
The weight integrates independently over the remaining bits
to $\int_{v-1}^v f$, and summing gives $O_L(j^{-1/2})$ by
the real square root moment. The resulting sum is
$$
       \sum_s {\bf1}_{A_s=j}\,W(2^{s-1}u),\qquad
                   W(t)=\sum_{a\ {\rm odd}}f(a-2t).
$$
$W$ is one-periodic, nonnegative and has integral $1/2$.

We justify replacing $W$ by its mean in the whole sum. Truncation
at any large fixed height is harmless in the iterated limit,
since conditional on either last bit of $x_s$ the chance of
$A_s=j$ is $O(1/\sqrt j)$ in the retained range (bound by twice
the unconditioned probability). The rest of the argument of $W$
is independent of $x_s$. Thus the summed truncation cost is at
most $O_L(1)$ times the integral of the discarded tail.

For bounded $W$ first center it. Split the dates into blocks
of fixed length $b$, allowing one incomplete final block of
expected cost $O_W(b/\sqrt j)$. On each block starting at $s$
replace the indicators throughout by $\mathbf1_{A_{s-1}=j}$.
By (3) and its exit version, which follows from the same proof
with the other arm specified, the total error in $L^1$ is
$O_{L,W}(b/\sqrt j)$.

The remaining indicator is independent of $\{2^{s-1}u\}$ and
has expectation $O(1/\sqrt j)$. Summing the expected absolute
block contributions thus costs at most a constant depending on
$L$ times
$$
               \int_0^1 \left|b^{-1}\sum_{i<b} W(2^i t)\right|dt ,
$$
which tends to zero as $b\to\infty$ by the ergodic theorem for
doubling. This proves (5) in the stated order of limits.

## 4. The distribution under sampling a match

By (5) it is enough to prove (2) with $p_j$ in place of $K_j/2$
in both the sampling density and the numerator. Indeed $L^1$
closeness gives total variation convergence and the ratio tends
to one under the first density.

Recall $B_j=(V_j-X)/3^j\bmod1$ from Information. Its values
generate increasing sigma fields since $3B_j=B_{j-1}\bmod1$.
Together they recover the projected point on
$G/\Delta\mathbb Z$: they give the fractional part of $X$ and
all the trits of $Z-\lfloor X\rfloor$. By AffineCoding §4 the
projected point recovers the original point almost surely.
In particular the real unit strip index $\lfloor X\rfloor$
can be predicted from $B_j$ with vanishing error. This follows
from conditional expectation convergence for each one of
finitely many indices followed by truncation of their tail.

For each $j$ choose $\ell_j\ge j$ sufficiently large that
the grid of mesh $2^{-\ell_j}3^{-j}$ on $B_j$ still permits
this prediction to within $1/j$ additional error, and that
the grid average of $p_j$ differs from $p_j$ by at most $1/j$
in $L^1$. Both choices are possible by refinement at fixed $j$.
By Information §2 the grid interval and strip index together
specify exactly the observation cell.

At a sampled cell the ratio of the joint density $q_{\ell_j,j}$
to the grid average of $p_j$ is the posterior probability of
the true strip index. This tends to one in probability since the
sum of squares of the conditional probabilities is at least the
square of their maximum. The grid average itself divided by
$p_j(B_j)$ tends to one by the $L^1$ bound. Now apply Maxwell
(1) with $n=2j$ to finish (2).

## 5. A boundary where this approximation loses the signal

Almost-everywhere and integral estimates of this kind cannot
simply be evaluated at a moving dyadic or ternary boundary.
For every $0<u<1/(2\cdot3^j)$ there is the exact identity
$$
                         K_j(1-u)=1.
$$
Indeed $x_s(1-u)\equiv-z\bmod2^s$ with $z=\lceil2^s u\rceil$.
The count depends only on the residue. If the count is $j$ then
$$
              1\le|T^s(-z)|\le 3^j z/2^s
                                  \le3^j(u+2^{-s})
$$
since every odd step on negatives reduces the magnitude compared
with the linear multiplier. Hence $2^s\le2\cdot3^j$, $z=1$,
and $Q_s(-1)=s$ forces $s=j$, which indeed works. At precisely
these scales the integer offsets dropped in (5) may matter.
For the statistic retaining the offsets and site labels see
[Right](Right.md).
