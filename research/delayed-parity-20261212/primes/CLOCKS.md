# Synchronizing the primes in an additive pattern on the cycle

**PROPOSED written theorem.** Use the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$, and put
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 \nu=\mu\log 2,\quad
 m_j=j\log X/\nu,\quad
 \sigma_j=\gamma\sqrt{m_j}/(2\mu).
$$
Write $d_1$ for the ordinary density of starts hitting 1.
We use [PATTERNS](PATTERNS.md), [MERGERS](MERGERS.md)
and their inputs, in particular the angular estimate of
[meetings/SPECTRUM](../meetings/SPECTRUM.md) for both
phases.

## 1. A fixed common date

Fix any real z. For every sufficiently large odd X
there are three primes $p_i$ of sizes comparable to X
with
$$
              X=p_1+p_2+p_3,\qquad
     T^{\lfloor m_1+z\sigma_1\rfloor}p_i=1\qquad(1\le i\le3).
$$
Indeed among such representations with each prime at
least $X/10$ the limiting proportion is
$$
                        (d_1\Phi(z)/2)^3,                          \tag{1}
$$
strictly positive even for z an arbitrarily large
**fixed** negative number. Here $\Phi$ is the standard
normal distribution function. One may request 2 in
place of 1 independently at each position, obtaining
the same limit. In addition, for any fixed r and
$z_2,\ldots,z_r\in\mathbb R$, one may prescribe
$$
            T^{\lfloor m_j+z_j\sigma_j\rfloor}p_i^j\in\{1,2\}
                    \qquad (1\le i\le3,\ 2\le j\le r)
$$
with one specified member of the cycle for each
index pair. This multiplies (1) by
$\prod_{j=2}^r(d_1\Phi(z_j)/2)^3$. The assertion
also applies to arithmetic progressions of any
fixed number of primes, with that number in place
of three as exponent, for example sampled among
increasing progressions in $[X,2X]$.

## 2. The general clock law

Use the prime configurations $\psi_i$ and bodies in
[PATTERNS §1](PATTERNS.md), of comparable volume with
no local obstruction. Choose a uniform prime point.
At each argument p choose a fixed finite window of
values $(p+h)^j$ as there. For each prime argument
and each degree j choose a single fixed positive
target b coprime to three, common across its shifts,
and a fixed finite quotient G of $\mathbb Z^2$.
Write $\delta_b$ for the ordinary density of starts
hitting b. At each value record a miss, or the following
data on a hit, for l the first arrival time and r the
odd count through that arrival:
$$
           \frac{l-m_j}{\sigma_j},\qquad
           \frac{r-m_j/2}{\sigma_j/\gamma},\qquad
                             (l,r)\bmod G .                         \tag{2}
$$
Within a degree at one prime argument record also
whether any two first times are **exactly** equal,
and likewise for their odd counts, on hit pairs.

In the limit all prime arguments and degrees are
independent. Within one such row run the particle
model of [WINDOWS](WINDOWS.md). More explicitly,
run independent Brownian motions of variance rate
$1/4$ from zero to time $(j-1)/\nu$ and coalescing
ones thereafter to $j/\nu$, one per shift. In
degree one take just one motion shared by the row.
Multiply the final positions by $2/\sqrt{j/\nu}$,
giving standard normal marginals U. Independently
at each distinct final position, mark a hit with
probability $\delta_b$, and on a hit use that U for
both real coordinates in (2) and an independent
uniform element of G for the last. The exact
equalities on hits are both the equality of
positions. This describes joint convergence in
law including the equality indicators. When a
fixed deadline is expressed on the normalized
scale, any finite union of interval tests is
allowed by the continuous marginals on hits.

## 3. Proof

We prove the version of PATTERNS (3) for each fixed
event in these row data, with a continuity set for
the real coordinates and with P given by §2. One
can use rectangular tests and the individual
discrete cells throughout. The transfer in PATTERNS
§§3–4 then gives the result, with the unlabelled
lower bound for normalization. When the event
depends on X, the orthogonality on each fixed
progression in PATTERNS §3 still uses (2) with X
the ambient scale. A fixed factor change to the
input interval scale changes each $m_j$ by $O(1)$
and each $\sigma_j$ by $o(1)$, which has no effect
on the normalized limits. The unscaled residues
and equality tests need no recentering.

For the positive weights and two cell laws in
PATTERNS §2, keep its entire argument through the
conditional joint bin estimate. Couple to the ideal
terminal positions independently of the cell as
in MERGERS §3. On each good selected bin the
absolute times and grades at joining agree for
all candidates, and the actual prefixes and joined
segments are above b. Thus within one ideal cluster
all the true hits coincide in both **unscaled**
totals, or all miss. This also holds at degree one,
using the common nominal input p since the shifts
are bounded. The same hitting-time tightness at
ordinary representatives used for MERGERS (3)
gives (2) with both real coordinates equal to U
up to vanishing errors on hits. Use
[TARGET (4)](../trace/TARGET.md) for the stated
targets. Distinct ideal positions in the same row
have nonzero difference almost surely on their
stratum, so equal times or equal odd counts there
have vanishing probability by the two real
approximations. This last implication uses truncation
at a small fixed separation first.

To see the residue law, the character test on the
hitting set is
$$
        f(x)=\mathbf1_{x\to b}\,
                       e(c l(x)+a r(x)),\qquad
                       e(t)=\exp(2\pi i t),
$$
zero off it. Here $(c,a)$ is rational modulo one
and corresponds to any character of G. It satisfies
$f(x)=e(c+a(x\bmod2))f(Tx)$ above b. The elapsed
time and grade phase in
[SLOPES §2](../meetings/SLOPES.md) is preserved
exactly by the counted join just used. On each
row partition stratum, approximate the density of
its distinct positions, with any fixed restrictions
on them, by a finite mixture of products of Gaussians
as in NEAR_POWERS §4. On a shared position use one
copy of the mark, combining characters if necessary.
Each distinct position has its own Gaussian profile
in the mixture. For a nontrivial character there is
no integer k with $(k+c)\gamma+a$ integral. Thus
the mean norm of its profile tends to zero in
the same iterated limit by SPECTRUM §3 and the
cell variation argument in MERGERS §3. With the
trivial character the limit is $\delta_b$. These
bounded-profile conclusions work simultaneously
across degrees by a finite union and multiplication,
even on the same cell. Fourier inversion and
inclusion-exclusion on misses give exactly §2.
Subtracting the background as in PATTERNS proves
the required orthogonality for the raw events.

Finally for $b=1$ the two-cycle alternates after
entry. At a prescribed date, state 1 is equivalent
to having visited 1 by then with matching time
parity. For state 2 use opposite parity, allowing
the additional case of a first hit at the very next
date. The latter has probability tending to zero
by the continuous real limit. Time parity is uniform
on hits independently of the normal coordinate,
so §1 follows using the three forms
$x,y,X-x-y$ and then the progression forms.
No assumption that $d_1=1$ is used.
