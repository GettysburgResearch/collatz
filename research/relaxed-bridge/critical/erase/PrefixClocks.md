# An almost sure first-visit central limit law on nested prefixes

**Explore · PROPOSED, source-qualified.** This strengthens
[Prefixes](Prefixes.md) from labels to clocks. We use its
notation and the same [Angular][angular] and [Renewal][renew]
inputs. We detail the changes to their estimates. To identify
the ordinary first-visit Gaussian at the end we also use
[Routes §3](Routes.md), with its stated inputs.

## 1. One expansion, all targets

Use $T(2x)=x$, $T(2x+1)=3x+2$, $Q_t$ the count of odd
departures, and $\tau_y$ the first visit time to $y$.
Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $a=2-\gamma$,
and $p_y$ for the natural density of eventual visits to $y$.

For Lebesgue almost every $u\in[1,2)$ the following holds
for every positive integer $y$. Follow ordinary trajectories
from the nested prefixes $X_n=\lfloor2^n u\rfloor$. Put
$t_n=\tau_y(X_n)$ and on hits $q_n=Q_{t_n}(X_n)$. Then
as finite measures on $\mathbb R^2$,
$$
 \boxed{\quad
 \frac1L\sum_{\substack{1\le n\le L\\t_n<\infty}}
     \delta_{\left((t_n-n/\mu)/\sqrt n,\,
                    (q_n-n/a)/\sqrt n\right)}
        \ \Longrightarrow\
       p_y\operatorname{Law}(\gamma W,W),\qquad
            W\sim\mathcal N(0,1/(4\mu^3)).
       \quad}                                                     \tag{1}
$$
For instance the proportion with $t_n\le 5n$ tends almost
surely to $p_y$. The same is true at any fixed larger-than-mean
linear deadline. For target one, an almost sure limiting
fraction of one at $5n$ is equivalent to ordinary convergence
of every positive integer by the positivity result in
[Copies §2](Copies.md). No such limiting value is assumed.

## 2. Truncation that controls the twist

All logarithms below are binary. We first restrict to some
hits with a deterministic time bound. Use a fixed large
integer $K>\log y+2$. For $z\in[2^b,2^{b+1})$ with $b\ge K$,
put $r_b=\lfloor b/16\rfloor$. Kill at $z$ if
$$
           Q_{r_b}(z)>.55 r_b .
$$
Stop on either being killed or first reaching $y$, with $y$
itself never killed. Call a visit with no earlier kill
retained. For any real $\lambda$ use the function
$$
 f_\lambda(x)=1_{\{\text{retained visit}\}}\,
                           e(\lambda Q_{\tau_y(x)}(x)),\qquad
                          e(t)=\exp(2\pi i t)
$$
defined as zero without a retained visit. Let $f_\circ$ denote
the retained indicator ($\lambda=0$), distinct from the full
visit indicator. Above the target, except at killed states,
$$
       f_\lambda(x)=e(\lambda (x\bmod 2)) f_\lambda(Tx).          \tag{2}
$$

Every retained visit from $x$ takes $O_{K,y}(1+\log x)$
steps. In fact, on a nonkilled large start of bit scale $b$,
$T^{r_b}z$ has log size at most
$$
         b+1-(1-.55\gamma)r_b+O(1).
$$
Here the additive correction is bounded by $3^{Q_{r_b}}$
and the linear term is larger by an exponential factor.
For $K$ sufficiently large we can thus run successive
nonkilled blocks with geometrically decreasing bit scales
until entering the fixed finite range below $2^K$. If
a hit occurs earlier the time bound already holds. From
that range the maximum remaining first-visit time on hits
is finite. Consequently on an octave of index $b$,
$$
       |f_\lambda-f_\circ|\ll_{K,y}(1+b)|\lambda| .              \tag{3}
$$

### Cost of truncation

Write $\mathbb P_n$ for uniform input on the integer $n$-octave.
We claim
$$
 \lim_{K\to\infty}\limsup_n
       \mathbb P_n(\text{visit but not retained})=0.             \tag{4}
