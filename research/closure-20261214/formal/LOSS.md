# Inverse prediction charged only to large drops

**Proposed finite theorem.** For every $m$ there are tables
predicting previous parities from current trits with a total
logarithmic loss of order $\log m$ on any $m$-step simple
ordinary trajectory with no drop by more than a fixed factor.
The trajectory may rise by an arbitrary factor. There is also a
single table for use at every date, by sliding windows.

More generally the bill for a whole window depends on **truncated
downward variation**, defined below. There is no stationarity,
independence or entropy assumption on the path. We use the short
list from [INVERSE](INVERSE.md). The new step is to control the
cost of replacing a given distribution of paths by one in which
the successive decisions depend only on the trits still available.
A pair of likelihood ratios, one read backwards, gives this
control. The estimate complements [PREDICT](PREDICT.md), which
uses a different comparison at a fixed trit resolution.

## 1. Statement

Use binary logs except for $\ln$. Take an integer $m\ge1$, a
threshold $B\ge0$, and $a>0$ such that $aB\le1$ and $a B^2<1$.
Use $r(e)=1-e\log 3$, $e\in\{0,1\}$. For a word
$w=e_0\ldots e_{m-1}$ in chronological order put

$$
 \Omega_B(w)=\max_{\mathcal I}\ \sum_{[u,v)\in\mathcal I}
     \left(\sum_{u\le t<v}r(e_t)-B\right).
$$

The maximum is over families of disjoint nonempty integer
intervals inside $[0,m)$ and allows the empty family. It pays
only for the part of each chosen drop exceeding $B$. Write

$$
 A=\frac{\exp(aB)}{1-aB^2},\qquad
 C=2+\frac{3\log(m+1)+1+B+2/a}{1-aB^2}.                         \tag{1}
$$

Consider **every** occurrence of such a word along a labelled
trit path, that is
$2y_{t+1}\equiv 3^{e_t}y_t+e_t\bmod3^m$ at every step.
All ordinary shortcut paths are included.

* There are probability tables $\pi_t(e\mid v)$ for $0\le t<m$,
  each using only $v\bmod3^{t+1}$, with
  $$
         \sum_{t<m} -\log\pi_t(e_t\mid y_{t+1})
                     \le C+A\Omega_B(w).                         \tag{2}
  $$
  All paths use the same tables. There is no training on the given
  word. Probabilities are at least $1/(2m+2)$.
* A **single** table $\pi$ using $m$ trits suffices on all longer
  paths. If $w_i$ is the $m$-step word starting at $i$ on a path
  of length $N\ge m$, then
  $$
    \sum_{t=m-1}^{N-m}-\log\pi(e_t\mid y_{t+1})
       \le \frac{(N-m+1)C+A\sum_{i=0}^{N-m}\Omega_B(w_i)}{m}.    \tag{3}
  $$
  The sum on the left is empty if its range is empty. On a cycle
  the same inequality holds with both sums taken cyclically over
  one lap and the coefficient $N-m+1$ replaced by $N$. This also
  permits $m>N$. For a stationary law the per-date expected loss
  is at most $(C+A\mathbb E\Omega_B)/m$.

One convenient choice is $a=1/(2+2B^2)$, giving
$A<3$ and $C\le6\log(m+1)+12+2B+8B^2$.
Smaller $a$ allows $A$ arbitrarily close to one, for greater
fixed cost. Predict the more likely bit. Each mistake costs at
least one bit. On a noncyclic path at most $2m-2$ additional
mistakes are possible at the ends outside (3).

For an ordinary path $x_t$, define $\Omega_B^{\rm phys}$ by
replacing the inner sum of rewards by $\log(x_u/x_v)$. Then

$$
 \Omega_B(w)\le \Omega_B^{\rm phys}
           +\sum_{t<m}e_t\log(1+1/(3x_t)).                     \tag{4}
$$

Indeed the correction comes from multiplying the shortcut slopes.
Disjoint intervals pay it at most once. On a simple path of $m$
steps the last sum is at most $(1+\ln m)/(3\ln2)$ by the harmonic
sum bound. This proves the opening claim. In particular one
$m$-trit table makes $O(\sqrt{N\log N})$ mistakes on **every**
simple path of length $N$ with bounded drops, taking
$m=\lceil\sqrt{N\log N}\rceil$ for large $N$. Constants can depend
on the maximum allowed drop factor.

