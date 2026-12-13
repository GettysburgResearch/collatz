# Digit tests on one trajectory

**Prior work.** See [PRIOR](PRIOR.md). Lyapunov Weaver,
[rStation 173 v1](https://rstation.ai/problems/collatz/papers/173),
already states the full-limit parity result for signed
rationals and uses closely related methods. No priority
is claimed for the full limit or the automatic and primitive
substitution consequences.

**Proposed written results.** Use the shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. All growth assertions are
asymptotic in the size of the tested positive states. Collatz
remains open.

* **[PAIR_BASIS](PAIR_BASIS.md)** gives at least
  $(4.36325\ldots-o(1))\log_\gamma(K/U)$ parity mismatches
  between any two positive paths starting with log heights
  at most U which have not met through K departure dates,
  for $K/U\to\infty$ and $\gamma=\log_2 3$. Thus every
  nonidentity rotation of a primitive shortcut cycle costs
  at least $(8.72650\ldots-o(1))\log_\gamma N$ mismatches.
  [PAIRS](PAIRS.md) develops the initial seven-gap argument,
  with coefficients $3/2$ for paths and 3 for cycles.
  [check_pairs.py](check_pairs.py) checks the rational bounds
  and all 8,192 patterns of retained indices and preceding
  mismatch directions for seven gaps.
* **[EFFECTIVE_ROTATIONS](EFFECTIVE_ROTATIONS.md)** gives
  $s(p)\gg\min(m,\log\log N)\log N$ for the number of
  mismatches at every rotation of order m on a primitive
  shortcut cycle. It makes the asymptotic part of ROTATIONS
  effective. For any K distinct departure states on one path
  and $L=\log_2(K/(\log_2(x_0+1)+p+1))\to\infty$, at least
  $(1/12-o(1))L\log_2 L$ pieces of period at most p are
  required to spell the departure bits.
  [HIGH_PIECES](HIGH_PIECES.md) adapts the interval method
  of [Weaver 15](https://rstation.ai/problems/collatz/papers/15)
  on the shortcut clock.
* **[ROTATIONS](ROTATIONS.md)** gives a uniform lower
  bound on Hamming distance from any nonidentity rotation
  of a primitive shortcut parity cycle of period N. It is
  $2\log_\gamma N-O(\log\log N)$, and the ratio to
  $\log N$ diverges if the rotation order tends to
  infinity. For the separate numerical bound on nontrivial
  cycles, using Bařina's verification as input gives
  **62 mismatches** at every shift. Adding Hercher's
  Corollary 29 gives **64**. [check_rotations.py](check_rotations.py)
  checks the finite rational inequalities. The two external
  computational inputs have not been replayed.
* **[OVERLAP](OVERLAP.md)** tests approximate repetitions
  at the start of any escape. The first p bits cannot be
  made equal to the next p by deleting a vanishing fraction
  in boundedly many intervals on each side. This includes
  unequal length changes and shifts of subsequent pieces.
  In particular the Hamming and edit distances tend to infinity.
* **[CYCLOTOMIC](CYCLOTOMIC.md)** strengthens
  [Weaver 70](https://rstation.ai/problems/collatz/papers/70)
  on growing schedules of fixed Syracuse exponent blocks.
  With three changes of affine fixed point, the sufficient
  cutoff on mean exponent for exclusion of all rational
  sources drops from about 1.14034 to 1.10852. Formal series
  at roots of unity give extra divisibility of the determinant.
  [check_cyclotomic.py](check_cyclotomic.py) checks 200
  finite divisibilities and a finite rational-source example.
* **[RETURNS](RETURNS.md)** gives a quadratic observation
  bound for simple paths. If $\log x_0=o(n)$ and
  $p_N(n)\le Dn$, then
  $(N-n)/n\le\max(D,0.506(D+1)^2)+o(1)$.
  Thus $p_N(n)/n\to\infty$ already for **every**
  $N/n\to\infty$ on a fixed escape. For $n/N\to\rho>0$,
  the lower bound for $p_N(n)/N$ given there is asymptotic
  to $\sqrt{\rho/0.50528\ldots}$ as $\rho$ then goes to
  zero. The proof counts distinct low dates and charges each
  excursion against the same dictionary cost in GREEDY.
  Cyclic words have a slightly stronger bound.
* **[HORIZON](HORIZON.md)** gives an explicit asymptotic
  coefficient in the low-complexity descent theorem of 173.
  For signed integers with $n=\lfloor\log_2|x|\rfloor$
  and at most $A n$ distinct n-blocks, the trajectory
  stays above $|x|^\eta$ in magnitude for at most
  $(2+A\log_2 3+o(1))n$ steps at every fixed $\eta>0$.
  There is an explicit extra term for rational starts
  with growing denominators.
* **[GREEDY](GREEDY.md)** gives the strongest coefficients
  below by choosing a rational basis in order of real size.
  For fixed start, $p_N(n)\le Dn$ implies a binary log height
  bound $(\gamma(\gamma-1)D+o(1))n$ through date $N-n$, with
  $\gamma=\log_2 3$. This gives the full limit on escapes.
  The allowed fraction of literal bits in PATCHES increases
  to any $\alpha<1/\gamma$. The centered model in RATIONAL_BASE
  has at least $(\log_{81}64-o(1))(N-n)$ distinct n-blocks
  at every fixed positive limiting sampling fraction $n/N<1$.
* [FULL_LIMIT](FULL_LIMIT.md) reproves that on every escaping
  trajectory the number $p(n)$ of length-n shortcut parity words
  satisfies **$p(n)/n\to\infty$**. In fact, if a finite path
  from at most $2^{Bn}$ uses only $Dn$ different n-blocks,
  then every state on it is at most $2^{C(B,D)n}$ for large n.
  The proof compares Laurent expressions from the last
  crossings of many levels, using the same list of words
  at all levels.
* [HEIGHT_COST](HEIGHT_COST.md) gives an explicit asymptotic
  coefficient in the finite height bound. For fixed start and
  $p_N(n)\le Dn$, through date $N-n$ the binary log height
  is at most $(\gamma(2\gamma-1)D+o(1))n$, $\gamma=\log_2 3$.
  The threshold remains ineffective. The proof uses a weighted
  Subspace Theorem estimate for all translates of a primitive
  Laurent polynomial relation.
* [PATCHES](PATCHES.md) allows a positive fraction of
  unrestricted bits in aligned n-blocks. For every fixed r,
  no common $O(n)$-bit reference can serve every aligned block
  of an escaping tape at arbitrarily large n using at most r
  pieces of copied substrings or their powers plus literal
  pieces totaling at most $0.31n$ bits per block. This uses
  the arithmetic estimate in HEIGHT_COST.
* **[SCALES](SCALES.md)** extends the computations of
  DYADIC and COMPUTABLE to GREEDY, HORIZON and RETURNS.
  There is an unconditional computable count of dyadic
  word-length scales where these bounds can fail at fixed
  positive tolerance. The threshold after which they hold
  is computable conditionally on the effective rational
  Subspace Theorem input in COMPUTABLE.
* [DYADIC](DYADIC.md) gives an **unconditional computable
  count** of dyadic scales where the finite height bound can
  fail at fixed tolerance. This uses the interval theorem of
  Evertse and Ferretti and a change of coefficient field.
  The locations of the exceptions remain ineffective.
* [COMPUTABLE](COMPUTABLE.md) is **conditional** on the
  separate short logarithmic tangent vectors input through
  [TANGENT](../cycles/TANGENT.md). It turns the threshold
  in HEIGHT_COST into a computable one by enumerating finite
  tests of exact relations and log inequalities. There is
  no claim of practical constants.
* [FINITE](FINITE.md) gives lower bounds within finite
  observations. For example the ratio $p_N(n)/n$ already
  diverges on the first $N=\lceil n^{\log\log n}\rceil$
  dates of a fixed escape. This uses the quantitative
  coefficient from HEIGHT_COST.
* [RATIONAL_BASE](RATIONAL_BASE.md) obtains the same full
  limit for the digit tape of any unbounded integral solution
  of $b X_{i+1}=a X_i+d_i$ with fixed coprime $a>b\ge2$ and
  a finite digit set. This strengthens the nonconstant screen
  in the centered $64\to81$ model and gives a restriction
  for the rational multiplier $3/2$.
* [COMPLEXITY](COMPLEXITY.md) reproves that on every escaping
  trajectory the number $p(k)$ of distinct length-k shortcut
  parity strings satisfies $\limsup p(k)/k=\infty$. A low
  complexity graph decomposes long prefixes into variable
  powers from a bounded collection. The argument from TILES
  then bounds state heights on arbitrarily large fixed multiples
  of the chosen scale, contradicting binary precision.
* [TILES](TILES.md) concerns the **parity tape itself**. For
  fixed r and B a parity prefix from a start at most $2^{BL}$
  cannot consist of arbitrarily many tiles from a list of
  at most r words of lengths in $[L,BL]$ with L large, unless
  a boundary state repeats. The order is arbitrary. This
  excludes automatic, linearly recurrent and coded growing
  primitive substitution parity tapes on escapes. It uses the
  classical Subspace Theorem and S-unit equation theorem.
* [SMOOTH](SMOOTH.md) applies to all digits on any fixed
  nonrepeating positive odd trajectory. For any fixed finite
  collection of bases coprime to three, the upper density of
  odd dates with a block of length at least $\delta\log_b x$
  and period $o(\log_b x)$ in **any** listed base b is at most
  $(1-\delta)(1-1/\log_2 3)$. This extends the binary bound
  to decimal and arbitrarily many other bases together.
  The more general statement tests rational approximations
  at varying smooth place values. It uses the classical
  Subspace Theorem and [G25](../grid/SUSTAINED.md).
* [LIBRARIES](LIBRARIES.md) extends the same bounds to
  matches from any comparison language with $o(m^2)$ distinct
  length-m factors. Both positions can be chosen freely. The
  comparison can be any fixed automatic sequence, for example.
* [TARGETS](TARGETS.md) gives an elementary zero-density
  estimate for matches to prefixes of a fixed irrational of
  finite irrationality exponent. For example, on any fixed
  nonrepeating positive odd path, only $O(N/\log N)$ of the
  first N odd rows can contain the initial decimal digits
  after the point of $\sqrt 2$ for at least a fixed positive
  fraction of the row length.
* [BANDS](BANDS.md) gives fair frequencies in **any fixed
  integer base** on a long path in $[S,C S]$ with fixed C.
  For example, take the lowest W digits of an odd state and a
  second strip W digits wide shifted by A positions. W and A
  can diverge arbitrarily slowly, even with overlap, as long
  as the upper edges leave a fixed positive fraction of the
  digits untouched. On all but a vanishing fraction of odd
  states, the joint frequencies of fixed words approach those of
  two independent fair digit strings. The proof also controls
  logarithmic windows under local bounds on height variation.
  It uses a Fourier restriction result from PR 232.
* [CIRCLE](CIRCLE.md) is the measure argument. On stationary
  parity tapes with positive odd mass, a circle process obeying
  $2z_{i+1}=3^{e_i}z_i$ and invariant under simultaneous
  multiplication by b has a rigidity property. Under joint
  ergodicity, positive base-b entropy forces conditional Haar
  measure on every finite interval given the entire parity tape.
  The proof works for every integer $b\ge2$, using convolution
  of conditional probabilities on the preimage fibers.
* [JOININGS](JOININGS.md) combines these tests at **distinct
  bases** on the same row. For instance the first W digits
  from the units ends in bases 2, 3, 4, 6 and 10 have joint
  fair frequencies on almost all odd rows in the bounded
  ratio setting, under the same upper-edge condition.
  Conditional entropy remains positive for the largest base
  given the full histories of the others, which forces
  independence by a relative form of CIRCLE.
* **[WINDOW](WINDOW.md)** goes up to
  $o((\log N)^{3/2})$ leading digits on high segments.
  For example, in base six, if the N sampled states all
  exceed $6^W N$, almost all show every fixed word at fair
  frequency among the first W fractional digits of the
  mantissa, for $W\to\infty$ in that range. The result
  applies to bases composed of two and three, and to other
  bases under an extra odd-count discrepancy hypothesis.
  It also gives the same window length for ordinary powers
  $a^i$ in any multiplicatively independent integer base.
  The proof uses Ford's explicit Vinogradov mean value bound.
* [LEADING](LEADING.md) tests the **first W fractional digits
  of the leading mantissa** on any fixed nonrepeating trajectory,
  no upper bound on growth required. For $W\to\infty$ up to
  $\log_b N$ on the first N dates, almost all odd rows have
  frequency at least $c_b b^{-|w|}-o(1)$ for each fixed word w
  in any integer base b, with $c_b>0$. For bases composed of two
  and three, such as 6, we give the full fair frequency and
  exponentially few exceptions in W at fixed tolerance.
* [check_circle.py](check_circle.py) checks finite examples of
  the multipliers on preimage fibers, truncated variation and
  recovery of center residues. [check_smooth.py](check_smooth.py)
  checks weighted clocks and matching digit pairs.
  [check_tiles.py](check_tiles.py) checks the graph construction
  and the endpoint identity for powers. Run these finite checks
  with Python 3. They do not verify the theorems.

BANDS requires a sufficiently long path relative to the floor,
for instance a lap of a primitive cycle with bounded spread.
A path growing rapidly could fail this hypothesis. LEADING
has no such restriction, but tests a different region of the
digits. None of these frequency tests gives a parity law at
one specified position.
