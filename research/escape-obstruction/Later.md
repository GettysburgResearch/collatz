# A full parity law after a prefix with maximal entropy for its local statistics

**Explore · PROPOSED, source-qualified written proof.** We give a
consequence of the adaptive replacement in [Windows](Windows.md)
which allows *any* positive entropy ergodic process, including
processes with many deterministic letters. This is a result on
families of positive integers in arbitrary translated intervals.
It uses the finite-place Subspace Theorem as in
[Observation][obs]. Two additions are important. The observation
can start a macroscopic number of steps later, and the preceding
prefix may have **positive** multiplicative drift. The latter
case gives a strict entropy increase instead of the full fair law.

Use binary logarithms, $\gamma=\log 3$, $\alpha=1/\gamma$,
and the positive shortcut $T x=(3^e x+e)/2$, $e=x\bmod 2$.
Write $Q_i$ for the number of ones in the first $i$ letters
of the parity sequence, starting at date zero.

## 1. The result

Let $m\to\infty$. Let $X$ have any law in a translated integer
interval of length $O(2^m)$, with no upper bound on the translation.
Put $W$ equal to the first $m$ letters. Suppose that sampling
at a uniform position in $W$ gives a limiting stationary ergodic
binary process $\mu$ of entropy rate $h>0$ and mean $p$.
This means convergence of all fixed word probabilities, averaging
over both the position and $X$. The choice of convention at the
ends is immaterial. Let $H$ denote entropy and $H_2$ binary entropy.

Assume **either** of
$$
 \begin{aligned}
 H(W)&\ge hm-o(m),\\
 H(Y)&\ge \min(h,\gamma p)m-o(m),\qquad
                Y=[T^m X]_{3^{Q_m}}.                         \tag{1}
 \end{aligned}
$$
Brackets are least residues. Both right sides are the elementary
entropy ceilings at exponential scale, as verified below.
One can also take a nonergodic $\mu$ if its ergodic components
have positive entropy almost surely, the empirical word frequencies
in $W$ converge in probability to $\mu$, and
$\max_{i\le m}|Q_i-pi|=o(m)$ in probability.

**Subcritical and critical input.** For $p\le\alpha$, on every
fixed interval of dates
$$
 m+[um,vm),\qquad
             0\le u<v\le \frac{\gamma p}{1-\gamma/2},           \tag{2}
$$
the empirical frequencies of every fixed binary word converge
in probability to the independent fair frequencies. For instance
the proportion of odd departures converges to $1/2$. In
particular no fixed $\beta>1/2$ can be a lower bound on that
proportion with probability bounded away from zero.

**Supercritical input.** For $p>\alpha$, let $p_+\in[1/2,1)$ solve
$$
                          H_2(p_+)=1/(\gamma p).
$$
Then $p_+<p$. For every $\eta>0$,
$$
 \lim_{a\downarrow0}\limsup_{m\to\infty}
 \Pr\!\left(\frac{Q_{m+\lfloor am\rfloor}-Q_m}{\lfloor am\rfloor}
                        >p_++\eta\right)=0 .                    \tag{3}
$$
The order of limits matters. We make no claim at an arbitrary
sublinear length. The proof gives more precise entropy statements
at later times with controlled suffix growth.

For comparison, the follower bound in [Replacement][rep]
uses product references with one-letter biases bounded away
from 0 and 1 and observes a contiguous window at the endpoint.
Here (1) can hold for highly correlated words. No independence
of the next letters conditional on the preceding ones is claimed.
A large orbit family may have substantial entropy loss in (1),
and no implication that every ordinary trajectory descends
is used or obtained.

## 2. Conditioning and the arithmetic observation

The ergodic assumption implies that the empirical law in $W$
converges in probability to $\mu$. Indeed take a distributional
limit of the random empirical laws with cyclic continuation.
It is supported on invariant laws and has barycenter $\mu$,
so is a point mass by extremality. Applying the same argument
to any fixed positive-length proportion of the word uses
extremality again, by decomposing the full average. A finite
grid and bounded increments now give
$\max_{i\le m}|Q_i-pi|=o(m)$ in probability.

