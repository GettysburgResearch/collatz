# A reduction for the full geometric law

This is a proposed extension of [TRANSFER](../pressure/TRANSFER.md)
to random counts. It leaves an infinite-measure problem with varying
clocks. It uses [VISIT](VISIT.md), [VARIABLE](VARIABLE.md) and
[QUENCHED](QUENCHED.md).

Fix \(0<\theta<1\) with \(h_2(\theta)>\theta\log_2 3\), where
\(h_2\) is binary entropy in bits. Use natural logarithms below.
The law of interest is that of
\[
       \sum_{j\ge1}3^{j-1} 2^{-S_j}\quad\text{on }\mathbb Z_3,
\]
where \(S_j\) are the successive positions of ones in an iid
Bernoulli word of parameter \(\theta\), numbering from 1.

## 1. The paired-count environment

Choose a large fixed odd block length t. Put \(P=2^t,\ M=P/4\).
In each block let r be its number of ones and reveal only the
**odd** upper endpoint D of its pair
\(\{0,1\},\{2,3\},\ldots,\{t-1,t\}\).
The variables \(D_i\) are iid. Given them the counts are
independent, with positive probability for each member of the pair.
Given the counts each block is an independent uniform word with
that count. Write \(M_r=\binom tr\) and
\[
       a(D)=\log P-D\log3,\qquad
       d(D)=\min_{r=D-1,D}
        \left(-\log[(1-\lambda)/M_r+\lambda]-r\log3\right).
\]
We may take t so large and then \(0<\lambda<1\) so small that
\[
                     \mathbb E a(D)>0,\qquad \mathbb E d(D)>0 .     \tag{1}
\]
Indeed at \(\lambda=0\) divide by t, use concentration of the
binomial count, \(0\le D-r\le1\), and Stirling. The limits are
\((1-\theta\log_2 3)\log2\) and
\((h_2(\theta)-\theta\log_2 3)\log2\).

For the block word let
\(C=\sum_{j\le r}3^{j-1}2^{t-S_j}\) in local positions, and
\[
 \phi_r(y)=\mathbb E(e^{2\pi i C y}\mid r),\qquad
 w_r=|\phi_r|^2,\qquad v_r=(1-\lambda)w_r+\lambda .
\]
When \(1\le r\le t-1\), interchanging the first two bits on the
event they differ changes C by M up to sign. Conditional on r,
that event has probability \(2r(t-r)/(t(t-1))\); the two orders
are equiprobable given the rest. Hence
\[
           |\phi_r(y)|\le 1-c_t\|M y\|^2
                     \qquad(1\le r\le t-1),
\]
using distance to the nearest integer. Every pair contains one
such r. Thus for some \(\eta>0\), uniformly in D and y,
\[
       \mathbb E\!\left[e^{\eta\|M y\|^2} w_r(y)^\lambda
                                  \mid D\right]\le 1 .             \tag{2}
\]

Fix D for the whole sequence. Consider the first n blocks with
an independent Haar tail on the ternary integers. For a character
of frequency a of denominator \(3^u\), write \(s_i=\sum_{j\le i}r_j\),
\(s_0=0\), and
\[
        y_i= a\,3^{s_{i-1}} P^{-i}\pmod1 ,
\]
with modular inverses at the odd conductor. Thus \(y_i\) is known
before drawing \(r_i\), and \(3^{r_i}y_i=P y_{i+1}\).
The Fourier coefficient of the smoothed prefix is
\(\mathbb E[{\bf1}_{s_n\ge u}\prod_{i=1}^n\phi_{r_i}(y_i)\mid D]\).
By Cauchy–Schwarz, iterating (2) in the factor with power
\(\lambda\), its squared absolute value is at most
\[
 \mathbb E\!\left[{\bf1}_{s_n\ge u}
         \prod_{i=1}^n e^{-\eta\|M y_i\|^2}v_{r_i}(y_i)
                                      \ \middle|\ D\right],        \tag{3}
\]
since \(w^{1-\lambda}\le(1-\lambda)w+\lambda\).
This use of the unrevealed part of the count supplies damping
even if the subsequently fixed count is 0 or t.

For fixed counts the characters with \(s_n\ge u\), including
the trivial one, are in bijection with circle paths from
\(y_{n+1}=0\) through the reverse list of equations
\(3^{r_i}y_i=P y_{i+1}\). This follows by lifting at each of
the \(3^{r_i}\) choices, since P is a unit. Thus Parseval bounds
the squared density norm by the supremum over supported counts
of the corresponding path partition sums with the weights (3).

The smoothed prefixes converge weakly to the conditional
infinite law for almost every D, since the original word has
infinitely many ones almost surely. Uniform boundedness of the
above partition sums for each such D therefore implies absolute
continuity with a square-integrable **conditional** density,
by boundedness on all fixed finite quotients and the martingale
theorem. The mixture is then absolutely continuous. This
reasoning does not assert an unconditional square-integrable
density.

