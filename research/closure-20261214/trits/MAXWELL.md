# A uniform Maxwell law at every ternary target

**Proposed written theorem with the analytic inputs below.** This is the strict inverse law in **absolute intercept** coordinates. Targets may move arbitrarily fast with the precision. Even a trit target of infinite stationary density is allowed. We obtain an exact constant in every fixed positive finite order of the grid entropy, including Shannon entropy.

The model for the result is [PR 230, MAXWELL][M], which proves the limiting law of a local mass in the log residual at a **fixed ordinary first-hit target**, with an exact grid formula for a short range of orders above one. Its proof uses [COALESCENCE][C]. We use the precritical flow from that argument, with the dependencies there including the Subspace Theorem. We also use [BLOCKLAW](BLOCKLAW.md), [the two low-digit tests](DECODE.md#1-two-deterministic-tests-of-a-low-binary-block), and [the adaptive passage coupling](STOP.md). The bounds allowing all entropy orders are in [ENTROPY](ENTROPY.md) and [COVER](COVER.md). These are source-qualified written inputs. We have not independently reverified their full dependency chains.

The main issue here is conditioning on a **rare terminal event of prescribed grade**. On an interval of absolute length one at the target, one grade has probability of order $1/\sqrt N$ in the relevant sum. An additive $o(1)$ approximation to that event could lose all its mass. We use a conditional lower approximation, then recover equality in the limit from the single-grade local limit theorem.

[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md

## 1. Statement and notation

Put $\alpha=\log_2 3$, $\mu=1-\alpha/2$ and $\rho=1-22\alpha/35$. As in BLOCKLAW use outward bits $e_i$, with count $q_t$ and
$$
    S_t=t-\alpha q_t,\qquad A_t=2^{-S_t},\qquad D_t=22t-35q_t .
$$
A strict word has $D_t>0$ at every nonempty prefix, equivalently $S_t>\rho t$. A legal inverse word $w$ at $y$ follows the maps $x\mapsto 2x$ and $x\mapsto(2x-1)/3$ on zero and one, with the division required to be integral in the trits. For the endpoint $y_w$ and intercept $\beta_w$,
$$
       y=A_w y_w+\beta_w,\qquad
       \beta_w=\tfrac12\sum_{i=1}^{|w|}e_i A_{i-1}\in[0,C_0]
$$
on strict words, for an absolute integer $C_0$. Over the positive integers $T$ denotes the forward shortcut and $Q_t(x)$ its cumulative count of odd departures.

For a unit $y\in\mathbb Z_3$ let $\nu_y$ be the measure $\mu_y$ of [TERNARY_TRACE §1][T], of mass $\Lambda(y)\asymp1$. It is the weak limit as $t\to\infty$ of the sum of $A_w\delta_{\beta_w}$ on legal strict words of length $t$. At a positive integer root it equals $\Lambda(y)$ times the law of $Z=\beta_\infty$ under $P_y^\circ$ of BLOCKLAW. Indeed the finite raw measures have limiting prefix law as in [LADDER §2](../algebra/LADDER.md), agreeing with the last-minimum conditioning in BLOCKLAW §3. The remaining intercept after any common initial $l$ letters of two strict words differs by at most $C_0 2^{-\rho l}$.

**Theorem.** Take $Z\sim\nu_y/\Lambda(y)$ and $r=2^{-N}$. As integer $N\to\infty$, jointly with the position,
$$
 \boxed{\quad
 \left(Z,\left(\frac{\nu_y(Z+rI)}{r\sqrt N}\right)_I\right)
          \quad\sim_{\rm law}\quad
           (Z,(|I|\,V)_I),\qquad
 f_V(v)=\frac{4\mu^{3/2}}{\sqrt\pi}v^2e^{-\mu v^2}{\bf1}_{v>0}.
 \quad}                                                            \tag{1}
$$
Here $V$ is independent of $Z$ on the right, and the same $V$ appears for any fixed finite list of bounded intervals. The difference of expectations of bounded Lipschitz tests tends to zero uniformly in $y$. The interval on the left can also be the cell of any grid of mesh $r$ containing $Z$, with length factor one on the right.

For these grids let $p_J=\nu_y(J)/\Lambda(y)$ and $u_N=2^{-N}\sqrt N$. For every fixed $0<s<\infty$,
$$
 \boxed{\qquad
 \frac{\sum_Jp_J^s}{u_N^{s-1}}
          =\Lambda(y)^{1-s}
              \frac{2\Gamma((s+2)/2)}{\sqrt\pi\,\mu^{(s-1)/2}}+o_s(1).
 \qquad}                                                          \tag{2}
$$
For $s\ne1$ the base-two Rényi entropy thus equals $N-\tfrac12\log_2 N+\log_2\Lambda(y)$ plus $\log_2\mathbb E V^{s-1}/(1-s)+o_s(1)$. At one the constant after $\log_2\Lambda(y)$ is $-\mathbb E\log_2 V+o(1)$. All the errors are uniform over targets and grid shifts. Order zero requires additional control near vanishing local mass.

## 2. A density from a strip of grades

Take $M=N+\lfloor N^{1/3}\rfloor$. For $j\ge0$ define
$$
 t_j=\lfloor M+\alpha j\rfloor,\quad S_j^*=t_j-\alpha j,\quad
 \theta_j=M-S_j^*,\quad J_M=M/(2\mu),\quad a_j=(j-J_M)/\sqrt M .
$$
Thus $M-1<S_j^*\le M$. Let $I_j(v)$ be the indicator of the union of the intervals
$$
                (\beta_w-2^{-S_j^*},\ \beta_w]
$$
over strict legal words of length $t_j$ and count $j$. Only $t_j<M/\rho$ can contribute. We may replace $y$ by any positive representative greater than $C_0+3$ agreeing in at least $\lceil M/\rho\rceil+1$ trits. For such a representative put
$$
                    x_j(v)=\lfloor 2^{S_j^*}(y-v)\rfloor .
$$
The test on $[-1,C_0+1]$ is exactly $T^{t_j}x_j(v)=y$ with count $j$ and strict reverse word. Thus the component intervals are disjoint for fixed $j$. Here and throughout, endpoints of intervals used in Lebesgue integrals have no effect.

For an iid fair walk with increments $1,1-\alpha$ let
$$
  p(\theta)=\Pr\{\text{every nonempty partial sum is }>\theta\},
   \quad 0\le\theta<1,\qquad
  D_M^*(v)=\sum_{j\ge0}p(\theta_j)I_j(v).
$$
Write $g_s$ for the centered Gaussian density of variance $s/(4\mu^3)$. For any nonnegative bounded Lipschitz test $f$ on $[-1,C_0+1]$,
$$
 \begin{split}
  \int f I_j
       &=\frac{\nu_y(f)}{\mu\sqrt M}g_1(a_j)+o(M^{-1/2})
                                            &&(|a_j|\le R),\\
  \int I_j &\ll_P M^{-1/2}(1+|a_j|)^{-P}
                                            &&(P>0).               \tag{3}
 \end{split}
$$
The first line holds uniformly for fixed $R$ and bounded Lipschitz norm. Indeed use the **marked** convolution $U=K*J$ of [TERNARY_TRACE (3)–(4)][T]. At the strip grades $t_j=M/\mu+O_R(\sqrt M)$ and $j-t_j/2=\mu a_j\sqrt M+O(1)$. The ordinary binomial local limit gives $g_1(a_j)/(\mu\sqrt M)$ up to $o(M^{-1/2})$ for any fixed shift of time and count. The tails of $J$ are summable with all polynomial weights in bounded Lipschitz norm. For shifts of time at most $t_j/2$ the binomial is $O(M^{-1/2})$, so one may first truncate the shifts. For the second line use the binomial upper bound with arbitrary polynomial decay as in ENTROPY (5), since $M\le t_j\ll M$ on contributing grades. Smearing a word over its displayed interval costs at most $2^{1-M}\operatorname{Lip}(f)$ per unit mass.

We need an approximation also for tests on the much finer scale $r$. Uniformly for $|f|\le1$ and $\operatorname{Lip}(f)\le C2^N$,
$$
                  \int f D_M^*=\nu_y(f)+o_C(1).                    \tag{4}
$$
To prove this, start with the raw strict rows tested at their intercepts. Propagate their masses by fair convolution only in the region $S=t-\alpha j>M$, with incoming contributions through the strip $M-1<S\le M$. We verify that the **sum of the absolute transition errors** here is $o_C(1)$.

Every parent of a cell in that region satisfies $S>M-1$. The even child has exactly half its weight. The odd child has factor $3/2$ on $x\equiv2\bmod3$ for the source $x$ of the parent, provided the new score stays positive, and its intercept shifts by $2^{-S-1}$. Write $t$ for the parent length. Noncentral parents with $|j-t/2|>\sqrt t\log t$ have total mass $O_P(t^{-P})$ by BLOCKLAW (3) and the bound following it. On a central parent $D_t>4t$ for all large $t$ and both score tests pass. The source is confined to an interval of length $O(2^S)$ by the intercept bound, using an arbitrarily large positive representative with all needed trits for the two rows. The shift of intercept costs $O_C(2^{N-S})$ per unit mass. Uniformly on all contributing parents $S-N\gg_\rho t^{1/3}$ since $S>\rho t$ and $S>M-1$.

To remove the mean-zero trit test $\mathbf1_{x\equiv2\bmod3}-1/3$, partition the enclosing interval into blocks of $2^d$ consecutive integers for $d=\lfloor c_\rho t^{1/3}\rfloor$ with small $c_\rho>0$. The leftover block costs $O(2^{d-S})$ after scaling by $2^{-S}$. The oscillation of $f(y-2^{-S}x)$ on a block is $O_C(2^{N+d-S})$, exponentially small in $t^{1/3}$. With a constant test on the block use [LP] of BLOCKLAW through $\lfloor d/4\rfloor$ steps. The state and count there determine the entire cell test because every forward prefix score in that initial segment is less than $D_t$. Thus the trit replacement costs $O_P(t^{-P})$ per cell for any fixed $P$ after choosing a sufficiently high power in [LP]. The shift, block and tail errors sum to $o_C(1)$ over all $t\ge M-1$ and grades.

The fair convolution killed on leaving $S>M$ contracts sum norm. Iterate to a very late deterministic row and let its date tend to infinity. Eventually every strict contribution to that row has $S>M$. From each incoming strip cell the subsequent fair path must remain strictly above $M$ after every positive number of steps. Its weight tends to $p(\theta_j)$. Only finitely many strip cells contribute at fixed $M$. The total transition error is bounded as just proved. Smearing in the strip costs $O_C(2^{N-M})$ by (3), proving (4).

The function $p$ is bounded and monotone. Irrational rotation of $\theta_j=\{\alpha j\}$ and (3)–(4) with $f=1$ give
$$
          \int_0^1 p(\theta)\,d\theta=\mu,\qquad
    \frac1{\sqrt M}\sum_j p(\theta_j)\delta_{a_j}
                \ \longrightarrow\ \mu\,da                         \tag{5}
$$
on compact intervals. For the first identity use the second convergence with the unknown mean initially in place of $\mu$ and then sum (3), using its tail estimate. The rotation averages are uniform in the starting point, by the geometric sum on nonzero Fourier modes and upper and lower continuous approximations to a monotone function.
## 3. Observing a short final segment at one grade

Fix $0<\kappa<1/4$, $A>1$ and $\eta>0$ small. Put $m=\lfloor\kappa M\rfloor$. For a possible remaining grade $d$ write
$$
 s(d)=\lfloor m+\alpha d\rfloor,\qquad
 S(d)=s(d)-\alpha d,\qquad
 w_d=(d-m/(2\mu))/\sqrt M.
$$
Partition $[-A\sqrt\kappa,A\sqrt\kappa]$ into finitely many half-open intervals $B$ of lengths at most $\eta$, including the right endpoint in the last. For each bin let $d_0$ be its smallest grade and $w_B$ its left endpoint. For large $M$ every bin is nonempty. Partition $[-1,C_0+1]$ into cells of width
$$
                         b=2^{-m+\eta\sqrt M},
$$
discarding the incomplete final cell of length at most $b$. Use a positive lift of $y$ as in §2.

Call a cell good for $B$ if for **every** $d$ with $w_d\in B$, every $v$ in this cell and every integer $z$ satisfying
$$
                 |z-2^{S(d)}(y-v)|\le 2^{M^{1/4}},
$$
the trajectory from $z$ reaches $y$ in $s(d)$ steps with count $d$ and a strict reverse word. Write $G_B$ for the union of such cells. For $0\le f\le1$ of Lipschitz constant at most one, uniformly in $y$,
$$
 \sqrt M\int_{G_B} f(v)\,dv
    =\frac{\nu_y(f)}{\mu}g_\kappa(w_B)
          +O(\eta/\kappa)+o_{\kappa,A,\eta}(1).                     \tag{6}
$$
Here and below the small errors can depend on the fixed partition. The leading error is uniform when $\eta$ decreases at fixed $\kappa,A$.

Indeed, the test at the single integer $x=\lfloor 2^{S(d_0)}(y-v)\rfloor$ is necessary. Its mass is given by (3) at $m$ in place of $M$, with $\sqrt M$ retained in the spatial scaling. To see sufficiency up to the stated error, start at a $v$ satisfying this test. For any $z$ in the definition of goodness on its cell put $u=d-d_0$ and $e=s(d)-s(d_0)$. We have $0\le e\le\alpha\eta\sqrt M+O(1)$ and
$$
        z=2^e3^{-u}x+O(2^{\eta\sqrt M}+2^{M^{1/4}}+1).
$$
After $e$ forward steps the new integer is an arm of the signed family in DECODE §1 about $x$, of initial relative grade $Q_e(z)-u$ and budget
$$
                 H=\lceil C(\eta\sqrt M+M^{1/4}+1)\rceil .
$$
Indeed the leading multiplier is $3^{Q_e(z)-u}$, while the scaled error and the affine offset through $e$ steps are both bounded by the displayed exponential budget after clearing the possible denominator $3^{(u-Q_e(z))_+}$. Choose $C$ sufficiently large.

Take $h=\lfloor c_1 m\rfloor$ with a sufficiently small fixed $c_1>0$. On success of the first test in DECODE (4) all these arms have merged in count and state with $x$ by another $4h$ steps. Thus the remaining path is shared exactly and the final count from $z$ is $d$. The shared reverse segment is strict. Its score at its end is at least
$$
                   22s(d_0)-35d_0-22\cdot4h>13(4h+e),
$$
so the rest of the reverse path stays strict as well. The strict inequality follows from $s(d_0)\sim m/\mu$, $d_0\sim m/(2\mu)$ and the small choice of $c_1$.

On the single-grade test, the Lebesgue mass of the failure set is $O(m^{-1/2}H/\sqrt h)$. For each low binary class modulo $2^{4h}$ apply BLOCKLAW (5) with the failure indicator as a function of the low $H$ trits. The bracket there is $O(m^{-1/2})$ uniformly in the class by the binomial supremum bound and $U=K*J$. The digit budgets fit for small $c_1$. Sum over the binary classes and use the $O(H/\sqrt h)$ failure bound under independent uniform binary and trit digits, valid even conditionally on the trits by DECODE (4). This bounds the total loss for **all** grades, states and $v$'s in the cell together. The incomplete cell costs $O(b)$. Multiplication by $\sqrt M$ proves (6).

## 4. The forward part conditional on an individual cell

For a grade $j$ with $|a_j|\le R$ start at $x_j(v)$ and stop at
$$
 \sigma_j=\inf\{l\ge0:l-\alpha Q_l(x_j(v))\ge S_j^*-m\}.
$$
Write $d_j=j-Q_{\sigma_j}(x_j(v))$ at passage. The overshoot belongs to $[0,1)$ since upward increments equal one. Consequently
$$
                t_j-\sigma_j=s(d_j).
$$
Let $E_j$ require that passage occurs before $t_j$, that $|Q_l(x_j)-l/2|\le M^{2/3}$ through passage, and that
$$
            |T^{\sigma_j}x_j-2^{S(d_j)}(y-v)|\le 2^{M^{1/4}} .
$$

Take any fixed finite list of grades $j_i$ with $a_{j_i}\to a_i$. For $v$ uniform in **any full cell** of §3, the joint probability of the $E_{j_i}$ tends to one. Moreover
$$
              (w_{d_{j_i}})_i\ \Longrightarrow\ (W_i)_i ,           \tag{7}
$$
where $W_i$ are coalescing Brownian motions starting at $a_i$, of variance rate $1/(4\mu^3)$, observed at time $1-\kappa$. Failures can be sent to a cemetery state. The convergence is uniform over all the cells, lifts and lists in the fixed box when the limiting Brownian probabilities of fixed bins are evaluated at the actual starting locations.

Here are details for the moving cells and the random times. For one $j$ the interval before rounding has log width $S_j^*-m+\eta\sqrt M$. Apply STOP with terminal width exponent $\eta\sqrt M$ and $\epsilon=1/4$. Thus the counts are within $O(M^{1/4})$ of a fair walk all the way through passage, with probability tending to one. In particular $\sigma_j/M\to (1-\kappa)/\mu$ in probability and the required count bound holds by the usual maximal inequality. These assertions follow also by comparing with the linear drift on any fixed sufficiently long multiple of $M$ steps and using the exact crossing in STOP. The affine offset at passage is at most $2^{O_\eta(M^{1/8})}$ there. The initial rounding costs at most one at passage since the slope is less than one. This proves the $E_j$ assertion. The same coupling gives tightness of the centered count path scaled by $\sqrt M$ and stopped at this crossing, by the ordinary functional central limit theorem for fair bits. Only marginal couplings are needed for these conclusions.

For positive times strictly before $(1-\kappa)/\mu$ use the aligned precritical path argument of [COALESCENCE §1][C]. To specify the application, write $j_*=\max_i j_i$ and
$$
 X=2^{S_{j_*}^*}(y-v),\quad k_i=j_*-j_i,\quad b_i=t_{j_*}-t_{j_i}.
$$
Thus $b_i=\alpha k_i+O(1)$ is nonnegative,
$$
   x_{j_i}=\lfloor3^{k_i}2^{-b_i}X\rfloor,\qquad
   G_i(l)=k_i+Q_{l-b_i}(x_{j_i})\quad(l\ge b_i).
$$
The interval of $X$ has length $2^{(1-\kappa)M+o(M)}$. The centered aligned paths $(G_i(l)-l/2)/\sqrt M$ at times $l/M$ converge at each fixed precritical list of times to coalescing motions of variance rate $1/4$, starting at $\mu(a_*-a_i)$ with $a_*=\max a_i$.

For clarity, the position of this interval need not remain in any fixed octave of size $2^M$. The initial-period proof of [C] writes $X=2^{\max b_i}(u+\theta)$ and uses complete periods, losing at most two incomplete periods, independently of location. At the common starting cut the slopes in $u$ are odd powers of three and the offsets have log size $O(1+\sqrt M)$ determined by $\theta$. The initial centered grades have the stated limits by the fair marginal parity law for those first $O(\sqrt M)$ steps. All positive-time prospective grids and the independence and order arguments in [FLOW §§2–4][F] are uniform in arbitrary translations. Use spacing one and log length $(1-\kappa)M+o(M)$ in base two, so the only time restriction for the prospective grids is precisely $\mu l/M<1-\kappa$ with fixed positive slack. Replacing the real baseline by its floor at positive times incurs an exponentially small error in the leading term on bounded ranges of centered grades, already allowed by the offset estimates. The same deterministic brackets at small positive times and the composition argument in [C] thus apply without a location bound. Equivalently, rescale the time and space of those maps from their log width to $M$ and $\sqrt M$.

To pass from a fixed time $(1-\kappa)/\mu-\delta$ to the respective crossing dates use the marginal stopped tightness already proved and then let $\delta\downarrow0$. At the aligned date $l=b_i+\sigma_{j_i}=t_{j_*}-s(d_{j_i})$ we have
$$
       \frac{G_i(l)-l/2}{\sqrt M}
          =\mu(a_{j_*}-w_{d_{j_i}})+O(M^{-1/2}).
$$
Reflection and rescaling of the coalescing motions give (7). All marginal laws at the limiting time have continuous densities. Joint fixed-bin probabilities depend continuously on the starting vector, by coupling ordered starts in one coalescing system and using that the expected absolute separation of two motions equals their initial separation. Compactness and the argument along every convergent sequence give the claimed uniformity.
## 5. Recovering the rare event and all joint moments

Let $C_j(v)$ be the indicator of $E_j$ together with $w_{d_j}\in B$ and $v\in G_B$ for some bin $B$. Then
$$
                           C_j\le I_j .
$$
Indeed the landing state passes the required terminal test. In the remaining part of the reverse path strictness holds because for every $l\le\sigma_j$ the total score minus the score of the first $l$ forward steps is
$$
                    \tfrac92(t_j-l)+O_R(M^{2/3})>0 .
$$
Here $t_j-\sigma_j=s(d_j)\asymp m$ for the retained bins.

For $|a_j|\le R$, integrate $C_j$ first on full cells. The good set is a union of cells, so (7) applies on **each** such cell, and (6) supplies its summed measure over all of them. The oscillation of $f$ in a cell is negligible even after multiplication by $\sqrt M$. Thus
$$
 \sqrt M\int f C_j
    =\frac{\nu_y(f)}{\mu}\sum_B
              g_\kappa(w_B)\Pr_{a_j}(W_0\in B)
                     +O(\eta/\kappa)+o_{\kappa,A,\eta,R}(1).
$$
The error of (6) is multiplied by probabilities summing to at most one. For fixed partition, the uniform $o(1)$ in (7) is multiplied only by a bounded sum of rescaled good-set measures. Let $\eta\downarrow0$ for fixed $\kappa,A$. The sum tends to
$$
                 \int_{|w|\le A\sqrt\kappa}
                         g_\kappa(w)g_{1-\kappa}(w-a_j)\,dw .
$$
On the entire line this is $g_1(a_j)$. The omitted mass is bounded by $C\Pr(|N_1|>A)$ uniformly in $0<\kappa<1/4$, where $N_1$ has density $g_1$. By (3), therefore, the upper limit of $\sqrt M\int(I_j-C_j)$ after these limits is $O(\Pr(|N_1|>A))$ uniformly on the box. The single-grade local limit recovers the cost of all excluded landings, including the failures that were only controlled in *unconditional* probability in (7).

Fix an integer $k\ge1$. We prove
$$
       M^{-k/2}\int f(v)D_M^*(v)^{k+1}\,dv
                     =\nu_y(f)\mathbb E V^k+o(1).                   \tag{8}
$$
First restrict every grade in the expansion to $|a_j|\le R$. We may replace all $I_j$ there by $C_j$, up to a limiting cost $O_{k,R}(\Pr(|N_1|>A))$ by the preceding single-grade estimate and telescoping the product. There are $O_{k,R}(M^{(k+1)/2})$ tuples.

For the product on a tuple $(j_0,\ldots,j_k)$, a lower bound requires all landings in the **same** good bin. For an upper bound require only the first landing in its good bin and every other landing anywhere in the central range. Apply (6)–(7) exactly as in the single-grade calculation. Before shrinking the bins all Brownian probabilities used are for fixed bins and so are continuous functions of the starting vector. By (5) the weights in the sum over tuples converge on the box to $\mu^{k+1}\,da_0\cdots da_k$ after dividing by $M^{(k+1)/2}$. Then let $\eta\downarrow0$. The upper and lower limiting integrals, apart from the common multiplier $\mu^k\nu_y(f)$ and the already stated cost, are bounded respectively above and below by
$$
 \begin{split}
 U_{\kappa,A,R}
   &=\int_{[-R,R]^{k+1}}\!
      \mathbb E_a\!\left[g_\kappa(W_0)
         {\bf1}_{\max_i|W_i-W_0|\le 2A\sqrt\kappa}\right]\,da,\\
 L_{\kappa,A,R}
   &=\int_{[-R,R]^{k+1}}\!
      \mathbb E_a\!\left[g_\kappa(W_0)
         {\bf1}_{|W_0|\le A\sqrt\kappa}
         {\bf1}_{W_i=W_0\ {\rm all}\ i}\right]\,da .
 \end{split}                                                       \tag{9}
$$
Indeed exact equality of the limiting Brownian positions is sufficient for common bin membership at every resolution. The first integral relaxes the individual range tests to relative distances. These bounds need no assertion that a weak limit captures exact integer equality of the prelimit grades.

Write $b_i=a_i-a_0$, $b_0=0$ and $\mathcal I_R(b)=\bigcap_{i=0}^k[-R-b_i,R-b_i]$. Use coalescing motions $W'_i(t)$ from $b_i$, so $W_i=a_0+W'_i(1-\kappa)$ in law. For each $b$ integrate first in $a_0\in\mathcal I_R(b)$. The integral of the Gaussian factor is at most one. As $\kappa\downarrow0$, a surviving positive gap at time one excludes the upper indicator eventually. On the event of one cluster at time one all the motions have already joined before that date almost surely, by the continuous first-hitting law for any pair with distinct starts. Endpoint coincidences $-W'_0(1)\in\partial\mathcal I_R(b)$ have probability zero. Thus by dominated convergence on $[-2R,2R]^k$ the upper bound tends to
$$
      I_k(R)=\int
       \Pr_b\{W'_i(1)=W'_0(1)\ {\rm all}\ i,\
                     -W'_0(1)\in\mathcal I_R(b)\}\,db_1\cdots db_k .
$$
The lower bound tends to $\Pr(|N_1|\le A)I_k(R)$ by the same integral with the truncated Gaussian. Let $A\to\infty$. This identifies the moment on the fixed box without any factor depending on the number of bins in (6).

We may let $R\to\infty$. For an explicit uniform tail bound take $c_j=(1+|a_j|)^{-2}$. By weighted Hölder, the integral of the $(k+1)$-st power of the sum over omitted grades, divided by $M^{k/2}$, is at most
$$
     M^{-k/2}\left(\sum_j c_j\right)^k
                \sum_{|a_j|>R} c_j^{-k}\int I_j .
$$
This goes to zero uniformly as $R$ grows by (3), and the same expression without the restriction is bounded. The triangle inequality for the $(k+1)$-norm with measure $f(v)\,dv$ therefore justifies removing the box.

By order of the motions and reflection on the two extremes, with $c=\mu^{3/2}$,
$$
      I_k(\infty)
        =\int_{\mathbb R^k}
           \operatorname{erfc}\big(c(\max_i b_i-\min_i b_i)\big)\,db
        =\frac{2\Gamma((k+3)/2)}{\sqrt\pi\,c^k}.
$$
The volume at range at most $u$ including $b_0=0$ is $(k+1)u^k$: take zero as minimum or fix which of the $k$ coordinates is the minimum in $[-u,0]$ and integrate the others over an interval of length $u$. Integration against the derivative of the complementary error function gives the formula. Multiplying by $\mu^k$ gives exactly $\mathbb E V^k$, proving (8). The case $k=0$ follows from (4).

## 6. Returning to the real observation

First, for every fixed $C>0$,
$$
        \sup_{|h|\le Cr}\|D_M^*(\cdot+h)-D_M^*\|_1=o(1).              \tag{10}
$$
On a fixed central box of grades, if $I_j(v)=1$ all the shifted integers $x_j(v+h)$ differ from $x_j(v)$ by at most $C2^{M-N}+1$. Use the DECODE (4) test as in §3 now with budget $H=O_C(M-N+1)$, time parameter $\lfloor c_1 M\rfloor$ and relative grade zero. The start at $x_j(v)$ is restricted to the one strict row as in (6). The family fails on Lebesgue measure $O_C(M^{-1/2}H/\sqrt M)$ per grade, by the same CRT calculation. All successful shifted states pass the test with the same grade and time, since their final shared reverse segment has enough positive score. We may disregard the endpoints of the ambient interval because the supports are inside $[-2^{1-M},C_0]$. The sum of failure bounds on the box is $o(1)$. For each grade the integrated gain under a fixed shift equals the loss, and the tail integral is small by (3). This proves (10).

For a fixed bounded interval $I$ of positive length we obtain
$$
          \left\|\frac{\nu_y(\cdot+rI)}{r|I|}-D_M^*\right\|_1=o(1).
                                                                    \tag{11}
$$
Use (4) by duality after convolving tests bounded by one with a unit-mass box of length $r|I|$. The resulting Lipschitz constant is at most $2/(r|I|)$. Then use (10) to remove the averaging from $D_M^*$.

Under the probability density $D_M^*/\int D_M^*$, (8) identifies the law of the location and $D_M^*/\sqrt N$ with the product limit in (1). More precisely, along any sequence of targets take a subsequence where $\nu_y/\Lambda(y)$ converges weakly on the common compact interval. All mixed moments against fixed bounded Lipschitz tests in the location converge along this subsequence by (8), with uniform integrability from the next higher power. The Maxwell law is determined by its moments since it has all exponential moments. Applying this uniqueness also to the moments weighted by each nonnegative location test gives independence in every subsequential limit.

We finish as in [PR 230, MAXWELL §§4–5][M]. Any nonnegative function $U$ with $\|U-D_M^*\|_1=o(1)$ has $U/D_M^*\to1$ in probability under that density, by integrating the absolute difference of the ratio from one. This and tightness permit substitution of every box density in (11) at once for a fixed finite list. Add a uniform independent jitter in $[-\delta r,\delta r]$ to $Z$. The resulting location has law within $o(1)$ in total variation of the normalized density by (11). Enlarge and contract the requested relative intervals by $\delta$ on each side to sandwich the masses at $Z$ by masses at the jittered location. Then let $\delta\downarrow0$. Degenerate intervals need only the upper bound. An arbitrary cell containing $Z$ can likewise be sandwiched by a finite deterministic mesh of relative intervals with lengths arbitrarily close to one. This proves (1) uniformly by the subsequence criterion.

For positive integer targets the order bounds of ENTROPY and COVER imply for the sampled grid variable $V_N=\nu_y(J(Z))/u_N$ that
$$
         \mathbb E V_N^p\ll_p1\quad(p>0),\qquad
         \Pr(V_N\le u)\ll u\quad(u>0).
$$
They hold also at every unit trit target. Indeed approximate by positive integers with increasing trit agreement and use weak convergence from [T]. For any grid cell at fixed mesh its mass is at most the lower limit of the masses of the open interval of three times the length with the same center. Thus an upper bound for the number of occupied bins passes with a fixed factor, as do the higher power bounds by bounded overlap. These arguments apply at every grid shift. The two displayed bounds give uniform integrability of $V_N^{s-1}$ for each $s>0$ and of $\log V_N$. Integrating the limiting density in (1) proves (2) and the Shannon assertion.

This result concerns the strict kernel. A general unrestricted fibre is a countable sum of translated, rescaled strict kernels. Uniform bounds on each part do not alone justify summing their high powers in the presence of possible concentration on the same small sets.
