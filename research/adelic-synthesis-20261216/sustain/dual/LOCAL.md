# Sublinear total precision just beyond the launch length

**PROPOSED theorem.** This combines the ordinary-launch constraint of [Compression](../bridge/COMPRESSION.md), [return separation](RETURN.md), and the characteristic-zero rigidity argument. It strengthens the linear-height bound in [Profile](../../PROFILE.md) for fixed rank with vanishing error, and works at any fixed factor beyond the launch's binary length. The one external theorem used is the classical fixed-dimensional p-adic Subspace Theorem, through Compression. The proof does not assume the December manuscripts.

## 1. Statement

Take shortcut states
$$
    x_0=X,\qquad 2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,
$$
with $X\to\infty$, $N=3n-3$, $N/\log_2 X\to c>1$ finite. Suppose $x_t\ge X$ through date N. Let $A(i,j,k)=x_{i+j+k}$ on the full n-cube, $0\le i,j,k<n$. Fix r. Use any finite list of distinct primes with depths $a_p\ge1$, allowing the three fit models of [Budget §1](../../BUDGET.md), with slice rank at most r. All prime powers, fits and failed cells may vary with the segment. Put
$$
                 W=\sum_p a_p\log p,\qquad
                 \epsilon=\frac1W\sum_p a_p(\log p)\epsilon_p,
$$
where $\epsilon_p$ is the failed fraction. Then
$$
                        \epsilon=o(1)\quad\Longrightarrow\quad W=o(N).
                                                                    \tag{1}
$$
The empty collection has weight zero. Equivalently for every $\eta>0$ there is a positive error floor depending only on $c,\eta,r$ once the total log precision is at least $\eta N$. The threshold is ineffective. A single composite modulus $M\ge\exp(\eta N)$ is included by restriction to prime powers. In characteristic zero the error floor follows by testing at sufficiently many primes for rational fits, or by running the proof directly over the complex numbers for complex fits.

There is **no** assumption of escape, distinctness, or a future extension of the floor beyond these N steps. One may weaken the floor to
$$
             \max_{0\le t\le N} R_t\le e^{o(N)},\qquad
             R_t=2^t 3^{-q_t},\quad q_t=\sum_{i<t}u_i .
                                                                    \tag{2}
$$
Indeed the floor implies (2) by [Compression (1)](../bridge/COMPRESSION.md). For a fixed escaping orbit any sufficiently high future minimum supplies such a segment. The launch is allowed to grow exponentially in the observation length.

## 2. Local simultaneous lifting

Argue by contradiction with $W\ge\eta N$ and $\epsilon\to0$. Write $l=r+1$, taking $r\ge1$. Give each cell the probability that it fails under sampling p with weight $a_p\log p/W$. Mark as unusable any cell of cost greater than
$$
                       \zeta=1/[4(2l+1)l^3].
$$
There are $o(n^3)$ unusable cells. Set $m=\lfloor\tau N\rfloor$ for a sufficiently small **fixed** $\tau>0$ chosen below. Every m-subcube on consecutive coordinates has $o(m^3)$ unusable cells, uniformly.

Fix any such subcube. If its three starting indices sum to s, define a formal affine trajectory $Y_j(Z)$, $0\le j\le3m-3$, using $Y_0=Z$ and the **actual** branches $u_{s+j}$ of the segment, without any parity constraint on Z. Thus
$$
             Y_j(Z)=2^{-j}(3^{q_{s+j}-q_s}Z+C_j),\qquad
                      0\le C_j\le3^j .
$$
The true seed $x_s$ recovers all actual values on this box.

On the two lag legs take arithmetic lists of length l with a common nonzero step, and choose l columns on the third leg. Whenever all $l^3$ cells are usable, form the $(2l-1)$-by-l matrix of $Y$ values with rows indexed by the sum of the two list positions. Multiply all entries by $2^{3m}$. Collect the determinants of **all** l-square submatrices over **all** these boxes, as integer polynomials in Z. Degrees are at most l and the log of the largest absolute coefficient is $O_r(m)$ by expansion.

We claim these polynomials have a common zero over $\mathbb C$. For any subfamily of at most $2l+1$ determinants, at least three quarters of the prime weight succeeds on the union of all participating cells by the union bound. For every such p, each evaluated determinant is zero modulo $p^{a_p}$ at $Z=x_s$. Indeed the sum-row matrix factors through at most r coordinates by the annihilator-product calculation of [Budget §2](../../BUDGET.md). This uses only wholly successful boxes, hence also covers rational fits with bad denominators elsewhere. The common scalar $2^{3m}$ is integral, so no privilege is needed for odd primes.

If the polynomials had no common zero, the constant 1 would lie in the rational span of their shifts $Z^j f$ for $0\le j\le l$. To see this, a nonzero constant polynomial suffices. Otherwise fix one nonzero f and choose a rational linear combination g avoiding all its finitely many roots, possible since finitely many proper subspaces cannot cover a rational vector space. Use the two-polynomial Bézout identity for f and g. All shifted polynomials have degree at most $2l$. Extract a basis of at most $2l+1$ of them. By clearing a nonsingular coefficient minor in the representation of 1, obtain an integer combination equal to a **nonzero integer** D with
$$
                            \log |D|\le C_r m .
