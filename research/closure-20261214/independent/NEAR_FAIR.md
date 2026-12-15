# A moving bias at a fixed ordinary trit address

**Proposed written theorem.** Use the raw and geometric trit rows $R_n(y;z),W_n(y;z)$ in [TRACE](TRACE.md). The bias parameter z means Bernoulli probability $(1+z)/2$. At a fixed positive integer y prime to three, the behavior at biases shrinking as powers of n is determined by a single tail exponent per scale. This gives a test for a polylogarithmic bound on *all* finite visit times to y. The test needs no differentiation and uses nonnegative terms only.

We use the analytic inputs of TRACE and the uniform strict estimates of [PR 237, JETS (2), (11), (12)][j] with their stated dependencies. All logarithms below are natural unless subscripted. Put $\gamma=\log_2 3$, $\kappa=1/\gamma$.

## 1. The broken line

Choose either $h(t)=\log(1+t)$ or $h(t)=t^\omega$ with $0<\omega<1$. In the notation of TRACE use chronological legal roots v at y, with length $l(v)$, grade $q(v)$ and weight $a_v=3^{q(v)}2^{-l(v)}$. Set
$$
 \Delta_h=\sup\left\{r\ge0:\sum_v a_v\exp(r h(l(v)))<\infty\right\},
 \qquad
 c_h=\begin{cases}
      1& h(t)=\log(1+t),\\
      \kappa^\omega&h(t)=t^\omega .
     \end{cases}
$$
For $U=R,W$ define
$$
 (\alpha_R,\delta_R)=(2\kappa-1,\Delta_h),\qquad
 (\alpha_W,\delta_W)=(2-\gamma,\Delta_h/c_h).
$$
Then at $z_n=c h(n)/n$ for any fixed $c\ge0$,
$$
 \boxed{\displaystyle
    \limsup_{n\to\infty}
       \frac{\log U_n(y;z_n)}{h(n)}
                     =\max(0,\alpha_U c-\delta_U).}               \tag{1}
$$
In the range $\alpha_U c<\delta_U$ the actual values tend to $D(y)$, the positive limit at zero bias. This convergence also holds at equality if the defining moment for $\Delta_h$ is finite there. We do not require divergence of the values along every sequence above the transition.

Here is the consequence on stopping times. For $h(t)=t^\omega$,
$$
 \begin{split}
 \Delta_h>0 &\iff
    \tau_y(x)\ll_y (1+\log x)^{1/\omega}
                       \quad\text{for all }x\text{ reaching }y,\\
 \Delta_h=\infty &\iff
    \tau_y(x)=o((\log x)^{1/\omega})
                          \quad\text{along those starts}.
 \end{split}                                                       \tag{2}
$$
For the logarithmic scale $\Delta_h$ is the moment threshold in TRACE (2). Its being infinite is equivalent to every subpower bound on $\tau_y$. For example, boundedness of
$$
                       W_n(1;c/\sqrt n)
$$
for **one** fixed $c>0$ and all sufficiently large n is equivalent to a quadratic-logarithmic bound on the time to one for every terminating input. The finite rows count subsequent laps too. These assertions do not establish the bounds or say whether there are nonterminating inputs.

## 2. The strict rows remain uniformly bounded and positive

Let $A_m^U(u;z)$ be the strict rows in TRACE §2 with $\beta=11/20$. At $z=z_n$, uniformly over $0\le m\le n$ and all u, these are bounded above by a constant and below by a positive constant on units. For $m,n\to\infty$ with $m\le n$ they tend uniformly to $A(u)$ in TRACE. It suffices to check sequences with $m\to\infty$, since fixed m uses the fair lower bound and continuity. The targets may be positive integers throughout.

For R apply JETS (11)–(12) with $w=(1+z_n)/(1-z_n)$ and its interval taken to be the whole real line. The multiplier $(2/(1+w))^m$ is exactly $(1-z_n)^m$. Since $w-1=O(n^{-\epsilon})$ for some $\epsilon>0$, choosing the Taylor degree M with $(M+1)\epsilon>1$ gives an absolute $o(1)$ error from its Taylor polynomial. The coefficients are uniformly bounded, so this differs from the fair strict row by $o(1)$.

For W write $p=(1+z_n)/2$. Its strict sum at grade m is
$$
           p\sum_{t\ge m} (1+z_n)^m(1-z_n)^{t-m}L^*(t,m;u)
