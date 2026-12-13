# Strict-majority starts and the ordinary failure density

**PROPOSED, source-qualified written arguments. Universal convergence
remains open.** We use the positive shortcut map \(T(2u)=u,\ T(2u+1)=3u+2\).
Let \(Q_j\) count odd departures through j steps, \(R_j=2Q_j-j\)
and \(D_j=22j-35Q_j\). All tests concern true ordinary trajectories.
The cited sources below are exploratory written work. No new Lean
verification is claimed here.

## Main finite tests

[One octave](OCTAVE.md) proposes that the fraction of the octave
\([2^m,2^{m+1})\) satisfying
\[
   R_j>0\quad (1\le j\le10m),\qquad R_{10m}\ge m
\]
is \(\sqrt{\nu/(2\pi\log2)}\,d_E/\sqrt m+o(m^{-1/2})\).
Here \(\nu=\tfrac12\log(4/3)\) and \(d_E\) is the ordinary
density of starts missing 1. Under the stated inputs any failure
forces \(d_E>0\). A saving to little-o on a subsequence is sufficient.
The leading term also holds on every prescribed class modulo an
odd integer \(2^{o(m)}\). The proof transfers an elapsed-time
martingale limit on previous records to a uniform source octave.
An adaptively selected block allows an ordinary progression
comparison even at the rare \(m^{-1/2}\) ballot scale.

[One extra odd step](ONE_EXCESS.md) gives a different, thinner
test averaged over \(M\le m<2M\). Stop at the first D maximum
through \(10m\) steps. The word ending there must have strict odd
majority throughout and finish with **exactly one** extra odd
departure. With the stated unit, height, time and subsequent
trajectory restrictions, the average fraction over m has scale
\(M^{-3/2}\) in the presence of failure, and little-o of that scale
otherwise. The proof also shows why simply ruling out realization
of the core words at tiny targets cannot succeed. **Every** fixed
target prime to three at least 3, even 4, supports the full count
order with its target factor if one ignores the subsequent orbit.
The analytic input for this second route is RC alone.

[The integrated clock law](FINITE_CLOCK.md) studies \(R_j\ge\phi j\)
up to \(c\log x/\nu\) for fixed \(c>1\). The limiting harmonic
mass with normalization \(2\phi/\nu\) is
\[
               d_E+(1-d_E)(2/c-1/c^2).
\]
The second term comes from convergent starts. At \(c=2\)
the outstanding upper bound is \(3/4\). The mechanism is a
Brownian last minimum in reversed time, with the remaining delay
on the standard pair determined by the depth of that minimum.

## Unbounded trajectories and common return times

[Common return times](PACKETS.md) treats escape separately from
extra cycles. For every sufficiently small fixed \(h>0\), take one
octave \(K\le k<2K\) and prescribe **any** class mod \(D\le K^h\).
An escaping orbit would supply \(\asymp\log K\) different high
targets v along that orbit such that for a positive proportion
of k in the class, \(\gg\log K\) of these targets have
\[
             T^t(kv)=v,\qquad t\le 2K^h
\]
by simple paths with correction product bounded away from 0 and 1.
They occur in groups of at least \(c\sqrt{\log K}\) distinct targets
sharing both time and grade. If every orbit is bounded all qualifying
targets are bounded. The proof uses a window before a first upward
crossing and counts first arrivals over varying clocks, including
the dependence on prescribed binary digits. It adds the neighborhood
bound SHARP cited in that note to RC and LP. Section 8 still gives
unbounded group sizes with the time cap reduced to
\(2\exp((\log K)^{1/3+\epsilon})\) for any fixed
\(0<\epsilon<1/6\).

A control in §7 shows why uniform asymptotic independence of
first-arrival times would be too strong. Even at target 4,
nonsmooth rational slope ratios with polynomially growing heights
can give a positive-probability diagonal atom after centering and
scaling. The later return to the large targets is essential here.

## Large trit increments and their number

[Refining the trit address](SIBLINGS.md) studies the positive
increments \(\Delta_j=W_{j+1}-W_j\) of the geometric-gap trit
densities in [INCREMENTS](../harmonic/INCREMENTS.md). It gives a
uniform comparison with the maximal individual inverse slope,
using LP and the exact affine intercepts. Sections 5–6
require only one prescribed neighboring block in the test.

