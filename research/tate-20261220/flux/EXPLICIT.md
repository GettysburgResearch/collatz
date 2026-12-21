# Explicit switch inequality and conversion to cycle length

**PROPOSED written corollary of [Scales](SCALES.md).** All logs
below are to base two except the two natural logs in the published
subspace count. This note tracks constants for auditability. The
result is asymptotic in usefulness.

Let $P$ be the least period of a positive shortcut cycle with
$m$ local minima. For every $k\ge2$ set
$$
  L=(100k)^8,\qquad E_k=2^{104+44k} k^{24},\qquad
  J=\lfloor\log(P-1)\rfloor.
$$
Then, in the range of the explicit logarithm estimate in §3,
$$
 \boxed{\displaystyle
  2m\ \ge\ k\left(J-E_k-
   \left\lceil\max\{(k+2)\log L,\,
             \log(8(12+15\log P))\}\right\rceil\right).}          \tag{1}
$$
In particular along any unbounded sequence of such periods,
$$
     \liminf\frac{m}{(\log P)(\log\log P)}\ge\frac1{88}.           \tag{2}
$$
This does not assert the existence of such a sequence.
It gives a concrete coefficient in the subexponential bound of
[Cycles](CYCLES.md). There is no claim of useful small-cycle
exclusions from these large constants.

## 1. Number of exceptional lengths

Use the notation of Scales §§1–3. The bound in Scales (2) may be
taken to be $E_k$.

* In dimension $d$ we have $dB/h\le 1/50$. In normalized units
  the range of the internal 2-adic valuations is at most one.
  Their total variation is at most one by monotonicity.
  The internal 3-adic valuations in log units have range at most
  one after normalization. They are a monotone sequence plus
  errors of magnitude at most $2B/h$, so their variation is at
  most $1+4dB/h\le2$. At infinity the remaining term after removing
  these two contributions has variation at most $dB/h$. Including
  the first coordinate (cost at most two) thus gives variation
  at most eight at each place. Rounding as in Scales gives at
  most nine.
* For each rounded list the initial entry has at most
  $512d+1\le2^{10}d$ choices. In mesh units the absolute differences
  have sum at most $2304d$. Padding with a zero, the number of
  possible lists of magnitudes is at most
  $\binom{2305d}{d}\le(2305e)^d<2^{13d}$. The signs cost at most
  $2^d$. The three lists thus cost at most $2^{30+42d}d^3$.
  Adjusting to the prescribed exponent sum is deterministic.
* The number of subspaces per system in
  [Evertse–Ferretti (3.10)][EF] is at most
  $$
   10^9 2^{2d}d^{14}64^3
      \ln(192(d+1))\ln(64\ln(3(d+1)))\le 2^{66+2d} d^{16}.
  $$
  Each log factor is bounded by $2^9 d$. Here we use
  $R=d+1,\ D=1$ in the terminology of that theorem.
* By the hyperplane proof of Scales §3 take
  $b=1+\lceil\log(10L^{k+1})\rceil\le100 k^2$.
  This costs at most $d^2 b$ lengths per subspace. Summing
  over at most $k$ dimensions gives at most
  $100\cdot 2^{96+44k} k^{24}$ lengths. The initially discarded
  lengths number at most $1+(k+4)\log L\le200 k^2$.
  The sum fits inside $E_k$.

## 2. One finite path

Suppose the states of launch $x$ are distinct through date $2^J$.
For any positive integer shift $p$, the number of mismatches
within its first $2^J$ bits is at least
$$
        k\left(J-E_k-
         \left\lceil\max\left\{
          \log p+(k+2)\log L,\
          \log(8\log(x+1))\right\}\right\rceil\right).            \tag{3}
$$
A negative right side gives only the trivial bound.
For every integer $j$ from the displayed ceiling to $J-1$,
$h=2^j$ satisfies $p\le h/L^{k+2}$ and
$$
 \log(T^h x+1)\le h\log(3/2)+\log(x+1)<3h/4.
$$
At each nonexceptional length the window $[h,2h)$ needs at least
$k$ mismatches by the cutting argument. These windows are disjoint.

[Cut.lean](Cut.lean) verifies the finite cutting and summation
step for any finite set of admissible windows, assuming a bound
on the number admitting the indicated cuts. The cut convention
allows redundant boundary cuts. Restrict the cut set to the
interior of the window, which can only decrease its size. Then
the comparison condition is exactly periodicity inside each
piece, using its length as period if shorter than the shift.
The theorem `CutCount.cycleBound` also verifies the conversion
to twice the number of cyclic even-to-odd transitions. The
exceptional count and the choice of windows are outside Lean.

## 3. Closing the calculation

For a cycle take $p=1$ and the minimum launch $x$. For $q$ odd
departures use the bound of Rhin as quoted in
[Simons–de Weger, Lemma 12][Rhin] in its nontrivial-cycle setting,
$$
         P\ln 2-q\ln 3>\exp(-13.3(0.46057+\ln q)).
$$
[Cycles §2](CYCLES.md) gives
$x<\tfrac13\exp(13.3\cdot 0.46057) q^{14.3}$, hence
$\log(x+1)\le12+15\log P$. Only sufficiently large periods are
needed. There are at most $2m$ internal switches, giving (1).

For any fixed $0<\eta<1$, choose
$k=\lfloor (1-\eta)(\log J)/44\rfloor$. For all sufficiently large
$J$ we have $k\ge2$, $E_k=o(J)$, and the explicit ceiling in
(1) is $o(J)$. Divide by $2\log P\log\log P$ and then let
$\eta$ decrease to zero. This proves (2).

The same computation in (3) for an escaping launch gives
liminf at least $\delta/44$ for the mismatch count divided by
$\log N\log\log N$, simultaneously for all $1\le p\le N^{1-\delta}$.
Take $J=\lfloor\log N\rfloor$. The factor two in the cycle estimate
converts switches into minima.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
[Rhin]: https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf
