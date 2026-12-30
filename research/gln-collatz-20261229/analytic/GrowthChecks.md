# Checks on joint transfer and growing exponents

**Explore · source-qualified checks.** I reviewed the following
versions in this packet, identifying the exact files by SHA-256.
The scope is the implication from the stated inputs. In
particular I use the supplied character estimates, including
the versions for varying degrees. This check does not derive
the Weil estimate or the moving-degree Weyl and mean-value
bounds.

| File | SHA-256 |
|---|---|
| [Joint](../cutoff/Joint.md) | `77652f80d755da7cabc05541cd8bc625532ca32ac52ebd225e459a32568abca2` |
| [Curves](../cutoff/Curves.md) | `ae18d444f4c77be41ae092ab9171eef52ed8ff570c45dd88f306c2c798521397` |
| [Moving powers](../cutoff/MovingPowers.md) | `84d31616fd6b9e94ee77781216f1808c7fc1333f79853e94595a9b015b502bb8` |
| [Five groups](../cutoff/FiveGroups.md) | `3c704f16bb208423fc67061cb7943fb07f7beb0f13ebad5a267f1ee3810cd870` |
| [Long powers](../cutoff/LongPowers.md) | `b7683d9b5848d2da89a697a31c9bb58c313c73e49d1fdb8b71b908a2d2d58bfd` |

## 1. Joint and the modular curves

At the largest dimension $r\le(\log d)^{2/5}$, the number
of tests across all coordinates is $O_\delta((\log d)^{4/5})$.
The ratio of successive Sparse parameters is at least
$\exp(c_\delta(\log d)^{1/5})$ for large d. This beats the
loss of two inverse powers of $\rho=\delta/(100r)$ in
[Sparse §4](Sparse.md) as well as the $\log d$ supremum
factor and the number of terms. In particular the first
polynomial error is $O_\delta(\exp(-c_\delta d^{1/13}))$
even with the floor in the power of d. The product of
terminal interval tables and all polynomial factors has
log Fourier cost in base N at most
$.12\delta+.05\delta+o(1)$. Only unconditional marginal
estimates enter the replacement. This proves the stated
joint sum norm comparison on the indicated inputs.

For the complete prime-field curve, the maximum additive
bias is $O(p^{-.1})$ by the stated Weil estimate. For the
incomplete interval the same calculation costs at most
$O((\log p)p^{.2+.15-.5})$ with affine independence.
Both fit $\delta=.08$. The change to least **positive**
representatives in Curves §2 is correct including the
zero residue. The moment expansion with repeated degrees
uses only the number of distinct coordinates for each term,
and the adaptive claim is by summation over finite leaves.
It would not justify a choice after reading the base value.

## 2. Moving powers §4

With the notation there, each real coordinate before the
floor has conditional density given its jitter at most
$1/(aX^a)$ by the lower derivative bound in U. Hence the
discrete marginal density relative to uniform costs at most
$4^a/a$. A joint density bound of this size is neither
available nor needed. Given (M5), summing comparison costs
over the binary classes in a single test and using the
supremum estimate is justified since
$\kappa D=o(L^{-1/2})$. For the final vector comparison
$\kappa D^2=o(L^{-1/2})$ as well. There are
$O(D L^{2/3})$ block tests, so exponents spaced as in Joint
give successive ratios at least $\exp(c L^{1/3}/D)$.
This absorbs all polynomial losses in L including the
density factor $O(4^D)$. Thus the correlated reference
does support the ordered replacement and retained-mass
comparison. In §5 one only needs convergence uniform as
the minimum octave tends to infinity. No rate in the
arcsine law is used, and no $o(1)$ total variation claim
for **all** D limiting labels follows from the per-coordinate
coupling alone.

## 3. Five groups

A point to watch in the truncation is the sum over the
unknown integer offsets. With $M_{j+1}=M_j^{1.001}$ the
bound $M_j^\tau/M_{j+1}^\tau$ per offset would **not**
survive this sum. The checked version resolves the issue.

* At nonfinal auxiliary stage ends the length l satisfies
  $l\gg n^{.996}$, so $\chi^l(1+M_j)^\tau=o(1)$
  uniformly. The real branches from zero have bounded
  $\tau$ moment by subadditivity. The sum over the
  $O(M_j)$ offsets therefore costs $O(M_j^{1-1.001\tau})$
  plus the binary errors. The exponent is strictly negative.
* At intermediate dates the weaker bound on the moment
  uses the larger common cap $\exp(n^{.005})$. The union
  over offsets is harmless since
  $\log M_j\le n^{.0045}$. The number of auxiliary stages
  is bounded by $2\log n+1$ using the $.96$ contraction
  and the lower bound for S. The coarse exponent $.0045$
  indeed exceeds $.002+2\log(1.001)$.
* In (G6) the loss $2^{\ell_j}/a_j$ from an arbitrary
  subinterval is absorbed even with the squared supremum,
  since $r\log n=o(\ell_j)$. At positive-time cut states
  the slope error $a_j$ is exponentially small. The
  successor boundary error $1/a_{j+1}$ fits the same
  allowance. The fixed projection uses $\ell_j$ binary
  bits in all, including the last precision bits.
* In (G7) the exact later tests are constant on the
  common partition by both prescribed floors at each
  later block. The number of pieces is bounded by a
  sum over floor changes. Because $5\lambda>1.037$
  the ratio in (G5) gives a strict exponent margin over
  $1.005\ell_j$ from (G6), even with $Kr\log n$ in the
  exponent. There is no independence assumption.
