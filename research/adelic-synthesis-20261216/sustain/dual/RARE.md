# An exponentially small exceptional fraction for ordinary offsets

**PROPOSED, conditional on [Exact](EXACT.md),
[Offsets](OFFSETS.md) and their inputs.**
The entropy estimate yields a power saving in the **fraction
of exceptional offsets** at every fixed tolerance, including
offsets sampled along integer polynomials. The rate applies to
the exceptional fraction. We do not get a power rate in the
error of the limiting formula itself.

## 1. A statement with an adversarial choice of shifts

Keep $B,R\to\infty$, $X=B2^R$ and
$\lambda=3^M2^{-\nu}$ as in [Additive (1)](../renewal/ADDITIVE.md).
Use uniform integers x in $[c_1X,c_2X)$ with fixed positive
$c_1<c_2$. Let $p_B(D)$ be the fraction of x for which
the trajectories of $x,\lfloor\lambda x\rfloor+D$ have a common
integer before either reaches a state at most B. Dates can differ.
One may instead count equal first states at most B, requiring
both to exist. Fix an integer polynomial P of degree j at least
one with positive leading coefficient. Take $L\to\infty$ and
$H=L^j\le C X$, with
$$
       \frac{2M-\nu}{\sqrt R}\to s,\qquad
       (1-(\log_2 H)/R)_+\to a.
$$
For every fixed $\delta>0$ there is $c>0$ such that for all
sufficiently large parameters
$$
 \boxed{\quad
    \frac1L\#\left\{1\le k\le L:
            |p_B(P(k))-\Psi_a(s)|>\delta\right\}\le 2^{-cR}.
 \quad}                                                         \tag{1}
$$
Here $\Psi$ is the Gaussian average in Additive. In particular
$\Psi_a(0)=(2/\pi)\arcsin\sqrt a$. Constants and the starting
threshold may depend on the fixed data and tolerance, and the
threshold also on convergence to the limiting parameters.

The same estimate holds with a possibly smaller c for the union
of any fixed number of these tests. For a set of indices of size
$L\,2^{-o(R)}$ chosen **after seeing all the tests**, the fraction
of exceptions still tends to zero. The same holds in probability
under any law on the indices with Shannon entropy
$\log L-o(R)$, in natural units. Indeed putting probability p
on a set of uniform mass q costs entropy deficit at least
$p\log(1/q)-\log 2$ by splitting the entropy into the two sets.
When $L=X^\beta$ up to rounding, $B=X^\gamma$ and $\beta,\gamma$
are fixed in $(0,1)$ with $j\beta\le1$, this includes restriction
to prime indices by the prime number theorem, or prescribing
$o(\log X)$ out of the low $\lfloor\log_2 L\rfloor$ binary digits.
The exceptional count is then bounded by a power strictly smaller
than L. This permits a single specified arithmetic sequence to
remain exceptional.

## 2. Polynomial characters on many distinct scales

Write $J=\min(H,\lfloor2^R\rfloor)$. Fix a sufficiently small
constant $\eta>0$. Consider frequencies in
$$
           2^{\eta R}/J\ \le |\xi|\ \le 2^{-\eta R}.            \tag{2}
$$
If this is nonempty then $L\ge2^{2\eta R/j}$.
Use dyadic bands intersected with (2), and on any finite grid
put $m_E(\xi)=|E|^{-1}\sum_{k\in E}e(P(k)\xi)$ for a nonempty
subset $E\subset\{1,\ldots,L\}$, with $e(t)=\exp(2\pi i t)$.
We claim
$$
        \sum_{\rm bands}\max_{\xi\ \rm in\ band}|m_E(\xi)|^2
                   \ll_{\eta,P}1+\log(L/|E|).                  \tag{3}
$$

First we need the following elementary quantitative version of
[Offsets (6)](OFFSETS.md). If a normalized complete polynomial
sum has modulus at least $\rho\in(0,1/2)$ and $L\ge C\rho^{-C}$
for a sufficiently large constant depending on P, then
$$
    \|q\xi\|_{\mathbb R/\mathbb Z}
             \le C\rho^{-C}/L^j,\qquad 1\le q\le C\rho^{-C}.  \tag{4}
$$
Here complete means across the full interval of indices.
For degree one this is the geometric sum bound. For higher
degrees apply the $j-1$ differencing steps in Offsets §3.
A proportion at least $c_j\rho^{2^{j-1}}$ of the shift tuples
have normalized linear sum of size at least
$c_j\rho^{2^{j-1}}$, since all are bounded by one. Discard
zeros and take absolute values, changing constants. Thus
$\|\xi j!p_j h_1\cdots h_{j-1}\|\le C_j\rho^{-2^{j-1}}/L$
on a proportion at least a fixed power of $\rho$ times a
constant, where $p_j$ is the leading coefficient.

