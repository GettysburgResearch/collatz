# Many clocks must work on the same dates

**Proposed written strengthening of [SHIFTS](SHIFTS.md).** Use its
hypothesis of common mass and choice of orientation, with
\(C=c/u\) in that orientation. Fix the same small \(\lambda\), put
\(m=\lfloor\lambda n\rfloor,\ \nu=\log2-\frac12\log3\), and use
integer dates
\[
              \mathcal I_n=[n/\nu-m,n/\nu)\cap\mathbb Z.
\]
For each \(0<\delta<1/10\), there exist constants B and \(c_0>0\)
such that **for all sufficiently large integers n**, at least
\((1-\delta)m\) dates \(a\in\mathcal I_n\) have at least
\(c_0\sqrt n\) distinct integers b satisfying
\[
  |b-a/2|\le B\sqrt n,\qquad
  \operatorname{dist}(C2^a3^{-b},2^{\lfloor n^{1/4}\rfloor}\mathbb Z)
                        \le n^{20}.                                \tag{1}
\]
Here a,b denote **remaining** time and count, not roots.
One may replace \(1/4\) in (1) by any fixed exponent below \(1/2\).
Thus the tests are necessary on a positive fraction of the clocks in
a diffusive strip, simultaneously at most dates. This conclusion
by itself does not exclude any particular nonzero C.

## 1. What gives coverage on a single path

We record a slight change to [TRACK §§1,3](TRACK.md). In its (1)
replace the bound \(m^{2/3}\) on departures from zero by
\(m^{1/2+\zeta}\) for arbitrary fixed \(0<\zeta<1/4\). Indeed the
p-th moment bound there gives any requested polynomial accuracy
by increasing p. The translated empirical windows still lose
\(o(m)\) dates. Take \(0<\chi<1/2-\zeta\) and
\(L=\lfloor n^\chi\rfloor\). Use the scales and actual b-root
landings \(y\) of SHIFTS, whose remaining clocks are s,j. Write
\[
                   a=s-t,\qquad b=j-Q_t(y)
\]
at forward date t from y. Work on the Haar enlargement with
\(Y=3^G w+r_0\) as in TRACK.

For a selected grid arm, consider its dates of equal grade with Y
between \(s_0\) and m. Except on the polynomially small events
of TRACK, all but
\(O((1+m^{1/2+\zeta})(1+L))=o(m)\) of those dates begin at
least L consecutive departures of equal grade and parity. Indeed
only the last L dates in each run and mixed departures at zero
need to be lost. On every such beginning, the integer
displacement of the two states at t is divisible by \(2^L\) and
within \(2m^{12}\) of \(C2^a3^{-b}\), by the centered residual
calculation in TRACK. This is the second inequality of (1).

In particular, fix \(0<\delta'<1/10\). The joint upper bound (3)
of TRACK applies with \(\delta'\) on imposing the **failure** of
the following event on the Y-prefix:
\[
 \#\{0\le t<m:\operatorname{dist}
       (C2^{s-t}3^{Q_t(Y)-j},2^L\mathbb Z)\le n^{20}\}
                         \ge (1-\delta')m .                        \tag{2}
\]
No assumption about the existence of another path at the same
scale is necessary. Indeed under failure the positive sign-product
sums in TRACK (4) lose at least \(\delta'm-o(m)\) on the tested
prefix, exactly as in that proof. The exponential supermartingale
uses unrestricted trajectories, and its lower bound at the end
is needed only on the event being estimated.

## 2. A sparse choice argument

Suppose the asserted conclusion fails for some \(\delta\).
For each i use \(B=i,\ c_0=i^{-10}\) to choose an arbitrarily large
violating \(n=n_i\), meeting also all the growth and PR195 precision
conditions of [CURVATURE §1](CURVATURE.md). Call the set of
violating dates \(\mathcal B_i\). It has size \(>\delta m\).
Choose \(\delta'=\delta/4\) and the parameters of SHIFTS with
that tolerance. In particular
\(D\asymp\sqrt{n\log i}\),
\(n_-=n-O(\sqrt{n\log i})\), and all the candidate pairs s,j
on each enlarged band satisfy
\[
          |s-n/\nu|+|j-n/(2\nu)|=O(\sqrt{n\log i}).
\]
The overshoot band index is \(O(\log n)\), absorbed above.
On a Haar prefix the maximal binomial inequality permits us to
require
\[
             |Q_t(Y)-t/2|\le i\sqrt n/2 \quad(0\le t\le M)
\]
at cost \(O(e^{-c i^2})\). As always Y is marginally Haar since
its coefficient is odd. Hence every t counted in (2) satisfies
the first bound of (1) with \(B=i\) for large i.

For fixed s,j, the dates \(s-t\) with \(0\le t<m\) differ from
\(\mathcal I_n\) by only \(O(\sqrt{n\log i}+1)=o(m)\) dates.
If (2) holds, at least \(\delta m/3\) of its successful t
therefore have \(s-t\in\mathcal B_i\) and \(t\ge\delta m/4\).
For each such possible t, already fixed before reading the bits,
\(Q_t(Y)\) has binomial point masses \(O_\delta(1/\sqrt n)\).
The allowable values for this count number less than
\(i^{-10}\sqrt n\), by the definition of \(\mathcal B_i\).
Taking expectations of the number of these successes and applying
Markov gives
\[
                         \Pr((2))\ll_\delta i^{-10}.                \tag{3}
\]
This uses no independence between dates. No grid arm or first-root
clock is selected in this count.

## 3. Applying the endpoint estimate

Repeat SHIFTS §2 on each enlarged progression. For the part where
(2) fails, the entire argument there is unchanged by §1 above,
including the small-centered-count alternative that uses the
enhanced estimate for the remaining clocks. On the part where
(2) holds, use (3) on the M-bit prefix, ignoring all further
prefix tests. A fixed parity class of w costs at most a factor
of two, and the incomplete-period error is exponentially small.
Use the ordinary \(O(n^{-1/2})\) local visit estimate for the
remaining exact clocks on the endpoint progression, again with
additive precision five. Thus the extra term per clock pair in
SHIFTS (5) is at most
\[
                     O_\delta(n^{-1/2}i^{-10}+n^{-5}).
\]
There are \(O(D)\) pairs per band and the sum of the enlargement
costs is bounded. The resulting extra cost is summable.
This proves SHIFTS (4) on the violating sequence, which contradicts
the full-width comparison in its §3. This proves (1).

The orientation was needed only to use that comparison. With
[MAXWELL (8)](../fiber/MAXWELL.md) one can run the proof in
either orientation, since the common density is exactly the
coordinate Jacobian. All statements depend on the written
analytic inputs in the cited notes.
