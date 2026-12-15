# Moving-floor content recovers the full distribution of landing sites

**Proposed written theorem, using [MOVING](MOVING.md) and its stated sources.** The total length law holds against tests that vary arbitrarily with the absolute landing site, including indicators of a set of sites selected anew at each resolution. This also keeps a growing number of digits of the real intercept.

Keep the same $h,n,r,\mu,\gamma,C_*,K_{h,y}$ as in MOVING, so $h\to\infty$ and $D=n-h\to\infty$. Set
$$
       m=\lfloor n-4\log_2 D\rfloor,\qquad s=m-h.
$$
Choose v uniformly in $[0,1)$ and start from $x=\lfloor 2^{m+v}\rfloor$. Let $(Y,Z)$ record the first site below $2^h$ and the true log mark $z(x)$ of MOVING, using a cemetery value on a miss. Then for $0\le F\le 1$, vanishing at the cemetery value,
$$
 \boxed{\displaystyle
 \frac{\sqrt D}{C_*}\sum_y\int_{V_r(K_{h,y})}F(y,z)\,dz
                         =\mathbb E F(Y,Z)+o(1).}                    \tag{1}
$$
Here F can vary with the parameters subject only to a Lipschitz bound in z of $2^{h+o(D)}$ at each y, with the same bound on every line. Equivalently, one can allow a test of the **absolute** intercept $Y(1-2^Z)$ with Lipschitz constant $2^{o(D)}$ on the relevant range. Here $2^Z$ is bounded away from zero by simple-path packing, and the same bound up to a constant holds on the neighborhoods. A sequence formulation of (1) supplies uniformity over all tests with a specified sublinear exponent. In particular
$$
 \sum_{2^{h-1}\le y<2^h}
 \left|\frac{\sqrt D}{C_*}|V_r(K_{h,y})|-\Pr(Y=y)\right|\to0 .        \tag{2}
$$
No estimate relative to the probability of a single rare y is implied.

## 1. An earlier exact meeting test

Fix $0<\kappa<1/4$ and let $b=h+\lfloor\kappa s\rfloor$. In the rotated family of MOVING §1 take a fixed list of indices $k_i/\sqrt s\to u_i$ including $k_0=0$. Let E be the event that all arms give one identical triple (2) of MOVING on first landing below $2^b$. We assert
$$
 \mathbb E\big[F(Y,Z){\bf1}_E\big]
       =\mathbb E F(Y,Z)\cdot
         \operatorname{erfc}\left(\frac{c(\max_i u_i-\min_i u_i)}
                                          {\sqrt{1-\kappa}}\right)+o(1).
                                                                    \tag{3}
$$
The actual observation is taken much later, at $2^h$. The assertion is about its **joint law** with early coalescence. Marginal clock convergence would not give it.

To prove (3), take $0<\epsilon<\kappa/2$ and work at an auxiliary linear crossing with logarithmic height $N=b+\lfloor\epsilon s\rfloor$. Apply the landing-bin comparison of [COALESCENCE §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md) as in MOVING. Recenter the grades by $(m-N)/(2\mu)$ and divide by $\sqrt s$. At the auxiliary crossing the joint grade bins have, in mean over original cells of length $2^{m-N-\sqrt s}$ in the real variable $X=2^{m+v}$, the probabilities of the corresponding Brownian bins at time $1-\kappa-\epsilon$, with errors tending to zero. Use a finite box and bin width $\eta$.

For clarity, the following verifies the conditional assertion also at the two extreme ratios of h to m.

