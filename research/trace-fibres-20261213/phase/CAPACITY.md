# Exact success probability for reading a shifted ordinary path

**PROPOSED written theorem, source-qualified.** We compute the optimal
probability of recovering a hidden rotation and a growing part of the
actual inverse path from a noisy residual. The two parameters have
different critical scales. The limit at the scales themselves involves
the lengths of intervals which have merged by two specified times.

We use [SOURCE](SOURCE.md), [PR 230, COALESCENCE][C] and all their
inputs, including the marked angular spectrum argument there.
[PR 230, MAXWELL][M] already gives a Maxwell law at a typical
unwrapped residual. Its unit-count representation is our starting
point. Our calculation keeps the alternatives to the true shift,
their probabilities, and the whole final segment of the trajectory.
Compare the almost sure exact phase coding in [PR 226, real boundary][R].

## 1. Experiment and conclusion

Fix a positive odd integer b prime to three. Write d for its
ordinary hit probability and take $(Z,Y_0,Y_1,\ldots)$ from
[SOURCE §2](SOURCE.md). In particular $Y_0=b$ and
$T Y_{i+1}=Y_i$. At an actual first visit of an ordinary x after l
shortcut steps including q odd departures the phase is
$$
            \{\log_2 x + \gamma q-l\},\qquad
            \gamma=\log_2 3,\qquad \mu=1-\gamma/2.
$$
The inverse law is the ordinary conditional limit on these visits.

Choose independent $J$ uniform on $0,\ldots,H-1$ and B uniform
on $[0,2^{-n}]$, also independent of the inverse law. The observation
and target are
$$
               \{Z+J\gamma+B\},\qquad (J,Y_h).                       \tag{1}
$$
Thus one answer must give the shift and all h steps immediately
before the visit. Let $p_n$ be the maximum probability of a correct
answer over measurable rules given the observation. At each n the
target set is finite, so choosing a largest posterior probability
attains the maximum. Take $n\to\infty$, $H\ge1$, $h\ge0$ integral
with
$$
           H/\sqrt n\to a,\qquad \mu h/n\to\alpha
$$
in the extended nonnegative reals.

**Theorem.** If $a=\infty$ or $\alpha\ge1$, then $p_n\to0$.
For $0\le a<\infty$ and $0\le\alpha<1$ use the following law.

* Let $W_t(u)$ be standard coalescing Brownian motions from all
  $u\in\mathbb R$ at time zero, run with variance rate
  $1/(4\mu^3)$. Paths move independently until meeting and then
  stay together. Give each distinct position at time one an
  independent hit mark of probability d, conditioning the mark
  at $W_1(0)$ to be a hit.
* Take U independent uniform on $[0,a]$, zero if $a=0$.
  Retain the set E of real u satisfying
  $$
     W_1(u)\text{ has hit mark},\qquad
                 0\le U+W_1(0)-W_1(u)\le a .
  $$
* Partition E by equality of $W_{1-\alpha}(u)$. Write $L_i$ for
  the positive lengths of the classes.

Then
$$
            \boxed{\displaystyle\lim p_n=
                   \mathbb E\frac{\max_i L_i}{\sum_i L_i}.}           \tag{2}
$$
The ratio is well defined almost surely. The limit equals one exactly
at $a=\alpha=0$ and is strictly between zero and one in the rest of
this finite range. For instance with no hidden shift, noisy observation
determines any $o(n)$-step suffix with probability tending to one,
but not a suffix of a fixed positive fraction of $n/\mu$ steps.
Even the latter suffix can have a nonvanishing success probability
as long as that fraction is strictly below one.

The construction only needs countably many Brownian paths. Use a dense
countable set containing zero, with the consistent finite coalescing
laws. At every fixed positive time t, the expected number of distinct
images on any finite ordered set in $[-A,A]$ is at most
$1+C A/\sqrt t$. Indeed sum the probabilities that consecutive
points do not meet, using reflection. Thus the monotone extension at
each of the two positive times used here is a step map with finitely
many values on compact intervals, almost surely. Its two versions at
boundaries have the same length integrals. At any fixed u both limits
agree almost surely by the same meeting bound, giving the required
finite-dimensional laws. Also $W_1(u)$ tends to the corresponding
infinity at each end of the line by Gaussian tails at integer u.
Consequently E is bounded almost surely and contains an interval about
zero of positive length.

