# A moving reciprocal power separates the three outcomes with exact limits

**Proposed written theorem with the inputs of [RESPONSE_LAW](RESPONSE_LAW.md).** For any sequence $s_n>0$ such that $s_n\to0$ and $n s_n\to\infty$, put
$$
       Z_n=\max_{3\le y\le4^n}
                  \sum_{x\ge1:T^n x=y}x^{-1-s_n},
       \qquad T x=(3^e x+e)/2,\quad e=x\bmod2 .
$$
Then with the density, period and synchronized mass notation of RESPONSE_LAW,
$$
 \boxed{\begin{array}{ll}
  \text{at least one extra cycle}:&
       s_n Z_n\longrightarrow\displaystyle\max_{C\ {\rm extra\ cycle}}
                                                    d_C/L_C,\\[2mm]
  \text{no extra cycles}:&
       Z_n\longrightarrow\displaystyle\sup_{C\ {\rm escaping}} M^*(C).
 \end{array}}                                                       \tag{1}
$$
The empty supremum is zero. Thus *one* positive test, for instance at $s_n=1/\sqrt n$, has limit zero, a finite positive constant or positive infinity according to the three possibilities. Sufficiency of a zero lower limit is elementary, since any fixed x avoiding one gives a term at $y=T^n x$ for all large n. No bound forcing such a limit is known.

The same statistic has a sharp interpretation well below constant size. Take $h(n)=\ln(1+n)$ or $h(n)=n^\omega$ for $0<\omega<1$ and put $s_n=c h(n)/n$ with fixed $c>0$. Set
$$
       \nu=\ln 2-\tfrac12\ln3,\qquad
       J_s=2^{-s}(1+3^{s-1}),\qquad
       B_n=J_{1+s_n}^{-n}Z_n.
$$
If every start reaches one, then with $\Delta_h$ from [NEAR_FAIR](NEAR_FAIR.md) at the **fixed target 4**,
$$
        \boxed{\displaystyle
           \limsup_n\frac{\ln B_n}{h(n)}
                         =\max(0,\nu c-\Delta_h).}                \tag{2}
$$
Also $B_n$ is bounded when $\nu c<\Delta_h$. This second theorem uses [PR 237, JETS][j] as in NEAR_FAIR. Consequently for $h(n)=n^\omega$,
$$
 \boxed{\quad Z_n=O(J_{1+s_n}^{\,n})\text{ for some fixed }c>0
          \iff
   \text{every positive x reaches one in }O((1+\ln x)^{1/\omega})
              \text{ steps}.\quad}                                 \tag{3}
$$
At $h(n)=\ln(1+n)$, the big-oh test for **every** fixed $c>0$ is equivalent to full convergence in $O_\epsilon(x^\epsilon)$ steps for every $\epsilon>0$. In particular (3) includes the square-root choice $s_n=c/\sqrt n$ and the quadratic-logarithmic time bound.

For scale comparison, the cutoff $ns_n\to\infty$ matters for a vanishing test. On any subsequence with $ns_n$ bounded, the row at 4 stays bounded below by a positive constant by its strict inverse cone, since $x\le4\cdot2^n$ there.

## 1. Periodic and nonperiodic limits

Use the factorization and estimates of RESPONSE_LAW §2, with $\beta=22/35$ and $D=1-\beta\log_2 3>0$. At target y group by the terminal root from u of length l, leaving $t=n-l$ strict steps. The weight of that group is bounded by
$$
                 O(1)\,u^{-1}2^{-D s_n t}.                        \tag{4}
$$
Indeed on the strict portion of grade q, $x\asymp u2^t3^{-q}\gg u2^{Dt}$ by simple-path packing, and the reciprocal sum is $V_u(t)/u\ll1/u$. As in RESPONSE_LAW, strict portions are simple. A repeated site would leave a terminal cycle with odd fraction below $\beta$, impossible on any cycle through $u\ge3$ since all its sites exceed 200 by direct iteration and $(3+1/200)^{22}<2^{35}$.

On nonperiodic outputs the sum in (4) over $u>B$ is $O(B^{-\eta})$ for some $\eta>0$, uniformly by the octave estimate there. On all outputs this remains true after multiplying by $s_n$. Indeed in each octave the long roots can now repeat with total factor bounded by
$$
                   s_n\sum_{t\ge0}2^{-D s_n t}=O(1)
$$
per u, and the short roots still have the same count bound. Thus both limits can be checked first with bounded u.

