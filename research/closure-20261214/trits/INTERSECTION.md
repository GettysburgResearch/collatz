# Affine intersections of any fixed number of moving trit fibres

**Proposed written theorem with the inputs below.** Use $K_y$ of [CONTENT](CONTENT.md), the closed set of absolute intercepts of all finite legal strict words at a trit target $y$. Let $d\ge2$ be fixed. Choose nonzero rational numbers $r_1,\ldots,r_d$ such that
$$
                     r_i/r_j\notin 2^{\mathbb Z}3^{\mathbb Z}
                                           \qquad(i\ne j).          \tag{1}
$$
Negative ratios are allowed. For every $\epsilon>0$,
$$
 \boxed{\quad
 \sup_{\substack{y_i\in\mathbb Z_3\\ c_i\in\mathbb R}}
   \left|\left\{v:r_i v+c_i\in V_{2^{-M}}(K_{y_i})
                      \text{ for every }i\right\}\right|
          \ll_{r,\epsilon} M^{-d/2+\epsilon} .
 \quad}                                                            \tag{2}
$$
The exponent is sharp up to $\epsilon$. Indeed for unit targets each volume is comparable to $M^{-1/2}$ by [COVER](COVER.md), and independent uniform translations on sufficiently large bounded intervals give the product lower bound on average, by integrating over $0\le v\le1$.

In particular two unit fibres have mutually singular measures after these affine changes of coordinates. To state a stronger small-interval consequence, let $Z_i$ be independent samples from $\nu_{y_i}/\Lambda(y_i)$ as in [MAXWELL](MAXWELL.md). Uniformly in the unit targets and shifts, for $U_i=(Z_i-c_i)/r_i$,
$$
     \Pr\{\max_i|U_i-U_1|\le2^{-M}\}
                     \ll_{r,\epsilon} 2^{-(d-1)M}M^\epsilon .       \tag{3}
$$
For example, the two-factor sum uses $r_1=1,r_2=-1$. The individual densities at mesh $2^{-M}$ have an unavoidable factor of order $\sqrt M$ at typical sampled locations.

At **fixed ordinary roots**, [PR 230, CURVATURE][N] and its predecessors already prove singularity for arbitrary nonresonant affine slopes and more general changes of variables. Here the targets and translations may move with the precision. The bound (2) concerns volumes near the entire strict sets, simultaneously at a fixed finite list of rational slopes. We do not treat positive ratios in $2^{\mathbb Z}3^{\mathbb Z}$ or claim a pointwise bounded density in (3).

[N]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/CURVATURE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/BLOCK.md
[G]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md

The proof uses [PROGRESSION](PROGRESSION.md), including its analytic inputs, and the localized progression estimate [LP] of [BLOCKLAW](BLOCKLAW.md) via [STOP](STOP.md). In §3 we use the full odd-modulus version of [LP], including fixed odd factors other than three. It uses the simultaneous-family bound [PR 242, BLOCK (3)][B] and the argument of [PR 225, SUBGAUSSIAN_GRADE_SCAN][G]. The constants from the Subspace Theorem in PROGRESSION need not be effective.

## 1. A recursion on the absolute precision

Write $T$ for the shortcut, $Q_l(x)$ for the number of odd departures through $l$ steps, and
$$
 \alpha=\log_2 3,\qquad \mu=1-\alpha/2,\qquad
 \rho=1-22\alpha/35,\qquad S(l,j)=l-\alpha j .
$$
At precision $M$ use the strip
$$
      J_M=M/(2\mu),\quad t_j=\lfloor M+\alpha j\rfloor,\quad
      S_j^*=S(t_j,j)\in(M-1,M],\quad H_M=M^{1/4}.
$$
A strict reverse word has $S(l,q_l)>\rho l$ at every positive length $l$, so any strip occurrence must have $t_j<M/\rho$. Its intercept is in $[0,C_0]$ for a fixed integer $C_0$. Represent $y$ by any positive integer larger than $C_0+10$ agreeing with it in at least $\lceil3M/\rho\rceil$ trits. For $a\in\mathbb Z$ define $E_{M,a}(y)$ by the following test at $v$.

