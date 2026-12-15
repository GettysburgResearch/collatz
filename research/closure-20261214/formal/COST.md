# Optimal loss curves for a trit-only inverse predictor

**Proposed theorem.** We use [UNIVERSAL](UNIVERSAL.md) and its
sharp entropy input from [PR 231, ERGODIC][erg]. All logarithms
are binary. Let $\gamma=\log 3$ and
$\theta_*=0.609089\ldots$ solve $H_2(\theta_*)=\gamma\theta_*$
in $(0,1)$. For $0<t<1$ use

$$
 \begin{split}
 a_t&=-\log(1-t),\qquad
 b_t=\log\frac{3t}{1-t},\\
 G_t(r)&=(a_t-b_t r)_+,\qquad
 \Phi(r)=(H_2(r)-\gamma r)_+.
 \end{split}
$$

For every fixed $k\ge1,\epsilon>0$ and $t$ there is one
table of positive probabilities $\pi(e\mid v)$, $e=0,1$,
using only the current state $v\bmod3^m$ for some finite $m$.
On **every finite path of unit residues**

$$
          2v_{i+1}\equiv 3^{e_i}v_i+e_i\pmod{3^m},
                        \qquad 0\le i<N,
$$

put $q_{i,k}=\sum_{j=i}^{i+k-1}e_j$, $J=\max_{[0,1]}G_t$.
Then

$$
 \boxed{\displaystyle
 \sum_{i<N} -\log\pi(e_i\mid v_{i+1})
 \le\sum_{i=0}^{N-k} G_t(q_{i,k}/k)
              +\epsilon(N+4m)+(4m+k-1)J .}                       \tag{1}
$$

Empty sums vanish. On cycles take both sums cyclically over
one lap and use only $\epsilon N$ for the error. On a stationary
path the per-date expected loss is at most
$\mathbb E G_t(q_{0,k}/k)+\epsilon$. No ergodicity assumption
is needed in these bounds. The precision and a rational table
are computable from computable parameters, without a practical
estimate of $m$. Nonunit starts are addressed in §2.

At $t=\theta_*$ the price is
$b_{\theta_*}(\theta_*-r)_+$. Thus (1) reaches the entropy
threshold itself. The threshold $1/\gamma=0.630929\ldots$
from the physical height balance is strictly higher.
The pointwise infimum of the curves $G_t$ is exactly $\Phi$ by
the tangent formula for binary entropy. This is optimal for
every fixed target odd fraction, in the limiting sense of §3.

[erg]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
[abs]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/THRESHOLD.md

## 1. Matching a Markov replacement to the original local counts

For any stationary law $P$ as in UNIVERSAL §1 let
$K=\bigcup_s K_s$ be its **law-independent** countable union
of sparse sets from §2 there. Write $U_i={\bf1}_{Y_i\notin K}$.
Set $F=H(e_0\mid Y_0)$ and $R=H(e_0\mid Y_1)$.
We claim

$$
          R\le\mathbb E_P[U_0(a_t-b_t e_0)]
                 \le\mathbb E_P G_t(q_{0,k}/k).                  \tag{2}
$$

Use the reverse Markov replacement for the first inequality.
It keeps the full edge law and hence both $R$ and the middle
expectation. On each of its ergodic components with $p'>0$,
the label past determines the state. By [INVERSE §4](INVERSE.md)
and the Markov property as in [EQUALITY §1](EQUALITY.md),

$$
              F'=h',\qquad R'=h'-\min(h',p'\gamma).
$$

If $h'<p'\gamma$, then $U_0=0$ almost surely by UNIVERSAL §2
and $R'=0$. Otherwise the state has full local dimension,
$U_0=1$ almost surely and

$$
 R'=h'-p'\gamma\le H_2(p')-p'\gamma
                \le a_t-b_t p'.
$$

The last inequality is nonnegativity of relative entropy
for two binary laws. The components with $p'=0$ have
$R'=0$ and contribute nonnegatively to the middle expression.
Both kernels of the replacement are preserved in its ergodic
components, so $R$ is the integral of the $R'$ values.
This proves the first inequality.

Return to the **original** law for the second. On its ergodic
components with $p>0$ the event $Y_0\notin K$ is still either
null or conull. This uses the strict low-entropy covering
argument or the sharp local dimension when $h\ge p\gamma$.
The middle expression on that component is therefore bounded
by $G_t(p)$. The same bound holds on $p=0$ components whether
or not the event is invariant there. Jensen's inequality gives

$$
                    G_t(p)\le\mathbb E G_t(q_{0,k}/k)
$$

within each component. Integration proves (2). In particular
there was no substitution of a mean or a block distribution
of the replacement for the original block distribution.

## 2. From (2) to finite paths

