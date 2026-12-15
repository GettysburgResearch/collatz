# One rational complex number at each date

**Proposed theorem with the inputs of [ADJACENT](ADJACENT.md).** One can discard the entire grade table when testing the reciprocal energy. Use just one complex number per site in its place, with rational real and imaginary parts. A single sequence of finite nonnegative rational numbers has a lower limit which vanishes exactly if Collatz holds. Both escaping components and extra cycles have explicit positive contributions. There is no assertion of a vanishing bound.

## 1. Finite test

Take positive integers n and any positive integer dates $t=t_n$ with $t_n/n^2\to\infty$, for example $t_n=n^3$. Let $\mathrm i^2=-1$ and use
$$
             z_n=\frac{n+\mathrm i}{n-\mathrm i}.
$$
At this n iterate the following rule for $y\ge3$,
$$
 \begin{split}
 F_0(y)&=1/y,\\
 F_{j+1}(y)&=F_j(2y)+
          \mathbf1_{\{y\equiv2\bmod3\}}z_n F_j((2y-1)/3),
 \end{split}
$$
omitting the second term when its index is undefined. Only finitely many initial values are required for the statistic
$$
 S_n=\frac{1}{1+n^2}\sum_{3\le y\le(3/2)^{t_n}} |F_{t_n}(y)|^2 .
$$
The upper endpoint may also be replaced by infinity. This is a triangular array, starting over with the displayed $z_n$ on each run. For $T(2x)=x,\ T(2x+1)=3x+2$, the grade $Q_t(x)$ is the number of odd departures. Thus $F_t(y)=\sum_{T^t x=y}z_n^{Q_t(x)}/x$.

Let $d_A$ be the natural density of a component. Put $\nu=\ln2-\tfrac12\ln3$. On an extra cycle let L be its least period and q the number of odd departures in that period. Then
$$
 \boxed{\displaystyle
 \liminf_n S_n
    =\lim_{N\to\infty}\frac1N\sum_{n=N}^{2N-1}S_n
    =\nu^2\left(\sum_{\mathrm{escape}}d_A^2+
             \sum_{\mathrm{extra\ cycle}}
                         \frac{L d_A^2}{(2q-L)^2}\right).}         \tag{1}
$$
If there are finitely many extra cycles, including none, $S_n$ itself has the indicated limit. In general, even the **mean absolute error** from this constant over each displayed range tends to zero. This formulation permits sparse angular resonances from arbitrarily long periods.

The phase approaching one is significant. At fixed nonzero angle the Fourier energy of a particular component can suffer cancellations. We obtain a fixed-angle statement too in §5. At the moving phase in (1) all the leading contributions within each component add with the same limiting phase. One comparison is the grade-difference norm of [PR 237, SQUARE][S], where the input includes trajectory corrections and every cycle disappears. The separation in (1) uses no frequency average at a given date. No estimate on an escape speed is needed.

## 2. A single trajectory at a small angle

Use the strict record decomposition (4)–(5) of [ADJACENT](ADJACENT.md), in particular [PR 231, RECORD_CONES (8)][R] on the signed source kernel $E_u(d,a)$. We recall that j from u is admissible if $22l-35Q_l(u)\le0$ for every $1\le l\le j$. Put $z=e^{\mathrm i\theta}$, $0<\theta\le\pi$, $m=(1+z)/2$ and $\sigma=\sin(\theta/2)$. Then $1-|m|^2=\sigma^2$. In (1) we have $\theta=\theta_n=2\arctan(1/n)$ and $\sigma^2=1/(1+n^2)$. The vector $\sigma F_t$ on $y\ge3$ is the sum, with coefficients $E_u(d,a)/u$, of
$$
   \sigma\sum_{\substack{0\le j\le t-d,\ j\ \mathrm{admissible}\\
                              T^ju=y}}
                    z^{a+Q_j(u)}m^{t-d-j}.                        \tag{2}
$$
We call (2) a packet. The coefficients at each u have absolute sum $O(1/u)$ and ordinary sum $\lambda_u/u$. The packets can be restricted to subintervals of j. On the part giving distinct endpoints their squared norm is bounded by
$\sigma^2\sum_{s\ge0}|m|^{2s}=1$.

A periodic part uses a cycle with $D=q-L/2\asymp L$. Set
$$
 f=e^{-\mathrm i q\theta}m^L,\qquad
 \mathcal K_{L,q}(\theta)=\frac{1-|m|^{2L}}{|1-f|^2}.