## 2. The invariant measure forced by unbounded sums

Fix a typical D satisfying VISIT and VARIABLE, for the two tests
specified below. If the sums are unbounded, take count lists and
lengths n with partition sums tending to infinity. Ignore the zero
path, whose weight is one, and sample a path proportionally to its
weight. Use forward traversal order, from the largest index i
to the smallest. Put \(x=M y\bmod1\) in centered representatives.
The projected next state determines the lift given the current
state and count, since M is coprime to three. In this order
\[
      3^{r_i} x_{\rm out}=P x_{\rm in}+e_i,\qquad
      B_n=\sum_i\mathbb E|x_{\rm out}|^2,\qquad
      c_r(y)=-\log v_r(y).
\]
All e's lie in a fixed bounded alphabet. A nonzero one requires
an adjacent phase with absolute value at least \(1/(P+3^t)\), so
the b of VARIABLE satisfies \(b\ll_t B_n\). The Gibbs identity
gives, for the total conditional branch entropy S,
\[
  S=\log(\text{nonzero path sum})+
           \sum_i\mathbb E c_{r_i}(y_{\rm out})+\eta B_n.            \tag{4}
\]
But \(S\ll_D 1+B_n\). Indeed discard large \(m_i\) by VARIABLE (1).
The remaining histories occur with integrated count \(O_X(1+b)\)
by the run argument for VARIABLE (2). This proves the bound and
in particular \(B_n\to\infty\).

Extend the paths by zero to the left in traversal order and
arbitrarily legally to the right. Lift to the bi-infinite shift
space of the variables \((D,r,y)\) satisfying the indicated count
support and circle equations, removing the closed set of paths
with \(M y=0\) everywhere. It is locally compact. Take the sum of
the laws translated to each input site, divided by \(B_n\).
Each compact set is covered by finitely many conditions
\(\|M y_j\|\ge s\) for fixed sites j and \(s>0\), so its mass is
uniformly bounded. Pass to an invariant vague limit \(\lambda_*\),
using telescoping for invariance.

Let \({\cal E}\) be the entire sequence of D and r and use
\({\cal P}\) for \({\cal E}\) together with the y history through
the current input. The entropy integral on \(M y_0\ne0\) satisfies
\[
    \int H_{\lambda_*}(y_1\mid{\cal P})\,d\lambda_*
       \ \ge\ \int c_{r_0}(y_1)\,d\lambda_*+\eta ,                 \tag{5}
\]
where both integrals in (5) are restricted to this set. Here
\(r_0\) is the count on the edge leaving \(y_0\). The entropy
integrand is evaluated at the observed history. For precision,
the passage uses finite environment windows first; at a fixed
present point and count the \(3^{r_0}\) successor branches are
labeled continuously on a sufficiently short arc. On a compact
cutoff away from \(M y_0=0\) approximate the history by nested
finite continuity partitions. The finite conditional entropy
is continuous at the limit for each partition. Its infimum
bounds the limsup of the integrated entropies with the full
history by the martingale theorem, since reducing the conditioning
increases the entropy. This is the argument of
[TRANSFER §3](../pressure/TRANSFER.md), and applies equally to
the finite count and environment alphabets here. The histories
with \(\|M y_0\|\) tiny lose arbitrarily little entropy by
VARIABLE (1), apart from a bounded number of terminal sites.
The c-cost passes by nonnegativity and continuity, with the same
cutoffs. More explicitly, after (4) one can pass to a further
subsequence with both normalized total costs and total entropies
converging. The limiting entropy integral dominates the latter
limit, while the cost integral is bounded by the former.
Thus (5) holds, and the limit is nonzero. The integrals of
\(\|M y_0\|^2\) and of \(c_{r_0}(y_1)\) are finite by the same
cutoff argument.

### Ensuring typical environments in the entropy integral

There is a direction issue with direct upper semicontinuity:
small entropy on the finite paths need not force small entropy
in the limit. The following additional step is needed when
discarding exceptional environmental components.

Carry the entropy-weighted empirical measures along as well,
using the actual finite-path conditional entropies at the history
given the previous branches (the counts are fixed). They have a
weak limit \(\rho\) along a subsequence, with their full limiting
mass on \(M y_0\ne0\) by VARIABLE (1). The partition argument
above, applied also with nonnegative continuous weights depending
on bounded environment windows and a continuous cutoff on
\(y_0\), yields domination of the **environment marginal**
of \(\rho\) by that of the entropy integral in (5).
One may first impose a compact cutoff on \(y_0\), for which both
marginals are finite, then increase these cutoffs. Its total
mass is at least \(\int_{\{M y_0\ne0\}}c_{r_0}(y_1)d\lambda_*+\eta\).

