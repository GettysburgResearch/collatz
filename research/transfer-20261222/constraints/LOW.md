# Word counts in any fixed interior band of actual orbits

**PROPOSED.** This note uses [ROWS](../ROWS.md) and [Words](WORDS.md). Its estimate for interior bands also uses [Precision](PRECISION.md). Both arithmetic inputs use the classical p-adic Subspace Theorem.

Take either the first N **odd departures** of any fixed escape, or a full period with N odd departures on primitive positive cycles with $N\to\infty$. Write $x_i$ for the odd states, $h_i=\log_2 x_i$, $\gamma=\log_2 3$. Heights tend to infinity, along the escape or uniformly along the sequence of cycles. The latter follows since any given state determines its whole cycle.

Fix a finite list of nonempty binary words, $\epsilon>0$, $0\le a<b<1$. Call a date successful if every listed word occurs at least $h_i^{1-\epsilon}$ times wholly inside the bit positions
$$
             a h_i\le j\le b h_i .                              \tag{1}
$$
Number positions from zero at the right, reading words left to right with overlap allowed.

* At least $(1+b(\gamma-1))/\gamma-o(1)$ of the N dates are successful. At $b=1/2$ this is about **81.55 percent**. No growth rate or spread hypothesis is required.
* In the high window formed by the first $\lfloor b h_i\rfloor$ leading bits, the corresponding fraction is $1-o(1)$, using [Words](WORDS.md) alone.
* The first conclusion improves to $1-o(1)$ in any setting in which the local test used in §4 holds at full density.

These are necessary conditions. They leave the halving count of the current odd step undetermined. For comparison, the estimates in [AdaptiveWindow][AW] concern bands at **fixed** distances from the bottom, and [Simple][Si] gives much stronger frequency control at depths on the order of the logarithm of the number of states from the top.

## 1. An interior version of the change bound

Let $0<r_0<r_1<r_2<r_3$ and $\kappa>0$ be fixed. In rows $3^q k$ with $0\le q<\kappa H$, k any positive odd integer with $k\ge 2^{r_3H}$, all but $o(H)$ rows have the following implication as $H\to\infty$, uniformly in k.

$$
 \begin{gathered}
  \text{At least one change at a bit index in } [r_1 H,r_2 H]\\
  \Longrightarrow\quad
  \text{at least }H^{1-\epsilon}\text{ changes in }[r_0 H,r_3 H].
                                                               \tag{2}
 \end{gathered}
$$

The lower bound on k ensures that the board covers the whole window. A fixed power of two in k can always be removed by shifting the four boundaries by a bounded amount and using slightly wider inner and narrower outer intervals.

We explain the extension of [ROWS §§3,6–7](../ROWS.md). Use finitely many root boxes Q with $x=u$ in the outer window, of widths $T\asymp H$ and time length $\beta T$ as there, covering the inner window with an interior margin $\rho T$ in x for a fixed small $\rho>0$. Such boxes can be chosen by subdividing $[0,\kappa H]$ in equal time bands with widths T small enough compared to both margins, and taking overlapping intervals in x. Keep the roots a positive multiple of H away from the outer edges. In [ROWS §1](../ROWS.md) use the extended board $0<u<t+\log_3 k$ as in [Words §3](WORDS.md). For nonintegral t a change on row $\lfloor t\rfloor$ at i gives a point $u=(i-1)/\gamma$ outside the open triangles, from the right endpoint of its run and disjointness of the run intervals, including the case of an empty interval. Thus in at least one root the quantity $g(t)$ of [ROWS §6](../ROWS.md), T minus the largest length covered by a single triangle, is at least $\rho T$.

The root need **not** be admissible. On the time subset with $g(t)\ge\rho T$, the sum over dyadic depths of the lengths of times with no admissible child over the time band is $O_\rho(T)$. Indeed in the second rule of §6 there, use just the finitely many ranges $8R\le g(t)<16R$ with $16R\ge\rho T$. Take the entire time interval at cost $O_\rho(R)$ for each. The strip argument applies unchanged. A triangle of age and section length at least $10r$ meeting the strip yields a protected child by disjointness alone. Otherwise the integrated obstruction cost over all finer scales in that strip is $O_\rho(R^2)$ by area packing. The coarser scales cost $O_\rho(R)$ in integrated depth. The estimate from admissibility controlling times of near-total cover is therefore unnecessary here.