$$
At each y the times remaining $t-d-j$ start at some b and increase by L. The corresponding terms form a geometric progression of ratio f, with first magnitude $\sigma|m|^b$. The b's at different y are distinct nonnegative integers and number at most L. Consequently the squared norm is bounded by $4\mathcal K_{L,q}(\theta)$. At fixed L and q the function is bounded and tends to $L/(4D^2)$ as $\theta\to0$. Uniformity as the period grows requires more care.

## 3. Discrete control of the resonances

We claim with an absolute constant
$$
    \sup_{N,L,q}\frac1N\sum_{n=N}^{2N-1}
                \mathcal K_{L,q}(\theta_n)<\infty,                \tag{3}
$$
using $22/35<q/L<1$. Throughout this range $\theta_n\asymp1/N$ and consecutive angles have gaps comparable to $N^{-2}$. If $L>N^2$ then $|m|^L\le e^{-c}$ and the bound is immediate. Otherwise let $\delta=L/N^2\le1$ and $u_n=D\theta_n$. The expression is at most
$$
                C\frac{\delta}
                         {\delta^2+\operatorname{dist}(u_n,2\pi\mathbb Z)^2}.
$$
Indeed $|m|^L$ is bounded below, $1-|m|^L\asymp\delta$, and the argument of f is $-u_n$. For $L\le N$ the nearest multiple is zero and $u_n\asymp L/N$, giving $O(1/L)$. For $N<L\le N^2$ consecutive $u_n$ are spaced by at least $c\delta$. The sum in any nearest-multiple cell is at most $C/\delta$ by comparison with $\sum_{j\ge0}(1+j^2)^{-1}/\delta$. At most $C L/N$ such cells occur. This proves (3).

It follows that in the norm
$$
       \left(\frac1N\sum_{n=N}^{2N-1}\sum_{y\ge3}|G_n(y)|^2\right)^{1/2}
$$
the total contribution in (2) of $u>U$ is $O(U^{-c})$ for some $c>0$, uniformly in N. Here are the details for the infinite sum of roots. In an octave $Y\le u<2Y$, dates $j<\lfloor(\log_2 Y)/2\rfloor$ cost at most $C 2^{j/2}Y^{-1/2}$ each, even at a single n, since at most $2^j$ values give any one output and the absolute coefficient sum at u is $O(1/u)$. Summing gives $O(Y^{-1/4})$. For longer admissible durations, parity counting selects $O(Y^{1-c})$ values of u by the biased first $\lfloor(\log_2 Y)/2\rfloor$ bits. Apply (3) and the coefficient bound to each, then sum the octaves. The argument applies to all outputs or to any restriction of them. On a fixed finite set of components, with only finitely many cycle periods, the estimate holds for each n separately by boundedness of $\mathcal K$ for each of these periods. The same is true on all nonperiodic endpoints together.

## 4. Passing to the limit

First keep finitely many u and finitely many indices $(d,a)$ for each u. The cutoff $y\le(3/2)^t$ excludes none of their packets for t large enough. Indeed for a fixed u,
$$
 \frac{T^j u+1}{(3/2)^j}\longrightarrow0.
$$
On an odd step this ratio is unchanged. On an even departure from a positive even integer it falls by a factor at most $4/9$. Infinitely many even steps occur, since a run of odd steps exhausts the factors of two in $x+1$. This proves the assertion also for the maximum over $j\le t$ after division by $(3/2)^t$.

For fixed u outside the set E of roots admitting every j, only finitely many j are admissible, so (2) tends to zero in norm. For two packets from E in the same escaping component, common endpoints on their shared tail come at dates differing by a fixed integer and the grades there differ by a fixed integer. After dropping finitely many initial dates the inner product is of the form
$$
       z^b m^l \sigma^2
               \sum_{s=0}^{t-O(1)} |m|^{2s}
$$
or its conjugate, for fixed integers b and $l\ge0$. This tends to one, since $t_n\sigma^2\to\infty$ and $z,m\to1$. Different components do not intersect.

In a periodic component, ignore finitely many dates before cycle entry. At fixed y on the cycle let J be the last contributing date and $b=t-d-J$. Then $0\le b<L$ and $Q_J(u)=(q/L)t+O(1)$. Remove the common phase $z^{\lfloor(q/L)t\rfloor}$. The remaining value is
$$
       z^{O(1)}m^b\frac{\sigma(1-f^{t/L+O(1)})}{1-f}
                        \longrightarrow\frac1{2\mathrm iD},
$$
where the exponents indicated by the asymptotic notation are integers. Indeed $1-f=\mathrm iD\theta+O_L(\theta^2)$ and the power of f tends to zero. This gives a factor $L/(4D^2)$ in the squared norm.