The above empirical convergence gives
$H(W)\le hm+o(m)$. Partition into fixed length $b$ blocks,
bound by the sum of their entropies, average the $b$ offsets
and use concavity to obtain the upper rate $H_\mu(b)/b$.
Then take $b\to\infty$. Also $Y$ is determined by $W$ since
$$
 2^m T^m X=3^{Q_m}X+Z(W),\qquad
 Z(W)=\sum_{j<m}W_j2^j3^{Q_m-Q_{j+1}}.
$$
Thus $H(Y)\le H(W)$, and $H(Y)\le H(Q_m)+\gamma\mathbb E Q_m$
is another upper bound. All these upper estimates hold after
conditioning on any event of probability bounded below, since
the empirical convergence still holds. Consequently either
chosen saturation in (1) also persists under such conditioning,
by the chain rule with a one-bit event indicator. If $h\le\gamma p$,
the second condition implies the first.

For the local estimate let $k=O(m)$ be a specified number of
additional departures. Write $r=Q_{m+k}-Q_m$. Suppose
$$
 \begin{aligned}
 \max_{0\le j\le k}\{\gamma (Q_{m+k}-Q_{m+k-j})-j\}&=o(m),\\
             \gamma Q_m+\gamma r-k&\ge \zeta m
 \end{aligned}                                                   \tag{4}
$$
for some fixed $\zeta>0$, with probability tending to one.
For the first line use convergence in probability after dividing by
$m$. In this calculation we can restrict to an event of probability
$1-o(1)$ giving deterministic $o(m)$ bounds here and in the
input grade estimates. This preserves (1) and costs $o(m)$
in the entropy of any $O(m)$ letters.

Let $A$ comprise $Q_m,r$ and any fixed number of integer records
in $O(m)$, all costing $O(\log m)$ bits. Write $q=Q_m$ and
define the observation, for an integer $t>0$,
$$
  f(Z)=\left[\left\lfloor
       3^r 2^{-k} [2^{-m}Z]_{3^q}\right\rfloor\right]_{2^t}.
                                                                    \tag{5}
$$
The inverse of 2 in the inner brackets is modular.
For the actual word, the next $t$ parity letters starting at
$m+k$ determine (5) up to $2^{o(m)}$ possibilities given $A$.
Indeed the letters determine $T^{m+k}X\bmod2^t$ by the parity
bijection. This state differs from $3^r 2^{-k}T^m X$ by
at most $k\,2^{o(m)}$ by the first line of (4). Also
$T^m X=Y+3^q L$ with only $O(1)$ possibilities for $L$,
because
$$
 T^m X/3^q=X/2^m+Z(W)/(2^m3^q),\quad 0\le Z(W)/(2^m3^q)<1 .
$$
The length of the input interval, rather than its maximum,
bounds the number of lifts.

For *arbitrary* integers $Z,D$, given $D$ and $A$, either of
$f(Z+D), f(Z)$ recovers the other up to at most four choices.
One bit gives the inner wrap, and one gives the floor carry.
These costs are independent of the magnitude of the multiplier.

## 3. Visibility of sparse fresh blocks

Split $W$ into $K$ consecutive blocks of lengths $l_i=m/K+O(1)$
numbered from the right. Here and below $K$ is fixed before
$m\to\infty$. With block grades $q_i$, put
$$
 s_i=\sum_{b\le i}l_b,\quad C_i=\sum_{b\le i}q_b,
 \quad s_0=C_0=0,\quad v_i=2^{m-s_i}3^{C_{i-1}} .
$$
Then $Z(W)=\sum_i v_i Z(W_i)$ with the local numerator defined
using the local grade. Let $P_i$ be the largest excess
$\gamma\#1(v)-|v|$ over suffixes of $W_i$, including the empty
suffix. Set
$$
 d_i=l_i+\lceil P_i\rceil+\lceil\log(m+1)\rceil,\qquad
 L_0=\max(1,\gamma p).
$$
These widths fit the local numerators, since each term in
$Z(W_i)$ is at most $2^{l_i-1+P_i}$. The uniform grade
estimates give $d_i=L_0l_i+o(m)$ and $q_i=p l_i+o(m)$.
Add the block grades and ceilings of excesses to $A$.

