# An ordinary central grade that samples every positive orbit

**Explore · PROPOSED, written reduction.** The shortcut map is
$T(2x)=x,\ T(2x+1)=3x+2$ and $J_j(x)$ counts odd departures in
its first $j$ steps. All logs are binary. A congruence from
[Stride](Stride.md) transports a **single central weight** to a
law on actual positive integers of full support. As a consequence
a single scalar limit on a specific family of odd progressions
would imply Collatz. We prove the reduction, not the limit.

## 1. The progression test

For $k\to\infty$ and any $m=m(k)\to\infty$, put
$$
 q=\lfloor k/2\rfloor,\qquad D=[3^{-q}]_{2^{k+m}},\qquad
 X=D z,\qquad z\text{ uniform on }\{1,\ldots,2^k\}.
$$
Brackets denote least nonnegative residue. One may just take
$m=k$, so both the stride and the launches have polynomial
size in the sample cardinality. Condition on $J_k(X)=q$,
an event of probability $\binom{k}q2^{-k}\asymp k^{-1/2}$.
Then the following scalar assertion is **equivalent to the
positive Collatz conjecture**:
$$
        \liminf_{k\to\infty}
        \mathbb E\left[\frac{J_{k+m}(X)-J_k(X)}{m}
                              \ \middle|\ J_k(X)=q\right]\le\frac12 .
                                                                    \tag{1}
$$
Under convergence the limit exists and equals $1/2$.
The same equivalence holds for the shifted sampling in §5.

In fact let $B_t$ be independent fair bits and put
$$
        Y=\sum_{t\ge1} B_t 2^{-t}3^{\sum_{i<t} B_i},\qquad
                      \nu=\operatorname{Law}(1+\lfloor Y\rfloor).
$$
This is the real affine perpetuity, also written as the sum
$\sum_{j\ge1}3^{j-1}2^{-a_j}$ at the successive one positions
$a_j$. For related fixed-total and real perpetuity work see
[Si (2026)][si] and [rStation 95][r95]. No regularity result for
that law is assumed here.

Uniformly in $m\ge1$, the conditional **word** of $m$ parities
starting at date $k$ is within total variation distance
$O((\log k)^2/k)$ of the first $m$ parities from a single
ordinary start of law $\nu$. Every positive integer has positive
$\nu$-mass. The latter observation is essential when using a
single test rather than a sequence of tests for specified targets.

## 2. Exact shadow and a uniform approximation

The first $k$ bits on this progression are uniform by the
parity bijection. Write $Z$ for their numerator, so
$2^k T^k X=3^q X+Z$ on the conditioned class. As in
[Stride §1](Stride.md),
$$
           T^k X\equiv (z+Z)/2^k=1+\lfloor Z/2^k\rfloor
                                                        \pmod{2^m}.
$$
The endpoint convention $1\le z\le2^k$ gives this formula even
at integer $Z/2^k$. Thus the whole next word agrees exactly
with that of the indicated small positive integer. In reversed
order the prefix bits are uniform subject to their total $q$,
and $Z/2^k$ is just the expression for $Y$ truncated at $k$
using these reversed bits.

Write $r=(1+\sqrt3)/(2\sqrt2)<1$. For either the fixed-total
word or fair bits, the expected square root of the tail past
$t$ in the corresponding real sum is $O(r^t)$. Indeed the
expectation of $3^{(\sum_{i\le j}B_i)/2}$ is at most
$((1+\sqrt3)/2)^j$ in both models. For the conditioned word
expand the product $\prod_{i\le j}(1+(\sqrt3-1)B_i)$ and use
that any $l$ specified positions are all ones with probability
at most $2^{-l}$. Sum the individual square-root bounds.
This proves also finiteness and $\mathbb E\sqrt Y<\infty$.

The first $t$ bits of the reversed word can be coupled to
fair bits with error $O(t^2/k)$ by comparing sampling with
and without replacement and accounting for $|q/k-1/2|$.
The small-interval estimate in §3 implies, for some $\eta>0$,
$$
                 \Pr(\operatorname{dist}(Y,\mathbb Z)\le h)
                                                        \ll h^\eta .
$$
Indeed if the bound there has exponent $\beta$, sum it up to
$h^{-\beta/2}$ and use the square-root moment beyond that.
Take $h=k^{-A}$ with $A$ sufficiently large and then
$t=\lceil C\log k\rceil$ with $C$ sufficiently large in terms
of $A$. By Markov both omitted tails are below $h/3$ except
with probability $O(1/k)$. On agreement of the first $t$ bits
the resulting floors therefore agree except on the stated
error events. Total variation cannot increase under reading
an ordinary parity word of any prescribed length.

## 3. Small intervals by free pair orientations

For some absolute $\beta>0$ and all $0<h<1$,
$$
                        \sup_x\Pr(Y\in[x,x+h])\ll h^\beta .
$$
Group the fair letters in pairs, numbered $j\ge0$. Before
pair $j$ the affine scale is
$A_j=3^{\sum_{i\le2j}B_i}2^{-2j}$. It depends only on earlier
pair totals and tends to zero almost surely. For each
$l=1,\ldots,L$ select the first pair with $A_j\le2^{-4l}$.
At selection $2^{-4l-2}<A_j\le2^{-4l}$ since one pair can
reduce the scale by at most a factor four. The selected
indices are strictly increasing and each new pair is fresh
when selected. Thus the number $M$ of mixed pairs among
them has the binomial law with parameters $L,1/2$.