## 2. A comparison of two equality tests

Use $m=n+n^{1/4}$ and $x(v)=\lfloor2^{m+v}\rfloor$ as in SOURCE.
For uniform v and any integer k put
$$
  v_k=\{v+k\gamma\},\quad j_k=\lfloor v+k\gamma\rfloor,\quad
  x_k=x(v_k),\quad G_k=k+q(x_k)
$$
with $G_k$ defined on hits. Use finitely many indices $k_i$
with $k_i/\sqrt n\to u_i$, including zero. We record the following
joint convergence for $\alpha<1$.

1. The hit indicators have the limiting marks of §1 **before**
   conditioning at zero. On hits,
   $(G_{k_i}-m/(2\mu))/\sqrt n$ converges to $W_1(u_i)$.
2. On pairs of hits, exact equality of $G_{k_i}$ and $G_{k_j}$
   converges to equality at time one.
3. On pairs of hits, exact equality of the pairs
   $(G_{k_i},Y_h(x_{k_i}))$ and $(G_{k_j},Y_h(x_{k_j}))$
   converges to equality at time $1-\alpha$.
   Missing h-step segments on hits have probability $o(1)$.

The first two facts are [COALESCENCE][C]. For the third we give
the details of the intermediate observation. They also specify the
joint use of earlier Brownian positions and final marks. Write
$Q_i$ for the actual odd count through i raw steps. At absolute
date t the effective grade of arm k is
$$
                    k+Q_{t-j_k}(x_k),\qquad t\ge j_k .
$$
After centering by $t/2$, dividing by $\mu\sqrt m$ and using
time $\mu t/m$, the precritical process converges jointly to
$W_s(u)$ on every compact time interval strictly before one,
by COALESCENCE §1. Negative indices are allowed by rotating the
common v to the smallest index first and translating all the grades
and dates. The deterministic rescaling agrees since
$k-j_k/2=\mu k+O(1)$.

These paths at any fixed earlier times can be retained with the final
marks and positions in COALESCENCE §§2–4. In its cell comparison at
a later cut $1-\kappa$, use the joint bin vector of the crossing grades
and those finitely many earlier positions. The mean conditional
bounded-Lipschitz comparison there holds for the whole precritical
path, and the marginal bin boundaries have zero mass. The
representative and merger error for a selected crossing bin is
unchanged, since one can sum the earlier bins first. In the final
averaging over the distinct Brownian crossing positions, a bounded
test of earlier positions simply weights their joint law. For the
total variation step as $\kappa\downarrow0$ this follows by first
stopping after the earlier observations at time $1-\delta$.
Off a further collision, free Gaussian increments can be used with
an error bounded by the probability of such a collision. The error
tends to zero as $\delta\downarrow0$ since a pair has no first
meeting atom at one. For fixed $\delta$ the free Gaussian kernels
to times $1-\kappa$ and one converge in total variation, also under
the bounded weight. Thus the same angular averaging gives the marks
independently of the earlier positions, given the final partition.

Suppose $0<\alpha<1$. The absolute dates
$j_k+l(x_k)-h$ divided by $m/\mu$ tend to $1-\alpha$ on hits.
If the pairs in item 3 agree, the effective grades at those dates
agree because the last h odd counts are identical. The dates
themselves differ by $O_b(1)$. Indeed the estimate
$l(x)=\log_2(x/b)+\gamma q(x)+O(1)$ on hits from COALESCENCE §3
gives this upon substituting $j_k=\gamma k+O(1)$ and equality
of the G values. Tightness and the continuous precritical limit
therefore force equality at $1-\alpha$ in any subsequential
coupling.

For the reverse implication, take a fixed earlier cut at
$1-\kappa$ with $\alpha<\kappa<1$. Use the crossing into size
$2^N$, $N=\lfloor\kappa m\rfloor$, of COALESCENCE §2. The
centered crossing grades divided by $\sqrt m$ converge jointly
to the positions at that cut. On equality of two limiting
positions, the two actual arms merge at equal absolute date
and grade by time $1-\alpha-o(1)$ with probability tending
to one. More precisely they merge before the midpoint between
these two fixed times, apart from probability tending to zero.
Here are the details on using the earlier cut and the shorter
merger allowance.

