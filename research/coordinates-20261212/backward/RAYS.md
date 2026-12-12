# A signed test across the zero end of a ternary grid

**PROPOSED written theorem.** The transition below separates a
transported contribution from a stationary one, uniformly in the
real location. It uses only the modulus-three case of the
[PR225 small-power comparison](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
and simple-segment packing. For the last statement identifying
positivity of the coefficient with escape, we also use
[STRICT](../section/STRICT.md). These are written inputs with
their stated dependencies. No smooth progression limit at large
trit modulus is needed here.

Use natural logs. For the shortcut T put
$$
    H_t(x)=2^t3^{-Q_t(x)}T^t x,\qquad
    H_\infty(x)=\lim_t H_t(x),\qquad x=1,2,\ldots
$$
as in [STOPPING](STOPPING.md). Include $\infty$ as a time index
in the measure
$$
    \mu_t=\sum_{x:\ H_t(x)<\infty}\frac1{H_t(x)}
                                      \delta_{\log H_t(x)} .
$$
For a signed continuously differentiable compactly supported
test $\phi$ let $\mu\phi_\ell=\int\phi(z-\ell)\,d\mu(z)$.
Write $a=\log 2$, $b=\log(3/2)$ and let $S_t$ take t independent
steps $a,-b$, each with probability $1/2$. The drift is
$\nu=\log 2-\tfrac12\log 3$. Write
$\sigma=(\log 3)/2$ and $\Phi$ for the standard normal CDF.

## 1. Statement

There is $A\in[0,1]$ such that
$$
  \mu_\infty([0,\ell])=A\ell+O(1), \qquad
  \lim_{\ell\to\infty} \mu_\infty\phi_\ell=A\int\phi.
                                                                     \tag{1}
$$
Moreover
$$
 \boxed{\quad
 \sup_{\ell\in\mathbb R}
 \left|\mu_t\phi_\ell-\mu_\infty\phi_\ell-
       \mathbb E[(\mu_0-\mu_\infty)\phi_{\ell-S_t}]\right|
               \longrightarrow 0 .
 \quad}                                                             \tag{2}
$$
Thus for **every** real sequence $\ell=\ell(t)\to\infty$,
$$
    \mu_t\phi_\ell=
      \left[A+(1-A)\Phi\!\left(
                 \frac{\ell-\nu t}{\sigma\sqrt t}\right)\right]
             \int\phi+o(1).                                         \tag{3}
$$
The coefficient A is exactly the one in STOPPING. It is positive
if and only if some positive integer escapes. Its value is open.

For the interpretation on the grid, let r be a fair t-bit integer
and $u=T^t r/3^{Q_t(r)}\in[0,1)$. If the upper edge of
$\ell+\operatorname{supp}\phi$ is below $t\log2$, then
$$
             \mu_t\phi_\ell
              =\mathbb E\!\left[
                   \frac{\phi(t\log 2+\log u-\ell)}{u}
                                 1_{u>0}\right],                   \tag{4}
$$
with zero contribution at $u=0$. This follows from
$H_t(r)=2^t u$ and $H_t(x)\ge x$. In particular the transition
in (3) is centered on the multiplicative scale $3^{-t/2}$
for u. If $\ell$ grows more slowly than $\nu t$ by
$\omega(\sqrt t)$ the deterministic test reads A, with no
optimization of the stop.

## 2. The signed source and its uniform tail

All $\mu_t$ are supported on $[0,\infty)$ with uniformly bounded
mass on each unit interval, since $H_t(x)\ge x$.
Let $K=(\delta_a+\delta_{-b})/2$ and set
$$
 \rho_t=\mu_{t+1}-K*\mu_t
    =\frac12\sum_{y:\ H_t(y)<\infty}
      \frac{3\,1_{y\equiv2\bmod3}-1}{H_t(y)}
                         \delta_{\log H_t(y)-b}.                   \tag{5}
$$
Here $\infty+1=\infty$. For the identity, the even predecessor of y
has height $2H_t(y)$ at the next time and the odd predecessor, when
it exists, has height $2H_t(y)/3$.

Uniformly in t and for any $B>0$,
$$
          |\rho_t\phi_\ell|\ll_{\phi,B}(1+\ell)^{-B}
                                  \qquad(\ell\ge0).                 \tag{6}
$$
All these functions vanish below a fixed negative location.
In addition $\rho_\infty$ is a finite signed atomic measure, and
its **total variation** above $\ell$ is bounded by every inverse
power of $1+\ell$. The variation statement groups terms at equal
corrected height before taking absolute values.

To verify this take $Y=e^\ell$ large and suppose first that
$t\ge (\log_2 Y)/4$, including $t=\infty$. In (5) one only
needs $y\le C_\phi Y$ and each summand costs $O_\phi(1/Y)$.
On each block of $\lfloor Y^{1/4}\rfloor$ consecutive inputs y
use PR225 at modulus three. Indeed at any integer $j\le t$,
$$
                H_t(y)=2^j3^{-Q_j(y)}H_{t-j}(T^j y)
$$
with the same identity at infinity. We may use the date
$\lfloor(\log_2\lfloor Y^{1/4}\rfloor)/4\rfloor$ of that comparison.
After scaling by Y the test is a uniformly bounded function of
the pair $(Q_j,T^j y)$. The centered trit difference on each
block gains $O_B((1+\log Y)^{-B})$ in the normalized mean, with
the rounding error $O(Y^{-1/4})$. The clipped block is negligible.
This also works for any bounded measurable test of modulus at most
one on a fixed-width window. Taking the supremum over such tests
and summing the unit windows proves the asserted variation estimate
at infinity.

If $t<(\log_2 Y)/4$, then
$0\le H_t(y)-y\le 2^t\le Y^{1/4}$ by summing the affine increments
divided by the cumulative multiplier. The smooth function
$v^{-1}\phi(\log v-b-\ell)$ extended by zero at zero has derivative
bounded by $O_\phi(Y^{-2})$. Replacing $H_t(y)$ by y therefore
costs $O_\phi(Y^{-3/4})$ in total. Grouping the remaining terms
by consecutive triples gives $O_\phi(1/Y)$. This proves (6).

On every compact interval of $\ell$, the functions
$\rho_t\phi_\ell$ converge uniformly to $\rho_\infty\phi_\ell$,
since only finitely many y occur. Consequently
$$
 \sum_{j\in\mathbb Z}
    \sup_{\substack{t\ge M\\j\le\ell\le j+1}}
        |(\rho_t-\rho_\infty)\phi_\ell|\longrightarrow0
                         \qquad(M\to\infty).                       \tag{7}
$$
In (7) the test is fixed. This convergence need not follow for
the total variation distance between the measures.

## 3. Identifying the limiting local law

Put $V(s)=\mu_\infty((-\infty,s])$ and
$\lambda=\rho_\infty(\mathbb R)$. By (5) and the variation tail,
$$
       V(s)-\tfrac12 V(s-a)-\tfrac12 V(s+b)
                    =\lambda+O((1+s)^{-2})\quad(s\ge0).
$$
Integrating to $\ell$ and using the uniform bound per unit
interval gives $\nu V(\ell)=\lambda\ell+O(1)$. This defines
$A=\lambda/\nu$, with $0\le A\le1$ by $H_\infty(x)\ge x$.
Since $H_\infty(x)$ is between x and $C x$ on escapes and infinite
otherwise, the cutoff by ordinary input $x\le e^\ell$ changes
this sum by $O(1)$. Thus it gives the same A as TRIT_POISSON.
The positivity argument in §3 of that note uses only STRICT once
the estimate $V(\ell)=A\ell+O(1)$ is known.

For any sequence $\ell_i\to\infty$, take a subsequential vague
limit of the translates of $\mu_\infty$. This is possible by
the uniform local bound, or by diagonal extraction on compactly
supported test functions from a countable dense collection.
By (5)–(6) the limit $\xi$ satisfies $\xi=K*\xi$.
For fixed $\phi$ the bounded continuous function
$G(s)=\xi\phi_s$ satisfies
$G(s)=\mathbb E G(s-S_n)$ for every n. Shifting s by $a+b$
reindexes the binomial probabilities in that average by one.
Their summed absolute change is at most twice the largest
binomial mass, which tends to zero. Thus G has period $a+b$,
and the one-step identity gives period a as well. Irrationality
of $a/(a+b)$ implies that G is constant. This holds for every
such test, so the limit is a constant times Lebesgue measure.
Since every interval of length h above zero has
$\mu_\infty$-mass $Ah+O(1)$ with an absolute error independent
of h, the constant must be A by letting h grow. This proves (1).

## 4. Uniform transport in time

Iterating (5) for $\mu_t-\mu_\infty$ gives the error inside
(2), before absolute values, as
$$
        \sum_{j<t}\mathbb E[(\rho_{t-1-j}-\rho_\infty)
                                                    \phi_{\ell-S_j}].
$$
The expected occupation of any interval of length one by
the entire walk is bounded uniformly in its location.
After first entrance a return i steps later requires $S_i\le1$
for a fresh walk, whose probability is exponentially small by
positive drift and the exponential moment bound.
Thus all terms with $t-1-j\ge M$ cost at most a constant times
(7). For each of the last M terms, every unit interval has
probability $O((1+j)^{-1/2})$ by the binomial bound.
Use (6) to sum the intervals and let t grow for fixed M. Then
let M grow. This proves (2).

Finally $\mu_0\phi_s\to\int\phi$ as $s\to\infty$ by ordinary
Riemann sums, and both limiting test functions vanish for s
sufficiently negative. The chance that $\ell-S_t$ falls in
any given bounded interval tends uniformly to zero. Apply
the binomial central limit theorem with its continuous limiting
CDF to obtain (3).

The formulas do not estimate the rate in (7) from compact
regions. It matters there how long a finite set of ordinary
starts takes to approach its limiting corrected heights.
