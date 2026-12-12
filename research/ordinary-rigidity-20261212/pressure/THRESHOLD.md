# The entropy threshold for the geometric Syracuse law

**Proposed written theorem, open to review.** Take independent
\(G_j\) with \(\Pr(G_j=m)=\theta(1-\theta)^{m-1}\), \(m\ge1\),
\(0<\theta<1\). Let \(\mu_\theta\) be the law on \(\mathbb Z_3\) of
\[
          \sum_{j\ge1}3^{j-1}2^{-(G_1+\cdots+G_j)} .
\]
Write \(\lambda\) for Haar probability and \(\theta_*\) for the
unique interior solution of \(h_2(\theta)=\theta\log_2 3\), with
binary entropy in bits. Numerically \(\theta_*=0.6090897679\ldots\).
The claim is
\[
 \begin{array}{ll}
  0<\theta<\theta_* &\Longrightarrow\quad \mu_\theta\ll\lambda ,\\
  \theta_*\le\theta<1 &\Longrightarrow\quad \mu_\theta\perp\lambda .
 \end{array}
\]
In the first range there are square-integrable conditional densities
after the partial count reveal below. This assertion does not give
unconditional square integrability. The statement is about random
inverse inputs. In particular it does not exclude one exceptional
positive integer or primitive cycle.

[The sharp criterion through power two](SHARP.md) uses a different
organization of this proof and covers the entire open range.
[Power integrability](../noether/POWER.md) proposes the stronger
unconditional result \(f\in L^{1+\delta(\theta)}\) for some
\(\delta(\theta)>0\) in the open interval. It uses an
[exponential bound on exceptional intervals](../noether/DEFECT.md).
[Log moments](MOMENTS.md) gives a further proposed bound on
the density throughout the first range, including finite relative
entropy. The prior comparison for the open interval is
[Leen](https://zenodo.org/records/23268832). Critical singularity
was previously proved, with quantitative refinements, in
[Lyapunov Weaver 135](https://rstation.ai/problems/collatz/papers/135/v1).
We include an elementary proof of the qualitative endpoint for
completeness.

## 1. Singularity, including equality

The function \(h_2(\theta)/\theta\) is strictly decreasing from
infinity to zero (its derivative is \(\log_2(1-\theta)/\theta^2\)).
At a sample point X the Haar-normalized mass of the class of X
modulo \(3^n\) is at least
\[
        3^n\prod_{j=1}^n \theta(1-\theta)^{G_j-1}.
\]
Indeed the specified prefix already fixes that class. The base-two
logarithm on the right is a sum of iid terms of mean
\(\log_2 3-h_2(\theta)/\theta\) and positive finite variance.
For positive mean this diverges almost surely. At zero mean its
limsup is infinite almost surely: by the central limit theorem,
for every integer H the probability of exceeding H infinitely
often is at least \(1/2\), by taking the limsup of the one-time
probabilities. Intersect these decreasing events and apply the
tail zero-one law to unbounded limsup. On the other hand the
Haar-normalized masses converge to a finite value almost everywhere
for Haar measure by nonnegative martingale convergence. This gives
the second assertion directly.

## 2. The argument for absolute continuity

This is an index to the proof in this packet. All these steps are
needed in the given approach. It is useful to read them in the
following order.

1. [GEOMETRIC](../noether/GEOMETRIC.md) realizes the gaps as
   successive ones of Bernoulli trials. Split into large fixed odd
   lengths t. Reveal just the pair \(\{D_i-1,D_i\}\) containing
   the count, where \(D_i\) is odd. The entropy surplus lets one
   choose t with positive mean drift and positive mean collision
   surplus after this coarse reveal. The two count choices supply
   damping of the Fourier paths even on blocks with extreme counts.
   Use the **average** of the partition sums in (3) for this proof,
   keeping the prior on the unrevealed choices.
2. Suppose those averages are unbounded for a typical revealed
   sequence. [CAUSAL](../noether/CAUSAL.md) and GEOMETRIC §§2–3
   produce a shift-invariant measure on
   \(3^{r_i}x_{i+1}=2^t x_i+e_i\), with finite phase energy and
   positive next-carry entropy given past states and the full
   environment. Finite-mean components are excluded by
   [QUENCHED](../noether/QUENCHED.md). The remaining nonzero carries
   have zero frequency and finite nonzero mass. Importantly,
   predicting each count from the whole revealed sequence and the
   past costs finite integrated relative entropy against the prior.
   The passage at small phases uses [VARIABLE](../noether/VARIABLE.md),
   [VISIT](../noether/VISIT.md) and [CARRIES](../iris/CARRIES.md),
   which uses the cited quantitative Subspace Theorem.
3. [OCCUPATION](../noether/OCCUPATION.md) controls the cost of
   specifying the rank of a visit before a crossing, uniformly
   in the revealed sequence. [OUTPUT](OUTPUT.md) uses the random
   counts to prove integrability of \(\log(2+\log(1/|x_{i+1}|))\)
   on nonzero carries. Its proof predicts totals from very precise
   dyadic approximations, then charges their conditional variance
   on many dyadic intervals with bounded overlap. [Lean](OutputCount.lean)
   checks the arithmetic uniqueness and the separation of predictions.
4. [REVERSE](../noether/REVERSE.md) gives a way to disclose a whole
   group of events from the last one. It avoids a cost proportional
   to the depth of a small **input** in an interval of bad growth.
   [REVEAL](../iris/REVEAL.md) uses this and a forward rule on
   regular intervals. Its entropy identity bounds the total
   information about the disclosures obtained from the later
   binary digits of a real number.
5. [LOCAL](../noether/LOCAL.md) converts that estimate into a bound
   on the spread of conditional real laws and scarcity of nearly
   uniform digit blocks. [ASSEMBLY](../noether/ASSEMBLY.md) uses a
   time change and adjacent intervals with little mutual information.
   The [dependent convolution estimate](../iris/DEPENDENT.md) from
   [SPARSE](../noether/SPARSE.md) then contradicts the positive
   conditional entropy. This excludes the last possible component.

Consequently the averaged partition sums are bounded for almost
every revealed sequence. Parseval and the finite quotient argument
at the end of GEOMETRIC §1 give the asserted conditional densities.
Averaging these laws gives absolute continuity. The proof uses no
conjectural assertion on abc or Collatz.

The different construction using **prescribed** block totals in
[RIGIDITY](RIGIDITY.md) and [SUPPLIED](../ramanujan/SUPPLIED.md)
has its own application to worst-case inverse counts. The earlier
[finite entropy bound](../surplus/DENSITY.md) on a smaller interval
gives an explicit polynomial refinement estimate there.

