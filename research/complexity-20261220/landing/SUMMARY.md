# Exactly what sublinear queries can tell about an arrival clock

**PROPOSED, source-qualified.** We use [CLOCKS](CLOCKS.md), especially its uniform twisted rotation bound (4), [FLIPS](FLIPS.md) and their stated dependencies. In addition we use the bounded correction and its limiting law in [PHASE (9), (11)](../orbit/PHASE.md). This note treats arbitrary bounded tests of the two clocks. It identifies the strong low-degree limit even for tests which change with n.

## 1. Result

Use the notation of CLOCKS. For x uniform on $[2^n,2^{n+1})$, choose a fixed arrival class or a single escaping component C of positive density p. Off C set $F_n(x)=0$. On C set
$$
                     F_n(x)=h_n(l(x),g(x))
$$
for **arbitrary** $h_n:\mathbb Z^2\to[-1,1]$. The conclusions also hold for the finite arrival deadline $5n$ as in CLOCKS §1.

Fix $0\le\tau<1$, let $t=\lfloor\tau n\rfloor$, and reveal the lowest t digits for free. All other free input bits are charged. The free digits determine $Q_t$, the number of odd departures through t steps. The two relevant statistics are
$$
          U_n=\log_2 x-n,\qquad Z_n=\frac{Q_t(x)-t/2}{\mu\sqrt n}.
$$
Here $\gamma=\log_2 3$, $\mu=1-\gamma/2$. The limiting pair $(U,Z)$ has independent coordinates. U has density $(\ln 2)2^u$ on $[0,1)$ and $Z\sim N(0,\sigma^2\mu\tau)$ with $\sigma^2=1/(4\mu^3)$. This follows directly from the fair parity bijection on the low t bits and approximation of U by a fixed number of highest bits. At $\tau=0$ put $Z=0$.

Take a subsequence on which the following locally finite signed measures converge weakly against compactly supported continuous functions,
$$
    \nu_n=\frac1{\sqrt n}\sum_{l,g\in\mathbb Z}
           h_n(l,g)\,\delta_{(l-\gamma g-n,\ (g-n/(2\mu))/\sqrt n)}
                  \longrightarrow h(s,w)\,ds\,dw.                 \tag{1}
$$
Such subsequences always exist and $|h|\le1$. Indeed for weights 1 the measures converge to ordinary area. For a rectangle take the consecutive g in its vertical range. The fractional parts of $\gamma g$ are equidistributed uniformly in the starting g, by the elementary geometric sum for every nonzero Fourier mode. Count the admissible l and approximate on rectangles. Domination by these positive measures gives the assertion for arbitrary weights.

Let $\Theta$ have the limiting law of $l-\gamma g-\log_2 x$ on C from PHASE, and let $G\sim N(0,\sigma^2(1-\mu\tau))$. Take these variables independent of each other and of $(U,Z)$. Set
$$
               K(u,z)=p\,\mathbb E[h(u+\Theta,z+G)].             \tag{2}
$$
This is well defined almost everywhere under the law of $(U,Z)$ even if the correction distribution is singular. Adding the independent U and G gives absolute continuity in both coordinates. No regularity of h is required.

Let $P_d$ be the Walsh projection onto degree at most d **in the charged bits alone**, allowing unrestricted dependence on the others. For any $d_n\to\infty$ with $d_n=o(n)$, and any bounded continuous functions $J_b$ approaching K in $L^2(U,Z)$ as $b\to\infty$, we claim
$$
  \boxed{\displaystyle
      \lim_{b\to\infty}\limsup_n
         \|P_{d_n}F_n-J_b(U_n,Z_n)\|_2=0 .}                        \tag{3}
$$
Limits referring to h or K are along the subsequence in (1). The two limits avoid evaluating an almost-everywhere defined kernel at exact lattice points.

For signs $h_n\in\{-1,1\}$, the best limiting success conditional on C using $o(n)$ expected charged probes is
$$
                   \boxed{\displaystyle
              \frac12+\frac{1}{2p}\mathbb E|K(U,Z)|.}             \tag{4}
$$
The upper bound allows quantum and adaptive algorithms. A classical predictor attains the limit using the low-word count and a slowly growing number of leading bits. This is a nonuniform statement about query cost, with unrestricted preprocessing and computation. When **every** bit costs a probe, the low-word count disappears. In this case knowing a bounded number of leading bits to a chosen accuracy is as powerful in the limit as any sublinear probing strategy.

Two examples illustrate the scope.