Count pairs \(3^l\le j<3^{l+1},\ 1\le y\le3^j\) with
\[
          \Delta_{j+l}(3^j+y)\ \ge\ \epsilon\,y(3/2)^l .
\]
The proposed upper bound is
\(O_\epsilon((1+l)^{\lfloor\log_2(C/\epsilon)\rfloor})\)
with absolute C. If all orbits are bounded the count eventually
vanishes for each positive threshold. If an orbit escapes then,
for some fixed \(M>0\) and **every** fixed integer \(R\ge0\),
the count at \(\epsilon=2^{-R-2}M\) is \(\gg_R l^R\).
Even a polynomial degree independent of the threshold would
therefore exclude escape. To obtain the lower bound we use the
known negative fixed point \(-1\), placing extra halvings at
selected dates along its trit representation. To obtain the
upper bound we truncate at a common run of unit gaps.

Section 7 uses Yu's 3-adic logarithm theorem for **unconditional
decay** of the scaled increments \((2/3)^l|\Delta_{j+l}(3^j+y)|/y\),
uniformly in \(1\le y\le3^j\), when l grows faster than every
power of \(\log(2+j)\). This still leaves the logarithmic depth
needed in the count above.

Section 8 treats the moving threshold \(\epsilon=l^{-a}\),
for any fixed \(a>0\). The log of one plus the count has
upper bound
\[
          (a/\log2)\big((\log l)^2-\log l\log\log l\big)
                                  +O_a(\log l).
\]
This still holds if each pair can use any greater precision
and either sign. On escape the original positive test would
attain both terms. This moving-threshold test gives a sufficient
upper-bound target without assuming a rate on the bounded orbits.

### Exact maxima and ranks

[The peak](PEAK.md) proves that both \(W_l\) and \(\Delta_l\)
have their maximum at \(-1\) at every depth. This part has an
integer certificate and uses no ordinary mixing hypothesis.
Writing \(c=\lim_l (2/3)^l\Delta_l(-1)\), one has \(1/2<c<3/4\).
With the LP input, the largest refinement above a given positive
integer is c times its largest normalized inverse slope times
a factor in \([1,2]\), up to an error smaller than any power of
the extra depth. This factor sums synchronized precursors among
the integers \(2^d(x+1)-1\).

[Ordered entries](RANKS.md) separate the individual slope
from those additional precursors. Put
\[
 M=\sup_{x>0\ {\rm odd}}\frac1x
      \prod_{\substack{n\ge0\\T^n x\ {\rm odd}}}
                 \frac{3T^nx}{3T^nx+1}.
\]
Sort \((2/3)^l[\Delta_{j+l}(3^j+y)]_+/y\) over the pairs above
in decreasing order. For every \(1\le R\le a\log l\),
the entry of rank \(\lceil\binom lR/2\rceil\) multiplied by
\(2^R\) tends uniformly to \(3cM/2\). The factor \(3/2\) comes
from two gap words sending \(-1\) to the same dyadic. The same
limits hold if each pair can choose a deeper positive probe.

Consequently, for the count \(N\) at \(\epsilon=l^{-a}\), subtract
the displayed two leading terms from \(\log(1+N)\) and divide by
\(\log l\). This is bounded on escape and tends to \(-\infty\)
if all positive orbits are bounded. This strengthens the sufficient
condition in SIBLINGS §8 to a two-way test.

### Recovering a prescribed input and date

[Two extra halvings](DECODER.md) give a translated trit array
whose mass, up to a rapidly decreasing error in sum norm, is
concentrated on the true pair \((Q_n(x),T^n x)\) with weight
\((3c/8)U_n(x)/x\). This holds uniformly for \(n\ge\sqrt l\)
and odd \(x\le 2^{\lfloor\sqrt l\rfloor}\). The stronger
version uses \(L=\lfloor l/1024\rfloor\) and covers all odd
\(x\le2^L,\ n\ge1\), with an elementary exponential error
when \(n\le e^{0.4l}\). At an explicit
date \(n_l(x)\in[3^l,3^{l+1})\) for each \(3\nmid x+1\)
one can use the same neighboring block \(3^j+y\).

For the sum of absolute normalized increments in the strip
\(1\le j\le n,\ 2^{-\lfloor\sqrt l\rfloor}\le3^j2^{-n}/y\le1\),
the maximum over these selected dates through any slowly growing
source cutoff tends to \(3cM/8\). The sum over such dates
for \(x\le l^a\), divided by \(\log(l^a)\), tends to
\(c\bar U/8\), with \(\bar U\) the logarithmic mean of the
infinite survival product. Only polynomially many of the
exponentially many dates are used.

