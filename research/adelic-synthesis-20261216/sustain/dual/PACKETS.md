# Quantitative bounds in every physical frequency band

**PROPOSED, conditional on (J) and the pair bound.**
We use the high-interval argument of [Diffusion §2](DIFFUSION.md)
and the single-pair bound of [Boundary §2](../renewal/BOUNDARY.md).
Neither a two-clock limit nor a lower density theorem is needed
for the bounds themselves.

Let $X=B2^R$ with $B\ge1$, $R$ large. Allow a real or complex
Hilbert-space-valued label $f$ with $\|f(x)\|\le1$ and
$f(Tx)=f(x)$ for $x>B$. This includes the entire vector of
first-arrival symbols. Let $g(y)=f(\lfloor y\rfloor)$. All
constants may depend on fixed-factor shell boundaries and the
indicated exponents. The dimension of the Hilbert space is
arbitrary.

## 1. A common approximation to nearby widths

For $1\le J\le2^R$ put $D=R-\log_2 J$. On any interval
$I=[c_1 X,c_2 X)$, $0<c_1<c_2$ fixed, define
$$
                     A_J g(x)=\frac1J\int_0^J g(x+w)\,dw .
$$
For every $\epsilon>0$, fixed $C>1$, $J/C\le J'\le CJ$ and
$|h|\le CJ$,
$$
      \boxed{\quad
      \frac1X\int_I\|A_{J'}g(x+h)-A_Jg(x)\|\,dx
                          \ll_{C,\epsilon}(1+D)^{-1/2+\epsilon}.
          \quad}                                               \tag{1}
$$
Only positive arguments are used. For the trivial bounded-D
range one can extend g arbitrarily by a bounded function below
one. The same assertion holds with the second average removed
when $J\le 2^{D^\epsilon}$.

Assume $0<\epsilon<1/4$ and D large. For a bounded displacement
range $|w|\le K$ on a shell at least D bits above B, the
integrated mean of $\|g(x+w)-g(x)\|$ at **each fixed w** is
$O(\sqrt{(1+\log(2+K))/D})$ when $K$ is at most a small fixed
fraction of the shell height. Indeed the floor shifts have at
most two neighboring integer values. Use complete binary periods
at deadline $\lfloor D/4\rfloor$. A counted merger then suffices
for equality since each step loses at most one bit. This proves
(1) directly when $\log_2 J\le D^\epsilon$, with the single
point as the common comparison.

Otherwise put $w_0=D^\epsilon$. Use the ideal fair shortcut
walk, with $p_t$ its count of odd steps and
$S_t=t-\alpha p_t$, $\alpha=\log_2 3$. Stop at its first
crossing $\tau$ of $\log_2 J-w_0$. Set $G=2^{-S_\tau}$, so
$$
                     2^{w_0-1}< GJ\le 2^{w_0}.
$$
For either average in (1) the interval equation of Diffusion
gives, with the **same ideal law**,
$$
              A_{J'}g(x+h)=\mathbb E A_{GJ'}g(Gx+Gh)
                                 +O_A(D^{-A})                  \tag{2}
$$
and likewise for $h=0,J'=J$. The norm error is uniform.
The scalar interval estimate passes to Hilbert-valued labels
by taking the supremum over all unit linear functionals at
the given interval. At time t before the stop the log width
is $w_t=\log_2 J-S_t$ up to $O_C(1)$, and the distance in bits
above B is $D+w_t+O(1)$. Thus a step costs $O_P(w_t^{-P})$ for
any P. The expected number of visits to each unit interval of
$w_t$ is bounded by an absolute constant. After first entrance,
return at lag l requires the positive-drift walk to gain at
most one over l steps, an event of exponentially small probability
in l for large l. Sum first over l, then over the width intervals
above $w_0$. The result is $O_P(w_0^{1-P})$ and P can be
arbitrarily large. Finite stopping followed by bounded convergence
justifies iteration. The positive drift gives almost sure
finiteness. In particular this argument does not spend a factor
$\log J$ at the last width.

For each retained G rescale the integral to the shell at height
$GX$. It is at least $D+w_0-1$ bits above B. Each fixed
displacement in either last average is $O_C(2^{w_0})$.
The first pair estimate in this proof shows both averages are
within $O_C(\sqrt{w_0/D})$ in integrated norm of $g(Gx)$.
Averaging over G proves (1).

## 2. An amplitude bound, in addition to energy

For simplicity let X be an integer, $I=[X,2X)$, and put
$F(i)=f(X+i)$ on the cyclic group of size X. Write
$$
  \widehat F(\xi)=X^{-1}\sum_{i=0}^{X-1}F(i)e(-i\xi),\quad
  \xi\in X^{-1}\mathbb Z\cap(-1/2,1/2],\qquad
  E_J F(i)=J^{-1}\sum_{h=0}^{J-1}F(i+h).
$$
Here $e(t)=\exp(2\pi i t)$ and in discrete averages J is a
positive integer. For $2^{-R}\le t\le1/2$ set $D_t=R+\log_2 t$.
Then
$$
 \boxed{\quad
   \max_{t\le|\xi|<2t}\|\widehat F(\xi)\|
        +\sum_{t\le|\xi|<2t}\|\widehat F(\xi)\|^2
                      \ll_\epsilon (1+D_t)^{-1/2+\epsilon}.
       \quad}                                                   \tag{3}
$$
The maximum over an empty band is zero. Indeed (1) bounds
$\|E_JF-E_{2J}F\|_1$ in normalized measure. To pass from
continuous to discrete averages, at integer x they coincide,
and the integrated replacement by the cell's left endpoint
costs $O(1/J)$ by the two ends of the interval. For
$J\le2^{D^\epsilon}$ one can use the direct pair estimate
on integer shifts instead. The cyclic end correction costs
$O(J/X)\le O(2^{-D})$. All these costs fit in (1).
Take $J=\max(1,\lfloor1/(8t)\rfloor)$. The absolute multiplier
of $E_J-E_{2J}$ is
$$
                   \frac{\sin^2(\pi J\xi)}{J|\sin(\pi\xi)|}.
$$
It is bounded below on the band since $1/16\le J|\xi|\le1/2$.
The $L^1$ bound gives the maximum by the triangle inequality.
The same bound times two controls squared $L^2$ by boundedness,
which gives the second assertion by Parseval. The same proof
works on any fixed-factor interval cut to zero inside a
comparable larger period. This strengthens the qualitative
band bound used in [Offsets](OFFSETS.md) away from its last
scale.

For any fixed $0<\eta<1$ and $J\le 2^{(1-\eta)R}$, put
$Q=F-E_J F$. In particular
$$
                 \max_\xi \|\widehat Q(\xi)\|^2
                         \ll_{\eta,\epsilon} R^{-1+\epsilon}.
                                                                    \tag{4}
$$
Use (3) with $\epsilon/2$ above $|\xi|=2^{-(1-\eta/2)R}$,
and the bound $O(J|\xi|)$ for the multiplier of $1-E_J$ below
that point. This is an estimate for a single Fourier vector,
even when the dimension of the landing space grows with B.

## 3. Consequences and scope

A large moving-scale variance requires many physical frequencies.
For example use the first-landing vector with $B\to\infty$ and
$J=\lfloor 2^{R/2}\rfloor$. Under the additional inputs of
[Additive (3)](../renewal/ADDITIVE.md) its energy is exactly one
and $\|E_J F\|_2^2\to1/2$. Hence $\|Q\|_2\ge1-1/\sqrt2-o(1)$.
For a fixed nonconstant Boolean invariant label with $B=1$,
$p=p_f\in(0,1)$, the two corresponding squared norms tend to
$p$ and $p^2+p(1-p)/2$ under [Arcsine](../renewal/ARCSINE.md).
In this case too the difference of the norms is bounded away
from zero. The same estimate (4) holds in both cases, giving
$\gg_\epsilon R^{1-\epsilon}$ frequencies in any selection
carrying a fixed positive part of the difference energy.

The additive frequency $\xi$ in this note is distinct from the
rotation parameter on log height. The connection is through
the stopped walk in (2). There is no exceptional-set estimate
here for a given positive launch.
