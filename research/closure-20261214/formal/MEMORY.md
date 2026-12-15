# Exact density thresholds for bounded gaps of finite memory

**PROPOSED written theorem, conditional on the lift estimates
in [MARKOV](MARKOV.md).** This gives the analogue of
[PR 237, TILTED][T] through the second moment for positive
finite-memory sources of bounded gaps. Neither independence
of gaps nor geometric probabilities are required.

## 1. Thresholds

Take $K\ge4$ and a fixed memory length $d\ge0$. At history
$s\in\{1,\ldots,K\}^d$ draw the next gap $g$ with strictly
positive probabilities $p_{s,g}$, and write $\sigma(s,g)$ for
the shifted history. At $d=0$ there is one history. Write
$h$ for the stationary entropy rate in nats. For any initial
history $s$, let $\mu_s$ be the law on the ternary units of
$$
 Y=\sum_{i\ge1}3^{i-1}2^{-G_1-\cdots-G_i}.
$$
Write $W_{s,r}$ for its density on the first $r$ trits relative
to additive Haar probability $m$ on $\mathbb Z_3$. Define
the finite nonnegative matrix
$$
    A_v(s,t)=\sum_{g:\,\sigma(s,g)=t} 3^{v-1}p_{s,g}^{\,v}.
$$

* If $h\le\log3$, all $\mu_s$ are singular. If $h>\log3$,
  all are absolutely continuous.
* For fixed $1<v\le2$ the necessary and sufficient condition
  for a density in $L^v(m)$ is $\rho(A_v)<1$, with $\rho$
  the spectral radius. In this case for every $C>0$
  $$
        \|W_{s,r}-D_s\|_v\ll_C (1+r)^{-C},\qquad \mu_s=D_s\,dm.    \tag{1}
  $$
  At equality $\|W_{s,r}\|_v^v\gg 1+r$ for every initial
  history. Above one the moments grow at least exponentially.
* For $K\ge6$ in the absolutely continuous range, every
  $D_s$ is strictly positive almost everywhere on units.

All statements include a stationary start, by the finite
mixture and positivity. The constants can depend on the given
chain. No rate uniform as $K$ tends to infinity is claimed.

For iid geometric gaps of parameter $p$ conditioned to be
at most $K$, the second-moment eigenvalue is
$$
           \frac{3p}{2-p}\frac{1+(1-p)^K}{1-(1-p)^K}.
$$
In particular for $p=1/3$ it is strictly below one throughout
$K\ge4$.

## 2. Entropy and the singular side

The history chain is primitive. The function
$F(v)=\log\rho(A_v)$ is real analytic and convex, by the simple
Perron eigenvalue and Hölder on weighted path sums followed
by taking the log growth rate. We have
$$
   F(0)=\log(K/3)>0,\qquad F(1)=0,\qquad F'(1)=\log3-h ,
$$
the last by differentiating with the stationary and constant
eigenvectors. In particular $\rho(A_v)<1$ for some $v>1$
arbitrarily close to one if $h>\log3$. Conversely $F(v)\le0$
at some $v>1$ implies $h>\log3$, since otherwise convexity
and equality would make $F$ identically zero on an interval,
contradicting analyticity and $F(0)>0$.

At the sampled address the realized prefix alone gives
$$
       \log W_{s,n}(Y)\ge \sum_{i=1}^n\log(3p_{s_{i-1},G_i}),
                     \qquad s_i=\sigma(s_{i-1},G_i).             \tag{2}
$$
For $h<\log3$ the right side has positive drift. At equality
it has infinite positive limsup almost surely. To see this,
cut at returns to a fixed history, dropping the initial
incomplete excursion. The complete rewards are iid with
finite variance by the exponential return tail. Their mean
is zero by the ergodic theorem applied at the returns.
They cannot all be zero almost surely. If so, every closed
word through that history would have reward zero, by
positivity. The edge rewards would be differences of a
potential on the strongly connected history graph, defining
the potential by summing from the chosen history. This
would give $3p_{s,g}=u(\sigma(s,g))/u(s)$ with $u>0$.
Summing over $g$ contradicts $K>3$ at a history minimizing
$u$. Thus the iid central limit theorem gives probability
tending to $1/2$ of exceeding any fixed level at a given
return index tending to infinity. The probability of infinite
positive limsup is at least $1/2$ by taking countably many
levels, and hence one by the tail zero-one law.
The Haar density martingale has finite limit $m$-almost
everywhere. Therefore (2) proves singularity in both cases.

