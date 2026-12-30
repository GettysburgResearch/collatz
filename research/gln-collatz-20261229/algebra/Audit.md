# Independent checks on several transfer steps

**Explore · SOURCE-QUALIFIED review.** These notes check the
indicated implications in this pass. They take the input results
cited in those files as stated. They give neither a formal
verification nor independent proofs of all the prerequisites.

## Growing degrees

I found no obstruction to [MovingPowers](../cutoff/MovingPowers.md)
in the moving-degree or marginal estimates. Here are the numerical
margins and conditioning details used to check it.

* For discrete oscillation in (M3) the maximizing monomial
  survives the k-th derivative since $u>k-1-\theta$ and lower
  terms give exponents at most $k-1-8\theta$. Coefficients of G
  remain bounded by $\exp(O(D\log(2D)))$. Interpolation on the
  small-value set gives measure at most
  $C D(D+1)^{1/D}X^{-\theta/(16D)}$. Restricting to intervals
  of monotonicity and fixed sign leaves $O(D)$ pieces.
* With $k\ge2$, if $b=\theta/4$ the range $u\ge k-1$
  gives the required derivative bounds, and otherwise
  $u-k+b=-1+\theta/4$. After the step-size loss and the
  discarded small shifts, the lower exponent before floors
  is $-1+(1/4-1/16-1/32)\theta=-1+5\theta/32$.
  The floor loss $2^{-D}$ therefore leaves $-1+\theta/8$.
  The integral representing the derivative of a difference
  stays inside the good interval because all the shifts are
  positive and both extreme translates must lie inside it.
  Iterating the normalized square-root inequality loses at
  most a fixed exponential in D and gives a decay exponent
  $\gg L^{-3/8}/\log L$, larger than $2L^{-1/2}$ eventually.
  For $k=1$ use $u\ge4\theta$ directly.
* Conditional on $v_2(V)=s\le\log_2 n$ and on the shift, the merger
  by the next m steps is measurable on $Z^a\bmod2^m$. Equality
  of **both** counts cancels the unread common affine slope.
  Only marginal density $O(a)$ is required here. A union bound
  over a gives the claimed $D^2\sqrt\epsilon$ loss, since
  $D\log n/\sqrt n=o(\sqrt\epsilon)$.
* Conditional on its jitter, the density of each $Y_a$
  relative to uniform on $[1,N_a]$ is bounded by $4^a/a$ by
  the real power derivative. This gives unconditional upper
  bounds with the same loss on every one-coordinate
  nonnegative error. It would not give such bounds on the
  entire joint law. The replacement order needs only one
  expectation at a time, with other factors controlled in
  supremum norm. For W, (M5) transfers each individual
  binary class and fractional interval. Summing over the
  classes costs $2^{O(\kappa D n)}$, still small compared with
  $X^{L^{-1/2}}$. At the product stage the larger exponent
  is $O(\kappa D^2)=o(L^{-1/2})$. The logarithm of the number
  of products is $n^{1/25+o(1)}$, while the first uniform error
  exponent $\rho^2 s_1$ exceeds $n^{1/13}$ eventually.
* At the label step the low-frequency cutoff has normalized
  log frequency at most $2\epsilon n/(n-1)$ uniformly in
  all octaves used. Weak convergence in the cited Arcsine
  law and no atom at zero suffice. This yields a uniform
  per-coordinate error. No growing-dimensional total
  variation rate against the limiting independent labels
  is inferred from those marginals.

## A power of the bit length

The elementary iteration in [Moments](../cutoff/Moments.md)
also checks out at the stated moving parameters.

* In (V1) a nontrivial block of equal coordinates costs H
  in place of at least $|F|^2\ge H^{3/2}$. This absorbs the
  full inclusion–exclusion cost for the required large H.
  The product of the candidate primes exceeds
  $H^{R/k}=H^{2k^2}$, so one avoids every pair difference
  of each distinct tuple. In (V2) assigning each tuple to one
  prime suffices. The remaining $|F_a|^{2s}$ integral can be
  bounded after imposing the necessary translated congruences.
  For each lift of the prescribed power sums to a common
  modulus $p^k$ the ordered solution count is at most $k!$.
  Indeed the first residue multiset is determined by Newton
  identities and distinct, and its Jacobian determinant is
  a signed product of $k!$ and a Vandermonde unit modulo p.
  Each mod-p solution has at most one lift. The remaining
  power of p is exactly $k^2-\Delta$, nonnegative, and
  $(R+1)k^2=O(k^5)$ leaves the stated margin in the constants.
