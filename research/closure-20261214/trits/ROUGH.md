# Differentiability on a set of positive measure would suffice

**PROPOSED written theorem, source-qualified.** Use the profile
P of a binary invariant mark F in [WAVELETS](WAVELETS.md).
If F is nonconstant, then for Lebesgue almost every real u,
with $I_n(u)$ its dyadic phase interval of length $2^{-n}$,
$$
 \boxed{\displaystyle
       \limsup_n 2^n[P(\sup I_n(u))-P(\inf I_n(u))]=+\infty,
       \qquad
       \liminf_n 2^n[P(\sup I_n(u))-P(\inf I_n(u))]=-\infty.}     \tag{1}
$$
Thus a positive measure set of differentiability, even without
a uniform derivative bound, forces constancy. This applies to
ordinary success, so the existence of such a set for its
profile would prove universal convergence. We do not establish
the existence. The upper bound [ZYGMUND (1)](ZYGMUND.md)
allows (1).

The earlier [INVERT][I] gives a global criterion using a
square-integrable derivative and [CRITICAL][R] gives a spectral
law. Here we use [WAVELETS](WAVELETS.md) and
[ZYGMUND](ZYGMUND.md), [CUTS][C] and [AFFINE][A] with their
inputs. A key step is to keep the observation width **fixed
relative to a unit of the integer lattice**, then count the
rare observations where the profile has a measurable oscillation.
We need two scales of probability, for the observation itself
and for the joint event many binary places later.

## 1. Two-arm probabilities on subintervals

By the density and positivity argument in [WAVELETS §6](WAVELETS.md)
the ordinary mean p is in $(0,1)$. Set
$\mu=1-(\log_2 3)/2$ and $\kappa=4p(1-p)\sqrt{\mu/\pi}$.
Use a uniform integer a in $[A2^n,B2^n)$ for fixed
$1\le A<B\le2$. For any fixed pair of arms
$X_i=3^{d_i}a+e_i$, $d_i\ge0$, $e_i\in\mathbb Z$, let
$h_{12}$ be the limiting expectation of the absolute effective
grade gap on the common binary tape in [CUTS (1)–(2)][C].
Then
$$
             \sqrt n\,\Pr(F(X_1)\ne F(X_2))
                             \ \longrightarrow\ \kappa h_{12}.
                                                                    \tag{2}
$$
In particular, by [CUTS (8)][C],
$$
  |d_1-d_2|\le h_{12}
     \le |d_1-d_2|+O\left(\sqrt{\log_2(2+d_1+d_2+|e_1|+|e_2|)}\right).
                                                                    \tag{3}
$$

For a full octave (2) is [CUTS (3)][C]. To detail the subinterval
extension, reveal the first $m=\lfloor n/2\rfloor$ binary places.
This changes their law from uniform by $O_{A,B}(2^{m-n})$ in
total variation. Disagreement requires nonfusion by m. By
[CUTS (6)–(7)][C] this has probability $O_{1,2}(1/\sqrt n)$,
and the part with grade gap exceeding $C\sqrt n$ costs
$O_{1,2}(C^{-2}/\sqrt n)$ for fixed arms and large C.
We may discard absolute residuals exceeding $n^{12}$ at
cost $o(n^{-1/2})$ by (6) there.

For retained unjoined prefixes the two states, at unread input
w, are $3^{g_i}w+b_i$ with $0\le g_i\le m+O_{1,2}(1)$.
After sorting the lower intercept may be reduced modulo its
slope by a polynomial translation of w, and the remaining
offset divided by the relative power of three is polynomial.
These statements follow by writing each intercept as the
prefix fraction times its slope plus its residual. By
[AFFINE (1)][A] the conditional disagreement probability
differs by $o(1)$ between the full remaining octave and the
subinterval, uniformly at fixed C. Indeed both have the
same leading erf expression. To compare means on a subinterval
subtract the sums up to the two endpoints, decomposing each
into octaves as in [WAVELETS §5](WAVELETS.md). The logarithms
in the formula change by bounded amounts on any fixed number
of these octaves, all hypotheses on spacings and offsets are
retained, and the omitted fraction is arbitrarily small.
Polynomial translations at the endpoints are harmless.
Multiplying by the nonfusion probability and sending C to
infinity gives (2).

