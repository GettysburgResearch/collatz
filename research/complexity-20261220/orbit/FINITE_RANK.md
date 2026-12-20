# A finite approximation-rank test for escape on every scale

**PROPOSED, source-qualified.** This is an application of the
ordinary clocks and the record estimate, in characteristic zero.
It concerns a matrix of observations with one **ordinary target**.
The distributed sums and template restrictions pursued in
[PR 250][tate] have different inputs and a different rank notion.
Their exchange or approximation results cannot be applied directly.

Let $X$ be a large positive integer. Use the shortcut $T$ of
[Phase](PHASE.md). Choose any target integer
$X\le y\le3X/2$. Take one column for each integer
$x\in[Y,2Y)$ with $Y=X^4$. If there is no visit to $y$ through
$2X$ shortcut steps, put the column equal to zero. Otherwise,
at the first visit write $t$ for the time and $q$ for the number
of odd departures. Choose **any** set $K$ of $X$ distinct integers
in $[-X^3,X^3]$ for the rows. The nonzero entries are
$$
 A_{k,x}=e(k\theta(x)),\qquad
 \theta(x)=t-q\log_2 3-\log_2 x,\qquad e(t)=\exp(2\pi i t).
$$
All quantities used to build the matrix concern finite paths.

Write $E_r(A)=\min_{\operatorname{rank}D\le r}
\|A-D\|_F^2/(XY)$ using arbitrary complex matrices and Frobenius
norm. There is no computation restriction on the approximants.
For $r=\lfloor X/\log X\rfloor$, with natural log, put
$$
               F(X)=\max_{X\le y\le3X/2}\ \min_K E_r(A).
$$
Then under the indicated inputs

* if every positive orbit is bounded, $F(X)\to0$,
* if even one positive orbit escapes, $\liminf_X F(X)>0$.

The same dichotomy holds when one fixes the rows $1,\ldots,X$.
On an escape, at each sufficiently large scale one target works
against **all** choices of rows, and rank $\Omega_C(X/\sqrt{\log X})$
is necessary to capture any fixed positive fraction of the
matrix energy there. For consecutive rows this order is also
**sufficient at each fixed positive error**, uniformly over targets
(§4). Another positive cycle, without any escapes, would give
the first alternative.

One can even use algebraic entries. Take $Q=X^5$ and use
$e(-k s/Q)$ where $s$ is the binary length of $(3^q x)^Q$ minus
one. Indeed $s=\lfloor Q\log_2(3^q x)\rfloor$, including the
case of an exact power of two. This changes each entry by at most
$2\pi X^{-2}$, so it changes $\sqrt{E_r}$ by at most that quantity
by the triangle inequality. There is no efficiency claim about
assembling all the matrices or comparing their singular values.

## 1. A finite heavy-cell estimate

Let $\mu_{X,y}$ be the empirical subprobability of $\theta(x)$
over the nonzero columns, dividing counts by $Y$. On any real
grid of mesh $1/L$ with $L=X^3$, put $a_L=\sqrt{\log L}/L$. For
$1<p<1/0.93647$,
$$
                   \sum_J\mu_{X,y}(J)^p\ll_p a_L^{p-1} .         \tag{1}
$$
To verify this use [Spectrum §§2–4](SPECTRUM.md), **omitting**
the passage to the weak limit. Its records are for the specified
first target, and the path being counted is simple. Throwing
away later first arrivals can only decrease cell masses. At
threshold $K_0 a_L$ with $K_0$ sufficiently large take
$W=K_0^\omega$ and $Z=K_0^{(1-2\omega)/\zeta}$ with
$\zeta=0.93647$. Formulae (3) and (4) of Spectrum give exceptional
mass $O(Z^{\zeta-1})+O_D(W^{-D})$. At most
$O(Z^\zeta W\sqrt{\log Y})$ translated clock pairs remain. Each
pair puts $O(1/L)$ mass into a specified cell since $Y\ge L$.
The total per cell after the exceptions is
$O(K_0^{1-\omega} a_L)$ since $\log Y\asymp\log L$.
Thus at least half of each heavy cell is exceptional after
increasing $K_0$'s lower cutoff. The same tail summation as in
Spectrum (9) gives (1), uniformly in $y$. This uses the
analytic cone estimate of [PR 246][transfer] and the proposed
two-grade estimate of [XOR](../growth/XOR.md), with its
ineffective arithmetic input. Neither Fourier decay of a
limiting measure nor a rate of ordinary-density convergence is
required in (1).

