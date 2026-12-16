# What bounded-rank compression would decide on a fixed orbit

**PROPOSED.** For a fixed positive integer, the least bounded rank
that permits vanishing error at linear total log precision equals
the Fourier support size of its eventual primitive cycle. It is
infinite if the orbit escapes. The fixed-launch proof uses only
the elementary direction of the [defect criterion](CRITERION.md).
A varying-launch extension below also uses [No floor](NO_FLOOR.md)
and therefore the classical p-adic Subspace Theorem.

## 1. One invariant with explicit quantifiers

For any positive X take its actual shortcut orbit
$2x_{t+1}=3^{u_t}x_t+u_t$, $u_t=x_t\bmod 2$, $x_0=X$.
On the cube $A_{ijk}=x_{i+j+k}$ of side n let $N=3n-3$.
Say that an integer $r\ge1$ is admissible for X if there exist
a fixed $\eta>0$ and an unbounded sequence of n on which the
following hold.

* Choose finitely many prime powers, one depth $a_p$ per prime,
  with $W=\sum_p a_p\log p\ge\eta N$.
* Allow each layer its own fit of at most r slices in the models
  of [Budget §1](../../BUDGET.md) and its own failed fraction
  $\epsilon_p$. Require
  $\sum_p a_p(\log p)\epsilon_p/W\to0$ along the chosen sequence.

Write $d(X)$ for the least admissible rank, or infinity if none exists.
Then
$$
 d(X)=
 \begin{cases}
  \dim_{\mathbb Q}\operatorname{span}\{S^j y:j\in\mathbb Z\},
       &\text{if the orbit eventually enters the primitive cycle }y,\\
  +\infty,&\text{if it escapes every fixed bound}.
 \end{cases}                                                       \tag{1}
$$
These are the only alternatives for an orbit of positive integers
under a single-valued map. An infinite visit set to a bounded range
forces a repeated state. For periodic y the dimension is the number
of nonzero Fourier coefficients over the complex numbers, by
diagonalizing the cyclic shift and using equality of rational and
complex matrix ranks.

### Why finite rank forces periodicity

By [Criterion §§1–2](CRITERION.md) the true bit word matches a
bounded-period word v on each prefix outside boundedly many
intervals of total length $o(N)$. After taking a subsequence there
is a matching run of length $\gg N$ beginning at $s=o(N)$.
Indeed include the two margins among the exceptional pieces, fix
their number on a subsequence and pass to limits of the normalized
lengths of all intervening runs. The first run with a positive
limiting fraction has the required property.

Follow v with its rational periodic affine trajectory b. At every
phase the value is $C/(2^P-3^q)$ for a period P containing q ones,
so its height is bounded, the denominator is odd, and b follows v
even when that period is all zeros. Through j consecutive matching
departures the numerator of $x_s-b_s$ is divisible by $2^j$, since
the two trajectories differ by a multiplier $3^a/2^j$ and the end
values are 2-integral. The numerator has log size $o(N)$ if nonzero,
because $x_s\le2^s X$ and X is fixed. Thus $x_s=b_s$. On an
integer input only one affine branch yields a 2-integral output,
and that output is the actual integer successor. Induction gives
the actual periodic future. This is one equality on the original
fixed orbit, even though the fitted tensors may have varied freely.

### Why the exact rank is recovered

Let y have primitive period M and shift dimension d. On dates
after the preperiod its shifts span d dimensions, so using y
throughout the cube gives a rational slice decomposition of rank
at most d. Declaring the finitely many initial dates failed costs
$o(1)$, with every other cell exact. This works at arbitrary
precision.

Conversely suppose $r<d$ is admissible. In particular $r<M$.
Take consecutive lists of length M on all three legs. Choose the
initial offsets independently and uniformly in $[n/8,n/4]$ with
integer rounding. For all sufficiently large n the lists fit and
all dates lie in the periodic tail. The expected total cost on
this box, giving each cell its weighted failure probability, is
$O_M(\sum_p a_p(\log p)\epsilon_p/W)=o(1)$ by injectivity for
each of the fixed $M^3$ positions. Some such box succeeds entirely
at primes of combined weight $(1-o(1))W$.

