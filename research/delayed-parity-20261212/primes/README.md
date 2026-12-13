# Primes, powers and simultaneous Collatz labels

**PROPOSED written results. Positive Collatz remains open.**
Use $T(2n)=n,\ T(2n+1)=3n+2$. Two starts have the same
component when their trajectories intersect, allowing different
dates. Write d for the ordinary probability distribution on
components. Its existence, total mass one and strict positivity
on every nonempty component are inputs as in
[APPLICATIONS](../slopes/APPLICATIONS.md). These are research
notes with dependencies, including earlier written proposals.
The finite programs below check individual inequalities.

## What can decide the original question?

* For v uniform up to X among integers or primes, at date
  $\lfloor 2\log X/\nu\rfloor$, $\nu=\tfrac12\log(4/3)$,
  [MERGERS](MERGERS.md) predicts that the trajectories of
  $v^2$ and $(v+1)^2$ agree with limiting probability
  $1/2+D_2/12$, where $D_2=\sum_C d(C)^2/p_C$ over
  periodic components of periods $p_C$. The maximum
  **13/24** is equivalent to Collatz. At $\lceil14\log X\rceil$
  the corresponding maximum is **3/4**. Agreement with
  identical odd counts already contributes exactly $1/2$
  in either limit, independently of the answer.
* [NEAR_POWERS](NEAR_POWERS.md) gives the joint component
  law of consecutive squares. Half the time the two
  labels are one shared draw, half the time independent.
  If one integer fails, then **almost every window of
  squares of any diverging length** contains a failure,
  even with a prime starting index. Proving a positive
  upper proportion of all-success windows along one
  sequence would suffice.
* [DYADIC_PRIMES](DYADIC_PRIMES.md) gives a test for one
  fixed n. Restrict primes p in $[N,2N)$ to residue 1
  modulo $2^{\lfloor(\log_2 N)/5\rfloor}$. The visiting-5
  indicators at p and $p+n-1$ disagree with limiting
  probability zero if n reaches 1, and with a strictly
  positive constant otherwise. No small disagreement bound
  on this sparse class is obtained.

The missing step in each case is a bound that rules out the
exceptional outcome. Positive mass on the standard component
by itself cannot furnish such a bound.

## What a hypothetical exceptional component would contain

The following statements hold for **any** fixed components
if the indicated proofs and dependencies are correct.

| Question | Proposed conclusion |
| --- | --- |
| Can two consecutive primes in that component be close? | [SHARP](SHARP.md) gives a gap of at most **246** in each sufficiently large octave, with a common state and odd count throughout a much larger neighborhood. [CLUSTERS](CLUSTERS.md) gives any fixed number of consecutive primes in bounded length. |
| Can one prescribe the components on powers of the primes too? | [SIEVED_POWERS](SIEVED_POWERS.md) allows independent choices per degree on all powers in a fixed list and also arbitrary labels at all higher-degree positions between the primes. |
| Can the same prime pattern repeat? | [PROGRESSIONS](PROGRESSIONS.md) gives arithmetic progressions of copies of a consecutive-prime cluster. [PATTERNS](PATTERNS.md) gives any string of labels on an arithmetic progression of primes, with the full asymptotic for pairwise nonparallel linear forms. |
| Can the primes have specified parity histories? | [DYADIC_PRIMES](DYADIC_PRIMES.md) allows any compatible history up to one fifth of the binary length. [THREE](THREE.md) gives a three-prime sum with those histories and the prescribed components for every sufficiently large compatible odd target. |
| How close to binary Goldbach or a fixed shift? | [CHEN](CHEN.md) gives a prime and a prime or two distinct primes, each factor at least $X^{4/25}$, for every large even sum X. For a fixed nonzero even shift both values can be in any one prescribed component. |
| Can every divisor receive a label? | [DIVISORS](DIVISORS.md) gives independent ordinary labels on all nontrivial divisors of $(p_1\cdots p_k)^r$ for independent primes from comparable-log octaves, with k and r fixed. |

## Proof map

The original prompt concerned [Lichtman's divisor-sum
argument](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
See [TWINS](../TWINS.md) for the finite-field setting. The
integer adaptation expands a **sieve weight** on one side,
keeps actual primality on the other, and splits the divisors
inside the bilinear sum. It gives neither integer twin primes
nor binary Goldbach with two primes for every even target.

* The sieve path starts with [LOCAL](LOCAL.md) for local
  domination and [BILINEAR](BILINEAR.md) for cancellation.
  [TRANSFER](TRANSFER.md) combines these with the dynamical
  inputs. [SPLIT](SPLIT.md) measures how well a modulus
  can split by the largest gap between its subset sums
  in logarithmic coordinates. [SHARP](SHARP.md) refines
  the variational witness. [ROSSER](ROSSER.md) is the
  different sieve transfer for [CHEN](CHEN.md).
* The more general [COARSE](COARSE.md) removes local
  domination on very short intervals. [POLYNOMIALS](POLYNOMIALS.md)
  treats different degrees, and [NEAR_POWERS](NEAR_POWERS.md)
  and [WINDOWS](WINDOWS.md) treat shared leading terms.
  Above the scale of a difference the two paths use independent
  Brownian increments. Once the projected difference vanishes,
  they use a common coalescing process. The landing argument
  reads the actual labels and [MERGERS](MERGERS.md) retains
  both clocks.
* [POLY_BILINEAR](POLY_BILINEAR.md) combines the polynomial
  tests with the sieve. [NIL](NIL.md) controls exceptional
  frequency scales for a nilsequence twist, leading to the
  Green–Tao application in [PATTERNS](PATTERNS.md).
  [CLOCKS](CLOCKS.md) gives the joint law of first visits in
  those configurations. For example every large odd target
  is a sum of three primes all at state 1 on the same
  specified critical date.
* The product path starts with [PRODUCTS](PRODUCTS.md)
  and its local second moment. [ALL_PRODUCTS](ALL_PRODUCTS.md)
  removes the size imbalance using COARSE. [DIVISORS](DIVISORS.md)
  proves the many-variable version for all exponent patterns.

## Exact controls

From this directory run the following commands, optionally
also inserting `-O` after `python3`.

~~~sh
python3 check_clusters.py
python3 check_246.py
python3 check_chen.py
python3 check_squares.py
~~~

The first checks the 282-span precursor, including subset
gap and congruence identities. The second checks a 50-point
admissible tuple and certifies a lower score of at least
$4.002425771$ against the required $4.002$. The third
checks rational lower bounds $7/50$ and $1/100$ at the
two Chen thresholds. The last program compares block iteration
with direct iteration and reports finite square probes.
Agreement of these controls cannot
verify the asymptotic dynamics or the externally cited
analytic results.