* There is an integer $j\ge0$ with $t_j<M/\rho$ and $(j-J_M)/\sqrt M\in[a,a+1)$.
* Some positive integer $x$ within $2^{H_M}$ of $2^{S_j^*}(y-v)$ reaches $y$ in $t_j$ steps with count $j$ and strict reverse word.

The test is independent of the lift because it is a union of closed intervals about the finite-word intercepts, of radii $2^{H_M-S_j^*}$. All are in $I=[-1,C_0+1]$ for $M$ large. Moreover
$$
                  V_{2^{-M}}(K_y)\subseteq\bigcup_a E_{M,a}(y).      \tag{4}
$$
Indeed append zeros to any strict word and cut at the last position where $S\le M$. The remaining change of intercept is $O_\rho(M2^{-M})$ by summing the slopes, using $S>M$ until date $2M/\rho$ and the geometric bound thereafter, as in CONTENT (7). This cost and the neighborhood radius both fit the test.

Let
$$
    F_M=\sup_{y,c}\ \sum_{\mathbf a\in\mathbb Z^d}
             \left|\{v:r_i v+c_i\in E_{M,a_i}(y_i)\ \forall i\}\right|.
$$
This is finite with only $O_r(M^{d/2})$ potentially nonempty tuples. Fix $0<\kappa<1/4$, let $m=\lfloor\kappa M\rfloor$, and take $M$ sufficiently large depending on $\kappa$. We prove that for any fixed small $\xi>0$
$$
               F_M\le C_{r,\xi}\kappa^{d/2-\xi}F_m
                                    +O_{r,\kappa,\xi}(M^{-2d}).     \tag{5}
$$
The main constant is independent of $\kappa$. This suffices. Take $\xi<\epsilon$, then $\kappa$ so small that the coefficient times $(M/m)^{d/2-\epsilon}$ is below $1/2$ for all large $M$. Induction gives $F_M\ll_{r,\epsilon}M^{-d/2+\epsilon}$, proving (2) by (4).

The key reason for keeping the bands in $F_M$ is that a single band's many initial integers can be followed together with a bounded average number of distinct labels. Conditional on this reduction a prescribed **next band** requires a count in an interval of width $\sqrt m$. The two-progression independence, or its finite-family version, gives a factor $O(\sqrt\kappa)$ per coordinate even at a single prescribed coarse cell. The possible next bands are charged to $F_m$ itself.

## 2. Reducing a band on a short initial binary tape

First consider one coordinate, denoting its real argument by $v_i=r_i v+c_i$ and its positive target by $y_i$. Choose $j_i$ the largest allowed grade in the specified band $a_i$. Bands without a grade may be dropped. Use a separate calendar for this coordinate with
$$
       X_i=2^{S_{j_i}^*}(y_i-v_i).
$$
For each other grade $j$ in the band put $k=j_i-j$ and $b=t_{j_i}-t_j=\alpha k+O(1)$. At date $b$ start every arm
$$
       x=\lfloor 3^k2^{-b}X_i\rfloor+D,\qquad
                   |D|\le 2^{H_M}+1,\qquad D\in\mathbb Z,
$$
assigning initial effective grade $k$. This includes every possible witness. At a later date $l$ its label is the effective grade $G=k+Q_{l-b}(x)$ and the state $T^{l-b}x$. Equal labels stay equal. Its state is a perturbation of $3^G 2^{-l}X_i$.

