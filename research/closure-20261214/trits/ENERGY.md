# A full derivative-energy limit and the growth of typical slopes

**PROPOSED written theorem, source-qualified.** Assume a nonconstant
binary invariant mark F exists. Write p for its ordinary mean,
$V=p(1-p)>0$, and P for its one-periodic nominal profile, as in
[ROUGH](ROUGH.md). Then there is a constant $0<C<\infty$
independent of the mark such that
$$
 \boxed{\displaystyle
 \lim_{N\to\infty}\frac{1}{\sqrt N}
       \sum_{1\le |m|\le 2^N} (2\pi m)^2|\widehat P(m)|^2
                             = C(\ln2)^2 V .}                    \tag{1}
$$
The same limit per unit length holds on every fixed phase arc
for the integrated squared modulus of the truncated Fourier
derivative. For the slopes $D_N(u)$ of P on the dyadic cells
of length $2^{-N}$ containing u, there is $c_F>0$ such that
almost everywhere
$$
 \boxed{\begin{aligned}
   &D_N(u)> c_F N^{1/4}\quad\text{infinitely often},\\
   &D_N(u)<-c_F N^{1/4}\quad\text{infinitely often},\\
   &|D_N(u)|=O_{u,\epsilon}(N^{1/4+\epsilon})
                                   \quad(\epsilon>0).
 \end{aligned}}                                                   \tag{2}
$$
In particular for the ordinary success test, a lower limit
of zero in (1), or $D_N(u)=o(N^{1/4})$ even on a set of
positive measure, implies universal convergence. Neither
smallness statement is established.

Compare the preceding frequency estimates [DERIVATIVE (1)][D]
and [CRITICAL (1)–(3)][T]. The latter identifies a limit on
a narrower resonance scale. Here we obtain the entire leading
energy from the frequency-free, two-arm law in [CUTS][C].
The absolute value of the constant C is not evaluated numerically.
The proof specifies it by a limit of finite sums.

## 1. Slopes in a physical coordinate

Set $Q(x)=xP(\log_2(3x))$ on the positive axis. Then
$Q'(x)=\mathcal D(\log_2(3x))$, using the distribution
$\mathcal D=P+P'/\ln2$ of [ZYGMUND](ZYGMUND.md), and
$Q(2x)=2Q(x)$. Use uniform Lebesgue x in $[1,2)$.
Let $S_n$ be the slopes of Q on the dyadic cells of length
$2^{-n}$ in this interval, $I_{n+1}=S_{n+1}-S_n$,
$a_n=\lfloor2^n x\rfloor$. Thus
$$
    |I_{n+1}|=|W(a_n)|,\quad
    W(a)=2Q(a+1/2)-Q(a)-Q(a+1).
$$
Indeed $I_{n+1}$ is $+W(a_n)$ or $-W(a_n)$ according to
the next fresh binary bit. Equivalently
$$
 W(a)=\int\psi(t)\mathcal D(\log_2(3(a+t)))\,dt,\qquad
 \psi=\mathbf1_{[0,1/2)}-\mathbf1_{[1/2,1)} .
$$
By [ZYGMUND (4)](ZYGMUND.md) the increments are uniformly
bounded. The same midpoint bound at every dyadic subdivision
shows that linear interpolation on the cells at depth n has
uniform error $O(2^{-n})$.

Two facts about this single observable suffice:
$$
 \begin{split}
 &\sqrt n\ \mathbb E_J |I_{n+1}|^2\longrightarrow \beta V
                     \quad\text{on every fixed dyadic }J
                            \subset [1,2),                         \tag{3}\\
 &\mathbb E(|I_{n+1}|^2\mid a_j)\ll (1+n-j)^{-1/2}
                                      \quad (0\le j\le n),          \tag{4}
 \end{split}
$$
with the same $0<\beta<\infty$ for all J and all such marks.
The notation $\mathbb E_J$ denotes the normalized integral on J.
We prove these claims first. The constant C in (1) is $2\beta$.

## 2. Pair estimates, including denominators

Use the following list of argument types, with integer parameters:
$$
      \frac{ca+b}{3^q} \qquad\text{or}\qquad 2^l c a+v ,
      \quad c=1,3,\quad q,l,b,v\ge0.
$$
Here the fraction denotes $(ca+b)/3^q$ and the mark takes
the rational extension in [ZYGMUND](ZYGMUND.md). Include a
itself. Give these arguments costs
$1+q+\log_2(2+b)$ and $1+l+\log_2(2+v)$, respectively.
If a ranges over any complete block of $2^r$ positive integers,
then for one argument X of cost L,
$$
                 \Pr(F(X)\ne F(a))\ll L/\sqrt{1+r}.               \tag{5}