## 3. A finite Markov clock

Assume $\rho(A_v)<1$ and put $q=v/(v-1)$. Encode each gap
by zeros followed by a one. The binary process can be generated
by a Markov chain with state $(s,a)$, where $a$ is the number
of zeros so far in the current gap, $0\le a<K$. With
$P_s(a)=\sum_{g>a}p_{s,g}$, the transitions are

* to $(s,a+1)$ with bit zero and probability $P_s(a+1)/P_s(a)$
  when $a+1<K$,
* to $(\sigma(s,a+1),0)$ with bit one and probability
  $p_{s,a+1}/P_s(a)$.

This chain is irreducible and has a self-loop at the
all-ones history with age zero. The trit law of interest
starts from $(s,0)$. The stationary bit frequency is
$1/\mathbb E G$ under stationary gaps, by the ergodic theorem
at the renewals. Since $h\le H(G)\le\mathbb E G\log2$
by relative entropy against weights $2^{-g}$, the mean
log real drift per bit is positive.

Divide into blocks of fixed large length $L$. Reveal each
block's entrance and exit states and counts of every
directed bit transition. Within a class the words have the
same conditional probability given the entrance state.
Their trit grade $r$ is the number of ones. The number of
classes is polynomial in $L$ at fixed chain.
Make the following additional split and recombination.
From the all-ones history at age zero single out the two
words starting with gap pair $(1,2)$ or $(2,1)$ followed
by $L-3$ gaps of one. Take $L\ge d+3$. Both finish at that
same entrance state. Put them into one special class,
removing them from their original classes.

These classes are the clock symbols. The stationary clock
chain is finite Markov since the next class law depends
only on the exit state. It is primitive since the bit
chain has a strictly positive sufficiently high power.
The symbol determines the grade, and conditional on the
clocks the word choices in different blocks are independent.
At grade $r$ and one positions $t_i$ the trit map is
$$
        z\mapsto (D+3^r z)/2^L,\qquad
                D=\sum_{i=1}^r 3^{i-1}2^{L-t_i}.
$$
Different words at a common grade have distinct $D$ modulo
$2^L$, by reading successive lowest binary exponents.
On an ordinary class use this full list and extra mask one.
For the special class use a singleton with the pair $(2,1)$
and a separate random displacement of $2^{L-2}$ for the
other choice. Its squared characteristic function is
$|1-c+c e^{2\pi i 2^{L-2}x}|^2$ with $0<c<1$.
This supplies the dyadic test in MARKOV.

The grade atom estimate MARKOV (1) follows directly.
Condition on the states at the block boundaries. The grades
are then independent. At a boundary pair consisting twice
of the all-ones age-zero state, the possible grades include
$L$ and $L-1$, each with fixed positive probability.
With exponentially small exceptions a positive fraction
of the boundary pairs have this form by finite Markov
concentration. On those pairs condition on membership
in the two grades and apply the binomial atom bound to
the resulting choices. This gives $O(l^{-1/2})$ at $l$
blocks under stationarity, hence also with any given
initial clock by bounded likelihood ratio.

We check the spectral condition MARKOV (2) by row sums.
From any bit entrance $x$ let $p_x(w)$ be the probability
of a length-$L$ word and $r(w)$ its grade. Then uniformly
in the entrance,
$$
             \sum_w 3^{(v-1)r(w)}p_x(w)^v\ll e^{-c_0 L}           \tag{3}
$$
for some $c_0>0$. The first possibly incomplete gap and
final incomplete zeros have bounded length and cost.
For the complete intervening gaps sum first over their
number $j\ge L/K-2$ and drop the total-length restriction.
Each contribution is bounded by a constant times a row
sum of $A_v^j$, proving (3).

