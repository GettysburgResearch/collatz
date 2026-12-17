# Prediction tests on every escape, without a growth assumption

**Proposed theorem.** Use shortcut time
\(2x_{i+1}=3^{e_i}x_i+e_i\), \(e_i=x_i\bmod 2\). All states are
positive integers. Put
\[
       H_i=\log_2 x_i,\qquad \gamma=\log_2 3,\qquad d=\gamma-1 .
\]
We use [Past](../orbits/PAST.md) and [UniversalTest](UNIVERSALTEST.md).
The local conclusions below use only the classical rational
Subspace Theorem. The additional radical conclusions assume the
rational-point Vojta input of [Macro §4](MACRO.md).

Fix any escaping trajectory. For a prefix of N departures perform
the following tests at each date i with \(x_i>1\). Choose fixed
constants
\[
                 0<\epsilon<a<1/d,\qquad \delta>0 .
\]
The number and degree bounds below are arbitrary fixed constants.
Write \(o(H_i)\) for a common log bound \(\eta_i H_i\) with any
\(\eta_i\to0\). A bound depending also on N works provided it
tends to zero relative to \(H_i\) as i grows, uniformly in N.

* Use any bounded number of previous states \(x_j\) with
  \(\epsilon H_i\le i-j\le a H_i\). The chosen earlier dates
  need not be separated from one another.
* Use any bounded number of rational S-units of log height at most
  \(C H_i\) for a fixed finite set of primes S and fixed C.
  One may also use a bounded list of rational anchors chosen
  once per prefix, with the same height bound wherever used.
* Form a polynomial in Y and all these arguments with integer
  coefficients of log maximum \(o(H_i)\) and bounded total degree.
  After substitution of all arguments except Y require that
  \(P(Y)\) be nonzero as a polynomial. This formulation allows
  rational functions of the arguments in its coefficients by
  clearing their denominators.

Call i good if it passes **all** the following tests simultaneously.
The choices can change arbitrarily with the date and the path.

1. \(P(x_i)\ne0\). At every place v from a prescribed finite list,
   which may include infinity,
   \[
          |P(x_i)|_v> x_i^{-\delta}
                              \max_{j\ge1}|P^{(j)}(x_i)|_v .
                                                                    \tag{1}
   \]
   At finite places one can require the right side also with
   \(\max_j |[Y^j]P|_v\) in place of the derivative maximum.
   In particular, at infinity no root of any such P is within
   absolute distance \(x_i^{-\delta}\) of \(x_i\), using a slightly
   smaller tolerance in (1). This follows by Taylor expansion with
   bounded degree. One can likewise use algebraic roots at the
   finite places.
2. At any of the listed finite places p and **every** lag
   \(1\le l\le aH_i,\ l\le i\), including short lags,
   \[
                 |x_i-x_{i-l}|_p>x_i^{-\delta}.                    \tag{2}
   \]
   For \(p=2\) this excludes copying the next
   \(\lceil\delta H_i\rceil\) departure parities from **any**
   of these earlier starts. Indeed equal parity words of length
   m imply congruence of their starts modulo \(2^m\), by the
   affine recurrence with odd numerator slope. Overlap is allowed.
   Parities beyond the tested prefix use the actual continuation.
3. Under the Vojta input also require that whenever P is squarefree,
   its primitive integer evaluation \(Z=P^\circ(x_i)\) satisfies
   \(\log_2\operatorname{rad}(|Z|)>\log_2|Z|-\delta H_i\).
   For every two polynomials coprime after specialization the log
   gcd of their primitive evaluations is less than \(\delta H_i\).
   Under this input one may use arbitrary rational multipliers
   of log height \(\le C H_i\) and log prime support \(o(H_i)\)
   in place of the S-units, in all tests.

Write B for the failed dates, and O for the good dates with odd
departures. Treat \(x_i=1\) as a failure. Then
\[
                      \boxed{|B|\le d |O|+o(N).}                   \tag{3}
\]
In particular **at least \(1/\gamma-o(1)\) of all departures,
and separately at least \(1/\gamma-o(1)\) of odd departures, are
good**. Odd departures have positive lower density on an escape:
summing the log recurrence gives \(\gamma\sum_{i<N}e_i\ge N-o(N)\)
since \(H_N\ge0\) and \(\sum_{i<N}1/x_i=o(N)\).