$$
For the second type take l steps, getting
$c3^{Q_l(v)}a+T^l v$, with exponent and log intercept $O(L)$.
Apply the failure of fusion bound [CUTS (6)][C] through the
r fair places. For the first type stop at the q-th odd step
as in [ROUGH (4)](ROUGH.md). The time t on a fair input
has mean $2q$. The part with $t>r/2$ costs $O(q/r)$
for $r\ge1$, with the trivial bound available as well.
On the remaining prefixes the exponents and log intercepts
are $O(t+L)$, so (6) there on the remaining places gives
(5) by averaging. In using that estimate take the trivial
bound whenever the cost exceeds $\sqrt{1+r}$.

For a fixed pair $X_i,X_j$ of these arguments, on
$a=a_n$ with x uniform on a fixed dyadic J, there is a
mark-independent $h_{ij}\ge0$ such that
$$
  \lim_n \sqrt n\,\Pr_J\{F(X_i)\ne F(X_j)\}
                        =4V\sqrt{\mu/\pi}\,h_{ij},
       \qquad \mu=1-\tfrac12\log_2 3 .                            \tag{6}
$$
Indeed convert the second type first as above, then use the
maximum of the denominator clearing dates (q odd steps on
the corresponding arms). On each fixed stopping prefix
all remaining arms have integral intercepts and slopes
nonnegative powers of three in the unread integer. The
remaining input ranges over the corresponding fixed
subinterval of an octave, up to bounded endpoints.
Apply [ROUGH (2)](ROUGH.md) and average the two-arm
potentials on these prefixes to define $h_{ij}$. The
maximum time has an exponential tail for fixed data.
The proof of (5), retaining $(t+L)$ on the part before
half the available bits, allows removal of the date
truncation after multiplication by $\sqrt n$. This proves
(6) including independence of J. When conditioning on J,
$n-O_J(1)$ fresh low bits are available before revealing
the stopping prefix.

## 3. A summable decomposition in the pair estimate

We give details on summability because a uniform approximation
error by itself cannot be squared and multiplied by $\sqrt n$.
The identity [WAVELETS (3)](WAVELETS.md) with $s=a+t$ gives
a low part $l\le0$ and a high part $l\ge1$. In every row
below replace each mark $F(X)$ by $F(X)-F(a)$. This is
valid for the full sum at each a by linearity and the zero
profile of the constant mark.

By [ZYGMUND (2)](ZYGMUND.md) the low rows are indexed by q
and $c=1,3$, with opposite signs for the two c's. The weights
on $X=(ca+b)/3^q$, $b\ge1$, are
$$
   w_{q,b,c}=3^{-q}\int\psi(t)
       \left[f((b-ct)/3^q)-f(b/3^q)\right]dt .
$$
Their absolute sum at fixed q and c is $O_A((1+q)^{-A})$
for every A. The absolute sum weighted by cost is $O(1+q)$,
by using this bound up to $b\le 2^{3q+5}$ and
$|w_{q,b,c}|\ll 3^q/b^2$ thereafter.

For the high part write
$$
 \begin{aligned}
 V_l(a)&=\tfrac12\int \psi(t)
           \big[H(2^l(a+t))-H(3\cdot2^l(a+t))\big]dt,\\
 B_l(a)&=2^{1-l}\sum_{y>0\ {\rm odd}}F(y)\psi(2^{-l}y-a).
 \end{aligned}
$$
Use the centering just prescribed also in H and $B_l$.
Then the high part is
$$
         B_1+\sum_{l\ge1} R_l,\qquad R_l=V_l-B_l+B_{l+1},
           \qquad \sup_a |R_l(a)|\ll_A (1+l)^{-A}.              \tag{7}
$$
To see this, use the notation U and $B_*$ of
[WAVELETS §4](WAVELETS.md) with $r=a$ and the translation
estimate for bounded variation tests in [ZYGMUND §2](ZYGMUND.md).
Then $V_l$ differs by $O((1+l)2^{-l})$ from
$\tfrac12(B_*(l)-B_*(l+\gamma))$, and (7) of WAVELETS
replaces this last expression by $B_l-B_{l+1}$ up to any
inverse power of l. The endpoint $B_l$ tends to zero for
fixed a by the ordinary mean and integral-zero test.
The identity for the piecewise constant test follows also
by smoothing it with right-hand averages. The approximations
have uniformly bounded variation. The low rows converge
by their absolute estimate, and the right side of (7)
converges by its uniform bound, with the finitely sampled
endpoint values tending to the right-continuous choices.

