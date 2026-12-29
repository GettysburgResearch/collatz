# A failure would force intervals of limit values

**Explore · PROPOSED.** This consequence of [Binary §§1–5](Binary.md)
uses the same written progression estimate, including for the
implication from failure. It lets one replace almost everywhere
convergence by a weaker condition on **one real scalar**.

Let $Q_t(x)$ count odd departures in t steps of the positive
shortcut. For a real angle $\theta$ form the explicitly finite sums
$$
  C_t(\theta)=
    \sum_{x=1}^{2^t}\frac{3\mathbf1_{x\equiv2\bmod 3}-1}{x}
          \cos\!\left((Q_t(x)-\lfloor t/2\rfloor)\theta\right).
$$
In particular $C_t=\Re A_t$ at $z=e^{i\theta}$ with the notation
of Binary. For a fixed angle look at the set of subsequential
limits, using either all t or one parity of dates.

* If all positive inputs reach 1, each parity subsequence converges
  uniformly in the angle. There are at most two limit values.
* Otherwise there are a parity of dates, a nonempty **open arc** U
  and a number $\delta>0$ such that for almost every angle in U,
  the limit set at that parity contains a real interval of
  length at least $\delta$. The interval can depend on the angle.

Thus empty interior of the limit set for almost every angle would
suffice. Even on one parity a dichotomy of two accumulation
points against infinitely many isolated values would be too weak
a description of the failure case.

## 1. Energy at frequencies of order t

Use (12) of Binary. The sum of absolute Fourier coefficients of
$C_t$ is uniformly bounded by a constant B, also bounding all
derivatives of order j after dividing by $t^j$, for $t\ge1$.
The first alternative follows directly by keeping finitely many
launches and then passing to the uniform limit.

Suppose failure. At all sufficiently large dates for each fixed
launch, the frequencies $Q_t(x)-\lfloor t/2\rfloor$ are bounded
if it succeeds, and at least $.13t$ eventually if it fails.
For the latter, every state along a failure is at least the
smallest failure M, giving $Q_t(x)\ge(t-\log_2 x)/\log_2(3+1/M)$.
Hence by (12) the total absolute coefficient of $A_t$ at
frequencies $\le-.12t$ tends to zero. In taking the real part,
frequencies $\ge .13t$ therefore retain half their coefficients
up to an error tending to zero in sum norm. By Parseval and
(13) of Binary, along a sequence $t\to\infty$ of one parity
$$
                 \int (C'_t(\theta)/t)^2\,\frac{d\theta}{2\pi}
                               \ge \epsilon>0.                   \tag{16}
$$

## 2. An open arc and the same angle at every date

Put $G_t=(C'_t/t)^2$. Its sum of absolute Fourier coefficients is
at most $B^2$. On a subsequence of (16) all fixed Fourier
coefficients converge, by the diagonal argument. The limiting
coefficients are absolutely summable by the bound on finite
partial sums, so they define a continuous G. Uniform boundedness
and approximation by trigonometric polynomials give
$\int G_t h\to\int Gh$ for every integrable h. Thus $G\ge0$,
and its integral is positive. Choose a nonempty open arc U and
$\eta>0$ with $G>2\eta^2$ throughout U. Along **any further
fixed subsequence**, almost every angle in U satisfies
$|C'_t(\theta)|/t\ge\eta$ infinitely often. Otherwise integrate
on a positive-measure set of eventual failure of this inequality,
using boundedness and the upper Fatou inequality.

For each angle let K be its compact nonempty limit set for C
along the selected parity. The map $\theta\mapsto K(\theta)$
is measurable in Hausdorff distance. Indeed for any rational y
its distance to the set equals $\liminf_t|C_t(\theta)-y|$
along that parity. Distances on a countable dense set determine
the Hausdorff metric on compact subsets of a bounded interval.

For each fixed h,
$$
    \operatorname{dist}\big(C_t(\theta+h/t),K(\theta)\big)
                                    \to0\quad\text{in measure}.   \tag{17}
$$
For the distance to $K(\theta+h/t)$ this follows by translation
invariance, since at each angle a bounded sequence approaches
its own limit set in distance. The Hausdorff distance between
$K(\theta+h/t)$ and $K(\theta)$ tends to zero in measure by
Lusin's theorem. Indeed on a compact set of arbitrarily large
measure K is uniformly continuous. Use the set and its translate.

Choose a further subsequence on which (17) holds almost everywhere
for all rational h simultaneously. For almost every angle in U
we can now take a sequence of dates on which the derivative
bound from below holds at that angle. The functions
$h\mapsto C_t(\theta+h/t)$ have their first two derivatives
bounded by B. A further subsequence converges in $C^1$ on
$[-1,1]$ to a function H with $|H'(0)|\ge\eta$. Its derivative
is B-Lipschitz. By (17) and closedness, its entire image on
$[-1,1]$ lies in $K(\theta)$, first for rational h and then
by continuity. On $[0,\min(1,\eta/(2B))]$ it is monotone
with slope of magnitude at least $\eta/2$. This proves the
claim with $\delta=(\eta/2)\min(1,\eta/(2B))$.

## 3. An obstruction to a shortcut in this argument

This does not prove any control of limit sets. In particular
each individual Fourier coefficient can converge, the sum of
absolute coefficients can be bounded by one, and (16) can
still hold. The elementary model $\cos(t\theta)$ has those
properties. Ruling out the interval phenomenon must use more
of the arithmetic of the parity permutation.