$$
The expansion and the fixed matrix size make $C_r$ independent of the number of boxes. Evaluating at $x_s$ forces $\log|D|\ge3W/4$. Taking $\tau$ with $C_r\tau<\eta/2$ gives the contradiction. If there are no polynomials any Z works. This proves the claim for each m-subcube separately. Neither a common Z across subcubes nor a common good prime across the entire segment is required.

## 3. Recovering the actual bits on a central interval

Take one lift and use $Y_j$ for the resulting complex sequence. On any two arithmetic lists as above and any set of third indices that form an entirely usable box, the sum-row matrix has rank at most r, by its l-minors. Fewer than l columns are automatic.

This is enough for [Rigidity §§2–3](../../RIGIDITY.md). More explicitly, the first rank test there uses consecutive lists and retains all columns whose lag square is usable. Its row dependence gives an invertible companion except in the degree-zero case. The second rank test uses equally spaced lists of the same signed step on the two lag legs. The derived columns are linear combinations of original columns, and the construction excludes each unusable contributing cell. Before forming the derived columns the sum-row matrix has rank at most r. On its rows with equal lag positions the derived matrix is triangular of size $r+1$ with nonzero diagonal, impossible. This replaces the final slice argument in that test. All the cost and averaging bounds there are unchanged with $m$ in place of n and $o(m^3)$ unusable cells. Consequently a sequence $V_j$ of invertible shift dimension at most r agrees with $Y_j$ off $o(m)$ dates of
$$
                              I=[m/8,3m/4]
$$
rounded inward. The degree-zero case gives $V_j=0$. No assertion of integral values of $Y_j$ is made here.

The sequence $(2V_{j+1}-V_j)(2V_{j+1}-3V_j-1)$ vanishes on all but $o(m)$ dates of I by the actual affine equation for Y. Its shift span has bounded dimension with invertible shift, so a long consecutive run of zeros forces it to vanish identically. By [Alignment §2](../../rank/ALIGN.md) there is a choice of branches for V periodic with period bounded in terms of r. That argument uses the finite possible multiplication tables of at most $r+1$ exponential bases, and works over $\mathbb C$. For $V=0$ take all bits zero.

We now have two affine paths on I. A vanishing density of mismatches of *values* alone would allow many separate breaks in their respective bit words. [Return §2](RETURN.md) instead shows that the true bits match this periodic choice outside **at most three intervals of total length $o(m)$**. In particular a split at a common value $-1/2$ cannot be ignored, and is covered by the same lemma.

## 4. Paying for the initial and final margins

Take $\tau$ smaller if necessary so $10\tau<1-1/c$. Each offset sum $0\le s\le 3(n-m)$ is available. Choose a bounded number $O(1/\tau)$ of subcubes, beginning and ending at the extreme sums with successive sums at distance at most $\lfloor m/4\rfloor$. Their translated interiors cover the departures of $[a,b)$ with $a=3m,\ b=N-3m$. Assign consecutive pieces of this interval to the covering interiors, trimming one departure at an end if needed inside the overlaps.

By §3 the true branch word on $[a,b)$ partitions into boundedly many periodic pieces of bounded period and boundedly many arbitrary pieces of combined length $o(N)$. Each has a rational reference for the actual branches. For a periodic piece use the affine fixed points of one period at both endpoints, of bounded height. For length h arbitrary use $0\mapsto C/2^h$ of height $O(h)$. The sum of all endpoint heights is $o(N)$.

Apply the proof of [Compression (4)–(6)](../bridge/COMPRESSION.md) to the shifted segment of length $b-a$. The floor on the shifted segment is not required. Indeed
$$
 R'_j=R_{a+j}/R_a,\qquad x_a R_a\ge X,\qquad
 \max_j R'_j/x_a\le e^{o(N)}/X .
$$
After clearing reference denominators, the integral coefficients have log size $o(N)$ and the term $D x_a$ dominates all others at infinity by an exponential factor. Also
$$
     \log x_a\le\log X+a\log2,\qquad
     (b-a)\log2-\log x_a\ge (N-9m)\log2-\log X .
$$
The right side is $\gg N$. Both alternatives of Compression (4) fail for a sufficiently small fixed tolerance. Its proof uses only these two strict exponential margins and the $O(N)$ upper bound on the log height. This contradiction proves (1).

## 5. Scope of the gain

At a growing future minimum, height alone leaves room for log precision of order $\log X$ at fixed rank. Here even a fixed positive fraction of that precision is too much for vanishing errors. The proof allows completely unrelated small primes and masks. It still does not infer that a non-descending orbit admits any of these fits. The sparse interval conclusion and the initial-length condition are essential to this route. For example $X=2^h-1$ has h initial ones and a rank-two height table on that prefix.
