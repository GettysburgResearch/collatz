# One fewer independent observation under a sum constraint

**PROPOSED.** In the average-over-decompositions question of [MASKS](MASKS.md), local observations can adapt to the value they see. We get a sharp exponent for fixed numbers of cells with affine posterior laws, and an explicit nonlinear construction for the original cyclic test. No analytic or geometric input is needed. The distinction between a uniform **decomposition** of a prescribed sum and a uniform **sum** matters here.

## 1. Converse allowing adaptive queries

On $V=\mathbb F_3^k$, let a cell apply any channel with finite alphabet Y using private coins, with the same rule at all cells. Suppose that under the uniform input the posterior law given each output of positive probability is uniform on an affine subspace. This includes adaptive trees of linear queries if the transcript records the path (and independent seed if needed). Upon fixing a path, precisely its linear answers define the fiber. Let b be the mean codimension of this subspace. Then $b=I(X;Y)/\ln3\le\log_3|\mathcal Y|$ for uniform X. A transcript can always be refined before applying the argument, at the cost of using the refined b.

For $d\ge2$, $k\ge2$ and any referee score in $[0,1]$, write $R(z)$ for its average over uniform decompositions with sum z. Then
$$
          \boxed{\ \min_{z\ne0}(R(0)-R(z))
                    \le b^{d-1}/(k-1)^{d-2}.\ }                 \tag{1}
$$
This also applies to the block scores of [POSTERIOR](POSTERIOR.md) if their type channels have such posterior laws. Add twice the summed rank error for perturbed scores.

**Proof.** First take independent uniform inputs. Conditional on all outputs, the sum is uniform on a coset of the sum of the posterior direction spaces. Let $S_i$ be the annihilators of those direction spaces. For any transcript with $\bigcap_i S_i\subseteq z^\perp$ the conditional probabilities of sums 0 and z are identical. By Bayes the transcript probabilities given those two sums agree. Thus the score gap is at most
$$
           \Pr\left\{\bigcap_i S_i\not\subseteq z^\perp
                       \ \middle|\ \sum_i X_i=0\right\}.
$$
Drop the last space, increasing the event. Under the conditioning, the first $d-1$ inputs and their private coins are still independent with the original marginals. Apply the greedy quotient proof of [INTERSECTION §3](INTERSECTION.md) to these $d-1$ spaces. This proves (1), including the single-space bound b when $d=2$.

This argument permits mixtures of affine posteriors if the mixture index is revealed, using the mean codimension after refinement. It does not give the same bound in terms of the original output alphabet for arbitrary mixtures.

## 2. Matching construction for fixed d

The loss of one independent cell is genuine. Let $q=3^j$ be the smallest power of three with $q^{d-1}\ge512 k$ and assume $j\le k$, as holds for large k. Use a fixed surjective linear projection $\pi:V\to\mathbb F_3^j$. Take a table with one row for each ordered tuple
$$
                (t_1,\ldots,t_d)\in(\mathbb F_3^j)^d,\qquad
                      \sum_i t_i=0 .
$$
In each row put a linear form on V. As in [INTERSECTION §2](INTERSECTION.md) we may ensure at least one sixth of all rows detect each nonzero vector. The forms are fixed before seeing any inputs.

A cell first reads $t=\pi(x)$. It reports t and the values at x of the forms in every row with t in **any** slot. The same rule is used at every cell. It is a deterministic adaptive linear tree with at most
$$
                 j+d q^{d-2}
$$
trits in its transcript. If the sum of reported projections is nonzero the referee rejects. Otherwise it knows the row indexed by the ordered tuple of reports and all d evaluations on that row. Reject when their sum is nonzero. Zero is always accepted. For any nonzero z in the kernel of $\pi$, the observed tuple of projections is a **uniform row** on uniform decompositions of z, since the first $d-1$ projections are independent and the last is forced. Thus the rejection probability is at least $1/6$. Multiple forms per row give any desired fixed higher detection probability below one, by drawing a fixed number independently and applying a binomial bound over rows and a union bound over z.

For every fixed $d\ge3$ this attains the order $k^{1-1/(d-1)}$ forced by (1). For $d=2$ it uses $O(\log k)$ trits, well below the $\Omega(\sqrt k)$ cost for the fixed independent linear observations of INTERSECTION. The following argument matches its order as well. 
**Matching two-cell converse.** At a transcript of positive marginal probability, with two posterior codimensions $r_1,r_2$, the probability of this transcript given zero sum divided by its unconditional probability is either zero or $3^{\dim(S_1\cap S_2)}$. This follows from the same uniform coset formula. At zero sum $r_1$ still has its original marginal. On $r_1\le D$ the likelihood ratio is at most $3^D$. Thus the independent two-space bound in [INTERSECTION §3](INTERSECTION.md), followed by Markov for the discarded first observations, gives a nonzero z with
$$
                    R(0)-R(z)\le b/D+3^D b^2/(k-1).