To track the iteration, if a fraction $\Delta$ of $1\le h\le L$
have $\|h\theta\|\le u$, some $q\le C/\Delta$ has
$v=\|q\theta\|\le2u$ by consecutive hits. If $v>0$, count
hits separately modulo q along the lifted progressions of step
v. The number is $O(Lu+q+qu/v)$ by summing their lengths and
the two end intervals. When $u\ll\Delta$ with sufficiently
small constant and $L\gg\Delta^{-2}$ with large constant, this
gives $v\ll\Delta^{-2}u/L$. The same conclusion holds if $v=0$.
Freeze all but one variable with conditional hit fraction at
least half the current fraction. Such fibers have at least half
the current density. Pigeonhole the multiplier q over those
fibers. The new density is still at least a constant times the
square of the current one. The cost in each bound is polynomial
in $1/\rho$, and the number of steps is fixed. This proves (4).

Choose one maximizing frequency per nonempty band and split
the bands modulo three. Within each list the ratio of successive
absolute values is at least four. Every nonempty signed sum
$\theta$ in a list satisfies
$$
      (2/3)\,2^{\eta R}/J\le|\theta|\le(4/3)\,2^{-\eta R}.
$$
By (4) its full-interval polynomial average has modulus at most
$2^{-\kappa R}$ for some $\kappa=\kappa(\eta,P)>0$. Indeed take
$\rho=2^{-\kappa R}$ with $\kappa$ small enough that $C\rho^{-C}$
is less than both $2^{\eta R/2}$ and L. Then $|q\theta|<1/2$
and $|q\theta|\gg2^{\eta R}/H$, impossible in (4).
Split each list into blocks of at most $\kappa R/4$ entries.
Their number is bounded in terms of $\eta,P$ since $J\le2^R$.
Use the product from [Entropy §2](ENTROPY.md) on each block
with character $e(P(k)\xi)$ and coefficient $m_E(\xi)$.
Its full average is $1+o(1)$ by the exponential bound and
the sum of absolute coefficients at most $2^{\kappa R/4}$.
The same positive product and Jensen bound as there give (3).

## 3. Translates of the whole landing vector

Take the zero-padded finite cyclic vector F of [Offsets §2](OFFSETS.md),
one orthonormal symbol per first arrival and one for nonarrival,
and put $Q=F-A_JF$ using discrete forward averages. Use a period
and positive interval of fixed multiples of X as there. For
every E as above we have
$$
   \left\|\frac1{|E|}\sum_{k\in E}Q(\cdot+P(k))\right\|_2^2
        \ll \sqrt\eta+o_\eta(1)
          + C_{\eta,P}\,\frac{1+\log(L/|E|)}R .                 \tag{5}
$$
The first implicit constant is independent of $\eta$.
For the range (2) use Parseval, (3) and [Exact (2)](EXACT.md)
on each band. The latter applies to the zero extension by
covering the source interval with fixed-factor shells. At a
filter width W the cyclic edges change the squared estimate
by $O(W/X)$, exponentially small for the indicated bands.
The multiplier for Q is bounded by two.

For $|\xi|>2^{-\eta R}$ the total squared energy of F is
$O(\sqrt\eta)+o(1)$ by the pair estimate at shifts below
$2^{2\eta R}$, exactly as in Entropy §3. For the low frequencies
set $K=\max(1,\lfloor J2^{-2\eta R}\rfloor)$. On
$|\xi|<2^{\eta R}/J$ the multiplier of $1-A_K$ is exponentially
small or zero. Thus it suffices to bound $\|A_KF-A_JF\|_2^2$.
If $K=1$, the short pair bound with $\log_2 J\le2\eta R+1$
suffices. Otherwise transfer $A_K$ onto $A_JF$ in the cross
term at cost $O(K/J)$ and replace $\langle F,A_JF\rangle$ by
$\|A_JF\|_2^2+o(1)$ using [Offsets (5)](OFFSETS.md) at length J.
Hence the cost is the difference of the two squared norms
up to $o(1)$. By Offsets (2) and the one-half Hölder modulus
of $a\mapsto(2/\pi)\arcsin\sqrt a$, this is $O(\sqrt\eta)+o(1)$.
The frequency ranges may overlap, which only increases the upper
bound. This proves (5).

## 4. Exceptional sets

Pair (5) with the bounded test G in Offsets §4. The test with
$A_J F$ at zero has limit $\Psi_a(s)$ by Additive when $J=H$.
When $J<H$ its norm tends to zero by Offsets (2) and $a=0$.
Nonarrival has probability $o(1)$ uniformly at any individual
displacement here by domination on the larger fixed-factor shell.
This proves that the mean equal-arrival probability over E is
within $\delta/2$ of its limit for large parameters if first
$\eta$ is small enough in terms of $\delta$, then
$\log(L/|E|)\le c'R$ with $c'>0$ sufficiently small. Apply this
to each one-sided set of exceptions at tolerance $\delta$.
Their combined size is at most $2L\exp(-c'R)$, implying (1)
after decreasing c. The inclusions with stopping thresholds B
and $2B$ of [Meeting](MEETING.md) transfer the result to actual
intersections, since the two limiting parameters agree. No
independence of the exceptions at these two thresholds is used.