There are two further regimes.

* If \(\liminf H_i/i>0\) on an escape, one may **remove the upper
  bound on the lag entirely** in (1)–(3) and in the choice of
  earlier states. If \(H_i=\lambda i+o(i)\), \(\lambda>0\),
  the fraction guaranteed for both clocks is then
  \(1/(1+\lambda)-o(1)\).
* For growing primitive cycles the conclusion (3) with
  \(a<1/d\) holds through a whole shortcut period, allowing cyclic
  lookback. Use a common coefficient log bound \(\eta H_i\)
  with \(\eta\to0\) along the cycles. No bound on the spread
  of the cycle is needed.

These tests concern absolute accuracy at the real place. For
example a bounded real error in forecasting a growing integer
does not by itself trigger the test. The results do not exclude
trajectories whose parity words keep supplying fresh information.

## 1. Cost on a bounded high segment

We give the local estimate with ordinary (noncyclic) earlier
dates drawn from within the segment. For fixed \(q>1\) and
\(K>0\) take a segment of m dates with
\[
                 M\le H_i<qM,\qquad 0<m\le KM .
\]
In this section one can omit the upper lag bound. Use the same
tests, with the common relative small-parameter bound tending
to zero as \(M\to\infty\). If the first date is b, then
\[
             |B_{\rm seg}|\le H_b+d |O_{\rm seg}|+o(M),             \tag{4}
\]
uniformly over these segments. Here O counts odd dates passing
the tests restricted to the segment.

Pass to an ultralimit with \(m/M\to L\). If L is zero there is
nothing to prove. Otherwise one can use \(\lfloor LM\rfloor\)
steps by trimming or extending by \(o(M)\) at the right. The
height bounds allow a vanishing slack after scaling since the
changes in log height are bounded. The loss of dates is \(o(M)\).
In this paragraph time t is scaled by M. Use the resulting
Lipschitz height profile f and the set G of Past with the
additional countable anchors of UniversalTest. Any common prefix
anchors used on the segment can be included in the initial list.
Those too large to be used have no effect. The field choice is
the one corresponding to the tests.

Let T be the compact set of limiting failed times along the
ultrafilter, as in Past §5. Then \(T\cap G=\varnothing\).
Indeed at a time in T select witnesses converging to it.
In the polynomial tests all parameter dates have strictly earlier
limits by the lower lag bound. Replacing actual dates by their
limiting-time samples is an invertible affine change over k, by
Macro (2), individually at every date. Thus the specialized
polynomial after changing the final variable is over the earlier
field. Nonzero specialization and the coprimality tests pass
by finite coefficient and resultant conditions. The local
derivative discrepancy survives because the last slope has
scaled log zero at each tested place. At a finite place the
coefficient maximum is unchanged on the scaled log scale,
by the direct and inverse small affine substitutions. For the
primitive orders use [PastRad §3](PASTRAD.md), where the
weighted absolute change is \(o(M)\). UniversalTest excludes
each of these failures.

