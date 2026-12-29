# Critical trit masses and a logarithmic lower correction to cheapest cost

**Explore · PROPOSED.** The statements here are for a Haar sampled
ternary source. They apply to the actual inverse tree, whose
different branches use the **same** unrevealed trits. They need
no independence between branches. The derivative martingale has
a finite nonnegative limit almost everywhere. We give a dichotomy
for its vanishing, without deciding which alternative occurs.
No Haar conclusion is transferred to a fixed positive target.

## 1. Setup

Let $H$ be Haar probability on $\mathbb Z_3$.
Use $D=\log3$, $L=\log2$, and let $\beta=a_*$ solve
$\beta\log\beta-(\beta-1)\log(\beta-1)=D$. Put
$$
   \lambda=\log\frac{\beta}{\beta-1},\qquad
   p_g=\frac1\beta(1-1/\beta)^{g-1},\qquad
   r_g=3p_g=e^{-\lambda(g-\beta)} .
$$
For an independent gap word $w$, write $S_j$ for its partial
costs, $V_j=\lambda(S_j-\beta j)$,
$Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}$ and $p(w)=\prod_i p_{g_i}$.
A length-$n$ word is admitted at $y$ if $Z_n\equiv y\bmod3^n$.
Equivalently every inverse step $I_g(y)=(2^g y-1)/3$ is integral
at three, allowing terminal nonunits.

Define $K_n(y)$ as the minimum total cost of admitted words, with
infinity on an empty set. Form the two sums over admitted words
$$
    F_n(y)=\sum_w e^{-V_n(w)},\qquad
    D_n(y)=\sum_w V_n(w)e^{-V_n(w)} .
$$
Thus $F_n$ is $3^n$ times the mass of the depth-$n$ trit cylinder
under the sampled address law. Both sums are martingales under
$H$ in the trit filtration, the second signed. Indeed each
admitted word has every one-letter extension admitted on exactly
one of three next trits, and $\sum p_g=1$,
$\sum p_g\lambda(g-\beta)=0$. The sums are absolutely integrable
at each depth. More generally, for any nonnegative word test $f$,
$$
              \int\sum_{w\ {\rm admitted}} e^{-V_n}f(w)\,dH
                                    =\mathbb E_p f(w).           \tag{1}
$$

We obtain the following.

* For every $\epsilon>0$,
  $$
   \begin{array}{ll}
    K_n\ge\beta n+\frac{3/2-\epsilon}{\lambda}\log n
                    &\text{with probability tending to one},\\
    K_n\ge\beta n+\frac{1/2-\epsilon}{\lambda}\log n
                    &\text{eventually almost surely}.
   \end{array}                                                   \tag{2}
  $$
  In conjunction with [OptimalSupply][sup] (1) this gives
  $K_n/n\to\beta$ almost everywhere on the units. Only this
  matching first-order upper bound uses that source.
* $F_n\to0$ almost surely and $\sqrt n F_n$ is tight. More
  quantitatively,
  $$
       H\{\sqrt n F_n>t\}\ll \frac{1+\log t}{t}\quad(t\ge1).
                                                                    \tag{3}
  $$
* The limit $D_\infty=\lim D_n$ exists, finite and nonnegative
  almost surely. Either it vanishes almost surely, in which case
  $\sqrt n F_n\to0$ in probability, or it is positive almost
  everywhere on the units and has infinite integral. In the
  second case $1/(\sqrt n F_n)$ is tight on the units as $n$
  tends to infinity.

## 2. A first barrier

For $a\ge0$ let $B_a$ be the event that **no** admitted prefix
at any depth has $V_j<-a$. Under the independent gap law write
$\tau=\min\{j:V_j<-a\}$. By (1) and a union bound over first
crossings only,
$$
               H(B_a^c)\le e^{-a}\sum_{j\ge1}\Pr_p(\tau=j)
                              \le e^{-a}.                         \tag{4}
$$
Consequently $B_a$ eventually holds almost surely as integer
$a$ increases. The walk $V_j$ is centered, with finite nonzero
variance, negative jumps bounded by $d_0=\lambda(\beta-1)$
and geometric positive tail. The elementary barrier estimates
are, for every possible $v\ge-a$,
$$
 \begin{aligned}
     \Pr_p(\tau>n)&\ll(1+a)/\sqrt{n+1},\\
     \Pr_p(\tau>n,V_n=v)&\ll
                (1+a)(1+a+v)/(n+1)^{3/2}.                       \tag{5}
 \end{aligned}
$$
For clarity the proof is the one in [RealCollision][real] §3
with a bounded-moment overshoot. For $a\le\sqrt n$ stop at
exit from $[-a,\sqrt n]$. Its mean time is finite by successive
runs of ones. At an upper exit the first two moments of the
overshoot are bounded uniformly by memorylessness of the gaps,
conditional on the prior position and on that exit. The lower
overshoot is bounded. The standard stopped first and second
moment identities therefore give probability of upper exit
$O((1+a)/\sqrt n)$ and mean exit time $O((1+a)\sqrt n)$.
One may first stop at a bounded time and use the uniform
overshoot tail to pass to the limit. Markov's inequality proves
the first bound, also for the reflected walk by interchanging
the two overshoots. Split into thirds and apply the first bound
to the first segment and to the reversed, negated last segment
at distances $a$ and $a+v$ respectively. The middle segment has
maximum atom $O(1/\sqrt n)$ by the negative binomial formula and
Stirling's estimate, or by Fourier inversion of the geometric
law. This gives the second bound.