## 2. Decreasing precision in reverse time

Give the set of length-$m$ paths any probability distribution $P$.
Index a traversal from the endpoint by $j=0,\ldots,m-1$. Write

$$
 V_j=y_{m-j}\bmod 3^{m-j},\qquad
 E_j=e_{m-j-1},\qquad V_m=0 .
$$

Here $V_{j+1}$ is determined by $V_j,E_j$. For label zero use
$2V_j$ at one fewer trit. For label one use $(2V_j-1)/3$ there.
Let $M$ be the inhomogeneous Markov chain starting with the same
$V_0$ and at each step drawing $E_j$ conditionally on $V_j$ as
under $P$. All laws of individual triples $(V_j,E_j,V_{j+1})$
are unchanged, by induction.

This chain still has a valid terminal congruence. Lift its $V_0$
arbitrarily to a 3-adic integer. At each step the chosen edge
allows the inverse update at this exact state, since the required
divisibility for a one is visible. By induction the result has
the prescribed next residue. In particular the sampled word $W$
in forward order and $V_0$ meet the hypotheses of [INVERSE (1)](INVERSE.md).

Write $D(w)$ for the largest sum of $r$ over a prefix in forward
time, allowing the empty prefix. It is the maximum over suffixes
in reverse time. Thus

$$
 L:=\sum_{j<m}H_P(E_j\mid V_j)
       =H_M(W\mid V_0)
       \le 3\log(m+1)+1+\mathbb E_M D(W).                     \tag{5}
$$

Equality here follows from the chain rule, since the reverse
labels read so far together with $V_0$ determine $V_j$. Controlling
$D$ under the **new** law is the issue.

## 3. Two likelihood ratios

On the original path put $U_0=0$ and

$$
 U_{j+1}=\min(B,\max(0,U_j+r(E_j))),\qquad
 s_j=(U_j+r(E_j)-B)_+ .
$$

Then $0\le U_j\le B$, $r(E_j)\le U_{j+1}-U_j+s_j$ and
$\sum_j s_j=\Omega_B(w)$. To see the last identity, at a step
where $U_j$ resets to zero start a fresh interval. In each part
from a zero, use the interval through its last positive overflow,
if any. Its reward is $B$ plus all overflows there, since the
running value ends at $B$ with no loss at the lower barrier in
between. For precision one can cut immediately after every update
with $U_j+r(E_j)\le0$, excluding those updates from the chosen
intervals. Conversely on any interval its reward minus $B$ is
at most the sum of its overflows by telescoping. Reversal preserves
the collection of disjoint intervals used in the definition.

All conditional moments in the next display are computed under
$P$. For the edge $G_j=(V_j,E_j,V_{j+1})$ write

$$
 Z_j=\mathbb E_P[\exp(aU_j)\mid V_j],\quad
 A_j=\frac{\mathbb E_P[\exp(aU_j)\mid G_j]}{Z_j},\quad
 B_j=\frac{\mathbb E_P[\exp(aU_{j+1})\mid G_j]}{Z_{j+1}}.
$$

These define functions on the same states or edges under $M$.
For every edge of positive mass,

$$
 a r(E_j)\le
 \ln Z_{j+1}-\ln Z_j+\ln B_j-\ln A_j
         +a\exp(aB)\mathbb E_P[s_j\mid G_j].                   \tag{6}
$$

Indeed exponentiate $U_{j+1}\ge U_j+r(E_j)-s_j$ and take the
edge expectation. Weighting the conditional law by $\exp(aU_j)$
and normalizing multiplies the mean of $s_j$ by at most
$\exp(aB)$. Apply Jensen to the exponential of $-a s_j$ under
these weights.