* The crossing computation and (5) of that section require only
  $0<\kappa<1$. Use its precritical path comparison up to a
  slightly later time below one. For mean conditional convergence
  the cell lengths are $2^{m-N-\sqrt m}$ as there, with exponent
  tending to $1-\kappa>0$.
* For a fixed grade bin of width $\eta\sqrt m$, the candidate
  landing states in a cell, after aligning their absolute dates,
  form the mixed family of that proof. Its grade spread and
  log offsets are $O(\eta\sqrt m+\log m)$. Replace the allowed
  $N/3$ additional raw dates by $\lfloor\epsilon m\rfloor$
  with $0<\epsilon<\min(\kappa/3,(\kappa-\alpha)/(3\mu))$.
  The complete-period transfer still applies to the integer
  anchor of size $2^{N-O(\eta\sqrt m)}$. [PR 222, mixed families
  (1)][F] now gives error $O_\epsilon(\eta)+o(1)$. The time to
  align the starts in a bin is $O(\eta\sqrt m+1)$, absorbed by
  the slack. All states are still too large to visit b.
* Sum the error for a selected bin using the conditional cell
  comparison, as in COALESCENCE (6), then let $\eta\downarrow0$
  and the bounding box grow. Equal limiting crossing grades
  select the same bin off its null boundaries. This proves
  the stated merger on that equality event.

The common remaining duration includes the h steps on hits by the
limit for $l/m$. Let $\kappa\downarrow\alpha$. No pair has a first
meeting atom at the positive time $1-\alpha$, proving the lower
bound and item 3. For $\alpha=0$ the same earlier-cut argument
gives the lower bound, and item 2 already implies the upper
bound. The reasoning applies simultaneously to finitely many
arms by a union bound. These comparisons may equivalently be made
on a subsequence coupled for the precritical observations, terminal
variables and discrete flags. For each fixed earlier cut the
merger estimate holds there, and the limiting probability of a
missed equality can be made arbitrarily small by moving the cut.

## 3. Posterior counts

By SOURCE §2 it suffices to prove (2) in the finite experiment of
that claim with the independent shift added. Total variation
comparison holds jointly with J and the hidden segment, regardless
of the size of H. Hence it changes the success probability of
any rule, including the optimum, by $o(1)$.

Use $v$ conditioned on the hit and $l(x(v))\ge h$, and the hidden
shift J. Write y for the observed phase. On each integer cell in
v the observation with any fixed shift is a translation modulo one.
Consequently the posterior probabilities of the candidate pairs
$(j,Y_h)$ are proportional to their numbers of preimages. This
formula holds away from a finite null set of boundary values.
All preimages can be listed at the sampled point by inspecting
$k\in\mathbb Z$. Retain exactly those satisfying
$$
      x_k\to b,\quad l(x_k)\ge h,\qquad
      j=J+G_0-G_k\in\{0,\ldots,H-1\}.                              \tag{3}
$$
The candidate pair is $(j,Y_h(x_k))$. Indeed subtract the two
formulas for the observation modulo one. The new v must equal
$v_k$ with $k=q(x(v))+J-q(x_k)-j$ and conversely this condition
suffices. Distinct k give distinct v by irrationality. The list
is finite since the source octave is finite.

Two retained indices specify one candidate precisely at equality
in item 3 of §2. Temporarily restrict to $|k|\le A\sqrt n$
with fixed $A>0$. Let $N_i$ be the resulting numbers for each
candidate. Their sum is positive since the actual index zero
is included. For each integer $p\ge1$ put
$$
                    S_p=\sum_i(N_i/\sqrt n)^p .
$$
We claim joint convergence on any finite set of p to
$$
                    \sum_i |E_i\cap[-A,A]|^p,                       \tag{4}
$$
where $E_i$ are the length classes of §1 and zero contributions
are allowed.