Choose a fixed integer $b\ge1$ with $(b+1)\gamma p>L_0$.
Take any list $I$ of indices whose pairwise distances are
at least $b+1$, excluding index 1 and the last $b$ indices.
For fixed $\xi>0$ suppose
$$
        \sum_{i\in I}d_i\le\min(t,\zeta m)-\xi m .               \tag{6}
$$
Then, uniformly for large $m$, $f(\sum_{i\in I}v_iU_i)$
determines all integers $0\le U_i<2^{d_i}$.

Here is the arithmetic proof. It adapts the two greedy bases
of [Observation][obs] to the delayed measurement. The inner
residue
$$
        y=\left[\sum_{i\in I}3^{C_{i-1}}2^{-s_i}U_i\right]_{3^q}
$$
already determines the list. Read from smallest index upward
and use the modulus $3^{q_i+\cdots+q_{i+b}}>2^{d_i}$ after
removing earlier terms and dividing by $3^{C_{i-1}}$.

Assume there are infinitely many collisions, fixing the list
along a subsequence. Write $J=y-y'\ne0$ for the inner difference.
Equality of (5) gives
$$
 3^rJ-e\in 2^{k+t}\mathbb Z,\qquad
        e\in\mathbb Z,\quad |e|<2^k,\quad R=e/3^r .             \tag{7}
