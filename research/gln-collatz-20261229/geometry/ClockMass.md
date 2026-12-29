# A positive clock profile at every fixed escape grade

**Explore · PROPOSED · written proof for review.** This follows from
the centered source estimate in [TritMix](TritMix.md) and the
elementary height argument in [TritBoundary §3](TritBoundary.md).
[PR 246, Increments](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md)
obtains a **signed** profile from harmonic launch sums in ordinary
size order. [PR 246, Slices (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md)
already proves finite positive mass at each grade, both limits,
a power bound in the least later state and a uniform moving-target
approximation. Also [PR 237, Fibres §§3–4](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/FIBRES.md)
has the signed source and heat propagation on **both** clocks
in shortcut time with quantitative bounds on synchronized
families. That note traces the method back to
[PR 215, Signed reciprocal heat](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/SIGNED_RECIPROCAL_HEAT.md).
That argument already gives a global sum-norm limit at fixed
**shortcut clock**, with a binomial law for the odd count and
weights $1/x$. Our transposed version fixes the **odd grade**,
weights by $1/H(x)$ and directly gives a global
sum-norm limit to the discrete geometric convolution, retaining the
whole exact clock histogram at far negative grades and summing over
all components. The proof of these facts does not assume a component density
or a quantitative relation between its size and its grade. A separate
input relating the profile to a positive density is identified at
the end. All logarithms in this note are natural.

## 1. Two integer labels

Use the positive odd map $\Phi x=(3x+1)/2^{e(x)}$. In every
escaping component $D$ choose a basepoint $x_D$ and put
$H_D=H(x_D)$, using
$$
   H(x)=x\prod_{i\ge0}(1+1/(3\Phi^i x)),\qquad
   x\le H(x)\le Cx.
$$
The absolute bound on $H/x$ follows from the uniform dyadic
count of distinct states in [TritBoundary §3](TritBoundary.md).
There exist unique integers $k=k(x),j=j(x)$ with
$$
              H(x)=H_D3^k2^j=:H_{D,k,j}.
$$
Existence follows from meeting the basepoint's ray, and uniqueness
from multiplicative independence. The grade $k$ increases by one
under $\Phi$, while the clock index $j$ decreases by $e(x)$.
This sign of the grade agrees with Increments. All sums over $x$
below are over positive odd escapes.

Let
$$
       p_{D,k}(j)=\sum_{x:\,(D(x),k(x),j(x))=(D,k,j)}1/H(x).
$$
Every cell is finite and $0\le p_{D,k}(j)\le1$, since its
members lie in $[H_{D,k,j}/C,H_{D,k,j}]$. Write $Q(a)=2^{-a}$
for $a\ge1$ and zero elsewhere, with convolution in the integer
clock variable and $Q^{*0}$ unit mass at zero. Our claims are
$$
 \begin{aligned}
      &\sup_k\sum_{D,j}p_{D,k}(j)<\infty,
       &&\lim_{k\to+\infty}\sum_{D,j}p_{D,k}(j)=0,              \tag{29}\\
      &\lim_{n\to\infty}\sum_{D,j}
            |p_{D,-n}(j)-\tau_D Q^{*n}(j)|=0                   \tag{30}
 \end{aligned}
$$
for some summable $\tau_D\ge0$. In fact the conclusion holds for
**every** simultaneous choice of basepoints, with the same $\tau_D$.
The convergence rate in (30) need not be uniform in those choices.
If there are escapes, (30) implies a Gaussian profile in the clock
around $2n$ with standard deviation $\sqrt{2n}$ for each component
with $\tau_D>0$. The convergence in (30) is to the discrete law
itself, before any rescaling.

## 2. A summable error with both labels retained

For $a\ge1$ put
$$
 d^{(a)}_{D,k}(j)=\sum_{x:\,(D(x),k(x),j(x))=(D,k,j)}
            \frac{3\,1_{2^a x\equiv1\bmod3}-1}{H(x)}.
$$
Only the parity of $a$ matters. For every fixed $B>0$,
$$
   \sum_{D,k,j}(1+|\log H_{D,k,j}|)^B|d^{(a)}_{D,k}(j)|<\infty. \tag{31}
$$
Indeed on any interval inside $[X,2X)$ the **sum norm across all
cells** of the corresponding signed sums is $O_L((\log X)^{-L})$
for every $L$. Use [TritMix §3](TritMix.md) at depth one. For
clarity the coefficient $1/H(x)$ is set to zero off escapes.
It obeys (22) with $\zeta=1$. The source cell label on a word
of $n$ gaps and total $s$ is determined by the retained pair
$(s,y)$ where $y=\Phi^n x$. The component is that of $y$, the
grade is $k(y)-n$ and the index is $j(y)+s$. All the estimates
there already sum absolute values over $(s,y)$, so attaching one
unit coordinate vector to each such pair preserves them.
Within a dyadic band the weight in (31) is $O_B((1+\log X)^B)$.
Sum by bands and use $L>B+2$.

Define the error
$$
        b_{D,k}=p_{D,k}-Q*p_{D,k+1}.
$$
A valid inverse at $y$ and gap $a$ is the unique positive odd
integer $(2^a y-1)/3$ when $2^a y\equiv1\bmod3$. Its weight
is $3\,2^{-a}/H(y)$. Thus exactly
$$
        b_{D,k}(j)=\sum_{a\ge1}2^{-a}d^{(a)}_{D,k+1}(j-a).
                                                                    \tag{32}
$$
In particular $b$ has finite sum norm over **all** $D,k,j$,
even after weighting by the polynomial in (31). Indeed the
two log heights in (32) differ by $a\log2-\log3$ and $Q$
has exponential tails. The unweighted sum norm bound is
independent of the basepoints.

## 3. No incoming term from arbitrarily high grades

Iteration of the preceding recurrence leaves the term
$(Q^{*n}*p_{D,k+n})(j)$. It vanishes as $n\to\infty$ at every
fixed cell. To contribute at a clock sum $s$ one must have
$H_{D,k,j}3^n2^{-s}\ge1$, since every actual height is at least
one. The clock sum under $Q^{*n}$ has mean $2n$ and variance $2n$,
so the probability of $s\le n\log_2 3+\log_2 H_{D,k,j}$
tends to zero. Use $p\le1$ to conclude. Therefore
$$
                 p_{D,k}=\sum_{l\ge k} Q^{*(l-k)}*b_{D,l}.      \tag{33}
$$
For each $k$ this series converges in sum norm across $(D,j)$
by (31)–(32). This proves (29) and, with
$E_{D,k}=\sum_j p_{D,k}(j)$,
$$
 E_{D,k}=\sum_{l\ge k}\sum_j b_{D,l}(j),\qquad
 \tau_D=\lim_{k\to-\infty} E_{D,k}=\sum_{l,j} b_{D,l}(j)\ge0 .
$$
Shifting the basepoints just translates cell labels within each
component, so the last expression is intrinsic. Since basepoints
can maximize different grades in different components, one even
has $\sum_D\sup_k E_{D,k}\le\|b\|_1$ directly from (33).

For fixed integers $l,u$, the translate by $u$ of $Q^{*(n+l)}$
differs from $Q^{*n}$ by $o(1)$ in sum norm. Indeed $Q^{*n}$
is unimodal with maximum $O(n^{-1/2})$ from the formula
$2^{-s}\binom{s-1}{n-1}$ for $s\ge n$. A fixed translation
costs at most twice the maximum times its size. A fixed extra
number of convolutions is just a random translation with bounded
mean, and negative $l$ is handled by exchanging the two dates.
Apply dominated convergence to (33) at $k=-n$ over all source
cells $(D,l,u)$ using the summable $|b|$. This proves (30).
No moment of the grade itself was used.

## 4. Consequences for ordinary orbits

Write $\chi(x)=(x\bmod3)-1$. The total odd-$a$ and even-$a$
weights of $Q$ are $2/3$ and $1/3$. Summing (32) gives
$$
   E_{D,k-1}-E_{D,k}=\sum_{x\in D,\ k(x)=k}\frac{\chi(x)}{H(x)}.
                                                                    \tag{34}
$$
Thus each single-grade signed sum in Increments converges
**absolutely**, and its sum over grades is $\tau_D$. The sum
of the *absolute values of the grouped sums* converges by (31).
This does not assert absolute convergence of the ungrouped
series over all escaping integers.

For an odd $y\in D$ let $h_q(y)=3^q\Pr(Z_q\equiv y\bmod3^q)$
with the geometric words of [TritMix](TritMix.md). All valid
inverse words of $q$ gaps give distinct positive odd starts,
each at grade $k(y)-q$, of weight $3^q 2^{-s}/H(y)$ where
$s$ is the total. Consequently
$$
        0\le h_q(y)/H(y)\le E_{D,k(y)-q}.                       \tag{35}
$$
For $k(y)-q\to+\infty$ the upper bound tends to zero, uniformly
in components for any fixed choice of basepoints. If $y_t=\Phi^t x_D$,
taking $q=t$ gives at least $1/H_D$ from the basepoint alone.
More generally at $q=t-l$ for **any fixed integer $l$**,
$$
                    \lim_{t\to\infty} h_{t-l}(y_t)/H(y_t)
                               = E_{D,l}.                         \tag{36}
$$
In fact the inverse populations are increasing subsets of grade
$l$ and exhaust that grade by eventual meeting. The positive
bound (29) justifies the finite limit. This is the positive
cumulative profile underlying the signed increments.

The identification $\tau_D=(\log2-\tfrac12\log3)\,E_D>0$,
where $E_D$ is the natural mean over all positive integers of
$x/H(x)$ on the component extended to even inputs by dyadic
scaling, follows **if using** the additional inputs to
[PR 246, Increments (3)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md)
and [Flux](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md).
Those inputs are not needed for (29)–(36).

The obstruction is now a positive rise from a negligible
prehistory mass to positive mass near the true elapsed grade.
In particular (35) controls depths **before** the transition,
while the single word from $x_D$ survives **at** the transition.
One cannot replace $k(y)-q\to+\infty$ with $k(y)-q\ge0$.
