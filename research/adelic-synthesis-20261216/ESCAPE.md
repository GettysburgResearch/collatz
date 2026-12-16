# Every simple trajectory forces high slice rank, even on fast escapes

**PROPOSED theorem, elementary apart from the prime number theorem for one restatement.** This combines [Branch](rank/BRANCH.md), [Binary](BINARY.md) and the translation argument in [Alignment](rank/ALIGN.md). The key extra step is that the parity conclusion confines **all low-rank contractions to one common space**, so it converts slice rank to matrix rank despite the arbitrary directions of the slices. We then test polynomial-sized primes by disjoint minors. No appeal to a stationary height distribution, effective abc, or a conjectural tensor functional is needed.

## 1. Result

Take $3n$ **distinct** consecutive positive shortcut states with $\log x_0=o(n)$:
$$
  2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2.
$$
Form the single integral tensor
$$
                 A(i,j,k)=x_{i+j+k}\qquad (0\le i,j,k<n).
$$
For each fixed r there is $\delta_r>0$ such that along any such sequence, eventually:

* Every tensor of slice rank at most r over $\mathbb Q$ differs in at least $\delta_r n^3$ entries.
* Over $\mathbb F_p$ the same holds simultaneously for all primes $p\ge n$ outside an exceptional list with $\sum_{\rm exc}\log p=O_r(n)$.

Thus in any interval $[P,2P]$ with $P/n\to\infty$ the exceptional fraction is $O_r(n/P)$ by the prime number theorem. For any fixed r one can even find a prime of size $O_r(n)$ giving the lower bound. The prime-field conclusion also applies to rational slice-rank fits with differences in $p\mathbb Z_{(p)}$ on successful cells and **arbitrary rational denominators on failed cells**. Here $\mathbb Z_{(p)}$ is the ring of rationals with denominator prime to p. See §5.

There is a useful small-error refinement. For tolerance $\epsilon_n\to0$ the entire set of primes $p\ge n$ admitting a fit of error at most $\epsilon_n$ has log mass **$o(n)$**. Restrict to the first k coordinates on every leg for $k=o(n)$ tending to infinity slowly enough relative to n that $\log x_0=o(k)$ and $\epsilon_n(n/k)^3=o(1)$. The claimed bound follows by using the theorem at k. In particular for each fixed $c>0$ there is a positive error floor depending on r and c for **all** primes $p\ge\exp(cn)$, by contradiction along a sequence of vanishing errors.

This applies to growing prefixes of **every** hypothetical escape, regardless of rate. It applies to primitive cycles of growing length from their minima on taking $3n$ at most the period and comparable to it. For the latter, writing s for the minimum, multiplying the equations gives $0<L\log 2-Q\log3\le L/(3s)$ for period L with Q ones. A fixed finite irrationality measure of $\log_2 3$ implies $\log s=O(\log L)$. Only this last application uses that classical input.

## 2. Reduction of the ordinary matrix over most primes

Fix a constant D. Write $H(i,j)=x_{i+j}$ on $[0,n)^2$. By Alignment §4 there are $\gg_D n^2$ edge-disjoint nonzero integer minors of order $D+1$. Their absolute determinants have log at most $O_D(n)$ since $x_t\le 2^t x_0$. Form the product of their absolute determinants. Its log is $O_D(n^3)$, so the primes dividing at least half the minors have total log $O_D(n)$. At any remaining prime, a matrix of rank at most D must disagree on at least one cell per surviving minor. By disjointness the disagreement fraction is bounded below. The same lower bound holds over the rationals with no exceptional primes.

## 3. A common recurrence for all short contractions

Suppose, along a sequence of fields F equal to the rationals or prime fields of characteristic at least n, that a tensor Z of slice rank at most r agrees with A outside $o(n^3)$ entries. Over a prime field the proof of Branch works directly with vector spaces modulo p. Over the rationals, apply that note to exact agreements with any growing moduli. In using its convention $0\le k\le N-2m$, take $N=3n$ and supply the one extra plane by zero, costing a vanishing fraction.

It follows that the **same** word of some fixed period P agrees with the parity on all but $o(n)$ dates, after taking a subsequence. One may take $P=\operatorname{lcm}(1,\ldots,2^{3r+1})$. If q counts its ones, then for $a=3^q/2^P$ and suitable periodic constants $b_t$ of period P,
$$
                  x_{t+P}=a x_t+b_t                              \tag{1}