$$
At active indices put
$\Delta_i=3^{C_{i-1}}2^{-s_i}(U_i-U_i')$ and use zero elsewhere.
For each inactive $j$ use the form
$$
          Z_j=J-\sum_{i<j}\Delta_i
                  \in 2^{-s_{j-1}}3^{C_j}\mathbb Z .
$$
The denominator and trit divisibility follow by reducing later
terms in the difference modulo $3^{C_j}$. Importantly **every
$Z_j$ is nonzero**, even if $J$ is small. In any nonempty
prefix of nonzero differences let $i$ be the largest index.
Then
$$
 v_2(\Delta_i)<-s_i+d_i
       =-s_{i-1}+(L_0-1)l_i+o(m)<-s_{i-2}.
$$
The last inequality uses $L_0\le\gamma<2$ and $i\ge2$.
Every earlier difference has valuation at least $-s_{i-2}$
by separation. Thus the partial sum cannot be an integer.
This avoids any upper bound on the total input suffix growth.

First describe the product estimate for the original coordinates
$(J,(Z_j)_{j\notin I})$. Use a least-dimensional rational
subspace recurring infinitely often, adjoining $R$ as a
coordinate at the outset if needed in (7). For the moment work
only in the span of the original coordinate forms restricted
to that subspace. At two use the first independent forms in the
order $J,Z_j$ by increasing $j$, and at three take the reverse
order. Let $B,B'$ denote the selected inactive indices at two
and three. With $J$ assigned the interval $[0,0]$ and $Z_j$
the interval $[C_{j-1},C_j]$ we have
$$
 \sum_{j\in B'}C_j-\sum_{j\in B}C_{j-1}\ge\sum_{j\notin I}q_j.
$$
Indeed integrate over $[0,q]$ the rank from the left (left
endpoint below the cut) plus the rank from the right (right
endpoint above the cut) minus the dimension of this span.
These ranks are computed by the two greedy bases, and on every
inactive interval the two spans share the nonzero coordinate
of that interval.

At infinity take the first basis but replace each chosen $Z_j$
by its difference from the previous inactive form in the full
order, or from $J$ at the beginning. This is triangular since
that preceding form belongs to the span already chosen.
The difference must be $-\Delta_{j-1}$ at an active predecessor,
since there are no adjacent active indices. Zero evaluations
can be omitted by minimality. Thus
$$
 \log|\Delta_{j-1}|\le
     \gamma C_{j-1}-s_{j-1}+d_{j-1}-\gamma q_{j-1}.
$$
For the log of the product of the basis evaluations with
the usual absolute values at infinity, two and three, we get
an upper bound
$$
 \begin{aligned}
  \log|J|+\sum_{j\in B}
        (\gamma C_{j-1}+d_{j-1}-\gamma q_{j-1})
                  -\gamma\sum_{j\in B'} C_j
          &\le \log|J|-\gamma q+\sum_{i\in I}d_i .             \tag{8}
 \end{aligned}
$$
We used $d_i\ge\gamma q_i$, and only integrality for $J$
at the finite places.

If $J=R$, discard $R$ and use $\log|J|\le k-\gamma r$ in (8).
The right side is at most $-\xi m$ by (4),(6).
Otherwise $\log|J|\le\gamma q$ and we gain at least $t$ as
follows, restricting further to a subsequence in one case.

* If $R$ is independent of the original forms, append $R$
  at infinity and three, and append $J-R$ at two. The extra
  log cost is at most $(k-\gamma r)+\gamma r-(k+t)=-t$ by (7).
* If $R$ is in their span, use the nonzero $J-R$ at two
  in place of any participating member of that basis.
  Each original member at two had a bound of at least one
  on its absolute value (we used $1$ or $2^{s_{j-1}}$).
  Thus the upper estimate improves by at least $k+t$.

In each case the resulting log bound is at most $-\xi m$.
All forms are fixed rational forms after passing to the chosen
subspace and subsequence. Multiply the coordinates by $2^m3^r$
to obtain integers of size $2^{O(m)}$, preserving the product
over the three places. Use independent coordinates as parameters.
The finite-place rational Subspace Theorem as in Observation
forces a proper subspace recurring infinitely often, contrary
to minimality. If the dimension is one use the product formula
directly. This proves the determination under (6).

## 4. Coverage for correlated words

Assume the first saturation of (1). Given the records $A$, take
as reference for each block its own conditional marginal. The
average total dependence cost in [Windows §3](Windows.md) is
$$
     \sum_i H(W_i\mid A)-H(W\mid A)=o(m).                     \tag{9}
$$
Indeed the first sum is at most $hm+o(m)$ by the same fixed
length partition argument as for $W$, losing only $O(K)$
cuts, and $H(A)=O_K(\log m)$.

We show that, given $\epsilon>0$, one can fix the parameters
$\delta,B$ in the predictable rule of Windows §2 so that the
expected total active length is at least $(1-\epsilon)m$
for all large $m$. These choices are **independent of $K$**
with $m\to\infty$ first for each fixed $K$.

In a two-sided realization of $\mu$ let $P$ denote the
conditional probability of a one given the infinite past.
The set $0<P<1$ has positive probability in almost every
ergodic component. Indeed the component is measurable from
the past by empirical frequencies, the conditional law then
disintegrates over the components, and the expected binary
entropy in each is its entropy rate. By the ergodic theorem,
choose $\delta>0$ small and a fixed $u$ large so that the
chance that no site in $u$ successive sites has
$P\in[3\delta,1-3\delta]$ is less than $\epsilon/8$.
For example first use $0<P<1$ on a sufficiently long
finite interval and then decrease $\delta$.
Choose $B$ large compared with $u/\epsilon$.

Use a fixed lookback $b_0$ and the corresponding finite-past
predictor $P_{b_0}$ of $\mu$, arbitrarily defined on null
histories. For large enough $b_0$, a $u$-site interval has
no $P_{b_0}\in[2\delta,1-2\delta]$ with probability below
$\epsilon/4$, by conditional expectation convergence. This
same probability bound up to $o(1)$ holds at a uniform input
date ignoring $O_K(b_0+u)$ endpoints. Also the block reference
predictor given all earlier letters of its block differs from
$P_{b_0}$ by at least $\delta$ at a negligible fraction of
sites in the following quantitative sense. The mean squared
difference is bounded by
$$
      O(H_\mu(b_0+1)-H_\mu(b_0)-h)+o(1).
$$
To see this, sample a uniform date, omitting the first $b_0$
dates of each block. The predictor given its date, $A$ and the
preceding letters of that block has mean binary entropy $h+o(1)$
by (9) and saturation. The predictor given just the last $b_0$
letters has mean entropy converging to the indicated entropy
increment and agrees with $P_{b_0}$ in mean square up to $o(1)$
by finite alphabet convergence. Use the divergence chain rule
between these nested predictors and Pinsker's inequality.
By increasing $b_0$ we can make the probability of *any* such
error within $u$ successive positions less than $\epsilon/4$,
using a union bound.

The expected number of starting positions of $u$ consecutive
unmarked letters is therefore at most $(\epsilon/2+o(1))m$,
where marked means that the reference predictor belongs to
$[\delta,1-\delta]$. In every run of inactive single positions,
apart from its last $u$ positions and a final $B$ positions
of each block, a start counts such an unmarked interval.
There are at most $m/B+K$ runs. Taking $u/B<\epsilon/4$
proves the coverage assertion.

## 5. Entropy of a later window

For fixed $\epsilon>0$ and all sufficiently small fixed $a>0$,
write $t=\lfloor am\rfloor$, and let $V$ be the $t$ letters
starting at $m+k$. Under (4) and either assumption in (1),
$$
                   \liminf H(V)/t\ge 1/L_0-\epsilon .           \tag{10}
$$
The upper threshold on $a$ can depend on $\mu,\epsilon,\zeta$.
It does not depend on the rate of convergence in the hypotheses.

First, if $H(Y)\ge\gamma p m-o(m)$, then given the records
$A$ we have average divergence $o(m)$ from uniform on
$[0,3^q)$. Put $s=3^r2^{-k}$. Under the uniform reference the
largest atom in (5) is at most
$$
       3^{-q}(2+s3^q/2^t)(1+1/s)\le 2^{-t+o(m)}
$$
for $a<\zeta$. This count uses the unit intervals above any
one residue modulo $2^t$, with $s3^q\ge2^{\zeta m}$ and
$s\le 2^{o(m)}$ by (4). Data processing and §2 give (10)
with rate one in this case.

It remains to use the first saturation in (1). Take
$\epsilon'>0$ small compared with $\epsilon$. Use the coverage
in §4 at tolerance $\epsilon'$ and the contraction constant
$c_0>0$ in Windows §2 furnished by that choice. The same
argument works with any smaller positive $c$ instead of $c_0$,
since weakening the contraction in (3) there is harmless.
Choose
$$
           z=(1-\epsilon')a/L_0,\qquad c=z/(1-bz)
$$
and $a$ small enough that $c\le c_0$ and $a<\zeta$.

Condition on $A$. Apply the replacement argument of Windows §3
with the observation (5), keeping the same conditional marginal
references throughout. Its one-block inequality (6) continues to
hold, up to changing the constant 3 there to 6. Indeed reversing
the translation with a specified input costs at most two bits
by §2 here, and given the uniform difference $B'$ it costs at
most three bits including the lift of that difference. All
independence and conditional information calculations are
unchanged. The option to skip costs $D_i+2$ with $D_i$ the
conditional mutual information with remaining original words
in that step.

Run a stationary chain of decisions in order from index 1
to $K$. Select with probability $c$ if no selection occurred
among the last $b$ decisions, otherwise do not select. Use
independent randomization. The stationary selection probability
is $c/(1+bc)=z$, since a selection is followed by $b$ forbidden
positions. The finite countdown chain is irreducible and
aperiodic, so the variance of the number of selections is
$O_{b,c}(K)$ by geometric mixing. Use the two terms of the
one-block inequality when allowed and the skip inequality
otherwise. At index 1 and the final $b$ indices always skip
the replacement regardless of the chain decision. Write $I$
for the internal selected indices.

With probability tending to one as $K\to\infty$ after
$m\to\infty$, the total selected width lies between
$(1-2\epsilon')a m$ and $(1-\epsilon'/2)a m$, uniformly in
the records. Indeed $d_i=L_0m/K+o(m)$ for each fixed $K$.
On these lists (6) holds for some fixed $\xi>0$. Thus the
entropy after the substitutions is the entire sum of the
selected widths by independence and §3. On the exceptional
lists use nonnegativity.

The dependence cost is $o(m)$ on average by (9). The uncovered
cost in the one-block inequalities, averaged over the chain
and records, is at most
$$
             z\big(L_0-1+\epsilon'\big)m+o(m).
$$
Indeed the charge on an allowed block is $c$ times its
uncovered width, and the probability of being allowed is
$1-bz$. This leaves, by §2 and the telescoping inequalities,
$$
 \liminf_{m\to\infty}H(V)/m
   \ge (1-2\epsilon')a-z(L_0-1+\epsilon')-o_{K\to\infty}(1).
$$
Take $K\to\infty$ and $\epsilon'$ sufficiently small to get
(10). This completes the local estimate.

## 6. Continuation in macroscopic time

Here is a way to apply (10) where the condition on suffix
growth is initially unknown. Work on any fixed compact interval
of additional rescaled times $[0,D]$. For every finite word
$w$ count occurrences with starting dates in $m+[0,vm)$,
divide by $m$ and interpolate at the grid $1/m$.
These random curves admit joint subsequential weak limits by
boundedness and equicontinuity in the countable product.
For a trajectory of curves in the support of any such limit,
denote by $P(v)$ its curve of ones and put
$$
                 F(v)=\gamma P(v)-v .
$$
Call $v<D$ a contact time if
$$
        F(v)=\min_{0\le u\le v} F(u),\qquad
                          F(v)>-\gamma p .                       \tag{11}
$$
At any such time and for each fixed $b_1\ge1$, let
$\pi_{v,a}^{b_1}$ be the probability vector of $b_1$-word
frequencies from the curve increments on $[v,v+a]$ divided
by $a$. Then
$$
     \liminf_{a\downarrow0} H(\pi_{v,a}^{b_1})/b_1
                                      \ge 1/L_0 .                \tag{12}
$$

To justify the use of (10), realize this particular limit
trajectory by successively conditioning along a subsequence.
Each open neighborhood of it has probability bounded below
along the converging sequence. By §2 saturation and empirical
convergence persist on each such event. Taking neighborhoods
shrinking sufficiently slowly along a diagonal subsequence
therefore retains all those hypotheses and gives convergence
to the chosen curves in probability. For
$k=\lfloor vm\rfloor$ the normalized maximum suffix excess
in (4) tends to $F(v)-\min_{[0,v]}F=0$. The residual capacity
tends, after division by $m$, to $\gamma p+F(v)>0$.
Thus (10) applies. The entropy of the $t$ letters divided by
$t$ is bounded above in the limit by
$H(\pi_{v,a}^{b_1})/b_1$ by the block partition argument of §2.
Let $\epsilon$ decrease to zero, applying (10) for all small
fixed $a$ at each $\epsilon$. This proves (12).

When $p\le\alpha$, (12) forces the uniform word law on the
right in the limit $a\downarrow0$, since no other law on
$b_1$ letters attains entropy $b_1$. In particular $F$ has
right derivative $\gamma/2-1<0$ at each contact time. Until
the first time $F=-\gamma p$, every time $v<D$ must be a
contact. Otherwise an open interval above the running minimum
has a left endpoint at that minimum, contradicting its strictly
negative right derivative there. Consequently on the entire
interval until that first time, $F(v)=(\gamma/2-1)v$ and each
word curve equals $2^{-|w|}v$. This follows by integration
since the curves are Lipschitz. The first time, if reached,
is exactly the endpoint of (2). Continuity includes the
endpoint. The conclusion is the same on all subsequential
supports, giving convergence in probability as asserted.

When $p>\alpha$, already $v=0$ gives a strict constraint.
For specificity $\gamma p H_2(p)<1$ for all $p\in[\alpha,1]$.
Use the tangent upper bound to $H_2$ at $0.7$ and maximize
the resulting quadratic after multiplying by $\gamma p$.
With $b_*=\log(7/3)$ its maximum on the real line is
$\gamma(\log(10/3))^2/(4b_*)<0.98$. Thus $p_+<p$.
For any fixed $\eta>0$ with $p_++\eta\le1$, choose $\epsilon$
so that $H_2(p_++\eta)<1/L_0-\epsilon$. In (10) take $k=0$
and $\zeta=\gamma p/2$. For any fixed $a$ below its threshold,
an event as in (3) of probability bounded below along a
subsequence preserves saturation by §2. Its conditional
$t$-word entropy rate is at most $H_2(p_++\eta)$ by concavity,
contrary to (10). This proves (3). Formula (12) also applies
at every later contact, without asserting they persist.

The missing step for an exclusion of arbitrary escape is to
produce saturation at an appropriate scale for the putative
orbit or to handle entropy loss of linear order. A single
distinguished start has no positive-entropy sampling law just
by having a high grade. The finite computation in
[check_later.py](check_later.py) tests the observation and
valuation formulas, not the Subspace Theorem or the limits.

[obs]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Observation.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Replacement.md