For each fixed q and $c=1,3$ we will also use
$$
       \limsup_n\sqrt n\,\Pr(F(ca/3^q)\ne F(a))\ll_q 1.          \tag{4}
$$
Here and below the limit bounds are independent of A and B.
Through $\lfloor n/2\rfloor$ places of a, work with the fair
law at the exponentially small cost above. Stop the rational
arm on its q-th odd departure, using time zero if $q=0$.
The time t has a geometric-sum law since the initial slope is
odd at two. The probability $t>n/4$ is exponentially small
for fixed q. At $t\le n/4$, on the unread tape the two arms
have nonnegative integer grades and integer intercepts of log
size $O(1+t)$ by the affine expansion. Failure to fuse through
the remaining fair places has conditional probability
$O((1+t)/\sqrt n)$ by [CUTS (6)][C], using the trivial bound
if t is large. Now average over t. This proves (4).

## 2. A fixed observation surviving at every large octave

Take $\psi$ as in [WAVELETS §2](WAVELETS.md) with $c_\psi\ne0$.
There exist fixed integers $M,D>0$ and $\delta>0$ such that the
event
$$
       E_n(a)=\{|W_M(a)|>\delta,\quad F(a)\ne F(3^D a)\}
$$
satisfies
$$
     \liminf_n\sqrt n\,\Pr(E_n(a))\ge c_F>0                       \tag{5}
$$
with a common lower bound over A and B. The parameters are
chosen before letting n grow. The proof is for all integers a,
including the even ones.

First, in [WAVELETS (3)](WAVELETS.md) use
[ZYGMUND (3)](ZYGMUND.md) on the dilations $l\le0$. For any
small $\epsilon>0$ choose a grade cutoff Q sufficiently large,
then M large. Their contribution to $W_M(a)$ differs by at most
$\epsilon$ from a fixed linear combination of
$F(ca/3^q)$, $q\le Q$, $c=1,3$. The sum of the coefficients
differs from $c_\psi$ by at most $\epsilon$. These are uniform
statements for all a by the uniform error there and the geometric
tail. For $l>0$, [WAVELETS §§4–5](WAVELETS.md) approximate the
contribution within $\epsilon$ by
$$
          \sum_{\sigma\in\Sigma} b_\sigma\,
               F(c_\sigma 2^{M+k_\sigma}a+v_\sigma),             \tag{6}
$$
where the list and constants are fixed independently of M,
$c_\sigma=1,3$, the $k_\sigma$ are integers and the
$v_\sigma$ are nonzero odd integers. This uses truncation at
both ends of the sum in $l-M$, including its upper endpoint
term, then truncation in v. These estimates apply unchanged
to even a, since $2^l a$ is even at every $l>0$.
All errors also hold for the mark identically one. Its profile
vanishes, so the total sum of the coefficients of the two lists
has modulus at most $2\epsilon$.

Take $D=\lfloor M/4\rfloor$ and $Y=3^D a$. By (2) and (3),
$$
        \lim_n\sqrt n\,\Pr(F(a)\ne F(Y))\ge\kappa D .
$$
On this disagreement the low list equals $F(a)$ at every site
except for conditional upper probability $O_{Q,F}(1/D)$ by
(4). For the high list, after $M+k_\sigma$ steps each arm
becomes $Z=3^d a+e$ with
$$
       M/2-O_\Sigma(1)\le d\le M+O_\Sigma(1),
                   \qquad |e|\ll_\Sigma 3^d
$$
as in [WAVELETS (10)](WAVELETS.md). Here we use the nonzero
signed offsets. For three binary labels we have the exact identity
$$
 \begin{split}
 2\Pr\{F(a)\ne F(Y),\, F(Y)\ne F(Z)\}
   =\Pr(F(a)\ne F(Y))+\Pr(F(Y)\ne F(Z))-\Pr(F(a)\ne F(Z)).
 \end{split}
$$
After multiplication by $\sqrt n$, (2) and (3) bound its
limit by $O_\Sigma(\kappa\sqrt M)$, since $D+(d-D)-d=0$.
Thus on the disagreement the high list equals $F(Y)$ at
every site except for conditional upper probability
$O_\Sigma(\sqrt M/D)$.