* Predicting whether $g\ge n/(2\mu)$ has optimal limiting success $1/2+\arcsin(\sqrt{\mu\tau})/\pi$. Here $h(s,w)=\operatorname{sgn}(w)$, so use the sign of Z. The Gaussian sign formula follows by the angular measure of two half-planes in a standard normal plane. In particular **any fixed edge over chance costs linearly many probes** when all queries are charged.
* Predicting the parity of the **number of ones in the binary expansion of g** has limiting success $1/2$ for every $\tau<1$. Assign arbitrary signs to negative g. For $g\ge0$ set $a_g=(-1)^{\operatorname{popcount}(g)}$. On an aligned dyadic block of length $2^k$ the exponential sum with these signs at any frequency $\xi$ has absolute value $\prod_{j<k}|1-e(2^j\xi)|$, with $e(v)=\exp(2\pi i v)$. Two consecutive factors have product at most a fixed constant strictly below 4 by compactness, since both cannot equal 2. Dyadic decomposition using at most two blocks per length gives $o(H)$ uniformly on intervals of length H tending to infinity. Use this in the rectangle calculation for (1), approximating the l-count by trigonometric polynomials in $\{\gamma g\}$ with small mean absolute error by ordinary equidistribution. It gives $h=0$. This test need not be periodic in the clock.

## 2. The angular average for an arbitrary test

We prove the analytic assertion needed to pass the coupled paths to (3). Fix a bounded interval I of positive length. Take $N=\lfloor\kappa n\rfloor$, $M=N-1$, and use all integers q with $w_q=(q-(n-N)/(2\mu))/\sqrt n\in I$. Their number is $H\sim |I|\sqrt n$. On $0\le u<1$ put
$$
 \begin{aligned}
      v&=\{u+\gamma q\},\qquad y=\lfloor2^{M+v}\rfloor,\\
      T_q&=n-M+\lfloor u+\gamma q\rfloor,\\
      A_{n,I}(u)&=\frac1H\sum_q \mathbf1_C(y)
                          h_n(T_q+l(y),q+g(y)).
 \end{aligned}
$$
Missing terms are zero. The claim is the **strong** limit
$$
 \lim_{\kappa\downarrow0}\limsup_n
   \left\| A_{n,I}(u)-
       \frac p{|I|}\int_I \mathbb E h(u+\Theta,w)\,dw
                \right\|_{L^2(du)}=0 .                            \tag{5}
$$

### Weak limit

Pair with a continuous $\psi(u)$ and use Lebesgue measure. In each summand rotate from u to v. Where $y\in C$ put
$$
       b=l(y)-\gamma g(y)-M-v,\qquad
       a=(g(y)-N/(2\mu))/\sqrt n .
$$
For fixed v, as q runs over the integers, $g=q+g(y)$ runs over the integers. The associated $l=T_q+l(y)$ is the unique integer satisfying
$$
        s=l-\gamma g-n\in[b,b+1),\quad u=s-b,\quad
        w=(g-n/(2\mu))/\sqrt n=w_q+a .
$$
Indeed $u=\{v-\gamma q\}$ and substituting $T_q$ gives the first two identities. Hence the paired integral is exactly
$$
     \frac{\sqrt n}{H}\int_0^1\mathbf1_C(y)
       \int_{[b,b+1)\times(I+a)}\psi(s-b)\,d\nu_n(s,w)\,dv.       \tag{6}
$$
Here y depends only on v. The correction b stays bounded by PHASE (9), since $\log_2 y-(M+v)=O(2^{-M})$. On members $a=O_{\Pr}(\sqrt\kappa)+o(1)$ by PHASE (6), transferred to log-uniform sampling by bounded density. The inner integral is bounded absolutely even for unbounded translations, by counting at most one l per g. For bounded shifts replace $d\nu_n$ by $h(s,w)\,ds\,dw$ uniformly. This follows from (1) on a finite mesh, with boundary-strip losses controlled by the unweighted measures converging to area and the modulus of continuity of $\psi$. Then replacing a by zero costs $O(\min(1,|a|))$ times a fixed constant. The resulting integral is continuous in b by continuity of translation in $L^1$ of the compactly supported test. The v-law of b on members tends to p times the law of $\Theta$, using the ordinary correction limit in PHASE (11) by partial summation. Formula (6) proves the asserted weak limit.

### Uniform approximation by finitely many angular frequencies

Weak convergence alone does not allow multiplying two averages read at the same angle. We use the following bound to obtain compactness.

