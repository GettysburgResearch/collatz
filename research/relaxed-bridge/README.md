# From relaxed reachability to ordinary Collatz questions

**Explore · PROPOSED.** This packet accompanies [PR 265](https://github.com/GettysburgResearch/collatz/pull/265).
Ordinary Collatz remains **open**. The notes are research proposals
with separate proofs and checks. Earlier branches cited for mathematical
inputs are source-qualified. No review verdict or priority claim is intended.

Use $U(x)=3x+1$ and $D(2x)=x$. Ordinary play requires $U$ at odd
inputs and $D$ at even inputs. Relaxed play also permits $U$ at even
inputs. Count each such use as one **edit**. One slot $U^k D$ means
$k$ multiplications followed by one exact division, in chronological
order. It costs $k+1$ raw operations. A **unit** is an integer prime
to three. The ordinary shortcut and edited alternative are
$$
 T(x)=\begin{cases}x/2&2\mid x,\\(3x+1)/2&2\nmid x,\end{cases}
 \qquad E(x)=9T(x)+2.
$$
They are exactly the legal choices when $0\le k\le3$. On this
alphabet a digit 2 or 3 uses one edit. An odd return skips from
one odd value to the next and can cost many shortcuts.

## Ordinary follow-up

The [ordinary proof guide](critical/README.md) develops
[hindsight edit bounds](critical/Edits.md), an
[experiment separating cycles and escapes](critical/Speeds.md)
and a [signed parity test](critical/Parity.md). It also covers
first-visit statistics at individual dates and critical inverse
counts. These are proposed written results. The additional
finite checks run with `python3 -B critical/review.py`.

## The starting point and the distinction

[Bridge](Bridge.md) compares the Price and Crnjak relaxed proofs,
links their sources, and explains the difference between ordered
and strictly ordered exponents. Both sources give reachability
from each positive start to each positive unit target when edits
are unrestricted. For example, a relaxed path may follow
$2\to7\to22\to11$ in place of the ordinary $2\to1$.
The choice of path is crucial to every forward reachability result
below. The timing and model attribution of social-media reports
are outside the mathematical evidence.

The one-edit, density-one proposal in
[PR 264](https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/One.md)
fixes a target and varies the launch. See also its later
[distance bound](https://github.com/GettysburgResearch/collatz/blob/e0d9f804cae0380c85932a25fd2faaa8a249a008/research/one-even/Length.md).
Our uniform paths may use many edits. Even unrestricted timing
of one edit cannot cover every pair, as $1\to67$ shows in Bridge.

## 1. A route for every pair

For $x,y>0$, $3\nmid y$, put $N=\max(2,x,y)$, $L=\log N$.
The combined proposal gives **one route** with no adjacent edited
slots, raw peak $O(N(1+L)^{36})$, and for large $L$ raw length
$$
              O\!\left(L^2e^{-c\sqrt{\log\log L}}\right)
                         \quad(c>0).
$$
The constants can be extremely large. To produce and replay a
word now, from this directory with Python 3.10+ run

~~~sh
python3 -B grid/spaced.py 27 67 > /tmp/word
python3 -B grid/spaced.py 27 67 --check < /tmp/word
python3 -B grid/check_spaced.py
~~~

[Spaced](grid/Spaced.md) gives the polynomial-time algorithm.
It needs no precomputed tables to **run**. Proof of termination
for all pairs uses the full chain below. Checking a specific word
only needs integer arithmetic. The sample uses 181 raw operations
and eight edits. The regression suite includes a 1,021-bit source
and 1,625-bit target, with 29,657 raw operations, 2,415 separated
edits and a peak of 1,638 bits.

| Step | Argument | Evidence |
|---|---|---|
| Allow just $T,E$ | [Three](grid/Three.md) reduces a prescribed pair of counts to smaller counts by removing a slot from either end. | C++ discovery, Python replay, Lean with one native table decision |
| Require at least one ordinary slot between edits | [Separated](strict/Separated.md) remembers both boundary flags. | C++ and separate Python replay |
| Contract both ends toward 1 | [SeparatedTurns](strict/SeparatedTurns.md) and [SeparatedReverse](strict/SeparatedReverse.md) bound the number of changes to a rational approximation when a word fails to contract. | Finite covers plus arithmetic proof |
| Bound the peak on these same words | [SeparatedBalance](strict/SeparatedBalance.md) splits at a variable fraction and charges the costs of removing either end. | Separate C++ certificate, about 3 GB |
| Save on the quadratic length bound | [Determinant §§1–2](grid/Determinant.md) expresses a large starting integer by a short sum of rationals on a box of clocks. [Grouping](grid/Grouping.md) makes the number of independent clocks drop by half in each round. | Written argument, elementary after the contractions |

The alternative [direct table decoder](grid/Routes.md) and
[balanced option](grid/Low.md) allow adjacent edits. For the
distance argument in this case see [Turns](grid/Turns.md),
[Reverse](grid/Reverse.md), [Clocks](strict/Clocks.md) and
[Balance](grid/Balance.md). [Thin](grid/Thin.md) and
[Distance](grid/Distance.md) are earlier weaker bounds.

### What is sharp

At the multiplier cutoff $0.99999$ these are counts of **residue
classes** resisting all allowed words through the indicated clock.
They do not count ordinary counterexamples.

| Allowed slots | Forward modulo $2^B$, through $B$ divisions | Reverse unit classes modulo $3^{A+1}$, through $A$ inverse multiplications, ending at a unit |
|---|---|---|
| $T,E$ | $\Theta(B^2)$ | $\Theta(A^4)$ |
| $T,E$ without adjacent edits | $\Theta(B^2)$ | $\Theta(A^6)$ |

See [Signed](strict/Signed.md), [Inverse](strict/Inverse.md),
[InverseUpper](strict/InverseUpper.md) and [Sixth](strict/Sixth.md)
for the extra arguments beyond the contraction tests.
[Overshoot](grid/Overshoot.md) forces peak $\Omega(N\log N)$
on explicit families even with unlimited time. Closing the
remaining peak gap and getting worst-case logarithmic length
are open here. [Typical](strict/Typical.md) treats a large
rectangle of starts and targets. [Pressure](strict/Pressure.md),
[Peak](strict/Peak.md) and [Tracking](strict/Tracking.md)
give more restrictions under sparse changes.

## 2. How much would it take to remove edits?

Let $G(x)$ denote ordinary arrival at 1. [Two](eliminate/Two.md)
gives, for each $n>1$, a forward path with at most two edits on
odd departures and at most 55 divisions meeting $T^j(m)$ with
$m\le0.98n$, $j\le30$. This repairs **any hypothetical least
counterexample**, since its smaller $m$ converges. For general
$n$ the path meets the ordinary orbit of $m$ at a possibly
positive date. A repair of $m$ could have used an earlier edit.

[Three delayed edits](eliminate/Three.md) yield an equivalent
ordinary problem on the following two residue classes.
$$
        G(9x+4)\ \Longrightarrow\ G(x)
        \qquad(x>0,\quad x\equiv7,11\bmod12).
$$
This implication is open. [Sharpness](eliminate/Sharpness.md),
[Six](eliminate/Six.md), [AllClocks](eliminate/AllClocks.md)
and [Ghost](eliminate/Ghost.md) distinguish different failures
of a single-edit strategy. [Pareto](eliminate/Pareto.md),
[Weights](eliminate/Weights.md) and [Gap](eliminate/Gap.md)
test ways of replacing size by an ordinary predecessor rank.
The [exceptional-start index](exceptions/README.md) covers
the separate statistical selection results, including the
additional assumptions for actual destinations.

## 3. Results for genuinely ordinary paths

### The forward problem

[Scales](grid/Scales.md) uses the interval theorem of Evertse and
Ferretti. At most $\exp(O_\rho(k+1))$ dyadic lengths $B$ admit
**even one** positive start at most $e^{\rho B}$ with at most
$k$ changes of parity in its first $B$ shortcuts, for fixed
$0<\rho<\log2$. This forces at least order $\log R\log\log R$
changes, with $R=2+n/(1+\log x)$ large, in the first $n$ steps
of every start $x$. [Compression](grid/Compression.md) extends
the argument to arbitrary repeated words on nonrepeating paths.
See also [Patterns](eliminate/Patterns.md) for a different
fixed-window conclusion. The bounds still allow escape.

[Entropy](eliminate/Entropy.md) treats a uniform start in
$[2^b,2^{b+1})$ conditioned to have $j=b/2+O(\sqrt b)$ odd
departures in its first $b$ shortcuts. The next $m$ parities
have Shannon entropy within $O(\log(2+a))$ bits of
$a=\min(m,j\log_2 3)$. This allows dependence between the bits.

[Calibration](eliminate/Calibration.md), [Moment](eliminate/Moment.md)
and [Survival](grid/Survival.md) convert the global obstruction to
a question about one distribution on the ternary integers. Sample
independent gaps with $\Pr(g_i=h)=3\cdot4^{-h}$ for $h\ge1$.
Let $Y_n$ be the positive odd representative below $2\cdot3^n$ of
$$
        \sum_{i=1}^n 3^{i-1}2^{-(g_1+\cdots+g_i)}
                     \pmod {3^n}.
$$
Then $3^n\mathbb E Y_n^{-2}\to0$ exactly when every ordinary
trajectory is eventually periodic. This still allows other cycles.
[SmallRepresentatives](eliminate/SmallRepresentatives.md)
bounds lower moments. Proving the critical decay or controlling
all cycle minima remains open. Survival §4 identifies a
stronger single test that would imply full convergence with
a sharp time coefficient.
[Shadow](grid/Shadow.md) compares the critical moment with the
real sampling law in PR 264 by two power inequalities, also at
finite times.

### The inverse problem

Set $H(a)=a\log a-(a-1)\log(a-1)$ and $H(a_*)=\log3$,
so $a_*=1.64179412\ldots$. The primary analytic proposal is
[OptimalSupply](exceptions/OptimalSupply.md). For every $a>a_*$
and tolerance $\epsilon>0$, every ternary unit target has at
least $\exp(n(H(a)-\log3-\epsilon))$ legal length-$n$ inverse
gap words whose average gap is within $\epsilon$ of $a$, once
$n$ is sufficiently large. It would identify the almost-sure
optimal inverse odd fraction with $1/a_*=0.60908977\ldots$.
The almost-sure upper bound need not apply at a prescribed
integer such as 1.

The proof requiring the closest analytic scrutiny is the
square-integrability assertion for fixed-total block coding in
[Blocks](exceptions/Blocks.md), including
[Errors](exceptions/Errors.md) and [Packing](exceptions/Packing.md).
It adapts a Fourier argument of Cheng, Fang, Ma and Zhang and
uses a Subspace Theorem input. [Returns](exceptions/Returns.md)
gives the needed transition to supplied states. The separate
[Information](exceptions/Information.md) investigation has an
open variance condition for random totals.

Consequences conditional on that analytic argument include

* [Coefficient](exceptions/Coefficient.md) and [Generic](exceptions/Generic.md).
  For every $c<41.67764765\ldots=a_*/(a_*\log2-\log3)$ there are
  polynomially many $w$ in every sufficiently large octave with
  **finite** ordinary first time to 1 greater than $c\log w$
  shortcuts. The starting points are selected and there is no
  effective threshold.
* [Exact](grid/Exact.md), [ExactAdjustment](eliminate/ExactAdjustment.md)
  and [Orders](eliminate/Orders.md). One can prescribe both the
  exact number of odd steps and the exact shortcut first-visit time
  in the stated range, with residue and placement constraints.
  [Mixed](grid/Mixed.md) and [Offsets](grid/Offsets.md) allow
  every modulus $M\le n^\kappa$ for fixed $\kappa<3/2$ where
  $n$ counts odd departures. The residue adjustment by itself
  needs no analytic supply estimate.
* [Spectrum](grid/Spectrum.md), [Local](grid/Local.md) and
  [Moments](grid/Moments.md) give level-set dimensions and
  moment exponents. The $q>1$ input in Moments is a proposal
  from PR 248. [Moderate](exceptions/Moderate.md) and
  [Curvature](exceptions/Curvature.md) compare finite first-visit
  counts with the exponential rates near the fair tilt. The
  sharp slow-side expansion assumes a finite logarithmic bound
  in the specified basin, with the other case treated in
  [Dichotomy](exceptions/Dichotomy.md).
* [Records](exceptions/Records.md) counts starts whose running
  odd count falls far below half the elapsed time. A power saving
  for a joint test with late arrival would imply universal
  logarithmic convergence. The required saving remains open.

## Verification boundaries

From this directory run `python3 -B review.py` for 34 bounded Python
checks. The [runner](review.py) stops on the first failure.
This includes path construction and arithmetic diagnostics.
It omits the large certificate replays and cannot verify the
asymptotic arguments.

From this directory with Lean 4.29.0, Python 3 and a C++17 compiler
on the path, the two Lean replays are

~~~sh
python3 -B grid/verify.py
python3 -B eliminate/lean/verify.py
~~~

The first checks the two-choice theorem, including one native
decision on the large witness. Its universal soundness theorem
and signed grid implication have only the usual Lean axioms.
[The second](eliminate/lean/README.md) uses kernel evaluation
for the two-edit meeting, least-counterexample repair, equivalence
on all odd starts, six-step result and one corner of the rank test.
These formalizations do not cover the separation, distance, peak,
three-edit or analytic arguments. Each finite proof above links
to its own checks and input-generation instructions. Generated
binary tables are not committed.