Each of $R_l,B_l$ has weights on arguments of the second
type, with l or $l+1$ in the exponent and positive v.
Their absolute sums are $O(1)$ and their absolute sums
weighted by cost are $O(1+l)$. For $B_l$ this is immediate
from the grid. For $V_l$ use the uniform sum of the shifted
density on odd points for the first assertion. For the
second, $v\le 10\cdot2^l$ has log cost $O(1+l)$, and
above that bound the weights are $O(v^{-2})$.

Thus each row Y at index k (q or l) has
$$
  \|Y\|_\infty\ll_A(1+k)^{-A},\qquad
  \mathbb E |Y|\ll(1+k)/\sqrt{1+r}
$$
on any complete block of $2^r$ choices of a. The second
estimate is (5) by the weighted cost bound. It follows that
$$
        (1+r)^{1/4}\|Y\|_2\ll_A(1+k)^{-A}                          \tag{8}
$$
after increasing the exponent in the supremum estimate.
This proves (4) by the triangle inequality with $r=n-j$.
For a fixed finite collection of rows we may also truncate
to finitely many arguments with arbitrarily small error
in the same scaled norm, using the tails of the absolutely
summable weights and of the weights times costs.

## 4. A universal positive coefficient

For any finite truncation write the answer as
$\sum_i d_i F(X_i)$, including the centering at a, hence
$\sum_i d_i=0$. Its limiting second moment after scaling by
$\sqrt n$ on J is
$$
          -2V\sqrt{\mu/\pi}\sum_{i,j} d_i d_j h_{ij}.              \tag{9}
$$
Indeed expand minus one half the weighted sum of the squared
differences and use (6). Take finite truncations converging
in the scaled norm of (8), first increasing the number of
arguments in the retained rows and then increasing the number
of rows. Since $n-O_J(1)$ fresh bits are available on J,
(8) gives (3) with $\beta\ge0$ defined by the limit of (9)
divided by V. We assumed a nonconstant mark exists, so the
finite-sum limit follows by using this mark. Each finite sum
after division by V is independent of both the mark and J.

To show positivity, use the nonzero test and fixed M of
[ROUGH (5)](ROUGH.md). For $\gg 2^n/\sqrt n$ integers a
strictly inside the octave (say in its middle half) we have
$|W_M(a)|>\delta$. In the physical coordinate this means
$$
       \left|\int\psi_0(t)
            Q'\left((a+2^{-M}t)/2^n\right)dt\right|>\delta
$$
for the smooth mean-zero test $\psi_0$ of that result.
The window lies wholly in the dyadic cell immediately
**left** of $a/2^n$. Replace Q by its linear interpolation
at depth $n+L$ for a fixed large L. Integration by parts
and the uniform error of §1 cost $O_{\psi_0}(2^{M-L})$.
Take L large enough to lose at most $\delta/2$. The
coarser slope integrates to zero. Thus in at least one
descendant of that left cell the absolute difference
$|S_{n+L}-S_n|$ is bounded below by a fixed positive
constant. The left cells for different a are disjoint.
It follows that
$$
       \sum_{j=1}^L\mathbb E I_{n+j}^2
                     =\mathbb E (S_{n+L}-S_n)^2\gg 1/\sqrt n
$$
by martingale orthogonality. This proves $\beta>0$ by (3).

## 5. Moments and almost sure growth

On a fixed dyadic J, after its depth the slopes form a
martingale with deterministic starting value. Consequently
(3) gives
$$
            N^{-1/2}\mathbb E_J S_N^2\longrightarrow 2\beta V.
                                                                    \tag{10}
$$
On all ordinary phase intervals in the physical coordinate
the corresponding normalized integral has the same limit
per unit length, by approximating from both sides with finite
unions of dyadic cells and using positivity. The convergence
also holds against bounded continuous weights.

The sum of squared increments $A_N$ from the depth of J
through N has $\mathbb E_J A_N^2\ll N$, uniformly in J.
Indeed the expectation of $I_{k+1}^2 I_{l+1}^2$ for $k<l$
is bounded by $O((1+k-j)^{-1/2}(1+l-k)^{-1/2})$ with j
the depth of J, using (4) first conditional on $a_k$
and then on J. On the diagonal use boundedness of the
increments. Summing proves the estimate.

