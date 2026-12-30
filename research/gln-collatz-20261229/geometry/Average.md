# A finite test with one trit and a moving average of the clock

**Explore · PROPOSED · written proof for review.** This removes
the endpoint from the trit test by replacing the clock by a
moving average, binned at fixed precision. The Green kernel now
works with steps that change from label to label. The required
large-scale estimate is the fixed-trit sum-norm bound used in
[Green §4](Green.md), applicable by [Columns §2](../individual/Columns.md)
or [TritMix §§1,3](TritMix.md). The Abel version below is elementary.
The independent upper bound is still missing.

Use the ordinary positive odd map $S$, its gap $g$, its total
clock $B_j$, and $\chi(x)=(x\bmod3)-1$ as in [Scalar](Scalar.md).
For $m\ge1$ define
$$
    W_m(x)=\frac1{1000m}\sum_{j=m+1}^{1001m}B_j(x),
       \qquad L_m(x)=\frac{\lfloor500 W_m(x)\rfloor}{500}.
$$
Consider the finite statistic
$$
 P_m=\sum_{l\le900m}\left[
     \sum_{\substack{1\le x\le2^m,\ x\ {\rm odd}\\ L_m(x)=l}}
                         \frac{\chi(x)}x\right]_+               \tag{63}
$$
with labels $l\in\tfrac1{500}\mathbb Z_{\ge0}$ and
$[v]_+=\max(v,0)$. If ordinary Collatz holds, $P_m\to0$.
If there is any failure and $M$ is the smallest odd one, then
$$
                    \liminf_{m\to\infty}P_m>.003/M .            \tag{64}
$$
No selection of a subsequence or choice of a particular cycle
is needed. In the Abel version, replace $1/x$ by $x^{-\sigma}$
and take lower limits first in $m$, then as $\sigma\downarrow1$.
The two outcomes still hold.

## 1. Cost of the affine term

Let $F$ be the set of odd failures, so $S^{-1}F=F$. Suppose
it is nonempty. We have $M\ge2^{22}$ by
[check_average.py](check_average.py), which verifies first drop
for every smaller odd start above 1. For $1<\sigma<1.01$ we have
$$
   \sum_{x\in F}\left(x^{-\sigma}-(x+1/3)^{-\sigma}\right)
              \le \frac{1.01}3\sum_{x\in F}\frac1{x^2}
                                 <\frac{.037}M .                \tag{65}
$$
We include the improvement over the bound from all odd $x\ge M$.

Use the shortcut $T$ dividing even inputs by two and taking
$(3x+1)/2$ on odd inputs. Every shortcut state of an $x\in F$
is at least $M$ by taking odd parts. For each shortcut parity
word of length 18 starting with 1 let $Q_i$ count the ones in
its first $i$ places and set
$$
                  h=\min_{0\le i\le18}3^{Q_i}2^{-i}.
$$
Its odd starts form one class modulo $2^{18}$. Indeed each
bit after an initial parity prefix distinguishes the two lifts
since their current shortcut states differ by an odd power of
three or by one. The accumulated multiplicative correction
through 18 steps is at most
$(1+1/(3M))^{18}<b=1.001$. Consequently any $x\in F$ in this
class is at least $M/(bh)$. On a progression of spacing $2^{18}$
the sum of inverse squares above that cutoff is at most
$$
                 b^2h^2/M^2+bh/(2^{18}M)
$$
by the integral test. Under the uniform law on the $2^{17}$
words the script gives $\mathbb E h<.206$ and
$\mathbb E h^2<.122$ by rational recursion on $(Q_i,h)$.
Thus after multiplying by $1.01M/3$ the sum is bounded by
$$
              (1.01/3)(2^{17}b^2\cdot.122/M+b\cdot.206/2)
                  < .037
$$
with a fixed strict margin, proving (65).

## 2. A bound uniform in the transition rules

Suppose a chain of real labels takes steps whose increments
are at least $1+2J-1.59$, where at every step conditional on
the past
$$
          \Pr(J=j)=(1-4^{-\sigma})4^{-\sigma j},\qquad j\ge0.
$$
This includes mixtures of the two parity choices in
[Scalar §1](Scalar.md) with an arbitrary subtraction of at
most $1.59$. For $1<\sigma$ sufficiently near 1 the expected
total visits to any given label are at most 25, independently
of the starting label.

To prove it put $z=183/200$. The conditional moment of
$z$ raised to an increment is at most
$$
            z^{-.59}\frac{1-4^{-\sigma}}
                             {1-4^{-\sigma}z^2}<1 .             \tag{66}
$$
The strict inequality holds at 1 by the integer script. From
height $v>0$ above a label, the probability of ever being at
or below that label is at most $z^v$. Indeed stop the
nonnegative supermartingale $z^{\text{height}}$ at the first
such hit or any finite time, then let the time increase.
Immediately after a visit, the probability of never returning
is therefore at least
$$
        \sum_{j=1}^4 (1-4^{-\sigma})4^{-\sigma j}
                                  (1-z^{2j-.59})>1/25.
