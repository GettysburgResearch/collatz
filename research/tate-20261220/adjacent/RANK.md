# A sampled rank test from one moving boundary

**PROPOSED, source-qualified.** [Ordinary](ORDINARY.md) and [Small shifts](SMALLSHIFTS.md) supply the two analytic options. The linear algebra is elementary. Section 5 connects the calculation to the original distributed rank question, using [Masks](../MASKS.md) only for its stronger degeneration model.

## 1. A finite ordinary experiment

Choose integers $r,m\to\infty$ with $mr=o(\sqrt n)$ and set $s=r/\sqrt n$. Sample $q=\lfloor a/s\rfloor$ independent rows for a fixed $a>0$. For example one may take $r=\lceil n^{1/8}\rceil$, $m$ an odd integer asymptotic to $n^{1/4}$, and $a=1$.

For one row draw log-uniform $U=2^{n+v}$ in the octave, $0\le v<1$. At positions $i=0,\ldots,m$ set
$$
 l_i=\lfloor v+ir\log_2 3\rfloor,\qquad
           X_i=\lfloor 3^{ir}U/2^{l_i}\rfloor .
$$
Let $f_i$ be the bit for visiting 1 by own shortcut date $5n-l_i$, including date zero. Thus all the clocks end at the same **absolute** date. The row of B consists of the m bits $B_i=\mathbf1_{f_i\ne f_{i+1}}$, $0\le i<m$. Use
$$
       \mu=1-\tfrac12\log_2 3,\qquad
       \theta=\frac{2\mu^{3/2}}{\sqrt\pi}\,2p_1(1-p_1)
$$
with $p_1$ the ordinary density of success. Put $b=1-e^{-a\theta}$. Over **every field**, simultaneously, the $q\times m$ matrix satisfies
$$
          \boxed{\qquad \operatorname{rank}(B)/m
                              \ \longrightarrow\ b \qquad}         \tag{1}
$$
in probability and in mean. In particular, even convergence to zero **in probability on a subsequence** would suffice for Collatz. The rank is divided by the number of columns. There are more rows than columns.

The experiment has a discrete version using polynomially many bits and ordinary integer operations. Take an integer J uniform on $[2^{2n},2^{2n+1})$, accepting with probability $2^{2n}/J$ by an integer draw, and put $U=J/2^n$. Repeat independently on rejection. The log-uniform masses of the grid bins are proportional to $\log(1+1/J)$, agreeing with these weights to relative $O(2^{-2n})$. The floor operations at each position have $O(2^n)$ breakpoints, by splitting at the octave seam, so the cumulative discrepancy over q rows is $O(q(m+1)2^{-n})$. All clocks and starts use integer arithmetic by comparing $3^{ir}J$ to powers of two. Each row uses polynomial expected work, with rejection probability at most one half at the outer draw. One may cap all rejection loops at n trials with negligible error.

**Rational option.** Use a uniform unit u modulo $3^n$, and at each column take $Y_{ir}=S^n X(2^{ir}u)$ in the notation of [Small shifts](SMALLSHIFTS.md). Let $f_i$ test hitting 1 within any common budget of further steps tending to infinity. Then (1) and the results below hold with $\theta=2p(1-p)/\sqrt{2\pi}$, where p is the $\pi_*$-mass of failure. A positive control is to test the **exact landing** at 1 instead, replacing p by $\pi_*(1)$. This has a positive limit even under convergence. In both experiments it is the finite row that is used to form the matrix.

## 2. A row of weight two or more has negligible total influence

Write F for the number of changes in one row. The analytic input needed is just
$$
 \Pr(B_i=1)=(\theta+o(1))s\quad\text{uniformly over i},\qquad
       \Pr(f_0\ne f_m)=(\theta+o(1))ms.                            \tag{2}
$$
For the rational option this follows immediately from Small shifts (1) at r and mr, including the varying off-diagonal test. The product limit uses bounded convergence. For ordinary integers, first use the eventual label. Stationarity under rotation and [Octaves (5)](OCTAVES.md) give both claims with $L(c)=2p_1(1-p_1)\operatorname{erf}(\mu^{3/2}c)$ as in Ordinary.

Here is the deadline detail for the ordinary option. Use the smoothed upper bound on disagreement error in Ordinary §4 with budget range $[5n-N-\lfloor n^{3/4}\rfloor,5n-N]$. Its macro limit is zero. The comparison at a common N exactly dominates the error in each pair, including the extreme pair, since the remaining deadlines are both $5n-N$. Octaves (5) with $\ell=0$ shows the expected upper bound is $o(ms)$ for the extremes, and $o(s)$ for the first link. On any later link rebase by its left rotation. The observation then occurs at $N-l_i$ instead of N. Changing it back costs a uniform $o(1)$ times the nonfusion probability at $N-\max_i l_i$ (use the deterministic lower date $N-\lceil\gamma mr\rceil$). That probability is $O(s)$ by Octaves §4 with the same moving gap. This proves the uniform error claimed in (2). A separate $o(1)$ late-hit error at each launch would not justify (2).