For a clock class $t$ of probability $p_x(t)$ with list
size $d_t$, its term in the row sum is
$p_x(t)(3^{r_t}/d_t)^{1/q}$. Its $v$-th power equals that
class's contribution to (3) by uniformity of the words,
except for the special class where it is at most $2^{v-1}$
times the contribution. Hölder over polynomially many
classes makes the row sum less than one for $L$ large.
This verifies MARKOV (2), and the reversed stationary
chain also satisfies that condition.

## 4. Passing to the density

Given the first $n$ clocks let $g_n$ be the trit density
from their conditional digit lists with Haar input at the
inner end. It is constant on cells of depth the total grade
and is the projection of the conditional infinite law to
that depth. The difference from $g_{n-1}$ has squared
$L^2$ norm equal to the primitive lift sum of
[MARKOV](MARKOV.md) started at zero with reversed clocks.
Indeed the frequencies through the old depth are unchanged
and the others are enumerated by the first nonzero lift,
with squared magnitudes products of the indicated squared
masks, as in [PR 231, AC (3)][A]. The actual clock law from
a fixed entrance is dominated by a constant times its
stationary version since the initial state has positive
stationary probability. Thus interpolation with
$\|g_n-g_{n-1}\|_1\le2$ and MARKOV (3) give
$$
          \mathbb E\|g_n-g_{n-1}\|_v
                 \ll \mathbb E\|g_n-g_{n-1}\|_2^{2/q}
                 \ll_C (1+n)^{-C}.
$$
The expected densities converge in $L^v$ to the density
of $\mu_s$, as confirmed by testing finite cylinders.
Projection to $r$ trits fixes the terms through
$\lfloor r/L\rfloor$ blocks, proving (1).

## 5. Necessity and the critical moment

Put $M_n(s)=\int W_{s,n}^v\,dm$. The first gap identity is
$$
     W_{s,n}(y)=\sum_g 3p_{s,g}\mathbf1_{\{2^g y\equiv1\bmod3\}}
                              W_{\sigma(s,g),n-1}(I_g y).
$$
Positivity and the branch Jacobian give $M_n\ge A_v M_{n-1}$.
This gives exponential growth when $\rho(A_v)>1$.

If $\rho(A_v)=1$, §2 gives $h>\log3$, so the densities
exist at some smaller exponent. For at least one history
two nonnegative terms of the limiting first gap identity
overlap on a set of positive Haar measure. Otherwise the
sampled trit address and history determine the next gap
almost surely, since the terms are precisely the densities
of its joint alternatives. To see the contradiction,
start at a stationary history. Conditional on the initial
history and the first $n$ address trits, the entropy of
the first $n$ gaps is the sum, over $j=1,\ldots,n$, of
the entropy of one gap given its history and $j$ trits of
its current address. Indeed the preceding gaps recover
the remaining address to exactly this precision, and the
source has the stated finite memory. These terms tend to
zero under the suggested determination, by martingale
convergence. The resulting $o(n)$ is impossible since
the unconditioned gap entropy given the initial history
is $nh$ and the trits supply at most $n\log3$.

At a history with overlap, take the $v$-th power of the
finite identity and subtract the sum of individual $v$-th
powers. This is nonnegative. Almost everywhere convergence
and Fatou give an integral bounded below by a positive
constant for all large $n$. Thus $M_n\ge A_v M_{n-1}+c e_s$
eventually, with $e_s$ a coordinate vector. Primitivity
and $\rho(A_v)=1$ give the linear lower bound at every
history.

## 6. Positivity almost everywhere

All $\mu_s$ are mutually comparable with fixed constants,
by comparing the first $d$ gap probabilities, after which
the history is known. Their densities thus have a common
zero set $E$ on units up to null sets. If $K\ge6$, the
first gap identity makes $E$ closed under all legal choices
through six up to null sets. Use the kernel $P$ choosing
uniformly between the two such choices at each unit.
It preserves unit Haar probability, with reverse kernel
choosing independently and uniformly from the six forward
maps. Indeed each branch has Haar Jacobian $1/3$ in that
direction. Thus $P1_E=1_E$ almost everywhere. For any test
$f$ on $r$ trits the reverse kernel to power $r$ sends
$f$ to its Haar mean, since the compositions completely
determine those trits. Pairing with $1_E$ gives independence
of $E$ from every finite cylinder. Its measure is zero
or one, and the latter contradicts integral one.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
[A]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md