Choose L large and truncate to $|w|\le L$ on the total label. This loses arbitrarily little in $L^2(du)$ in our successive limits by the bound on a above. On the retained labels $|l-\gamma g-n|\le C_0$ by the uniform bound on b. Take a fixed integer $m>2C_0+1$ and $D=\lceil(2L+2)\sqrt n\rceil$. The residues $l\bmod m,g\bmod D$ determine a retained label uniquely. Extend $h_n$ to this finite quotient using zero on unused residues. Read this periodic extension in the average even outside the retained region, paying at most twice the preceding truncation error. Write its Fourier expansion as
$$
              \sum_{\alpha,\beta} c_{\alpha\beta}
                       e(\alpha l+\beta g),\qquad
           \sum|c_{\alpha\beta}|^2\le1 ,
$$
where frequencies have denominators m and D respectively, centered in $[-1/2,1/2)$. For fixed $\alpha$ remove the smooth factor $e(\alpha(n+u))$ from the corresponding part of the average. Its j-th Fourier coefficient is
$$
   \sum_\beta c_{\alpha\beta}\,a_{j\beta}\,
                \widehat H_{M,\alpha,\beta}(j),\qquad
   a_{j\beta}=\frac1H\sum_q e(q((j+\alpha)\gamma+\beta)).
$$
This is the exact phase identity in [CLOCKS §3](CLOCKS.md) using the profiles defined there. For each j the frequencies in the multiplier have spacing $1/D$ modulo one. Thus
$$
      \sum_\beta |a_{j\beta}|^{3/2}\ll 1+D/H\ll_{I,L}1
$$
by the geometric bound. Cauchy–Schwarz, splitting the multiplier into powers $3/4$ and $1/4$ in absolute value, gives for the high-frequency squared norm beyond $2^{m_0}$ the bound
$$
   O_{I,L}(1)\sum_\beta |c_{\alpha\beta}|^2
           \sum_{|j|\ge2^{m_0}} |a_{j\beta}|^{1/2}
                                 |\widehat H_{M,\alpha,\beta}(j)|^2 .
$$
The inner sum has limsup at most
$$
             O_I\big(A^{-1}+m_0^{-c}+(A\sqrt\kappa)^{1/2}\big)
$$
uniformly in both frequencies by [CLOCKS (4)](CLOCKS.md) on the near set and the geometric bound on its complement. No nonresonance hypothesis is needed. The fixed low frequencies are retained. The sum over the fixed m choices of $\alpha$ is harmless. For any required accuracy this approximates $A_{n,I}$ by a **fixed finite-dimensional space** spanned by $e((j+\alpha)u)$, with errors vanishing to that accuracy for sufficiently small fixed $\kappa$ and then large n. First fix L and then take A and the dyadic $m_0$ sufficiently large. Combining approximation and weak convergence on this space gives (5). For instance the squared norm is at most the squared norm of the projection plus the squared distance to the space, and the projection converges in the successive limits.

The same argument applies to an integrable density in the w coordinate by approximating in $L^1$ by interval step functions. Use $q=\lfloor(n-N)/(2\mu)+\sqrt n\,w\rfloor$ to read it. This differs from the interval convention by $O(n^{-1/2})$ in total variation on each fixed interval. When the original integer octave is used in place of continuous u, expectations of the averages and their products, tested against fixed continuous functions of u, have the same limits. Indeed each discrete profile as a function of u has $O(2^N)$ jumps of bounded size before averaging. Total variation retains that bound after averaging or taking fixed products. Use discrepancy $O(2^{-n})$ against the continuous law of U and approximate the continuous tests uniformly by step functions. No pointwise version of (5) at discrete angles is needed.

## 3. Low degree and many sparse toggles

We first record the weak pairing
$$
       \mathbb E[F_n J(U_n,Z_n)]
                      \longrightarrow \mathbb E[K(U,Z) J(U,Z)]    \tag{7}
$$
for every bounded continuous J. Apply the one-arm cut comparison of [FLIPS §§6–7](FLIPS.md) and [CLOCKS §2](CLOCKS.md), retaining the extra evaluation at time t. The centered prefix coordinate has the scale of $Z_n$. In the model it is the motion at normalized time $\mu\tau$, and the position w used to read the terminal grade at $1-\kappa$ is this Z plus an independent centered normal of variance $\sigma^2(1-\kappa-\mu\tau)$. To see the scale, at absolute time $sn$ the centered count divided by $\mu\sqrt n$ has limiting variance $s/(4\mu^2)$ and normalized time $\mu s$. The replacement preserves any bounded clock test by the counted joins in CLOCKS §2. The extra test J is handled by uniform continuity on compact sets, binning Z as well as w and discarding tails. At $\tau=0$ the prefix coordinate is deterministic. Sending $\kappa$ to zero changes the joint model law by vanishing total variation, by continuity of positive-variance Gaussian densities. Approximate the joint density by rectangles, or just its w-density when $\tau=0$, and apply (5). This gives (7).

