# How long periodic words determine the derivative weights

**PROPOSED written results.** Use [WILD](WILD.md) with
$2^{a_i}x_{i+1}=3x_i+1$ on N odd states and
$\log_2 x_0\le CN$. Suppose $k\to\infty$, $k=o(N)$.
At the modulus $2^k$ we give necessary and sufficient
conditions on all parameters of WILD (6) for changing
paths. At both $2^k$ and $3^k$ we give the same exact
test for independent Haar marks. This uses only WILD
and the ordinary branch realization in [RATIONAL](RATIONAL.md).

## 1. Classification at two

Let $\nu$ be any stationary probability measure of finite
mean on one-sided sequences of positive exponents. For
each rational odd cycle c, write $\bar a_c$ for its mean
exponent, $r_c$ for its least odd period and $\sigma_c$
for the uniform measure on its periodic exponent sequences.
The following condition on the cumulative weights $w_{c,m}$
of WILD §4 is necessary and sufficient. There are finite
nonnegative measures $\eta_c$ on $(0,\infty]$ with
$$
    \sum_c \eta_c((0,\infty])\sigma_c\le\nu,\qquad
    \boxed{\displaystyle
       w_{c,m}=\int_{(0,\infty]}\left(1-\frac1{mu}\right)_+
                                 d\eta_c(u),\qquad m\ge1 .}      \tag{1}
$$
Use $1/\infty=0$. The sufficiency allows changing simple
ordinary paths and a fixed C depending on the data. It
makes no assertion for a fixed initial state.

For necessity count starting positions of words of length
$r=r_c$ equal to a rotation of the primitive exponent word
of c. Give each such position its corresponding phase v.
On consecutive positions the phases match up, since two
rotations agreeing for $r-1$ letters must agree for r by
the equal multisets of letters. Form maximal consecutive
runs of these positions. A run of l positions therefore
gives $l+r-1$ actual exponents of the periodic word.

Except possibly at the end of the path the next exponent
mismatches. From any position i in such a run let d count
the positions of the run remaining, including i. At the
first mismatch, if the actual exponent is a and the
predicted one b, then the 2-adic valuation of the
difference of actual state and predicted phase is
$\min(a,b)$. Indeed three times that difference is
$2^a$ times an odd unit minus $2^b$ times an odd unit.
On the matched part the depth decreases by the division
clock. Thus
$$
                    v_2(x_i-v)=\bar a_c d+O_c(1).                \tag{2}
$$
The extra $r-1$ letters and mismatch have bounded cost.
For a run reaching the end, the corresponding lower
bound still holds. Dates with no match of length r
have bounded depth relative to every phase, by the
same mismatch argument, apart from $O_c(1)$ terminal
dates. At a large threshold only the indicated phase
can match, by uniqueness of the initial r letters.

Consequently for each fixed m, up to $o(1)$,
the fraction of dates at 2-adic depth at least $k/m$
in the cycle is
$$
                  \frac1N\sum_{\rm runs}
                        (l-k/(m\bar a_c))_+ .                     \tag{3}
$$
In fact only runs of length $\gg_{c,m} k$ contribute a
rounding error except at the end. There are $O_{c,m}(N/k)$
of these runs and the final one costs at most $O_{c,m}(k)$
terminal positions, negligible by the assumptions.
Give each run mass $l/N$ at $u=\bar a_c l/k$ on
$[0,\infty]$. Extract subsequential weak limits for all
cycles and remove their atoms at zero. Since the
integrand in (1) extends continuously by zero, (3) gives
exactly (1). The measure dominance follows also from
[WILD §4](WILD.md) by increasing m to infinity.

## 2. Realizing the profiles

Use stages with increasing finite lists of cycles,
approximating their measures on $(0,\infty]$ by finite
atomic measures preserving total masses. It suffices to
match (1) for increasing finite lists of m, to errors
tending to zero, by continuity of the integrands.
Remove the chosen masses of $\sigma_c$ from $\nu$.
As in [BLOCKS §3](BLOCKS.md) approximate the remainder
in finite exponent cylinders by a weighted list of finite
words repeated periodically, with bounded total weighted
mean. We now place the words on the following scales.

At each stage choose one marker exponent larger than all
letters in the listed words, including those of the cycles
monitored at that stage. Take k sufficiently large in terms
of this finite data.

* For an atom at a finite u on c use blocks of its
  primitive word repeated to length a multiple of $r_c$
  nearest to $uk/\bar a_c$. For an atom at infinity
  use lengths close to $k^2$.
* For the remainder words use repeated blocks of
  length close to $\sqrt k$, rounding to whole copies.
* After **every** block put one copy of the marker,
  even between blocks for the same atom. Use sufficiently
  many blocks of each type to make the duration fractions
  approximate the assigned masses to arbitrarily high
  accuracy, with $N/k^2$ arbitrarily large.

For fixed stage data, all the lengths tend to infinity,
and the marker costs vanishing average clock and vanishing
mass of every fixed boundary neighborhood. Thus the
mean clock stays bounded uniformly with k chosen large
enough per stage. No run for a monitored cycle crosses
a marker. A different monitored cycle cannot have long
runs inside one of the specified periodic words unless
the infinite periodic sequences agree up to phase,
since their joint period is bounded at each stage.
The remainder blocks are too short to contribute to
(3) for the monitored thresholds when k is large.
Each intended block has one run of the desired cycle
of length equal to the block length up to $O_c(1)$.
Hence (3) gives the assigned (1) in the limit.
Separately the exponent law tends to $\nu$ by the
duration fractions and the negligible boundary mass.

Realize each finite word by the binary congruence of
RATIONAL §3, choosing a large representative as there
to obtain distinct ordinary states and $\log_2 x_0=O(N)$.
No extra odd modulus is needed. A diagonal choice of
the stages, errors and scales proves sufficiency.

## 3. A common independence test for powers of two and three

For a fixed sequence of finite paths with the stated
$k=o(N)$, either of these two equivalent conditions
suffices for both primes.

1. For one of $p=2,3$, all finite mark blocks under a
   uniform character modulo $p^k$ approach independent
   Haar, independently of the empirical exponent law,
   as in [BLOCKS (3)](BLOCKS.md).
2. For every fixed primitive word of positive exponents
   and every fixed $\epsilon>0$, the fraction of dates
   in runs of its rotations of length $\ge\epsilon k$
   tends to zero. Count positions as in §1.

In fact, failure of condition 2 gives on a subsequence
a positive fraction of dates on such long runs. On
their first halves $v_2(x_i-v)\gg\epsilon k$ by
the forward matches. On their last halves
$v_3(x_i-v)\gg\epsilon k$ because the 3-adic depth
increases by one on each matched step, starting
nonnegative. Thus on a further subsequence some
$w_{c,m}$ is positive at each prime. By WILD §4
independent Haar fails for both.

Conversely if independence fails, on a subsequence
some phase v receives positive mass at depth $\ge k/m$
at the chosen prime. Consecutive such occurrences
whose division clock gap is at most $k/(64m)$ must
have an exact return word from v, by the short-word
argument of WILD §3. There are only $O_{C,m}(1+N/k)$
groups of such occurrences after splitting at larger
gaps. Thus if $\delta N$ occurrences were counted,
at least half lie in groups of $\gg_{C,m,\delta} k$
occurrences. Between the first and last in each of
these groups the actual word is periodic. The corresponding
runs cover a positive fraction of dates, so condition
2 fails. This proves the test. Bounded or very rare
periodic stretches, and the same stretches repeated
in unrelated finite samples, do not decide the fate
of any specified positive orbit.