Its first M sum rows over the M columns form a cyclic Hankel
matrix of rational rank d, since these rows are precisely the M
shifts of a period of y. Choose a nonzero integer minor of order
$r+1$. Its magnitude is bounded solely in terms of the cycle.
At every wholly successful prime the sum-row factorization of
[Budget §2](../../BUDGET.md) has inner dimension at most r.
The product argument there works for any list length above r.
Thus the minor is divisible by all the successful prime powers.
Their combined log tends to infinity, a contradiction. This proves
(1).

## 2. Consequences and a negative control

A positive periodic word has a nonzero constant mode. Since all
nonreal frequencies occur in conjugate pairs, shift dimension
at most two would leave at most the order-two mode besides the
constant. Its period divides two. The shortcut map has no positive
fixed point. On a two-cycle the bits must alternate, since two
even steps decrease and two odd steps increase. Starting at the
odd phase, $x=(3x+1)/4$ forces $x=1$. This cycle has dimension two.
Consequently
$$
    X\text{ reaches }1 \quad\Longleftrightarrow\quad d(X)=2,
    \qquad
    X\text{ is eventually periodic }\quad\Longleftrightarrow\quad
        d(X)<\infty .
$$
The universal rank-two existence statement is therefore equivalent
to the full conjecture. A finite-rank existence statement with a
bound allowed to depend on X is equivalent only to excluding escape.
These equivalences do not construct the fits or decide either statement.

**A finite floor alone cannot force such fits.** Take
$X=2^m-1$ and any fixed $1<c<\log_2 3$, with $N=3n-3$ chosen so
$N/\log_2 X\to c$. Then
$$
  x_t=3^t2^{m-t}-1\quad(0\le t\le m),\qquad
  x_{m+h}\ge (3^m-1)2^{-h}.
$$
The first formula follows by m odd steps, and the second uses
the worst possible multiplier at each subsequent step. All these
segments stay above their respective launch through date N for
large m. Yet [Local (1)](../dual/LOCAL.md) rules out fixed-rank
fits of linear log precision with vanishing error on them. This
is an explicit family of changing finite witnesses. It cannot
supply an all-time escape.

## 3. Uniform version below the binary-length threshold

Let X now vary with N, with
$H=\log X\le(\log2-\gamma)N$ for a fixed $\gamma>0$, keeping
$W\ge\eta N$. Suppose fits of rank at most $r=r_N$ satisfy
$$
                   r^4=o(N),\qquad r^{16}\epsilon=o(1),
       \qquad \epsilon=W^{-1}\sum_p a_p(\log p)\epsilon_p .       \tag{2}
$$
Then $H=o(N)$ and an actual periodic tail starts by $o(N)$ with
shift dimension at most r. This conclusion does not assume
distinctness. A converse at growing rank holds if that periodic
tail begins sufficiently early for its own initial-date error to
satisfy (2). Merely knowing $o(N)$ start time only ensures vanishing
error.

For the forward implication, any subsequence with H bounded
below by a positive multiple of N would contradict
[No floor (2)](NO_FLOOR.md). Hence $H=o(N)$.
On a subsequence with $r\to\infty$ run [Seam](../dual/SEAM.md)
with $R=r$. Its periodic reference b has shift dimension at most r,
height $O(r)=o(N)$ at each phase and odd denominators. The same
first positive-length run argument as in §1 gives $s=o(N)$ and
$j\gg N$. The numerator comparison now uses
$\log x_s\le H+s\log2=o(N)$ and the $o(N)$ reference height.
It again yields equality and an actual periodic tail.

On a subsequence of fixed r, use [Criterion §2](CRITERION.md)
to obtain the bounded-period reference. Its shift dimension is at
most r because it is $(S^P-3^q/2^P)Z/(1-3^q/2^P)$ on a local lift
whose shift dimension is at most r. The same comparison works.
These subsequence arguments yield the asserted $o(N)$ conclusion
on the whole sequence. Otherwise some fixed positive starting
fraction would fail on a subsequence, which would contain one of
the two types just treated.

In particular if all dates through N are distinct, that period
exceeds $N-o(N)$. Applying [Cycle (3)](../../CYCLE.md), for large N
under this launch bound every such fit satisfies
$$
 r\gg_{\gamma,\eta}
       \min\left\{\frac{(\log N)^4}{(\log\log N)^2},
                              \epsilon^{-1/16}\right\}.
$$
Indeed a sequence violating this would satisfy (2) while the
periodic dimension required by Cycle exceeds r. The sharper
$N^{1/4}$ alternative applies when escape is hypothesized,
since every actual periodic tail is then excluded.
