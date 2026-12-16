# One ordinary height budget for all low-rank modular descriptions

**PROPOSED theorem.** This is a direct finite comparison on the actual orbit. It uses the quantitative sparse argument of [Rigidity](RIGIDITY.md). It strengthens the weight estimate of [Primes](PRIMES.md) on escapes, includes prime powers, and uses actual archimedean size. It is elementary and independent of external tensor-price existence assertions.

## 1. A weighted statement

Let $x_0,\ldots,x_{3n-1}$ be distinct positive states of the shortcut map
$2x_{t+1}=3^{u_t}x_t+u_t$, $u_t=x_t\bmod2$, with $\log_2 x_0\le n/16$. Fix an integer $r\ge1$ and write
$$
        A_{ijk}=x_{i+j+k}\quad(0\le i,j,k<n),\qquad
        H=\log\max_{0\le t<3n} x_t,\qquad l=2r+1.
$$
Use any finite collection of prime powers $p^{a_p}$, at most one per prime. Allow a *different fit and a different set of failed cells at every prime*. At each prime allow one of the following tests.

* A rational tensor of slice rank at most r differing from A on successful cells by elements of $p^{a_p}\mathbb Z_{(p)}$, with no restriction on failed cells. Here denominators in $\mathbb Z_{(p)}$ are prime to p.
* A slice decomposition with at most r terms over $\mathbb Z/p^{a_p}$ agreeing on successful cells.
* When $a_p=1$, a fit of slice rank at most r over **any field** of characteristic p.

Let $\epsilon_p$ be the fraction of failed cells and $W=\sum_p a_p\log p>0$. For absolute constants $C,c>0$ assume
$$
             n\ge C r^2,\qquad
             \frac{\sum_p a_p(\log p)\epsilon_p}{W}\le c r^{-6}.
                                                                    \tag{1}
$$
Then either an actual periodic tail starts by $n/6+2r$ with primitive period at most $2^{2r}$, or
$$
            \boxed{W\ \le\ 12\big(H+\tfrac12\log(2r+1)\big).}        \tag{2}
$$
The constants are deliberately loose. For any fixed escape the first alternative is impossible at every scale. The same is true for distinct segments if $2^{2r}\le n$. All heights in (2) are natural logs.

## 2. How local fits force a rational matrix test

For each cell define its cost to be the probability it fails under sampling p with weights $a_p\log p/W$. The sum of all costs is at most $\epsilon n^3$ where $\epsilon$ denotes the left side of (1). Assume (2) fails.

Take any two arithmetic progressions of length l and the same positive step on the i and j legs, with arbitrary starting indices. On the k leg keep each k for which the sum of the costs on the corresponding $l^2$ square is less than $1/32$. Form the integer matrix with rows indexed by the $2l-1$ sums of progression positions and columns by the retained k. Entries are well defined by the time-sum shape.

**Claim.** This matrix has rational rank at most $2r$.

Otherwise take a nonzero l-square minor of determinant D. A sampled prime loses in expectation at most $l/32$ of these l columns to even a single failed cell on the corresponding progression square. Thus with probability at least $1/2$ at most $r/2$ columns are lost, by Markov and $l\le3r$. Fix such a prime.

On the unlost columns the sum rows factor modulo $p^{a_p}$ through at most r coordinates. Here are the details, also covering the case of a ring. On the wholly successful subarray denote the counts of first, second and third singled-out slices by $r_i$ with sum at most r. For a rational fit choose saturated subspaces by intersection with the free $\mathbb Z_{(p)}$ lattices in each leg. Extending their bases gives a local integral slice decomposition with no more than the original counts, because outside the three coordinate slabs the tensor is zero, and on this box every entry is p-integral. For a decomposition directly over the residue ring one may lift the singled-out vectors to $\mathbb Z_{(p)}$ and saturate their spans there before reducing. No lifting of the target values is needed.

Take annihilators of the first two singled-out spaces. Products of their polynomial coefficient lists give at least $2l-1-r_1-r_2$ independent rows modulo p by the leading-degree argument of Rigidity §2. Thus this many product lists give a unit minor over the residue ring. Their combinations of the time-sum rows lie in a span of at most $r_3$ vectors, so solving on those pivot columns of the coefficient lists gives the stated factorization. Over a field extension in the third test the same argument bounds the rank, and the matrix entries lie in the prime field so the rank over the prime field agrees.

