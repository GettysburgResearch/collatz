# A uniform entropy cost for erasing a proportional interval

**Explore · PROPOSED, source-qualified written proof.**
We sharpen [Erasure §6](Erasure.md) in a fixed strip. This
argument needs no stationary limit, and the gap and comparison
factor do not deteriorate with the length proportion. We use
[Windows](Windows.md) and the version of the observation with
exterior pieces checked in Erasure §4, including their
finite-place Subspace Theorem input.

## 1. Result

Use the shortcut, binary logs and $\gamma=\log 3$ as in
Erasure. Take $N$ consecutive distinct states in $[M,FM]$
with $F>1$ fixed and $N\ge M^{h_*}$ for fixed $h_*>0$.
Let $X$ be a uniformly sampled state and $H_n$ the entropy
of $n$ shortcut parities in cyclic sampling on the segment.
Set $m=\lceil\log(FM+1)\rceil$.

There exist $K\ge2$ and $\eta>0$ depending only on $F,h_*$
such that for every fixed $c>0$, all sufficiently large $M$,
and every interval $I=[s,s+l)\subset[0,m)$ with $l\ge c m$,
$$
 \boxed{\displaystyle
   \frac{H(W_I\mid C)}l\le \frac{H_{\lfloor l/K\rfloor}}
                                   {\lfloor l/K\rfloor}-\eta .} \tag{1}
$$
Here $W_I$ is the actual parity word of $X$ in $I$ and $C$
is either all exterior parities up to $m$ or all exterior
ordinary bits of $X$. In the ordinary case one can use
the ordinary digits inside $I$ on the left as well. Thus
the cost includes dependence between the missing letters
and both sides. The required lower cutoff on $M$ can depend
on $c$.

The special case of erasing the entire input already follows
from the earlier half-height estimate of [Curvature][curv].
For interior intervals one cannot just apply that result
with the smaller length $l$, since the initial state need
not have size bounded by $2^l$.

## 2. Argument

Use horizon $m$ or $s+l$ as appropriate, as in Erasure §6,
and trim the final $2m$ possible starting dates. The entropy
errors are $o(1)$ by encoding one flag and $O(m)$ letters or
digits on the trimmed fraction $O(m/N)$. Also every marginal
parity window of length at most $m$ starting $O(m)$ dates
later has the cyclic entropy up to $o(1)$ by translation.
By telescoping, on every interval of the dates under
consideration the grade has discrepancy $O_F(1)$ from its
length divided by $\gamma$.

Use $K$ blocks inside $I$, recording their grades and
suffix excesses as in Windows §3, and condition also on
$C$. All the exterior contributions to the numerator are
then known. Write
$$
             h_K=H_{\lfloor l/K\rfloor}/\lfloor l/K\rfloor,
             \qquad w=H(W_I\mid C)/l .
$$
The average total dependence cost is at most
$(h_K-w)l+o(l)$ by subadditivity and the $O_K(\log m)$
bits of extra records. In particular $w\le h_K+o(1)$.
Use binary groups throughout. Windows (5) applied in each
block gives expected total coverage at least
$$
             \frac{w-H_2(\delta)}{\theta+\eta_B}l-o(l),
             \qquad \theta=H_2(1/\gamma)<1.
$$
Indeed all possible $B$-letter words have the required grade
bound, also after conditioning. Choose the binary grouping
parameters as in Windows and write $a=c_0/(1+c_0)$ for its
positive stationary selection probability.

As in Windows §4 observe $t=\lceil(1+\xi)a l\rceil$ further
letters, $0<\xi<1/2$. Omit the two end blocks in the
selection, costing $O(l/K)$ bits. The selected nonadjacent
lists meet (9) of Erasure with $b_2=1$ by bounded discrepancy,
and their total width is below $t$ by a fixed linear amount
except for probability $o_{K\to\infty}(1)$. The full grade
capacity is at least $l-O_F(1)$ in bits. The rigidity
estimate uses the ratio $l/m\ge c$ only to ensure a fixed
linear margin compared with the whole horizon in the
Subspace Theorem, for each fixed $K$. The variance bound,
width fraction and selection costs do not use $c$.
Running the same replacement calculation yields
$$
     \frac{H_t}{l}\ge
         a\frac{w-H_2(\delta)}{\theta+\eta_B}-2(h_K-w)
             -o_{K\to\infty}(1)-o_{m\to\infty}(1).
$$
The left side is at most $(1+\xi)a h_K+o(1)$ for $K>2/a$
by entropy concavity in cyclic sampling. Rearranging gives
$$
 \left(2+\frac a{\theta+\eta_B}\right)(h_K-w)
     \ge a\left(\frac{h_K-H_2(\delta)}{\theta+\eta_B}
                         -(1+\xi)h_K\right)
             -o_{K\to\infty}(1)-o_{m\to\infty}(1).
$$
By concavity and the parity bijection at length $m$,
$h_K\ge h_*/2$ eventually. Choose $\xi,B$ so that
$1/(\theta+\eta_B)>1+\xi$, then $\delta$ small enough
for a fixed positive lower bound in parentheses. These
choices fix $a$. Taking $K$ sufficiently large and then $M$
large proves (1).

## 3. A restriction for subpower strips

Suppose instead the states are in $[M,M^{1+o(1)}]$, choosing
$m$ to cover the upper endpoint. Keep the count hypothesis.
Take any subsequence with a stationary parity limit $\mu$,
of entropy rate $h>0$. If for any such sequence of intervals
and either choice of $C$ one has $w\to h$, then **every
positive-entropy ergodic component is the independent fair
law**, up to a null set. In particular
$$
                       h\le 2(1-1/\gamma).
$$

To prove this let $\rho$ be the mass of positive entropy
components. Use the binary predictor of [Later §4](Later.md)
conditional on the exterior, with $h$ the saturation rate
here. Its conclusion is now expected coverage of at least
$(\rho-\epsilon)l$ for each fixed $\epsilon>0$, with suitable
fixed grouping parameters. In fact the probability of an
interval with no mark under the limiting infinite-past
predictor can be made smaller than $1-\rho+\epsilon/4$ by
choosing the test interval long and the marking threshold
small. This follows by the same ergodic argument on the
positive entropy components. The lookback approximation,
conditional predictor comparison by entropy saturation and
inactive-run count are unchanged, allowing an arbitrarily
small error.

At fixed $K$ all block discrepancies are $o(l)$ and the
dependence cost is $o(l)$ by saturation and the upper
entropy rate $h$ from fixed-word partitions. Thus the
preceding calculation gives $(1+\xi)h\ge\rho-\epsilon$
after taking $M$ and then $K$ large. Indeed $H_t/t\le h+o(1)$
as an upper bound by the same partition argument. Hence
$h\ge\rho$, requiring equality since every binary component
has entropy rate at most one. The fair law is the unique
law attaining one. The mean grade fraction $1/\gamma$
is at most $\rho/2+1-\rho$, proving the stated bound.

The estimates do not rule out a population in which the
exterior nearly determines all small erased intervals.
They do not by themselves permit iterating (1) on a
smaller height scale.

[curv]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Curvature.md