This gives $\limsup_N \mathbb E_J S_N^4/N\ll1$ with a
constant independent of J. For example let X be the
martingale after subtracting its starting slope on J.
Its increments are conditionally symmetric. Expanding
the fourth power and taking conditional expectations gives
$$
       \mathbb E_J X_N^4
            \le 6\mathbb E_J[(\max_{k\le N}|X_k|^2)A_N]
                         +\mathbb E_J A_N^2.
$$
Cauchy–Schwarz and Doob's fourth-moment maximal inequality
bound the first term by
$O((\mathbb E_J X_N^4)^{1/2}(\mathbb E_J A_N^2)^{1/2})$.
This gives the claim, since the fixed starting slope is
negligible in the limit.

By interpolation in (10) we obtain
$\liminf_N N^{-1/4}\mathbb E_J|S_N|\gg_F 1$.
Since $\mathbb E_J S_N$ is fixed, each sign has a positive
lower bound on this scale separately. Subtract the
contribution from $|S_N|\le c N^{1/4}$ with c sufficiently
small depending only on F, then apply Cauchy–Schwarz.
Both signs have probability bounded below of exceeding
this threshold in magnitude, uniformly in J in the lower
limit. For each sign the event of infinitely many such
exceedances therefore has positive probability bounded
below on every dyadic J. By dyadic differentiation that
probability is one. Conversely the second-moment maximal
inequality applied on the full interval through $2^j$
gives a summable bound at thresholds $2^{j(1/4+\epsilon)}$.
This proves both parts of (2) for the physical slopes.

## 6. Passing to phase and Fourier frequencies

We spell out the comparison of slopes used here. For a
function with second differences bounded by a constant times
the displacement, any two secants with comparable lengths and
distance at most a constant times the larger length have
slopes differing by $O(1)$. Interpolate linearly on one
interval containing both. The midpoint argument in
[ZYGMUND](ZYGMUND.md) gives a uniform error at most a constant
times its length. This proves the comparison.

Write $u=\log_2(3x)$ for $1\le x<2$. On the physical cell
$[v,w]$ at depth N the slope of Q equals
$$
        P(\log_2(3w))+
          \frac{v}{w-v}\left[P(\log_2(3w))-P(\log_2(3v))\right].
$$
The factor $v\log_2(w/v)/(w-v)$ is
$1/\ln2+O(2^{-N})$. The phase secant slope is $O(1+N)$
by [ZYGMUND §3](ZYGMUND.md). By the secant comparison
for P we obtain
$$
             S_N(x)=D_N(u)/\ln2+O(1) .
$$
This completes (2). Equation (10) and its weighted version
with $du=dx/(x\ln2)$ show that
$$
  N^{-1/2}\int_U D_N(u)^2\,du
               \longrightarrow 2\beta(\ln2)^2 V\,|U|             \tag{11}
$$
on each phase arc U. A fixed arc can be split at the period
endpoint.

Finally take a smooth compactly supported real frequency
cutoff $\chi$ equal to one on $[-1,1]$, zero outside
$[-2,2]$. Apply the multiplier $\chi(2^{-N}m)$ to $P'$.
The result differs from $D_N$ by $O(1)$ uniformly.
Indeed it is a convolution against the periodization of
a Schwartz kernel at scale $h=2^{-N}$, of integral one.
In the convolution at u subtract the affine function of
slope $D_N(u)$ passing through $(u,P(u))$, working with
periodic lifts on the line. On $|v-u|\le 2^j h$ the
error of this affine approximation is $O((1+j)2^j h)$
for $j\ge0$, by comparing secants at successively doubled
scales and using the midpoint interpolation estimate.
Integrate against the derivative of the rescaled kernel.
The resulting dyadic series is bounded by rapid decay.

Removing the smooth cutoff in favor of $|m|\le2^N$ costs
$O(1)$ in $L^2$ norm. In fact by Parseval and (1) of
[ZYGMUND](ZYGMUND.md) with displacement $2^{-N-3}$,
$$
             \sum_{2^N<|m|\le2^{N+1}} m^2|\widehat P(m)|^2
                                      \ll1 ,
$$
since the second-difference multiplier is bounded away
from zero on this band. Thus the sharp Fourier derivative
has the same limit in (11) by Cauchy–Schwarz. On the whole
period use Parseval once more to get (1).

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/DERIVATIVE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/CRITICAL.md
