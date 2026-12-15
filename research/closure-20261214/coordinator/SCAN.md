# A fixed parity count recovers every cycle rate and sums over every size

**Proposed written result, with the inputs specified below.** A single balanced raw count on the lower side of the starting-size transition has an exact distribution in starting size, jointly with the *individual terminal integer*. One can sum over the full positive half-line, with no truncation in the number of cycles, their heights, the ratios of their extreme values, the periods or the time since first entry. Arbitrarily many escaping components are allowed. The estimate needed to exclude a second cycle remains open.

This sharpens the cycle test in [PR 234, BALANCED](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/BALANCED.md). [PR 237, CROSSING](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/CROSSING.md) already exhibits the Gaussian factors at each periodic rate on a signed ratio-three crossing. Here we take a positive distribution with all terminal sites separately labeled. Compare [LOWER_TAIL](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2d7e64a8977/research/pursuit-20261211/arithmetic/LOWER_TAIL.md) for varying grade below center at a fixed source scale and [PERIODS](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/tangent/PERIODS.md) for a singular periodic law at a different scale. [BLOCKS](BLOCKS.md) gives a direct unweighted lower bound without the record theorem.

## 1. The distribution

Use the shortcut map $T$ and $Q_n$ counting odd departures before date $n$. Use natural logs. Take **any** $h_g\to\infty$ with $h_g=o(\sqrt g)$. Put
$$
 R=(4/3)^g,\quad \nu=\tfrac12\ln(4/3),\quad
 v(x)=\ln(R/x)/\sqrt g .
$$
Take one measure on a nonnegative real variable and one discrete variable:
$$
 \mu_g=\sum_{\substack{x\le R\exp(-h_g),\,Q_{2g}(x)=g\\
                         y=T^{2g}x\ge3}}\frac1x\delta_{(v(x),y)} .
$$
The only excluded terminal integers are 1 and 2. There is no first arrival or return condition. All sums are finite.

For an extra cycle $C$ of shortcut length $P_C$ having $p_C$ odd states, let $d_C$ be the natural density of its entire basin, $U_C$ the uniform distribution on its $P_C$ individual sites, and put
$$
 r_C=\frac{2p_C-P_C}{P_C},\qquad
 \delta_C=P_C\ln2-p_C\ln3,\qquad
 w_C=\frac{\delta_C}{2p_C-P_C}.
$$
All these parameters are positive. Write $G_w$ for the probability on $v\ge0$ of density
$$
 \frac{1}{\sqrt\pi\,w}\exp(-v^2/(4w^2)).
$$
Then
$$
 \boxed{\displaystyle
 \mu_g\ \longrightarrow\
        \sum_{C\ {\rm extra}}\frac{\nu d_C}{r_C}\,G_{w_C}\otimes U_C .
 }                                                            \tag{1}
$$
Convergence is weak in $v$ and in total variation in the integer label. More precisely it holds uniformly over bounded Lipschitz tests of norm at most one in $v$ separately for each $y$, with arbitrary dependence on $y$. It holds also for $1_{v\in I}$ times any multiplier of modulus at most one in $y$, uniformly over intervals $I$ including unbounded ones. For all sufficiently large $g$ the actual endpoints in this sum are periodic by simple-path packing.

## 2. Reading the clocks without retaining the terminal integer

Multiply by $2(y\bmod2)-1$ and discard $y$. This leaves just one extra parity bit after excluding 1 and 2. The limiting signed distribution is positive:
$$
                     \nu\sum_C d_C G_{w_C}.                    \tag{2}
$$
Its total mass divided by $\nu$ gives exactly the density going to extra cycles. Its even moments of order $2j$ divided by $\nu (2j)!/j!$ are the moments of $\sum_C d_C\delta_{w_C^2}$ of order $j$. Here the moments refer to the **limiting** measure. The rates are bounded since $P_C/p_C<8/5$, by checking convergence through 200 and $(3+1/200)^5<2^8$. Hence $r_C>1/4$ and $0<w_C<4\ln2$. Compact moment uniqueness and strict monotonicity of
$$
                  z\longmapsto\frac{z\ln2-\ln3}{2-z}
