# Prime clusters and a Chen pair with prescribed labels on their powers

**PROPOSED written theorem.** Use [WINDOWS](WINDOWS.md),
[POLY_BILINEAR](POLY_BILINEAR.md), [SHARP](SHARP.md),
[CHEN](CHEN.md) and their named dependencies. A component
is for the positive shortcut map $T(2n)=n,\ T(2n+1)=3n+2$
under meeting at possibly different dates.

## 1. Consecutive primes with prescribed power labels

Fix any positive integer r and prescribe arbitrary components
$C_1,\ldots,C_r$. For every sufficiently large N there
are consecutive primes p and q in $[N,2N]$ such that
$$
       \boxed{\quad q-p\le246,\qquad
           p^j,\ q^j\in C_j\quad(1\le j\le r).\quad}              \tag{1}
$$
Every integer t between p and q can be required to have
$t^j\in C_j$ as well. This also applies to the longer
fixed-size clusters in [CLUSTERS](CLUSTERS.md), and to the
arithmetic progressions of copies in
[PROGRESSIONS](PROGRESSIONS.md).

More precisely, in [SHARP](SHARP.md) one may keep the
$\gg N/(\log N)^{50}$ count of starting positions n
with the 246-wide interval and the larger fused neighborhood
of base integers in $C_1$, and **add** the conditions
$$
         (n+h)^j\in C_{j,h}\qquad
                       (2\le j\le r,\ 0\le h\le246)              \tag{2}
$$
with any prescribed component for **each entry**.
The constants and the neighborhood constant can depend
on these choices. The starting position need not itself
be prime. For (1) take each row of (2) constant and choose
two consecutive primes in the interval. No particular
distance such as two is guaranteed. For the general
cluster or progression statement use the corresponding
fixed diameter in place of 246, and the same labels at
each copy in the progression.

## 2. The Chen application

Take [CHEN (1)](CHEN.md) at even X with prime p and
$m=X-p$ a prime or two distinct primes of size
at least $X^y$, $y=1/8$ or $4/25$. Besides the prescribed
components on p and m one may impose arbitrary components
on $p^2,\ldots,p^r$. In the lower bound multiply the
product of the two original densities by the product of
these additional densities. The growing fused neighborhoods
around p and m are still available. In particular if
one positive integer fails, **every sufficiently large
even X** is such a sum with $p,p^2,\ldots,p^r,m$ all
in that particular failing component.

One may also impose a finite list of labels on each
row $(p+h)^j$ at fixed distinct h, $2\le j\le r$.
Then the extra factor is the product of the row
probabilities in WINDOWS, positive for any prescribed
components. The fixed-shift assertion $m=p+a$ of CHEN
has the same extensions on the prime argument.

## 3. Applying the transfer to the sieve terms

We record a small variant of WINDOWS. At degree one
one may keep any finite list of arms allowed together
by [COARSE §1](COARSE.md), with independent ordinary
label probabilities, in place of the single base label.
Use the signed one-date kernel in COARSE §5 on the
first retained interval, rather than several evaluations
of one coalescing map. In WINDOWS §1 the higher
evaluations already converge independently of the
**entire** first-column tape and phases, so this change
does not affect them. For the degree-one arms begin the
first interval at $s>0$ and then send $s\downarrow0$
at fixed $\kappa$, extending the first retained interval
to the left for all the maps. The joint order and
tightness estimates of COARSE §2 permit this. In
particular the outward bracket widths for the first
degree can be sent to zero before refining the bins
at fixed $\kappa$, as in COARSE §5. The ordinary
normal marginals then suffice at this first landing.
All other degrees retain their positive coalescing
durations and the same bracket estimates across the
remaining gaps. The change on their initial times
has no effect in the limit. This variant includes
the two arms $p,X-p$ and the additional linear tests
of CLUSTERS.

For the assertions above insert the event just specified
into each sieve sum. We show that its extra factor is
precisely its probability under the limiting window law.
Write $E$ for the indicator of the event and P for
that probability. For normalized weights w we use
$\sum w(E-P)=o(N)$, or the analogue at X. For a
signed weight w it suffices that $w_0\ge|w|$ is
nonnegative, that $w_0$ meets the COARSE hypotheses
and that w has the bound COARSE (2). Indeed use
WINDOWS on $w_0+w$ and $w_0-w$. Both are nonnegative,
the mass upper bounds follow from $2w_0$, and both
have the required polynomial cancellation. This
argument does not apply to arbitrary positive and
negative parts without their own cancellation bounds.

* For CLUSTERS the normalized square of the Selberg sum
  and the same square on each prime event have their
  interval and dyadic upper bounds from [LOCAL](LOCAL.md).
  Use POLY_BILINEAR in precisely the modulus expansions
  of TRANSFER §3. Its unit-weight and prime versions
  give the full polynomial test. Translation of the
  summation variable by a fixed shift only translates
  the phase and the interval, which is permitted.
* For [SPLIT §2](SPLIT.md) and SHARP, the broad square
  $A^2$ off the prime test uses the unit version with
  a fixed exponent less than one. On the i-th prime
  event $2AB_i$ and $B_i^2$ have the prime modulus
  support verified there. The required dominating weight
  for the signed term is obtained from
  $$
          A^2+B_i^2\lambda_U(n+h_i)^2
  $$
  with the same normalization and congruence restrictions
  but without the prime test. Take $U(0)=1$ and its
  support in a sufficiently short $[0,\delta]$. This
  extra factor is one on the prime event. The second
  square with the added coordinate still has total
  modulus exponent below one, since $2S(y)$ for the
  scaled auxiliary vector is already strictly below
  $1/2$ by the prime support check. The unit version
  of POLY_BILINEAR and LOCAL thus give all the
  hypotheses on the dominating weight. A logarithmic
  prime weight, divided by $\log N$, only requires
  a constant multiple of the same bound.
* For [ROSSER (8)](ROSSER.md) use its dyadic and
  interval bounds and POLY_BILINEAR on its moduli.
  The terms needing marks have the form
  $a_v W H^\pm$ or a sum with an extra prime divisor
  condition. The factors $H^\pm$ and the number of
  extra prime divisors are bounded in terms of fixed
  parameters. Thus a constant times $a_v W$ with
  the same normalization is a nonnegative dominating
  weight and uses just the two tiny factors in §3
  of that note. As there, $W\omega_0$ is only an
  unmarked error. On the switched source take v
  to be the original p parameter, with the product
  source evaluated at $m=A+\delta v$. Changing the
  summation variable to m uses the reflected or
  translated polynomial phase allowed in POLY_BILINEAR.
  The mass upper bounds transfer by the same change
  of variables. This keeps the requested powers in
  the one coordinate v throughout the proof.

Hence each normalized marked main sum has its unmarked
value times P up to $o(N)$ or $o(X)$, with the same
positive P throughout each lower-bound calculation.
For CHEN use the upper bound on the unmarked error as
there and take the tiny cutoff to zero after X grows.
The strict arithmetic margins and the costs of discarding
failures of the base neighborhood and of tiny factors
are otherwise unchanged. Choose the neighborhood exponent
constant and the small-factor threshold sufficiently
small relative to the new positive margins. This gives
the required one-interval counts. The transference
argument of PROGRESSIONS §1 uses only these counts and
the retained roughness conditions, so the same argument
gives its progression conclusion.