Deterministically
$$
       F\mathbf1_{F\ge2}\le 2(F-\mathbf1_{f_0\ne f_m}).
$$
Consequently the expected number of ones contributed by rows of weight at least two in the **whole sample** is $o(qms)=o(m)$. Denote this number by E. Also the probabilities $p_i$ that one row equals the unit vector $e_i$ satisfy
$$
           \sum_{i<m}|p_i-\theta s|=o(ms).
$$
This argument requires no independence between links on the same sample.

## 3. Occupancy, rank and entry errors

Let K count coordinates i for which at least one row is $e_i$. There is a finite, field-independent sandwich
$$
                       K\le\operatorname{rank} B\le K+E .          \tag{3}
$$
Indeed the unit rows span K independent directions. Deleting the rows of weight at least two changes rank by at most E. By independence of rows
$$
 \frac{\mathbb E K}{m}=\frac1m\sum_i [1-(1-p_i)^q]
                         =1-(1-\theta s)^q+o(1)\to b,
$$
using the q-Lipschitz bound. Different occupancy indicators have nonpositive covariance since $1-p_i-p_j\le(1-p_i)(1-p_j)$. Thus $\operatorname{Var} K\le m$ and (1) follows from (3).

There is a sharp error statement for the unsampled row law. Approximate all possible rows by vectors in one fixed subspace of dimension at most d, measuring the expected number of changed entries. The optimum over any field, uniformly for $0\le d\le m$, is
$$
                         (m-d)\theta s+o(ms).                     \tag{4}
$$
At most d unit vectors belong to the subspace. Every remaining singleton row needs at least one edit. Conversely discard $m-d$ columns. In the sample, $o(m)$ entry changes cannot alter (1). The predictions are on the scale of the ones, which occupy a vanishing fraction of the whole rectangle.

## 4. A uniform scalar rank profile on a small cyclic group

Index the m columns cyclically only **after** computing B. For $z\in\mathbb Z/m$ form the Boolean diagonal
$$
               D_z(i,i)=\prod_{h=1}^q
                    (1-B_{hi}(1-B_{h,i+z})).
$$
It reports absence of a witness row at i against the shifted column. Then $D_0=I$ and simultaneously for every nonzero z
$$
               K\le m-\operatorname{rank}D_z\le K+E .             \tag{5}
$$
In fact, with $P_{ii}$ the indicator of **no** singleton at i, all the nonzero-shift diagonals are within E entry changes of the very same P. This follows by looking at singleton rows and then discarding all coordinates touched by rows of weight at least two. The estimate needs no union bound over z. It also holds when m is composite.

Thus the gap from zero tends to b uniformly in probability. Every active matrix in this construction is polynomial in n. In contrast to the full table in [Diagonal](../DIAGONAL.md), **averaged error over uniform sums is easy**: one can output P without seeing the sum, with average normalized rank error at most $1/m+E/m$. Preserving the exceptional sum zero is the essential additional demand.

## 5. What is still required of a local construction

Take odd m, $k=\lceil\log m\rceil$ and $s_0\asymp k^2$ a prime power. For each sampled B let $s_0+1$ separate cells receive summands of z. Use the model of [Masks §1](../MASKS.md), allowing all cells to know B. Suppose with probability tending to one we can satisfy its local list and error bounds, and the average stable rank fraction at zero is at least $1-o(1)$ while the average rank fraction at every nonzero sum is at most $\rho(D_z)+o(1)$ uniformly. Averages here are over decompositions for fixed B. Then, assuming the exchange obstruction used in Masks, Collatz follows. Indeed under failure choose a sequence of samples satisfying these requirements and (5) with gap at least $b/2>0$. This contradicts Masks with the entire cyclic group as the label set. For ordinary simultaneous direct sums [Posterior (2)](../POSTERIOR.md) alone gives the contradiction: the posterior difference is nonzero with probability $1-o(1)$ and the expected squared Hellinger cost is $o(1)$, incompatible with a fixed rank gap. No Tate assumption is needed for that case.

Conversely if all orbits converge then the identity-only construction satisfies these asymptotic requirements in probability. This is a criterion. The missing step is a local construction valid without assuming the vanishing. In particular (5) shows why compressing the *shape* of the profile on typical sums is insufficient.

## 6. Finite check

Run **python3 -B check_rank.py** in this directory. The program checks (3) over two fields and (5) for all 4096 Boolean matrices of size three by four. It then runs the discrete sampler at n equal to 1024. Output columns there are the target, K, E, ranks over the fields of orders two and three, and minimum and maximum nonzero-shift loss counts. Both samples have rank nine out of nine, with E larger than the width. These small examples do not distinguish the two limiting behaviors. In particular $5n$ has only a modest margin over $n/\mu$ at this depth relative to the clock fluctuations.