Assume no extra cycles. For bounded u, the contributions from roots of bounded admissible length tend to zero by (4). Every remaining u is an escape. For any y in an escaping component, all x with $T^n x=y$ are in the same synchronization class, so their total weight is at most $M^*(C)$. This proves the upper bound in the second line of (1). Conversely fix C and date i and take $y=T^{n+i}v_C$ for large n. Every fixed x of date i is in the sum eventually. Exhaust the class by finite sets and vary i and C to obtain the lower bound.

For the first line the nonperiodic outputs cost $O(s_n)$ after scaling. Fix an origin u with perpetual root condition on a path reaching a given cycle and take y on that cycle. The l leading from u to y run through one progression with step $L_C$ from a fixed point onward. Uniformly for $t\le K/s_n$ and $t\to\infty$ with fixed K, the strict group at u satisfies
$$
      \sum_{x\ {\rm strict\ to}\ u,\ {\rm length}\ t}x^{-1-s_n}
          = \frac1u\big(\lambda_u e^{-\nu s_n t}+o(1)\big).
$$
Indeed under the reciprocal weights normalized by u, the grade q has total variation error $O((1+t)^{-1/2})$ from $\lambda_u$ times the fair binomial law. The factor $x^{-s_n}$ is bounded and equals
$e^{-\nu s_n t+o(1)}$ when $|q-t/2|\le t^{2/3}$ by the size comparison above. The discarded binomial mass tends to zero.

After multiplying by $s_n$, bounded t cost nothing in the limit, and the upper tail $t>K/s_n$ is uniformly small by (4) as K increases. Since $ns_n\to\infty$, Riemann summation with stride $L_C$ gives $\lambda_u/(u\nu L_C)$, independently of phase. Bounded root lengths contribute nothing. The sum over perpetual origins has $\sum\lambda_u/u=\nu d_C$ by RESPONSE_LAW. Uniformity follows by truncating u first, since only finitely many cycles are then reached. Every fixed periodic output is eventually below the cutoff, proving the first line of (1).

## 2. Passing from a fixed target to the moving maximum

Assume ordinary convergence. For this part cut with $\beta=11/20$ as in [RESPONSE](RESPONSE.md). All paths under consideration are simple. For $s=s_n$ put
$$
           z_n=\frac{3^s-1}{3^s+1}
                =\tfrac12(\ln3)s+O(s^2).
$$
In a strict piece of length t and grade q, normalization by $J_{1+s}^t$ converts $(3^q2^{-t})^{1+s}$ exactly into the word weight $a_w(z_n)$ of TRACE. Thus the uniform strict upper bound in NEAR_FAIR §2 and $x\asymp u2^t3^{-q}$ give the normalized contribution
$$
       J_{1+s}^{-n}
       \sum_{x\ {\rm strict\ to}\ u,\ {\rm length}\ n-l}x^{-1-s}
                  \ll u^{-1}J_{1+s}^{-l}
                  \le u^{-1}\exp(\nu s l).                       \tag{5}
$$
The last inequality follows by the tangent to the convex function $\ln J_{1+s}$ at zero.

Use the extension argument of RESPONSE §4. Roots $(u,l)$ reaching y that cease to be roots when prolonged to 4 have $u\gg2^{D' l}$ with $D'=1-(11/20)\log_2 3>0$. The discarded weighted sum in (5) stays uniformly bounded. Indeed for $l\ge\lfloor\log_2 u\rfloor$ the sparse set there absorbs $u^{o(1)}$ in addition to $1/u$, and for shorter l the geometric estimate absorbs $e^{o(l)}$. Here the extra factor is at most $\exp(\nu c h(l))$ because $h(n)/n$ decreases.

For each remaining u let m be its root length to 4. It occurs at most once per target. Since $l\le\min(m,n)$ the remaining sum is bounded by a constant times
$$
         \sum_{u\ {\rm root\ to}\ 4}
                 \frac{\exp(\nu c\min(h(m),h(n)))}u .
$$
This proves the claimed upper bounds as in NEAR_FAIR, using $1/u\asymp a_v$ at the fixed target. Conversely at 4 alone comparability on the full simple paths gives
$$
                        B_n\gg R_n(4;z_n).
$$
The proof of NEAR_FAIR (1) applies verbatim to $z_n=(c'+o(1))h(n)/n$ for the lower estimate with $c'=c\ln3/2$. Since $(2\kappa-1)c'=\nu c$, this proves (2). Finally $J_{1+s_n}^n=\exp(-(\nu+o(1))c h(n))$ forces ordinary convergence under the left side of (3). Apply (2) and NEAR_FAIR (2) for necessity of the time bound and the strict upper estimate for sufficiency. Every positive start reaching one except 1 and 2 passes 4, which is why this one trit address suffices.

[j]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/JETS.md