## 2. Bounding every low-dimensional capture

For any subspace of at most $r$ dimensions in the row-coordinate
space $\mathbb C^X$, choose an orthonormal basis $u_i$. The
squared length of the projection of a nonzero column with
parameter $t$ is
$$
             R(t)=\sum_i\left|\sum_{k\in K}
                         \overline{u_{i,k}} e(kt)\right|^2 .
$$
It satisfies $R\le X$ and $\int_0^1 R\le r$. Moreover on the
cells meeting the support interval,
$$
                         \sum_J\sup_J R\ll Lr .
$$
Indeed the support interval has bounded length, independently of
$y$, by the simple-path correction bound in Phase §5. For each
basis vector use the integral-plus-derivative estimate of
Spectrum §5. The derivative norm of its trigonometric polynomial
is at most $2\pi L$ times its norm. Summing gives the claim.
Hölder's inequality with (1) now gives, for $\eta=1-1/p$,
$$
 \frac1X\int R\,d\mu_{X,y}
       \ll_p X^{-1} a_L^\eta (Lr)^\eta X^{1-\eta}
       = O_p\left((r\sqrt{\log X}/X)^\eta\right).               \tag{2}
$$
Any candidate matrix of rank at most $r$ has its columns in
one such subspace. Hence its normalized residual energy is at
least the fraction of nonzero columns minus the bound (2).

## 3. Choosing the target

On a fixed escaping component choose an odd reference $z$
prime to three, available after one odd return. By the positive
first-arrival density and concentration in [Phase §4](PHASE.md)
a fixed positive fraction of $[X^4,2X^4)$ visits $z$ within
$X$ steps for all sufficiently large $X$. Follow the actual orbit
from $z$ to its **first crossing** of $X$. It reaches a state
$y\in[X,3X/2]$ in at most $X$ further steps because all states
before that date are distinct positive integers below $X$.
Every one of the starts just counted therefore has a nonzero
column, possibly by an earlier visit to $y$. Apply (2).

Conversely assume all orbits are bounded. The probability of
**any** visit to a specified $y\ge X$ tends to zero uniformly
in $y$ on this octave. This is the comparison in
[PR 246, Flux §3][flux], which we detail in this setting.
Take total masses in [Phase (1)](PHASE.md) for the full
first-arrival event at $y$ and stop the comparison at a fixed
large log scale $D$ as in Phase §4. The error is $O(1/D)$
uniformly in $y$. All remaining starts are at most $2^{D+1}$.
For fixed $D$ their forward trajectories have a finite maximum
by hypothesis, so for sufficiently large $X$ no remaining start
can reach any such $y$. Send $D$ to infinity. This proves the
first alternative by using the zero matrix.

## 4. A matching upper bound for consecutive rows

Here is the second analytic input, [PR 246, Order (4)][order],
the two-path counted synchronization estimate. The method is
related to the covers of [PR 215][cover] and their cited inputs.
We give the argument for a moving target on finite ordinary
octaves. The resulting upper bound holds for **all** targets,
independently of Collatz.

**Cover.** For each fixed $\epsilon>0$, on the full first-hit
class of any target, a union of
$O_\epsilon(T/\sqrt{\log T})$ grid cells of width $1/T$ covers
all but $\epsilon$ absolute mass of $\theta$ in any sufficiently
high octave $[Y,2Y)$ with $Y\ge C_\epsilon T$. This also
holds for the relative clocks of an escaping component and
for the ordinary limiting measures. The grid cells may depend
on $T$, the target or component, and $\epsilon$. Restricting the
marked population, for example by imposing the deadline in the
matrix, does not increase the exceptional mass.

To prove this, first work in the band $[V/2,2V)$ with $V=D T$
and fixed large $D$. Put $h=\lfloor(\log_2 V)/4\rfloor$.
For each $1\le m\le M=\lfloor c_0\sqrt h\rfloor$ set
$$
               a=\lfloor\lambda m\rfloor,\qquad
               y_m=\lfloor3^m2^{-a}x\rfloor .
$$
Here $y_m$ is an auxiliary launch, separate from the target $y$.
For each fixed $x$ these $M$ integers are distinct when $V$
is large: their unfloored ratios to $x$ have a common denominator
at most $2^{\lfloor\lambda M\rfloor}$ and are distinct by
independence of 2 and 3. Thus even their smallest separation
before rounding tends to infinity. All $y_m$ are in $[V/3,4V)$.

