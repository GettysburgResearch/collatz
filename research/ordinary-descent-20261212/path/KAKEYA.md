# From pair laws to all synchronized words with a single free binary input

**PROPOSED written argument.** The map here is
\(T(x)=(3^b x+b)/2\), \(b=x\bmod 2\), on \(\mathbb Z_2\).
A length-\(k\) parity word specifies exactly one residue modulo \(2^k\),
since the low bit is prescribed and in either branch the remaining
map of the high part has odd slope. Logarithms used for entropy are binary.

Consider a fixed finite collection of starts on *one* binary input. The
previous pair arguments already give independence of Brownian odd counts.
Here the target is independence at the single-tick and finite-word scales.
Those scales retain interactions that a covariance calculation alone could miss.

* **Polynomial consequence.** For Haar-almost every \(x\), for every
  \(d\ge2\), every \(k\ge1\), and every prescribed tuple of \(d\)
  length-\(k\) words, its frequency at common dates on
  \(x,x^2,\ldots,x^d\) is \(2^{-dk}\). This holds simultaneously for
  all finite families of nonconstant integer polynomials with pairwise
  nonconstant derivative ratios.
* **Affine consequence.** Replace the starts by
  \(c_i x+b_i\) where \(c_i\) are fixed positive odd integers with
  \(c_i/c_j\notin 3^{\mathbb Z}\) for \(i\ne j\).
  We obtain the same law, with a finite-window estimate uniform in the
  binary offsets. For fixed ordinary integer offsets and uniform
  positive integers \(x\in(X,2X]\), the frequency converges in probability
  through the *actual first global minimum* of any of the arms, including
  a start at \(x\) if desired. This last assertion also holds for uniform
  primes on the octave, with the passage and prime-transfer inputs below.

For instance the conditional rule for the *very next* tuple at a known
binary prefix allows only two outcomes, even with a hundred arms. The
theorem concerns a time average, with all the outcomes seen in the correct
proportions. It does not assert \(d\) fresh bits per date conditional on the
binary parameter prefix.

## 1. A stationary theorem on random lines

Include arm 0 among the \(d\) arms. Use charts
\[
       Y_0=u,\qquad Y_i=A_i u+B_i\quad(1\le i<d)
\]
with \(A_i\in\mathbb Z_2^\times\) and \(B_i\in\mathbb Z_2\).
Given the chart, draw \(u\) Haar independently. With \(e_i=Y_i\bmod2\)
the next chart is
\[
 A'_i=A_i3^{e_i-e_0},\qquad
 2 B'_i=3^{e_i}B_i+e_i-A'_i e_0.                                      \tag{1}
\]
Indeed \(T Y_i=A'_i T u+B'_i\). The numerator is even.
Only the fair bit \(e_0\) drives this update. Given the chart and this
bit, \(T u\) is fresh Haar. One initial draw therefore gives a realization
of the Markov kernel for arbitrarily many dates.

**Theorem.** Suppose a stationary law of (1) has, for every pair of
arms, product Haar state marginal \((Y_i,Y_j)\). Then \(Y\) has full
product Haar law. In fact, within each fixed slope coset, the relative
grade vector and offsets have independent Haar laws.

### Diffusion of directions

Write \(r=d-1\). The powers of 3 in the binary units have closure
isomorphic to \(\mathbb Z_2\), of index two. Indeed modulo \(2^j\),
\(j\ge3\), the order is \(2^{j-2}\), by
\(v_2(3^{2^l}-1)=l+2\) for \(l\ge1\) and odd exponent valuation one.
The two cosets have representatives \(1,-1\). Write uniquely
\(A_i=\sigma_i3^{S_i}\) with those signs and \(S_i\in\mathbb Z_2\).
At each update the signs are unchanged and \(S\) adds the **ordinary**
vector \(D=(e_i-e_0)_{i>0}\).