For any $\zeta>0$ a fixed finite depth cutoff leaves at most $\zeta T$ such times having no child at any depth up to the cutoff, by the summed bound. Assign the first available admissible child, once for each band, stopping on that band. This gives disjoint time bands with widths still comparable to H. Apply [ROWS §§6–7](../ROWS.md) inside each chosen child with exponent strictly between $\max(0,1-\epsilon)$ and 1 and arbitrarily small fixed exceptional fraction. The boundaries counted there are within bounded distance of points in the root and thus strictly in the outer window for large H. Summing over finitely many roots, sending the exceptional fractions to zero and using that each integer row occupies a unit time interval proves (2).

## 2. Selecting high segments of bounded length

In shortcut time the state changes by $x\mapsto x/2$ or $(3x+1)/2$. A shortcut segment with N odd departures, ending at the next odd state, has total duration at most $h_0+\gamma N+o(N)$ on an escape by summing the log recurrence. On a cycle the duration is $\gamma N+o(N)$ since the initial and final heights coincide. All shortcut heights differ by at most one per step. On a cycle start at a minimum and repeat as many periods as desired. Thus any argument with loss $o(N)$ over a long segment can be carried out with the initial height negligible relative to the total number of odd departures. Statistics per period are unchanged.

Here is a precise selection rule. Given a positive proportion of marked odd dates and any sufficiently small fixed $\lambda>0$, one can find, along a subsequence, shortcut chunks with first height $H\to\infty$, duration $\lfloor\lambda H\rfloor$, and $\gg_\lambda H$ marked odd dates. The same holds after discarding a bounded number of the last odd dates of each chunk.

For an escape ignore an initial finite segment. Partition **backwards** from the end by taking chunks of duration $\lfloor\lambda H'/4\rfloor$ from an endpoint of height $H'$. Stop when there is insufficient room. If the remaining length is L then $L<\lambda(h_0+L)/4$, hence $L=O_\lambda(h_0)$. Take the finite starting point of the escape high enough that all chunks have positive length. On a cycle perform the same partition over enough repetitions that this is negligible. Each complete chunk has first height H comparable to $H'$, length at most $\lambda H/2$, and length $\gg_\lambda H$ for large H. Since total shortcut duration is $O(N)$ and low heights are negligible, some complete chunks with heights tending to infinity have the asserted proportion of marks. Extend those chunks to duration $\lfloor\lambda H\rfloor$ using the actual continuation. This retains all but a bounded number of their original marks even after discarding a bounded number of odd dates at the end. The extended heights lie in $[(1-\lambda)H,(1+\lambda)H]$. When marks require a bounded number of designated successors inside the original sample, keep that requirement in their definition.

The high-window assertion follows already from this rule. If a fixed word has a positive proportion of failures, select a chunk containing $\gg H$ failures with $\lambda<b/4$. Start at its first odd date, and take all m odd dates in the chunk. Then $m\asymp H$ and $m\le\lambda H$. Every state exceeds $2^m$ and its first m digits fit in the high window. [Words](WORDS.md) with $\epsilon/2$ contradicts the failures. A finite union proves the simultaneous version.


## 3. A sparse low window forces a dyadic approximation

Suppose any positive proportion of odd dates are marked, each with fewer than $h_i^{1-\epsilon}$ copies of a fixed W in (1). Fix $a<\sigma<\theta<b$. We prove that on a further positive proportion, for **one fixed positive integer D**, there are integers $c_i$ with
$$
      D x_i\equiv c_i\pmod {2^{\lfloor \theta h_i\rfloor}},
        \qquad |c_i|\le 2^{\sigma h_i}.                            \tag{3}
$$
All claims about positive proportions here permit passing to subsequences of samples. The marks may be a selected subset of the failures.

Use the stationary circle argument in [Words §§1–2](WORDS.md) with these marks on the odd clock. It gives D, a finite list $\Lambda$ of pairs $(u,j)$, a positive margin $\eta$, and a positive proportion of **designated** dates i such that i and all $i+j$ for these pairs are marked. For each $z\in\mathbb T$ with $\|Dz\|\ge1/4$ some listed pair puts $2^u3^j z$ inside the open dyadic interval of prefix $1W$ with margin $\eta$.

