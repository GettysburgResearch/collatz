# A fixed count phase and a band of launch phases

**Explore · PROPOSED.** This extends [Arcs](../counts/Arcs.md)
in a different observable. The count phase can be fixed arbitrarily
in advance. The extra real parameter twists the launch by its
logarithm. The lower bound on an open interval below is elementary.
The stronger conclusions about measurable sets, including the
converse, use the written trit estimate (12) of
[Binary](../counts/Binary.md), hence are **SOURCE-QUALIFIED**.
The needed upper bound is **OPEN**.

## 1. One finite statistic

Use the positive shortcut $T(2u)=u,T(2u+1)=3u+2$ and let $Q_t(x)$
count odd departures before date $t$. Fix $r\in\{0,1\}$ and
$|z|=1$. The data at sample $m$ are the complex numbers
$$
 F_m(1+i\tau)=
 \sum_{x=1}^{2^{2m+r}} \chi(x)x^{-1-i\tau}
                     z^{Q_{2m+r}(x)-m},
 \qquad \chi(x)=3\mathbf1_{x\equiv2\pmod3}-1 .
$$
Write $F_m(s)$ for the same sum with $x^{-s}$.
Take a bounded interval $I$ of positive length, finite $R>0$
and positive integer $K$ strictly smaller than the order of $z$
(infinite order is allowed). Set
$$
 e_N(I,K,R)=\int_I \min_{|w_1|,\ldots,|w_K|\le R}
      \frac1N\sum_{m<N}\min_{1\le j\le K}
                    |F_m(1+i\tau)-w_j|^2\,d\tau.               \tag{A1}
$$
The centers can change with both $N$ and $\tau$.
Indices start at zero. The integrand is continuous by compactness.

* **Elementary implication.** Any failure of positive Collatz
  forces $\liminf_N e_N(I,K,R)>0$. With $K=1$ the radius bound
  can be removed even here.
* **Using (12).** The lower bound still holds with the radius
  bound removed, and for every bounded measurable $I$ of positive
  measure. Under convergence $F_m$ converges locally uniformly
  on $\Re s\ge1$ and the unrestricted errors tend to zero.
* **Using (12), infinite order.** Under failure, for almost every
  $\tau$ the limit set of the sequence $F_m(1+i\tau)$ supports a
  nonatomic probability measure. In fact along some deterministic
  sequence $N_j\to\infty$ the empirical laws of the first $N_j$
  samples converge, and the nonatomic part of the limit has mass
  at least
  $$
            v=2\log 2/\log(10/3)-1>0.15 .
  $$
  The sequence of horizons works simultaneously for almost all
  $\tau$. One may choose it inside any prescribed unbounded
  sequence of horizons. The exceptional set can depend on this
  choice and on $z,r$.

In particular $z=-1,K=1$ gives a variance test on any open band.
No chosen $\tau$, including zero, is guaranteed to avoid all
exceptional sets. This does not prove that a single unmodified
sum of Arcs at a prescribed angle has an interval of limit values.

## 2. A positive fraction of separated dates

Assume there is a least failed launch $M$. All its states are at
least 3. Thus
$$
  2^t\le M(10/3)^{Q_t(M)},\qquad
  a_m=Q_{2m+r}(M)-m\ge vm-O_M(1).
$$
The increments of $a_m$ belong to $\{-1,0,1\}$. For every integer
$n\ge2$ let $m_n$ be the first sample with $a_{m_n}=n$.
These exist, are increasing, and at least $vN-O_M(1)$ of them
are smaller than $N$.

All $x<M$ reach the pair $1,2$, so after finitely many samples
their individual exponents $Q_{2m+r}(x)-m$ are constant.
Discard finitely many $n$ so that these terms, as well as the term
at $M$, occur in every selected sum and the smaller terms have
stabilized. In each block of $K+1$ consecutive selected samples,
each difference
$$
              D(s)=F_{m_i}(s)-F_{m_j}(s),\qquad i\ne j,
$$
has first Dirichlet coefficient at $M$, of modulus at least
$\delta=\min_{1\le h\le K}|1-z^h|>0$. Every coefficient is at
most four in modulus.

## 3. Products on a half disk

Here is the elementary lower bound. Write $P$ for the product of
all unordered pair differences of a block, with
$L=\binom{K+1}{2}$ factors. Uniformly over the blocks,
$$
                         \int_I |P(1+i\tau)|^{2/L}\,d\tau\ge c>0 .
                                                                    \tag{A2}
$$
We give the argument since the degrees in the exponentials are
unbounded, and a pointwise estimate at one $\tau$ is unavailable.

If (A2) failed, pass to a sequence with integral tending to zero.
By diagonal extraction the coefficients of each factor converge
coordinatewise. Since $\sum x^{-\sigma}$ converges for
$\sigma>1$, the factors and their products converge locally
uniformly on $\Re s>1$. Every limiting factor is nonzero as a
function. For large real $\sigma$, after multiplication by
$M^\sigma$ the tail beyond $M$ tends to zero, while the leading
coefficient has modulus at least $\delta$. The limiting product
therefore cannot vanish throughout any open half disk.