* If $s/m$ tends to a positive number, then $N/m$ is bounded away from zero and one, including when $h=o(m)$. Use the strict interior interval estimate of COALESCENCE up to just short of $(m-N)/\mu$ and then unconditional tightness for the final short time interval, as in MOVING. This gives the assertion for the fixed bins, since each limiting marginal has a density.
* If $s/m\to0$, condition on the same cells. For the strict interior path law, one can transplant each cell into a shorter octave of index $m'=\lceil 20s\rceil$. This step is needed because the conditional cell need not itself provide all bits through the crossing. Work on pieces where all $j_{k_i}$ are fixed. Discard cells meeting a breakpoint and pieces of v-length below $1/s$, at vanishing cost. For any fixed horizon $u_*s$ with $1/\mu<u_*<6$, the entire raw grade record is periodic in the real X on each such choice of dates, with period dividing
$$
 2^{\lceil u_*s\rceil+2+\max_i |j_{k_i}|}\,
                        3^{\max_i |k_i|}.
$$
Indeed $\lfloor 3^{k_i}2^{-j_{k_i}} X\rfloor$ changes by a multiple of the full required binary period. The piece in the shorter octave has room for this period and the full cell, since its length is $\gg 2^{m'}/s$. Translate the cell by an integer number of periods into it. On either cell log-uniform conditional measure differs from uniform by $o(1)$ in total variation. The raw grades on the transplanted interval have the uniform strict interior law of COALESCENCE §1, since the logarithm of its length divided by $m'$ tends to $(1-\kappa-\epsilon)/20$ in base two. If the least k is negative, rotation by that index changes the interval by an affine scaling bounded between $1/2$ and 2 on each date piece, with common recentering of the grades and times. After translation, unconditional tightness on the original octave from the common-tape proof in MOVING handles the final interval in mean over cells. The formula (5) of COALESCENCE for the crossing uses only the grade path, $m-N$ and a bounded phase. The transplantation applied to the raw path therefore suffices.
* General sequences follow by subsequences. In the conditional assertions a partial last cell or a seam interval of total probability $o(1)$ does not matter.

In each bin select the representative of [COALESCENCE §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md) at the cell endpoint and a fixed grade of the bin. This means using the floor of $2^{N-1+\{m+v+\gamma g\}}$ there, with its indicated crossing date. All actual landing states in that bin join this representative with the absolute clocks aligned, except at cost $O(\eta/\sqrt\epsilon)+o(1)$ for a selected bin on a bounded box. Indeed use the simultaneous test of MOVING §1, allowing $\lfloor\epsilon s/4\rfloor$ further dates, with the same conditional summation over choices of bin. A possible phase seam at the representative is harmless: the simultaneous test includes possible landing dates on both sides, and one may also discard cells close to that seam for the single representative in each fixed bin. This procedure takes place strictly above $2^b$. For the test F, up to this joining date the true path and the representative path before their common continuation incur log costs $O(s 2^{-b})$ in total, since all these dates are spent above $2^b$ and the number of dates is $O(s)$. Thus the absolute discrepancy in the F values is $o(1)$. This remains true if the common continuation never hits $2^h$, by the cemetery convention.

Write $B_\eta$ for equality of all selected bins in the box, and $G(I,\mathcal C)$ for the test at the later actual floor starting from the representative of bin I on cell $\mathcal C$. Its magnitude is at most one. By the conditional bin comparison we can evaluate the probability of $B_\eta$ and its F-weighted version using independent Brownian bin choices **from the cell**, meaning one joint Brownian vector independent of the cell, with its genuine coalescing dependence between coordinates. For each fixed I,
$$
   \mathbb E_{\mathcal C}G(I,\mathcal C)=p_{N,h}+o(1)
$$
for the same $p_{N,h}$, the F expectation from an independent log-uniform octave at $N-1$. Indeed upon using v in place of the endpoint the representative has precisely this law, by rotation. Changing back affects the integer with probability $O(2^{-\sqrt{s}})$: the change before taking a floor is that small except at the seam, and the real log-uniform representative has density $O(2^{-N})$ on the octave. This argument makes no regularity assumption on the dependence on y.

Consequently $\mathbb E(F{\bf1}_{B_\eta})$ and $(\mathbb E F)\Pr(B_\eta)$ differ by a quantity tending to zero as first s grows, then $\eta\downarrow0$, then the box expands, with $\epsilon,\kappa$ fixed. The same-bin event implies E outside the stated small exceptional probability. By MOVING §1 with floor b the limiting probability of E is the right-hand probability in (3). The limiting same-bin probability in the successive limits is the corresponding expression with $1-\kappa-\epsilon$ in the denominator under the square root. The difference vanishes with $\epsilon$. This proves (3).
## 2. A weighted upper bound that saturates

For $A>2$ let U count $|k|\le A\sqrt s$ with the same first $2^b$ triple as arm zero. Take it to be zero on a miss of the b-floor. On a hit of the h-floor we have
$$
               D_0(P_0(v))\ \ge U\ge1 .
$$
The first inequality holds because (2) of MOVING at the b-floor fixes the common continuation and both effective clocks. By the short test in MOVING (5), $\sqrt s/U$ on h-hits has bounded second moment, independent of A. Indeed the time $s/6$ up to integer parts and the initial grade offsets of size $O(\sqrt s)$ are too short to drop from the original octave to the b-floor, even by pure halving.

Pass to a subsequence where $\mathbb E F(Y,Z)\to p$. Expand the positive integer powers of $U/\sqrt s$ under the measure of density $F(Y,Z)$ on v. Equation (3), uniformly on each fixed box of scaled indices by the sequence criterion, gives convergence to the moments of $p$ times the probability measure of $M_A$ in MOVING §2, now with parameter $c/\sqrt{1-\kappa}$ in place of c. The mass converges as well. The variables are bounded in this fixed box. By (5) of MOVING the bound on the reciprocal allows us to integrate its singularity at zero by truncation. The variables are only needed on hits. Let A tend to infinity and use (4) of MOVING. We obtain
$$
 \limsup\sqrt s \int_{E_0} F(y,z)\,dz
              \ \le\ C_* p/\sqrt{1-\kappa} .
$$
In this line and below an integral over the disjoint union sums the copies. The change from the true mark Z to the slightly perturbed mark of $P_0(v)$ causes $o(1)$ in the normalized expression: the difference of the coordinates is $O(2^{-m})$ and the normalized reciprocal has bounded mean. Let $\kappa\downarrow0$.

The covering argument in MOVING §3 applies unchanged: its bad-site charge and the shifted image difference (7) require only $m-h\to\infty$, by their explicit bounds. In particular **the sets being integrated are literally covered** outside $o(1/\sqrt D)$ summed length. We have proved the upper bound in (1) for arbitrary nonnegative tests. For the reverse apply it to $1-F$ on the copies, again using zero on a miss. MOVING (1) supplies total mass one after normalization. This proves (1) and at the same time proves that the miss probability is $o(1)$. Indicators of any subset of the y's are allowed, so (2) follows by taking the positive and negative discrepancy sets separately.

## Consequences for the use of landing estimates

In particular (1) still holds after sending the entire copy indexed by y into a new label $b(y)$ and translating its coordinate by any real $a(y)$, if **multiplicity is kept**. Apply the test after this specified transformation. Actual continuations through any low region can thus be marked, including visits to 1 or to an unknown component, without any uniform estimate on their durations. The formulas do not estimate the loss incurred by taking a union after projecting several copies into the same line.

To see the distinction, for $h/n\to\theta\in(0,1)$ fold the tagged copies by continuing to the true orbit minimum and translating the log mark by that continuation. Keep all marks on one line. Their union has scaled length $\sqrt n\,|\cdot|\to C_*$ by MOVING (10) and its attaining rule: starts below $2^h$ cost $O(2^h r)$, and starts that never fall below the floor have log marks within $O(2^{-\delta h})$ of zero by packing. Thus the ratio of **union** length to **summed** length tends to $\sqrt{1-\theta}$. This is a forced amount of overlap at the chosen resolution, whether or not all integers reach one.