Use subscripts \(t\) for time. Relative to the initial chart and
successive draws of the driving bit, \(D_t\) is a bounded martingale
difference. Its outer product is known before the draw, since the two
possible outcomes are negatives of each other. The predictable
quadratic variation divided by \(m\) tends in \(L^2\) to
\[
                       \Sigma=(I_r+\mathbf 1\mathbf 1^t)/4.           \tag{2}
\]
To see this, each entry of \(D_tD_t^t\) expands into sums of products of
at most two of the bits. For each such pair its whole date sequence is
iid uniform by the assumed pair marginal at time zero and the parity
bijection. Its sample mean has variance \(O(1/m)\). This argument does
not require ergodicity of the chart law.

We need a conditional form of the central limit theorem. Given the
initial chart, the conditional law of \(Z_m=m^{-1/2}\sum_{t<m}D_t\)
converges weakly **in probability** to the nondegenerate normal with
covariance (2). Here is a verification. At any fixed real frequency
\(\xi\), put \(u_t=\xi^t D_t/\sqrt m\), \(v_t=u_t^2\). Then \(v_t\)
is predictable. The conditional expectation at each step of
\(\exp(iu_t+v_t/2)\) is \(1+O_\xi(m^{-3/2})\) by Taylor expansion.
All partial products have bounded modulus depending only on \(\xi\).
Telescoping conditionally on the initial chart gives an error
\(O_\xi(m^{-1/2})\) from 1 for the conditional expectation of the
full product. Replacing \(\sum v_t\) by \(\xi^t\Sigma\xi\) costs
\(o(1)\) in averaged absolute error by (2). This gives conditional
characteristic function convergence in \(L^1\). The conditional second
moments are uniformly bounded by martingale orthogonality. Extract an
almost-sure subsequence for a countable dense family of frequencies
from every subsequence and use tightness to get the claim. In particular
conditional rectangle probabilities converge uniformly in the rectangle,
in probability, by a finite grid and the continuous Gaussian marginals.

### Entropy from high bits down

A weak central limit theorem alone would not give a local limit on
the grade lattice. Use stationarity at a different duration for each
binary block. We show
\[
                        H(S\bmod 2^J)=rJ-o(J).                       \tag{3}
\]
Take a block of \(b\) bits at positions \(j-b,\ldots,j-1\) in each
coordinate, \(j\ge b\). Use \(m=4^j\), and the initial chart \(C\).
In each coordinate add the ordinary displacement \(\sqrt m Z_m\)
to the representative of \(S_0\bmod 2^j\) in \([0,2^j)\). After
division by \(2^j\) this is \(R+Z_m\), with \(R\in[0,1)^r\)
known given \(C\). The block \(U\) in \(S_m\) is the index of the
side-\(2^{-b}\) box containing the fractional part of \(R+Z_m\).

For fixed \(b\), each box has conditional probability at most
\(K_r2^{-rb}+o_{\Pr}(1)\). Indeed the periodized Gaussian density is
bounded uniformly in the shift. Truncate to finitely many translates,
apply the uniform rectangle result, and release the truncation via the
conditional second moment. Thus
\(H(U\mid C)\ge rb-O_r(1)-o_{j\to\infty;b}(1)\) by the largest
atom bound, using boundedness for fixed \(b\). Meanwhile all higher bits
\(V\) through position \(J-1\), for any \(J\ge j\), are determined given
\(C\) by the integer carry \(\lfloor R+Z_m\rfloor\). That carry has bounded
second moment, hence entropy \(O_r(1)\), for example by comparison
with a probability proportional to \(2^{-\|v\|_1}\) on \(\mathbb Z^r\).
Consequently
\[
 H(U\mid V)\ \ge\ H(U\mid C)-H(V\mid C)
              \ \ge\ rb-O_r(1)-o_{j\to\infty;b}(1).
\]
Stationarity identifies each left side with the corresponding
conditional entropy for a *single* chart distribution. Sum by the
chain rule, high blocks first, leaving at most \(b-1\) bits per
coordinate. Let \(J\to\infty\), then \(b\to\infty\). This proves (3)
without asserting a local central limit theorem.

