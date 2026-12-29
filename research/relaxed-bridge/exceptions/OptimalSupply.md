# Reaching the entropy threshold with prescribed inverse targets

**Explore · PROPOSED, source-qualified.** The new ingredients are
the square-integrable law in [Blocks](Blocks.md) and a finite
search before each selected word. The search allows the coding
density to vanish on part of the space. We give a separate
proof of the supplied-state step in [Returns](Returns.md) using
the fixed-return rule of [Weaver, Paper 128 v1][returns]. Compare
[Tilted entropy transfer][tilt] and [Weaver 127 v1 §12][weaver].
No stationary-law theorem is needed for (1), and no effective
thresholds are obtained.

## 1. Scope and formulas

All logarithms here are natural. Put
$$
  H(a)=a\log a-(a-1)\log(a-1),\qquad H(a_*)=\log3,\qquad
                   \theta_*=1/a_* .
$$
The unique solution above one is
$a_*=1.64179412077\ldots$, $\theta_*=0.60908976792\ldots$.
Indeed $H$ increases strictly from zero to infinity. We have
$a_*>\log_2 3$, since $H(a)\le a\log2$ with equality only at
$a=2$.

Use $U=\mathbb Z_3^\times$ and normalized Haar probability $h$
on $U$. A letter $g\ge1$ at $y$ is legal if
$I_g y=(2^g y-1)/3$ lies in $U$. For a word $w=(g_1,\ldots,g_n)$,
apply the letters in order, requiring legality throughout.
Put $S(w)=\sum_i g_i$. From a positive odd integer unit, every
state along such a word is a positive odd integer unit. Reversing
the word gives exact ordinary odd returns. In particular different
words of the same length from a fixed such target have different
launches by deterministic forward valuations.

The proposed main conclusion is the following. For **each**
$a>a_*$ and $\varepsilon>0$, all sufficiently large $n$ and
**every** $y\in U$, there are at least
$$
            \exp(n(H(a)-\log3-\varepsilon))                      \tag{1}
$$
legal length-$n$ words with $|S(w)/n-a|<\varepsilon$.
All letters can be bounded in terms of $a,\varepsilon$ only.
[Coefficient](Coefficient.md) applies this to first visits in
ordinary positive trajectories. Statement (1) is a lower
bound, with no exact-total requirement.

## 2. A positive-measure source of words

Fix small $\delta>0$. Choose a large integer $b$ and $u$ the
nearest integer to $ab$. Take **all** compositions of $u$ into
$b$ positive parts as the digit dictionary of Blocks. Then
$$
 \frac ub\to a,\qquad
       \frac1b\log M=\frac1b\log\binom{u-1}{b-1}\to H(a)
$$
by Stirling's formula. Require errors $<\delta$ and
$M>3^b$. Hold $b,u$ fixed thereafter.

Use the random concatenation from Blocks. The coded point $Y$
is a unit, and the inverse letters successively erase the gaps
of the code. Let $\rho$ be the density of $Y$ relative to $h$,
supplied by [Blocks (2)](Blocks.md). On deleting $k$ whole
blocks, $N=kb$ letters, the new point $Y'$ has the same law.
For any prescribed $k$ dictionary digits, concatenate them to
a word $w$. Given $Y=y$, its conditional probability is
$$
            3^N M^{-k}\frac{\rho(I_w y)}{\rho(y)}                \tag{2}
$$
on legal words, for almost every sampled $y$, and zero on
illegal words. Indeed the coding map from the suffix is affine
of slope $3^N2^{-ku}$ and sends $U$ bijectively onto the legal
source cylinders for $w$. Its Jacobian in additive Haar measure
is $3^{-N}$. This gives the formula simultaneously for all
counts and words by change of variables.

