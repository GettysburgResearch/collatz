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