Compare $T^a x$ and $y_m$, with initial grades $q=Q_a(x)$ and
$m$. Conditional on the low $a$ bits of $x$ they have slopes
$3^q$ and $3^m$ in the unread integer, with integer intercepts.
Equivalently before conditioning write
$$
            T^a x=3^q2^{-a}x+R,\qquad
            y_m=3^m2^{-a}x-\delta,\qquad 0\le\delta<1.
$$
Write the higher-grade state as $3^k$ times the lower plus $b$,
$k=|q-m|$. Cancellation gives $|b|/3^k\le R+1$ in either order.
Under fair low digits $\mathbb E\sqrt R\ll1$ by the same
intercept recurrence as in [Spectrum §6](SPECTRUM.md). The
initial grade difference is $O(m)$. By Order (4) the mean
probability of failure of
$$
          T^{a+h}x=T^h y_m,\qquad Q_{a+h}(x)=m+Q_h(y_m)
$$
is $O((1+m)/\sqrt h)$. Indeed conditioned on the observed
digits the lower-grade state is an odd-affine function of the
unread integer, so its next $h$ digits are fair, exactly the
two-path setting of that estimate. Equality is decided by the
low $a+h$ bits since equality of final grades cancels the
unread coefficient. On our physical band the discrepancy is
$O(2^{a+h}/V)$ by counting periods.

In the first-hit case exclude also starts where either path
reaches the target **before** this comparison date. The
predecessor bound and injectivity of $x\mapsto y_m$ cost
$O(2^{a+h}/V)$ for each $m$. For all other successes,
membership agrees and any present labels satisfy
$$
    l(x)-l(y_m)=a,\quad g(x)-g(y_m)=m,\quad
    |\theta(x)-\theta(y_m)|=|\log_2(y_m/x)+a-\lambda m|
                                        \ll 1/V .                \tag{3}
$$
By choosing $c_0$ sufficiently small depending on $\epsilon$,
then $V$ large, the count of $x$ with fewer than $M/2$ successes
is below $\epsilon V/10$ by Markov's inequality.

Select the grid cells containing the marks of the remaining
successful class members in $[V/2,2V)$. Each such cell has at
least $M/2$ different auxiliary launches bearing marks in that
cell or a neighboring cell by (3), on taking $D$ large.
Each auxiliary launch can witness at most three cells. Hence
the number selected is $O(V/M)=O_\epsilon(T/\sqrt{\log T})$.
For their union $G$, test
$f(t)=\min(1,T\operatorname{dist}(t,G))$.
The marked average on every $[R,2R)$, $V/2\le R\le V$, is at
most $\epsilon/3$. By the stopped comparison proving
[Spectrum (8)](SPECTRUM.md) this bounds the marked average at
every higher octave and in the limit up to an additional
$O((1+\log D)^{-1})$. Increase $D$ once more so this is below
$\epsilon/3$. Outside the selected cells and their immediate
neighbors $f$ is one. This proves the cover.

**Projection.** For rows $1,\ldots,X$, take $T=D'X$ with large
fixed $D'$. Replace each covered column by the column evaluated
at a representative of its cell, discarding uncovered columns.
The rank is $O_{D',\epsilon}(X/\sqrt{\log X})$ and the normalized
squared error is at most $\epsilon+(2\pi/D')^2$. The same applies
for any interval of frequencies of length $O(X)$ after removing
a common frequency by a scalar phase on each column. Combining
with (2) gives the claimed sharp scale: at the targets in §3
on an escape the nonzero fraction is bounded below, so for
any fixed $0<\alpha<1$ the least rank capturing fraction $\alpha$
of the squared Frobenius norm with consecutive rows is
$\Theta_{C,\alpha}(X/\sqrt{\log X})$.

**Open step.** An independent vanishing bound on the best residual
at these moving targets would exclude escape. Merely building
the matrix already uses the finite trajectories. No upper bound
of the required strength or general algorithmic time lower bound
has been obtained.

[Finite check](check_rank.py) verifies the phase quantization and
a projection example on small inputs. It does not test the
asymptotic dichotomy.

[tate]: https://github.com/GettysburgResearch/collatz/blob/665b6e43824be87e1ef42d6a86afcd96ee25f8d9/research/tate-20261220/POSTERIOR.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md

[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[cover]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/CRITICAL_QUANTILE_COVER.md