$$
with $L^*$ the fair strict weights in TRACE. For $t>4m$ the fair weights have uniformly summable tails. To see this, test the raw strict row at $z'=-t^{-\epsilon'}$ with $\epsilon'>0$ small. Boundedness from JETS and the factor $(1+z')^m(1-z')^{t-m}$ give a bound $O(\exp(-c' t^{1-\epsilon'}))$, sufficient for uniform summability. At the desired nonnegative bias the corresponding factor is at most one for $t>4m$.

For $m\le t\le4m$ retain $|m-t/2|\le t^{1-\eta}$ with $0<\eta<\min(\epsilon,1/2)$. The discarded terms have total $o(1)$, by comparing to the bounded raw strict sum at $z'=\operatorname{sign}(2m-t)t^{-\eta}/2$. Indeed the log weight at bias z is
$$
                 (2m-t)z + O(tz^2)
$$
with remainder of absolute value at most $tz^2$ for small real z. On the discarded range $z_n=o(t^{-\eta})$, so the log gain at $z'$ is at least a fixed positive multiple of $t^{1-2\eta}$. Inside the retained range JETS (2) gives $L^*(t,m;u)=2^{-t}\binom tm(A(u)+o(1))$ uniformly. The resulting binomial weights have total one since
$$
                      p\sum_{t\ge m}\binom tm p^m(1-p)^{t-m}=1 .
$$
Their discarded mass is also $o(1)$ by the same tilt comparison, with the full raw binomial sum at any comparison bias equal to one. This proves the strict claim.

## 3. Which roots can matter

For some $\eta>0$ we have $\sum_v a_v^{1-\eta}<\infty$ at each fixed ordinary positive y. This follows just as in TRACE §4 from power sparsity and the geometric cost of possible extra laps. Set $m(v)=l(v)$ for R and $m(v)=q(v)$ for W. The exact imbalance $b(v)=2q(v)-l(v)$ satisfies
$$
 b(v)=
 \begin{cases}
   \alpha_R m(v)+2\kappa\log_2 a_v&U=R,\\
   \alpha_W m(v)+\log_2 a_v&U=W .
 \end{cases}
$$
In particular $b(v)\le\alpha_U m(v)+O_y(1)$ since $a_v\le y$. On any collection with $a_v\le e^{-\epsilon l(v)}$ the sum of $a_v e^{r h(l(v))}$ is finite for every fixed r. Away from such a collection $q(v)/l(v)$ is arbitrarily close to $\kappa$ at large lengths by taking $\epsilon$ small. Thus replacing $h(l(v))$ by $h(m(v))$ gives the convergence threshold $\delta_U$ by comparison from both sides. At equality, convergence at $\Delta_h$ suffices since $q(v)\le\kappa l(v)+O_y(1)$.

Restricting to roots with unit input does not change either threshold. In the deletion argument of TRACE §2, the lost length is $1+l(w)$ and the lost grade at most this. Subadditivity of h costs a factor at most $\exp(r h(1+l(w)))$, absorbed by the exponential bound there. Hence for any fixed $\epsilon>0$ one may retain just unit-input roots with $b(v)\ge(\alpha_U-\epsilon)m(v)$ without changing the threshold.

## 4. Proving the growth law

Apply the strict decomposition TRACE (4). The root multiplier at $m=m(v)\le n$ satisfies
$$
       \frac{a_v(z_n)}{a_v}
           \le \exp(b(v) z_n)
           \ll_{y,c} \exp(\alpha_U c h(m))
$$
by monotonicity of $h(t)/t$. With the strict upper bound this proves the upper estimate in (1) by taking any convergent exponent $r\le\alpha_U c$ and paying $\exp((\alpha_U c-r)h(n))$. Below threshold, or with the claimed endpoint summability, dominated convergence proves convergence to $D(y)$. A uniform positive lower bound always follows from the empty root at a unit target.

For the remaining lower estimate suppose $\alpha_U c>\delta_U$. Fix $\epsilon>0$ small and retain the unit roots of §3. Take geometric shell endpoints $n_i=\lfloor(1+\epsilon)^i\rfloor$ and $n_{i-1}<m(v)\le n_i$. For every $r>\delta_U$ there are infinitely many such shells whose unperturbed mass is at least $\exp(-r h(n_i))$. Otherwise at any exponent strictly between $\delta_U$ and r the series converges by geometric summation, since $h(n_i)$ grows at least linearly in i. On these shells
$$
  \log(a_v(z_{n_i})/a_v)
  \ge\left(\frac{c(\alpha_U-\epsilon)}{1+\epsilon}-o(1)\right)h(n_i)
$$
by the quadratic remainder bound and $l(v)\le m(v)/\beta$. The strict lower bound applies to every retained root. Letting $r\downarrow\delta_U$ and $\epsilon\downarrow0$ proves (1).

For (2), a time bound gives the positive moment for small r by power sparsity in TRACE §4. In the presence of extra laps use $(a+b)^\omega\le a^\omega+b^\omega$ before the geometric summation. Little-oh gives all r. In reverse, on the first-visit cut of TRACE §4 the remaining root duration l has $e^{r l^\omega}\ll_{r,y}x$ from a single summand. The initial piece has length $O(1+\log x)$, proving (2) by taking one r or arbitrarily large r as appropriate.

[j]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/JETS.md
