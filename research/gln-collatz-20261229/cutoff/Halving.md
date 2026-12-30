# First visits from a full halving of the running minimum

**Explore · PROPOSED.** We use the finite correction estimates
of [Packing](../critique/Packing.md) and
[Threshold](../critique/Threshold.md), including their checks.
No density theorem is needed in §§1–2. In §3 we use the
first-hit limit of [Components](Components.md), hence the
inputs of PR 246. This is the physical-side argument for
[Annulus](Annulus.md).

## 1. A record read from the binary word alone

For positive integer x write
$$
       R_j=x3^{Q_j(x)}2^{-j},\quad R_0=x,
$$
where $Q_j$ counts odd departures through j shortcut steps.
A **full halving** at time t means
$$
              R_t\le \tfrac12 R_j\qquad(0\le j<t).               \tag{H1}
$$
This is the largest possible drop of the running minimum,
since no single step divides the nominal value by more than
two. The condition depends only on the word through t.

For every $x>1$ and $t\ge1$, **the first visit to 1 occurs
at t exactly when (H1) holds and $R_t\le1$**. On the retained
words the following stronger alternatives hold.
$$
 \begin{cases}
       .52<R_t\le1, & T^t x=1,\\
       R_t>1.04, & T^t x\ne1 .
 \end{cases}                                                      \tag{H2}
$$
There is no full halving at any positive date starting at 1.

Proof. A repeated vertex through t puts the endpoint on a
cycle, so the last lap is a suffix of the word. Its multiplier
is $3/4$ on the standard cycle and exceeds $e^{-.186}>1/2$
on any other cycle by Packing (C51) and its floor input.
This is impossible in (H1). A path ending at $y\ge2$
and satisfying (H1) cannot pass through 1, except possibly
the one step $1\to2$ which fails (H1). Thus (C57) gives
$R_t>.52y$. If $y=1$ the final step is from 2 and (C57)
at that predecessor gives $.52<R_t\le1$.

Conversely suppose t is a first hit of 1. Its last step halves
the nominal value from $2U$ to U, with $U\le1$ the accumulated
product of odd corrections in (C57). Earlier states of size
at least four have nominal value greater than $2.08$ by (C57).
A state of size three can only have been reached by halvings
and has nominal value three. No earlier 2 is possible. This
proves (H1). For input 1 the only single step is upwards and
every longer word has a complete final lap. This proves (H2).

The same proof on every suffix gives more information. On
a path with (H1) and endpoint y, **every earlier vertex
exceeds $1.04y$**. If the endpoint is a signed negative
integer instead, (H1) in multiplier form says the multiplier
on every nonempty suffix is at most $1/2$. In this case all
earlier vertices have magnitude at least twice the terminal
magnitude, since the affine intercept is nonnegative.

## 2. An inverse word and a real phase

Read n positive gaps $g_i$ backwards, $s_i=\sum_{j\le i}g_j$,
and retain the event
$$
  C_n=\{A_i\le1/2,\ 1\le i\le n\},\qquad
  A_i=3^i 2^{-s_i},\qquad Z_i=\tfrac13\sum_{j\le i}A_j .
$$
The corresponding chronological word is a one and $g_n-1$
zeros, then a one and $g_{n-1}-1$ zeros, and so forth. Its
nonempty suffix multipliers are the $A_i$ and smaller values
or pure halvings. Thus this is exactly (H1).
Write $s=s_n$, $A=A_n$ and
$$
       v=\left[-\sum_{i=1}^n 2^{s-s_i}3^{i-1-n}\right]_{2^s}
                   \quad\text{in }[1,2^s].
$$
The odd signed inputs of this word are $x\equiv v\bmod 2^s$.
Indeed the output is $Ax+Z_n$ and integrality of this final
expression forces all the parities by reducing the numerator
successively modulo two, peeling off the first step each time.

Give the gaps the independent law $\Pr(g=i)=2^{-i}$.
Let $M=3^n$. The following is an unnormalized periodic measure
on the real line,
$$
        \sigma_n= M\,\mathbb E\left[\mathbf1_{C_n}
                   \sum_{k\in\mathbb Z}\delta_{Av+kM}\right].
                                                                    \tag{H3}
$$
It has mass $M p_n$ per period where $p_n=\Pr(C_n)$. If F is
**any** smooth function supported in $(0,1.04)$, equal to
$1/u$ on $[.52,1]$, (H2) gives
$$
       \int F\,d\sigma_n=\sum_{\substack{x>0\ {\rm odd}\\
                      \text{first hit of 1 at grade }n}}1/x
                       =I_n(1).                                  \tag{H4}
$$
Indeed $M2^{-s}=A$ and each such hit from an odd x gives
exactly one word. The smooth test is exact even at finite n.
In particular it does not require cutting around accidental
boundary hits by a limiting argument. Unlike a terminal
trit condition, only the binary launch residue and the
suffix test are used in (H3).

## 3. Choosing the continuous reference

Let $p_\infty=\lim p_n$ and $\nu=\log 2-\tfrac12\log3$.
We have $0<p_\infty\log2\le\nu$. To see positivity use
fair bits read from outside. The partial sums of
$\log 2-e\log3$ tend almost surely to positive infinity,
so their negative minimum is almost surely finite. An
independent long all-zero prefix then ensures all nonempty
partial sums are at least $\log2$ with positive probability.
This is the event defining $p_\infty$.

For the upper bound let $M_t$ be the maximum of the partial
sums through date t including zero, unrelated to the spatial
period M. $M_t/t\to\nu$ almost surely and in mean by the strong
law and bounded steps. The event that $M_t-M_{t-1}=\log2$
is exactly that all nonempty suffix sums are at least $\log2$.
By reversal its probability is at least $p_\infty$. Summing
expectations proves the bound. One can approximate $p_\infty$
with exponentially small error by checking finitely many fair
bits, since the probability of a later violation is bounded by
a geometric sum of binomial tails.

Consequently choose F in (H4) nonnegative with
$$
                      \int F(u)\,du=\nu/p_\infty .
$$
Indeed the required integral on $[.52,1]$ is
$\log(1/.52)<\log2$. Start with $1/u$ times a smooth plateau
on that interval whose slightly larger support gives integral
less than $\log2$, then add a nonnegative smooth bump inside
$(0,.5)$ to adjust the integral. This choice depends only on
a one-dimensional independent walk.

By Components (4) we obtain the exact signed limit
$$
          \lim_n\int F(u)(d\sigma_n(u)-p_n\,du)
                             =-\nu(1-d_1),                       \tag{H5}
$$
where $d_1$ is the natural density of the basin of one.
[Annulus](Annulus.md) removes both extreme frequency ranges
from this limit. Neither result implies the desired sign
without a further estimate.