For (2) a positive limiting lag uses the same argument with
\(P(Y)=Y-X_s\) for the earlier time s. If instead \(l=o(M)\),
write \(x_i=u x_{i-l}+b'\) where \(u=3^j/2^l\ne1\) for some j
and \(u,b'\) have log heights \(o(M)\). Then
\[
               x_i-x_{i-l}=(1-u^{-1})x_i+b'/u .
\]
Its linear coefficient is nonzero of scaled log zero at
every place. This is excluded by the same local test over k.

For counting, the odd departure measure divided by M converges
weakly along the ultrafilter to \(\theta(t)\,dt\) where
\[
                    \theta=(1+f')/\gamma,\qquad 0\le\theta\le1
                    \quad\text{a.e.}
\]
This follows on intervals by summing the log recurrence and
using the lower height bound. Outside any neighborhood of T
all dates eventually pass the tests along the ultrafilter.
Approximating its complement by compact subintervals therefore
gives
\[
          \lim |O_{\rm seg}|/M\ge\int_G\theta,\qquad
          \lim |B_{\rm seg}|/M\le L-|G|.
\]
The weighted conclusion of Past gives
\[
                 L-|G|\le f(0)+\int_G(f')_+
                                  \le f(0)+d\int_G\theta ,
\]
since \((\gamma\theta-1)_+\le(\gamma-1)\theta\). This proves (4).
Any violation of uniformity would give a violating sequence
on which to take the ultrafilter.

## 2. Summing with moving height bands

We use the random band idea of
[Smooth §6](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/SMOOTH.md).
Only large heights need to be retained, since \(x_i\to\infty\)
on an escape. For the cycles the minimum tends to infinity
because any one state determines its cycle.

Choose \(d'>d\) with \(a d'<1\). Above a sufficiently large
height, \(H_{i+1}-H_i\le d'\), and the absolute change is at most
one. Fix \(q>1\) and take a random \(v\) uniform on \([0,1)\).
Place heights in bands \([M,qM)\) with \(M=q^{l+v}\),
\(l\in\mathbb Z\). Cut at every band change, and subdivide
each run in one band into chunks of at most \(\lfloor KM\rfloor\)
dates, with \(K>1\) fixed. Take K large compared with q.
If b is a chunk start, sum its initial height over all chunks.
The expected contribution of band changes is \(O(N/\log q)\).
In fact consecutive high heights \(h,h'\) lie in different
bands with probability at most \(|\log(h'/h)|/\log q\), and
\(h'|\log(h'/h)|=O(1)\). The extra cuts cost \(O(qN/K)\) by
charging each to its preceding full chunk. The initial cost is
fixed on an escape after removing an initial finite set of dates.

For a cycle cut the period first at its minimum. Its initial
height is \(o(N)\). Indeed with Q odd departures the product of
the recurrences gives
\[
                   0<N-\gamma Q\ll N/\min x_i .
\]
If the minimum had log height at least \(cN\) along a subsequence,
the two units \(2^N,3^Q\) would have exponentially small relative
real difference. Their scaled orders at two are different on
scale N, contrary to [Macro §2](MACRO.md).

We must restore witnesses crossing a chunk boundary. A date i
in the chunk beginning at b that uses any state before b has
\(i-b\le aH_i\). The same bound holds for a witness wrapping
around the cut of a cycle. Since \(H_i\le H_b+d'(i-b)\), the
number of such dates in this chunk is at most
\[
                        1+aH_b/(1-a d').
\]
Thus their total count and any corresponding loss of good odd
dates are absorbed by a constant times the initial-height sum.
This is the step needing \(a<1/d\).

For fixed q and K, the \(o(M)\) error in (4) can be made at most
an arbitrary small fixed multiple of \(H_b\) by beginning high
enough. A finite initial stretch on the fixed escape is harmless.
Sum (4) and take expectations over v. The upper limit of
\((|B|-d|O|)/N\) is bounded by
\(O_a(1/\log q+q/K)\). Taking q arbitrarily large and then K
large compared with q proves (3).

## 3. Looking all the way back on exponential escapes

Assume \(\liminf H_i/i>0\). Use the single scale \(M=N\)
and pass to a subsequence or ultralimit with a height profile f
on \([0,1]\). We have \(f(0)=0\) and \(f(t)>0\) for every
\(t>0\). The weak convergence of the odd counts still holds
because the log correction sum is \(o(N)\). Define T using
all failed dates with no upper lag bound. For common anchors
discard any that cannot be used at this scale.

For every positive integer \(j\ge2\), apply Past and UniversalTest
on \([1/j,1]\), giving a good set \(G_j\) there. Each
\(t\in T\setminus\{0\}\) is outside \(G_j\) for all sufficiently
large j. To see this, select one family of witnesses tending
to t. Any parameter date tending to zero has state in k since
the scaled log profile vanishes there. The remaining finite
list has positive limiting dates and is included for all
large j. The same proof as in §1 excludes membership in \(G_j\),
including the case of a microscopic comparison lag.

Extend the indicator of \(G_j\) by zero. Its upper pointwise
limit is at most the indicator of \([0,1]\setminus T\). By
the reverse Fatou inequality for bounded functions,
\[
              1\le\limsup_j\int_{G_j}(1+(f')_+)
                    \le\int_{[0,1]\setminus T}(1+(f')_+) .
\]
Here the first bound uses \(f(1/j)\to0\). The argument of §1
gives (3). If \(f(t)=\lambda t\), the last display gives
\(|[0,1]\setminus T|\ge1/(1+\lambda)\), and \(\theta\) is
constant, yielding the stated bound for odd departures as well.
