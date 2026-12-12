# Interval moments of the ordinary correction laws

**PROPOSED written results.** For the shortcut Collatz map
$T(2u)=u$, $T(2u+1)=3u+2$, use $q_t(x)$ odd departures in t
steps and $R(t,k)=2^t3^{-k}$. The correction variable U is
the product of $3v/(3v+1)$ over odd departures v on the path
under consideration. Thus $x=U R(t,k)y$ on a path ending at y
at the specified clocks. All paths we use here are simple,
so $c_*\le U\le1$ for an absolute $c_*>0$ by the argument in
[ONE_GRADE §1](ONE_GRADE.md). Write $\nu=\tfrac12\log(4/3)$.
Logs without subscripts are natural.

The following measures are on $[c_*,1]$. In each case use
unnormalized reciprocal weights.

* For **one nonperiodic positive target y**, take the starts
  ever reaching y, stopping at the visit. Write $\sigma_y$ for
  the limiting law of U, with weight $\nu/(x\log X)$ on
  $x\le X$. The total mass is $\nu$ times the logarithmic
  hitting density.
* For **all escaping starts**, use the product over the entire
  trajectory. Let $\sigma_C$ be the same limit restricted to
  an escaping component C, where components are defined by
  intersection of forward orbits. These are the measures in
  [CORRECTION](../bit/CORRECTION.md). We allow any union of
  such components.
* At a **fixed pair of clocks** t,k and **any target y**, let
  $\sigma_{t,k;y}$ be the sum of weights $\sqrt{1+t}/x$ at U
  over starts first hitting y in t steps with k odd departures.
  We require $0\le k\le\beta't$ for some fixed
  $1/2<\beta'<\alpha=\log_3 2$. This includes periodic targets.

For a measure $\mu$ let $M_p(\mu,\delta)$ be the supremum
of the $\ell^p$ norm of $(\mu(I))_I$ over disjoint intervals of
length $\delta$. For $p=\infty$ this is just the supremum of
one interval mass. Write $\theta=1-1/p$, $L=\log(2/\delta)$,
and take $0<\delta\le1$.

## Results

Choose $0<\eta<1-H_2(\alpha)=0.05004\ldots$ with binary entropy
in bits. For $1\le p\le\infty$ we have
$$
 \boxed{\displaystyle
  M_p(\mu,\delta)\ll_p
    \begin{cases}
     (\delta\sqrt L)^\theta &\theta<\eta,\\
     \delta^\eta L^{1+\theta/2} &\theta=\eta,\\
     \delta^\eta &\theta>\eta .
    \end{cases}}                                                 \tag{1}
$$
One may use for the left hand side **any** of
$$
  M_p(\sigma_y,\delta),\qquad
  \sum_C M_p(\sigma_C,\delta),\qquad
  M_p(\sigma_{t,k;y},\delta).
$$
For the finite version impose $\delta\ge e^{-ct}$ for a
sufficiently small $c>0$. The constants are uniform over the
targets and clocks, with possible dependence on $\eta,\beta'$.
In particular we have
$$
       \sum_C\sup_u\sigma_C([u,u+\delta])\ll\delta^\eta .         \tag{2}
$$
For these upper bounds we use the one-trit comparison
[TAO (1)](../harmonic/TAO.md), hence Tao's Proposition 7.3.
With the additional hypotheses of [FLOOR §1](../slopes/FLOOR.md),
one may use $\eta=0.06500$ if its slope can be chosen above
$\beta'$ in the finite-clock case. No slope requirement is
needed for this improvement on the limiting measures.

Thus whenever such a limiting law has positive mass, its
Rényi dimensions equal one throughout $0\le p<1/(1-\eta)$.
For a sharp logarithmic statement, assume also
[PR 229, SHARP (1), upper bound](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SHARP.md),
with the inputs there. Normalize any of these fixed positive
limiting measures to a probability. On a regular mesh of
intervals of length $\delta$ its Rényi entropy satisfies
$$
      H_p=\log(1/\delta)-\tfrac12\log\log(2/\delta)+O_p(1),
              \qquad 0\le p<1/(1-\eta).                          \tag{3}