* Squaring a product for transfer needs at most one
  exact block. Its ceiling test for fixed input binary
  residue is an interval condition on the fractional
  part of the prescribed slope times the input. Its
  log Fourier cost and the log cost of all polynomials
  are $O(n^{.997})$, below $n^{.9976}$. In the ten
  ordered groups the exponent gap $.015$ exceeds
  $.004+.008$ for the preceding supremum losses.
  The first replacement exponent $.016$ exceeds $.009$
  for the log count of prescribed vector sequences.

I find the stated implication valid including the height
sum in the version checked. In Long powers, accepting the
stated character bounds, $n^{.9978}$ clears the
$n^{.9976}$ requirement. Even the largest merger error
$D\sqrt\epsilon$ costs at most $n^{-.0004}$ and there
are at most two coordinates per comparison. Pairwise
comparison suffices for the variance estimate (L6).
There is no implication for every outcome-dependent set
of exponents.

## 4. The full power vector with two jitters

I checked [Vector powers](../cutoff/VectorPowers.md) at
SHA-256
906cc898ecba9a578514d16e90368a97cf78b31733fcf312e71161a7990382c5.
Accepting (V3) of [Moments](../cutoff/Moments.md) for the
first comparison, I find the two comparisons and the grouped
argument consistent.

* In (V6) the first bound uses the three ranges of (M5).
  On any large frequency it suffices to apply the interval
  sum in **one** coordinate conditionally on the common
  base. The other factors have modulus at most one. In
  the small-frequency cases (V3) allows the entire D-term
  polynomial and the floor and derivative losses already
  include D.
* For Y versus Z, at high frequency use length at least
  $X^{1-\epsilon}$ for both conditional intervals. At
  small frequencies the rounding cost is
  $O(D2^{-n^{.995}/2})$. Below the stated threshold in
  $T_0$ either jitter costs at most
  $O(D2^D T_0\,2^{-n^{.995}})$ in phase. Above it the
  rescaled first derivative in (M4) has a coefficient
  of modulus at least one for **every** fixed set of
  jitter multipliers in $[1,2]$. The interpolation
  sublevel loss $2^{-n^{.995}/(512 D)}$ and the
  good-interval integral bound both clear $2^{-n^{.9945}}$
  with room for constants.
* The new lengths $n^{.994}(1+o(1))$ are eventually
  $o(\kappa d_a)$ on all arms, so the grade and endpoint
  bounds used in Five groups apply. For Z the conditional
  length times prescribed slope is at least
  $2^{.07n^{.996}}$. Rounding can use the upper density
  $1/L_a$ on an enclosing integer interval of length
  at most $L_a+2$. The conditional arm bounds multiply
  with negligible rounding error and a negligible sum
  of the boundary costs. No such conditional claim is
  needed on Y or W.
* In the comparison of squared products with one exact
  block the log Fourier cost $O(n^{.994})$ clears
  $n^{.9945}$. The group error exponent starts at
  $.030-.014=.016>.0116$, and the gap $.024$ exceeds
  $.014+.0066$. The terminal log cost $O(n^{.9966})$
  is covered only by the first part of (V6), as used.
  Finally the leading merger loss is at most
  $D^2\sqrt\epsilon\le n^{-.0001}$.

This argument does not assume conditional independence of the
true power vector and does not claim a total variation rate
to the limiting iid label law.

## 5. Hidden prefix

I also checked [Hidden](../cutoff/Hidden.md) at SHA-256
`bb1b0ee6d6c1edbbb805ee95dc1034dd379f9df685d53bdf03d8a08c5f23d537`
against
Prefixes §2, Moments §2 and Vector powers §§2–4.
I found no additional gap in the use of (H2).

* The two prefix functions agree under $V=\lfloor U\rfloor$
  because all boundaries are integral. The largest-frequency
  case gets cancellation on the Y side from an interval
  of length at least $X^2/X=X$. The restriction to exponents
  at least two is important here and again after differencing.
* The loss from each of the two outer ends and the internal
  prefix boundaries together is $O(J/H)$ before squaring.
  The weight then disappears by Cauchy–Schwarz. At each
  maximizing a, the term at degree $a-1$ from a higher
  power l is bounded after scaling by
  $2^D T(l-a+1)(J/X)^{l-a}|j-k|/X$. Thus the displayed
  lower bound survives all higher powers, even with ties
  among the maximizers. Since $|j-k|>2^{2B}$ the leading
  term is at least $2\cdot2^B$ before this loss.
* The new log coefficient cost $3BD+O(D+\log D)$ is
  $o(n^{.99875})$, leaving the needed margin at $B/2$.
  With $\epsilon'=B/n$ the bound in the last display of
  Moments §2 before the concluding discussion saves
  $\gg B/(D^2\log n)$ in the log. Its power $.99775$
  exceeds $.9975$ with room for the logarithm and the
  square root. On the real side the normalized derivative
  exceeds $2^{-B/2}$ off the discarded pieces, giving
  $2^{-3B/2}$ in the actual variable by the threshold
  on T. The log cell length b dominates $3B$.
* The prefix weight is needed on the final rectangles
  only. Cauchy–Schwarz on the intermediate squared products
  continues to use the unconditional bounds. The two
  comparison margins there and at the final table remain
  positive. Shift removal costs
  $D^2\sqrt\epsilon\le n^{.0006-.000625}$ to leading
  order. The log-frequency fraction in (M6) tends to zero
  uniformly only after restricting to growing exponents,
  as required for the iid conclusion.