The continuous functions of $P$ given by
$H(e_0\mid Y_1\bmod3^m)-\mathbb E G_t(q_{0,k}/k)$
decrease to nonpositive limits on the compact space of all
stationary laws. As in [UNIVERSAL §3](UNIVERSAL.md), their
suprema are therefore below $\epsilon/4$ for all sufficiently
large $m$. Apply exactly the finite-dimensional minimax
argument there with all dates marked and the block cost
subtracted. Use as finite image both the joint label and
terminal cell law, and the $k$-word law. One gets a positive
rational table with expected loss **minus** expected block
cost strictly below $\epsilon$ for every stationary law.

To find such a table use the finite graph of residues augmented
by the last $k-1$ labels. Give each edge its log loss minus
the block cost on the length-$k$ word ending at that edge.
Every cycle projects to a stationary labelled law at infinite
precision by the lifting argument in UNIVERSAL. Search over
precisions and rational tables for which all simple cycles
satisfy the strict bound. Enumerate the candidates in parallel,
using increasing numerical precision with rigorous error bounds
to certify the finitely many strict inequalities. A candidate
with equality need never be decided. Existence gives termination,
and all cycles then satisfy the bound by decomposition into
simple cycles as closed walks in this graph.

The cyclic bound holds also for a labelled cycle originally
given without history, by extending periodically. Close the
unit path by at most $4m$ labelled steps as in
[PREDICT §4](PREDICT.md). Discard the extra nonnegative losses
and charge at most $J$ per extra window, including up to
$k-1$ crossing the original boundary. This proves (1).

When needed, change the table on nonunit terminal states to
assign probability $1-t$ to an even label. An arrival there is
necessarily even, and a stationary component charging nonunits
is entirely even there. The loss $a_t$ equals $G_t(0)$.
On an arbitrary path the initial nonunit-to-nonunit portion
therefore pays for itself on its interior $k$-windows. Add at
most $(k-1)J$ for its edges not covered by such windows, and
$\max_{e,v}(-\log\pi(e\mid v))$ for a possible first odd
arrival, then apply (1) to the unit remainder. One can instead
use a rational probability greater than or equal to $1-t$
and strictly less than one on nonunit terminal states.

## 3. Sharpness at each fixed odd fraction

Fix the target odd fraction $0<p<1$ and allow the table to
know $p$. Over stationary ergodic laws of this odd fraction
we distinguish a sequence evaluated separately on each law
from an accuracy requirement uniform over the laws at each
finite precision. The distinction matters since weak limits
of the laws may have components of different odd fractions.

**A sequence of tables evaluated law by law.** Take $t=p$ in
(1), let $k\to\infty$ and let $\epsilon\to0$. For any one law
in the family, the upper limit of its expected loss is at
most $G_p(p)=\Phi(p)$ by ergodicity and bounded convergence.
The same sequence works for every such law. When $p\ge\theta_*$
one can simply take $t=\theta_*$ for the entire range.

For the matching lower bound, independent Bernoulli labels of
bias $p$ have $F=H_2(p)$ since the trit state is a function of
the past. Thus $R=\Phi(p)$ by INVERSE §4. No table using even
the entire trit state can have lower expected log loss, by
the conditional entropy inequality. This proves sharpness in
the law-by-law limiting order.

**Uniform version.** If the supremum over ergodic laws is taken
at each finite precision before passing to the limit, the
answer instead is

$$
         \begin{cases}
          \Phi(p),&0<p\le 1/3,\\
          (1-p)\log(3/2),&1/3\le p<1 .
         \end{cases}                                            \tag{3}
$$

Indeed use (1) with $k=1$ and $t=p$ for $p\le1/3$.
Then $a_t-b_t r$ is nonnegative for $0\le r\le1$ and the bound
in expectation is $a_p-b_p p+\epsilon$. For $p\ge1/3$ take
$t=1/3$ and $k=1$, giving the second line. These work even
over all stationary laws with that mean.

For the lower bound in the second line, mix Bernoulli $1/3$
and the all-ones process in the proportions giving $p$.
Expected loss is linear in that mixture for any fixed table.
The Bernoulli term forces at least $\Phi(1/3)$ per date on
its part. Its mixture weight is $3(1-p)/2$, giving (3).
This also applies when the supremum is restricted to ergodic
laws. Approximate the mixture in finite windows by a two-state
hidden Markov process. Its hidden type is retained with
probability $1-\delta$ at each step, otherwise redrawn from
the mixing weights, and emissions are independent with the
corresponding biases conditional on the hidden types.
This is ergodic for $\delta>0$ with exactly the prescribed
mean. The finite trit and label laws converge to those of
the mixture as $\delta\downarrow0$. Truncate the past at
$K$ dates, since the error at fixed precision $m$ is at
most the probability of fewer than $m$ ones there, uniformly
bounded by the corresponding Bernoulli $1/3$ probability.
This justifies passage of every finite positive table to the
mixture. The first line already has its ergodic lower bound.