The quantity $\log\rho$ is finite almost surely under the
sampled law. Thus $(\log\rho(Y')-\log\rho(Y))/N\to0$ in
probability. Except on a set of sampled sources of measure
tending to zero, at least half of the conditional mass is
therefore on words with probability at most
$\exp(-N((\log M)/b-\log3-\delta))$. All these words have
total $ku$. Let $G_N$ be the set of sources with at least
$$
                     \exp(N(H(a)-\log3-3\delta))                 \tag{3}
$$
legal words from this dictionary. For large $k$ we have
$\Pr(Y\notin G_N)\to0$. The test for $G_N$ uses only the first
$N+1$ trits. Put $A=\{0<\rho<\infty\}$. We get
$$
                   h(A)>0,\qquad h(A\setminus G_N)\to0 .         \tag{4}
$$
For example, restrict first to $\rho\ge\epsilon$ and then send
$\epsilon\downarrow0$. Nothing here gives $h(G_N)\to1$.

## 3. Entering the good set

Use the class $C=2+3\mathbb Z_3$ of units with first trit two.
Doubling is Haar-ergodic on $U$, since it acts transitively at
every finite precision. Indeed two generates the units modulo
$3^r$ by $v_3(4^l-1)=1+v_3(l)$, and the conditional expectations
of any invariant indicator on the finite partitions are constant.
The set $1+3A$ has positive Haar measure by (4). Consequently for
Haar-almost every $y\in C$ some positive $g$ has $2^g y\in1+3A$.

Choose a fixed $L$ such that the first $L$ attempts fail on
less than $\delta/2$ of $C$ under its normalized Haar law.
For $N$ sufficiently large, (4) and invariance under doubling
then show that at least a $1-\delta$ proportion of $C$ has
$$
                  I_g y\in G_N\quad\text{for some }1\le g\le L.
$$
The loss from replacing $A$ by $G_N$ is bounded by
$2L h(A\setminus G_N)$, and no uniformity in $L$ is required.
Hold $L$ fixed while increasing $N$, requiring $L/N<\delta$.

## 4. A finite return rule from all supplied states

Use [Returns §2](Returns.md), with $\ell=N+2$. Divide $C$ into
its $3^\ell$ cells modulo $3^{\ell+1}$. At a successful cell
choose the least successful $g$, take one of the counted words
uniformly at its new source, then add a final letter through six
returning to $C$. Such a final choice always exists, by solving
$2^g x\equiv7\bmod9$ at the terminal unit $x$. All these choices
are functions of the cell and the uniform word selection. The
search test after one gap uses $N+1$ trits of the new source, and
the final return needs two trits after $N+1$ gaps. Hence the
cell precision suffices. For small $\delta$ and large $N$ the
number of distinct selected words is at least two by (3).

At an unsuccessful cell choose uniformly between two fixed
legal $\ell$-gap words through six, with last letter chosen to
return to $C$. To obtain them use both legal choices through six
at the first step, any legal choices thereafter up to the final
step, and the specified return. Each word is legal throughout
the cell and maps the whole cell onto $C$ by the affine equation.

For this fixed rule the Haar means in [Returns (3)](Returns.md),
per gap, satisfy
$$
 \text{mean cost}=a+O_a(\delta),\qquad
 \text{mean negative log action probability}
                  \ \ge H(a)-\log3-O_a(\delta).
$$
For the cost use the fixed total $ku$ of the middle part on
success, the two boundary costs at most $L+6$ and a bound of
six per gap on failure. The second estimate uses (3) and the
successful fraction. Returns gives simultaneous concentration
of both averages over many rounds uniformly from every supplied
source in $C$.

For an arbitrary $y\in U$, start with one letter through six to
reach $C$. Use as many complete rounds as possible, padding at
the end with fewer than $\ell$ legal letters through six. These
two deterministic additions are negligible at fixed rule as
$n\to\infty$. Take $\delta$ sufficiently small compared with
$\varepsilon$ and then $n$ large. At least half the probability
is on words of the indicated costs, each of individual probability
at most $\exp(-n(H(a)-\log3-\varepsilon/2))$. Different sequences
of round labels give distinct words since their lengths are fixed.
This proves (1).

## 5. Optimality for Haar sources

Let $C_n(y)$ be the minimum total over legal length-$n$ words.
Then
$$
   \limsup_n \sup_{y\in U} C_n(y)/n\le a_* ,\qquad
                  C_n(y)/n\to a_* \quad(h\text{-almost surely}). \tag{5}
$$
The upper bound follows from (1) by taking $a\downarrow a_*$.
For the lower bound, a specified length-$n$ word is legal at an
$h$-proportion exactly $3^{-n}$ by the same affine change of
variables as (2). There are $\binom{\lfloor an\rfloor}{n}$
words of total at most $an$, of log count $nH(a)+o(n)$ for
$a>1$. Below $a_*$ use a summable union bound and then a
countable limit. For $a>a_*$ the same argument with Markov's
inequality gives upper exponential rate $H(a)-\log3$ for the
number of such legal words from almost every supplied state.
Apply (1) just below $a$ for equality. By monotonicity and
continuity this conclusion holds for all $a>a_*$ simultaneously
off a common null set.

Every supplied source also has an infinite legal path with
$S_n/n\to a_*$. For each precision $1/j$ use (1) just above
$a_*$ to obtain one fixed length $n_j$ at which the target
precision holds from every state. Concatenate such words,
repeating stage $j$ enough times to have at least $j n_{j+1}$
letters in the completed prefix before the next stage. Each
partial word costs at most its full total, so these partial
effects are negligible. At a Haar-generic source the conclusion
of (5) bounds the lower mean on every infinite path as well.

Precisely, use [Leen v1 §5][leen] as restated in
[Weaver 127 v1 §12][weaver]. Write $N_t$ for the number of odd
inverse steps among the first $t$ shortcut inverses. The slope
$\Theta(y)=\sup_w\liminf_{t\to\infty}N_t(w)/t$ is over infinite
admissible paths, and $\Theta_\infty$ is its almost sure value
for Haar $y$. Each gap $g$ consists of $g-1$ doublings and one
odd inverse. At the $n$th odd inverse, $t=S_n$ and $N_t=n$.
For the constructed path $S_n/n\to a_*$ controls all intermediate
times by squeezing between adjacent dates. In the other direction,
paths with finitely many odd steps have slope zero, and (5)
bounds $n/S_n$ above by $1/a_*+o(1)$ on every other path for
Haar-generic $y$. Hence $\Theta_\infty=\theta_*$. Formula (5) also
identifies the limit of the optimal finite-window rewards in
[Weaver Theorem 11][weaver], since the two first-trit means
of $C_n/n$ converge by bounded convergence ($C_n\le 6n$).
Allowing a final nonunit affects only the last step because it
cannot support another letter.

These are Haar upper bounds. We have no such optimality statement
at the specific integer $1$. The all-target conclusion at $1$ is
the lower count, alongside the existence assertions above.

[returns]: https://rstation.ai/problems/collatz/papers/128
[weaver]: https://rstation.ai/problems/collatz/papers/127/v1
[leen]: https://doi.org/10.5281/zenodo.23268829
[tilt]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md