Condition now on all pair totals and on orientations outside
the selected mixed pairs. The remaining orientations are
independent fair signs. Switching one changes $Y$ by exactly
$A_j/4$ in absolute value, since the two possible pair
contributions are $A_j/2$ and $A_j/4$ and all later scales
are unchanged. Successive selected coefficients decrease
by a factor at least four. Any two choices of free signs
thus give values separated by more than $2^{-4L-5}$,
using the first difference and bounding its geometric tail.
For $h\le2^{-4L-5}$ the conditional interval probability
is at most $2^{-M}$. Averaging gives $(3/4)^L$, as required.

## 4. Point masses without smoothing

The support of $Y$ is $[0,\infty)$. Its fixed-point identity
is the equal mixture of $Y/2$ and $(3Y+1)/2$. Thus the closed
support contains zero by iteration of the first map, then
all points $2^{-i}((3/2)^j-1)$ for nonnegative integers $i,j$.
They are dense by irrationality of $\log_2(3/2)$.

Here is a quantitative lower bound, included to avoid assuming
a density for $Y$:
$$
             \nu(n)\gg n^{-1-\sigma},\qquad
                  \sigma=\frac3{\log_2(8/3)}<2.121 .             \tag{2}
$$
Use the inverse maps $x\mapsto2x$ and $x\mapsto(2x-1)/3$,
called even and odd respectively. The mass of an interval is
the mean of the masses of its two image intervals. We may
iterate to any almost surely finite stopping rule for independent
fair choices, or use just a prefix-free family of choices for
a lower bound, by the fixed-point identity and positivity.

Start at center $x=n-1/2$ and radius $1/4$, with $n\ge2$.
Follow inverse choices until the center first falls below
one. Use temporarily the tilted law with odd probability $3/4$.
The log of the derivative product $L$ then has negative drift
$1-(3/4)\log_2 3$. The new center is at most $Lx$, so the
stop is finite almost surely. At the stop the center is
in $[1/3,1)$ and $L\ge 1/(3x)$. The likelihood ratio of
the fair law to the tilted law on each stopped word is exactly
$L$. Consequently the total fair mass of these words is at
least $1/(3x)$ and their resulting radii are at least $1/(12x)$.
If the center is below $1/2$, additionally prescribe one even
step, losing at most a factor two in mass. The center is now
in $[1/2,1)$.

From this compact range we claim that an interval of radius
$w$ has mass $\gg\min(1,w^\sigma)$. Stop at radius at least
$1/8$. Until then take one odd step, then repeat even steps
until the center returns to $[1/2,1)$, stopping early if
the radius threshold is reached. If the center becomes zero,
simply double until stopping. All centers remain in $[0,1]$,
so at the stop the mass is bounded below uniformly by full
support and compactness.

To bound the length, a complete block requires at least one
even step. If exactly one suffices, the returning center is
below $2/3$, so the next complete block requires at least
three even steps. Thus over $a$ odd steps and $b$ even
steps, including a possible incomplete last block,
$b\ge 2a-O(1)$. This also holds during a block. The log gain
in radius is
$$
          b-a\log_2(3/2)\ \ge\ (a+b)/\sigma-O(1).
$$
The rule therefore stops within $\sigma\log_2(1/w)+O(1)$
steps for small $w$. Its prescribed choices have fair
probability $\gg w^\sigma$, proving the claim. Combining
the two stages gives (2), also valid at one by full support.

## 5. What one ordinary failure would do

Let $E$ be the set of positive integers never reaching one.
For $y\notin E$, $J_m(y)/m\to1/2$ by the eventual two-cycle.
For $y\in E$ every odd departure is from a state at least three.
Thus
$$
              1\le T^m y\le y\,2^{-m}(10/3)^{J_m(y)} .
$$
Put $\tau=1/\log_2(10/3)>1/2$. For every $b\in(1/2,\tau)$
the conditional probability that the observed proportion in
(1) exceeds $b$ converges to **exactly** $\nu(E)$ by §2 and
bounded convergence. By Fatou, the left side of (1) is at
least
$$
                         1/2+(\tau-1/2)\nu(E).
$$
This proves the equivalence. A failure at $n$ forces a gap
$\gg n^{-1-\sigma}$ in (1) by (2).

A variant gives a simpler $n^{-2}$ lower bound by mixing
adjacent periods. Independently choose an integer $j\ge0$ with
probability $1/((j+1)(j+2))$ and use $X=D(z+2^k j)$.
This keeps the conditioning event and adds exactly $j$ to
the shadow modulo $2^m$, since $3^qD\equiv1\bmod2^m$.
Thus all results about (1) hold with $\nu$ convolved with
this extra law. Its mass at $n$ is at least
$\nu(1)/(n(n+1))$. For a finite test one may cap $j$ at $k$,
losing only $O(1/k)$ in total variation. This stronger
pointwise lower bound is for the **mixture**. The argument
does not give it for the original law.

The open step is to prove the one-sided asymptotic estimate
in (1) on the specified resonant progressions. Brownian
comparisons outside an exceptional set of moduli cannot be
substituted, and ordinary convergence of almost all starts
in a different sampling measure would need its own transfer.

[si]: https://doi.org/10.5281/zenodo.20027097
[r95]: https://rstation.ai/problems/collatz/papers/95