Expand joint moments of the $S_p$. A p-fold group of indices
must satisfy (3) and have equal candidate pairs. Divide by
$\sqrt n$ per index. These are Riemann sums of bounded probabilities
on fixed boxes. Along all sequences of scaled indices tending
to prescribed points the probabilities converge by §2, conditioning
the arm zero on a hit, since that event has limiting mass d.
For $a>0$, $J/\sqrt n$ tends to U and the selection boundaries
have probability zero by independence of U. For $a=0$, selection
on hits converges to the indicator of equality at time one.
Indeed equality of actual G values always passes the shift test.
On distinct limiting positions the scaled differences are nonzero
and the allowed band shrinks to zero. Item 2 handles the equality
event exactly. Thus the limiting probabilities are precisely those
in the moment expansion of (4), by integration over the scaled
indices. One can justify the Riemann sums directly by bounded
convergence, using the integer part of $u\sqrt n$ at each point u.
All these sums of powers are bounded for fixed A and p, which
proves the joint convergence by polynomial approximation.

The largest count divided by $\sqrt n$ also converges jointly
to the largest of the restricted lengths. For any nonnegative
list with sum at most C and maximum M,
$$
              M\le (\textstyle\sum_i x_i^p)^{1/p}
                      \le M^{1-1/p}C^{1/p}.
$$
The two bounds approach each other uniformly for $0\le M\le C$.
Use $C=2A+1$ for large n. The limiting total length is positive
almost surely because of the interval at zero. Thus the bounded
ratio of the maximum to the sum tends in mean to the analogous
ratio for (4).

## 4. No large-clock assumption

For $a<\infty$ we may choose $A>4(a+1)$. Call a source central if
$$
               |q(x)-m/(2\mu)|\le A\sqrt n/4.
$$
By COALESCENCE §3, the conditional probability of a noncentral
source tends to zero in the successive limits n large then A large.
If the sampled source and another preimage are both central, (3)
forces $|k|\le A\sqrt n$. The posterior fraction of noncentral
preimages has expectation equal to the actual noncentral probability,
by conditional expectation given the observation. Thus the expected
fraction removed by the truncation in §3 is bounded by twice that
probability. Deleting a fraction $\varepsilon<1$ from a list of
equally weighted candidates and renormalizing changes the largest
posterior probability by at most $\varepsilon$, by total variation.
This argument allows the deleted list to depend on the sampled
preimage. Sending A to infinity removes the truncation on the
Brownian side too, since E is almost surely bounded. This proves (2).

When $H/\sqrt n\to\infty$ and $\alpha<1$, restrict the true source
to $|q-m/(2\mu)|\le A\sqrt n$. For each proposed pair the corresponding
preimage count in this range is at most $2A\sqrt n+2$ at every
ordinary observation point. Indeed for a specified shift and q there
is only one possible v modulo one. Integrating the maximum density
of any one central pair bounds its contribution to success by
$$
           (2A\sqrt n+2)/(H\Pr_v\{x(v)\to b,\ l(x(v))\ge h\}),
$$
which vanishes. Now remove the central restriction.

If $\alpha\ge1$, a correct answer for $Y_h$ gives one for any
shorter segment by applying T. Take comparison lengths with
scaled limit $\alpha'<1$ and send $\alpha'\uparrow1$. For finite
a the largest length in §1 goes to zero in probability. On a fixed
compact interval the maps $W_t$ approach the identity uniformly
in probability as $t\downarrow0$, by monotonicity, a finite
deterministic mesh and continuity of the individual paths.
A constant interval then has vanishing length. Localize to a
compact interval containing E with arbitrarily high probability.
The total length is unchanged and positive. This gives the limit
zero. Infinite a follows from its already proved case for any
shorter fixed fraction.

For $a=\alpha=0$ there is only the class of zero. If $\alpha>0$
and $\alpha<1$, the two paths from zero and a fixed positive
point have positive probability of first meeting strictly between
$1-\alpha$ and one. On this event both are retained but they
give distinct positive lengths. If instead $a>0$ and $\alpha=0$,
take the nonmeeting event on which the second terminal position
is within $a/4$ above the first, U exceeds $a/2$, and both positions
have hit marks. This has positive probability by reflection and
$d>0$. The two classes have positive length almost surely there.
These events give strict inequality from one and finish the proof.

[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[R]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md
[F]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