$$
at all but $o(n)$ dates for which the indices exist. Each bad symbol affects at most P such equations. This argument works over F by reduction since $p>3$ eventually.

Consider any list of at most $r+1$ first-leg indices $i_s$ and coefficients $c_s\in F$, possibly changing with n. Put
$$
                z_t=\sum_s c_s x_{t+i_s},\qquad 0\le t\le 2n-2 .
$$
If $(z_{j+k})_{j,k<n}$ agrees outside $o(n^2)$ cells with a matrix of rank at most r over F, then z differs in $o(n)$ coordinates from the **same space**
$$
    \mathcal W=\ker\big((S^P-1)(S^P-a)\big)                         \tag{2}
$$
on that interval, where S is forward shift and the equations are imposed whenever all indices exist. The dimension is at most $2P$ by the monic leading coefficient.

Indeed Alignment §1, which uses only field linear algebra and counting, gives a sequence $y_t=UT^t V$ with invertible T of dimension at most r agreeing with z off $o(n)$ dates. If the minimal approximating rank is zero, take y identically zero. If necessary pass to a subsequence of minimal rank. By (1), applying the operator in (2) gives zero on y except at $o(n)$ dates. That output is again a coefficient sequence for T, so r consecutive zeros force it to vanish everywhere by Cayley–Hamilton in both directions. This proves the assertion. All uses of $o(n)$ here are uniform among lists with a given vanishing error tolerance: a violating sequence would supply the same subsequence contradiction.

## 4. Returning from slices to H

Discard first-leg indices whose planes have more than a vanishing fraction of disagreements, retaining $n-o(n)$ indices. In a fixed slice decomposition select a basis of the rows of the first-leg singled-out vectors on this good set. At most r pivot indices suffice. From each remaining good plane subtract its corresponding linear combination of these pivot planes. All first-leg slices disappear. The remaining matrix has rank at most r from the other two types of slices, and the plane combination agrees with the corresponding true contraction outside $o(n^2)$ cells. Section 3 applies to each such contraction.

Use just the first n dates of these approximations. Every good row of H is, up to $o(n)$ cell errors, in the span of the pivot rows of H together with the restriction of $\mathcal W$. Fill the omitted rows by zero. We have a rank at most $D=r+2P$ approximation to H with $o(n^2)$ errors. This contradicts §2 outside the exceptional list for this D. The subsequence contradiction gives the stated uniform positive fraction by diagonal selection.

## 5. Rational fits with denominators on failed cells

Suppose the fit has rational slice rank at most r and admits reduction modulo p agreeing on all the successful cells. Branch §2 uses the restricted table **only on successful cells**. Its saturated-basis argument over the integers works over $\mathbb Z_{(p)}$ as well, by taking intersections of rational spaces with the free local lattices and extending bases. Equivalently for this finite restricted table, clear all denominators with one common scalar prime to p and reduce, then divide by this scalar in the residue field. Thus the same parity conclusion and (1) apply.

In §4 take the first-leg singled-out row vectors over the rationals on the good set, of row rank s. Choose any s independent columns. Among all s-row bases choose one with largest p-adic absolute determinant on those columns. Cramer's rule then gives coefficients in $\mathbb Z_{(p)}$ when expressing **every** good row in this basis. For $s=0$ use the empty basis. The plane subtraction is rational, with matrix rank at most r. On the $1-o(1)$ fraction of cells where all participating planes succeed, its entries are p-integral and reduce to the true contraction using the reduced coefficients.

It suffices that the reduced contraction has a rank r matrix approximation on $1-o(1)$ of its cells. Indeed every fully retained square of order $r+1$ has zero determinant over the residue field, by reducing the corresponding determinant of the rational plane subtraction. The cross formula of Alignment §4 now gives the desired approximation, discarding only $o(n^2)$ more cells. This works uniformly for the needed plane subtractions. Finish in the residue field by §§3–4. At no point do we assert that the whole fitted rational tensor has a reduction at p.

## Scope and distinction between models

The result rules out cheap, nearly everywhere correct separated representations in the stated fields. It does not force any such representation from failure of descent. Binary-only approximations can miss isolated corrections that polynomial-sized prime tests retain. The proof uses the entire cube at macroscopic lags. It gives no analogous estimate for logarithmic lags or for large continuous measurement errors.
