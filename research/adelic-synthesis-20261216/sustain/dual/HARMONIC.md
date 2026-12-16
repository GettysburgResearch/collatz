# An interval of launches, the two real translations and a common mean

**PROPOSED, conditional on (J).** For this note an orbit label is
a function $f:\mathbb N_{>0}\to[-1,1]$ satisfying $f(Tx)=f(x)$ for
the shortcut map. A typical example is membership in the set of
starts whose trajectories intersect a given trajectory, with the
two dates free to differ. The results are uniform over all orbit
labels. They do not require resolving any individual orbit.

We use the joint clock and trit estimate (J) in
[Source §1](../bridge/SOURCE.md) as an external hypothesis.
The arithmetic input is a signed estimate for **one trit**, on
intervals placed arbitrarily far from the origin. Its consequence
is an approximate harmonic equation on the real line at a
resolution determined by the **width** of the interval.

Write
$$
 \alpha=\log_2 3,\qquad \beta=\alpha-1,\qquad
 \mu=(1-\beta)/2,\qquad F(s)=f(\lfloor2^s\rfloor)\quad(s\ge0),
 \qquad
 A_\delta(s)=\frac1\delta\int_s^{s+\delta} F(v)\,dv .
$$
For $0<\delta\le1$ put $L=\log_2(2^s\delta)$ and assume L large.
Let $a/Q$ be any continued-fraction convergent of $\alpha$, with
next denominator $Q'$. There is a single number $p_f$ such that
$$
 \begin{aligned}
 A_1(s)&=p_f+O(s^{-1/2}),\\
 |A_\delta(s)-p_f|&\ll
   \frac{Q}{\sqrt L}+\frac{1}{Q'\delta}
                     +\frac{\|Q\delta\|_{\mathbb R/\mathbb Z}}{Q\delta}.
                                                               \tag{1}
 \end{aligned}
$$
In particular, taking a width exactly $1/Q$ eliminates the last
term. For general widths the right side tends to zero whenever a
convergent has $1/\delta=o(Q)$ and $Q=o(\sqrt L)$. Constants do
not depend on f. There is a second assertion even when $Q/\sqrt L$
is of constant order. For each fixed $C>0$, if $0\le f\le1$, then
$$
 Q\le C\sqrt L,\quad 8/Q\le\delta\le1
 \quad\Longrightarrow\quad
     A_\delta(s)\ge c_C p_f-O_C(L^{-1/2}),\qquad c_C>0 .        \tag{2}
$$
This is for **each single source interval**. The lower bound uses
a mixture of internal dates on that interval. A related scale in
[rStation 332](https://rstation.ai/problems/collatz/papers/332/v1)
concerns pooling distinct source ranks to minorize a first-landing
distribution. Here the tests are invariant and we make no claim
of a uniform floor on every individual first-landing site.

## 1. A local arithmetic estimate

For every real interval I of length $W\ge 4$ in $[1,\infty)$ and
each $b\bmod3$,
$$
 \sum_{x\in I\cap\mathbb N}
          f(x)({\bf1}_{x\equiv b\bmod3}-1/3)
                    \ll_A W(\log W)^{-A}\qquad(A>0).             \tag{3}
$$
First restrict to odd x. The proof of [Source (2)](../bridge/SOURCE.md)
works with X replaced by W independently of the position of I.
Here are the estimates making that uniformity explicit. Use
$n=\lfloor(\log_2 W)/8\rfloor$ odd steps, mark each terminal odd
integer w by $f(w)$, and retain the total halving count v. This
mark equals $f(x)$. The exceptional set $v>4n$ has relative size
exponentially small in n by the parity bijection on full periods
of length $2^{4n}$, which are shorter than W. For $v\le4n$ replace
$x\in I$ by $2^v3^{-n} w\in I$. Each changed word has a launch
within $2^{4n}$ of an endpoint by the inverse affine formula, hence
there are $O(2^{4n})$ changes, using determinism. At a positive
odd w a legal inverse gives a positive odd launch. For each v, the
replacement interval of possible w has length $W3^n2^{-v}$.
Each residue modulo $3^{n+1}$ occurs $O(W2^{-v}/3)$ times. Thus
the sum of absolute discrepancies over all cells $(v,w)$ and the
three source trits is bounded by
$$
      O(W)\|(1-\mathcal U)P_n\|_1+O_A(W n^{-A})
                      = O_A(W n^{-A}),
$$
with $P_n,\mathcal U$ of Source at one extra trit. This proves
(3) for odd x. For general x split off $2^j$, using invariance and
permutation of the trits. For $j\le(\log_2 W)/2$ sum the odd bound
on intervals of width $W/2^j$, intersecting with $[1,\infty)$ if
needed at a cost of at most one unit of length. The rest are
multiples of one power of two and number $O(\sqrt W)$.

Separating the even and odd launches now gives
$$
 \int_I f(\lfloor x\rfloor)\,dx
   =\tfrac12\int_I\big(f(\lfloor x/2\rfloor)
                    +f(\lfloor3x/2\rfloor)\big)\,dx
                  +O_A(W(\log W)^{-A}) .                        \tag{4}
$$
Here take $I\subset[2,\infty)$. The even sum is the sum on $I/2$
up to endpoints. In the odd sum use $f(2y+1)=f(3y+2)$ and (3)
on $3I/2$, where the selected points are $2\bmod3$. The endpoint
shift by $1/2$ costs $O(1)$. Partial summation gives the same
normalized error for logarithmic averages on $[2^s,2^{s+\delta}]$,
since subintervals shorter than the square root of its length
may be bounded trivially. With
$$
        Pg(s)=\tfrac12\big(g(s-1)+g(s+\beta)\big)
$$
we obtain
$$
              A_\delta(s)=P A_\delta(s)+O_A(L^{-A}) .           \tag{5}
$$

## 2. Smoothing in the two dilation directions

Let $D_hg(s)=g(s+h)-g(s)$. For every fixed nonnegative integer r,
$$
    |D_\alpha^r A_\delta(s)|\ll_r L^{-r/2}.                     \tag{6}
$$
Indeed for $0\le n\le L/2$ we may telescope (5) to give
$$
 A_\delta(s)=\sum_{k=0}^n 2^{-n}{n\choose k}A_\delta(s-n+\alpha k)
                       +O_A(L^{-A}) .                          \tag{7}
$$
At any intermediate position at least $L/2$ is left in the width
parameter, so using exponent $A+1$ suffices. Take $n=\lfloor L/2\rfloor$.
The r-th difference of the binomial probability kernel has sum of
absolute values $O_r(n^{-r/2})$. Split the n trials into r nearly
equal independent groups, putting one difference on each group.
Each difference costs twice the maximum binomial atom by unimodality.
This proves (6). By (5),
$$
 A_\delta(s)-A_\delta(s-1)
     =\tfrac12 D_\alpha A_\delta(s-1)+O_A(L^{-A}) .
$$
Consequently a shift by either $1$ or $\alpha$ costs $O(L^{-1/2})$.
For a shift by $\{j\alpha\}$, iterate j times a step by $\alpha$ followed by
one or two steps back by 1, keeping the intermediate positions in
a bounded interval. This costs $O(j/\sqrt L)$ for $j\ge1$.

## 3. The mean and the rational grid

Define the flux
$$
 B(s)=\tfrac12\int_{s-1}^s F(v)\,dv
             -\tfrac12\int_s^{s+\beta} F(v)\,dv .
$$
The difference $B(s+h)-B(s)$ is the integral of $F-PF$ over
$[s,s+h]$. For $0<h\le1$ it is $O_A(s^{-A})$ by (5) for
$h\ge 2^{-s/2}$ and the trivial integral bound otherwise.
Summing over unit shifts gives a limit $\mu p_f$ with error
$O_A(s^{-A})$ for every A.

For $0<h\le1$,
$$
 A_1(s+h)-A_1(s)=h(A_h(s+1)-A_h(s))=O(s^{-1/2})
$$
by the shift bound and the same small-h split. Integrating B over
$[s,s+1]$ and using this estimate on the two intervals gives
$\mu A_1(s)+O(s^{-1/2})$. This proves the first part of (1).

We can replace $A_\delta(s)$ by its mean over the Q shifts
$\{j\alpha\}$, $0\le j<Q$, at cost $O(Q/\sqrt L)$. Replacing
these by $\{ja/Q\}$ costs $O(1/(Q'\delta))$ by the convergent
estimate and translation of an interval. There is no wrap in the
perturbation of the nonzero grid points, and the point zero stays
fixed. The resulting grid starts are $j/Q$ in some order. We can
wrap the integrals at $s+1$ at cost $O(L^{-1/2})$ per normalized
average. Indeed a wrapped piece of length h costs at most
$h|A_h(s+1)-A_h(s)|/\delta$. For $h\ge\delta\,2^{-L/2}$ apply
the unit-shift bound, and below that cutoff use the length.
On the unit circle the coverage multiplicity is $\lfloor Q\delta\rfloor$
or $\lceil Q\delta\rceil$. Its mean absolute deviation divided by
$Q\delta$ is at most $2\|Q\delta\|_{\mathbb R/\mathbb Z}/(Q\delta)$.
This gives (1). In particular on every fixed relative interval
the log average tends uniformly to $p_f$. By finite subdivisions
and then discarding the small lower end, the ordinary natural mean
of f exists and equals $p_f$.

## 4. A lower bound at the rotation scale

Use $H=\lfloor L/5\rfloor$ and average (7) over the integers
$H\le n\le2H$. Fix a log position $t=s-u$ with
$$
             \tfrac54\mu H\le u\le\tfrac74\mu H .
$$
Its weight in this average of interval integrals is at least
$c_C/H$. To see this, take k in a consecutive block centered at
$u/(2\mu)$ of length a sufficiently large fixed multiple of
$\sqrt H$, depending only on C, so it contains at least one
complete block of Q indices. We need an integer n with
$$
                  0\le n-u-\alpha k<\delta .
$$
In each full block of Q indices the fractional parts of
$u+\alpha k$ are a rotated equally spaced grid up to $1/Q'$,
by comparing relative to the start of the block. The eligible
arc has length $\delta$, so at least $Q\delta-3\ge Q\delta/2$
indices qualify, with endpoint conventions immaterial after
shrinking the arc by $1/Q'$ on each side. In all, $\gg_C\delta\sqrt H$
pairs qualify. Each has $n=u+\alpha k+O(1)=u/\mu+O_C(\sqrt H)$
and $k=n/2+O_C(\sqrt H)$. For H large they are legal, with binomial
mass at least $c'_C/\sqrt H$ by Stirling. Dividing by $(H+1)\delta$
proves the claimed weight. Positivity gives
$$
 A_\delta(s)\ \ge\ \frac{c_C}{H}
         \int_{s-7\mu H/4}^{s-5\mu H/4} F(t)\,dt
              -O_A(L^{-A}).
$$
The unit-interval mean in (1) proves (2), with an adjusted constant.

## 5. Consequence and limitation

Assume also the positive lower density of visitors to every fixed
target coprime to three as in
[Wren 10 v3](https://rstation.ai/problems/collatz/papers/10/v3).
Each nonempty orbit component contains such a target. Its indicator
therefore has $p_f>0$. By (2) that component occupies a positive
fraction of **each** sufficiently late interval of the indicated
width, with constants allowed to depend on the component and C.
The same holds for the complementary label if the component is
proper. For example along $s=Q^2$ one may take $\delta=8/Q$, giving
ordinary interval length comparable to $2^s/\sqrt{s}$. The precise
denominator condition matters between these scales.

This does not control a unit interval, a single escaping orbit
within its whole component, or a growing collection of targets
with masses tending to zero. The pair bounds in
[Boundary](../renewal/BOUNDARY.md) permit nearly monochromatic
intervals of much smaller width. To get a contradiction by this
route one would need to bridge the remaining gap of scales.