Take a half disk in $\Re s>1$ whose diameter on the boundary
line lies inside $I$ in the $\tau$ coordinate. The factors on
the semicircle are bounded by $4/(\Re s-1)$ by integral
comparison, since $M\ge3$. Multiplication of the product by
$[(s-b)(s-c)]^L$, with $b,c$ the diameter endpoints, bounds it
uniformly there. Indeed on the semicircle
$|(s-b)(s-c)|=|b-c|(\Re s-1)$.
Call the resulting function $G$. The integral of $|G|^{2/L}$
on the diameter still tends to zero. At each fixed interior
point the subharmonic majorization of
$\log(|G|^{2/L}+\epsilon)$ by boundary harmonic measure, then
Jensen on the diameter, gives $G\to0$. Here $\epsilon\downarrow0$
can be taken along the sequence. The harmonic measure has positive
mass and bounded density on the diameter. For instance, after
rotation and rescaling to the upper half unit disk the map
$u\mapsto((1+u)/(1-u))^2$ sends it to the upper half-plane.
Pulling back the Poisson kernel gives the stated density bound,
including at the endpoints. This forces the limiting product
to vanish on the half disk, a contradiction.

At each $\tau$ put $E$ equal to the sum of squared errors to
the nearest of the $K$ centers on this block. Two samples have
the same nearest center, hence at least one difference has
modulus at most $2\sqrt E$. Every difference is bounded by
$2(R+\sqrt E)$. Thus
$$
       |P|^{2/L}\le C_{K,R}(E^{1/L}+E).
$$
By (A2) and Hölder, $\int_I E$ is bounded below independently of
the block and centers. Equivalently one may minimize over the
compact set of centers separately on each block before integrating.
Summing over the disjoint blocks proves the first assertion.
For $K=1$ only the bound $2\sqrt E$ is used.

## 4. Boundary compactness

The sole estimate imported from Binary is
$$
 \sup_t\sum_k\left|\sum_{X<x\le2^t,\ Q_t(x)=k}\chi(x)/x\right|
                        \ll_A (\log X)^{-A}\qquad(X\ge 2).       \tag{A3}
$$
It uses [PR 237, Progressions (1)][progressions]. For any interval
of launches in $(U,2U]$, the twisted sum with
$z^{Q_t(x)-\lfloor t/2\rfloor}$ satisfies the same bound with
$X=U$, up to a factor two, by differencing the two tails.
Partial summation against $x^{1-s}$ on the octave costs
$O(1+|s-1|)$ uniformly on $\Re s\ge1$. Summing the octaves,
with $A$ increased, proves the locally uniform tail bound there.
Any coordinatewise limit of the coefficient vectors now gives a
continuous function on this closed half-plane, holomorphic inside.
The convergence is locally uniform up to the line. This proves
the successful case of §1 and removes the radius restriction on
bounded sets of $\tau$.

Two different limits of coefficient vectors give functions
differing almost everywhere on the line. The first differing
coefficient rules out identity on the open half-plane. For
boundary uniqueness, if the difference vanished on a set of
positive measure, take a half disk whose diameter includes such
a set. Apply the same log inequality as in §3, splitting the
boundary at this set. The function is bounded on the closed
half disk and the zero set has positive harmonic measure, forcing
vanishing throughout. With this compactness the proof of (A2)
extends directly to measurable $I$ of positive measure. A limiting
product would have boundary values zero almost everywhere there.

## 5. Mass of the nonatomic part

Let $X$ be the compact metrizable closure in the countable
product of disks of radius two of the coefficient vectors of
the $F_m$. Evaluation at $1+i\tau$ is continuous on $X$ by §4,
jointly with $\tau$ in a bounded interval. Form probability
measures on $X$ by averaging over $m<N$, and subprobability
measures using just the selected samples $m_n<N$ with the same
denominator $N$. Along a common subsequence they have weak limits
$\mu$ and $\gamma$, where $\mu\ge\gamma$ and $\gamma(X)\ge v$.

For $z$ of infinite order, the projection of $\gamma$ to the
coefficient at $M$ is $\gamma(X)$ times uniform angular measure
on the circle of radius $|\chi(M)|$. This follows by summing
each nonconstant Fourier mode of $z^n$ as a geometric series.
Thus $\gamma$ has no atoms. For $\gamma\times\gamma$ almost
every pair the vectors differ. By boundary uniqueness and
Fubini, for almost every $\tau$ their evaluations differ for
$\gamma\times\gamma$ almost every pair. This says exactly that
the push-forward of $\gamma$ has no atoms. The push-forward of
$\mu$ dominates it and is the asserted empirical limit. Its
support lies in the limit set of the sequence, since finitely
many initial points have asymptotically zero mass.

The first-passage selection is a proof device only. The full
test (A1) requires neither a failed launch nor an orbit-dependent
selection. Finding a vanishing subsequence of these errors
remains the missing direction.

[progressions]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
