# When the limiting real coefficient is algebraic irrational

**Proposed written theorem.** On an exponentially growing trajectory there is a second arithmetic test, this time at the real place. For a constant positive exponential rate, an algebraic irrational value of the corrected height would force **full density** in the prediction tests of [EscapeTest](../radicals/ESCAPETEST.md). In fact almost every macroscopic state would resist a polynomial relation even with all the other states, at earlier and later dates together. We do not know the arithmetic type of the corrected height of a hypothetical escape. In particular the theorem has an extra hypothesis. The improvement uses only the classical Subspace Theorem with fixed algebraic forms. The optional radical versions retain the external Vojta hypothesis of [Macro §4](../radicals/MACRO.md).

## 1. Statement for one positive integer

Use the shortcut map $2x_{n+1}=3^{e_n}x_n+e_n$ with $e_n=x_n\bmod 2$. Use binary logs and put
$$
    Q_n=\sum_{i<n}e_i,\quad u_n=3^{Q_n}2^{-n},\quad
    p_n=x_n/u_n=x_0+\sum_{i<n}e_i 2^i3^{-Q_{i+1}} .
$$
Suppose $x_0$ is fixed, positive and
$$
           \log x_n=\rho n+o(n),\qquad \rho>0 .
$$
Then $p_n=x_0\prod_{i<n}(1+e_i/(3x_i))$ tends to a finite $P>0$ and $|p_n-P|\le 2^{-\rho n+o(n)}$. This coefficient also occurs in [Edge §2][edge].

**If P is algebraic irrational**, then the fraction of failed dates in [EscapeTest](../radicals/ESCAPETEST.md), with *no* upper lag bound, tends to zero. This includes failure to resist parity copying of length $\lceil\delta\log x_i\rceil$ at any earlier lag, including overlapping words. We give a stronger two-sided conclusion.

Take scale $H=N$ on $0\le i\le N$, with the fields $\mathcal L,k$ of [Past](PAST.md), so heights of rational sequences are respectively $O(N)$ and $o(N)$ on the ultrafilter. Put $X_t=x_{\lfloor tN\rfloor}$, $U_t=u_{\lfloor tN\rfloor}$ and $\Pi_t=X_t/U_t$. Let F be as in Past, generated over k by the exact rational S-units with fixed prime sets, a separable family as allowed there and any countable list of anchors. Then
$$
 \boxed{\quad
       X_t\text{ is transcendental over }F(X_s:0\le s\le1,\ s\ne t)
                         \qquad\text{for almost every }t\in[0,1].
       \quad}                                                     \tag{1}
$$
The optional larger field of Past §4 is also allowed under its additional hypothesis. In particular on all but $o(N)$ dates i there is no polynomial equation of bounded degree in $x_i$ with coefficients formed by bounded-degree polynomials of subpower height in a bounded number of the following quantities.

* Arbitrary states $x_j$ from the full prefix with $|j-i|\ge\epsilon N$.
* Rational $S$-units with the fixed support and log heights $O(N)$, and a fixed finite list of anchors of log heights $O(N)$ chosen once per prefix.

Here $\epsilon>0$ is fixed, subpower means log height $o(N)$, and specialization must leave a nonzero polynomial in the tested variable. Adjacent states still satisfy the original recurrence.

## 2. Two leading directions

Write $\lambda_v$ for the scaled log absolute value at v of [Macro §§1–2](../radicals/MACRO.md), including for real sequences of at most exponential growth at infinity. For fixed $a>0$,
$$
       \lambda_\infty(\Pi_a-P)\le-\rho a,\qquad
       \lambda_2(\Pi_a)\le-a,\qquad
       \lambda_\infty(\Pi_a)=0 .
$$
Let $\mathcal C$ be any finite family of rational units supported at 2 and 3 with distinct scaled valuation pairs. Every nonzero formal k-linear combination of
$$
                         M,\quad M\Pi_a \qquad (M\in\mathcal C)   \tag{2}
$$
has real log equal to the maximum among the used terms. Indeed first replace $\Pi_a$ by P. Writing the combination as $\sum M(c_M+d_M P)$, with $c_M,d_M\in k$, choose for each M a rational vector space basis among its nonzero $c_M,d_M$. Here vector space relations use **fixed rationals** in the ultraproduct. Multiply those basis members by M. All resulting coordinates are rationally independent, by k-independence of the distinct M's in Macro §2. Their local logs individually sum to zero over $2,3,\infty$. Each term used in the combination after this reduction has nonzero fixed algebraic coefficient, by irrationality of P.

If the maximal real log dropped, replace one maximizing coordinate by this combination at infinity, keeping all other coordinates unchanged at all places. The resulting fixed forms are independent at each place, and the total local log sum is strictly negative. Clear negligible outside denominators and apply the p-adic Subspace Theorem as in Macro §2 to contradict rational independence. In dimension one use the product formula directly on the rational coordinate. This proves the maximum assertion with P. The error in using $\Pi_a$ has strictly smaller real log. This proves the assertion for (2).

