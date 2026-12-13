# Occupation and Fourier mass of unused parity pairs

**PROPOSED written lemmas for [DENSITY](DENSITY.md).**
Keep [BALLOT](BALLOT.md), and put $s_j=\gamma S_j=\gamma Q_j-j$,
so $s_j$ has independent mean-zero increments $\gamma-1,-1$
before the change of measure. Observe the conditioned walk
at pairs of consecutive dates, starting from any even date or
from a prescribed initial height. We use the term mixed pair
for two different bits. All comparisons below are uniform.

## 1. Hitting and return estimates

The infinite walk of BALLOT (7) is the Doob transform of the
walk killed below zero, with harmonic function
$$
                   h(s)=V^-(s/\gamma)\asymp 1+s .
$$
Here are details also allowing initial heights other than zero.
By (2) of BALLOT, $V^-$ is finite on compact intervals.
The coefficient $U^-_j(u)$ counts the probability of a new
strict downward record of depth u at time j, by reversing
the j increments. Successive record depth increments are
iid, strictly positive and at most p, by the strong Markov
property and almost sure passage below zero. Passage follows
also from BALLOT §3. Thus the expected number of records up
to depth x, including the initial one, is comparable to
$1+x$, by summing bounded iid increments to first passage
of x (the stopping time has finite expectation by comparison
to positive-probability increments bounded away from zero).
This proves comparability and monotonicity.

For clarity, harmonicity at every $x\ge0$ in the S-coordinate
follows by the one-step recursion for $K_n(x,y)$ in (3) of
BALLOT. Choose the compatible $0\le y<1$ with $y-x+np$
integral. Divide by the common $c n^{-3/2} V^+(y)$, with
$V^+(y)\ge1$, and take the limit, leaving out any negative
next state. Hence on any finite time window, relative to
the unconditioned iid law, we weight by
$h(\text{end})/h(\text{start})$ on surviving paths and zero
elsewhere. This rule extends to a specified finite stopping
time by summation. From any fixed starting height the height
tends to infinity a.s. under this law. Indeed the chance
of being below any fixed constant is summable by BALLOT (2)
and the fact that each bounded interval has boundedly many
possible states at any one time.

For each integer $r\ge2$ let $I_r=[r+3,r+7]$. In the chain
at pair starts the jumps are bounded by two. Suppose we start
below $I_r$ and stop at the first pair start of height at
least $b\ge r+12$. Let a visit count a pair start in $I_r$.
The chance of fewer than J mixed visits before stopping is
at most
$$
             C J\left(\frac1{r+1}+\frac1{b-r}\right)
                              + C e^{-cJ},\qquad J\ge1 .          \tag{1}
$$
No endpoint conditioning is imposed here. The first visit
is certain. After each visit, a departure below the band
must return to it before b. On a departure above, the
unconditioned mean-zero walk at pair times, starting at
most two above the band, hits b before returning with
probability $\ll1/(b-r)$ by optional stopping, including
bounded overshoots. For the conditioned walk multiply by at
most $C(1+b)/(1+r)$ by the stopped density bound. Thus the
first term in (1) pays for any missing return among $C'J$
visits for fixed $C'$.

At a visit both 01 and 10 are allowed and their total
conditional probability is $2p(1-p)h(s+\gamma-2)/h(s)$,
bounded below uniformly. The exponential lower tail for
fewer than J mixed pairs among the first $C'J$ visits follows
for large enough $C'$ by successive conditioning (one can
continue with successes if the visit process terminates).
This proves (1). The same bound holds if counting visits
up to a later first passage.

## 2. Many levels at once

Take any consecutive integer levels $a\le r\le d$ in
$[2,2m]$, starting at a pair boundary below $I_a$.
Count until first reaching a height at least $d+12$ or
higher, including an infinite horizon. Call a level poor if
it has fewer than $J=\lceil m^{1/10}\rceil$ mixed visits.
Then
$$
         \Pr(\#\text{poor levels}>m^{3/10})
                               \ll \exp(-c m^{1/10}).             \tag{2}
$$
To verify the simultaneous assertion split levels into
20 residue classes. For $r_1<\cdots<r_k$ in one class,
in (1) stop at the first pair start reaching $r_{i+1}$
for level $r_i$, with $r_{k+1}=d+12$. The start at each
new threshold is below its band even with overshoot.
Applying the strong Markov property successively, the
probability of all k being poor is bounded by the product
of the k right sides of (1). Sum in increasing order,
eliminating the smallest remaining index first with the
next one fixed. Each sum is at most $C J\log(2m)$ since
$m e^{-cJ}$ is bounded. Thus, writing Z for the number of
poor levels in a class,
$$
              \mathbb E\binom Zk\le(C J\log(2m))^k .
$$
Take $k=\lfloor m^{1/10}\rfloor$ and use
$\binom Zk\ge(Z/k)^k$ for $Z\ge k$. This proves (2)
by summing over the 20 classes.

## 3. An energy bound from this many visits

Suppose all but $O(m^{3/10})$ of the levels
$2\le r\le2m-1$ have at least J mixed visits in the available
parts of the path. Given the pair counts and starting heights
there, we may keep J independent fair switches at each
such level. For disjointness, when bands overlap across r
one may instead use just one residue class at a time, or
use all available pairs and estimate each Fourier band
separately as follows.

Take all the mixed pairs in the union of these bands,
each just once. Assume their orientations are conditionally
independent and uniform, as checked for the application
in DENSITY. Switching a pair at s adds or subtracts $2^{-s}/3$
in the real correction and does not affect further terms.
Let $F(\xi)$ be the squared Fourier modulus of the sum of
these independent contributions, with frequencies in turns.
Then
$$
         F(\xi)=\prod_s\cos^2(\pi\xi 2^{-s}/3),\qquad
         \int_{-2^{2m}}^{2^{2m}}F(\xi)\,d\xi
                      \le\exp(O(m^{3/10})).                       \tag{3}
$$
The product is finite by transience. Here is the integral
argument. For any product G of such factors, nonnegativity
and positive definiteness give
$$
 \int_I G\ \ll (1+|I|/R)\int_{-R}^R G                              \tag{4}
$$
for any interval I and $R>0$. Cover I by intervals of
length R and majorize their indicators by twice the tent
of radius R about their centers. The tent transform is
nonnegative and G has nonnegative Fourier weights, so
translation of the tent cannot increase the integral above
the centered one.

On $2^r\le|\xi|\le2^{r+1}$ at a nonpoor level, each of J
chosen factors from $I_r$ is at most an absolute constant
strictly below one. Its argument divided by $\pi$ is between
$1/384$ and $1/12$ in absolute value. Remove these J factors
to form G. On $|\xi|\le R=2^r/J$ their product is bounded
below by an absolute positive constant by the quadratic
cosine bound. Thus by (4) the increase in the integral
from radius $2^r$ to $2^{r+1}$ is at most a fraction
$O(J e^{-cJ})$ of its current value. At a poor level use
(4) with G equal to F, losing a bounded factor. Multiplying
from radius four proves (3). The factors removed at one
level are restored before treating any other level.