$$
It suffices to start uniformly on $[0,2^{n+1})$ at cost a
factor two in exceptional probabilities. We use the block
comparison of Renewal §2, with notation as there. The
current law is $x=3^b U+c$, $U$ uniform on $[0,V)$,
$0\le c<3^b$. Write $w=\log V+\gamma b$, $b\le w^{1/6}$.
Run $l=\lfloor w/3\rfloor$ steps until $w$ drops below a
fixed large $B$. Use the sampler with low-trit exponent
$\lfloor l^{1/10}\rfloor$. For large $w$ the hypotheses hold
and central counts give
$$
       w'=w-l+\gamma q+O(2^{-c_1 w}),
           \qquad .85w<w'<.99w,\qquad b'\le(w')^{1/6}
$$
for the new exponent $b'$. All substitution and count errors
are $O_P(w^{-P})$ for every $P$.

On the actual trajectory for a block with that input law the
probability of a killing test firing at any position before
$l$ is exponentially small in $w$. Indeed, except for an
exponentially small fraction we have $x\ge2^{.9w}$, and
all inputs at the tested dates have log sizes between
$.5w$ and $1.5w$ by the one-step bounds. Every corresponding
test then uses only the first $\lfloor w/2\rfloor$ parities.
These have bounded density relative to a fair period by the
odd stride and the length of $V$. Take a union over possible
dates and integer bit scales and use the binomial tail.
The extra tested letters past the block end need no retention.

As in Renewal §3.1, charge the current error and then test
all later blocks **without** conditioning on avoidance in
the current block. Their event depends only on the endpoint,
count and updated parameters. Iteration of the comparison
bounds the probability of any such error or of missing the
range below $2^B$ by the terminal block date by $O_P(B^{-P})$
after increasing input exponents. This uses geometric shrinkage
on central counts and the final model endpoint bound. For
fixed $B$, the finite paths to $y$ from all starts below
$2^B$ that visit $y$ have a finite maximum. Take $K$ large
enough to avoid killing on these paths. Then take $B$ arbitrarily
large in the resulting upper bound. This proves (4).

## 3. Angular estimates with exceptional states and grade phases

Keep $K,y$ fixed. On $N\le n<2N$ use $\lambda=t/\sqrt N$
for one fixed real $t$. Set
$$
   F_n^\lambda(v)=f_\lambda(\lfloor2^{n+v}\rfloor),
          \qquad 0\le v<1 .
$$
We will subtract the circle mean separately. We verify the
changes needed to the estimates used in Prefixes §2.

### Joining estimates and the top bands

For magnitudes in a fixed constant enlargement of the
$m$-octave, except for normalized mass $O(2^{-c m})$,
no killing test fires during the first $\lceil m/2\rceil$
dates. The proof is the same parity bound as in §2.
The tested states have log sizes between $.4m$ and $1.6m$
for large $m$, and the tests fit in the first $.7m$ parity
digits. This applies also to starts drawn with bounded
density on such an enlargement.

Thus the estimate (7) of Angular still holds for the band
$G_m^\lambda$ formed there using $f_\lambda$ and the same
stopping weight. Here and below, for complex functions
take Hermitian inner products.

Indeed the local lists in Angular §§1–2 use starts near
the $s_m-1$ octave, $s_m=m+m^\delta$, with
$2^{O(m^\delta)}$ offsets. Their horizons are at most
$m/3+O(m^{3/4}+m^\delta)$, and no earlier target is
possible. Under the physical integral, for both factors,
discard any list containing a firing test. For each fixed
offset the distribution on its lattice of block anchors
costs at most a factor $2^{O(m^\delta)}$ over the uniform
integer estimate, since the physical variable and its fixed
rotation have bounded relative density and block size
$2^{O(m^\delta)}$. The extra union and even that density
loss leave an exponentially small cost. On the other lists
a joined class has common grade and state at a common time,
so by (2) its complex label agrees throughout the class.
The zero-integral cancellation and absolute class bounds in
Angular (9) therefore apply unchanged. After bounding by the
nonnegative class estimate, restore all lists before using
the tape comparison. The same single-list argument proves
the top-frequency bound of Prefixes (5) for $F_n^\lambda$.

### The transport of a band

Write $B_m^\lambda(w)$ for the smooth physical band of
Angular §2. Its recurrence (10) now reads
$$
 B_m^\lambda(w)=
   \tfrac12 B_m^\lambda(w-1)+
   \tfrac12 e(\lambda)B_m^\lambda(w+\gamma-1)
                                  +E(w),\qquad w\ge m+2,         \tag{5}
$$
where on every unit strip of such $w$ the $L^2$ norm of $E$
is $O_P((1+w-m)^{-P})$ for every $P$, using the left
endpoint in that bound. For clarity this error is allowed
in mean square. A translated interval at a specified height
might consist mainly of exceptional states.

To justify (5), follow Angular (10) on a strip $j\le w<j+1$.
The step (2) introduces only the killing error at the input.
For the removal of the trit condition on the odd image use
the surrogate
$$
      e(\lambda Q_l(z)) f_\lambda(T^l z),
               \qquad l=\lceil(j-m+C)/8\rceil
$$
with a sufficiently large absolute $C$. This depends only
on the pair permitted by Renewal (14). All intervals after
partial summation have length $O(2^{j-m})$, so the surrogate
has enough steps for that estimate. On the short subintervals
use the same trivial bound as Angular. Both in the trit sum
and after removing the condition, the difference from the
surrogate is bounded by twice the indicator of a killing test
in the first $l$ dates. For large $j$ the inputs are above
the target throughout these steps by halving. The physical
weight has absolute value $O(2^{m-j})$ on a region of width
$O(2^{j-m})$. A given integer in it occurs for $w$ of total
length $O(2^{-m})$, also after either fixed rescaling.
Integrating these exceptional terms in $w$ therefore costs
$O(2^{-cj})$ by the whole-octave bound above. All terms are
bounded, so the cost in $L^2$ is still exponentially small.
This gives (5). The same reasoning applies with the band
kernel replaced by any fixed smooth compactly supported
averaging kernel, including one of integral one.

Stop the auxiliary walk of Angular §3 at $s_m$. The accumulated
error is $O_P(m^{-P})$ in $L^2(dv)$ as before. Indeed for each
realized drop sum at a given date the argument is $n+v$
minus that sum. Discard the pre-stopping restrictions when
bounding the absolute error on $w\ge s_m$. For each unit
strip the expected number of these translated unit intervals
meeting the strip is uniformly bounded by the walk's bounded
occupation of intervals of length two. Sum the strip norms
by Minkowski, increasing the exponent in (5).

At stopping the weight has acquired the factor $e(\lambda q)$
for the stopped count $q$. This has absolute value one,
so the remaining Gaussian and seam errors in Angular (11)
are unchanged. The stopping kernel in frequency is now
$P_D(\theta+\lambda)$ in the notation of Prefixes §2.
With the same $g_\ell^\lambda$ formed from $G_m^\lambda$
as there, we have on the annulus $I_m$, $D=n-s_m\ge2$,
$$
 \widehat F_n^\lambda(\ell)
    = P_D(\theta_\ell+\lambda)g_\ell^\lambda
            +e_{n,\ell},\qquad
 \|e_{n,\cdot}\|_{\ell^2(I_m)}
       \ll_P m^{-P}+m^{-1/4+\delta/2}D^{-1/2}\log^C(2+D).        \tag{6}
$$
For a kernel of integral one, use the bound with
$m^{-1/4+\delta/2}$ replaced by one, by boundedness.
The estimate then applies on every frequency set where the
kernel multiplier is bounded below in modulus.

### Small angular denominators

Uniformly for $m\le2N$ the estimates of Prefixes (3)–(4)
hold for $g_\ell^\lambda$, with constants allowed to depend
on $t$. The first is immediate by the joining bound above.
For the second use Angular (12) on dyadic blocks $r\le2N$
at the common reference octave $4r$. The **same** $\lambda$
is kept there. The coefficients $\beta_k$ in the quadratic
form for the Gaussian kernel acquire unit factors
$e(\pm\lambda k)$. Their zero coefficient, moduli and tails
are unchanged. In the short range the extra variation is
$$
     O(\beta_0|\lambda k|)=O_t(|k|/r)
$$
because $r\le2N$. This is the same bound used in Angular §4.
Thus comparison to the untwisted average of length
$\lfloor r^{5/8}/10\rfloor$ gives the very same polynomial
decay for a whole block.

## 4. Averaged characteristic functions

As in Prefixes fix $0<\beta\le1$, $\mathcal I=[N,(1+\beta)N)
\cap\mathbb Z$. Use the centered count by averaging
$$
         A_N(v)=\frac1N\sum_{n\in\mathcal I}
                           e(-\lambda n/a) F_n^\lambda(v).
$$
Define $K^\lambda_{N,s}(\theta)$ as in Prefixes §3 with
$P_{n-s}(\theta)$ replaced by
$e(-\lambda n/a)P_{n-s}(\theta+\lambda)$.
Poisson summation gives the main term for each summand,
for $-1/2\le\theta<1/2$,
$$
 \frac2a e\big((n-s)\theta/a-s\lambda/a\big)
              \exp\big(-c_*(n-s)(\theta+\lambda)^2\big),
             \qquad c_*=\frac{2\pi^2}{\mu a^2},
$$
with error $O(\exp(-c(n-s)))$ for large $N$. Every other
Gaussian is evaluated at distance at least $1/2-|\lambda|$
from zero. Away from zero in $\theta$ the damping still
bounds the ratio away from one. Near zero, the phase of
the ratio has the same linear term as before. We obtain
$$
  |K^\lambda_{N,s}(\theta)|\ll_t\min(1,1/(N|\theta|)).
                                                                  \tag{7}
$$
For $0\le s\le2N^{1/8}$ we also have
$$
 K^\lambda_{N,s}(\theta)=
    \frac2N\sum_{N/a\le q<(1+\beta)N/a}
       \exp(-c_*a q t^2/N)e(q\theta)+O_t(N^{-1/4}).              \tag{8}
$$
At $|\theta|\ge N^{-3/4}$ use (7) and partial summation on
the right. For smaller arguments the change from the main
term to $(2/a)e(n\theta/a)\exp(-c_*nt^2/N)$ costs
$O_t(N^{-1/4})$.

Use the integral comparison of Prefixes (8) with this smooth
weight.

Form the single $L^2$ function $G$ of Prefixes §4 from the
**untwisted** retained label $f_\circ$ using the estimates
above. Let $B_N^tG$ be the rotation sum on the right of (8)
with $e(q\theta)$ replaced by $G\circ R^q$. Then for some
$c_2>0$,
$$
     \|A_N-\widehat A_N(0)-B_N^tG\|_2^2
                  \ll_{K,y,t}(\log N)^{-3}+N^{-c_2}.            \tag{9}
$$

Here are the changes to Prefixes (9).

* Below the first retained annulus $I_{m_0}$ with
  $m_0=\lfloor\epsilon\log N\rfloor$, use a **single**
  smooth averaging kernel at scale $2^{-m_0}$ with multiplier
  bounded below for $|\ell|\le2^{m_0}$. Use the integral-one
  variant of (6) with $m=m_0$. The coefficient array replacing
  $g_\ell^\lambda$ there has bounded squared norm by Parseval
  and boundedness of the weighted stop band. The squared
  error is $O((\log N)^{-4}+N^{-1}\log^{2C}(2+N))$.
  For nonzero frequencies the model multiplier in (7) and
  the weighted rotation multiplier in (8) are
  $O_t(N^{-1+C_1\epsilon})$ by the fixed irrationality bound
  in Prefixes (6), using partial summation for the latter.
  Take $\epsilon$ sufficiently small. No quantitative mean
  for the twisted label is required.
* On the remaining annuli sum the errors in (6) and the
  top band estimates exactly as in Prefixes §4. Apply (7)
  off $|\theta_\ell|\le m^{-5/8}$ and the dyadic energy
  estimate in §3 inside it. This gives polynomially small
  squared cost for all model terms outside that frequency
  set and for all terms inside it with $m>N^{1/8}$.

* On the remaining terms (3) gives
  $$
   \sum_{m_0\le m\le N^{1/8}}\sum_{\ell\in I_m}
        |g_\ell^\lambda-g_\ell^0|^2
                  \ll_{K,y,t} N^{-1}\sum_{m\le N^{1/8}}m^2
  $$
  by the bounded band kernels and Parseval. Use (8) on
  $g_\ell^0$ with the same fixed $G$ throughout.

This proves (9). The weighted rotation sum tends almost surely
to zero by the pointwise ergodic theorem and partial summation.
Thus $A_N-\widehat A_N(0)$ tends to zero almost surely at
$N=2^j$. Its $L^2$ norm also tends to zero by the mean ergodic
theorem or dominated convergence for the squared Fourier
multipliers of $B_N^t$ applied to $G$. We can therefore replace
the circle mean by the ordinary mean for $u=2^v$ uniform on
$[1,2)$, since its density in $v$ is bounded.

## 5. From retained counts to all visits

Fix $y$. For dyadic $N$ and the above windows we now have
concentration about the ordinary mean for every integer $K$
in the construction, for every rational $\beta\in(0,1]$,
and for almost every real $t$, for almost every single $u$.
Indeed use Fubini on bounded intervals in $t$ and countable
intersections. Include $t=0$ separately.

For the full visit indicator without the twist the same
concentration follows from [Prefixes (1)](Prefixes.md)
by differences of initial averages. Subtract the untwisted
retained counts. By (4) the upper limiting empirical mass
of visits omitted tends to zero as $K\to\infty$. Their
contribution to any twisted average is bounded by this
same mass. Hence we may use all visits for the centered
count characteristic functions, with the same concentration
as for the retained visits.

By [Routes (2)](Routes.md) with one positive arm, the ordinary
grade measures centered by $n/a$ and scaled by $\sqrt n$
converge weakly to $p_y\operatorname{Law}(W)$. Their
characteristic functions converge uniformly on compact sets
by tightness. Thus replacing $\sqrt n$ by $\sqrt N$ and
taking the Riemann sum gives almost surely, for almost
every $t$ and also at zero,
$$
 \frac1N\sum_{\substack{n\in\mathcal I\\t_n<\infty}}
       e\big(t(q_n-n/a)/\sqrt N\big)
       \longrightarrow
        p_y\int_1^{1+\beta}\mathbb E e(t\sqrt s\,W)\,ds .        \tag{10}
$$
Fourier inversion against smooth compactly supported tests
gives vague convergence of these grade measures by dominated
convergence. The limit at zero gives total mass convergence,
hence weak convergence. Using all rational endpoints and
approximating continuous tests on compact sets by steps in
$s$, this also gives joint convergence with $s=n/N$ on
$[1,2)$, with limiting grade coordinate $\sqrt s\,W$ and
measure $p_y\,ds$ in $s$. Dividing by $\sqrt s$ gives the
grade law on the required scale $\sqrt n$.

On a first visit all states before the target are distinct,
so summing the logarithmic corrections as in
[Heights (2)](Heights.md) gives
$$
             t_n=n+\gamma q_n+O_y(1+\log(2+t_n)).
$$
On every bounded centered grade interval this implies
$t_n=O_y(n)$ for large $n$, so the normalized time differs
from $\gamma(q_n-n/a)/\sqrt n$ by $o(1)$. Tightness now
gives the joint law on the dyadic windows. For bounded
continuous tests fill the last partial block by rational
meshes as in Prefixes §5 and sum all previous blocks.
Intersect over the countably many $y$ to conclude (1).

[angular]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
