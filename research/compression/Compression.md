# An explicit exponent for uniform interval compression

**Explore · PROPOSED · written proof for review.** For the stronger
$.936$ estimate on this branch see [Hybrid](Hybrid.md).
[PR 229](https://github.com/GettysburgResearch/collatz/pull/229)
already obtained $.939$ for the quadratic clock and an earlier
halving deadline by a different argument. This note records the
binary method with a linear common clock.

 Use the ordinary
shortcut $T(2u)=u,\ T(2u+1)=3u+2$ on nonnegative integers. Write
$J_j(x)$ for the number of odd departures in the first $j$ steps.
Logs are binary. For an arbitrary interval $I$ of $m$ consecutive
nonnegative integers, put $k=\lceil\log m\rceil$.

* There is an absolute $C$ such that after $\lceil Ck\rceil$ steps
  the number of **distinct pairs** $(T^{\lceil Ck\rceil}x,J_{\lceil Ck\rceil}(x))$,
  $x\in I$, is $O(m^{0.94})$. The same bound holds at every later clock.
* Every single ordinary orbit has $O(m^{0.94})$ distinct states in
  $I$. In particular for $s>0.94$ the sum of $x^{-s}$ over distinct
  orbit states $x\ge Y\ge1$ is $O_s(Y^{0.94-s})$, uniformly in the orbit.
* At most $O(m^{0.94})$ positive launches in $I$ fail to go strictly
  below half their own launch value by $\lfloor 8k/5\rfloor$ steps.

These conclusions do not exclude a single infinite escape or cycle.
The exponent is numerical. The threshold and implied constants
are ineffective because of the Subspace Theorem. The clock constant
for the first assertion can be taken to be $10^6$.

[Uniform compression, rStation 28][rs] proves a power saving below
$H_2(\log_3 2)=0.949955527\ldots$ without giving the exponent
in that saving. We use its two-window strategy and translated
interval recursion. Our changes are a binary conditional entropy
inequality with an explicit coefficient, varying the reference bias
inside each block, and an observation argument for separated random
blocks with unequal local slopes. The observation method is related
to [Plasma AI, L14335][pl]. Our common clock for halving is longer
than the one in §8.2 of [rStation 28][rs].

## 1. The source estimate

Set
$$
 \gamma=\log 3,\quad \alpha=1/\gamma,\quad
 \theta=H_2(\alpha),\quad \mu=\log(\alpha/(1-\alpha)),\quad
 \epsilon=10^{-5}.
$$
Here $H_2$ is binary entropy. We will use only
$$
  1.584<\gamma<1.585,\quad .773<\mu<.774,\quad
  .94995<\theta<.95,\qquad \ln2<.694 .
$$
The [finite check](check.py) includes rational bounds for these
constants.

Call a launch retained if
$$
               \gamma J_j-j\ge-\epsilon k\qquad
                         (0\le j\le \lfloor 8k/5\rfloor).         \tag{1}
$$
We claim that for all sufficiently large $k$ the number of retained
launches is less than $2^{.94k}$. Suppose otherwise along a sequence
with $k\to\infty$.

Fix a large $K$. Divide the first $k$ letters into $K$ blocks of
lengths $\ell_i=k/K+O(1)$, indexed from the **right**. Record
in each block its weight $q_i$, a cut realizing the maximum
suffix excess $P_i$ as in [Replacement](Replacement.md), and the
weight on that suffix. Use a deterministic tie rule. There are
$2^{O_K(\log k)}$ records. Restrict to one with at least
$2^{.94k-O_K(\log k)}$ retained launches, and let $W$ be the first
$k$ parity letters of a uniform launch in this class. These words
are distinct. Indeed the affine formula modulo $2^k$ gives one
initial residue for a fixed word, and $m\le2^k$. Thus
$$
     h=H(W)/k\ge .94-o(1),\qquad
     e=J_k/k-\alpha\ge-\epsilon/\gamma,\qquad
     \delta=\theta-h<.01+o(1).
$$
All little-oh terms until the last limiting step are for fixed $K$.
The divergence per date from independent bits of bias $\alpha$ is
$$
                           D_0=\delta-\mu e\le .01001+o(1).       \tag{2}
$$
In particular $e\le \delta/\mu$. By (1) every suffix of the word
has excess at most $(\gamma e+\epsilon)k<k/10$.

## 2. Charging local changes in slope

Put
$$
 R_i=\ell_i+P_i-\gamma q_i,\qquad
 v_i=(P_i+R_i)/\ell_i,\qquad V=k^{-1}\sum_i\ell_i v_i .
$$
The two pieces at the cut have total excesses $-R_i$ and $P_i$.
In particular $0\le v_i\le1$ and
$\sum_i P_i/k=(V+\gamma e)/2$.
Counting independent words of the specified lengths and weights
on both pieces, the entropy cost relative to bias $\alpha$ per
block is at least
$$
     \sum_{\rm pieces} l D({\rm Bern}(p)\Vert{\rm Bern}(\alpha))
      \ge \frac{2}{\ln2}\sum l (p-\alpha)^2
      \ge 1.14\,\ell_i v_i^2 .                                  \tag{3}
$$
Here $l,p$ are piece length and observed frequency, empty pieces
omitted. Use $\binom l{pl}\le 2^{lH_2(p)}$, the second derivative
bound for binary divergence and Cauchy–Schwarz. Thus
$1.14\sum\ell_i v_i^2/k\le D_0$.

Mark a block bad if $\gamma q_i<.60\ell_i$. Write $B$ for total
bad length divided by $k$. Then $v_i>.40$ on bad blocks.
Use a product reference $Q$ as follows. On a bad block use uniform
choices of bits with the two prescribed weights, without imposing
the maximum-suffix test. On each other block change the binary
log odds of independent bits from $\mu$ to $\mu-s$ on the first
piece and $\mu+s$ on the second piece, with $s=.216$.
All these new biases belong to $[1/3,2/3]$.

Writing $D=D(W\Vert Q)/k$, we have
$$
        D\le\delta-\mu e-\frac{s}{\gamma} V+.00405-.10 B.         \tag{4}
$$
In fact the log likelihood gain of the tilted reference on
the two pieces is at least
$(s/\gamma)\ell_i v_i-(\ln2)s^2\ell_i/8$.
The normalizing log $\log(1-\alpha+\alpha 2^t)$ has derivative
$\alpha$ at zero and second derivative at most $(\ln2)/4$.
On a bad block the gain from (3) is at least
$1.14\ell_i v_i^2\ge (s/\gamma)\ell_i v_i+.10\ell_i$
for $.40\le v_i\le1$. Adding the gains proves (4).

## 3. Entropy visible after the original $k$ dates

Designate $i$ eligible when $i<K$, neither $i$ nor $i+1$ is bad,
and $P_i\le .16\ell_i$. Thus
$\ell_i+P_i<\gamma(q_i+q_{i+1})-.01 k/K$ for large $k$.
Write
$$
      L=k^{-1}\sum_{\rm eligible}\ell_i,\qquad
      P=k^{-1}\sum_{\rm eligible}P_i,\qquad r=4/9 .
$$
For sufficiently large fixed $K$ and then large $k$, $L>.52$.
Indeed $1-L\le 2B+D_0/(1.14\cdot.16^2)+1/K+o(1)$
by (3), and $B\le D_0/(1.14\cdot.40^2)$.
Take $\rho=K^{-1/4}$ and
$$
                    t=\lceil (r(L+P)+2\rho)k\rceil .
$$
For large enough $K$, $k/5<t<.60k-1$ since $L+P\le1.16$.

For the observation $f$ of [Replacement §1](Replacement.md), we claim
$$
          H(f(N(W)))/k\ge r L-\frac{14}{9}D
                                  -O(K^{-1/2})-o(1).             \tag{5}
$$
Use (1) there. The expected total of $\ell_i+P_i$ on its random
list is $r(L+P)k$ and the variance is $O(k^2/K)$ with absolute
constant by §4 there. Except for probability $O(K^{-1/2})$, the
total is at most $t-\rho k$. By [Observation](Observation.md)
all the activated uniform integers are recovered from the observation
on each such list. Thus its entropy given the list, averaged over
lists, is at least $r(L+P)k-O(K^{-1/2})k-o(k)$ by nonnegativity
on the remaining lists and the upper bound $O(k)$ for the sum
of lengths. The charge $rP k$ in Replacement leaves (5).

For the opposite bound put $q=J_k$. We have
$T^k x\equiv 2^{-k} N(W)\pmod{3^q}$.
The integer quotient $\lfloor T^k x/3^q\rfloor$ has $O(k+1)$
possible values even if the location of $I$ is arbitrarily large:
$x/2^k$ ranges over length at most one and
$0\le N(W)/(2^k3^q)\le k$. The next $t$ parities determine
$T^k x$ modulo $2^t$, so these parities and $O(\log k)$ further
bits suffice for $f(N(W))$. By (1), these $t$ letters have at
least $\alpha t-(e+\epsilon/\gamma)k$ ones. Their entropy is
bounded above using the cross entropy with bias $\alpha$, giving
$$
           H(f(N(W)))/k\le\theta\, t/k+
                                     \mu(e+\epsilon/\gamma)+o(1). \tag{6}
$$

## 4. The numerical margin

The quantity $L-\theta(L+P)$ satisfies
$$
 L-\theta(L+P)\ge .05-.95(V+\gamma e)/2-.10B-O(1/K)-o(1).          \tag{7}
$$
Sum $.05\ell_i-.95P_i$ over all blocks. Omitting blocks with
$P_i>.16\ell_i$ cannot decrease that sum. Omitting bad blocks,
their neighbors and the last block loses at most
$.05(2B+1/K+o(1))k$.
Combine (4)–(7) and $9r/14=2/7$ to get
$$
\begin{aligned}
 \delta\ \ge\ &
  \frac{.10}{7}-.00405
   +\left(\frac{s}{\gamma}-\frac{.95}{7}\right)V
   +\left(\frac{5\mu}{14}-\frac{.95\gamma}{7}\right)e\\
 &+\left(.10-\frac{.20}{7}\right)B
      -\frac{9\mu}{14\gamma}\epsilon -O(K^{-1/4})-o(1).
\end{aligned}
$$
The three displayed variable coefficients are positive, and
$e\ge-\epsilon/\gamma$. First take $k\to\infty$ at fixed $K$,
then $K\to\infty$. The lower bound on the limiting deficit is
greater than $.0102$, contradicting $\delta<.01+o(1)$.
Equivalently, for a sufficiently large fixed $K$ the bound
already contradicts (2) and $h\ge.94-o(1)$ at all large $k$.
This proves the source estimate.

## 5. Linear common clock and consequences

For any omitted launch let $j$ be the **first** failure of (1).
In the affine formula at $j$ the term $3^{J_j}2^{-j}x$ has slope
less than $2^{-\epsilon k}$. Its additive intercept is at most $j$:
each odd date $i<j$ contributes
$2^{i-j}3^{J_j-J_{i+1}}$, at most 1 since the excess at $j$
is below all preceding excesses. Therefore at fixed $j,J_j$
all images lie in one interval of length at most
$2^{(1-\epsilon)k}+O(k)$ including rounding.
For sufficiently large $k$ this is at most $2^{k'}$ with
$k'=\lfloor(1-\epsilon/2)k\rfloor$.
At most $O(k^2)$ classes of $(j,J_j)$ occur.

Let $G(k)$ be the supremum of the number of distinct labelled
pairs over intervals of at most $2^k$ launches at time $10^6 k$.
Counts cannot increase at later times because both coordinates
update deterministically from the pair. The remaining clock after
$j$ is at least $10^6 k'$. The prefix count $J_j$ is fixed in
its class, so $G(k)\le 2^{.94k}+O(k^2)G(k')$ for large $k$,
padding intervals if needed. Induction gives $G(k)=O(2^{.94k})$,
since the ratio of the second term to the proposed majorant tends
to zero. The orbit-set conclusion follows by injectivity of iteration
on a simple orbit, or by discarding at most the last $10^6 k$
transient points before a cycle. Sum dyadic shells for the tail.

Finally the first failure gives $T^j x\le 2^{-\epsilon k}x+j$,
which is below $x/2$ at all sufficiently large $k$ for $x>8k$.
The other $O(k)$ launches are negligible. This proves the halving
assertion even at that shorter deadline.

[rs]: https://rstation.ai/problems/collatz/papers/28
[pl]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L14335_binary_followers_from_correlated_digits/_proof.md