$$
recover the total ordinary density for *each* ratio $P_C/p_C$. No uniqueness of a cycle at a given ratio is required.

At the origin of the limiting law, the right derivative of its cumulative mass is
$$
             \frac{\nu}{\sqrt\pi}
                   \sum_C\frac{d_C}{\delta_C}(2p_C-P_C) .        \tag{3}
$$
This holds also when infinite, by monotone convergence of the averages of each decreasing density. The lower bound $d_C\gg\delta_C$ in [PERIODS §2](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/tangent/PERIODS.md) already follows from record cones as explained below. Thus finite right derivative is equivalent to **finitely many** positive cycles. A single cycle contributes at least a constant times its length, independently of spread. This is an iterated limit, first $g\to\infty$, then the width tends to zero. We do not infer a uniform local limit in shrinking windows.

## 3. Inputs and uniform tails

Use [PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) with its analytic inputs, as a proposed written theorem. Notation here follows [PEAKS](PEAKS.md). A record at date $t$ means $D_t=22t-35Q_t$ is strictly above all previous values including date zero. Zero itself counts. A suffix from $u$ of length $j$ is admissible if $D_i(u)\le0$ up to and including $j$. Let $E$ denote the $u\ge3$ admitting all lengths.

For $u\ge3$ write $V_u(t,k)$ for the record sum of $u/x$ from starts of grade $k$ at date $t$ landing at $u$. Write $K(t,k)=2^{-t}\binom tk$, extended by zero. We use
$$
 V_u(t,k)=\lambda_u K(t,k)+O((t+1)^{-1}),\qquad
 \lambda_u\asymp 1_{3\nmid u},\qquad
 \sum_{u\in E\ {\rm going\ to}\ C}\frac{\lambda_u}{u}=\nu d_C. \tag{4}
$$
For clarity the last sum is over the whole basin of $C$. We use also equation (8) there, namely $V_u=K*F_u$ by convolution in time and count, where $F_u(a,b)$ lives on $0\le b\le a$ and is absolutely summable with all polynomial time weights uniformly in $u$.

The first maximum of $D$ through date $2g$ cuts a path uniquely at $u$ into a record of length $t=2g-j$, grade $k=g-Q_j(u)$, and an admissible suffix of length $j$. As $D_{2g}=9g$, we must have $t\ge9g/22$. The missing binomial displacement satisfies
$$
               2k-t=-B_j(u),\qquad
               B_j(u)=2Q_j(u)-j\ge 9j/35 .
$$
Uniformly for these pairs and every fixed $L>0$,
$$
             V_u(t,k)\ll_L g^{-1/2}(1+j/\sqrt g)^{-L}.            \tag{5}
$$
Indeed in the convolution, $a\le t/2$ and $a\le B_j/2$ leave time comparable to $g$ and displacement at least $B_j/2$. Use the Gaussian upper bound on binomial coefficients. For $B_j/2<a\le t/2$ use the $O(g^{-1/2})$ mode bound and the weighted tail of $F_u$. The rest costs an arbitrarily high inverse power of $g$.

Put $A_j=3^{Q_j(u)}2^{-j}$. Simple record prefixes have
$$
                c\,u A_j\le x/R\le u A_j                         \tag{6}
$$
for an absolute $c>0$, by reciprocal packing in RECORD_CONES §1. They are simple because the endpoint $u$ is at least three and any full extra lap has negative $D$. In particular the cutoff implies $u\le c^{-1}2^j$. For each $j$,
$$
        \sum_{\substack{u>M,\ u\le c^{-1}2^j\\j\ {\rm admissible}}}
                     \frac1u\ll M^{-\epsilon}                   \tag{7}