$$
Again the script checks strictness at 1, and continuity
suffices. Apply this after every visit to get the bound by
a geometric sum. In particular every entry of the Green kernel
$U=\sum_{n\ge0}P^n$ of any such Markov transition $P$ is at
most 25. The argument permits different translations even for
points within a label.

## 3. Why the average works

On $F$ the label increment from $y=Sx$ to its predecessor $x$
is within $1/500$ of
$$
         W_m(x)-W_m(y)=g(x)-
                  \frac{B_{1001m}(y)-B_m(y)}{1000m}.            \tag{67}
$$
This is the telescoping reason for the average.
For $y\le2^m$ its subtracted term is at most
$1.586\cdot1001/1000$, since
$$
       B_j(y)\le j\log_2(3+1/M)+\log_2 y,\qquad
             B_m(y)\ge m,\qquad \log_2(3+1/M)<1.586.
$$
The last comparison is checked by integer powers. Since
$1.586\cdot1001/1000+1/500<1.59$, the actual binned
increment is at least $g(x)-1.59$.

For fixed $m$ and $\sigma>1$ group $x\in F$ by the bin
$L_m(x)$ and form $m_r,m_*,f,d$ as in [Scalar §1](Scalar.md),
using $m_*=\sum_r m_r$ for the mass array to distinguish it
from the length parameter. In particular $d(l)$ sums
$\chi(x)x^{-\sigma}$ in the bin and $\|f\|_1<.037/M$.
At each label the total outgoing mass of the inverse
contributions is again
$$
    w=w_1m_1+w_2m_2\le c_\sigma(m_*+[d]_+),\qquad c_\sigma<1.
$$
For clarity the weights are $w_1=3^\sigma/(4^\sigma-1)$,
$w_2=2^\sigma w_1$. To make a transition from a label,
choose an odd $y$ there according to its outgoing weight
$w_{y\bmod3}y^{-\sigma}$ with $w_0=0$. Given this choice
the gap is the appropriate odd or even version of $1+2J$ or
$2+2J$ in §2. If $y\le2^m$ use its actual predecessor label.
If $y>2^m$ replace that destination by the starting label
plus the gap. At a label of zero outgoing mass use the
odd gap version and add the gap. This defines a Markov kernel
$P$ obeying §2.

By inverse reindexing,
$$
        m_*\le f+Pw+R_m,\qquad R_m\ge0,\quad
        \|R_m\|_1\le2\sum_{y>2^m} y^{-\sigma}=o_\sigma(1)
$$
as $m\to\infty$, restoring the omitted true destinations
in $R_m$. Exactly as for [Scalar (62)](Scalar.md),
iterate with coefficient $c_\sigma<1$, then discard the
discount. Using $m_*(L_m(M))\ge M^{-\sigma}$ gives
$$
      M^{-\sigma}\le25\left(\|f\|_1+
                              \|R_m\|_1+\|[d]_+\|_1\right).   \tag{68}
$$
Neither a cycle slope nor a common time shift was assumed.

## 4. Removing the unknown set and the Abel weight

For fixed $x\in F$ the preceding clock bound gives
$L_m(x)\le900m$ eventually. For a fixed successful odd $x$,
$B_j(x)=2j+O_x(1)$, so $L_m(x)>900m$ eventually.
At fixed $\sigma>1$, absolute convergence therefore permits
replacing $F$ in $d$ by the finite tests in (63), at a cost
$o_\sigma(1)$ in sum norm over labels. This uses domination
by $x^{-\sigma}$ even though the label moves. Taking lower
limits in (68) in the indicated order proves the Abel version
of (64), using the fixed strict margin in (65). When all starts
succeed, domination gives the zero limit.

For the ordinary version the signed sums on every octave
$[X,2X)$ of the finite test are $O((\log X)^{-2})$ in sum norm
over labels, uniformly in $m$, also on subintervals.
Indeed a contributing octave has $X\le2^m$. Take
$n=\lfloor(\log_2 X)/10\rfloor\le m$.
Every statistic and cutoff in the clock is determined by
$(S^n x,B_n(x))$, since only dates after $m$ are used.
Apply exactly the retained-pair estimate in
[Green §4](Green.md) before pushing these two coordinates to
the retained label and cutoff. The upper limit $2^m$ only
cuts the octave to a subinterval. Partial summation gives
the same bound after inserting $x^{1-\sigma}$, uniformly
for $\sigma>1$. Thus the tails vanish in sum norm uniformly
in both parameters. On every bounded initial interval the
difference between the two weights tends to zero in sum
norm uniformly in $m$. The statistic is Lipschitz for this
norm, proving (63)–(64).

The signed test here requires no uncomputed classification of
the starts. Its unknown upper remains a pointwise arithmetic
problem at the small sources. Giving the initial trit its
uniform law before imposing the clock does not supply it.