Thus every finite truncation has a limit, using the square of the coefficient sum in each component with the factors just computed. The mean norm estimate of §3 and absolute summability in $(d,a)$ permit removal of both cutoffs. Cauchy–Schwarz bounds the mean absolute difference of the squared norms by the norm error times the sum of the two norms. Hence we obtain convergence in mean absolute error over $[N,2N)$. The limiting coefficients are precisely those of (1) by
$$
                   \sum_{u\in E\cap A}\lambda_u/u=\nu d_A
$$
from [RECORD_CONES (5)][R]. Without infinitely many extra cycles the same argument is pointwise in n. In general restrict to any finite set of whole components for a pointwise lower bound. Their energies add and converge separately. Increase this set and use the mean limit for the reverse bound on the lower limit. This proves (1).


## 5. What a fixed angle sees

Keep $z=e^{\mathrm i\theta}$ fixed, $0<|\theta|\le\pi$. Write $m_A(l,b)$ for the reciprocal mass of the ordinary synchronization class of label $(l,b)$ in [ADJACENT §1](ADJACENT.md), and $\Delta_1$ for the forward difference in b. Sum over all l on escape, and $0\le l<L$ on an extra cycle. Then
$$
 \lim_{t\to\infty} \sin^2(\theta/2)\sum_{y\ge3}|F_t(y)|^2
       =\frac14\sum_A\sum_l
            \left|\sum_b e^{\mathrm i b\theta}
                          \Delta_1 m_A(l,b)\right|^2 .            \tag{4}
$$
The convergence is locally uniform off zero. Every inner series converges absolutely. In the presence of an escape the limit is strictly positive for almost every angle. With either failure it is strictly positive for **every** sufficiently small nonzero angle, with the neighborhood allowed to depend on one component. Consequently one may also test for zero limits at the fixed phases $z_n$ in §1, taking t to infinity separately at each n.

Indeed $\mathcal K$ is uniformly bounded in all cycles on compact sets of angles off zero. Thus truncation in §3 is uniform on these sets. For finitely many roots and shifts, after alignment in the label group as in [ADJACENT (10)](ADJACENT.md), each packet is truncated at remaining time $s=t-O(1)$. The omitted tail in the grade transform is bounded by a geometric series in $|m|<1$. The grade translation used in alignment contributes a common phase at each endpoint and phase coordinate. Distinct endpoints on a given common tail give distinct phase coordinates, including in the cycle quotient. Each grade difference multiplies the transform by $e^{-\mathrm i\theta}-1$. This proves (4) after removing the truncations. To check absolute convergence within a phase, on escape its total reciprocal mass is bounded by (4) of ADJACENT and the summability of $\sum_{u\in E}1/u$. On any fixed cycle, (9) of that note is one step function divided by D plus an error with exponentially decreasing tails, with bounds allowed to depend on the cycle. Its grade difference has a finite sum norm uniform in the finitely many phases, independent of translations. Summing the absolute packet coefficients proves the assertion there too.

On a periodic component, (13) of ADJACENT gives limits $\nu d_A/D$ at $b\to-\infty$ and zero at $b\to+\infty$ in each phase, by dominated convergence on the staircase and vanishing of the square-summable error. Thus the continuous grade-difference transform at zero is $-\nu d_A/D$. On escape choose the phase of the anchor. Its nonzero summable mass sequence has grade bounded above by the corrected-height argument of ADJACENT §5. Its transform is nonzero at zero by positivity of total mass. In fact this phase in (4) is positive at almost every angle. After reversing grades and removing the leading monomial, its undifferenced transform is the boundary value of a function analytic in the open disk, continuous on the closed disk, with nonzero constant term. Such a function cannot vanish on a set of positive boundary length. Indeed the circular mean of the log modulus at radii approaching one and avoiding zeros is bounded below by the log modulus at zero, by factoring out the finitely many interior zeros and applying the mean value property to the zero-free factor. The contribution of each zero of modulus $\rho$ inside a circle of radius R to the difference of the two means is $\log(R/\rho)$, by expanding the log of $1-z$ inside the unit disk. Boundary zeros on a set of positive length would contradict the bound by Fatou applied to an upper constant minus the log modulus. This proves the almost-everywhere claim.

On either type of component, continuity at zero of the indicated fixed-phase transform gives strict positivity for all sufficiently small nonzero angles. Thus a nonempty component forces positive fixed-angle limits for every sufficiently large n in the sequence $z_n$. The formulas in §1 strengthen this observation by giving a nonzero normalized lower limit using only one finite date at each angle.

[Finite checks](one_phase.py) compare the single-phase iteration with direct trajectories, including the cutoff in §1, and verify the geometric packet bound over synthetic periods.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/SQUARE.md