$$
for some absolute $\epsilon>0$. On $[U,2U)$ for large $U$ we can read $l=\lfloor(\log_2 U)/2\rfloor\le j$ parities and require $Q_l\ge22l/35$. The number of words is at most $3^l2^{-22l/35}$, each selecting at most $U2^{-l}+1$ integers. Since $3<2^{1+22/35}$ the dyadic sum gives (7).

Now the mass from a pair $(u,j)$ is at most $V_u(t,k)/u$. Summing (5) and (7) proves a uniform $O(M^{-\epsilon})$ bound for **all** discarded roots $u>M$, without having to bound a period or a transient. Similarly $j>A\sqrt g$ contributes $O_L((1+A)^{1-L})$ for $L>1$. These two bounds justify all finite-root reductions below.
## 4. Proof at bounded roots

Only finitely many dates are admissible for $u\notin E$, so these terms vanish for fixed $u$ by (6). If $u$ escapes, any prefix ending there followed by its future is simple, and hence $x/R\ge c\,y$ by the same packing bound, also impossible. Every $u\in E$ avoids the standard cycle, where $D$ increases by 9 on each lap.

Fix $u\in E$ eventually entering an extra cycle $C$. Uniformly in $j$,
$$
 B_j(u)=r_Cj+O_u(1),\quad
 -\ln(u A_j)=(\delta_C/P_C)j+O_u(1).
$$
Thus $v(x)=(\delta_C/P_C) j/\sqrt g+O_u(g^{-1/2})$ on that cell by (6). The lower cutoff on $v$ can discard only $O_u(1+h_g)$ dates, whose mass tends to zero by (5). Invalid grades do not occur for $0\le j\le A\sqrt g$ at fixed $A$ and large $g$. The binomial local estimate in (4) now gives
$$
 \frac{V_u(t,k)}{u}
  =\frac{\lambda_u}{u\sqrt{\pi g}}
      \exp(-r_C^2 j^2/(4g))+o_{u,A}(g^{-1/2}).
$$
Except for boundedly many dates the terminal sites $T^ju$ run periodically through the cycle. Riemann sums on each residue class modulo $P_C$, followed by $A\to\infty$, give
$$
               \frac{\lambda_u}{u r_C}\,G_{w_C}\otimes U_C .
$$
This calculation is uniform for unit bounded Lipschitz tests in the first coordinate and unit tests in the discrete label. At boundedly many roots the limiting laws are continuous in the first coordinate, so finite grid bracketing gives the assertion for arbitrary intervals as well. Pass to all roots by (7) and (5), and sum by component using (4). This proves (1).

Finally, for each odd cycle point $y$ choose an odd nonperiodic unit predecessor $z_y$ under the odd map with gap at most 12. The powers of two modulo nine give four possible unit children in that range, at most one periodic. These choices have disjoint incoming trees since the first odd cycle arrival is $y$. Their record cones therefore contribute at least a constant times $\sum_{y\in C\ {\rm odd}}1/z_y\gg\delta_C$ to $d_C$, by RECORD_CONES (1) and (3). This proves the lower comparison used in (3).

## 5. A bounded test for failure of a local estimate

For example, set
$$
 L(a)=\lim_{g\to\infty}\frac1a
  \sum_{\substack{R e^{-a\sqrt g}\le x\le R e^{-h_g}\\
                         Q_{2g}(x)=g,\ y=T^{2g}x\ge3}}
                 \frac{2(y\bmod2)-1}{x}.
$$
The limit exists for every fixed $a>0$. It increases as $a\downarrow0$, possibly to infinity. Proving $L(a)$ bounded by an arbitrarily large constant independent of all sufficiently small $a$ would prove finiteness. For a single extra cycle its eventual contribution as $a\downarrow0$ is at least a constant times its period. [BLOCKS](BLOCKS.md) supplies instead a numerical threshold relative to a computable joint trit floor. One cannot divide a mere global $O(1)$ mass bound by $a$ to obtain the required uniform estimate.