We show that on all but $o(N)$ designated dates, the distance of $D x_i$ from the nearest multiple of $2^{\lfloor \theta h_i\rfloor}$ is at most $2^{\sigma h_i}$. Otherwise select chunks by §2 on the designated dates violating this inequality, with $0<\lambda<\min(\sigma-a,b-\theta)/100$. Ignore the last $\max j$ odd dates, so all relevant successors are inside. Let k be the first odd state in a chunk, and number its odd states by $q=0,1,\ldots$ starting there. Write $s_q$ for elapsed shortcut time since k. Omitting the offset in the global index, one has
$$
       2^{s_q}x_q=3^q k+C_q,\qquad
              0\le C_q< 2^{s_q}3^q\le 2^{(1+\gamma)\lambda H}.
                                                                 \tag{4}
$$
This follows by summing over the odd steps, using distinct powers of two in the numerator and coefficients at most $3^q$. Here $H$ is the first shortcut height of the chunk.

For each violating q there is a cut t with $\sigma h_q\le t\le \theta h_q$ and $\|D x_q/2^t\|\ge1/4$. Indeed if the norm stays below $1/4$ at each such integer cut then the nearest multiples coincide on neighboring cuts, by comparing distances with their spacing. The lowest such cut gives distance at most $2^{\lceil\sigma h_q\rceil}/4$, a contradiction. By (4) the norm of $D3^q k/2^{t+s_q}$ is greater than $1/8$ for large H, so the first three bits below this cut are not all equal. In particular there is a change in the inner interval of (2) with parameters
$$
     (r_0,r_1,r_2,r_3)=(a+(\sigma-a)/3,a+2(\sigma-a)/3,\theta+(b-\theta)/3,\theta+2(b-\theta)/3),\qquad\kappa=2\lambda .
$$
Indeed $(1-\lambda)H\le h_q\le(1+\lambda)H$ and $0\le s_q\le\lambda H$. Apply (2) to the rows with multiplier $Dk$ using $\epsilon/2$ in place of $\epsilon$. After stripping the fixed power of two from D, the seed is at least $2^{(1-\lambda)H}$, more than sufficient for the board. The positive proportion of violations in the chunk supplies one such q with at least $H^{1-\epsilon/2}$ changes in the outer interval.

For each such change at index l put $z=3^q k/2^{l+1}\pmod1$. The circle test applies to z and gives $(u,j)\in\Lambda$. By (4) at the target row, $x_{q+j}/2^{l+1-u-s_{q+j}}$ is within $o(1)$ of $2^u3^j z$ on the circle, uniformly since $l\ge r_0 H$. Hence it has prefix $1W$ after the radix point. All these digits are in (1), since $l\le (b-(b-\theta)/3)H$, $l\ge(a+(\sigma-a)/3)H$ and each shift $s_{q+j}\le\lambda H$. Distinct indices l assigned to the same pair give distinct copies. But every target row is marked, giving a total of at most $O_\Lambda(H^{1-\epsilon})$ changes. This is impossible for large H.

Taking least absolute residues now proves (3) on a positive proportion of the original marks.

## 4. Counting the failures

Fix $a<\sigma<\theta'<\theta<b$. By [Precision](PRECISION.md) the proportion of odd dates admitting any test
$$
     v_2(D x_i-c)\ge\theta' h_i,\qquad 1\le D\le 1+h_i,\qquad |c|\le 2^{\sigma h_i}
$$
is at most $(1-1/\gamma)(1-\theta')+o(1)$, by using $\sigma$ as the coefficient exponent in that result.

If the simultaneous failure fraction exceeded $(1-1/\gamma)(1-b)$ by a fixed amount on a subsequence, choose $\theta',\theta$ sufficiently close to b. A positive proportion of failing dates would admit no such test. Some particular word would fail on a positive proportion of those dates. Mark precisely these. Equation (3) gives the excluded test on a positive proportion of the marks since $\lfloor\theta h_i\rfloor\ge\theta'h_i$ at high dates and the fixed D is then at most $1+h_i$. This proves the assertion. The same argument preserves any larger simultaneous success fraction supplied by the local arithmetic input.

[AW]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/ADAPTIVE_WINDOW.md
[Si]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/SIMPLE.md
