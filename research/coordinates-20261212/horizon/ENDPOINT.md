# Frequencies at the actual endpoint

**PROPOSED, finite arithmetic and written Fourier argument.** A single
positive integer trajectory that climbs through very few even steps would
force large values of a fixed Fourier transform at its own shifted
endpoints. The loss is quadratic in the number of even steps, with a
sharper bound depending on their positions. No estimate establishing
universal stopping is claimed.

For the shortcut map
\(T(2j)=j,\ T(2j+1)=3j+2\) put \(y_t=1+T^t(n)\), \(n\ge1\).
Call a departure even or odd according to **the original state**
\(T^t(n)\). Write the first N parities as
\[
                 1^{l_0}0\ 1^{l_1}0\ \cdots\ 1^{l_{r-1}}0\ 1^{l_r}
\]
with all run lengths nonnegative. Define
\[
     H=r+\sum_{i=0}^{r-1}\min(l_i,r-i)\le r+\frac{r(r+1)}2,
     \qquad \lambda=2/3.
\]
The number H counts every even departure and the initial part of
each preceding odd run. In particular a long final run is free.

## 1. An approximation with bounded total error

Write \(d_t\) for the number of even departures in \([t,N)\).
There are nonnegative reals \(e_t\) such that
\[
       \lambda^{N-t} y_N=\frac{y_t}{3^{d_t}}+e_t,
       \qquad \sum_{t=0}^N e_t < 3/2.                         \tag{1}
\]
At all but at most H dates in \([0,N]\) the fraction on the right
is an integer. Consequently, writing \(\|a\|\) for distance to an
integer,
\[
      \sum_{s=0}^N \|\lambda^s y_N\|\le H/2+3/2 .              \tag{2}
\]
The stronger version replaces H by the actual count of
\(t\) with \(3^{d_t}\nmid y_t\).

Indeed, the shifted update is \(2y_{t+1}=3y_t\) at odd departures
and \(2y_{t+1}=y_t+1\) at even departures. Thus \(e_N=0\) and
\[
       e_t=\lambda e_{t+1} +
          \mathbf1_{T^t(n)\ \mathrm{even}}\,3^{-d_t}.
\]
The nonzero inputs occur once each with sizes \(3^{-r},\ldots,3^{-1}\).
Their sum is below \(1/2\) and the total geometric cost per unit
input is at most 3. Also at the j-th date in the i-th run,
numbered from zero, \(3^j\mid y_t\) by coprimality with 2.
Here \(d_t=r-i\), so only the dates with \(j<r-i\) need to be
charged. This proves (1) and (2).

The same proof allows **each** positive integer
\(b\) as an endpoint multiplier, paying at most \(3b/2\) instead
of \(3/2\) in (2), and the count then tests \(3^{d_t}\mid b y_t\).
In particular the real test can be made on a list of frequencies
from one physical path.

## 2. A fixed Fourier transform

Let \(\nu\) be the law of \(\sum_{s\ge0}\lambda^s B_s\) for
independent bits with \(\Pr(B_s=1)=1/4\).
Use the frequency convention \(\exp(2\pi i\xi x)\). Then
\[
 F(\xi)=|\widehat\nu(\xi)|^2
       =\prod_{s\ge0} f(\lambda^s\xi),
 \qquad f(u)=1-\tfrac34\sin^2(\pi u).
\]
This follows first on partial sums by independence and then by
bounded convergence. The bias avoids zeros in the mask. For all
real u,
\[
       0\le -\log_4 f(u)\le \sin^2(\pi u)
                                  \le\pi\|u\| .
\]
The first upper bound is the chord bound for the convex function
\(-\log_4(1-3v/4)\) on \([0,1]\). On each charged date use just
the bound 1. On the other dates the total cost is at most
\(3\pi/2\) by (1). For the tail, \(\lambda^N y_N\le y_0\)
since \(y_{t+1}\le 3y_t/2\). With
\(J=\lceil\log_{3/2} y_0\rceil\), take the bound 1 on the first
J tail factors and sum the geometric bound \(\pi\lambda^j\)
for \(j\ge1\) thereafter. In total
\[
        \boxed{\displaystyle F(1+T^N(n))
              \ \ge\ 4^{-H-J-7\pi/2}.}                       \tag{3}
\]
This holds at every finite N including zero. All constants and
the starting value are explicit.

For example, if \(F(m)\ll m^{-c}\) for positive **integers** m
and any fixed \(c>0\), (3) would give
\[
        H\ge c\log_4(1+T^N(n))-J-O(1).
\]
Hence a climb from a fixed source to height \(2^L\) would require
\(\gg\sqrt L\) even departures. Even without a power estimate,
any fixed trajectory with \(r=o(\sqrt N)\) along an unbounded
sequence would give \(F(y_N)\ge y_N^{-o(1)}\) there, since
\[
         y_N\ge (3/2)^N y_0/3^r.
\]
A somewhat stronger obstruction is possible through H. An endpoint
whose final odd run occupies all but \(o(N)\) dates pays only
\(o(N)\), irrespective of the arrangement of earlier even dates.

## 3. Scope

The independent digits in this argument define one test function.
There is no randomness assumption on the Collatz bits. No theorem
on Fourier decay is used. For comparison the proposed
[real estimate in PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/real/REAL.md)
concerns integrated Fourier tails. A bound in the example above
would require control of **individual integer frequencies**.
Even the displayed square-root lower bound by itself would still
allow many possible escape rates. The present argument leaves both
the frequency estimate and the exclusion of ordinary escape open.

## 4. Formal scope

[Endpoint.lean](Endpoint.lean) uses Lean 4.36.0 and Mathlib. Run
`lean -DwarningAsError=true Endpoint.lean` with those imports available.
The definitions use the natural starting state x and horizon n.
The theorem `balance` gives the stronger exact equality
\[
     2\sum_{t=0}^{N-1} e_t + 4e_0 +3\cdot3^{-r}=3,
\]
obtained by summing the one-step recursion including \(e_N=0\).
The recursive count `charge N x 0` implements H and `charge_le`
checks its quadratic bound. For any test g with \(g\le1\) and
\(g(v)\le L(v-k)\) for all natural \(k\le v\), where \(L>0\),
`pay_lt` proves
\[
     \sum_{t=0}^{N-1}g(\lambda^{N-t}y_N)< H+3L/2 .
\]
This handles \(g(v)=2\|v\|\) with L=2 and
\(g(v)=-\log_4 f(v)\) with \(L=\pi\).
The identification of those two tests, the tail and the
Fourier-product argument are written. The missing date \(t=N\)
has zero cost for both tests.
