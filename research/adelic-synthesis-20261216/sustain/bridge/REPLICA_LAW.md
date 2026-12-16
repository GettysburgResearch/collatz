# Conditional transfer of the joint count law through successive windows

**PROPOSED, assuming the two binary pair bounds in [Two groups §1](../dual/TWOGROUP.md).** The real-line sampling, registration by date and grade, and use of lower grids are related to [Lean Assurance Lab 355, C1355–C1357](https://rstation.ai/problems/collatz/papers/355). We use the two independently translated copies from [Replicas §§2–3](../renewal/REPLICAS.md). Their martingale products already give a conditional comparison there. Here we transfer the **entire joint count law**, even if there are long periods of equal parities between different arms. No nonresonance assumption on the displacements is imposed. The key additional steps are a deterministic approximation of the conditional kernels and an orthogonality argument on the sets of equal coordinates. We take the two binary inputs as hypotheses without independent certification.

## 1. The statement

Use the shortcut map $T(x)=(3^{x\bmod 2}x+(x\bmod 2))/2$ and put
$$
 \alpha=\log_2 3,\qquad d=2-\alpha,\qquad
 \lambda=d/2,\qquad R\to\infty,\qquad N=R/\lambda,\qquad X=B2^R,\quad B\ge1 .
$$
Draw real x uniformly from $[c_1X,c_2X)$ for fixed $0<c_1<c_2$. For fixed k take
$$
 Y_i=\lfloor a_i(x+D_i)\rfloor,\qquad
 a_i=3^{M_i}2^{-\nu_i},\qquad |\log_2 a_i|=O(1),\qquad
 |M_i|=O(\sqrt N),\qquad 1\le i\le k ,
$$
where $M_i,\nu_i$ are integers and the $D_i$ may be real. Require all the unrounded launches to lie between fixed positive multiples of X. An additive displacement *after* scaling by $a_i$ corresponds to dividing that displacement by $a_i$ here. Let $p_i(l)$ be the number of odd departures in l steps from $Y_i$. Arm i enters at date $\nu_i$ with grade $M_i$. At a common date v after entry put
$$
 P_i(v)=M_i+p_i(v-\nu_i),\qquad W_i(v)=(2P_i(v)-v)/\sqrt N .
$$
Choose an integer date $T_1$ with $T_1/N\to r\in(0,1)$. Write $\mathbf W$ for the vector at that date. Its **full binary-period law** $\mathcal B$ is as follows. Take
$$
 M_*=\min_i M_i,\quad \nu_*=\min_i\nu_i,\quad
 y=3^{M_*}2^{-\nu_*}x
$$
uniform real over a full period of length $2^{T_1-\nu_*}$ in y, with the same $D_i$. This law is defined using only residue data, so the location of the period is immaterial. The period can exceed the ordinary shell by an exponential factor.

Let $A(x)$ be any test of absolute value at most one of a **fixed finite list** of integers
$$
       \lfloor b_jx+c_j\rfloor,\qquad |b_j|\le 2^{-\lambda T_1+o(N)} .
$$
The test, the coefficients and all launches can vary. For every bounded Lipschitz F on $\mathbb R^k$,
$$
 \boxed{\quad
   \mathbb E_x F(\mathbf W)A(x)
      =\left(\int F\,d\mathcal B\right)\mathbb E_x A(x)+o(1).
       \quad}                                                     \tag{1}
$$
Uniformity holds over F of bounded supremum and Lipschitz norms. In particular we may compare the joint positions to the full-period law even when the number of elapsed dates exceeds $\log_2 X$ by a fixed positive multiple of R. The input is still a uniform ordinary launch. Formula (1) does not assert a period approximation for the unscaled parity words.

Formula (1) also holds with uniform integer x. Indeed replacing real x by its floor changes each $Y_i$ by one of boundedly many integers. The pair bound [Two groups (2)](../dual/TWOGROUP.md) at grade gap zero gives actual counted merger of these variants by any sufficiently small fixed positive fraction of N dates with probability $1-o(1)$, using complete binary periods on each marginal. This also preserves (1) with the given lower tests since their floors change with probability $o(1)$ under this rounding.

## 2. The deterministic conditional kernels

On the full period reveal the fractional part of y, followed at calendar date v by the first $v-\nu_*$ low integer bits. For each active arm its value then has slope $3^{P_i(v)-M_*}$ in the unread quotient and integer intercept. This follows at entry by taking the floor, then by the shortcut recursion. On a complete period each new parity on every active arm is a predictable permutation of one common fair bit. One can append fresh unused bits to realize all subsequent finite residue calculations on binary Haar measure. When writing the corresponding real affine expression, we use
$$
             3^{P_i(v)}2^{-v}(x+D_i)+B_i(v) .                    \tag{2}
$$
Here $B_i$ starts with the floor error and is updated by $B\mapsto(3^e B+e)/2$ at parity e. It is known at that date, since the floor error is unchanged by varying the unread integer quotient. On the full period $\mathbb E|B_i(v)|\ll1+v-\nu_i$ by the unit mean multiplier. Hence outside mass $o(1)$ all these errors through $O(N)$ dates are bounded by $N^5$. All these facts hold also if x in (2) is replaced throughout a copy by $x+z$, with z revealed at the start.

We describe a kernel depending on just the date v, the grades and the fixed displacements. For $v\le T_1$ and $\mathbf w\in\mathbb R^k$ choose integers $p_i$ nearest to $(v+\sqrt N w_i)/2$, using a fixed convention. Write $p_*=\min p_i$. At date v use grades $p_i$ and binary states
$$
       3^{p_i-p_*}U+\operatorname{nint}(3^{p_i}2^{-v}D_i),
                  \qquad U\text{ binary Haar}.                  \tag{3}
$$
Here $\operatorname{nint}$ again rounds to the nearest integer. Negative exponents inside the rounding cause no difficulty. Let $u_N(v,\mathbf w)$ be the mean of F at the normalized exit positions at $T_1$ in this experiment. We will use the kernels for $-O(\sqrt N)\le v\le T_1$.

**Conditional approximation.** In the experiment of (2), with $p_i=P_i(v)$ and all arms active, the conditional expectation of F given the prefix differs from $u_N(v,\mathbf W(v))$ by $o(1)$ in $L^1$. This remains true when the same bits are used by another copy with its own translation $z'$, and both translations are revealed. The assertion is uniform in the dates.

To see this, write $x=x_{\rm low}+2^v3^{-M_*}U'$ on the prefix, where $U'$ is the unread quotient. In (3) take
$$
      U=3^{p_*-M_*}U'
            +\operatorname{nint}(3^{p_*}2^{-v}(x_{\rm low}+z)).
$$
This is conditionally Haar. The true states and (3) for matching indices have the same slopes and differ by integers of size at most
$$
                        |B_i(v)|+1+3^{p_i-p_*}.                 \tag{4}
$$
On the correction bound and $|\mathbf W(v)|\le K$ this has log size $O_K(\sqrt N+\log N)$. With equal initial grades, the pair bound of Two groups gives counted merger within $\lceil N^{3/4}\rceil$ further dates except with probability $o_K(1)$. If fewer dates are available, the centered counts change by $o_{L^2}(\sqrt N)$ over those dates separately. Thus the mean test error is $o_K(1)$. The tails of the positions cost arbitrarily little as K increases by the marginal binomial laws. This proves the approximation. Only the common origin $x+z$ entered the Haar translation. The kernel (3) is unchanged between the two copies.

**Spatial continuity.** For $\mathbf w,\mathbf w'$ at the same date, couple their two lists in (3) using the minimum grade of the combined list and one Haar U. This preserves each law since multiplication by three preserves Haar measure. For matching coordinates ordered by their initial grades, with gap $g\ge0$, the higher state is $3^g$ times the lower plus an integer c with $|c|\le 2\cdot3^g$ by the two roundings. The signed grade gap is a martingale. A reversal must pass through a tie. At its first tie, let $M_H,M_L$ denote the two gains from v to the tie, and $R_H,R_L$ their intrinsic additive corrections. Then $M_L=3^g M_H$ and the state difference at this tie is at most $2M_L+R_H+R_L$ in absolute value. All gains and corrections through $O(N)$ dates are at most $N^5$ outside probability $o(1)$, by the same first moments as in (2). Apply the pair bound at the tie using its current bounds. With probability $1-o(1)$ the arms merge within another $\lceil N^{1/4}\rceil$ dates, or the exit is sooner. On this event a reversal at exit has magnitude at most $\lceil N^{1/4}\rceil$ in grades. The failed event costs $o(\sqrt N)$ in expected reversed distance by Cauchy–Schwarz and the $O(N)$ second moment of the change of the signed gap. Consequently the mean absolute gap at exit is at most $g+o(\sqrt N)$, by the signed martingale identity. Uniformly on compact sets,
$$
     |u_N(v,\mathbf w)-u_N(v,\mathbf w')|
        \le \operatorname{Lip}(F)\sum_i |w_i-w_i'| +o(1) ,       \tag{5}
$$
using the sum metric. The $o(1)$ is uniform over the dates and bounded test norms.

**Time continuity.** Start (3) at v and look again at $v'\ge v$. The same conditional approximation holds at $v'$ in this experiment. Indeed the initial displacement term $3^{p_i}2^{-v}D_i$ in (3) has rounding error at most one, and the common Haar term with its prefix plays the role of the first term in (2). More explicitly, if $U=U_{\rm low}+2^{v'-v}U'$ the new common contribution before rounding at grade $P_i(v')$ is
$3^{P_i(v')-p_*}2^{v-v'} U_{\rm low}$ plus $3^{P_i(v')-p_*}U'$. Use its rounded prefix at the minimum current grade just as in (4). The displacement term has become $3^{P_i(v')}2^{-v'}D_i$. The same error estimates apply. Each centered increment from v to $v'$ has mean absolute size at most $\sqrt{(v'-v)/N}$ in position units. Hence (5) and the conditional comparison give
$$
 |u_N(v,\mathbf w)-u_N(v',\mathbf w)|
         \le k\operatorname{Lip}(F)\sqrt{(v'-v)/N}+o(1) .         \tag{6}
$$
Here one may truncate the intermediate positions to a large compact set and then send its size to infinity, or use the grade-gap proof of (5) directly without truncation.

In particular, after taking a subsequence, $u_N$ in scaled time $v/N$ converges uniformly on compact sets to a continuous u, Lipschitz in the spatial variables. Use constant extensions across vanishing end intervals. This follows by finite grids from (5)–(6). These conclusions hold for sequences of F with common bounds, passing also to a locally uniform limit of the terminal tests.

## 3. Two copies and the limiting martingales

First suppose $T_1\le\log_2 X-cN$ for some fixed $c>0$. Take $J=2^{\lambda T_1+o(N)}$ and z and $z'$ independent uniform real on $[0,J]$, independent of x. In each of two copies translate x by one of these values in all k inputs. Write $\mathbf W,\mathbf W'$ also for their processes, in time $v/N$, linearly interpolated. Use the full binary period in y, conditional on both translations. The error in any bounded prefix calculation from replacing the ordinary shell by this period is exponentially small. Indeed $3^{M_*}2^{-\nu_*}$ is bounded above and below by fixed positive constants by $|\nu_i-\alpha M_i|=O(1)$, so the available interval has length comparable to X. The required period is of length $2^{T_1+O(\sqrt N)}$.

From the latest entering date $v_0=\max_i\nu_i$ onward all $2k$ coordinates are martingales with jumps $\pm1/\sqrt N$ at their lattice dates. Take a subsequence on which their starting indices $(2M_i-\nu_i)/\sqrt N$ converge. At $v_0$ their positions differ from the starting indices by $o_{L^2}(1)$ by the binomial law. We can extend the paths constantly up to $v_0$ or omit an initial interval of length $o(1)$ if $v_0<0$. The laws are tight in the uniform path metric by the marginal fair-walk limits. Take any subsequential joint limit $(Z,Z')$ on $[0,r]$. We claim the following properties in the joint path filtration.

* Every coordinate is a continuous martingale with bracket $dt$.
* The cross bracket between any two coordinates is supported on the time set where their values agree. Between different copies every cross bracket is identically zero.
* With u from §2, the two processes $u(t,Z(t))$ and $u(t,Z'(t))$ are martingales ending at $F(Z(r))$ and $F(Z'(r))$ respectively, using the limiting F for varying tests.

Here and below statements about derivatives of brackets hold almost everywhere. For the second assertion consider any two coordinates. At each step their two increments have conditional product $C_v/N$ with $C_v=1$ for shared parities and $-1$ for mixed parities. The choice is known before reading the bit. Let $L_v$ mark steps on runs of $\ge b=\lceil N^{1/10}\rceil$ shared parities with equal entering grades, clipping to the common observation interval. Then
$$
        \sup_{w\le T_1}\frac1N\left|
         \sum_{v_0\le v<w}(C_v-L_v)\right|=o_{\Pr}(1).            \tag{7}
$$
**Alternative for this calendar.** [Block clock (1)–(2)](BLOCK_CLOCK.md) gives (7) directly with horizon $n=T_1$ when $T_1/N$ has a positive finite limit. Its bounds are uniform in the translations, so one may condition on them. Take interval indicators as weights. Changing the run threshold between $\lceil T_1^{1/10}\rceil$ and $\lceil N^{1/10}\rceil$ or marking whole runs changes at most $O(N^{1/10})$ steps per visit to gap zero, hence $o_{\Pr}(N)$ in total by the visit estimate there. For $T_1=o(N)$ the normalized sum is already negligible. This replaces the mixed-clock input **at this step**. For the separate affine pair bound at integer intercepts see [Clearing (1)](../orbit/CLEARING.md) with $P=0$. Neither substitution asserts a bound conditional on arbitrary initial high gaps.

The original derivation uses the block estimate of [Replicas (5)](../renewal/REPLICAS.md) and [Levels §3](../dual/LEVELS.md). Briefly, the signed grade gap moves as a simple symmetric walk at mixed dates. Its expected visits to $\{-1,0,1\}$ through $O(N)$ moves are $O(\sqrt N)$ uniformly in the initial gap. At a nonzero absolute gap g, l shared steps require divisibility of $(3^g-1)U+c$ by $2^l$ for a fresh Haar U, hence cost at most $2^{2+\log_2 g-l}$ by the parity bijection and the order at two. All such runs are $O(\log N)$ outside a vanishing exceptional set. Partition the dates into blocks of length $\lfloor N^{1/5}\rfloor$. The blocks touching those three gap levels contain only $o_{\Pr}(N)$ steps outside the long holds, by charging each visit b short steps and two boundary blocks. On blocks avoiding the levels, the expected absolute sum of C multiplied by avoidance is little-oh of the block length uniformly at block entry. Indeed use [Two groups (3)](../dual/TWOGROUP.md) for mixed indices at multiples of the block length divided by $\log^2 N$, rounding the spacing down. The union error is $o(1)$ at any fixed relative tolerance since the initial gap is $O(N)$ and the block length a fixed power of N. The remaining incomplete mesh interval costs little-oh of the block length by the shared-run bound. Summing absolute block errors gives (7), uniformly also at partial blocks.

For coordinates from different copies, outside the correction exception in (2) and the marginal tail $|2P_i(v)-v|>\sqrt N\log N$, a long hold beginning at grade p and date v requires
$$
        \operatorname{dist}\big(3^p2^{-v}(z-z'+D_i-D_j),
                              2^b\mathbb Z\big)\le 2N^5 .        \tag{8}
$$
In fact their state difference is an integer divisible by $2^b$, and (2) cancels x exactly. For any fixed $\eta>0$, $v\le T_1-\eta N$ implies $J 3^p2^{-v}\ge 2^{\lambda\eta N-o(N)}$ on the count bound. The fraction of z satisfying (8), with $z'$ fixed, is $O(N^5 2^{-b})$ for every such candidate $(v,p)$. Take the union over $O(N^2)$ candidates, without conditioning on the observed grades. The last $\eta N$ steps are harmless as $\eta\downarrow0$. Thus the scaled sum of L tends to zero between copies.

For the passage to the limit, include all interpolated partial sums of $C_v/N$ in the joint tight family, since they are 1-Lipschitz. Coordinate products minus these sums are martingales at grid times, and individual squares have the analogous compensator of elapsed time. Testing their increments against bounded continuous tests of the past passes these identities to the limit by the bounded fourth moments. By (7) every limiting compensator for a cross product is nondecreasing, with derivative at most one and supported on equal positions. For example on any closed subinterval of strict separation in the limit there are eventually no marked runs under a uniform almost sure realization of the path convergence. The compensators vanish between copies by (8). The limiting martingale identities identify them with the continuous quadratic covariations. This proves the first two assertions. For the third, use the conditional approximation in §2 at each fixed time against the same past tests. Compact convergence of the kernels and marginal tightness prove the conditional expectation identity for u, and it holds at all times by continuity. The filtration may be completed and made right continuous.

## 4. Orthogonality on sets of equal coordinates

We give details because zero cross brackets between the coordinates of the two copies would not, by itself, imply that arbitrary tests of the copies were uncorrelated. We use the spatial Lipschitz property from §2.

Write $Z_s=Z(s)$ and $M_s=u(s,Z_s)$. For $h>0$ put $\Delta Z=Z_{s+h}-Z_s$, $\Delta M=M_{s+h}-M_s$. There exist bounded deterministic measurable vectors $v_h(s,z)$ such that
$$
  \frac1h\int_0^{r-h}
   \mathbb E|\Delta M-v_h(s,Z_s)\cdot\Delta Z|^2\,ds
                        \ \longrightarrow\ 0 .                 \tag{9}
$$
We prove this for the first copy. The identical proof applies to the second.

Partition $\mathbb R^k$ into its finitely many sets of given equalities of coordinates. For a partition $\pi$ of the indices, denote by $S_\pi$ the set where the equalities occur precisely within its classes. Pick one representative per class, let $P_\pi$ project to those coordinates, and let $J_\pi$ repeat the representatives throughout the classes. There are $m=|\pi|$ representatives.

For each fixed $s>0$ the law of $P_\pi Z_s$ restricted to $Z_s\in S_\pi$ is absolutely continuous in $\mathbb R^m$. On this event the representatives were strictly separated throughout some $[s-1/n,s]$, $1/n<s$, by continuity. For each such n continue them from $s-1/n$ only to their first mutual contact, then use independent auxiliary Brownian increments for all representatives. If already tied, switch at once. Up to this stop they have identity bracket matrix by §3, so the extended increments constitute standard vector Brownian motion by the continuous martingale characterization. Their terminal law has a density even with a random initial vector, by the independence of these increments from the past. Take the countable union over n. Thus $ds$ times the restricted laws has an integrable density in $(s,P_\pi z)$.

Set $g_\pi(s,y)=u(s,J_\pi y)$, a spatially Lipschitz function with uniform constant. Use its spatial differential where it exists, and zero elsewhere, choosing a measurable version by difference quotients. On $S_\pi$ define
$$
           v_h(s,z)\cdot w
                =Dg_\pi(s+h,P_\pi z)\,P_\pi w .
$$
By the Lipschitz differentiation theorem in Euclidean space, for every fixed K the functions
$$
 Q_h(t,y)=\sup_{|w|\le K\sqrt h}
  h^{-1/2}|g_\pi(t,y+w)-g_\pi(t,y)-Dg_\pi(t,y)w|
$$
are bounded and tend to zero almost everywhere in $(t,y)$. In particular
$$
     \int_0^{r-h}\mathbb E\,
       \mathbf1_{\{Z_s\in S_\pi\}} Q_h(s+h,P_\pi Z_s)^2\,ds\to 0 .
$$
Indeed shift the integrable density just proved by h in time, extending by zero, and use continuity of translation in $L^1$ followed by dominated convergence. This time shift permits the use of the spatial differential at the *later* date.

For indices i,j in the same class, put $D_s=Z_i(s)-Z_j(s)$. The bracket of D has density between zero and four by §3 and gives zero mass to $\{D=0\}$ by the occupation formula for continuous martingales. Consequently
$$
 \begin{aligned}
 \frac1h\int_0^{r-h}\mathbb E\,
     \mathbf1_{\{D_s=0\}}|D_{s+h}-D_s|^2\,ds
 &\le 4\,\mathbb E\int_0^{r-h}\mathbf1_{\{D_s=0\}}
           \frac1h\int_s^{s+h}\mathbf1_{\{D_t\ne0\}}\,dt\,ds\\
 &\longrightarrow0
 \end{aligned}
$$
by differentiation of Lebesgue integrals. Thus in the spatial increment of u from $Z_s$ to $Z_{s+h}$ at time $s+h$, replacing the latter by $J_\pi P_\pi Z_{s+h}$ on $S_\pi$ costs $o(h)$ in integrated mean square. For the projected increment use the bound by $Q_h$ above. The tail $|\Delta Z|>K\sqrt h$ costs $O(h/K^2)$ in integrated mean square by the individual Brownian fourth moments and the Lipschitz bound. Sum over the finitely many partitions and let K increase. This gives the desired approximation to the spatial increment alone. Subtract its conditional mean given the joint past at s. The resulting increment is exactly $\Delta M$ by the martingale property, while the linear term already has conditional mean zero. Conditional centering is a contraction in mean square, proving (9).

Apply (9) also to $M'_s=u(s,Z'_s)$. The linear terms for the two copies have expected product zero at every s by their vanishing cross brackets. Their integrated second moments are $O(h)$. By Cauchy–Schwarz,
$$
        h^{-1}\int_0^{r-h}\mathbb E(\Delta M\,\Delta M')\,ds\to0 .
$$
For martingales the left side is the difference of the averages of $\mathbb E M_sM'_s$ over the last and first intervals of length h. By continuity this proves $\mathbb E M_rM'_r=\mathbb E M_0M'_0$. Initial positions are deterministic in the limit. In particular the cross moment of the two exit tests is the square of their marginal mean.

## 5. One short window

Let $\mathbf W_z$ be the normalized exit from the launches translated by z. For fixed z the complete-period law is unchanged by this common translation, by periodicity of the joint count test. Therefore §§3–4 imply
$$
     \mathbb E_x\left|
       \mathbb E_z F(\mathbf W_z)-\int F\,d\mathcal B\right|^2=o(1)
                 \qquad (T_1\le\log_2 X-cN).                    \tag{10}
$$
Indeed the first moment has the indicated value up to exponentially small error. The second moment uses the two translated copies, and on every subsequence the preceding compactness argument gives a further subsequence on which the difference from the squared first moment vanishes. For complex tests use real and imaginary parts separately.

Choose J as in §3 with $J\max|b_j|=o(1)$, decreasing its logarithm by $o(N)$ if needed. We have $J=o(X)$ because $r<1$. Translating x by z changes the normalized source integral by $O(J/X)$ at its ends. Each lower floor changes on a fraction $O(J|b_j|+J/X)$ by counting its discontinuities, uniformly in z. This applies without regularity of the test A. Thus (10) proves (1) in this range. It also holds with F the indicator of any fixed rectangle whose faces have limiting marginal mass zero, by Lipschitz approximation and the marginal normal limit. In particular this applies to rounded selection grids of fixed mesh in the normalized positions.

## 6. Continuing through an arbitrary fixed fraction

We prove (1) by induction on the number of windows. Divide the desired duration into finitely many pieces with positive limiting lengths in N units, each less than one quarter of the **remaining log height above B at its start** in unscaled units. This is possible since $r<1$, for example by equal limiting lengths small enough that each piece is less than $(1-r)R/4$. Round internal cut dates to even integers. The one-piece case follows from §5. We detail the first cut q, supposing the result after this cut. In particular $q\le R/4$ and $T_1-q\gg N$.

Take a finite grid of positions in $[-K,K]$ of mesh at most $\delta$, rounding each position times $\sqrt N$ to an integer l. For each i insert candidate lower arms at
$$
        \left\lfloor 2^{-dq/2+[l]_d}(x+D_i)\right\rfloor,
 \qquad [l]_d=l-d\lfloor l/d\rfloor .
$$
Their initial grades and dates are
$$
      q/2+\lfloor l/d\rfloor,\qquad q+2\lfloor l/d\rfloor-l .
$$
They begin within $O_K(\sqrt N)$ dates of q and have initial positions $l/\sqrt N$. Choose for each i the nearest grid position to its original $W_i(q)$, clipping at the extremes. The selection events are rectangles at the earlier date with a fixed finite set of boundaries up to vanishing rounding.

We may replace the original arms at $T_1$ by the selected lower arms with probability of error at most
$$
                  o_{K,\delta}(1)+O(\delta)+\epsilon_K ,
                    \qquad \epsilon_K\longrightarrow0 .         \tag{11}
$$
Here $o_{K,\delta}(1)$ tends to zero as N grows with grid fixed, and the constant in $O(\delta)$ may depend on the limiting cut dates. To check this use complete periods through $q+\lfloor\eta N\rfloor$ for a small fixed $\eta>0$ with this date below both $T_1$ and $R/2$. In the original y coordinate all new starting grades and dates exceed $M_*,\nu_*$ and have the required odd slopes after registration. By the marginal tails at q, leaving the grid costs $\epsilon_K+o(1)$. By date $q+\lceil N^{3/4}\rceil$ every arm is active and in the intervening period each has changed its centered position by $o_{\Pr}(1)$ from q or its grid entry. This follows by the marginal binomial estimates for a fixed grid. All corrections in (2) are bounded by $N^5$ with probability tending to one, also on the grid. At this comparison date each selected arm has grade gap at most $(\delta+o(1))\sqrt N$ from its original outside the charged events. The two arms share the same base $x+D_i$. At gap g the relative intercept divided by $3^g$ is thus at most the sum of their correction bounds. Apply the pair estimate at the comparison date for the already selected arm, using the remaining $\gg_\eta N$ fresh bits. This proves (11) since agreement of grades and values persists. No estimate is needed on the actual paths beyond the period horizon once they have merged.

For each fixed choice of the k lower indices, the product of A with F of their terminal positions is a test of the permitted floors at date q. Indeed the lower trajectories are determined by their integer starts, of slope $2^{-\lambda q+O(1)}$, and the original A has still smaller slopes. Apply §5 at date q to factor off the probability of that choice. Up to (11) and $o(1)$ for this fixed grid, the result is the sum of the selected lower integrals with deterministic weights equal to the selection probabilities in the full-period experiment at q.

For each lower integral set
$$
      x'=2^{-dq/2}x,\qquad D_i'=2^{-dq/2}D_i,\qquad
      X'=2^{-dq/2}X,\qquad N'=N-q .
$$
The new initial grades and dates are obtained by subtracting $q/2,q$. The new duration $T_1-q$ has limiting ratio to $N'$ in $(0,1)$, and the same hypotheses hold with $R'=R-\lambda q$. Multiply the resulting positions by $\sqrt{N'/N}$ to keep the normalization of F. The slopes in A become at most $2^{-\lambda(T_1-q)+o(N')}$, so the induction hypothesis applies. The lower integral factors into $\mathbb E_x A(x)$ times the appropriate full-period average of F, up to $o(1)$.

For clarity, the weighted sum of those lower full-period averages equals $\int F\,d\mathcal B$ up to the same bound (11) times a constant depending on $\|F\|_\infty$, plus $o(1)$. To see this, do the entire first-cut comparison with $A=1$ on a second shell of height $\widetilde X=2^{10N}X$ keeping **all** launch coefficients and $D_i$ unchanged, and $\widetilde B=2^{10N}B$. All the initial and lower positions on this shell use complete periods with exponentially small end errors through $T_1$. The shifts remain admissible because $D_i=O(X)$. The left integral there gives $\int F\,d\mathcal B+o(1)$, the short-window factorization at q uses the very same selection probabilities, and each lower integral gives the very same lower full-period law. This comparison avoids assuming independence of successive binary prefixes under a change of physical scale.

Combining the two shell comparisons and sending $\delta$ to zero and K to infinity after the large-N limit proves the induction step and (1).

### Scope

This argument concerns the unconditioned ordinary shell and its joint tests with lower floors. The comparison depends on an error tending to zero, and gives no bound on one prescribed launch. The possible sticking between different displacements within one binary copy remains present in $\mathcal B$. Treating those coordinates as independent in (1) would generally give a different answer.