* For (V3) the four terms after expanding the bound on the
  preimage of a circle interval have exponents at most
  $0,1-15\theta/16,1/2+9\theta/8,1/2+\theta/8$ in X,
  up to constants and the prefactor $Ck$. Each fits the
  claimed $1-\theta/2$. The ranges for the derivative on
  good intervals and the factorial bound are sufficient.
* The multiplier of $2K_{2M}-K_M$ is one even at frequencies
  of absolute value M. The absolute kernel envelope has
  sum of translated suprema $O(M)$ over M intervals,
  since only a bounded number lie in each distance range
  $[j/M,(j+1)/M)$ from the singularity. This gives (V5)
  with all $k$ factors explicit. After Hölder the saving
  $\theta/(6s)$ exceeds $2n^{-.0022}$ by a factor growing
  at least as a positive constant times
  $n^{.0002}/\log n$. The discarded sublevel saving is
  of order $n^{-.0017}$, again sufficient.

## Deadlines and individual bit probes

For [Deadlines (D12)](../cutoff/Deadlines.md) I checked the use
of the shrinking real interval against [PR 237, Tao (1)][tao]
and [Target (4)][target]. The one-step comparisons can be
telescoped over synthetic steps: at each given synthetic history
still active compare stopping the replacement there with taking
one further synthetic step. A fresh uniform interval at the new
height has unrestricted lower-branch integers or class two modulo
three for the upper branch up to endpoint loss. When applying
Tao (1) use the number of integers in the rounded interval, or
take $\lceil(\log_2 H')/4\rceil+1$ dates with real width $H'$.
This avoids a floor ambiguity if rounding crosses a power of
sixteen. All these dates are too early to visit a fixed target.
The error sum is $O_A(anK^{-A})$ by the expectation bound at
the stopping time. Conditional on the synthetic history,
the terminal log width divided by the minimum log scale is
$O(\sqrt\epsilon)$. Hence (M6) applies uniformly. The
unconditional error over U on hits follows by enlarging each
octave to the initial interval in Target (4): there are
$O(a)$ octaves, and each has at most $O(1/a)$ times its
uniform law. The remaining time uncertainty is tight at
scale $\sqrt{K+O(a+1)}=o(\sqrt{an})$, as required. The
Gaussian comparison follows by stopping the centered sum
near deterministic time and using the maximal inequality.

For [Probes (P9)–(P10)](../cutoff/Probes.md), assuming the
cited projection input, the squared replacement estimate
in [FiveGroups (G7)](../cutoff/FiveGroups.md) controls the
$L^2$ norm of every telescope term directly. Its squared
integrand is bounded by the earlier squared polynomial factors
times the one squared difference, after dropping the bounded
exact indicators. Taking the root loses only an absolute factor
in the exponent constant. The step between group exponents
is $.015>.004+.008$ and the first saving power
$.016$ exceeds the sequence count power $.009$.
The sampled-law transfer of this second moment uses at most
one distinct exact indicator, even after squaring. On discarded
paths the exact test remains bounded. Thus the stated norm
approximation suffices for an arbitrary weight of unit
$L^2$ norm, with no uniform bound on that weight.

In (P9) the linear twist for a fixed degree $a\ge2$ persists
only in the first derivative case of the power-sum bound.
There the nonconstant coefficient of the scaled derivative
keeps interpolation valid regardless of the additive constant.
The resulting exponent $c_a n\epsilon$ dominates $n^{.9976}$
since $n\epsilon\ge n^{.9986}$. One may choose $\epsilon$
slowly enough to absorb the given subexponential Fourier
cost as well. The conditional mean error of (D12) also tends
to zero in mean square by boundedness. This is the needed
comparison with a weight measurable in $\lfloor U\rfloor$.
Finally the cyclic cost of each Walsh sign follows by
conditioning on preimages of the doubling map and bounding
each unmarked run by its normalized Dirichlet kernel. The
binomial count and that cost are both $\exp(o(n))$ uniformly
through weight $o(n)$. This justifies using the normalized
conjugate projection in (P9).

[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[target]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TARGET.md