In this section $X_i$ is uniform on a real interval of length at least $2^{M/2}$, and the duration $T_i$ satisfies $\delta M/2\le T_i\le2\delta M$ for a sufficiently small fixed $\delta>0$. Let $N_l$ be the number of distinct labels after all arms have started. For fixed $d$, take cuts $l_p=\lfloor p T_i/d\rfloor$ for $1\le p\le d$. For $1\le B\le M^{1/10}$ impose at every cut the conditions
$$
 \begin{split}
            |G-l_p/2|&\le B\sqrt M,\\
       |T^{l_p-b}x-3^G2^{-l_p}X_i|&\le2^{C_0'\sqrt M}
                         \qquad\text{on every arm}.
 \end{split}                                                       \tag{6}
$$
For a sufficiently large fixed $C_0'$ the following bounds hold, with constants allowed to use $\delta,d$:
$$
 \begin{split}
     \Pr\{\text{failure of (6)}\}&\ll e^{-c B^2}+e^{-c\sqrt M},\\
     \mathbb E N_{l_p}&\ll1,\qquad
     \mathbb E\,[N_{T_i}^{\,d}{\bf1}_{(6)}]\ll (1+B)^{d-1}.         \tag{7}
 \end{split}
$$

Here are details. Expose $X_i$ first through $J=\max b=O(\sqrt M)$ binary places, writing $X_i=2^J(u+\theta)$ with $u$ integral, $0\le\theta<1$. Up to an exponentially small probability all the necessary binary digits are uniform by complete periods through $T_i$, including the fractional part. The cost stays negligible even for the moments in (7) because the number of arms is $\le2^{O(\sqrt M)}$. Conditional on $\theta$, the inputs at $J$ are integer affines $3^G u+c$ with $0\le G\ll\sqrt M$ and $|c|\le2^{C\sqrt M}$, by the parity dictionary and the affine recurrence. Their grades and offsets are fixed by $\theta$. Indeed the first $J-b$ bits of each arm use only that fractional record. [BLOCK (3)][B] gives $\mathbb E N_l\ll1+\sqrt{M/(l-J)}$ for $l-J\ge C'\sqrt M$, proving the first moment assertion.

The grade bound follows by the dyadic argument of [G]. Up to $l_0'=J+\lceil C'\sqrt M\rceil$ use the deterministic $O(\sqrt M)$ bound. At dates $l_0'+u$ with dyadic $u=1,2,4,\ldots$ up to $T_i$, the expected number of labels is $O(1+\sqrt{M/u})$. Conditional on the tape so far, each label has a fair marginal next tape because its unread slope is odd. On the following at most $u$ steps, maximal Hoeffding and a union over the labels give a failure probability
$$
            \ll (1+\sqrt{M/u})\exp(-c B^2\sqrt{M/u})
$$
for centered increments bounded by $B\sqrt M(u/M)^{1/4}$. Summing over dyadic $u$ bounds the probability by $O(\exp(-c'B^2))$. The allowed increments sum to $O(B\sqrt M)$, giving the first bound in (7) for grades after rescaling the constants.

For the offset bound, the signed error from $3^G2^{-l}X_i$ updates on the next parity $e$ by $w\mapsto(3^e w+e)/2$. Its conditional expected square root in absolute value is at most $\chi\sqrt{|w|}+1$ with $\chi=(1+\sqrt3)/(2\sqrt2)<1$. At $J$ the errors are $\le2^{O(\sqrt M)}$. At every cut their half moments are bounded, so a union over all original arms proves the second condition of (6) with the stated loss.

To get the higher moment, condition at $l_p$ for $p<d$ on the fractional part $\theta'$ in $2^{-l_p}X_i=u'+\theta'$ and assume (6) through this cut. For the least effective grade $G_0$ among the labels there, use the common unread variable
$$
                   3^{G_0}u'+\lfloor3^{G_0}\theta'\rfloor .
$$
Its remaining binary digits are uniform. Each label has slope $3^{G-G_0}$ in this variable, with $0\le G-G_0\le2B\sqrt M$ and integer offset of magnitude $\le2^{C(1+B)\sqrt M}$ by (6). The test on the offsets in (6) uses only the revealed digits since the unread coefficient cancels. A fresh application of [BLOCK (3)][B] gives conditional expected number at $l_{p+1}$ at most $C(1+B)$, since $(1+B)\sqrt M=o(M)$. Use $N_{l_{p+1}}^{p+1}\le N_{l_p}^p N_{l_{p+1}}$, discard the new cut condition, and iterate from the first moment at $l_1$. This proves (7).

## 3. The count at a contraction passage after the initial tape

We record the conditional calculation used after (7). Fix one surviving label at date $T_i$ in its calendar, with effective grade $G_i$ and state $p_i$. Its remaining nominal duration, count and size exponent are
$$
       l_i=t_{j_i}-T_i,\quad g_i=j_i-G_i,\quad
       F_i=S(l_i,g_i)=S_{j_i}^*-T_i+\alpha G_i .                    \tag{8}
$$
These are the same for all arms with that label. Assume $|G_i-T_i/2|\le M^{3/5}$, so $F_i=M-\mu T_i+O(M^{3/5})$. The possible $p_i$ will be uniform on an odd arithmetic progression inside an interval of positive integers of log width
$$
                W_i=F_i-m+h+O_r(1),\qquad
                        h=m^{1/4}/8.
$$
Here and below a log width means log base two of the interval length, within $O(1)$ for the choice of endpoints. The step is at most $2^{2\alpha\delta M}$ for large $M$. Stop the forward trajectory from $p_i$ at the first date $\sigma_i$ when
$$
                     \sigma_i-\alpha Q_{\sigma_i}(p_i)\ge F_i-m .
$$
In this section $m=\lfloor\kappa M\rfloor$. We will also use the same calculation for $m=\lfloor M^{1/3}\rfloor$, $h=m$.

Fix once and for all a large power $P_0=100(d+1)$. Take $\delta$ small enough that the step fits [LP] in BLOCKLAW at that power, since $W_i>M/2$. The crossing is impossible through $\lfloor W_i/4\rfloor$ steps. By [LP] the joint law of count and state at that date differs by $O(M^{-P_0})$ in total variation from that on the **whole interval**. The comparison thus transfers all subsequent counts, the passage and its state. For the unrestricted interval apply [STOP](STOP.md) with terminal width exponent $W_i-(F_i-m)=h+O_r(1)$ and exponent $\epsilon=1/4$. Its error can be made $O_{r,\kappa}(M^{-P_0})$ by choosing the power there sufficiently high. After the comparison date the centered count is within $O(M^{1/4})$ of the centered fair path up to and including the exact fair crossing, with this failure bound.

In particular $\sigma_i\le C M$ except for a negligible error and there is a subgaussian upper bound
$$
 \Pr\{|Q_{\sigma_i}(p_i)-\sigma_i/2|>B\sqrt M\}
       \ll e^{-c B^2}+O_{r,\kappa}(M^{-P_0})\qquad(B\ge1),          \tag{9}
$$
counting failure to stop as an exception. Indeed bound the chance of no fair crossing by $C M$ using the positive drift and then use the maximal inequality on that horizon.

On a hit of the parent test the count remaining at passage is
$$
        d_i=g_i-Q_{\sigma_i}(p_i),\qquad
        l_i-\sigma_i=\lfloor m+\alpha d_i\rfloor .
$$
The time formula follows from the overshoot in $[0,1)$ and holds for an arbitrary crossing even without a hit. On a hit the crossing occurs by $l_i$ since the residual exponent at the target is zero. The remaining reverse segment is strict. In all cases the following identity holds up to rounding:
$$
   \mu\{(j_i-J_M)-(d_i-J_m)\}
           =G_i-T_i/2+Q_{\sigma_i}(p_i)-\sigma_i/2+O(1).             \tag{10}
$$

For later use suppose all possible $p_i$ differ from
$$
                  2^{F_i}(y_i-v_i)
$$
by at most $2^{C_0'\sqrt M}$ at their respective $v_i$ before varying the coarse cell. Suppose also that $v_i$ ranges over an interval of length $|r_i|2^{-m+h}$. On success of the comparisons above the physical state at passage satisfies, **for every** $v_i'$ in that same interval,
$$
       \left|T^{\sigma_i}p_i-
           2^{l_i-\sigma_i-\alpha d_i}(y_i-v_i')\right|
                       \le 2^{H_m}.                                \tag{11}
$$
This assertion uses $h=m^{1/4}/8$. To check it, take the unrestricted source giving the same count and state at the comparison date. Its distance from any of the original sources is at most $O(2^{W_i})$, using the same enclosing interval. At passage the slope is between $2^{-1-F_i+m}$ and $2^{-F_i+m}$. Thus the cost of changing the source and of varying $v_i'$ is $O_r(2^h)$ after scaling. The initial $2^{C_0'\sqrt M}$ error contracts exponentially. The unrestricted source has forward offset $\le2^{O_r(h^{1/4})}$ by STOP (1) at crossing, which fits as well. All these estimates concern one label, so they apply to any possible parent witness represented by that label.

### Eliminating very distant bands

For an individual band sample $v_i$ on the whole fixed interval $I$. Use the single-coordinate calendar of §2 with $T_i=\lfloor\delta M\rfloor$. Condition on the fractional part of $X_i/2^{T_i}$, so the unread variable is uniform over consecutive integers of log length $S_{j_i}^*-T_i+O(1)$. The surviving states have step $3^{G_i}$ and log width $F_i+O(1)$. Apply §3 with $m=\lfloor M^{1/3}\rfloor$ and $h=m$. If $|a_i|>M^{1/20}$ a successful landing would have $0\le d_i\le m/\rho$ by strictness. Equation (10) requires either $|G_i-T_i/2|$ or the final centered count in (9) to exceed $c M^{1/20}\sqrt M$. By (7), (9) and the bounded expected number of labels, the total probability is $O_r(M^{-P_0})$. For (9) we first exclude failure of (6) at $B=c M^{1/20}$ with a suitably small constant. This proves
$$
                 |E_{M,a_i}(y_i)|\ll_r M^{-P_0}
                               \qquad(|a_i|>M^{1/20}).              \tag{12}
$$
No comparison between different coordinates was used here. The argument uses a lift only for the strict finite prefixes, even if the trit target is not an ordinary integer.

## 4. Common conditioning for a tuple of bands

By (12) we may take $|a_i|\le M^{1/20}$ for every i, paying negligible error even after summing all tuples. Normalize the real variable so that $r_1=1$, $c_1=0$. This changes the volumes by the same fixed factor at both precisions. Choose a common positive odd integer $D$ prime to three and write
$$
            r_i=2^{u_i}3^{v_i'} B_i/D,
$$
where $u_i,v_i'$ are fixed integers and $B_i$ are signed odd integers prime to three. By (1) they are distinct. Here $v_i'$ in this factorization denotes an exponent only. Put $j_*=\max_i(j_i+|v_i'|)$ and $t_*=\lfloor M+\alpha j_*\rfloor$, $S_* = t_*-\alpha j_*$. All differences $j_*-j_i$ and $t_*-t_{j_i}$ are $O_r(M^{11/20})$.

Restrict to $v$ for which all $v_i=r_i v+c_i$ are in $I$. Partition this interval into full cells of length $2^{-m+h}$ with $h=m^{1/4}/8$ and omit the last partial cell, of negligible length. On a specified full cell $v$ is uniform. Set
$$
 X=2^{S_*}(y_1-v)=D2^T(w+\theta),\quad
    T=\lfloor\delta M\rfloor,\quad w\in\mathbb Z,\quad 0\le\theta<1 .
$$
The initial tape lengths in the local calendars are
$$
                        T_i=T+t_{j_i}-t_*+u_i .
$$
They satisfy $T_i/M\to\delta$. Marginally (7) holds for each coordinate on the full cell since the real $X_i$-interval has log length $M-m+h+O_r(1)$. In particular no estimate of the joint distribution of the short tapes is required.

Conditional on $\theta$, the remaining $w$ is uniform on consecutive integers of log length $(1-\kappa-\delta)M+o(M)$. The entire list of surviving labels, the equality relations in each list, and all tests in (6) are determined by $\theta$ up to the common unread variable. Indeed in coordinate i the coefficient of $w$ in $X_i$ is
$$
                  B_i 3^{j_*-j_i+v_i'} 2^{T_i}.
$$
Consequently after $T_i$ the state of a label of effective grade $G_i$ is exactly
$$
                    p_i=B_i 3^{e_i}w+c_i',\qquad
                    e_i= j_*-j_i+v_i'+G_i,                          \tag{13}
$$
where $c_i'$ is an integer. The exponent $j_*-j_i+v_i'$ is nonnegative. This proves the conditional assertions by the parity dictionary and cancellation in the differences. Endpoints are positive at all the actual inputs. On (6) the enclosing progression interval has log width
$$
              F_i-m+h+\log_2|r_i|+o(1),
$$
by the displayed coefficient and the width of the full cell. Also $e_i/M\to\delta/2$. This is the setting of §3. Its comparisons apply conditionally for each label. No independence between labels in that application is needed.

### The conditional joint passage estimate

Take one label from each coordinate and require (6) with fixed $B$. Uniformly on the allowed conditional data, the variables
$$
                  \frac{Q_{\sigma_i}(p_i)-\sigma_i/2}{\sqrt M}
                           \qquad(1\le i\le d)
$$
converge jointly to independent centered normals of common variance
$$
                     \frac{1-\kappa-\mu\delta}{4\mu} .
$$
Indeed (13) and [PROGRESSION §3](PROGRESSION.md) give this independence for the centered count paths at each fixed positive time strictly before $s_*=(1-\kappa-\mu\delta)/\mu$. The population parameter in that lemma is $\lambda=1-\kappa-\delta$, with $E=\delta/2$. By §3 each marginal crossing time divided by $M$ tends in probability to $s_*$, and the centered path from $\lfloor W_i/4\rfloor$ to passage is tight on the diffusive scale by the fair coupling. Replace the time $s_*-\eta$ by the crossing times, then let $\eta\downarrow0$, using only this marginal tightness. All applications hold along every sequence of the indicated data, which gives uniformity. In particular the limiting variances are bounded above and away from zero uniformly in $\kappa<1/4$.

Prescribe next bands $b_i\in\mathbb Z$ by $(d_i-J_m)/\sqrt m\in[b_i,b_i+1)$. For a fixed tuple of labels, (10) requires one interval of length $\mu\sqrt{m/M}+O(M^{-1/2})$ for each normalized count. It follows that the probability of all these requirements is at most
$$
                         C_d\kappa^{d/2}+o_{r,\kappa,B}(1).          \tag{14}
$$
To include arbitrary locations of the intervals, pass to subsequences with centers converging in the extended line and use tightness for any escaping center. We need no rate in this estimate. The bounded test intervals have fixed positive limiting lengths at each fixed $\kappa$.

## 5. The conditional bound and summation of the recursion

On a full cell disregard failures of (6) at $B=M^{1/10}$ and of the required marginal passage comparisons including (11). These cost $O_{r,\kappa}(M^{-P_0})$ in probability by (7) and §3, taking a union over individual labels using the bounded first moment. In particular the total cost for misplacing a landing need only be paid once per tuple of parent bands.

Write $P(\mathbf a,\mathbf b)$ for the conditional probability on this cell that, outside those failures, all the parent tests hold and admit witnesses with the prescribed next bands. For any fixed $L_0>0$ and $\xi>0$ we have, for all sufficiently large $M$ depending on $\kappa$,
$$
 P(\mathbf a,\mathbf b)
   \le C_{r,\xi,L_0}\,\kappa^{d/2-\xi}
          \big(1+\max_i |a_i-\sqrt{m/M}\,b_i|\big)^{-L_0}
                   +O_{r,\kappa}(M^{-P_0}).                         \tag{15}
$$
To prove the small factor, use (6) now with fixed $B=C_r'\sqrt{1+\log(1/\kappa)}$, enlarging $C_r'$ so that the failure probability is $O_r(\kappa^{d/2})$. On success, take a union over tuples of labels after conditioning on $\theta$. By Hölder and (7) the expected product of their counts on this event is at most $C_r(1+B)^{d-1}$. Sum (14), taking $M$ large enough that its uniform small error is at most $\kappa^{d/2}$. This gives a bound $C_r(1+B)^{d-1}\kappa^{d/2}$.

Separately let $D_*=\max_i |a_i-\sqrt{m/M}\,b_i|$. By (10), the coordinate attaining the maximum requires an initial or remaining centered displacement at least $(c D_*-C)\sqrt M$. For $D_*$ larger than a fixed constant, impose (6) on that coordinate with $B=\min(c' D_*,M^{1/10})$ for small $c'>0$. Its cost and the cost from (9) summed over that coordinate's labels give the bound
$$
                    C_r e^{-c_r D_*^2}+O_{r,\kappa}(M^{-P_0}).
$$
When the cutoff $M^{1/10}$ is used, the initial failure is absorbed into the last error. The estimate holds for small $D_*$ by increasing the constant. Take the minimum of the two bounds. For the main terms use the geometric mean with arbitrarily small positive weight on the second one. This absorbs the logarithm into the allowed power loss in $\kappa$ and yields (15).

By (11), a successful tuple of witnesses with next bands $\mathbf b$ implies that the **entire** coarse cell belongs to
$$
                \{v:r_i v+c_i\in E_{m,b_i}(y_i)\ \forall i\}.
$$
The landing integers reach the same chosen lift with the remaining dates and grades, and the strict condition holds on the remaining reverse words. Hence (15) can be multiplied by the cell length and summed only over cells included in that child intersection. No boundary regularity of the child sets is needed. Taking a union over next bands and summing over the parent bands, use
$$
        \sup_{\mathbf b}\sum_{\mathbf a\in\mathbb Z^d}
       \big(1+\max_i |a_i-\sqrt{m/M}\,b_i|\big)^{-L_0}\ll_{d,L_0}1
                                           \qquad(L_0>d).
$$
The discarded lengths and errors in (12) and (15) are negligible since the number of parent and child tuples together is $O_r(M^d)$, and the sum of the cell lengths is bounded. This proves (5).

## 6. Independent draws from the fibres

For (3) partition the line in cells $J$ of mesh $s=2^{-M}$. The event implies that for the cell of $U_1$ every $U_i$ lies in the concentric cell of three times the length, called $3J$. A cell with all these probabilities positive belongs to the intersection in (2) at mesh $C_rs$, up to endpoints. Thus there are $O_{r,\xi}(s^{-1} M^{-d/2+\xi})$ such cells. For any fixed $p>d$, the moment bound of ENTROPY (6), extended to trit targets in MAXWELL §6, gives
$$
              \sum_J\Pr(U_i\in 3J)^p\ll_{r,p}(s\sqrt M)^{p-1}.
$$
Each transformed interval has fixed-factor relative length and bounded overlap, so the estimate follows from the ordinary grid bound. By Hölder the event probability is at most
$$
  C_{r,p,\xi}
    \big(s^{-1}M^{-d/2+\xi}\big)^{1-d/p}
                 (s\sqrt M)^{d(1-1/p)}
       \ll_{r,p,\xi} s^{d-1} M^{\xi+d(d-1)/(2p)} .
$$
Take $\xi$ small and $p$ large to prove (3). For two coordinates the normalized mass of cells meeting both supports tends to zero also under either individual law, by the same cell count and the second moment bound. Hence the measures are mutually singular.

These estimates are for fixed multipliers. In particular the argument does not give uniformity in a multiplier whose numerator or denominator varies with the precision, and it does not assert that any fixed integer follows an independent fair path.
