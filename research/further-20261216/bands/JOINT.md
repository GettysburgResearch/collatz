# A joint clock bound for reverse labels and exit dates

**Proposed written improvement.** In the setting and notation of
[Raw](RAW.md) let
$$
 D'=D(\mathcal L(t_0,\ldots,t_{n-1})\Vert\pi^{\otimes n})
$$
be the divergence of the marginal clock string. For every
$\epsilon>0$ and all sufficiently large b,
$$
  \boxed{\quad S\le (4+\epsilon)K+(6+\epsilon)W+
                        \tfrac12 D'+C_b\log(n+2).\quad}          \tag{1}
$$
In particular $D'\le K$. This strengthens the raw entropy bound
in the regime of large b. As in Raw, the constants in $C_b$
may depend on the fixed error parameters. Logs are base two.

## 1. One stopped test

Use $L(t)=\log A_t$ from Raw §3, so that $0\le L\le Cb$
and $\mathbb E_\pi 2^{L/4}\le C$. Scan from just after
each jump through the next jump. On a completed scan ending
at jump i let h be the number of preceding zeros in this scan,
and put
$$
             L_i^*=L(t_i)+1_{\{h\ge1\}}L(t_{i-1}).
$$
Thus even a pair of consecutive jumps pays for the row between
them once. The initial jump and its preceding row, if present,
will be paid separately for $O(b)$.

Fix $\alpha$ and the corresponding sufficiently large lower
cutoff on h from Raw §§4–5. Use the stopped payment $Z_i$
of Raw §5, namely
$$
   \big[(1/2-4\alpha)\log H+\tfrac12\log b-
                                            (1+\alpha)\log R_i\big]_+
$$
when h passes the cutoff, is in the retained candidate set
for the entrance phase and dyadic scale $H=2^{\lfloor\log h\rfloor}$,
and the exit depth $D_i$ is at most $bH^{\alpha/3}$.
Otherwise $Z_i=0$. The candidate set tests existence of a
continuation and requires no observations after i. Write
$U_i=1+D_i/b$ and set
$$
       Y_i=[Z_i+L_i^*/4-2\log U_i]_+ .
$$
On a terminal scan without a jump all payments are zero.

Given the entrance history, use fresh clocks with law $\pi$
and the same causal label kernels as in Raw §2. We claim that
the exponential moment of the scan payment Y at base two
is bounded by $C_\alpha$, independently of the entrance, b,
and the remaining horizon. The comparison may use independent
clocks generated all the way to the horizon, including after
any stop. Kernels on null histories can be extended arbitrarily,
terminating with zero payment if the phase constraints fail.

First consider $Z_i>0$. In the estimate of Raw (13) reserve
both the last zero clock $t_{i-1}$ and the exit clock $t_i$.
For each fixed candidate h, condition on their values in the
fresh clock list before imposing any stopping constraints.
The preceding $h-1$ grades sum to a binomial random variable
with $b(h-1)$ trials and bias $1/3$. Its largest atom is at
most $C/\sqrt{bH}$. At $R\le R_i<2R$ and under the depth
restriction the possible sums number at most
$C R H^{\alpha/3}$, exactly as in Raw §5 after translating
by the reserved last zero grade. We can drop all other
constraints. Multiplication by $2^{L_i^*/4}$ and averaging
the two reserved clocks therefore costs a bounded factor.
Summing over at most $C H^\alpha$ candidates recovers the
bound
$$
             C H^{2\alpha}R(bH)^{-1/2}
$$
for this weighted probability. Multiplying by the upper bound
on $2^{Z_i}$ on the positive part leaves
$C H^{-2\alpha}R^{-\alpha}$, summable over dyadic H and R.

For $Z_i=0$, the case $h=0$ uses a single row of bounded
exponential moment. For $h\ge1$, the last zero gives
$U_{i-1}\le U_i+1\le2U_i$. Starting with $U^\circ_0$
equal to the known U at the entrance, define the hypothetical
zero evolution for the fresh list by
$$
 U^\circ_{r+1}=U^\circ_r-1+\gamma k_r^\circ/b,\qquad
 \tau=\inf\{r:U^\circ_r<1\},
$$
where $k_r^\circ$ is the grade r clocks after entrance.
On the event of a valid exit following h zeros,
$r=h-1<\tau$ and $U_{i-1}=U^\circ_r$. The two row clocks
at indices r and $r+1$ of the list are independent of the
grades through $r-1$. Hence, dropping all further constraints
and summing over h,
$$
  \mathbb E_{\rm fresh}\big[1_{\{Z_i=0,\,h\ge1,\,\mathrm{exit}\}}
                           2^{L_i^*/4}U_i^{-2}\big]
       \le C\,\mathbb E_{\rm fresh}\sum_{0\le r<\tau}
                                                   (U^\circ_r)^{-2}.
$$
The right side is bounded. Indeed the conditional expected
increment of $1/(1+U^\circ)$ before stopping is at least
$(1-\gamma/3)/(1+U^\circ_r)^2$ by convexity. The one-step
decrease in $U^\circ$ is at most one, so the stopped potential
is bounded by one. Telescope up to a finite horizon, then let
it increase. This proves the claimed moment bound, using
$2^{[y]_+}\le1+2^y$ for the clipping.

Write $Z=\mathbb E\sum Z_i$ and $L_*=\mathbb E\sum L_i^*$,
summing over completed scans. By the stopped variational
inequality on these disjoint scans, with the terminal scan
included for the divergence bound,
$$
                   \mathbb E\sum Y_i\le K+C_\alpha J .
$$
For $U_i\le n+1$ use
$4Z_i+L_i^*\le4Y_i+8\log U_i$ and Raw (4).
There are only $O(1)$ jumps with $U_i>n+1$ by Raw (5),
each costing $O(b+\log(n+2))$ directly. Thus for each
$\eta>0$,
$$
      4Z+L_*\le(4+\eta)K+C_{\alpha,\eta} J+C_b\log(n+2).         \tag{2}
$$

## 2. Substitution

In Raw §3 the precision for the last phase costs
$O(b)+D'/2$ by the variational inequality on the clock
marginal, as observed in [Growth §3](../inverse/GROWTH.md).
The sum of all row costs for jumps in the reverse exposure
is bounded by $L_*+O(b)$. Indeed a row just before a jump
is either the final zero of its scan or a previous jump.
Before using the separate clock bound Raw (6) we therefore have
$$
               S\le G+4W+L_*+D'/2+C J+C_b\log(n+2).
$$
In Raw §5, before the separate payment of Z by K, take
$\alpha$ sufficiently small in terms of $\eta$. The code for
the jump positions, the retained-gap estimate and Raw (10)
give
$$
    G\le(2+\eta)Z+(1+\eta)
            \mathbb E\sum_{\rm retained}\log R_i
                +\eta K+C_{\alpha,\eta}J+C_b\log(n+2).
$$
In fact the two coefficients before relaxing them are
$(1+\alpha)/(1/2-4\alpha)$ and
$(1+\alpha)(1/2+\alpha)/(1/2-4\alpha)$.
Apply Raw (14) to the depth term and (2) to
$L_*+(2+\eta)Z\le L_*+4Z$ for $\eta<1$. The result is
$$
 S\le (4+4\eta)K+(6+2\eta)W+
                    D'/2+C_{\alpha,\eta}J+C_b\log(n+2).
$$
Choose $\eta$ small in terms of $\epsilon$ and then use
Raw (16) to absorb the bounded cost per jump. This proves (1).

## 3. Faster growth along all long prefixes

Adopt [Growth §§1–3](../inverse/GROWTH.md), including
$u=1-(\log 3)/3$ and the single chronological law there.
For fixed $\epsilon>0$ use b sufficiently large for (1)
and all the inputs of Growth. For the clock suffix $[j,t)$,
with $t=\lceil c j\rceil$ and $c>1/u$, the exact information
accounting of Growth §3 and (1) give
$$
 \begin{aligned}
  R_t
   &\le S-D'+(K_t-K_j)+O_c(\log(N+2))\\
   &\le (5+\epsilon)(K_t-K_j)+(6+\epsilon)(V_t-V_j)
                                 -D'/2+O_c(\log(N+2)).
 \end{aligned}
$$
Here the causal history includes the past before j, while
$D'$ uses only the marginal suffix clocks. Growth (2) now yields
$$
         T_t\le (6+\epsilon)(T_t-T_j)+O_c(\log(N+2)).
$$
Iterate as in Growth §3, increasing the fixed centering
constant and using the factor $(6+\epsilon)/(5+\epsilon)$.
Thus on every sequence of prefix lengths $s\le n$ with
$\log^2(s+2)/\log(N+2)\to\infty$, the same law satisfies
$$
        \liminf\frac{\log B_s}{\log s}\ge
          \frac{\log((6+\epsilon)/(5+\epsilon))}{\log(1/u)} .
$$
For instance $\epsilon=.01$ gives an exponent exceeding
$.24218$. The limiting exponent as $\epsilon$ decreases
is $.2426243\ldots$, with the required b allowed to increase.
This remains a necessary condition in the maximal-increment
argument. It does not establish bounded record masses.