At \(l=n^2\), the source-dependent translate in DECODER §5
also gives a threshold test for **every failure**, including
additional cycles. The elementary estimate recovers the exact
endpoint and grade as the unique peak, for all odd
\(x\le2^{n/2}\) for sufficiently large n. Under the cited
ordinary counting inputs, the fraction passing the total-mass
threshold through \(2^{n/10000}\) tends to \(d_E\).

## Supporting arguments and first missing step

[Small positive drift](SMALL_DRIFT.md) derives the two bounded
martingale correctors from the signed arrays in RC, computes the
uniform small-drift cone expansion and gives the ternary weight.
[The parity gap](PARITY_GAP.md) removes this weight on the rare
all-time root set using LP. The proof of OCTAVE can also be read
directly with the abbreviated dependency list in its §1.

The region past the coarse record is where the two ordinary
possibilities differ. Up to that date the path limits are common.
A proof still needs a sharp upper bound on the starts with persistent
late odd excess or another argument forcing \(d_E=0\).
Treating all \(10m\) bits as independent on one m-bit octave
has no justification. A further necessary check on any proposed
argument is that it preserve the core-word counts at the standard
target 4.

* **RC.** [PR 231, signed record estimates, weights and ordinary counts](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
  including the stated local trit and counting inputs.
* **LP.** [PR 225, local progression comparison (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
  including its cited mixing inputs. All uses of LP here retain
  the prescribed odd modulus and actual endpoint with grade.

## Reproduction and limits

All eight standard-library scripts were executed from this directory.

~~~sh
python -X utf8 -B check_cones.py
python -X utf8 -B check_octave.py
python -X utf8 -B check_one_excess.py
python -X utf8 -B check_packets.py
python -X utf8 -B check_siblings.py
python -X utf8 -B certify_peak.py
python -X utf8 -B check_ranks.py
python -X utf8 -B check_decoder.py
~~~

* [Record controls](check_cones.py) checked 98,292
  source/slope combinations, including 5,070 reversed-minimum
  ties and 1,114 stopped roots. The exact Haar checks covered
  24 combinations of length and slope.
* [Octave controls](check_octave.py) compared direct iteration
  and independent binary lifting on every octave \(m=2,\ldots,16\).
  At \(m=16\) there were 6,435 native strict words, 2,737 unbroken
  through \(10m\), and 833 also passing the final count. All 833
  were found to reach 4, including 589 by date \(10m\).
  Thus the event is an asymptotic population test.
* [One-excess controls](check_one_excess.py) compared forward and
  inverse counts on 288 target/length pairs, and tested the terminal
  cut on 14,256 first passages, including 8,123 nonempty cuts.
* [Return controls](check_packets.py) checked 63,500 progression
  lifts and 40,946 normalized first arrivals at 4. On the ten-target
  all-odd segment in the script, 2,825 of the 4,096 multipliers
  gave at least three arrivals with common shifted time and grade.
  The pair at indices 7 and 8 shared them for 654 multipliers.
* [Trit refinements](check_siblings.py) checked 432 exact
  refinement identities, 9,739 inverse paths at 532 prescribed
  targets, and 1,584 raw dates, of which 823 cut a gap before
  its odd endpoint. The negative-address controls covered 167,950
  words, 120,986 outputs grouped by depth and 159 sparse lifts.
  The partial numerator identities covered 3,279 gap words.
* [Peak certificate](certify_peak.py) proved
  \(f_{16}(-1)\le3139757017/2147483648\) by integer upper rounding,
  and checked the exact rational inequality \(b_3\le(107/200) f_3\).
* [Rank controls](check_ranks.py) inverted 46,116 shifted targets
  at depths 21, 28 and 35 under the specified excess caps. They
  found exactly the 1,281 expected ties with separation at least
  seven, as well as the distinct collision at distance six used
  as a control.
* [Two-position controls](check_decoder.py) checked 64,500 raw
  ratio steps, 16 single-extra collisions and 3,328 signed
  shifts at each of two depths. The smaller example had one
  additional collision, the larger had none under its excess cap.

These finite controls do not test the analytic inputs, distributional
limits, constants in the limiting bounds, or conjecture.