$$
In fact for $p>1$ the first line of (1) on that mesh bounds
$\sum_I\mu(I)^p$ by a constant times
$(\delta\sqrt L)^{p-1}$. This gives the lower bound for
$H_p=(1-p)^{-1}\log\sum_I\mu(I)^p$. Monotonicity gives the
same lower bound below p, including Shannon entropy at one.
Without the extra input the ambient interval gives
$H_0\le\log(1/\delta)+O(1)$, proving the dimension statement.
For (3) the cited cover bounds the number of occupied cells
by $O(1/(\delta\sqrt L))$ on every such mesh. Apply it to
$1-U$ with stopping set $\{y\}$ or the empty set on escape,
and use $H_p\le H_0$. The bounded error after normalization
may depend on the fixed law.

These are uniform moment estimates over the **whole measure**.
Almost-everywhere dimension one by itself would allow a
smaller Rényi dimension above order one. Compare
[PR 222, ordinary fibre](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)
and [PR 230, exact Hausdorff gauge](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/EXACT.md).
We do not resolve the existence of any escaping trajectory.

## 1. How the real displacement is distributed on strict cells

Keep the slope $\beta$ and cells $A_z(m,h)$ of
[INTERVALS §1](INTERVALS.md). Set
$$
 B_{m,h}^z=\frac1{R(m,h)}\sum_{w\in A_z(m,h)}
                     \delta_{z-w/R(m,h)} .
$$
These are measures on $[0,C_\beta]$, uniformly in z.
Here $\delta_v$ means a point mass. Write $a_m(h)$ for the
total mass, suppressing z. We need the bound for every $N>0$
$$
     a_m(h)\ll_N\frac1{\sqrt{1+m}}
          \left(1+\frac{|h-m/2|}{\sqrt{1+m}}\right)^{-N}.         \tag{4}
$$
Indeed [INTERVALS (4)](INTERVALS.md) majorizes the row by
a binomial and positive shifts of binomials of remaining
length $m-j-1$, with total input per j
$O_A((1+j)^{-A})$ for every A. For $j\le m/2$ the
grade-center displacement of a packet is at most $j+1$.
Apply a Gaussian binomial upper bound and spend a factor
$O_N((1+j)^N)$ to restore the original center in (4).
For $j>m/2$ bound by the total input, taking A large.

The sum over h of $B_{m,h}^z$ has a weak limit $\Lambda_z$
of bounded mass. To see this, use a fixed Lipschitz test.
In prepending one step, the normalized count gives the two
binomial terms plus the signed trit correction in (3) of
INTERVALS, integrated by partial summation. Shifting the
displacement by $1/(2R)$ at the odd predecessor has
exponentially small total cost by (4) and $R\ge e^{\gamma m}$.
Any term dropped for failing the new full-length strict
condition has old $h\ge\beta m-1$, thus summable cost by (4).
The paired binomial terms sum to the old row. The resulting
summable increments, positivity and compact support give
the asserted limit.

For any $1\le p<\infty$ and $0<r\le1$,
$$
 \begin{split}
 M_p(\Lambda_z,r)&\ll_p
               \big(r\sqrt{\log(2/r)}\big)^\theta,\\
 \sqrt{1+m}\,M_p(B_{m,h}^z,r)&\ll_p
               \big(r\sqrt{\log(2/r)}\big)^\theta
       \qquad(r\ge e^{-c_1m}).                                    \tag{5}
 \end{split}
$$
The bound also holds in the first line for the sum over h of
the finite measures when $r\ge e^{-c_1m}$. For infinity norm
replace $r\sqrt{\log(2/r)}$ by $r\log(2/r)$.

Here is the source of the square root. Set
$j_0=\lceil C\log(2/r)\rceil$ as in INTERVALS (5), and
let J range over disjoint r-intervals. On the row at $j_0$
each grade h has at most $O(r)$ mass on a single J by
integer counting. The sum over J is at most $a_{j_0}(h)$.
By interpolation and (4),
$$
 \begin{split}
 \sum_h\left(\sum_J B_{j_0,h}^z(J)^p\right)^{1/p}
 &\ll_p r^\theta\sum_h a_{j_0}(h)^{1/p}\\
 &\ll_p r^\theta(1+j_0)^{\theta/2}.
 \end{split}                                                      \tag{6}
$$
In the last inequality sum (4) with $N>p$. For infinity
norm use all $j_0+1$ grades.

