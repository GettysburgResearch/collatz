# Prime divisors on paths and in inverse families

**PROPOSED written results, 13 December 2026. Collatz remains
open.** The first group of notes concerns actual positive paths
with no random input assumption. The second group concerns
samples of consecutive starts, including sets specified by an
exact first visit. Their prime statistics can hold even if an
additional cycle or an escape exists.

The motivating paper was
[Lichtman, TwinGoldFqt §§4–5](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Holding a polynomial derivative fixed separates primes whose
orders are odd, then leaves a family of inputs to sum over.
On the integer side we ask which prime information survives
on actual affine branches and which factor can vary when we
keep the remainder of an integer fixed. These arguments do
not transfer the finite-field twin-prime theorem to integer
primes. See [TWINS](../TWINS.md) for the wider investigation.

## 1. On a single trajectory

Use $2^{a_i}x_{i+1}=3x_i+1$ with positive odd $x_i$,
$a_i\ge1$. A cycle period here counts odd states.

* [POWERS](POWERS.md) shows that perfect powers have
  density zero on **every** escaping path. The exponent
  may vary with the date. On a cycle of minimum s and
  period P their number is
  $O(P/\sqrt{\log s\log\log s})$, regardless of the
  maximum state. This holds also for values of a fixed
  squarefree polynomial, except for the linear obstruction
  exhibited there. The proof uses a finite Runge argument
  in [CLASSES](CLASSES.md) and Baker–Wüstholz. CLASSES
  itself gives rank at least $h-3$ modulo a prime for h
  dates in a short part of every path.
* [BALL](BALL.md) gives a test for **strict descent** using
  products of ratios of nearby states. Via Matveev it forces
  the radical after cancellation, outside two and three,
  to exceed every fixed power of $\log s$ on segments above
  s of up to $\exp((\log s)^\alpha)$ shortcut steps,
  $0<\alpha<1$. It also bounds perfect powers among
  distinct cores of an undirected graph ball. We have no
  argument forcing a violation on a nondecreasing floor.
* On N dates above s with $N\ge s^\epsilon$, take
  $H=\log_2 s$ and test dates with $x_i\le s^{2-\tau}$,
  $0<\tau<1$. For any positive fraction of N such dates
  [QUADRATIC](QUADRATIC.md) gives valuation rank
  $\gg H^2/\log H$ modulo every prime. One can select
  $\gg H^2/(\log H\log\log H)$ individual states
  independent simultaneously modulo all primes. The
  height condition is only on the tested dates. Compare
  [ORBIT](../fields/ORBIT.md) for simple paths without
  a ceiling.
* The inputs [FIBRES](FIBRES.md) and
  [SATURATION](SATURATION.md) give power savings on the
  fraction of dates in one power class or a small
  generated subgroup modulo powers, using the rotation
  and interpolation argument of [G26](../grid/SHORT_PERIODS.md).
  [PRIVATE](PRIVATE.md) uses a weighted larger sieve to
  find primes private to a single state even among all
  columns of a window. There are versions for irreducible
  polynomial values and comparisons at separated dates.
  All three apply to primitive cycles with exceptions
  measured against a full lap.

## 2. Sampling a prescribed terminal event

Use the shortcut $T(2v)=v,T(2v+1)=3v+2$, write $Q_n$ for
the odd count and $Y=(Q_n,T^n)$. On $N=2^L$ consecutive
positive integers $I=[A,A+N)$ one may condition on **any**
event in Y of probability at least $L^{-D}$ for fixed D,
with
$$
                n\ge\left\lfloor
            \frac{L-40\sqrt L\log_2 L}{1-(\log_2 3)/2}\right\rfloor.
$$
Write X for the resulting input and U for an independent
uniform integer in I. Unless specified, take $A\le CN$.
Every note gives its exact assumptions, including any
more general range and extensions to weights.

**What can be read from the factors?**

* [TRANSCRIPT (2)](TRANSCRIPT.md) compares the joint law
  of $(Y(X),X/p_k(X))$ with $(Y(X),U/p_k(U))$ in total
  variation up to $O(L^{-1/8+\epsilon})$. Here $p_k$ is
  the kth largest prime factor with multiplicity for any
  fixed k, using zero cofactor on exhaustion. In particular
  one can reveal the entire factorization except the largest
  prime while retaining the terminal pair. [ERASE](ERASE.md)
  supplies the signed counting argument. [LOCATION](LOCATION.md)
  retains also an interval and a residue of the erased prime.
  TRANSCRIPT allows the rank and shift to be chosen from
  Y itself. Its arbitrary prime labels use a local comparison.
* [DIVISION](DIVISION.md) gives a prime quotient asymptotic
  averaged over large divisors with absolute errors.
  [SIGNS](SIGNS.md) deduces Möbius and Liouville cancellation,
  squarefree density and a joint law for the multiset of prime
  exponents. [SIEVE](SIEVE.md) gives near full level for
  divisors with all prime factors large and bounded overlap.
  [FACTORS](FACTORS.md) transfers the individual labels of
  primes above $N^\alpha$ for a primitive affine expression
  of size at most $N^{1+o(1)}$, with the Poisson–Dirichlet
  law for normalized logarithms.
* [BURGESS](BURGESS.md) allows arbitrary A. After seeing Y
  and the initial k parity decisions, choose states through
  date k and read multiplicative characters at fresh primes.
  With the size and index conditions there, the answers
  are independent uniform cosets in joint law up to a
  vanishing error. The prime product can reach
  $(N/2^k)^{4-\sigma}$ for any fixed $0<\sigma<1$.
  The argument gives a proof of the needed mixed Burgess
  estimate and uses [fields §4](../fields/README.md).

**Primes and exact clocks.**

* [EVERY](EVERY.md) gives a prime number theorem with
  relative error $O(L^{-1/8+\epsilon})$ on each such
  event E. Moreover $\gg |E|/L^{50}$ intervals
  $[x,x+246]$ contain two primes and the whole
  $\exp(c\sqrt{L/\log L})$ neighborhood of x belongs to E.
  [PRIMES](PRIMES.md) gives a prime asymptotic farther out
  at $A\le N^{1+\tau}$ for $0\le\tau<13/47$.
* [HITS](HITS.md) and EVERY apply to the full set first
  reaching y at date t with exactly j odd departures,
  $3\nmid y$, $y\le t^B$ and $|j-t/2|\le C\sqrt{t\log t}$.
  This includes y equal to one. [CLUSTERS](CLUSTERS.md)
  gives a larger neighborhood $\exp(c\sqrt t)$ on central
  grades $|j-t/2|\le C\sqrt t$ with fixed y.
  [CELLS](CELLS.md) gives large families with private
  primes in a strict record cell.
* [CARRIES](CARRIES.md) uses the actual integer offset
  $D(w)$ in $2^tT^t x=3^j x+D(w)$ on a parity word w.
  For strict words of the grades in HITS, prescribe **any**
  unit residue of $D(w)$ modulo $3^j$. The remaining
  quotient has a prime asymptotic and bounded prime
  gaps inside long strings of realized quotients. None
  of the gap claims prescribes gap two.

## 3. Proof inputs and replay

The common analytic device is [SPARSE](SPARSE.md). It
compresses the Fourier mass relative to the size of a
terminal event using high moments of fusion failures on
disjoint parity blocks. [PREFIX](PREFIX.md) gives relative
control of an early binary word. These use
[INTERVAL](../trace/INTERVAL.md), [FUSION](../probe/FUSION.md)
and [PROGRESSIONS](../local/PROGRESSIONS.md), including
their inputs such as Tao's Proposition 7.3.

For the prime cluster transfer see
[CELLWEIGHT](CELLWEIGHT.md) and [MAYNARD](MAYNARD.md)
for one strict cell, then [MAJORANT](MAJORANT.md) and
[STRIP](STRIP.md) for the rate in EVERY.
[SHORTBV](SHORTBV.md) records the distribution estimates
on long subintervals, using Timofeev and Guth–Maynard.
The 246 conclusion uses the prime sieve and finite
certificate of [SHARP](../primes/SHARP.md), with its
dependencies. The growing neighborhoods also use the
mixed family estimate cited in
[TRANSFER §4](../primes/TRANSFER.md).

Run the finite checks here with assertions enabled.

```sh
for file in check_*.py; do python3 -B "$file" || exit 1; done
```

For example `check_cells.py` finds that 8291, 8292 and
8293 already agree in grade and state at step 8, and
first visit one at step 29 with ten odd departures.
The endpoints are prime. The scripts exercise finite
identities and examples. They do not verify the proposed
asymptotic theorems or exclude a Collatz failure.