$$
For a uniform gap $\delta>0$ this forces $b\ge (\delta-o(1))\log_3 k$. Indeed one can assume $b\le\log_3 k$, then take $D=\log_3(k/(\ln k)^4)$. This proof allows arbitrarily large independent seeds. The resulting $\Theta(\log k)$ estimate uses the affine posterior assumption.

Combining (1) with the independent construction of INTERSECTION gives a transition at order $\log k$ for **sublinear** cost in this adaptive model, even when d varies. At $d=o(\log k)$ sublinear cost is possible. At $d\ge c\log k$ a fixed gap forces linear cost.

For worst-case guarantees the row need not be random, and this construction need not work. In particular the deterministic encodings for fixed d eventually have fewer than $3^k$ transcripts. Two colliding symbols, with other cells chosen to cancel the first, give an undetected nonzero sum.

## 3. Cyclic profile with two or more cells

Take $A=\mathbb Z/3^{2k-1}$ and use $\pi(x)=x\bmod q$ with q as above. The same rows use addition modulo q in place of vector addition. For each threshold $3^h$ of [SLICES §3](SLICES.md) assign multiplier observations to the rows. In each of the $q^{d-1}$ rows put $l$ independently chosen multipliers. For each nonzero residue mod $3^h$, the probability that a row has **no** separating multiplier is at most $(2/3)^l$. Fix $0<\epsilon<1$. Take $l=O(1+\ln(1/\epsilon))$ so that this is at most $\epsilon/2$. To ensure that at most an $\epsilon$ fraction of rows fail for **every** nonzero residue, take q in this construction to be the smallest power of three with $q^{d-1}\ge 512k/\epsilon^2$. Hoeffding gives failure probability at most $3^{2k}\exp(-\epsilon^2 q^{d-1}/2)<1$ per table. Fix each table separately.

Transmit t and the rounded phases of the indicated rows, for all $J=\lceil1/\epsilon\rceil$ thresholds. If the projection sum is nonzero, the referee can **already tell the exact valuation** of the total below j. It uses the correct rounded rank for that valuation. Otherwise test the observed row for each threshold, giving perfect completeness there and conditional miss probability at most $\epsilon$ for each charged threshold. Implement a scalar template for each transcript and diagonal workspace scores as in SLICES. Thus
$$
  T=I\quad(z=0),\qquad
  0\le \mathbb E_{\sum x_i=z}\rho(T)-\rho(D_z)\le 2\epsilon ,
  \qquad
  \ln L\le\ln q+d q^{d-2}Jl\ln(16d).
$$
Here rounding is down on the **loss** as before. Memory dimension one suffices. In particular with two cells and $\epsilon=1/\ln k$ the log list cost is $O(\log k\log\log k)$ on the original cyclic profile, with no independent coins. The cyclic construction uses nonlinear phase observations so the linear converse (1) is not claimed for it.

## 4. Two arbitrary nonlinear observations cost much less

For $d=2$ on the cyclic profile one can even get
$$
      \ln L=O(\epsilon^{-1}\ln(2/\epsilon))
$$
**independently of k** at the same $2\epsilon$ average tolerance and perfect identity at zero. Here the alphabet counts the possible output types of a cell. The lookup tables inside the symbols may be large.

At any threshold modulus m choose a coloring h with at most $O(\epsilon^{-4})$ colors such that for every nonzero shift z the fraction of positions with $h(x)=h(x-z)$ is at most $\epsilon$. If $m\le 10^4/\epsilon^4$ take distinct colors. Otherwise independently color each position uniformly with $\lceil 6/\epsilon\rceil$ colors. For each shift the edges of the translation permutation split into at most three matchings by walking around its cycles (all nontrivial cycles here have odd length at least three). If there are more than $\epsilon m$ matches, one matching has more than $\epsilon m/3$. Its indicators are independent and its expected sum at most $\epsilon m/6$. Hoeffding and the union bound give probability at most $3m\exp(-\epsilon^2 m/18)<1$ over all shifts. Thus the coloring exists.

Each cell reports $h(x),h(-x)$ at each of the $J=\lceil1/\epsilon\rceil$ thresholds. Compare the first entry from the first cell with the second entry of the second cell. At a fixed sum z the comparison is between $h(x)$ and $h(x-z)$ with x uniform modulo m. The rank calculation is now that of §3. In particular for any fixed gap target a constant list suffices in this two-cell average problem with nonlinear observations. The same coloring argument applies on $\mathbb F_3^k$ for a single zero test. Joint fibers of these colors have no asserted affine structure.

## 5. What this changes

The masks used to obtain an average-case obstruction also give the cells a limited source of common randomness under the sum constraint. Section 2 uses it explicitly. Charging *all d* random choices as independent in an adaptive lower bound would give a false exponent. The matching law above isolates a restricted model. It still leaves nonlinear channels with arbitrary fibers and the general structured operators in [MASKS](MASKS.md) open.
