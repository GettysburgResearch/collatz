# Almost maximal correlation forces long runs at equal grade

**Proposed written estimates for [SHIFTS](SHIFTS.md).** Use the
parameters \(m,n,D,z_*=D^2/m\) of [SHARP_MASS](SHARP_MASS.md),
so \(z_*\to\infty,\ z_*=O(\log\log m)\), \(m=\lfloor\lambda n\rfloor\).
The issue is an extra arm Y with **the same odd base** as the
two arms that must join. A large centered count on Y normally has
an extra probability cost. To avoid that cost near the extremal
deviation, Y must spend nearly all the time at equal grade and
parity with one of the two comparison arms.

## 1. Off the equal grade

Consider two arms \(3^g w+c,3^{g'}w+c'\) on one Haar binary w,
with integer intercepts, nonnegative grades \(O(m)\), and
centered parity signs \(\xi_t,\xi'_t\) as in
[BRACKET](BRACKET.md). Write \(d_t\) for their effective grade
difference before departure t. For each fixed \(\epsilon>0\) and
\(A>0\), except on probability \(O_{\epsilon,A}(m^{-A})\),
\[
 \begin{split}
 \max_{r\le2m}\left|\sum_{t<r,\ d_t\ne0}\xi_t\xi'_t\right|
       &\le \epsilon m,\\
 \#\{t<2m:d_t=0,\ \xi_t\ne\xi'_t\}&\le m^{2/3}.                  \tag{1}
 \end{split}
\]
Thus one may replace an unrestricted prefix sum of sign products by
the number of dates of equal grade, up to \(\epsilon m+2m^{2/3}\).
All bounds are uniform in the intercepts.

Here are the changes to the equal-base proof of BRACKET (1).
Use the **whole** simple walk at mixed departures, continuing
independently after any permanent join. A wait at grade zero can
be arbitrarily long. Ignore such waits in the occupation estimate
of nonzero directions. At every other grade the same conditional
bound \(\Pr(W>r)\le\min(1,2^{v_2(3^d-1)-r})\) holds for the
waiting time through the next mixed departure. The simple-walk
property remains true at grade zero if there is another mixed
departure, since the parity disagreement is predictable and the
next bit is fresh. At equal grade the two states are exact integer
translates on the current prefix, so a permanent join there is
already known. At nonzero grade an infinite wait is null.

The number of departures from zero in the first \(2m\) moves has
p-th moment \(O_p(m^{p/2})\) at every positive integral p, uniformly
in the starting position. Indeed sort the p indices in the moment
expansion and bound each transition probability to zero by
\(O((1+\text{time gap})^{-1/2})\), then sum over the gaps.
This gives the second part of (1) with arbitrary polynomial accuracy.
The set of dates with \(d_t\ne0\) is a union of at most
\(1+m^{2/3}\) runs on that event.

For the first bound, on the selected nonzero dates the occupation of
each fixed direction cell through depth l is at most
\[
                   O((l+3)2^{-l})m+\epsilon' m
\]
for any fixed \(\epsilon'>0\), with arbitrary polynomial accuracy.
Use the same sum over the first \(2m\) moves as in BRACKET,
multiplying waits by \(1_{d\ne0}\) before truncating, and the same
periodic **majorant** including the zero residue. This covers any
unfinished wait at a nonzero grade. The empirical pair-state
argument there applies on these selected dates too. The selection
is known before reading the current bit, so the length-L residue
indicator minus its conditional mean, multiplied by \(1_{d_t\ne0}\),
still gives the same maximal martingale estimate on each class
modulo L. On a prefix with at least \(\epsilon m/2\) selected dates,
the same line-collision bound gives empirical length-L word entropy
at least \(L\log4-O_\epsilon(\log(2+L))\) for fixed large L,
choosing \(\epsilon'\) and the cell tolerances after L. Translating
the selected dates to any of the L coordinate positions now changes
the empirical one-letter marginal by
\(O_\epsilon(L(1+m^{2/3})/m)=o(1)\), by the run count. Thus the
same subadditivity bound forces the one-letter sign-product average
arbitrarily close to zero. Use accuracy \(\epsilon/2\) for at most
\(2m\) dates. Shorter selected sets are trivial. This proves (1).

## 2. A condition on a real displacement

Fix \(0<\delta<1/10\) and a real number C. Say n **admits the
intervals** for C and \(\delta\) if the following data exist.

* Integers s,j satisfy
  \(|s-n/\nu|,|j-n/(2\nu)|\le n^{2/3}\).
* There are integers \(q_0,\ldots,q_m\), starting at zero,
  increasing by zero or one per date, with
  \(|q_t-t/2|\le n^{2/3}\) throughout.
* There is a disjoint family of integer half-open intervals
  \([t,t+L)\subset[0,m)\) with \(L\ge m^{1/4}\), covering at least
  \((1-\delta)m\) dates, for which
  \[
          \operatorname{dist}
              (C\,2^{s-t}3^{q_t-j},\,2^L\mathbb Z)\le n^{20}.       \tag{2}
  \]

The intervals alone, including their starting counts \(q_t\), have
a short description. We do not have to specify all the bits of the
count path. For \(C=0\) such data plainly exist.

## 3. The joint test

Use any integer s,j as above, \(P=2^s3^{-j}\), an integer
\(0\le G\le C_0D\), and \(0\le r_0<3^G\). For one Haar w take
\[
  Y=3^G w+r_0,\qquad \beta_*=(r_0+PC)/3^G,
\]
and the whole family
\[
  3^g w+c,\qquad 0\le g\le C_0D,\qquad |c-3^g\beta_*|\le e^{C_0D}.
\]
Here \(C_0>1\) is any fixed sufficiently large constant. Use
\(s_0=\lfloor\theta m\rfloor,\ M=\lceil(1+\eta)m\rceil\).
The event E of BRACKET §3 requires two family arms whose grades
at \(s_0\) lie within \(C_0D\) of \(s_0/2\), separated there by
at least \((1-4\eta)D\), to join by m.

Take \(0<\tau<\delta/100\). For any fixed small \(\rho>0\)
take \(\eta>0\) sufficiently small in terms of \(\rho,\delta\),
then \(\theta\) sufficiently small, also depending on \(\tau\).
If n **does not admit** the intervals for C and \(\delta\), then
\[
 \begin{split}
  \Pr(E)&\ll e^{-(1-\rho)z_*},\\
  \Pr(E,\ |Q_M(Y)-M/2|\ge(1-2\tau)D/2)
                        &\ll e^{-(1+c_\delta)z_*}                 \tag{3}
 \end{split}
\]
for some \(c_\delta>0\) independent of \(\rho\).

Use the grid proof of BRACKET §3 with the new center, exactly
as in (6) of [CURVATURE](CURVATURE.md). The first bound follows
directly. Outside polynomially small probability the event E
produces two grid arms begun at \(s_0\) with separation at least
\((1-7\eta)D\) which join by M. The number of grid arms is
bounded. Given the \(s_0\)-prefix their slopes and grades are
fixed, and the suffix is fresh. Write \(w=r+2^{s_0}w'\) there.
The intercept of a grid arm of grade k at insertion is nearest
\(3^k(r+\beta_*)/2^{s_0}\). Through M, at absolute date t and
effective grade f its state is therefore
\[
                       3^f 2^{-t}(w+\beta_*)+R_t
\]
with \(|R_t|\le m^{12}\) outside polynomially small probability.
The formula is on ordinary lifts and follows from the same centered
residual update. The state of Y is
\(3^{G+Q_t(Y)}2^{-t}(w+r_0/3^G)+E_t(Y)\), also with
\(|E_t(Y)|\le m^{12}\) outside polynomially small probability
by the square-root moment. We may require
\(|Q_t(Y)-t/2|\le n^{2/3}\) for every \(t\le M\) at the same cost.
These marginal exclusions are unconditional, without imposing
any bad-count or future join test.

Whenever a grid arm has equal grade to Y at t the difference of
their states is an integer within \(2m^{12}\) of
\(C\,2^{s-t}3^{Q_t(Y)-j}\). If the grades and parities agree
on \(L\) consecutive departures from t the integer difference is
divisible by \(2^L\), by the parity-word bijection. Apply (1) to
this pair on the fresh suffix. Runs of equal grade and parity
on \([s_0,m)\) are broken only by mixed departures at equal grade,
or start at the first tie after a gap. Thus their count is
\(O(m^{2/3}+1)\), and those shorter than \(m^{1/4}\) cost
\(o(m)\) dates. Any retained run satisfies (2) with
\(q_t=Q_t(Y)\). By the hypothesis on n their total length is
less than \((1-\delta)m\). Hence up to any date through M after
insertion the **signed** sum of parity products between this
grid arm and Y on the suffix is between
\[
          -\epsilon m-o(m)
                \quad\text{and}\quad
          (1-\delta+\eta+\epsilon)m+o(m).                          \tag{4}
\]
The statement holds for all grid arms off the stated exceptions.
The use of (1) off the equal grade is essential for the lower
bound in (4).

## 4. Exponential estimate

Fix a candidate grid pair conditional on the insertion prefix.
Let Z be the signed change of its gap towards zero, stopped at
first resonance. Let U be either sign of the centered count of
Y over the suffix from \(s_0\) through date M. As in BRACKET,
the two processes are martingales with increments determined up
to a simultaneous fair sign, and the following are bounds on
the accumulated conditional variances and covariance, except for
polynomially small probability:
\[
  [Z]\le M/2+\epsilon m,\quad [U]\le M/4,\qquad
  |[Z,U]|\le (1-\delta/2)m/4 .
\]
Indeed the last expression is one quarter of the absolute
difference of the two sums in (4) taken up to the stop. Choose
\(\eta,\epsilon\) sufficiently small. No future restriction is
used to define the martingales or their exponential estimate.

The initial Y count differs from \(s_0/2\) by at most \(\tau D/2\)
except with probability \(O(\exp(-c\tau^2 z_*/\theta))\).
For the second event of (3) we can therefore test
\(Z\ge(1-7\eta)D,\ U\ge(1-3\tau)D/2\) with one of the two signs.
Use the exponential supermartingale for
\(2(D/m)Z+\delta(D/m)U\), subtracting half its accumulated
conditional variance. The resulting negative log probability
lower bound, divided by \(z_*\), is at least
\[
   2(1-7\eta)+\frac{\delta(1-3\tau)}2
    -1-O(\eta+\epsilon+1/m)-\frac{\delta^2}{8}
                        -\frac{\delta(1-\delta/2)}2
      \ \ge\ 1+\delta^2/20
\]
for \(\eta,\epsilon\) small enough in terms of \(\delta\) and
large m. Sum over the bounded grid and signs, choose \(\theta\)
sufficiently small and absorb the polynomial errors. This proves
(3), for example with \(c_\delta=\delta^2/25\). All arguments are
written and rely on the same scalar absorption and packing inputs
as BRACKET.