For both functions \(a,d\) of (1), almost every environment
under this finite entropy-weighted limit satisfies
\[
 \begin{gathered}
 \text{every sufficiently large }L\text{ has all intervals }
 I\subset[-L,L],\quad |I|\ge L^\beta,\\
 \sum_{i\in I} a(D_i)\ge \tfrac12\mathbb E a\,|I|,\qquad
 \sum_{i\in I} d(D_i)\ge \tfrac12\mathbb E d\,|I|,
                                                                    \tag{6}
 \end{gathered}
\]
for each fixed rational \(0<\beta<1\), where the means refer to
the original iid distribution. Here the intervals are in traversal
order. To justify the simultaneous assertion, group
\(2^K\le L<2^{2K}\) with dyadic K. The candidate event of any
failure has probability at most \(\exp(-c2^{\beta K})\) by the
iid bound, with polynomial radius in \(M=\lfloor2^{\beta K}\rfloor\).
Apply VISIT (2) to each seed. On the histories \(m_i<X\) of
VARIABLE, the integrated number is \(O_X(1+b)\). At these histories
discard surprises above a fixed very large cutoff at arbitrarily
small normalized cost, using the finite alphabet. For the middle
surprises between a fixed small s and this cutoff, the cost on
the union of the seeds with \(K\ge K_0\) is \(O_s(b/K_0)\) by
summing VISIT. The surprises below s cost at most \(sb\) plus
the entropy of the other symbols if zero has probability above
\(e^{-s}\), as in VARIABLE (4). This comparison is used once
on the union. Discard \(m_i\ge X\) by VARIABLE (1), and take
the parameters in order, sending X to infinity and s to zero
after the cutoff estimates. At the finite-window limit each
finite union of seeds is a continuity set and the bounded endpoint
effects vanish. Monotone convergence then proves (6).

The property of (6) for all rational \(\beta\) is invariant under
a fixed shift, by using a slightly smaller exponent first. Restrict
the invariant measure to this event. Since it belongs to the entire
environment, the conditional branch laws there are unchanged.
The entropy integral on this event is still at least the total
mass of \(\rho\), by the marginal domination. The c-cost can
only decrease. This gives (5) on the restriction, with the same
strict excess.

## 3. Eliminating the finite return types

On the restricted invariant measure, \(\{e_0\ne0\}\) has finite
mass by the squared phase integral. Its translates cover the
space: a path with every carry zero would grow unboundedly unless
identically zero in x, by (6) and \(r_i\le D_i\). The latter
paths were removed. As in TRANSFER §4, almost every path has
either finitely many nonzero carries or infinitely many in both
directions, and the alternatives are distinguished by the past.
On the finite-visit part \(x_i\) is eventually zero by the same
growth argument. Given \(x_0\) and the future environment there
is at most one such projected continuation, by coprimality up
to a common final zero. Given the lift at zero time the lift
is then unique. This part supplies no entropy in (5).

Induce on \(e_0\ne0\) in the recurrent part, normalize, disintegrate
into ergodic components, and reconstruct the tower in each.
The component is known from the entire past and environment
by backward visit frequencies. The conditional laws disintegrate
accordingly, exactly as in TRANSFER §4. Almost every recurrent
path has \(x_i\ne0\) everywhere. Indeed there is at most one
departure from a zero state, since two zero dates force all
intermediate states zero by coprimality. Such departures are null
by recurrence. A zero with no later departure contradicts
recurrence of nonzero carries.

On a component with finite mean return time normalize the tower
to an invariant probability. If the mean count vanishes, all
counts are zero and there is no entropy. Otherwise (6) and
Birkhoff give
\[
 \mathbb E\big[-\log((1-\lambda)/M_{r_i}+\lambda)
                         -r_i\log3\big]>0
\]
under that probability. Thus [QUENCHED §4](QUENCHED.md) gives
subexponential pressure for the v-weights along the forward
traversal. The n-step conditional entropy given the past and
environment is n times the stationary mean one-step entropy by
the chain rule. The entropy comparison to the v-weights bounds
it by n times the mean c-cost plus the expected log pressure.
The latter is \(o(n)\) by dominated convergence using the
trivial \(3^{tn}\) branch bound and pressure at least one at
zero. Hence finite-mean components cannot supply the strict
excess in (5).

The remaining tower, projected to x and retaining \((D,r)\), has
positive conditional next-carry entropy integral given the entire
environment and past x values. Indeed the present lift and next x
give the next lift, and forgetting the lift cannot decrease this
entropy. It has the same nonzero-carry counts and the same zero
frequency of such carries by infinite mean, using the ergodic
theorem on truncated return times. We have therefore reduced
possible failure of absolute continuity to the following
obstruction. There is an invariant sigma-finite law on
\[
      3^{r_i}x_{i+1}=2^t x_i+e_i,\qquad r_i\in\{D_i-1,D_i\},
\]
in forward traversal order, with (6), with nonzero phases, with
\(\int |x_0|^2<\infty\), with infinite recurrent zero-density
nonzero carries of finite positive mass at zero time, and with
positive conditional next-carry entropy integral as just described.
It remains to exclude such a law with varying clocks.
