# One-sided traces of the stationary law on a complete dyadic grid

**PROPOSED, source-qualified.** There is a common distribution at the scale of the dyadic mesh, down to the individual grid sites. Each positive cycle contributes its own scalar times this distribution. An escaping component gives zero here. We compute the common profile and its multiplicity law. A different measurement on a finite stopped series separates the cycles by odd frequency, even with infinitely many cycles. A single scalar limit of the fair ternary law in (17) detects escape, without testing a real coordinate. [Section 8](#8-one-depth-suffices) gives a shorter one-depth version. Determining the absolute scalar from the stationary law independently of the cycles remains open.

Use the shortcut $T(2v)=v$, $T(2v+1)=3v+2$ and odd departure count $Q_t$. For a primitive positive cycle $C$ put
$$
 P_C=\text{period},\quad q_C=\text{odd count},\quad
 \theta_C=P_C\log 2-q_C\log 3>0,\quad c=\log(2/\sqrt3).
$$
The strict inequality follows by multiplying the step ratios round the lap. With natural basin densities $p_C$, take
$$
                  K_C=c P_C p_C/\theta_C,\qquad K=\sum_C K_C.
$$
These are exactly the coefficients of [Point (2)](../slope/POINT.md). The proof below uses [Diagonal §2][diag] as in [Fibres §1](../slope/FIBRES.md), [Balance, first row](../residue/BALANCE.md), [Renewal §§3.1,6](../flip_audit/RENEWAL.md) and the [pair bound (P)](../logspace_audit/PAIR.md). The multiplicity law also uses the unequal-grade argument of [Angular §1.1](../flip_audit/ANGULAR.md). These inputs are proposed arguments.

## 1. A grid measurement

For independent gaps with $\Pr(G_i=l)=2^{-l}$, $l\ge1$, write $S_i=G_1+\cdots+G_i$. Evaluate the same series in two places,
$$
      (X,Z)=\sum_{i\ge1}3^{i-1}2^{-S_i}
                     \quad\text{in }\mathbb R\times\mathbb Z_3.
$$
Convergence follows from $S_i/i\to2$ in the real factor and divisibility in the other. The joint law is stationary for the two equally likely maps $F_e(t)=(3^e t+e)/2$, $e=0,1$, on both factors. Indeed the gaps are the successive waiting times for ones on a fair binary tape. Modulo diagonal integer translations the projected law $\nu$ thus satisfies $[2]_*\nu=(\nu+[3]_*\nu)/2$.

Take $h=2^{-d}$ and $y\in h\mathbb Z_{>0}$. For $0\le r\le1$ define
$$
 L_d(y,r)=\lim_{k\to\infty} 3^k\Pr(Z\equiv y\bmod3^k,\ y-rh<X\le y),
$$
and define $R_d$ with $y<X\le y+rh$. Take these limits **at each fixed site**. For a word $w$ of $d$ fair bits in forward time let $F_w$ be the composition in that order and $q(w)$ its number of ones. Write $\sigma_d$ for the probability law of $F_w(0)$, including its atom at zero.

Both limits exist and $R_d=0$ everywhere. With finitely many positive cycles,
$$
 \boxed{\displaystyle
    \sum_{y\in h\mathbb Z_{>0}}\sup_{0\le r\le1}
      \big| L_d(y,r)-r K\sigma_d(\{y\})\big|\longrightarrow0.} \tag{1}
$$
In fact (1) holds separately for the contribution of **each** cycle, using $K_C$, even if there are infinitely many. In that case the total left mass tends to infinity in the extended sense by $p_C\gg\theta_C$ from [Point (4)](../slope/POINT.md). For the ordinary cycle $K_{\{1,2\}}=p_{\{1,2\}}$.

### Unfolding the trace

For a positive integer $x$ let $M_x$ be the atomless weak limit of $3^k\Pr(X\in\cdot,Z\equiv x\bmod 3^k)$. To see that Diagonal §2 gives this version too, first stop the real sum at $k$, obtaining $Z_k$. On the trit event, $v=(x-Z_k)2^{S_k}/3^k$ is an odd positive integer, the unpadded inverse start of [Fibres (2)](../slope/FIBRES.md). In particular $M_x$ is supported on $[0,x]$. The extra real tail is $3^k2^{-S_k}X'$ for an independent copy $X'$. Its scale is at most $x/v$ and tends uniformly to zero there. Indeed for bounded $v$ either there are finitely many visits to $x$, or each further lap multiplies the scale by $e^{-\theta_C}<1$. The stopped masses are bounded by weak convergence, so adding the tail preserves the weak limit.

Unfold the outer $d$ bits, using stationarity. Inverting $y$ along a word gives $x=F_w^{-1}(y)$ whose denominator divides $3^{q(w)}$. For $k>d$ trit compatibility requires $x$ integral and leaves a congruence at precision $k-q(w)$. A nonpositive integer is impossible for either interval because the inverse real radius is at most one, $X>0$, and $Z$ is a ternary unit. The right trace now vanishes by support and atomlessness. Put
$$
       N_x(E)=M_x(x-E),\qquad
       H_{x,q}(r)=3^q N_x((0,r3^{-q}]).
$$
If $x$ is nonperiodic then $x\ge3$, and every inverse path to it avoids 1 and has distinct inputs. Balance gives $x-Z_k\ge x/1.7>1$. Thus only cycle states occur and the exact left formula is
$$
 L_d(y,r)=\sum_C\sum_{x\in C}
          \mathbb E_w\big[H_{x,q(w)}(r)1_{\{F_w(x)=y\}}\big].       \tag{2}
$$
Each site has finitely many candidate words. The limit in the measurement precedes all summation over sites.

## 2. Computing the radial average

For $x\in C$ choose $b>0$ sufficiently small, say $b<\min(2^{-P_C},1/4)$. Unfold $P_C$ bits at $y=x$. All inverse radii for $(0,b]$ are at most one, and the sole periodic predecessor at this length is $x$ on its lap. Indeed a word between positive integers has to follow the shortcut, by the parity bijection. Thus for Borel $E\subset(0,b]$,
$$
             N_x(e^{-\theta_C}E)=e^{-\theta_C}N_x(E).
$$
Consequently $N_x((0,u])/u$ is a continuous periodic function of $\log u$ for $0<u\le b$. Its mean is
$$
 \frac1{\theta_C}\int_{(e^{-\theta_C}b,b]}\frac{dN_x(u)}{u}
                       =\frac{c p_C}{\theta_C}.                   \tag{3}
$$
For the first identity integrate by parts, using scaling to cancel the boundary terms.

Here are details for the second identity. Call this interval $D$. Replace $N_x$ by its stopped version at grade $j$ and average $1\le j\le J$. This recovers the integral as $J\to\infty$ by atomlessness. Each odd start $v$ visiting $x$ at time $t$ of grade $j$ contributes $1/v$ before division by $J$ if $u=v3^j2^{-t}\in D$, by inverse uniqueness. Every odd start in the basin has exactly one such visit. At the first visit $x/3\le u\le x$ by Balance, allowing an extra factor $4/3$ for a departure from 1 on the ordinary cycle. Subsequent visits multiply $u$ by $e^{-\theta_C}$, so the selected visit has positive grade and occurs within a bounded number of extra laps.

The total contribution of $j\le J,t>8J$ is negligible. Indeed at fixed $t,j$ there are at most $\binom tj$ starts and $1/v\le e^{\theta_C}3^j2^{-t}/b$. Sum as in [Fibres §1](../slope/FIBRES.md) using
$$
   \sum_{t>8J}\binom tj3^j2^{-t}
      \le 4\cdot 9^j(2/3)^{8J}.
$$
For $t\le 8J$ all such starts have $v\le b2^{8J}$. On octaves tending to infinity, Renewal §3.1 gives selected grade $\log v/(2c)+o(\log v)$ off a vanishing fraction of each octave, since only bounded extra laps intervene. Thus replacing the grade cutoff by $v\le\exp(2cJ)$ costs $o(J)$ in the reciprocal sum. Explicitly, allow any fixed relative tolerance, discard exceptions on all octaves through $2^{8J}$ at cost $o(J)$, and bound the intervening band by its logarithmic width before taking the tolerance to zero. The odd starts in this basin have density $p_C/2$, by subtracting even starts using $T(2v)=v$. Partial summation gives $c p_C J+o(J)$ as required.

The family $H_{x,q}(r)$ is bounded for $q\ge0$. Its consecutive averages of length $m$ tend uniformly in starting grade and $0\le r\le1$ to $r c p_C/\theta_C$. For each positive $r$ use (3) and the irrational rotation by $\log 3/\theta_C$, dropping boundedly many initial grades. Uniformity in $r$ follows from monotonicity and a finite grid.

## 3. Synchronization gives total variation

Let $W$ be a uniform binary tape and $w(W)$ its first $d$ shortcut parities, a uniform word. Put $Y(W)=F_{w(W)}(0)$ and $Q(W)=Q_d(W)$. For any fixed positive integer $x$, use $w=w(W+x)$ in (2). By Pair (P), with probability $1-O_x(d^{-1/2})$,
$$
 Q(W+x)=Q(W),\qquad F_{w(W+x)}(x)=Y(W).
$$
Indeed the counted states agree and subtracting $3^{Q(W)}2^{-d}W$ gives the second equality. Likewise applying Pair to $W,3W$ with initial grades $0,1$ gives
$$
 Q(3W)=Q(W)-1,\qquad Y(3W)=Y(W)
$$
off $O(d^{-1/2})$ probability. Multiplication by three preserves the uniform law. Therefore the joint laws of $(Y,Q)$ and $(Y,Q+1)$ differ in total variation by $O(d^{-1/2})$. Iterating the estimate allows replacement of $H_{x,Q}(r)$ in the measure by its average at $Q,Q+1,\ldots,Q+m-1$ with total error $O_x((1+m)/\sqrt d)$, even with a separate choice of $r$ at each site. Take $m=\lfloor d^{1/4}\rfloor$ and use §2. Summing over $x\in C$ proves (1).

## 4. Multiplicity after projection modulo one

The reduction of $\sigma_d$ to fractional parts has masses $2^{-d}B_d(j)$ at $j/2^d$, $0\le j<2^d$, where
$$
              B_d(j)=\#\{0\le q\le d: Q_d(-3^{-q}j)=q\}.
$$
Here inverses use residues modulo $2^d$. This follows from the parity bijection and $2^dY(W)\equiv-3^{Q(W)}W\pmod{2^d}$. For $J$ of this projected law we get
$$
    \boxed{\displaystyle B_d(J)/\sqrt d\ \Longrightarrow\ V,
         \qquad f_V(v)=4v^2e^{-v^2}/\sqrt\pi\quad(v>0).}          \tag{4}
$$
Thus a set of $O_\epsilon(2^d/\sqrt d)$ phases carries at least $1-\epsilon$ of the projected mass for large $d$. If $K$ is finite, the same weak limit multiplied by $K$ holds for
$$
       \frac{2^d}{\sqrt d}
             \sum_{y\equiv J/2^d\bmod 1} L_d(y,1),
$$
summing over positive grid sites. In fact (1) bounds the expected absolute error after dividing the unscaled site sum times $2^d$ by $B_d(J)$ and comparing to $K$. Then use tightness in (4).

### Proof of (4)

Take $J=-3^{Q(W)}W\bmod2^d$. Then
$$
 B_d(J)=\sum_{g\in\mathbb Z}1_{\{g+Q_d(3^gW)=Q_d(W)\}}.
$$
For a fixed list $g_0=0,g_1,\ldots,g_m$ with $g_i/\sqrt d\to z_i$, the probability of a common final grade tends to
$$
       \operatorname{erfc}(\max_i z_i-\min_i z_i).                 \tag{5}
$$
To justify this, first shift grades so the minimum is zero and multiply the uniform tape by the corresponding unit. For any two indices let $a$ be their initial grade gap. Their inputs after taking the lower as reference are $U,3^aU$. Until first grade equality their gap, centered at $a$ and scaled by $\sqrt d$ at time scale $d$, has Brownian limit of variance rate $1/2$ when continued after equality by independent fair parity increments on each arm. This is exactly the stopped covariance argument of [Angular §1.1](../flip_audit/ANGULAR.md), using [Haar §2](../flip_audit/HAAR.md) only at nonzero gaps. The gap jumps by at most one. For $a/\sqrt d\to z\ge0$, reflection therefore gives limiting first-tie probability $\operatorname{erfc}(z/\sqrt t)$ by date $\lfloor td\rfloor$, $t>0$, including $z=0$.

A first tie by $(1-\epsilon)d$ gives equal final grades and states except on probability $o(1)$. At a tie the state difference is an integer difference of the two additive intercepts. Both intercepts stay polynomial up to date $d$ with probability $1-o(1)$ by the marginal square-root contraction of Angular §1 and a union bound. At the stopping prefix with these bounds, use Pair (P) on the fresh bits with gap zero. Apply this to finitely many pairs. If the two extreme grades tie by $(1-\epsilon)d$, every intermediate arm must have tied at least one of them by then since order cannot reverse without equality. All thus agree at the end up to $o(1)$ probability. Conversely a common final grade requires the extremes to have tied by $d$. Let $\epsilon\downarrow0$ to prove (5).

The probability in (5) is bounded by $4\exp(-c'\max_i |g_i|^2/d)$ with absolute $c'>0$ from the two binomial marginals for a farthest pair. Thus the $m$-th moment of $B_d(J)/\sqrt d$ tends by Riemann summation to
$$
   \int_{\mathbb R^m}\!\operatorname{erfc}(\operatorname{range}(0,z_1,\ldots,z_m))\,dz
        =(m+1)\Gamma((m+1)/2)/\sqrt\pi .
$$
Indeed the volume with range at most $t$ is $(m+1)t^m$ by splitting according to the minimum. These are the moments of the displayed density, determined by its Gaussian tail. This proves (4).

## 5. A finite series separates the cycle frequencies

Here the trit depth and the real resolution vary together. Keep the first $k$ gaps only, writing $Z_k$ for the finite dyadic sum and $[Z_k]$ for its least nonnegative integer residue modulo $3^k$. Put
$$
 \phi_k=\left\{\frac{[Z_k]-Z_k}{3^k}\right\},\qquad
 B(k,L)=2^L\Pr(0<\phi_k\le 2^{-L}),\qquad
 \rho=\log_3 2.
$$
For $k\ge1$, $L\ge1$ and $k<\rho L$ the opposite window $[1-2^{-L},1)$ has zero probability. For $0<r<\rho$ distinct from every cycle frequency $q_C/P_C$, take integers $k,L\to\infty$ with $k/L\to r$. For **every** $J\to\infty$ with $J=o(L)$,
$$
 \boxed{\displaystyle
     \frac1J\sum_{i=0}^{J-1} B(k+i,L)
          \longrightarrow
              \sum_{C:q_C/P_C<r} K_C .}                           \tag{6}
$$
The sum is finite even if infinitely many cycles exist. No escaping component occurs. In particular, at continuity points sufficiently close to $1/2$ on the right the limit is exactly the ordinary basin density. By [Point §1](../slope/POINT.md) one can use $r=3/5$.

### An exact count and the removal of whole laps

For each $t=S_k$, the parity word determines a unique odd start residue $v\bmod 2^t$ reaching an integer at time $t$, with $Q_t(v)=k$. Its endpoint is $Z_k+3^k2^{-t}v$. Therefore $\phi_k=v/2^t$ with the representative $0<v<2^t$. Each word has probability $2^{-t}$ and all length-$t$ words starting with an odd departure and having $k$ ones occur. Thus
$$
     B(k,L)=\sum_{t\ge L}2^{L-t}
            \#\{1\le v\le 2^{t-L}:v\text{ odd},\ Q_t(v)=k\}.    \tag{7}
$$
For the opposite window replace $v$ by the negative representative $v-2^t$. Its endpoint is a negative integer, impossible if $2^{-t}|v-2^t|\le 2^{-L}$ since $Z_k>0$ and $3^k2^{-L}<1$.

Set $a=L\log 2-k\log 3$, $\epsilon=e^{-a}$. Let $N_{j,x}$ be the stopped version of $N_x$ at grade $j$. Equation (7) is exactly
$$
                 B(k,L)=\epsilon^{-1}\sum_{x\ge1}
                                  N_{k,x}((0,\epsilon]).
$$
Here $N_{j,x}$ places mass $3^j2^{-t}$ at $v3^j2^{-t}$ for each odd launch $v$ with $Q_t(v)=j$ and $T^t v=x$. If $j=0$ include just the atom of mass one at $x$ when $x$ is odd. Put $N_{j,x}=0$ for $j<0$.

For $\epsilon<1/4$ every such visit has already made at least one full lap by the first-visit bound of §2. Fix $b\in(0,1/4)$ and suppose $\epsilon<b$. For each cycle let
$$
   m=\left\lfloor\frac{a+\log b}{\theta_C}\right\rfloor,\quad
   u=\epsilon e^{m\theta_C},\qquad j=k-m q_C .
$$
Remove $m$ full laps ending at each $x\in C$. This is reversible, by the same lower bound at every removal since $u\le b$. It gives the exact contribution
$$
                  \sum_{x\in C}\frac{N_{j,x}((0,u])}{u},
                  \qquad be^{-\theta_C}<u\le b.                 \tag{8}
$$
For a nonzero term we must have $j>0$, so
$$
       k P_C\log 2>q_C(L\log 2+\log b-\theta_C).
$$
The numbers $\theta_C$ are uniformly bounded by Balance, including the ordinary cycle by direct calculation. Hence $q_C/P_C\le r+o(1)$ for every contributing cycle. For any $r'<\rho$ there are only finitely many cycles with $q_C/P_C\le r'$, since $P_C(\log2-r'\log3)\le\theta_C$ bounds their periods and a word fixes at most one periodic point.

For each remaining cycle of frequency strictly below $r$, $j=(kP_C-Lq_C)\log 2/\theta_C+O_C(1)\to\infty$. By atomlessness and weak convergence we may replace $N_{j,x}$ by $N_x$ in (8) with error $o(1)$ uniformly on that interval of $u$. This proves the pointwise formula retaining the logarithmic phases. Equation (3) applies on this interval too by taking $b$ smaller if necessary for the finitely many cycles, or directly by lap removal and weak convergence. The rotation by $\log 3/\theta_C$ is irrational, giving (6) by averaging over $i$.

## 6. A test of escape using only the ordinary ternary residue

There is a complementary measurement that discards the real sum. Define
$$
 D(k,L)=2^L\Pr([Z_k]\le 3^k 2^{-L}),\qquad
 \mathcal D_L=\frac1L\sum_{k\ge1}D(k,L)\delta_{k/L},\qquad
 \lambda_+=1_{(\rho,\infty)}\,dr .
$$
This tests the fair Syracuse trit law on the initial interval of relative length $2^{-L}$. In particular $D(k,L)=0$ below $k/L=\rho$. There are two different conclusions, with convergence against continuous compactly supported tests on the specified open sets.
$$
 \begin{aligned}
   \mathcal D_L\to\lambda_+\quad\text{on }(\rho,\infty)
      &\iff \log T^n x=o(n)\quad\text{for every }x>0,\\
   \mathcal D_L\to\lambda_+\quad\text{on }(0,\infty)
      &\iff \text{no positive orbit escapes}.
 \end{aligned}                                                    \tag{9}
$$
Here $x$ ranges over integers. In the first case, any subexponential escape contributes excess mass concentrating at the single boundary point $\rho$. The second test sees it. Neither test excludes a positive cycle. We prove the reductions, leaving the unconditional estimates open.

For precision, group the escaping starts by eventual meeting at possibly unequal times. For each such component $E$ choose one representative $x_E$ and write $p_E$ for its natural density. We now also use the positivity and exhaustion statements of [Spectrum §1](../response/SPECTRUM.md), based on Renewal. The cycle and escape component densities are positive and sum to one. For a test function $f$ put
$$
 \begin{aligned}
  U_L(f)&=(\rho-1/2)\sum_E p_E\frac1L
                \sum_{l=1}^L f\left(\rho+\frac{\log_3(T^l x_E)}L\right),\\
  \mathcal B_L&=\frac1L\sum_{k\ge1}B(k,L)\delta_{k/L}.
 \end{aligned}
$$
For every continuous compactly supported $f$ on $(0,\infty)$ we have
$$
   \mathcal B_L(f)=\lambda_+(f)
        +\sum_C K_C\int_{q_C/P_C}^{\rho} f(r)\,dr
        +U_L(f)+o(1).                                            \tag{10}
$$
This time **all** cycles are allowed, since $K_C(\rho-q_C/P_C)=(\rho-1/2)p_C$. For nonnegative $f$ we also have
$$
     \tfrac12 U_L(f)-o(1)\le
        \mathcal D_L(f)-\lambda_+(f)\le U_L(f)+o(1).              \tag{11}
$$
No assumption on the existence of escape rates or their limiting distributions is needed.

### The count at the original input

With the representatives in (7) the actual endpoint $y=Z_k+3^k v/2^t$ satisfies $0<y<3^k$. Indeed $T^t(v-2^t)=y-3^k<0$. Thus $y=[Z_k]$ exactly, and
$$
 \begin{aligned}
  \mathcal B_L(f)&=\frac1L\sum_{s\ge0}2^{-s}
           \sum_{\substack{v\le 2^s\\v>0\text{ odd}}}
                       f(Q_{L+s}(v)/L),\\
  \mathcal D_L(f)&=\frac1L\sum_{s\ge0}2^{-s}
           \sum_{\substack{v\le 2^s\\v>0\text{ odd}}}
                       f(Q_{L+s}(v)/L)1_{\{v R_{L+s}(v)\le2^s\}},\\
  R_t(v)&=\frac{T^t v}{3^{Q_t(v)}2^{-t}v}\ge1 .
 \end{aligned}                                                   \tag{12}
$$
The second identity follows by applying the trit cutoff to $y$. If the support is below $A$, discard $s>(4A+4)L$ with exponentially small error by $Q_{L+s}\ge Q_s$ and the binomial tail on the full binary period. Terms $s<\epsilon L$ cost $O_f(\epsilon)$.

Write $\mu=1-(\log_2 3)/2$, $u_0=\mu/(1-\mu)=2\rho-1$. Take $v$ uniform through $2^s$ for $s/L$ in a compact subinterval of $(0,\infty)$ and set $t=L+s$. We can condition on odd $v$ at cost two in any exceptional probability. We can also use the first half of the interval at bounded cost. The octave statements in Renewal §3.1 transfer by taking finitely many top octaves first, then removing the cutoff.

For $s/L\ge u_0+\epsilon$ we have $t<s/\mu-c_\epsilon L$. The maximal count bound of Renewal gives
$$
             Q_t(v)=t/2+o_{\Pr}(L),\qquad R_t(v)=1+o_{\Pr}(1).
$$
Indeed $v\ge2^{s-o(L)}$ with high probability and the lower estimate $T^i v\ge v3^{Q_i}2^{-i}$ then keeps all states exponentially large through $t$. Sum the logarithmic corrections $\log(1+(T^i v\bmod2)/(3T^i v))$. Hence the discarded edge strip in the second sum has vanishing relative size. The common contribution in the limit, on sending $\epsilon\downarrow0$, is
$$
         \frac12\int_{u_0}^{\infty}f((1+u)/2)\,du=\lambda_+(f).
$$

For $s/L\le u_0-\epsilon$ take $l=\lfloor L-s/u_0\rfloor$. Let $x(v)$ be the chosen representative of the component of $v$, using any one cycle state on each periodic component. Then
$$
   \frac{Q_t(v)}L=\rho+\frac{Q_l(x(v))-\rho l}{L}+o_{\Pr}(1).       \tag{13}
$$
To check this, at arbitrarily small fixed exceptional probability choose a finite floor by Renewal §3.1. A state $z$ in that floor is reached by $s/\mu+O(\sqrt s)$, and the first visit to any such $z$ has time $s/\mu+O_{\Pr}(\sqrt s)$ and count $s/(2\mu)+O_{\Pr}(\sqrt s)$. The remaining time is $l+o_{\Pr}(L)$. The counts at equal horizons from $z$ and its representative differ by a bounded amount at all horizons, since their paths eventually meet. This is uniform for the chosen finite floor. Use $s/(2\mu)=\rho(L-l)+O(1)$, then remove the floor. These estimates are uniform on the indicated ranges by the sequence criterion.

On a cycle $Q_l(x(v))=lq_C/P_C+O_C(1)$. On an escape, Balance gives $Q_l(x_E)-\rho l=\log_3 T^l x_E+O_E(1)$. For both the full interval and its first half, the component probabilities on odd starts converge to $p_C,p_E$ by $T(2v)=v$, in total variation by exhaustion. One may therefore truncate to finitely many components before using their individual errors. The sum over $s$ in (13) gives the uniform average over $l/L$ times $u_0/2$. In detail, changing $s$ by one moves $l$ by a bounded amount, and $Q_l$ changes by at most one per date. Interpolate the counts linearly and use uniform continuity of $f$ to replace either mesh by integration. The omitted strips near $s=0,u_0 L$ cost $O_f(\epsilon)$.

This proves (10). In the second sum in (12) the cycle contributions vanish on this range. For each fixed cycle the position in (13) is strictly below $\rho$ by a fixed margin, and truncation handles all others. For an escaping input $1\le R_t(v)<1.7$ by Balance. Thus restricting $v$ to the first half always passes the trit test there. This gives the lower bound of (11) and keeping the whole interval gives the upper bound.

### Detecting slow and fast escape

If each $\log T^n x=o(n)$, then $U_L$ vanishes in the limit on $(\rho,\infty)$ by truncation to finitely many components. If a representative has $\log_3 T^L x_E\ge\delta L$ along a subsequence, then the last $\delta L/2$ dates have $\log_3 T^l x_E\ge\delta L/2$ since one step multiplies by at most two. Growth is also bounded above by $L\log_3 2+O_E(1)$. A fixed nonnegative continuous test supported strictly above $\rho$ detects this component in (11). Eventual meeting transfers the growth condition to each representative. Finally, for any escaping component, a compactly supported test equal to one on $[\rho,2]$ detects positive excess by (11), regardless of speed. This proves (9).

## 7. Exact weights of the excess and the escaping flux

The two-sided bounds of (11) can be made exact. For an escape put
$$
   R_\infty(v)=\lim_{t\to\infty}R_t(v),\qquad
   b_E=\lim_{N\to\infty}\frac1N\sum_{v\le N,\ v\in E}R_\infty(v)^{-1}.
$$
The limits exist and $p_E/1.7\le b_E\le p_E$. In fact
$$
    \boxed{\displaystyle
      \mathcal D_L(f)=\lambda_+(f)+(\rho-1/2)\sum_E b_E\frac1L
        \sum_{l=1}^L f\left(\rho+\frac{\log_3(T^l x_E)}L\right)+o(1).}  \tag{14}
$$
Write $m_y=M_y(\mathbb R)$ for the total fair trit density. On each escaping component we also have
$$
    \boxed{\displaystyle
     c b_E=\lim_{n\to\infty}\frac{m_{T^n x_E}}{T^n x_E}
           =c p_E-\sum_{y\in E\text{ odd}}\frac{m_y}{y(3y+1)}.}  \tag{15}
$$
In particular, an escaping component would require linearly large fair trit densities along its orbit. The positive remainder in (15) is essential when summing a reciprocal drift on an unbounded component.

### Correcting the launch cutoff

By [Gap §2, (3)](../signed/GAP.md), over any distinct trajectory the sum of reciprocal states above $M$ is $O(M^{-\eta})$ for some absolute $\eta>0$, by dyadic summation. Thus on $E$, omitting all correction factors from states above $M$ changes $R_\infty$ by $O(M^{-\eta})$ uniformly, using Balance. With this truncation the mark $1_E g(R_\infty)$ is invariant above $M$ for every continuous $g$ on $[1,1.7]$, taking the mark zero outside $E$. Renewal §6 gives its natural mean. Take the uniform limit and use $R_\infty(2v)=R_\infty(v)$ to see that the law on odd launches of the component and correction has the same limit. This proves existence of $b_E$.

On odd launches through $2^s$, this limiting distribution is independent of the limiting uniform coordinate $v/2^s$. Indeed the same mean applies on every fixed subinterval by subtraction, and continuous tests approximate the joint law. For $s/L\le u_0-\epsilon$ as in §6, on escaping trajectories $R_t(v)-R_\infty(v)\to0$ in probability. The finite floor argument of (13) leaves a diverging number of steps from one of finitely many escaping floor states. On each, the remaining correction product tends to one. Thus $1_{\{v R_t(v)\le2^s\}}$ retains limiting mass $b_E$ on each $E$, since the boundary has zero probability under the product law. In (13) the test value on each component is deterministic up to vanishing error. Repeat the Riemann summation of §6 to obtain (14).

### The missing term at infinity

Fix $y\in E$. Write $V_y$ for the set of launches visiting $y$, and $R(v,y)$ for the correction through that visit. The visit is unique. Then
$$
       \frac{m_y}{y}=c\lim_{N\to\infty}\frac1N
                      \sum_{v\le N,\ v\in V_y} R(v,y)^{-1}.     \tag{16}
$$
Indeed the mean exists by truncating the factors above $M\ge y$ just as before. The odd launches have half the full mean when summed with denominator $N$, since an even start has the same correction as its half. For the left side, average the total stopped trit masses divided by $y$ over $1\le j\le J$. Each odd launch in the visit set contributes $1/(v R(v,y))$ before division by $J$, except for the single possible zero-grade visit. The argument of §2 again replaces the grade cutoff by $v\le e^{2cJ}$ with $o(J)$ error. For $t>8J$ the binomial bound applies with factor $3^j2^{-t}/y$, and for $t\le 8J$ necessarily $v\le y2^{8J}$. Partial summation proves (16).

The sets $V_{T^n x_E}$ increase to $E$ and their densities tend to $p_E$. For this last assertion truncate the launch experiment to those visiting a fixed finite floor, losing arbitrarily little upper density by Renewal §3.1. The finitely many floor states in $E$ all visit $T^n x_E$ for every sufficiently large $n$. The product remaining after that visit tends uniformly to one since it is the tail along $x_E$. Thus (16) gives the first equality of (15).

Finally, along every escaping path,
$$
          1-R_\infty(v)^{-1}=
               \sum_{y\text{ odd on the path}}\frac{R(v,y)^{-1}}{3y+1}
$$
by telescoping reciprocal factors. The tail over $y>M$ is uniformly $O(M^{-\eta})$ as above, allowing passage to natural means. Apply (16) to each term. This proves the second equality.

### A scalar test and a sum rule

In particular, with no assumption on the number of cycles or growth rates,
$$
 \boxed{\displaystyle
  \lim_{L\to\infty}\frac1L\sum_{k=1}^{2L} 2^L\Pr([Z_k]\le 3^k2^{-L})
     =2-\rho+(\rho-1/2)\sum_E b_E
     =\frac32-\frac1{\log 3}\sum_{y\text{ odd}>0}
                                    \frac{m_y}{y(3y+1)}.}         \tag{17}
$$
Thus the first limit exists. Equality to $2-\rho$ is equivalent to absence of escape. For the first equality, sandwich the interval indicator in (14) by continuous tests. At the lower edge the trit test is zero below $\rho$. At the upper edge $\rho+\log_3(T^l x_E)/L\le 2\rho+o_E(1)<2$ uniformly through $l\le L$, so truncation in $E$ suffices.

For the second equality repeat (16) for an arbitrary target, using the **first** visit correction. If $y$ is nonperiodic the same proof works. If $y\in C$ the left side for first visits is $(1-e^{-\theta_C})m_y/y$, by subtracting the mass of all visits with one lap removed. This uses the stopped trit mass at grade $j-q_C$ multiplied by $e^{-\theta_C}$. For the first-visit correction the uniform reciprocal tail still holds, since the inputs up to a first visit are distinct. The same harmonic averaging thus applies. Each subsequent visit on that component multiplies the reciprocal correction by $e^{-\theta_C}$, so summing over visits restores $m_y/y$ on the left of (16). On the basin of $C$, telescoping the reciprocal factors gives one. Passing to means is valid by keeping the finitely many states of the cycle and using the distinct-path bound for the preperiod. Consequently the sum over odd $y$ in that basin of $m_y/[y(3y+1)]$ equals $c p_C$. Sum over all components using (15), exhaustion, and $c=(\rho-1/2)\log 3$.

## 8. One depth suffices

**Attribution update.** Equation (18) is the same scalar limit as [PR 246, Flux §1 (1)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md), with its $E$ written here as $\sum_E b_E$ by exhaustion. This section gives a derivation via reciprocal telescoping. Count the scalar test once.

Here is a shorter, single-depth test. It uses Renewal, the component and correction inputs of §§6–7, and **does not require** Diagonal or the grid arguments. Let $Y_k$ be the unique odd representative of $Z_k$ in $[1,2\cdot 3^k)$. Then
$$
 \boxed{\displaystyle
    \lim_{k\to\infty}\frac1k\mathbb E\frac{3^k}{Y_k}
         =\frac{\log 3}{2}+c\sum_E b_E.}                          \tag{18}
$$
In particular the baseline $(\log 3)/2$ from a uniform trit address is attained exactly when no positive orbit escapes.

Let $h_k(y)=3^k\Pr(Z_k\equiv y\bmod 3^k)$, extended periodically, with $h_0=1$. Its mean over the odd integers is one. Thus
$$
     H_k=\sum_{y>0\text{ odd}}\frac{h_k(y)-1}{y}
       =\mathbb E\frac{3^k}{Y_k}-\tfrac12 k\log3+O(1).
$$
The sum is taken in natural order. After the first period the error is uniformly bounded by summing by parts with partial sums at most $2\cdot3^k$ in absolute value.

Write $S$ for the next odd return and $g(x)=v_2(3x+1)$ for odd $x$. The first-gap recurrence yields
$$
   \sum_{y\le B\text{ odd}}\frac{h_{k+1}(y)}y
       =\sum_{x>0\text{ odd}} h_k(x)\frac3{3x+1}1_{\{Sx\le B\}}.
$$
Changing the last cutoff to $x\le B$ loses $c+o(1)$ as $B\to\infty$ at fixed $k$. Indeed on $g(x)=j$ the cutoff changes from $(2^j B-1)/3$ to $B$. The mean of $h_k(x)1_{g(x)=j}$ over all positive integers, counting only odd inputs, is $2^{-j-1}$ by coprimality. Partial summation gives the loss $\sum_{j\ge1}2^{-j-1}\log(2^j/3)=c$. The tails are summable uniformly for $B\ge2$ at fixed $k$, since in dyadic shells the single class modulo $2^{j+1}$ starts at $x\gg2^j$, giving cost $O_k((1+j)2^{-j})$. Hence
$$
   H_{k+1}-H_k=c-\sum_{x>0\text{ odd}}\frac{h_k(x)}{x(3x+1)} .
$$
Summing from grade zero and using the inverse path weights gives the exact identity
$$
    H_k=kc-\sum_{v>0\text{ odd}}\frac{1-R_{\tau_k(v)}(v)^{-1}}{v},
              \qquad T^{\tau_k(v)}v=S^k v,
$$
where $\tau_k$ is the time of the $k$-th odd return. Indeed at grade $j$ each $v$ contributes at $x=S^j v$ with multiplier $x/(vR_{\tau_j(v)}(v))$. The resulting differences telescope.

For clarity, evaluate this last reciprocal sum in octaves. On $v\in[2^n,2^{n+1})$, for $\epsilon k<n<(2c/\log2-\epsilon)k$, the finite floor in §6 is reached with $n/(2\mu)+o_{\Pr}(k)$ odd departures. Thus a diverging number of returns remain. On any fixed cyclic component the reciprocal correction tends to zero in probability on those inputs. On escaping inputs it differs from $R_\infty(v)^{-1}$ by $o_{\Pr}(1)$, using the finite floor and then removing its cutoff. The mean of the reciprocal limit extended by zero outside the escaping inputs is $\sum_E b_E$, also on odd inputs, by exhaustion. Hence each such octave contributes $(\log2)(1-\sum_E b_E)/2+o(1)$ by partial summation. All statements here are uniform in the indicated octave ranges by taking sequences.

For $(2c/\log2+\epsilon)k<n\le 8k$ the maximal count bound of Renewal §3.1 puts $\tau_k$ before $n/\mu-\delta_\epsilon k$ with high probability, since the count there already exceeds $k$ for sufficiently small fixed $\delta_\epsilon>0$. The corrections thus vanish in the sense $R_{\tau_k}=1+o_{\Pr}(1)$ by the same exponential lower bound on states as in §6. For $n>8k$, the first $\lfloor n/2\rfloor$ departures contain more than $k$ ones off an exponentially small fraction of the octave by the full parity periods. On that event every state through $\tau_k$ exceeds $2^{n/2-1}$ by the halving bound. This gives a summable tail. The remaining strips cost $O(\epsilon k+1)$. Dividing by $k$ and sending $\epsilon$ to zero proves (18).

**Limitation.** The individual limits in §1 sample an exceptional grid. Weak convergence of $\sigma_d$ to the real stationary law, or the mean of $B_d$ being one on the uniform grid, supplies no normalization of $K$. Even the shape at one full mesh spacing is shared by all cycles.

[Finite checks](check_color.py) verify the projected multiplicities, coupling identities, the two one-sided windows, lap removal at an exact finite time cut, the trit-only count and the reciprocal telescoping identity. They do not certify the limit arguments.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
