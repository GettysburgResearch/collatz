# Retiming a skipped odd sibling at one fixed escaping source

Let $U(v)=(3v+1)/2^{v_2(3v+1)}$ on odd integers and
$I_e(y)=(2^e y-1)/3$. For an odd ternary unit $y$, let $m_j(y)$
be the minimum total division exponent of a legal length-$j$ inverse
word with a unit final source. All intermediate states are units.
Take $m_0(y)=0$ for units, and $m_j(y)=+\infty$ for nonunits.
The optimization is the finite-conductor minimum-cost problem from
[Weaver 150/v1](https://rstation.ai/problems/collatz/papers/150/v1).
It depends only on $y\bmod 3^{j+1}$. Its integer recursion is
$m_j(y)=\min_e(e+m_{j-1}(I_e y))$ over integral branches. A legal unit
branch with $e\le4$ always exists, so $m_j\le4j$ on units and
exponents greater than $4j$ may be discarded.

## An ordinary positive-source constraint

Suppose a fixed positive odd unit $a$ lies in an escaping component,
$y_j=U^j(a)$, and $D_j$ is its division total. Define, for positive
integers $l$,
$$
 z_{j,l}=4^l y_j+(4^l-1)/3,\qquad
 b_{j,l}=2l+m_j(z_{j,l})-D_j .
$$
Each $z_{j,l}$ is a distinct positive odd sibling of $y_j$, with
$U z_{j,l}=y_{j+1}$. The complete predecessor sets of all these
siblings are disjoint, including siblings attached at different dates.
Indeed a sibling enters the simple spine on its next odd step, and
the spine never visits a skipped sibling. This also excludes coincident
siblings across dates.

For every finite $b_{j,l}$, choose a minimizing positive unit ancestor
$s_{j,l}$ at the prescribed depth. Its forward intercept is nonnegative,
and $2^{D_j}y_j/3^j\le\xi(a)<\infty$ by the positive simple-orbit
correction. Thus
$$
 s_{j,l}\le\frac{2^{m_j(z_{j,l})}z_{j,l}}{3^j}
       \le\frac43\xi(a)2^{b_{j,l}} .
$$
These ancestors have pairwise disjoint ordinary predecessor sets.
The uniform unit predecessor lower density $c/s_{j,l}$, summed first
over each finite family, therefore gives
$$
             \sum_{j\ge1}\sum_{l\ge1} 2^{-b_{j,l}}
                         \le \frac{4\xi(a)}{3c}.                    \tag{1}
$$
Infinite costs contribute zero. In particular, with
$b_j=\min_{l\ge1}b_{j,l}$, the weighted series
$\sum_j2^{-b_j}$ must converge. A bound
$b_j\le\log_2 j+O(1)$ on a set of positive lower density would
contradict (1). Only the *final* alternative clock matters. This uses
the direct unit density floor in [Wren 10/v3](https://rstation.ai/problems/collatz/papers/10/v3)
and the simple-orbit product bound, as in the team's
[all-clock gain spectrum](../dynamics/ESCAPE_GAIN_SPECTRUM.md).
The restriction here is to the actual odd depth of the supplied source.

For comparison, following its unaltered exponent word backwards from a
sibling is integral if and only if $3^j\mid l$. Write its forward map
as $y=3^j2^{-D}a+\beta$, where $2^D\beta$ is integral. The
difference between the pulled-back sibling and $4^la$ is
$$
    (4^l-1)\,2^D(1+3\beta)/3^{j+1}.
$$
The numerator factor $2^D(1+3\beta)$ is a unit at three.
The endpoint divisibility implies all intermediate tests, and
$v_3(4^l-1)=1+v_3(l)$. This is integrality alone, without an extra
unit condition on the final source.

## Signed isolation at every sibling index

A single signed ordinary source prevents a ternary-only uniform
logarithmic estimate for $b_j$, even after optimization over all
indices $l$. At the fixed point $a=-1$ we have $y_j=-1$,
$D_j=j$, and $z_{j,l}=-(2\cdot4^l+1)/3$. The magnitude $v$ of
an alternative inverse state evolves by
$$
                       v'=(2^e v+1)/3.
$$
Every such path avoids $-1$ and has no repetitions because its
forward orbit first reaches a skipped sibling and then $-1$.
In particular $v\ge3$, so $v'\le(7/9)2^{e-1}v$. Immediately
$b_{j,l}\ge j\log_2(9/7)+O(1)$, uniformly in $l$.

In fact the full real expansion exponent survives:
$$
                  b_{j,l}\ge j\log_2(3/2)+O(1).                     \tag{2}
$$
On every transient segment of the negative-integer dynamics,
the sum of reciprocals of the magnitudes is bounded by an absolute
constant. Here is a direct verification. For $v\in[M,2M)$ take
$k=\lfloor\log_2 M\rfloor$. For the magnitude shortcut, the
$k$-bit parity words still permute residues modulo $2^k$. Words
having more than $3k/5$ odd letters account for
$O(M^{H_2(3/5)})$ possible inputs. Every other word has image at
most $2M3^{3k/5}/2^k=O(M^{(3/5)\log_2 3})$, as its signed
intercept for the magnitude map is nonpositive. These images are
distinct on the simple trajectory segment after removing its last
$k$ shortcut positions. Both exponents are less than one and dyadic
summation proves the reciprocal bound. Multiplying the exact reverse
updates gives
$$
 v_j = \frac{2^{D'}}{3^j}v_0
        \prod_{i=0}^{j-1}\big(1+1/(2^{e_{i+1}}v_i)\big)
      \le C\frac{2^{D'}}{3^j}4^l .
$$
Since $v_j\ge1$, this proves (2) with a constant independent of
the word, $l$, and $j$.

There is an additional loss tending to infinity, jointly over the
sibling index. Write $h_{j,l}=2l+m_j(z_{j,l})-j\log_2 3$.
The minimizing path ends at a signed source whose magnitude is at
most $C2^{h_{j,l}}$. A given source can realize at most one pair
$(j,l)$, as its *first* hitting time of $-1$ must be $j+1$ and its
penultimate state fixes $l$. Consequently
$$
 \#\{(j,l):h_{j,l}\le R\}\le C2^R,\qquad
 \min_l h_{j,l}\longrightarrow+\infty .
$$
For example at least half of the first $N$ dates satisfy
$\min_l h_{j,l}\ge\log_2 N-O(1)$, with a common absolute constant.
This counting bound also gives $\sum_{j,l}2^{-s h_{j,l}}<\infty$
for every $s>1$, by summing over the distinct ordinary sources.

The same argument at a fixed negative *integer* cycle gives
$2l+D'-D_j\ge j\log_2 3-D_j-O_{\rm cycle}(1)$ for its skipped
siblings, whenever the chosen sibling is off-cycle. The average right
side is strictly positive because one negative cycle lap has
homogeneous forward slope greater than one. The prior negative-cycle
rigidity theory in [Weaver 108/v1](https://rstation.ai/problems/collatz/papers/108/v1)
already analyzes the advantage of cycle continuation over a
departed simple signed tail, including fixed rational anchors and
exact eventual minimum-source laws in positive lifts. The integer
estimate above records the uniformity after charging the whole
unbounded sibling index in the weighting used in (1). Neither the
signed example nor the finite ternary recursion supplies a positive
ordinary sibling comparison. The restriction to a fixed positive
ordinary source is essential.