For each J propagate the upper recurrence in INTERVALS (4)
from $j_0$ to $m\ge2j_0$. In the sum over final grades,
the initial packets have their original total weights.
For a single final grade times $\sqrt{1+m}$ each initial
packet has multiplier $O(1)$ by binomial smoothing. In either
case the remaining error per J is $O(r)$ by the error
estimate in INTERVALS (5), using its bound on the error part
alone. This error has $\ell^p$ norm $O(r^\theta)$ because
only $O(1/r)$ disjoint intervals can meet the support.
This proves the finite bounds with $c_1$ sufficiently small,
adjusting constants for bounded m. For the limiting measure
use open intervals and weak convergence, then include endpoints
by the resulting singleton bound. This proves (5).

## 2. Splitting at a record

Use first a nonperiodic fixed target y. Cut as in INTERVALS §2.
Let $\mathcal R$ be all z reaching y by a segment with
$q_i(z)\ge\beta i$ through its length $r_z$, allowing $z=y$.
Write $v_z$ for the product U on this last segment. Every
x reaching y is in the strict cone at exactly this z at its
cut date m. Conversely **every** strict cell at z contributes.
Concatenation keeps the first maximum at m, and an earlier
visit to y is impossible by nonperiodicity. For escape use the
same rule with the maximum over all times. It exists since
$q_i(x)\ge\alpha i-O_x(1)$ by [CURRENT §4](../harmonic/CURRENT.md).
Now $\mathcal R$ consists of all escaping z in the chosen set of
components with the inequality at every date, and $v_z$ uses the
infinite product. Again the concatenation is exact. The number
of roots in $[Z,2Z)$ is $O(Z^{1-\eta})$ in both cases, by the
last paragraph of INTERVALS §2 and its long-path case for escape.

At displacement $b=z-x/R(m,h)$ put $u=1-b/z$.
Then $U(x)=v_z u$ and $u\in[c_*,1]$. For either limiting law
defined at the start of this note the formula is
$$
             \mu(f)=
       \sum_{z\in\mathcal R}\frac1z
             \int \frac{f(v_z u)}u\,d\Lambda_z(b).                 \tag{7}
$$
To prove it, take continuous f. At fixed z the whole reciprocal
row of f on the strict cells at m converges to the displayed
summand by the limit defining $\Lambda_z$. The row has cost
$O_f(1/z)$ by (4). For the cutoff $x\le X$, the possible m are
$O(1+\log X)$ since $x\ge c_*ze^{\gamma m}$. Up to negligible
cost after division by $\log X$, retain the whole rows
$m\le(\log X)/\nu$ and discard the others. Indeed for fixed z
and any $\epsilon>0$, outside an $\epsilon\log X$ strip
around that boundary, the wrong cutoff requires
$|h-m/2|\gg_\epsilon\log X$ by
$\log x=\log(zu)+\nu m-(h-m/2)\log3$. Its cost is negligible
by (4) on the $O(1+\log X)$ relevant rows. The strip itself
costs $O_f(\epsilon\log X/z+1/z)$. This proves the limit for
each z, and the summable majorant $O_f(1/z)$ removes the
truncation in z. This also identifies the escape measures in
CORRECTION. For y equal to 4 the limit in (7) coincides with
$\sigma$ in ONE_GRADE. For example apply (4) of ONE_GRADE
summed over all h at a fixed time t and then pass to the limit.
The binomial factors sum to one and the truncated signed series
converges by the same octave estimate with multiplier one.
Using (4) above instead on the strict rows, each z contributes
its row at $m=t-r_z$ once $t\ge r_z$. This gives (7) again.

## 3. Interval moments after summing over roots

An interval of length $\delta$ pulls back in (7) to a displacement
interval of length $\delta z/v_z\asymp\delta z$. Apply (5)
to all the disjoint intervals for one root, using the bounded
mass if $\delta z\ge1$. Up to fixed factors the cost in
$\ell^p$ on $[Z,2Z)$ is bounded by
$$
       Z^{-\eta}\min\left(1,
        \big(\delta Z\sqrt{\log(2+1/(\delta Z))}\big)^\theta
                           \right).                               \tag{8}
$$
For $p=\infty$ use the full logarithm. Sum over dyadic Z to
obtain (1), including the separate choices of interval families
in different escape components. For the finite-clock bound the
cut at z may involve only a subset of a strict cell because
an earlier visit to a periodic target is forbidden. The upper
bound still applies, by positivity. For each z the grade is
fixed and $m\ge(1-\beta'/\beta)t$ as in INTERVALS §2,
so the single-grade line of (5) supplies the same (8).
Choosing c small in terms of $c_1,\beta,\beta'$ permits all
the pulled-back lengths. This finishes the proof.