Restore the lost columns by arbitrary rank-one terms. Hence D is the determinant of a matrix that factors modulo $p^{a_p}$ through at most $r+\lfloor r/2\rfloor$ coordinates. Lifting that factorization to integers and expanding the determinant in columns shows
$$
                  v_p(D)\ge a_p(l-r-\lfloor r/2\rfloor)
                                      \ge a_p r/2.
$$
Indeed any term with more columns from the lifted product than its rank vanishes. Since the good primes account for at least half the weight, the product formula and Hadamard give
$$
          Wr/4\ \le\ \log|D|\ \le\ l(H+\tfrac12\log l),
$$
contradicting the failure of (2). This proves the claim.

## 3. The rational matrix test suffices for rigidity

Repeat Rigidity §§2–3 over the rationals with threshold $R=2r$ and list size $l=R+1$. The hypothesis supplied by §2 concerns progression matrices only. We detail both uses to avoid assuming any global rational slice decomposition.

First, on the consecutive lists with uniformly chosen offsets in $[0,n/64]$, the mean total cost summed over their squares and all k is $O(l^2\epsilon n)$. Thus after fixing offsets and excluding k with square cost at least $1/32$, at most $O(l^2\epsilon n)$ dates are lost. The rational matrix test gives the required dependence of $R+1$ rows and hence the same companion-state sequence, now of dimension at most R. The degree-zero case would force positive integer entries to vanish on all but $O(l^2\epsilon n)$ dates in the interior.

Second, in the sparse test for the normalized difference, assign to a derived cell the **sum** of the costs of its at most $2R$ original cells. The aggregate cost is at most $2R\epsilon n^3$. For a difference with U nonzeros on the tested interior, the expected total derived cost on the three random lists of Rigidity §3 is $O(R^4\epsilon n/U)$ by the very same two-preimage count. Increase the absolute lower threshold on U so that the chance of this total being at least $1/32$ is less than $1/3$. The positive-displacement exclusion still fails with probability less than $1/3$ for $U\le c_1 n/R^2$.

On lists avoiding both events the first two progressions have the same step. Reverse both lists in case of a negative step when invoking §2 and reverse back. Every contributing original k has square cost below $1/32$. Restrict the sum rows to the l positions with first two list indices equal, and perform the prescribed linear combinations on k. The resulting l-square matrix has rank at most R by §2. Yet it has nonzero diagonal and vanishes below the diagonal, since the displacement at row a and column e is $2(a-e)$. This is impossible.

These are the only uses of rank in the proof of (2) of Rigidity. Thus the recurrence conclusion there holds with $R=2r$ and error $O(R^4\epsilon n)$. Taking C large and c small in (1), Rigidity §4 forces the stated actual periodic tail. This proves (2) of this note.

## 4. Consequences and limitation

* On a fixed escape, all prime powers supporting fits with at most $cr^{-6}$ error have lcm with log at most the right side of (2). Apply the theorem to any finite selection with the largest chosen power at each prime. This includes fits at composite moduli by restriction. As $H=O(n)$, at most an $O(n/P)$ fraction of primes in $[P,2P]$ can admit such a fit when $P/n\to\infty$, by the prime number theorem. This holds up to $r$ a small constant times $\sqrt n$.
* For exact fits on a fixed escape one may use the initial subcube of side $k=\lceil\max(Cr^2,16\log_2 x_0)\rceil\le n$. **One finite list contains every prime power possibly admitting an exact fit at any longer length**, with log lcm $O(r^2+\log x_0)$, since $\log x_t\le\log x_0+t\log2$. More generally one can restrict (1) to any such initial subcube and recompute the actual weighted error there. A bound on error fraction over the original cube need not hold on a smaller cube.
* A prime dividing a single state or intercept gives no such fit on its own. The theorem measures the joint weight of *accurate low-rank descriptions*. The prime-mass lower bounds in [Four flags](powers/FOUR_FLAGS.md) and [Anchor](adelic/ANCHOR.md) charge divisors of particular numbers. We have no inference from those divisors to sufficiently many accurate descriptions of the time-sum tensor. This is the missing implication for an escape contradiction. See [Cycle](CYCLE.md) for a stronger restriction on the periodic alternative. Short fixed cycles are a separate problem.
