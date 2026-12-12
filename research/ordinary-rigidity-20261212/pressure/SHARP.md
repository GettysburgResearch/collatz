# A sharp moment criterion up to the second power

**Proposed written theorem.** Let \(\mu_\theta\) be the geometric
Syracuse law of [THRESHOLD](THRESHOLD.md) with \(0<\theta<1\),
and let Haar measure on \(\mathbb Z_3\) have mass one. For
\(1<q\le2\) the following are equivalent:
\[
 \boxed{\qquad
 \mu_\theta\text{ has an }L^q\text{ density}
       \quad\Longleftrightarrow\quad
             (1-\theta)^q+3^{q-1}\theta^q<1 .
 \qquad}                                                         \tag{1}
\]
Necessity holds also for \(q>2\). In particular for
\(1/2\le\theta<\theta_*\) this determines **all** finite moment
exponents above one, and for \(\theta<1/2\) it includes ordinary
square integrability. Here \(\theta_*\) is the entropy root in
THRESHOLD. The equality case is excluded for strong \(L^q\).
We make no claim here about weak moments. For comparison the
fair case is treated in the literature with more precise tail
results, see [Weaver 146](https://rstation.ai/problems/collatz/papers/146/v1)
and the references there.

The main additional step is to keep the divergence paid for
changing the distribution of the **whole** count environment.
We only spend it on finite-measure components whose mean collision
entropy is insufficient. [INNOVATIONS](INNOVATIONS.md) and
[FORWARD](FORWARD.md) exclude the infinite components with no
such expense. The order of the two averages, over block counts
and over paths, matters.

[Moment.lean](Moment.lean) verifies the strict inequality on
overlap in §1 and two finite estimates in §2. The theorem
`binomial_bound` bounds the qth power of the unpaired
sum. The theorem `mix` transfers the conditional second
moment bound to a bound for the unconditional q-norm on a
finite quotient, with W equal to its cardinality. The estimates
on the path partition sum that permit this transfer are written
arguments.

## 1. Necessity

The two maps for the first Bernoulli bit are \(x/2\) and
\((3x+1)/2\), used with probabilities \(1-\theta\) and \(\theta\).
Their images of a density f have qth integrals respectively
\(\int f^q\) and \(3^{q-1}\int f^q\). On the set where the two
weighted densities are both positive, raising their sum to the
power q gives a strict gain over the sum of their qth powers.
There is such a set of positive Haar measure: the two images of
\(\{f>0\}\) have measures m and \(m/3\) for some \(m>0\), and
their union has measure m by stationarity. This proves necessity.
The expression in (1) equals one at q equal to one, is strictly
convex in q, and at q equal to two is at least one for
\(\theta\ge1/2\). Its derivative at one is
\(\theta\log 3-h(\theta)\), for binary entropy in nats.

## 2. Choosing the block size for sufficiency

Suppose the strict inequality in (1) holds. Put
\(\alpha=(q-1)/q\). All logs through the remainder of this
file are natural. Use [GEOMETRIC §1](../noether/GEOMETRIC.md):
t is large and odd, \(P=2^t,\ M=P/4\); r is the number of
ones in a Bernoulli block and D is the odd upper endpoint of
its pair. Denote the prior of D by \(\pi\), and keep the
conditional prior of r given D. Choose a fixed
\(\beta>\alpha\), then t and the smoothing parameter
\(\lambda>0\), so that
\[
 \mathbb E_\pi e^{-\beta d(D)}<1,\qquad
 d(D)=\min_{r=D-1,D}
   \left[-\log\left((1-\lambda)/\binom tr+\lambda\right)
                                      -r\log 3\right].            \tag{2}
\]
Indeed at \(\lambda=0\) the exponential expectation at \(\alpha\)
is bounded by a polynomial in t times
\[
 \begin{split}
 \sum_{r=0}^t\binom tr^{1-\alpha}\theta^r(1-\theta)^{t-r}3^{\alpha r}
 &\le(t+1)^{1-1/q}
       \big((1-\theta)^q+3^{q-1}\theta^q\big)^{t/q}.
 \end{split}
\]
For the pairing loss, the two adjacent binomial coefficients
differ by a factor at most t and the powers of three by at most
three. The displayed bound is Hölder. Choose \(\beta\) close
enough to \(\alpha\) since \(|d|=O(t)\) at zero smoothing.
Now take large t, then small positive smoothing. By Jensen the
mean of d is positive. The prior means of \(t\log2-r\log3\)
and of \(a(D)=t\log2-D\log3\) are also positive, since
\(\theta\log3<h(\theta)\le\log 2\) and t is large.

Use the circle paths in the traversal order of GEOMETRIC §2,
reindexing the steps as \(i=0,\ldots,n-1\). Thus our i
corresponds to \(n-i\) in the decreasing one-based indexing of
VISIT and DEFECT, or \(n-1-i\) with zero-based original blocks.
At each step the circle state changes by
\(3^{r_i}y_{i+1}=P y_i\bmod1\) starting at zero.
Project to centered \(x_i=M y_i\bmod1\), with integer carry
\(e_i=3^{r_i}x_{i+1}-P x_i\). Given the starting lift and the
count, the projected successor determines the lift. Let
\[
 c_r(y)=-\log v_r(y),\qquad
 Z_n(D)=\mathbb E_{r\mid D}\sum_{\rm paths}
         \exp\left(-\sum_i(c_{r_i}(y_{i+1})+\eta |x_{i+1}|^2)\right)
\]
with \(v_r,\eta>0\) as in GEOMETRIC (2)–(3).
The trivial path contributes one. We prove
\[
                     \sup_n \mathbb E_\pi Z_n(D)^\alpha<\infty.    \tag{3}
\]
For the prefix smoothed by a Haar tail, conditional on D,
the squared density norm is bounded by \(Z_n(D)\) by GEOMETRIC.
Here the paired sequence in the original word is reversed for
the traversal, which preserves its product distribution. By
interpolation with mass one the conditional q-norm is at most
\(Z_n(D)^\alpha\). Minkowski and (3) bound the unconditional
q-norm. Passing to any fixed finite quotient and then using
martingale convergence proves sufficiency.

## 3. The two entropy accounts

Suppose (3) fails. Along a sequence with
\(A_n=\alpha^{-1}\log\mathbb E_\pi(Z_n-1)^\alpha\to\infty\),
give the D word density proportional to \((Z_n-1)^\alpha\)
against its prior. Extend D outside the word by independent
prior samples. Conditional on D sample the counts and the
nontrivial path in the sum proportionally to its weight,
including the prior for the counts.

Let \(K_D\) be the marginal divergence of D from its product
prior, \(K_r\) the mean conditional count divergence given D,
and S the entropy of the carries given all D and r. Write
\(S'\) for the sum of the expected carry entropies in the
**chronological** order of INNOVATIONS §1 and K for the sum
of the pair divergences there. Write
\(B_n=\sum_i\mathbb E|x_{i+1}|^2\). The Gibbs identities and
the chain rule in two orders give
\[
 \begin{split}
  S-K_r-\alpha^{-1}K_D
    &=S'-K-(\alpha^{-1}-1)K_D\\
    &= A_n+\eta B_n+\sum_i\mathbb E c_{r_i}(y_{i+1}).              \tag{4}
 \end{split}
\]
The path and its carry word determine one another given the
counts. The first equality uses the prior probabilities of
**pairs** in the chronological order. In particular \(K\le S'\)
eventually. The expected number of pulses is \(O(B_n)\) since
a nonzero carry forces an adjacent phase bounded away from zero.
For \(l_i<X\) there are at most X terminal positions or a phase
of magnitude at least \(1/(4P^X)\). Thus (1) of INNOVATIONS,
with a fixed large X to absorb a small multiple of K, gives
\(S'=O(1+B_n)\). Consequently \(B_n\to\infty\) and
\(K+K_D=O(B_n)\). Letting X increase in that same estimate
shows that the normalized carry entropy is tight away from
\(x_i=0\). This holds also for S because \(l_i\) is known at
the chronological history and the full conditioning for the
corresponding digit of S includes that history.

Pass to a subsequence with \(K_D/B_n\to k\ge0\) and the
normalized entropy and cost sums convergent. Below we keep
the full \(\alpha^{-1}k\) on the right of the entropy lower
bound.

## 4. Charging a deficit of the count environment

Use one family of seeds in [VISIT](../noether/VISIT.md), with
growth test \(a(D)=t\log2-D\log3\) for the interval forecasts.
For large dyadic integers m a seed at i uses the m steps
beginning there, in this reindexed traversal. The test is
\[
            \sum_{j=i}^{i+m-1}d(D_j)<0
\]
in traversal order. Its prior probability is exponentially
small by (2). Use the terminal exception indicator \(J_{i,m}\)
of [DEFECT §1](../noether/DEFECT.md), formed on the extended
sequence, with the terminal boundary as in that note. To avoid
confusion with the fixed circle multiplier M, the seed length
parameter of VISIT and DEFECT is called m here. Allow as witnesses
all intervals I of length m with negative d-sum whose starting
site is within m of a terminal exception for m. Work with all
sufficiently large dyadic m. Put
\[
       w(I)=-\sum_{j\in I}d(D_j)>0,\qquad
       R=\sup_{\text{finite disjoint witness collections}}
                                      \sum_I w(I).
\]
For some \(\beta_1>\alpha\) one has
\[
                            \mathbb E_\pi e^{\beta_1 R}<\infty.    \tag{5}
\]
Here and below \(\pi\) in a sequence expectation denotes iid D.

For clarity, the coefficient in (5) can be retained as follows.
In the forest encoding of DEFECT §2, bin each leaf score down
to an integer \(s_I=\lfloor w(I)\rfloor\) and include it in the
description at \(O(\log(2+m))\) bits. For fixed disjoint leaves
and these lower thresholds, (2) bounds the probability of all
their tests by
\[
            \exp\left(-\beta\sum_I s_I-c\sum_I |I|\right)
\]
with \(c=-\log\mathbb E_\pi e^{-\beta d}>0\). This uses only
their d-sums, dropping any other conditions. Separately each
fixed level and parameter has the center bound
\(\exp(-A_j n_{m,j})\) in DEFECT (4). Let V be the maximum
of the displayed positive exponent and all the center exponents.
For every fixed \(\epsilon>0\), taking the lower cutoff on m
large, (3) of that note costs at most \(O(1)+\epsilon V\) nats.
The added integer bins satisfy the same bound. Also V is at
least \(\beta\sum_I w(I)\) if the cutoff exceeds \(\beta/c\).
Summing encodings by consecutive integer bins of V gives an
exponential tail with rate arbitrarily close to \(\beta\)
from below. This proves (5).

The entropy inequality, valid on the extended environment since
the extensions are independent prior draws, now gives
\[
                    \limsup_n \mathbb E R/B_n\le k/\beta_1.       \tag{6}
\]
At nonexceptional seeds the forecast estimate of DEFECT §3
holds with deterministic constants, conditional on the complete
environment and counts. Counts satisfy \(r_i\le D_i\) as needed.
The exceptional set of D where that estimate fails is null also
under each of our finite tilts.


## 5. Carry entropy in the invariant limit

Carry the entire array of terminal marks \(J_{i,m}\) along as
additional binary environmental coordinates. They need not be
functions of the unmarked limiting environment. On finite paths
they are known given the extended D, and so conditioning on them
does not lower S. Use the invariant vague limit \(\Lambda\)
of the sum of translated path laws divided by \(B_n\) as in
[GEOMETRIC §2](../noether/GEOMETRIC.md). Only paths with
\(M y_i=0\) at **every** site are removed. The added countably
many bit coordinates are compact and the previous local mass
bounds by the phase energy still apply. Use legal extensions
outside the sampled interval, taking the circle state zero
before the start. Any discrepancies from the marks at fixed
distances to an endpoint affect the normalized empirical
measure by \(o(1)\) for each fixed window. Retain also a weak
limit \(\rho\) of the finite entropy-weighted empirical
measures, using the conditional entropy at the history given
all counts, marks and states through each input. By §3 it has
all its mass on \(x_0\ne0\). Write \(\mathcal E\) for the entire
two-sided environment of pairs and marks and h for the
conditional entropy of the next lift given \(\mathcal E\)
and all lift states through the present.

The cutoff and partition argument of GEOMETRIC gives
\[
 \begin{split}
 \rho(\Omega)&\ge
      \int_{x_0\ne0} c_{r_0}(y_1)\,d\Lambda+\eta+\alpha^{-1}k,\\
 \rho_{\mathcal E}
    &\le\left({\bf1}_{x_0\ne0}\,h\,\Lambda\right)_{\mathcal E}.
                                                                    \tag{7}
 \end{split}
\]
The lower bound uses (4), dropping the nonnegative \(K_r\).
For the second inequality first restrict to a continuous weight
at the current lift supported off the removed phases. Label
the finitely many possible successor branches on short arcs.
For a fixed finite partition of the histories into continuity
sets, conditional entropy bounds that at the actual histories
from above by concavity, and passes to the limit. Refine to
generate the full histories by martingale convergence. Testing
also finite environmental cylinders and increasing the weights
gives the marginal inequality, as in GEOMETRIC. In particular
we need no lower semicontinuity of those entropies.

We also inherit
\[
                    \int_{x_0\ne0} K_0\,d\Lambda<\infty,           \tag{8}
\]
where the pair divergence is calculated from **unmarked past**
pairs and lifts through the input. Indeed use the same compact
cutoffs, now applying convexity of the divergence from the iid
prior to the chronological predictions in §3. The finite
partition bound is \(K/B_n\) before passage, up to the vanishing
endpoint terms. Refine as in [CAUSAL §3](../noether/CAUSAL.md).
One must not include the marks in this chronological prediction.

For \(\rho\)-almost every path where the forward mean of d exists
and is negative, infinitely many \(J_{0,m}\) are one.
In fact these paths are seeds for all sufficiently large dyadic m.
Their nonexceptional seed mass in \(\rho\) tends to zero.
To see this discard \(l_i\ge X\) by (1) of INNOVATIONS.
At the other histories the total expected number is \(O_X(1+B_n)\).
Fix \(0<s<1/4\). At nonexceptional seeds apply VISIT (2) for
surprises from s through \(m^{1/8}\), costing \(O_s(b/\log m)\)
where \(b=O(B_n)\). Larger surprises cost \(o_m(1)O_X(1+B_n)\)
on these histories by the bounded alphabet. Smaller surprises
cost at most \(s b\) plus the other contributions: if the very
likely letter is zero, its entropy term is at most the remaining
mass, which is bounded by the remaining entropy. Use the
forecasts conditional on D and the fixed counts for this
calculation. For each fixed m the seed and the mark are
finite-coordinate events in the enlarged space. Pass to the
limit and then take m large, X large and s small. Fatou on the
event of eventually unmarked seeds gives the assertion.

Choose a fixed subsequence \(m_j\to\infty\) with summable
nonexceptional seed masses in \(\rho\), possible by the previous
paragraph. Define the invariant environmental event \(\mathcal A\)
as follows. When the forward mean \(\bar d\) exists and is
negative, require **some fixed finite translate** of the origin
to have marks for all sufficiently large \(m_j\). Include all
other environments without restriction. This event has full
\(\rho\)-mass by Borel–Cantelli.

## 6. Paying for the finite components

For each \(m=m_j\), write
\[
 G_m={\bf1}_{\exists |i|\le m:\ J_{i,m}=1}
             \left(-\frac1m\sum_{l=0}^{m-1}d(D_l)\right)_+ .
\]
We have \(\int G_m\,d\Lambda\le k/\beta_1\). On a finite
environment, every positive summand at a translated site comes
from a witness of length m with score m times the summand.
Partition the starts by their m possible offsets. Each offset
uses disjoint intervals. Thus the sum over the n starts is at
most R. This works also for intervals continuing into the
independent extension. Pass through a compact cutoff on the
path space and increase to one, using (6). Since \(G_{m_j}\)
converges to \(-\bar d\) on the negative-mean part of
\(\mathcal A\), Fatou gives
\[
       \int_{\mathcal A\cap\{\bar d\ {\rm exists}\}}
                           (-\bar d)_+\,d\Lambda\le k/\beta_1 .    \tag{9}
\]

Here are details of the component decomposition, since we
have not imposed a typical iid environment. The set of pulses
has finite measure by the phase energy bound. Almost every
path either visits this set finitely often or infinitely in
both directions: integrating the number of visits over paths
with a first visit at zero bounds the integral by the pulse
mass, and similarly for a last visit. On paths without pulses
the state either vanishes everywhere or never vanishes. In
the latter case at any site a finite positive phase energy
threshold cuts out a set of finite measure. The time averages
of the integrable phase energy and of the divergence in (8)
vanish off the positive-frequency part of an exhaustion by
such sets, by the ergodic theorem for integrable functions
on a sigma-finite invariant space. More explicitly the
limiting averages of nonnegative integrable functions are
integrable and invariant, so their positive level sets have
finite measure. On finite invariant sets without pulses the
next state is determined given the counts and present lift,
hence h vanishes there. In fact h vanishes on the entire
no-pulse part as justified just below.

On the dissipative part with finitely many but at least one
pulse the sum of the integrable function in (8) over the
forward tail is finite almost everywhere, by translating
from the first or last pulse set. Whenever the divergence
average is zero and the phases stay nonzero from the present
on, the martingale argument of INNOVATIONS (5) gives positive
forward drift. Its almost sure assertion is valid on the
whole space on that event: normalize on finite past cutoffs
\(|x_0|\ge1/H\) and use the martingale differences stopped
at the first zero. Consequently a path with no future pulses
and nonzero state forever cannot have zero divergence average.
In particular the finitely many nonempty pulses case has an
eventual zero phase, and the never-pulsing nonzero paths are
covered modulo null sets by finite invariant level sets of
the divergence average.

For the entropy conditioning one can recognize the recurrent
pulse part from infinitely many past pulses. The remaining
paths with a past pulse have finite visits almost everywhere.
Within that case the future from the current input is unique
given the counts and present lift since it eventually projects
to zero: take a common final zero of two proposed continuations
and use coprimality as in GEOMETRIC §3. If there has not yet
been a past pulse, a possible ambiguity between a never-pulsing
path and a path with a future first pulse is resolved as follows.
On a finite invariant no-pulse component with nonzero states
the time average of \(|x_i|^2\) in the past is strictly positive
almost everywhere. On the paths with finitely many nonempty
pulses the sum in the past is finite almost everywhere, by
translating from the first pulse set. Thus the two alternatives
are distinguished by past observations. On the no-pulse part
the projected next state and therefore the lift are fixed.
This proves zero entropy on the finite-visit parts at \(x_0\ne0\).

Induce the recurrent part on pulses and decompose the induced
finite measure into ergodic components. Reconstruct their
towers. As in GEOMETRIC §3 these components are known from
past visit averages and the whole environment for the entropy
calculation. Almost everywhere in the recurrent part all phases
are nonzero, by coprimality and recurrence. On each finite-mean
component normalize to an invariant probability. Its mean
next-branch entropy given the full environment minus its
mean c-cost is at most \((-\bar d)_+\). To verify this, use
[QUENCHED](../noether/QUENCHED.md) with the minimum collision
entropy \(k_r\) there. Its proof gives the lower bound
\[
  \liminf_{n\to\infty} f_n/n
                      \ge\min(\mathbb E r,\mathbb E k_r)
\]
in base three: if the limit were below both, the same choice
of \(\sigma\) in §3 there and the identical flattening
argument contradict the limit. Thus §4 there bounds log
pressure per site in natural units by
\(\max(0,\mathbb E[(r-k_r)\log3])\le(-\bar d)_+\).
If the mean count vanishes there are no branches. Otherwise
apply the entropy inequality to the n-step lift word,
conditioned on the entire environment and the preceding lift
history. Its mean entropy is n times the stationary mean h
by the chain rule. Subtract the c-cost and use the pressure
bound, passing to the mean with the trivial bounded
per-site majorant. The same argument works with extra marks
in the conditioning, since the pressure bound is uniform
in the starting lift.

In (7) restrict the entropy marginal to \(\mathcal A\), of full
\(\rho\)-mass. Its finite-mean recurrent contribution in excess
of the corresponding c-cost is at most \(k/\beta_1\) by (9).
The finite-visit contributions supply no excess. Since
\(\beta_1>\alpha\), (7) forces strictly positive integrated
entropy on the infinite-mean recurrent part.

## 7. The remaining tower

Take the entire infinite-mean recurrent part, without imposing
\(\mathcal A\). The restriction is known from past pairs and
projected states: infinitely many past pulses and zero backward
frequency, by the ergodic theorem for the return map with
truncated return times. In particular this restriction preserves
(8) without any need to condition the pair prediction on the
marks. Forget the marks and project to x, retaining the full
pair sequence. By convexity the integrated divergence of the
pair given the projected past is still finite. The integrated
entropy of the next carry given that past and the full pairs
is positive: forgetting information increases it, and given
the present lift and count that carry determines the successor
lift. Pulse mass is positive and finite. Normalize it to one.
The phases are nonzero, the phase energy is finite and pulse
frequency is zero in both directions almost everywhere.
This contradicts [FORWARD](FORWARD.md), proving (3) and (1).

The argument concerns the density on ternary integers. Its use
of a full-measure limit cannot give a pointwise bound at a
specified sequence of positive integers.

