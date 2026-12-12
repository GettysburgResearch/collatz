# A signed tail bound through the first power of trit precision

**PROPOSED written theorem, unconditional.** Use the traces
\(C_d(n)\) in [UNSMOOTHED](UNSMOOTHED.md), with
\(d\ge1\) and \(L=3^d\). Let \(Q\ge2\). For every
arithmetic progression P of positive integers,
\[
  \boxed{\displaystyle
    \left|\sum_{\substack{n\ge Q,\ n\in P\\(n,6)=1}} C_d(n)\right|
         \ll\frac LQ(1+d+\log Q)\log^2(2Q).}                      \tag{1}
\]
The implied constant is independent of the common difference
and the first term. The result also holds for finite
subintervals of that tail. In particular the full sum over
all denominators prime to six can be stopped at
\(L(1+d)^4\) with \(o(1)\) error. For prime powers the
absolute estimate in UNSMOOTHED has a different range.
The proof below controls cancellations along full
progressions and does not assert the corresponding signed
tail bound on primes.

## 1. Distributional derivative at small intervals

Write D for the continuous centered periodic function
\(D_d\) in UNSMOOTHED §1. It has period \(2L\).
On the unit circle let
\[
                \sigma=(2L)^{-1}d\big(D(2L x)\big)
\]
be the normalized Stieltjes derivative. It is atomless, with
bounded total variation uniformly in d, and for every
interval I of length \(1/H\), \(H\ge2\), satisfies
\[
             |\sigma|(I)\ll(1+d+\log H)/H.                        \tag{2}
\]
For \(B_d\) these statements follow from UNSMOOTHED
(5), (6). For \(B_{d-1}\) on the longer period, use the
three copies of its measure rescaled to the three consecutive
thirds, each with weight \(1/3\). Subtract to get (2).

Let \(b(u)=\{u\}-1/2\) off the integers and zero at
integers. Integration by parts gives, for \((n,6)=1\),
\[
                     C_d(n)=\frac{2L}n\int b(nx)\,d\sigma(x).    \tag{3}
\]
In fact the derivative of \(b(nx)\) on the circle equals
n times Lebesgue measure minus the sum of point masses on
the n-grid. Use continuity, the zero mean of D and
UNSMOOTHED (4).

For positive integers h and \(M\ge2\), (2) gives
\[
       \int\min\{M,1/\|hx\|\}\,d|\sigma|(x)
              \ll(1+d+\log(hM))\log(2M).                         \tag{4}
\]
Here \(\|\cdot\|\) is distance to the nearest integer.
Indeed, for \(2\le T\le M\) the event
\(\|hx\|<1/T\) consists of h intervals each of length
\(2/(hT)\). Apply (2) or the total mass bound, then
integrate in T.

## 2. Averaging the sawtooth

It suffices to treat a subinterval of \([Q,2Q)\).
Splitting into the two classes modulo six produces at most
two progressions. On either, with step r, we may suppose
\(r\le2Q\) since single terms follow directly from (3).
Take an arbitrary prefix of the chosen progression.
For \(H=\lceil Q\rceil\), approximate b by
\[
          b(u)=-\sum_{1\le |j|\le H}
                      \frac{e^{2\pi i j u}}{2\pi i j}
                   + O\big(\min(1,1/(H\|u\|))\big).
\]
Indeed the tail follows by summation by parts away from
integers, and the sine sum is bounded uniformly by splitting
at \(1/\|u\|\), using the absolute bound on each sine up
to that point and summation by parts thereafter. The formula
for the infinite sine series follows by taking radial limits
in the power series of the logarithm.

The total integrated error at all n in the prefix is
\(O((1+d+\log Q)\log(2Q))\) by (4). For each j the
geometric sum on the progression is bounded by
\(C\min(H,1/\|jrx\|)\). Use (4) and sum with weights
\(1/|j|\). This proves
\[
       \int\left|\sum_{n\ {\rm in\ the\ prefix}} b(nx)\right|
                         d|\sigma|(x)
                    \ll (1+d+\log Q)\log^2(2Q).
\]
Summation by parts in (3) supplies \(2L/Q\).
Finally sum the dyadic intervals to prove (1).

As a consequence, on \([Q,2Q)\) one may include a weight
\(\sum_{a\mid n,\ a\le A}u_a\) on the left of (1) at
a cost of \(\sum_{a\le A}|u_a|\) in the bound. This
permits short divisor sums well above L. It leaves the
terms with two or more independently varying large factors
uncontrolled in the transition range.