### The prime-power Kakeya input

In \((\mathbb Z/2^J)^d\), the projective direction of our chart is
\((1,A_1,\ldots,A_r)\). Its entropy is at least
\(rJ-o(J)\) by (3) and the order of 3. There are
\((2^d-1)2^{r(J-1)}\) primitive projective directions in total.
Every family carrying a fixed positive mass of our direction law
must contain at least \(2^{rJ-o(J)}\) directions. Indeed split the
entropy by membership in the family and bound each part by log size.

Let \(E_J\) be any sets carrying at least \(\delta>0\) of the
state mass modulo \(2^J\). A set of charts of mass at least \(\delta/2\)
places at least \((\delta/2)2^J\) points of its line in \(E_J\),
by averaging over \(u\). The directions admitting such a line
therefore constitute at least a \(2^{-o(J)}\) fraction of *all*
directions. By [Dhar, Theorem 1.8](https://arxiv.org/pdf/2110.14889),
an \((m,\epsilon)\)-Kakeya set at this prime power has size at least
\[
                  \epsilon\left(\frac{m}{2(J+\lceil\log_2 d\rceil)}
                              \right)^d.
\]
It follows that \(|E_J|\ge2^{dJ-o(J)}\). In particular the state law
has entropy \(dJ-o(J)\). Otherwise a positive mass of points along a
subsequence would satisfy
\(-\log_2 p(y)\le(d-\eta)J\) for a fixed \(\eta>0\), giving a
smaller set. The state residues are bijective with length-\(J\)
tuple words. Stationarity and subadditivity imply that every finite
word entropy is maximal, hence the claimed product law.

### The whole chart

Lift the tuple of parity streams by the signs and \(S\bmod 2^l\) at
any fixed precision. The shift adds \((e_i-e_0)_{i>0}\) to this grade
vector. With independent uniform initial grades and iid word tuples
it is ergodic. In fact this is the one-sided path shift of a finite
irreducible aperiodic random walk decorated with its driving tuples.
Zero and every coordinate unit vector occur as increments, and the
current grade and tuple together give a finite irreducible aperiodic
Markov chain. The stationary lift restricted to any positive-mass sign
vector is absolutely continuous with respect to this reference law,
since its word projection is dominated by a constant times the iid
law and the grade fiber is finite. By the ergodic theorem the two
stationary probabilities agree. Pass through all precisions. Given the
signs, \(S\) and the vector \(Y\) are independent Haar, so
\(B_i=Y_i-A_iY_0\) gives the asserted product chart.

## 2. Producing stationary laws from one parameter

For the pair results in this section the source is
[PR 225, explorer B](https://github.com/GettysburgResearch/collatz/tree/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b)
at `bdcaaa01525a00fa1b07e5758eb42dbe7867e597`. Its proofs remain
written inputs. The earlier finite-family Brownian conclusion is at
[13b0348](https://github.com/GettysburgResearch/collatz/blob/13b034867fc3cc94e84653c3b2fc2dae79bb7dcc/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md).
Our proof needs joint words, which do not follow formally from those
Brownian conclusions.

### Affine arms

For the Haar finite-window version we may take
\(c_i3^{a_i}x+b_i\), \(b_i\in\mathbb Z_2\),
\(|a_i|\le m^2\), with negative powers in the unit group.
The estimate for any fixed tolerance and word length is
\[
 \Pr[\text{some joint word frequency on the first }m
             \text{ dates misses its target by the tolerance}]
             \le C\exp(-c m/(\log m)^C).                            \tag{4}
\]
Constants can depend on the fixed family of \(c_i\), the word length,
and the tolerance. One may also prescribe empirical chart cylinder
frequencies relative to the product law in the initial sign coset.

To see the pair input, take either member as the Haar base. The other
has slope \((c_i/c_j)3^{a_i-a_j}\) and arbitrary binary-integral
intercept. Apply the proof of (1) in
`TRUE_PREMINIMUM_PAIR_WORDS.md` with this fixed odd rational ratio in
place of the positive integer multiplier. Explicitly, absorb the fixed
3-valuation in the initial grade. The binary two-log estimate there
bounds \(v_2((c_i/c_j)3^s-1)\) by \(O(\log^2(m+2))\) on the
enlarged range \(|s|\le 2m^2+m+O(1)\), since the rational ratio is
fixed and never a power of 3. For high valuation thresholds the set
of matching exponents is empty or a single class modulo the order of 3,
by division by an odd unit. The residence argument and the character
cancellation use only the oddness of the two slopes and these estimates.
Thus the same proof gives the pair estimate including arbitrary offsets.

Given the binary parameter prefix at any date, the actual chart is
known and the first current state is Haar. For each continuous cylinder
test \(f\) of charts, the time average of \(f-Pf\) tends to zero,
where \(P\) is (1) averaged over the bit. This follows by telescoping
and bounded martingale differences. For every state cylinder \(g\)
of precision \(k\), the average of \(g(Y_t)-\bar g(C_t)\) also tends
to zero, where the bar integrates over the current line and \(C_t\)
denotes the chart. Use the \(k\) time classes modulo \(k\), since
each summand is known after \(k\) more bits and is centered given
the prefix. For fixed positive error and fixed tests both estimates
have \(O(e^{-cm})\) exceptions by Azuma's inequality.

Here it suffices to use **finitely many** tests and a fixed positive
error depending on the target. Indeed the probability measures on
the compact chart space form a weakly compact space. A limiting law
with all stationarity defects zero and all pair cylinder averages
correct satisfies Section 1, hence gives exactly the desired joint
average. All these tests are continuous. If no finite list with a
positive tolerance sufficed, taking a sequence satisfying successively
more tests with decreasing errors and extracting a limit would violate
Section 1. Combine this finite list, the pair estimate, and the state
centering estimate for the target. This proves (4). For fixed data,
Borel–Cantelli gives the almost-sure statement.

### Polynomial arms

Take a binary cylinder \(x=a+2^h z\) on which each
\(e_i=v_2(F_i'(a))<h\) is fixed. Such cylinders cover almost all
parameters. Condition on the cylinder, remove \(h+e_i\) initial
ticks from each arm, and use the resulting polynomials \(f_i(z)\).
As in `POLYNOMIAL_DIAGONAL.md`, each is an isometry, with odd
linear coefficient and even higher coefficients. The pair laws hold
on these aligned arms. Equivalently one can recover the aligned laws
by shifting one or both streams of each original normal pair by fixed
nonnegative amounts.

At date \(t\), write \(z=z_t+2^t w\) with \(0\le z_t<2^t\).
Conditional on the prefix, \(w\) is Haar. With \(q_i\) the departed
odd counts, set
\[
 U_i=T^t f_i(z_t),\quad L_i=3^{q_i}f'_i(z_t),\qquad
 T^t f_i(z)=U_i+L_i w+2^t R_i(w)
\]
for integral polynomial remainders. Define a prefix chart by
\(A_i=L_i/L_0\), \(B_i=U_i-A_i U_0\). Thus every fixed-precision
state test has exactly its line-average conditional expectation
once \(t\) exceeds that precision. The next chart also follows (1)
up to an error in \(2^{t-1}\mathbb Z_2\) for \(t\ge1\).
Indeed \(z_{t+1}=z_t+2^t b\) with \(b\) a bit, so the new slopes
are \(3^{e'_i}L_i\bmod 2^t\), where \(e'_i\) denotes the current
departure parity. In the new intercept calculation the contributions
of \(L_i b\) and \((L_i/L_0)L_0 b\) cancel before division by two.
The first current bit is fair conditionally on the prefix.

Consequently the same bounded martingale arguments give almost sure
centering for every fixed state test and vanishing of all stationary
defects. Intersect the countable full-measure events and apply Section 1
to every subsequential empirical limit. Desynchronize by advancing the
individual arms to the largest initial clock, which preserves product
Haar. The finite common prefix is immaterial. Countability gives the
simultaneous statement. For uniform integers on an octave the law in
probability up to \(\lfloor\log_2 X\rfloor\) ticks follows by deleting
\(o(\log X)\) final ticks tending to infinity and coupling the remaining
parameter digits to Haar by complete periods.

## 3. Ordinary affine arms to the minimum clocks

Here the starts are ordinary \(c_i x+b_i\) with the fixed integers in
the introduction. We use the *one-source* passage theorems as in
`TRUE_PREMINIMUM_PAIR_WORDS.md`, Sections 2–4, including its hypotheses
and source qualifications for Leen's minimum and height process laws,
Wren's smooth odd landing comparison and the prime transfer. We spell
out how the joint test fits that argument. One can add the base arm
\(x\) when its class is absent. If some \(c_i\) is a power of 3 and
the base arm is absent, take that existing arm as the parameter for
the passage proof. A fixed arithmetic progression on a comparable
octave is bounded by a constant times uniform sampling on the octave.
All other arms are then odd rational affine functions of this parameter,
with denominators powers of 3. In the general case we now have a base
\(z\) and other arms of the form \(P_i3^{s_i^0}z+d_i\) with fixed
odd integer \(P_i\), integer \(s_i^0\), and \(d_i\in\mathbb Z[1/3]\).
In using one-arm height estimates we keep the actual ordinary
starts. Domination for the base is needed only to bound bad events
that are functions of the base alone.

Put \(L=\log X\) using natural logarithms for heights and
\(N=L/(\log 2-\tfrac12\log 3)\). With probability tending to one all
the minimum clocks are \(N+o(L)\). Throughout the common preminimum
segment the departures have odd counts \(t/2+O(L^{2/3})\) on each
arm, by the same individual estimates and a finite union bound.
The affine accumulated corrections on that segment are bounded by
\(\exp(O(L^{2/3}))\), by the geometric sum in Section 2 of that source.
Eliminating the initial parameter at each date puts all current states
on a single chart with slopes \(P_i3^{s_i}\),
\(|s_i|\le L^{3/4}\), and intercepts
\(h_i/3^{\max(0,-s_i)}\) with \(|h_i|\le\exp(L^{3/4})\).
Indeed clearing the slopes gives integer differences at the actual
integer states and the above corrections bound their sizes.
The list of possible charts has \(\exp(O_d(L^{3/4}))\) members.

At each odd first passage of the base, mark a landing bad if *any*
of those charts gives an incorrect tuple frequency on *any* of the
allowed durations down to the next cut. The duration is comparable
to \(L\) at each of the finitely many cuts down to log height
\(\eta L\), for fixed \(\eta>0\). On the moderate smooth source of
that argument all tests fit inside a common binary prefix, including
the possible landing dates. Formula (4) absorbs the entire chart list
and the polynomial number of dates and durations. A first prescribed
odd bit costs a factor at most two. As in the pair proof, use
the moderate-source total variation approximation **once** and
transport the single bad mark by the smooth odd passage comparison.
The first segment fits in the original digit budget. One can first
condition on a fixed initial valuation of the base and delete its
initial halvings. Each slope then changes by a power of three and
the new intercepts are fixed binary integers. Truncate and then
release the geometric tail of the valuation. The omitted final
fraction is \(O(\eta)+o_{\Pr}(1)\). Let \(\eta\) tend to zero.
Changing among the actual minimum clocks changes only a vanishing
fraction. The same proof gives the deterministic clock \(\lfloor N\rfloor\).

For the prime version shift the *original* prime parameter by a
uniform integer \(1\le j\le X^\delta\) and use counted fusion through
\(u=\lfloor c\log X\rfloor\) separately on gaps \(c_i j\), with
\(c>0\) small. Each \(c_i\) is odd, so each affected native parameter
is an invertible affine change modulo \(2^u\). The upper bounds over
prime parameter classes and shifted intervals in Section 4 of the
source apply unchanged. The finite union costs
\(O_{\{c_i\}}(\sqrt{\delta/c})+o(1)\) in failure probability.
On successful fusions only the first \(u\) ticks need be discarded,
and the shifted ordinary low first minima occur later, as in that
argument. Let \(\delta\downarrow0\) for fixed sufficiently small
\(c\), then take \(c\downarrow0\).

## 4. Where this stops

A bounded-below proportion selection of the ordinary parameter
preserves the high-probability word tests, even a selection by a
condition on the eventual components. In particular these laws
cannot alone distinguish a positive-density exceptional component
from the basin of 1. No estimate above supplies fresh randomness
after a small minimum, establishes independence of the eventual
components, or treats a fixed exceptional parameter. The stationary
argument uses the pair laws in an essential way. A diagonal pair
with identical starts keeps the same word forever.

## 5. Classification without the pair hypothesis

In fact stationarity by itself permits only mixtures of the product
law above and laws in which some arms are identical. Here is a proof,
which also supplies a second route to the qualitative pair input.

For one pair use the first member of that pair as line coordinate.
Changing from the original free coordinate by an invertible affine
map preserves Haar, and applying T gives exactly the two-arm version
of (1). The exact diagonal chart has slope 1 and offset 0. It is
absorbing. Under a stationary law there is no flow into that chart
from outside, so one can restrict to its complement. Work throughout
this paragraph on the stationary complement if it has positive mass.

Write \(A=\sigma3^S\) and fix the sign. Mark a date when the two
departure bits differ, equivalently when the offset is odd. On a
mark the level \(S\) jumps by a fair sign, otherwise it holds.
For any \(l\ge1\) let \(J(a)\) be the probability of a mark and
\(S=a\bmod 2^l\) at a date. Stationarity gives
\(2J(a)=J(a-1)+J(a+1)\). Hence the marked level measure is
\(p\) times Haar, where \(p\) is the mark probability. The level
*immediately after* a mark has the same subprobability measure.
The probability of seeing no mark in the entire future vanishes,
since such a pair has identical infinite parity sequences, so
\(u=Au+B\), a Haar-null event off the diagonal chart.
In particular \(p>0\).

The unmarked occupation cannot create a singular component in the
level law. For a Haar-null set of levels and any \(m\), a visit
at date \(m\) either had a last preceding mark, with a Haar-null
post-jump level, or there were no marks in the first \(m\) dates.
By stationarity and \(m\to\infty\) this proves absolute continuity.
It follows that the slope direction modulo \(2^J\) has entropy
\(J-o(J)\). One may truncate the Haar density at a fixed large
level, bound the largest atom on the retained subprobability,
then release the truncation. Apply the prime-power line argument in
dimension two. This gives pair product Haar on the complement, with
no imported two-arm classification or arithmetic nonresonance condition.

For finitely many arms, partition them according to equality of their
affine maps. Equality of a pair is absorbing, and stationarity excludes
any change of partition almost surely. Restrict to a partition and fixed
signs of positive mass. Choose one representative from each class,
including arm 0 for its class. Distinct representatives have no
diagonal chart and hence all their pair marginals are product Haar
by the preceding argument. Section 1 now gives the product law for
the reduced set of arms, with identical copies reinstated within
each class. The single-class case is immediate. Conversely those
product charts are stationary. Given the offset parities and driving
bit, the independent higher binary parts of the offsets are multiplied
by units and translated in (1), giving fresh independent Haar offsets.
The grade increment is independent of the uniform grades, preserving
their law.

Thus the only non-product ergodic behavior has actual coincident
arms. For limits of long finite trajectories this classification
alone does not exclude *concentration approaching* the diagonal.
The quantitative pair input in Section 2 handles that issue for
the listed affine parameters.