## 3. Simultaneous savings

Fix $0<a<1$ and use the construction of [Past §§1–3](PAST.md) on $[a,1]$. The limiting log profile is $f(t)=\rho t$ and $w=1+\rho$. The origin of the time coordinates can be moved to a by differences of floors, which change each sampled state by an invertible affine change over k. Equivalently one can use the original floors throughout. We show that the complement of the good set there has measure zero on this interval.

For a finite union of the compact sets used there, apply the grid substitution of Past §3 with mesh D. Its identity, divided by $U_a$, is
$$
           \Pi_1=\Pi_a+\sum_\ell c_\ell W_\ell B_\ell,\qquad
        c_\ell\in k,\qquad
        \lambda_\infty(W_\ell B_\ell)\le-\rho a+O(D) .          \tag{3}
$$
Each $W_\ell$ is an exact unit at the two primes. The label list consists of 1, nonremovable full increments, and short increments, with repetitions in (3). As in Past, the constant in the error may depend on the fixed finite family of compact sets.

Take the boxes $\mathcal A_j\subseteq\mathcal C_j$ of Past for the unit multipliers in (3), including an extra generator 2 if needed. Thus each interior M in $\mathcal A_j$ satisfies $M W_\ell\in k^*\mathcal C_j$ and $|\mathcal A_j|/|\mathcal C_j|\to1$. In the k-span of (2) for $\mathcal C_j$ together with $M B$ for all M in the larger box and the remaining nonzero labels, select a basis in order of increasing real log. Discount both types in (2) by $\rho a/4$ and put M before $M\Pi_a$ in a tie for that M. Every row in (2) is selected by §2. Indeed all earlier nondiscounted rows have strictly smaller real log. For an interior M all correction terms in (3) multiplied by M are combinations of rows before $M\Pi_a$ for sufficiently small D.

At 2 replace every interior $M\Pi_a$ by $M\Pi_1$. At infinity replace every interior $M\Pi_a$ by
$$
                           M(\Pi_1-P).
$$
These are triangular replacements with diagonal one at both places. At 3 make no change. The log decreases at infinity by at least $\rho$ per replacement and at two by at least $1-\nu_2\Pi_a$, with $\nu_2=-\lambda_2$.

For precision, Macro (3) still applies to these rows. Take the degree-n rational monomial space in the finitely many k-entries needed in the ordinary triangular replacements without P. Multiply all original basis coordinates by a rational basis of that space. For each place use the changed rows times a basis through degree $n-1$. At infinity the extra term $-P M$ uses the earlier pure row with a **fixed algebraic** coefficient. The forms are independent by triangularity on the original row indices and independence of the multiplying basis in each diagonal block. Complete by original coordinates, then use exactly the fixed-form Subspace Theorem and dimension ratio argument of Macro §2. The input vector remains rational throughout.

Write $c(B)=\lambda_2(B)+\lambda_3(B)+\lambda_\infty(B)$. All initial costs are nonnegative, $c(M)=0$ and $c(M\Pi_a)=\rho a-\nu_2 X_a-\nu_3 X_a$. Bounding the selected initial cost by the sum for the entire list and sending j to infinity gives
$$
  1-\nu_2\Pi_a+\rho
       \le \rho a-\nu_2 X_a-\nu_3 X_a+\sum_B c(B).
$$
As $\nu_2\Pi_a=a+\nu_2 X_a$, this is
$$
             (1+\rho)(1-a)+\nu_3 X_a\le\sum_B c(B).              \tag{4}
$$
The sum counts each label on the list once, irrespective of the number of unit shifts. The grid limits of Past §3 bound the right side by $(1+\rho)$ times the length of the complement of the chosen compact sets, with arbitrarily small error. Thus all the closed exceptional sets there are null.

## 4. Lifting to all other dates

Apply [Circuits](CIRCUITS.md) on each $[1/j,1]$ with the given anchors and its countable enlargement. For each such enlarged field §3 gives a jointly independent set of full measure on that interval. The finite-support count in Circuits §4 therefore gives zero measure for the union of circuits of each bounded size. Take countable unions over sizes and j. Every finite witnessing list of positive dates is covered for j sufficiently large, and $X_0\in k$. This proves (1). The finite polynomial consequence follows by compact accumulation of failed dates as in Past §5. The proof for the local and optional radical tests is [EscapeTest §3](../radicals/ESCAPETEST.md) with the full measure bound, including the same argument for an overlapping parity match.

The new saving in (4) uses both a nonrational leading direction in (2) and a fixed algebraic coefficient at infinity. If P is rational the relation $M\Pi_a-PM$ already loses real size before the replacement. For a general transcendental P the fixed algebraic form theorem does not supply the estimate. Even in the algebraic irrational case a separate argument is needed to force any failures of the prediction tests on a positive fraction of dates.

[edge]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/rigid/EDGE.md