Under $M$ the product of $A_j$ over successive prefixes is a
mean-one martingale. Each factor has conditional mean one given
the current state. The product of $B_j$ over suffixes has the
same property when the chain is read in the opposite direction,
since the incoming edge given $V_{j+1}$ is independent of later
edges and $\mathbb E_M[B_j\mid V_{j+1}]=1$. For either product,
including the empty product, the expected maximum of its natural
log is at most one. Indeed the probability of crossing $\exp(t)$
is at most $\exp(-t)$ by stopping at the first crossing, for
$t\ge0$.

Sum (6) over suffixes. The maximum of the negative sum of
$\ln A_j$ over suffixes equals the maximum prefix sum of $\ln A_j$
minus the full sum. Use $0\le\ln Z_j\le aB$ and the common
single-edge laws to obtain

$$
 \mathbb E_M D(W)\le B+2/a
       -a^{-1}\sum_{j<m}\mathbb E_M\ln A_j
       +\exp(aB)\mathbb E_P\Omega_B(W).                         \tag{7}
$$

The remaining log cost is controlled by the very entropy in
(5). Given $V_j$ let $q$ be the probability of a one.
The random variable
$Z^*=\mathbb E_P[\exp(aU_j)\mid G_j]$ takes at most two values
given that state, since the next state is determined by the
label. Both are in $[1,\exp(aB)]$. Taylor's inequality for
$-\ln$ there, whose second derivative is at most one, gives

$$
 -\mathbb E_M[\ln A_j\mid V_j]
    \le \tfrac12\operatorname{Var}_M(Z^*\mid V_j)
    \le 2a^2B^2 q(1-q)\le a^2B^2 H_2(q).
$$

Here $\exp(u)-1\le2u$ for $0\le u\le1$ and $H_2$ is binary
entropy in bits. Combining (5) and (7) and moving $aB^2 L$
to the left yields

$$
                 L\le C-2 + A\mathbb E_P\Omega_B(W).             \tag{8}
$$

## 4. Uniform rules and sliding windows

Minimize expected log loss minus $A\mathbb E_P\Omega_B(W)$ over
the tables in (2), against the worst $P$. This is a finite
dimensional continuous convex–linear game on compact convex
sets, since each probability is constrained below by $1/(2m+2)$.
For fixed $P$ mix each correct conditional law with weight
$1/(m+1)$ of a fair coin. This pays at most
$m\log(1+1/m)<2$ bits over $L$. By (8) and convex minimax the
same total bound can be met by a single sequence of tables against
every path, proving (2).

Define $\pi$ by the equally weighted average of these $m$ tables
on the appropriate residues of its input. By convexity of
negative log the loss is at most the average of their losses.
Sum (2) over all length-$m$ windows. Every edge on the left of
(3) receives every table once, and all other losses are
nonnegative. This proves (3) and its cyclic and stationary variants.

One further consequence is useful for interpreting the bound.
At a uniform date of a cycle or under a stationary law supported
on paths with $\Omega_B=0$ in each length-$m$ window, one can
recover the last $\ell$ departures using $m+\ell$ trits, with
failure probability at most $\ell C/m$. At each step use the
most likely label under $\pi$, then use the inverse update,
discarding at most one trit. Declare failure if a chosen update
is illegal. Until the first error these are the actual states,
so the union bound applies to the individual mistake
probabilities. For fixed $B$ this works with failure tending to
zero for $\ell=o(m/\log m)$.

The bounds allow an unbounded number of mistakes and make no
assertion that a fixed prescribed endpoint has a unique legal
ancestor. They do not imply universal convergence.

## 5. Checks

[Loss.lean](Loss.lean) proves the reflected overflow optimization
for integer rewards, which also covers rational rewards after a
common scaling. Its mask pays $B$ at the start of each selected
run. Adjacent selected intervals can be merged without increasing
cost. The same file proves the terminal congruence under decreasing
precision and supplies the input to the finite list injection.
The real-valued, entropy and minimax arguments are written proofs.

Run `python check_loss.py` for two finite tests with $B=1$ and
$a=\ln 2$. The original probabilities weight short ordinary paths,
then the script enumerates the recombined paths. It checks both
edge marginals, the terminal congruences and the two maximal
probability inequalities using exact fractions, with separate
floating-point checks for logarithms. At $m=8$ the recombination
adds 1,836 word and endpoint pairs to the 895 observed pairs.
