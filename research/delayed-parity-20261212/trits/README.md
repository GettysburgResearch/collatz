# Local concentration on the ternary integers

**PROPOSED written results.** Uses the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. See the [harmonic guide](../harmonic/README.md)
for the finite ternary rows and their relation to escape. In
particular the geometric row $W_k$ is a conditional average of
the Haar density D on the first k trits. The claims here require the
stated inputs, including [Tao's Proposition 7.3](../harmonic/TAO.md).
None of them settles the Collatz conjecture.

* [OSCILLATION](OSCILLATION.md) proves a critical weak-$L^2$
  estimate for the entire density. For any ternary unit y, measure
  the weak second moment of $D-W_k(y)$ on the depth-k ball about
  y using normalized Haar and take its square root. The sum of
  these numbers through depth n is comparable to $W_n(y)$.
  Consequently weak-$L^2$ differentiation holds at **every**
  finite address even though the true second moment on every
  such unit ball is infinite. The theorem uses a decomposition
  by the first score maximum in a specified suffix.
  [Exact finite tests](check_oscillation.py) check 409 roots,
  2,611 suffix cuts, 220 conditional cells and 4,588 spacings.
  They do not check any limiting or uniform estimate.

* [PROFILES](PROFILES.md) gives the moving-address theorem. At
  depth k center D on each ball with positive odd address y
  up to $3^k$, divide by y and sum the local weak-$L^2$ norms.
  This has a finite limit positive exactly in case of escape.
  The limiting shapes are explicit functions on $\mathbb Q_3$.
  Each escaping component would give an unbounded shape on
  every ball about zero, with an exact inverse-square tail.
  [Finite clock and profile tests](check_profiles.py) check
  1,080 rotated conditional entries and 9,686 alignments.

* [MAXIMUM](MAXIMUM.md) identifies the unique heaviest cylinder
  of the ternary coding at **every** depth k with a uniform gap.
  Under any Bernoulli bias $0.49\le p<1$ it is the cylinder of
  $-1$ and has mass asymptotic to $C(1-p)p^k$. After division
  by $p^k$ all pointwise limits are identified. Only the dyadic
  images of $-1$ have a nonzero limit. This uses an
  [exact certificate](check_maximum.py) on 216,477 signed odd
  starts with a rigorous tail estimate. The classical Subspace
  Theorem is needed only for the stronger decay at algebraic
  irrational addresses.

* [CLOCKS](CLOCKS.md) keeps the cost of atypical clock
  frequencies in the sparse Fourier argument from PR 231.
  [TILTED](TILTED.md) deduces the exact strong $L^v$ condition
  through $v=2$ for the Bernoulli-p law. It is
  $(1-p)^v+3^{v-1}p^v<1$ for $1<v\le2$. In this range the
  density is smooth in p in that norm, with its trit projection
  error and every parameter derivative decaying faster than every
  power of the depth. These claims use the PR 231 analytical
  inputs listed there.

* [BRIDGE](BRIDGE.md) obtains a full asymptotic series in the
  same strong norms for **all** the trits of a random word
  conditioned on exact grade k and clock n, including uniform
  compositions. The first term is the limiting density at bias
  $k/n$. [Finite tests](check_bridge.py) check 495 Fourier lifts,
  2,640 count classes, 1,023 compositions and a sufficient
  clock inequality with $L=514$, $p=11/20$, $v=4/3$.

* [ENDPOINT](ENDPOINT.md) proposes sharp tail asymptotics for
  biased trit densities at the strong threshold. Assume
  $1/2<p$, $1<v<2$, $(1-p)^v+3^{v-1}p^v=1$ and the changed
  bias $3^{v-1}p^v>\log_3 2$. Then $m(D_p>x)\asymp x^{-v}$
  and the v-th projected moment grows linearly with an explicit
  constant. The tail has an exact equivalent off the arithmetic
  cases. Read [MASKS](MASKS.md) and [BARRIER](BARRIER.md)
  first. These extend the CLOCKS argument to control the law
  restricted to a uniform upper barrier on odd-bit frequency.
  The new step codes the two kinds of phase at small extra
  cost, allowing recovery of preceding labels by real expansion.
  [Finite tests](check_endpoint.py) check 2,032 phase identities,
  37,344 recovered lifts and 8,887 cuts of 8,191 words.

* [GREEN](GREEN.md) is a separate trit potential argument.
  For the transfer L of the Bernoulli law with positive
  information drift d, the series $R f=\sum_j L^j f$ maps
  $L^1$ to weak $L^1$. Its large weak tail has log average
  equal to the $L^1$ distance of f from differences $u-Lu$,
  divided by d. For bias $3/4$ one gets a full limit and an
  ordinary escape criterion using $R1(y)/y^2$. The weak
  estimate itself is elementary, as is the tail formula in
  the nonarithmetic positive real growth range. The extension
  in §6 uses PR 231's entropy theorem.
  [Tests](check_green.py) check 720 difference entries, 16
  cap inequalities and 3,500 trace terms.

* [SUPERCRITICAL](SUPERCRITICAL.md) applies the tilted barrier
  theorem to the normalized higher moments above the threshold.
  For $-\log_2(1-\log_3 2)<r<2$ this removes an auxiliary
  assumption in the PR 232 weak eigenspace result.

* [GRAM](GRAM.md) constructs a single infinite-dimensional
  family of signed harmonic functions simultaneously in every
  Haar $L^b$, $1\le b<2$. It works also at each complex unit
  eigenvalue. For the fair adjoint P the centered sequence
  $P^n D-\int W_n^2$ converges rapidly in every such norm
  to a solution of $P H-H=\kappa>0$. The limiting Gram form
  on the first j trits has rank $3^{j-o(j)}$. The inputs in
  [MIXED](MIXED.md) use harmonic/TAO and the PR 230 dyadic
  split proof. [Tests](check_gram.py) cover 180 matrix entries,
  eight trit layers and 174 centered projections.

* [WEAK](WEAK.md) reaches the weak $L^2$ endpoint for those
  signed eigenfunctions. Every nonzero single-layer construction
  has two-sided tail bounds of order $x^{-2}$. For the centered
  Poisson solution H the negative tail beats every power and
  the positive tail has order $x^{-2}$. The new estimate uses
  the Green series to control all the absolute trit differences
  together. [Tests](check_weak.py) check 117 cross terms,
  155 tilted words and 243 square majorants.

* [AFFINE](AFFINE.md) separates the trit law of bias $3/4$
  from every image $2^d x+h$ for integer $d\ge0$ and nonzero
  integer h. [SHAPE](SHAPE.md) obtains an exact tail measure
  common up to normalization to the signed eigenfunctions and
  the centered Poisson solution. The same measure controls
  the squared trit differences at high levels. It includes
  the original tilted law and a nonzero part singular to it.
  [Tests](check_shape.py) exercise 1,680 alignments, 244
  equal-depth collisions and 363 covariance identities.

* [DISPERSION](DISPERSION.md) and [SPECTRUM](SPECTRUM.md)
  show that the Gram form A on trit difference layer j has
  operator norm of order j and rank of order $3^j$.
  The normalized spectral law converges in all moments,
  with upper and lower exponential tails through a fixed
  multiple of j already at finite j. The lower bound uses
  finite Følner sets for the affine group. We use
  [PROGRESSIONS (4)](../local/PROGRESSIONS.md) for the
  linear number of extra trits. [Tests](check_spectrum.py)
  cover 100 word pairs, 2,023 spacing checks and 1,095
  affine overlaps.

* [BOUNDARY](BOUNDARY.md) embeds the mean-zero weak-$L^2$
  eigenfunctions into a Hilbert space built from the Gram form,
  with dense proper range. The same eigenspace contains a closed
  copy of the bounded sequences. In particular the exact tail
  limit of SHAPE can fail on infinite sums even in weak $L^2$.
  [Tests](check_boundary.py) check 284 projected entries,
  20 extensions and 28 sparse projections.

* [LINEAR](LINEAR.md) sums the fractional Fourier estimate
  over every nonzero starting phase of an odd modulus R.
  [SOURCES](SOURCES.md) extends BRIDGE to prescribed source
  classes modulo R at precision $3^k R$. The lift error at
  fixed grade k in n steps is at most a constant times
  $\exp(-c\log n\log(n/(1+\log R)))$ in the same strong
  norms for $1+\log R\le\delta n$. For $0<k/n<1/5$
  uniformly away from the endpoints, [TWO_LISTS](../renewal/TWO_LISTS.md)
  gives an extension to absolute Fourier convergence. This
  yields a relative asymptotic count of positive precursors at
  **every** positive unit target for that range of grades
  and sufficiently small $\delta$.
  [Tests](check_sources.py) check 420 decoded phases, 4,590
  inverse rows, 2,772 Fourier lifts and 20 Parseval identities.

* [PACKING](PACKING.md) studies dyadic outputs of arbitrary
  n-letter words in $[1,4)$ of exact denominator $2^n$.
  The maximum size of their union from m integer seeds is of
  order $2^n\min(1,m^{1/3}n^{-1/6})$. Independent seeds
  near $2^n3^{-n/2}$ attain that order in expectation.
  The proof uses [PROGRESSIONS](../local/PROGRESSIONS.md)
  and the PR 232 common dyadic supports. [Tests](check_packing.py)
  check 184,284 alignments with 14,277 equalities and 4,000
  progression terms.

* [POSTERIOR](POSTERIOR.md) resolves the random set of grades
  of all words with a given affine output. Take a seed near
  $M$, $\nu=\log2-\tfrac12\log3$ and
  $\tau=n-(\log M)/\nu\gg\sqrt{n\log n}$ with ratio tending
  to infinity. For random exponential seeds under the specified
  hypotheses the class size on scale $\sqrt\tau$ is Maxwell.
  The possible grades have limiting measure a normal convolution
  of Lebesgue measure on a random interval from the two by two
  Gaussian unitary ensemble. For deterministic subexponential
  seeds it is just Lebesgue measure on that interval. The number
  of distinct outputs of exact denominator $2^n$ is asymptotic
  in probability to $2^n/\sqrt{\pi\tau}$. The inputs include
  [FUSION](../probe/FUSION.md) and [PROGRESSIONS](../local/PROGRESSIONS.md).
  [Tests](check_posterior.py) check 2,550 full grade sets,
  4,340 ties and 810 diagonal kernel entries.

* [CAPTURE](CAPTURE.md) gives an arrival law at the countable
  exceptional set of [MAXIMUM](MAXIMUM.md). From any positive
  integer a a fair affine walk enters the orbit of $-1$ in
  finite mean time of order $\log(2+a)$. For uniform seeds
  in $[M,2M)$ the ratio $(\log M)/(\nu H)$ of nominal date
  to actual first arrival tends to the beta law with parameters
  $3/2,1/2$. Here $\nu=\log2-\tfrac12\log3$. In particular
  the pointwise geometric iterates of the canonical trit
  density are eventually infinite at every positive integer.
  The proof uses [FUSION](../probe/FUSION.md), common supports,
  progression estimates, and a count of all classes at a given
  grade. [Tests](check_capture.py) check 8,176 paths,
  200 first arrivals and 2,300 fixed-grade class sets.

* [INTERIOR](INTERIOR.md) upgrades the posterior theorem to
  all grades except two boundary strips of power-smaller width.
  Every inner grade at a typical endpoint occurs from every
  integer seed of absolute size at most
  $\exp(n^{1/2-\eta})$, simultaneously. The intersection of
  all these supports of exact denominator $2^n$ has the same
  leading size as their union. The sampled grade occurs from
  every seed of magnitude at most V with probability tending
  to one exactly when $\log V=o(\sqrt n)$. The upper endpoint of the
  limiting grade range also determines the limiting logarithmic
  height of the trit spike in MAXIMUM along a fair raw or
  geometric walk. The proof uses the class count in CAPTURE
  and the uniform tie estimate in FUSION.
  [Tests](check_interior.py) check 3,984 weights,
  2,888 monotone increments, 125 order comparisons and
  2,046 threshold prefixes.

* [TRANSITION](TRANSITION.md) determines the order of the
  packing maximum with an arbitrary height ceiling M on the
  seeds and polynomially many seeds m. A band of binomial
  grades gives the answer at every M, including the
  intermediate $\log\log n$ scale in the transition. The lower
  bound is attained in expectation by independent uniform seeds
  in an explicit interval. [Tests](check_transition.py) check
  750 band thresholds and 660 exact convolutions.

* [BANDS](BANDS.md) gives the Fourier energy at every logarithmic
  frequency scale of arbitrary bounded grade functions,
  keeping the cross terms through a signed comparison of two
  binomial bridges. The centered energy in any arc of critical
  width has a power saving. Consequently any fixed square-integrable
  test decorrelates from the grade at a typical translation in
  an interval of critical length. This strengthens the beta
  arrival law of CAPTURE to conditional convergence given the
  seed, in probability over the seeds. The proof uses FUSION
  and the one-sided interval estimate.
  [Tests](check_bands.py) check 10,812 off-diagonal pairs
  and 153 exact difference forms.

* [CAPACITY](CAPACITY.md) removes the exponent loss from
  the uniform arrival bound of CAPTURE and gives a cubic
  coefficient. For every positive integer a either the
  probability of no arrival by n is asymptotic to a
  positive constant times $n^{-3/2}$ or it beats every
  inverse power. The first alternative holds for a set of
  natural density one with a typical constant determined
  by BANDS. The deterministic bound uses FUSION and
  a repeated comparison of adjacent surviving classes.
  [Tests](check_arrival.py) check 600 cubic moments and
  390 comparisons of ordered classes.

* [SMALL](SMALL.md) resolves the small-class endpoint for the
  physical affine walk of PR 230 MAXWELL. For the number M
  of covering words at a sampled endpoint,
  $\Pr(M\le s)\sim 4(s/\sqrt n)^3/(3\sqrt\pi)$ through
  $s\to\infty$, $s/\sqrt n\to0$. The cubic upper bound
  reaches s equal to one. The critical third reciprocal moment
  $\mathbb E(\sqrt n/M)^3$ is asymptotic to
  $(2/\sqrt\pi)\log n$. The proof selects a random subset
  of labels in CAPACITY. [Tests](check_small.py) check
  1,134 physical classes and 84,240 thinning masks.

* [GAP_CLASSES](GAP_CLASSES.md) gives the same small-class
  law with a fixed number k of geometric gaps and
  normalization $\sqrt{2k}$. This version averages over the
  physical seed. Eligibility of a signed shift depends on
  source bits, and late arrivals into the candidate list
  are controlled by grade tails. [Tests](check_gap_classes.py)
  check 19,944 signed shifts, 6,579 equal-grade comparisons
  and 2,693 eligible fusions.

The open question is whether there can be such moving profiles
at all. Use Python 3.11+ for the finite tests.