**A limitation on simultaneous adaptation.** If one also uses
[PR 230, THRESHOLD][abs], no single sequence of tables can
attain the respective optima $\Phi(p)$ for even two different
biases $p,q\in(0,\theta_*)$. The cited absolute continuity
applies to the trit law at each Bernoulli bias. At an
unrestricted date the recent backward waiting time to the
previous odd and all the successive gaps are independent
geometric variables of the same parameter, so this is the
same trit series. Its density is positive almost everywhere
on the unit group. Indeed the zero set of the density is
invariant modulo Haar-null sets under multiplication by two,
by the positive even-branch weight in stationarity and Haar
invariance. This rotation is ergodic on the units, since two
generates every finite unit group. The zero set thus has
measure zero there.

For a half-and-half mixture the hidden bias $B$ is consequently
uncertain even given the trit state $Y_0$, and $e_0$ given
$(B,Y_0)$ has bias $B$. Strict concavity gives

$$
       F_{\rm mix}>\tfrac12(H_2(p)+H_2(q)).
$$

Both trit laws have full dimension. For the mixture
$F_{\rm mix}-R_{\rm mix}=\gamma(p+q)/2$. One way to see this
is by the reverse replacement in §1. The common trit marginal
misses the sparse union $K$, so all positive-odd components
of that replacement have $F'-R'=\gamma p'$. Both kernels are
preserved on disintegration. Thus $R_{\rm mix}$ is strictly
greater than the average of the two individual optima, ruling
out simultaneous attainment by linearity of expected loss.
The assertion concerns predictors using trits only.

## 4. A pathwise form using only large drops

Fix $B\ge0$ and let $\Omega_B^t(w)$ be the maximum over
disjoint integer intervals of the sum of rewards

$$
               a_t\,\ell-b_t\,q-B
$$

where $\ell$ is interval length and $q$ its number of odd
departures. Allow the empty family. Splitting the sum in (1)
into alignments of disjoint $k$-windows gives

$$
       \sum_{i=0}^{N-k}G_t(q_{i,k}/k)
                       \le\Omega_B^t(w)+BN/k .
$$

In fact within an alignment with $n_+$ positive interval
rewards before the deduction, their sum is at most
$\Omega_B^t(w)+B n_+$. Sum the bounds over alignments and
divide by $k$. Taking $k$ large and then the
tolerance in (1) small yields a finite table for which the
total loss is at most $\Omega_B^t(w)+\epsilon N+O_{B,t,\epsilon}(1)$
on every path.

At $t=\theta_*$ the reward before deduction on an ordinary
interval $[u,v)$ is

$$
       a_t\left(\log(x_u/x_v)
        -(1/\theta_*-\gamma)q+
              \sum_{u\le j<v}e_j\log(1+1/(3x_j))\right).
$$

Thus one can first discount a positive amount of log drop
per odd departure, before paying any truncated variation.
This statement has no uniformity as $B$ or the requested
accuracy varies. For explicit precision and dependence on
$B$ without the sharp entropy input see [LOSS](LOSS.md).

## 5. One common decoder including the boundary bias

The universal decoder of UNIVERSAL §4 can include all laws
with $p\ge\theta_*$ in addition to all laws with
$h<p\gamma$. The only extra ergodic case is Bernoulli
$\theta_*$. Indeed $H_2(p)/p$ decreases strictly in $p$,
and equality of entropy rate with single-symbol entropy
forces independence at every word length.

For critical Bernoulli use (1) at $t=\theta_*$ with
$k=2^{2s}$ and $\epsilon=2^{-s}$. The expected log loss
is at most $b_t/(2\sqrt k)+\epsilon$ by the variance of
the count. Hence the more probable bits are almost surely
eventually correct by summability.

In the construction of UNIVERSAL §4 increase the precision
$L_s$ so that the critical Bernoulli probability of the mark
$K_{s,L_s}$ is below $2^{-s}$. This is possible because
that law has full trit dimension and $K_s$ is sparse. It
is effective too. For each fixed cutoff use the finite word
probabilities and bound the truncation error by the probability
of too few ones back to that cutoff. Certify strict inequalities
by dovetailing, increasing the cutoff for each candidate.
Refining after a table is found preserves its marked guarantee
because the mark only shrinks.

Use the UNIVERSAL predictor on marked dates and the critical
one otherwise. On every strict low-entropy ergodic law the mark
is eventually present almost surely. On the critical Bernoulli
law it is eventually absent almost surely. This proves the
claim with an almost sure eventual limit of computable tables.
No assertion that these finite scales are useful computationally
follows from the construction.