First take $\epsilon<|c_\psi|/20$, fix the finite lists and
then fix M so large that the two conditional upper bounds sum
to less than $1/2$. On the remaining disagreements $W_M(a)$
differs from $c_\psi(F(a)-F(Y))$ by at most $5\epsilon$.
This proves (5), for example with $\delta=|c_\psi|/2$.

## 3. Fresh binary places give infinitely many large observations

Take $\theta$ uniform in $[1,2)$ and put
$a_n=\lfloor2^n\theta\rfloor$. Write $E_n=E_n(a_n)$.
Condition throughout on any fixed dyadic subinterval I of
$[1,2)$, with conditional probability denoted by $\Pr_I$.
For all sufficiently large n depending on I,
$$
     c_F/(2\sqrt n)\le\Pr_I(E_n)\ll_D 1/\sqrt n .
$$
Indeed use (5) and (2) on that interval. For $m>n$,
conditional on $a_n$ the last $m-n$ bits of $a_m$ are
still independent and fair. The disagreement required in
$E_m$ implies nonfusion of $a_m,3^D a_m$ through those bits.
Thus [CUTS (6)][C] gives
$$
             \Pr_I(E_m\mid a_n)\ll_D 1/\sqrt{m-n}.
$$
These bounds are for fixed D, and the constants are common
over I after the initial range.

Consequently the count of $E_n$ for $N\le n<2N$ has first
moment $\gg_F\sqrt N$ and second moment $O_D(N)$ on every
such I, once N is large enough. Cauchy–Schwarz gives a
uniform positive lower bound for any occurrence in that
block, hence for infinitely many occurrences. By the
Lebesgue density theorem on dyadic intervals this last event
has full measure. Thus almost every $\theta$ has
$$
                 |W_M(a_n)|>\delta\quad\text{infinitely often}.
                                                                    \tag{7}
$$

If P had a finite derivative at $u=\log_2(3\theta)$, its
first-order Taylor approximation would hold with uniform
error $o(2^{-n})$ within $O(2^{-n})$ of u. By periodicity
this covers the entire observation at $a_n$. Its coefficient
in the integral is $O_M(2^n)$, since M stays fixed.
The constant term vanishes, and the linear term tends to
zero by the integral-zero test as in [WAVELETS §6](WAVELETS.md).
This contradicts (7). The phase map from $[1,2)$ is a
smooth nonsingular change of variables onto a full period.
Hence P is differentiable at almost no point.

## 4. Oscillation of the slopes

For uniform phase u the dyadic slopes in (1) form a real
martingale in the increasing dyadic filtration. The increments
are uniformly bounded by [ZYGMUND (1)](ZYGMUND.md), by
comparing a child slope to its parent's. Also adjacent
intervals of the same size have slopes differing by a bounded
amount. Where the martingale is bounded, P has finite upper
pointwise Lipschitz constant. Indeed the linear interpolation
error on a dyadic interval of length h is $O(h)$ by the same
midpoint bound summed over subdivisions. For a displacement
of magnitude between $h/2$ and h use the containing interval
and at most one neighbor, both with bounded slopes.

For completeness, at almost every point of finite upper
pointwise Lipschitz constant a real function is differentiable.
Here take the sets of points with
$|P(u+t)-P(u)|\le j|t|$ for $|t|\le1/j$, partitioned into
intervals of diameter at most $1/j$. On each such set P has
a Lipschitz extension by linear interpolation across complementary
gaps. At density points of the set where the extension has a
derivative, P itself has that derivative. Indeed every point
at distance h from the density point is within $o(h)$ of the
set, and the anchored Lipschitz bound controls the difference
there. These points exhaust the set up to a null set. By §3
the martingale is therefore bounded on a null set only.

Finally stop the martingale on exceeding a fixed positive
integer. The stopped martingale is bounded above by that
integer plus the increment bound, hence converges almost
surely by nonnegative martingale convergence applied to the
difference from this upper bound. Thus on the event of never
exceeding that integer the original martingale is bounded
almost surely. Take the countable union and repeat for the
negative martingale. This proves (1).

[I]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/INVERT.md
[R]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/CRITICAL.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