Let $D(B)$ count charged bits of a Walsh subset B and $m_n=n-t$. For an even positive r independently sample r charged positions uniformly, toggling with multiplicities to form $x^I$. Orthogonality gives the nonnegative sum
$$
    M_{n,r}=\mathbb E_{I,x} F_n(x) F_n(x^I)
        =\sum_B |\widehat F_n(B)|^2(1-2D(B)/m_n)^r.               \tag{8}
$$
We show
$$
                \lim_{r\to\infty,\ r\ {\rm even}}
                    \limsup_n|M_{n,r}-\mathbb E K(U,Z)^2|=0 .     \tag{9}
$$

Here are details of the two limits. At fixed r repetitions cost $O_r(1/n)$. For distinct separated limiting positions $z_a$ retained by FLIPS §6, take the two model positions at $1-\kappa$ as in CLOCKS §2, coupled by the activity set $E=\bigcup_a(\mu z_a,z_a)$. On passage to time 1 their joint law changes by vanishing total variation on the diagonal and off it separately as in FLIPS §7. On the diagonal apply (5) to the **squared** test and the one-dimensional density. For this use a further subsequence for which (1) also converges with weights $h_n^2$, possible by the same compactness. Off the diagonal approximate the limiting density in $L^1$ by rectangles and apply (5) on both coordinates, using strong convergence for the product at a common angle. Thus each fixed-r limit is an average over independent uniform $z_a$ on $[\tau,1]$ of a functional of the terminal pair law. This functional is linear in the two strata, has absolute value at most their combined mass, and changes by at most their total variation in the sum-norm convention. In particular on the distinct stratum its value is
$$
    \mathbb E_{U,w,w'}\left[
        p\mathbb E_\Theta h(U+\Theta,w)\,
        p\mathbb E_{\Theta'} h(U+\Theta',w')\right] ,             \tag{10}
$$
integrating against the terminal subprobability in $(w,w')$, independently of U. The two displayed correction averages use the same law and are evaluated separately.

For precision about averaging the locations, the argument just given works on every retained subsequence with a limit of scaled locations away from the boundary, coincidences and coincident cut times. The two-stratum terminal laws vary continuously there in total variation. Indeed the pair at the end of the final active interval is the convolution of a weakly continuous incoming law with independent positive-variance normals. The preceding finite list of transitions is weakly continuous by Brownian continuity and the reflection principle. Gaussian convolution gives $L^1$ continuity by pointwise convergence and equality of masses. In the last complement the independent transition killed on meeting has the continuous killed heat density in the difference coordinate and ordinary heat density in the average coordinate. The diagonal contribution also varies continuously, since it equals the first marginal minus the marginal of the unmerged density. These facts give the claimed continuity. Dropping arbitrarily small neighborhoods of the exceptional boundaries now gives the integral over positions by FLIPS §6 and Riemann sums.

As r grows, for every sufficiently small $a>0$, with probability tending to one the active intervals cover $[\mu\tau+a,1-a]$. Indeed the intervals from all positions in $(\tau,1)$ cover this compact set and a finite subcover still works under sufficiently small perturbations. No activity precedes $\mu\tau$. Up to that date the two motions coincide at a random value Z. At $\mu\tau+a$ each is within $O(\sqrt a)$ of Z in mean absolute distance. Add independent Gaussian increments through $1-a$. If we continue independently all the way to time 1, the joint law differs in total variation by $O_\tau(\sqrt a)$ from that of
$$
                    (Z+G,\ Z+G')
$$
with independent copies G and $G'$ independent of Z. This follows by the translation and variance derivative bounds of Gaussian densities, with variance bounded below. Continuing independently changes the coupled rule with probability at most $O_\tau(\sqrt a)$, since the difference at $1-a$ has bounded density and the chance to hit zero over duration a integrates to this bound by reflection. The limiting pair therefore has no diagonal mass. Evaluating (10) on it gives $\mathbb E K^2$. Letting $a$ decrease to zero proves (9), independently of the extra subsequence chosen for squared tests. Equivalently any offending subsequence for a fixed r admits the same estimate after extraction, with the error controlled only by the coverage probability and a.

For fixed even r the contribution in (8) from $D(B)\le d_n$ is at least $(1-2d_n/m_n)^r\|P_{d_n}F_n\|_2^2$ for large n. Thus (9) gives a limsup at most $\mathbb E K^2$ for the projected squared norm. For fixed J the projection of $J(U_n,Z_n)$ has vanishing residual. Indeed approximate U by a fixed number of leading bits and use that the exact $Z_n$ costs no charged bits. Uniform continuity on compact sets and tightness suffice. Consequently (7) also holds with $P_{d_n}F_n$ in place of $F_n$. Expanding the squared norm in (3) and then sending b to infinity proves (3).

## 4. Optimal prediction

For a bounded-query algorithm returning a sign, its expected answer has absolute value at most one and degree at most twice the query cap in the charged bits. By (3), its correlation with $F_n$ is at most $\mathbb E|K|+o(1)$ for sublinear caps, by testing against $J_b$ and then taking b large. Truncate a conditional expected sublinear algorithm as in CLOCKS §4. Since $F_n$ vanishes off C, dividing by the membership probability tending to p gives the upper bound in (4).

Conversely take finite rectangular partitions of $(U,Z)$ using leading binary digits of $2^U$ and increasingly fine bounded Z intervals plus tails. Use boundaries of zero limiting probability, omitting the Z partition for $\tau=0$. For a fixed partition the optimal sign on each cell gives limiting correlation equal to the $L^1$ norm of the cell averages of K by (7) and bounded approximation of the indicators. Refining gives $\mathbb E|K|$, by density of continuous tests. A diagonal choice of slowly increasing precision gives (4).

There is also a subsequence-free formulation. For **every** sign table sequence, the excess conditional success of any sublinear strategy over the best predictor based on $Z_n$ and b leading bits tends to at most zero in the successive limsup in n and limit in b. Otherwise choose a violating sequence with b tending to infinity, extract (1), and use (4) and the fixed-partition predictors above. No rate of growth for the accuracy of the angular estimate is asserted.

## 5. Almost all bits can be revealed at random

There is a stronger version of (4). Conditional on the same free prefix, let S be a uniformly random set of $k_n$ of the charged positions, independent of x, where $k_n\to\infty$ at **any** rate and $k_n\le n-t$. Show S and **every input bit outside S** to the predictor. It can use $o(k_n)$ expected additional probes to S. Its limiting optimal success is still (4).

Indeed for fixed S the capped algorithm has low degree in S. In the average over S its available squared projection norm at degree $d=o(k_n)$ is
$$
                \sum_B |\widehat F_n(B)|^2
                          \Pr_S(|B\cap S|\le d).                 \tag{11}
$$
If $D(B)/m_n>\epsilon$ the probability tends uniformly to zero by the hypergeometric mean and variance, which are at least $\epsilon k_n$ and at most $k_n$ respectively. For $D(B)/m_n\le\epsilon<1/2$ the total energy is at most $(1-2\epsilon)^{-r}M_{n,r}$ for each fixed even r by (8). Taking n large, then $\epsilon$ small, then r large gives the same limsup $\mathbb E K^2$ as in §3. The approximations of $J_b$ by bounded leading-bit tables have bounded degree in S for every S. Thus the squared-distance proof of (3) works unchanged in mean over S, increasing the cap to a diverging sublinear one if necessary. Apply §4. The attaining predictor can afford a slowly increasing number of leading bits even if they are all in S.

For example hide $\lceil\log\log n\rceil$ uniformly random bits of the entire word. To predict first-arrival odd-count parity with a fixed edge on successful inputs one still needs order $\log\log n$ probes to those holes. This is an average over random locations. No assertion is made for a deliberately chosen exceptional set of holes.

## 6. Finite check

[check_summary.py](check_summary.py) computes the optimal sign given the low-word odd count and two leading bits, comparing it with the entire low word plus those two bits, on the first visit to 1 by $5n$. It uses integer tests for the two examples of §1, verifies the charged Walsh spectrum by two decompositions and checks (8) for $r=2,4$ by direct toggle sums. With `--depth 14` and seven free low bits the success fractions for the weight-parity example at that octave are 0.648933 and 0.663306 respectively. Small depths have strong finite-size bias. The comparison checks the finite identities without verifying the analytic limits.