On $B_a$ we can restrict all sums to $\tau>n$. Write $F_n^a$
for $F_n$ with this restriction. By (1) its mean is the first
probability in (5). Therefore (4) and Markov's inequality with
$a=\log t$ give (3), and the nonnegative martingale $F_n$
must converge almost surely to zero. The expected number of
admitted words with $\tau>n$ and $V_n\le t$ is, for $t\ge0$,
$$
     \sum_{-a\le v\le t} e^v\Pr_p(\tau>n,V_n=v)
        \ll \frac{(1+a)(1+a+t)e^t}{(n+1)^{3/2}},                \tag{6}
$$
since $v$ is on a lattice of spacing $\lambda$ at any fixed
date. At fixed $a$ the bound tends to zero at
$t=(3/2-\epsilon)\log n$ and is summable over $n$ at
$t=(1/2-\epsilon)\log n$ for small positive $\epsilon$.
This proves (2) on using Borel–Cantelli in the latter case and
then (4). Larger $\epsilon$ only weaken the conclusions.

## 3. The derivative limit

Use the killed sum
$$
    D_n^a(y)=\sum_{w\ {\rm admitted},\ \tau>n}
                          (V_n+a)e^{-V_n}.
$$
This is a nonnegative submartingale, since on extending a retained
word the deleted contributions at the next crossing would be
negative. Its expectation by (1) and stopping the centered walk is
$$
 \mathbb E_p[(V_n+a){\bf1}_{\tau>n}]
      =a-\mathbb E_p[(V_\tau+a){\bf1}_{\tau\le n}]
      \le a+d_0.
$$
Thus $D_n^a$ converges almost surely to a finite nonnegative limit
$D_\infty^a$. On $B_a$, $D_n^a=D_n+aF_n$. Taking integer $a$
and using (4) proves the asserted convergence of $D_n$. It also
shows
$$
    H\{D_\infty>t\}\le e^{-a}+(a+d_0)/t.
$$

The limit obeys the fixed-point relation
$$
            D_\infty(y)=
              \sum_{\substack{g\ge1\\ I_g y\in\mathbb Z_3}}
                       r_g D_\infty(I_g y)
                  \quad\text{for Haar almost every }y.          \tag{7}
$$
To justify the infinite sum, first split $D_n^a$ by first letter
$g$, retaining $a'=a+\lambda(g-\beta)\ge0$ and using the terms
$r_g D_{n-1}^{a'}(I_g y)$ on its allowed cylinder. The bounds
just proved give uniform integrated tails at most
$\sum_{g>K,\ a'\ge0}p_g(a'+d_0)$, since $I_g$ takes the
conditional Haar law on its cylinder to Haar. Finite partial
sums converge almost surely. Hence the limiting expression
for $D_\infty^a$ equals the sum of their limits, by Fatou applied
to the nonnegative tails and then $K\to\infty$. Only countably
many parameters $a'$ occur for integer $a$. On $B_a$ every
integral first step has $a'\ge0$ and its new source belongs to
$B_{a'}$. There $D_\infty^{a'}=D_\infty$ almost surely, since
$F_n\to0$. This gives (7).

If the positivity set has positive Haar measure it has positive
measure on the units, since no nonunit has an integral first step.
Its image under $z\mapsto 1+3z$ also has positive measure.
Doubling acts ergodically on ternary units, being transitive at
every finite precision by the order of two modulo powers of
three. Thus almost every unit $y$ has $I_g y$ in the positivity
set for some positive $g$, so (7) gives positivity almost everywhere
on units. If the integral were finite and positive, normalization
of $D_\infty\,dH$ would be a stationary probability of the maps
$z\mapsto(3z+1)/2^g$ with probabilities $p_g$, by (7) and change
of variables. That law is unique since the first $n$ trits after
$n$ random maps do not depend on the original start. The law
is singular by $F_n\to0$, since $F_n$ is its density on each
finite trit partition. Indeed any absolutely continuous part
would have conditional densities dominated by $F_n$, hence
zero by martingale convergence. This contradicts a finite
positive integral.

## 4. Comparing the two scales

On $B_a$, the part of $\sqrt n F_n$ from $V_n+a\ge\delta\sqrt n$
is bounded by $D_n^a/\delta$. The other part, still killed at
the lower barrier, has expectation $O_a((\delta+n^{-1/2})^2)$
by (1) and (5). Thus when $D_\infty=0$ we get
$\sqrt n F_n\to0$ in probability by first fixing large $a$,
then small $\delta$, then taking $n$ large.

Conversely the part of $D_n^a$ from $V_n+a\le K\sqrt n$
is bounded by $K\sqrt n F_n$. The remainder has expectation
$O_a(1/K)$ uniformly for $n\ge1$. Indeed stopping the square
martingale at $n\wedge\tau$ gives
$$
 \mathbb E_p[(V_n+a)^2{\bf1}_{\tau>n}]
       \le a^2+{\rm Var}_p(V_1)\,\mathbb E_p(n\wedge\tau)
       =O_a(\sqrt n)
$$
by (5). If $D_\infty$ is almost surely positive on the units,
choose $a$ to make the exceptional set in (4) small, then a
positive lower quantile for $D_\infty$ on the units. On $B_a$
we have $D_n^a\to D_\infty$. Choosing $K$ sufficiently large
and applying the remainder estimate gives the claimed tightness
of the reciprocal on the units.

## 5. What the estimate can miss

At the same entropy bias, if $y$ is sampled from the trit code
law itself, its generating word is admitted at every depth.
That word has $V_n$ with arbitrarily large negative excursions
almost surely by the law of the iterated logarithm. Thus
$K_n-\beta n$ is unbounded below on this sampled set, in contrast
to (2). Neither sampling assertion rules out a particular
positive integer with an even cheaper subsequence. The sign of
the derivative limit on the units is also open here.

[sup]: ../../exceptions/OptimalSupply.md
[real]: RealCollision.md
