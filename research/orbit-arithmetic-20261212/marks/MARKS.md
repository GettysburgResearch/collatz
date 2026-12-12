# Repeated prime factors on an ordinary orbit

**Proposed conditional theorem.** The sole deep input here is the moving
binary forms theorem in the [December 11 abc manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L201).
We use its statement over the rationals. This is an external preprint
assumption. No proof of it is provided here.

Write \(R(n)=\prod_{p\mid n}p\), \(R(1)=1\). All logarithms are binary.
Take **any** finite string of consecutive positive odd states
\(x_0,\ldots,x_{N-1}\) with \(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\).
For every \(\delta>0\) there is a constant \(C_\delta\) such that
\[
 \boxed{\quad
 \sum_{\substack{i<N\\R(x_i)\le x_i^{1-\delta}}}\log x_i
 \le C_\delta (N+\log x_0).\quad}                     \tag{1}
\]
There is no upper bound on the exponents, no requirement of distinct
states and no prior comparison between maximum and minimum.

On any primitive cycle of odd period \(p\) and minimum \(s>1\)
the count is \(O_\delta(p/\log s)\), by beginning at the minimum and repeating laps, then dividing by their number. On
an escape it is \(o(N)\) by dropping a fixed initial segment and
letting the lower bound on the remaining states tend to infinity.
If \(\log x_i\gg i\), the count through time \(N\) is
\(O_\delta(\log(2N))\), with an additional dependence on the orbit.
Indeed the bound for the entire prefix ending at \(2m\) gives
a bounded count on \([m,2m]\). In particular these conclusions
apply to perfect powers, taking \(\delta=1/2\), and to states having
a square divisor at least \(x_i^{2\delta}\).

The earlier [local prime power result](https://github.com/GettysburgResearch/collatz/blob/de98b2b8d7426378121194b267b1fa587ddcf146/research/astra-second-pursuit-20261129/b/LOCAL_PRIME_POWER_BUDGET.md)
controls valuations at a fixed finite pool on a fixed number of odd
steps. Here the union of primes may change arbitrarily, and the natural
local clock is a positive fraction of the input bit length. We use a
stronger external hypothesis.

## A bound at chosen dates

Fix an integer \(m\ge2\) and \(\epsilon>0\). There exist
\(c=c(m,\epsilon)>0\) and \(X_0\) with the following property.
Start at \(X=x_0\ge X_0\). Write \(A_i=\sum_{j<i}a_j\) and \(H=\log X\).
At **any** \(m\) distinct dates \(i\) with \(A_i\le cH\),
\[
              \log R\left(\prod_i x_i\right)\ge(m-1-\epsilon)H.     \tag{2}
\]
The same prime is counted only once across the selected dates.

Indeed set \(C_0=0,\ C_{i+1}=3C_i+2^{A_i}\). Then
\[
  2^{A_i}x_i=3^i X+C_i,\qquad
  C_{i+1}/3^{i+1}=C_i/3^i+2^{A_i}/3^{i+1}.
\]
Use the homogeneous form
\[
                        F(U,V)= V\prod_i(3^i U+C_i V).
\]
It is squarefree by strict increase of the normalized intercepts.
The extra factor \(V\) marks infinity and costs no prime at \((X:1)\).
All the other linear factors are primitive, since
\(C_i\equiv2^{A_{i-1}}\pmod3\) for \(i>0\). Even without primitivity,
a prime counted after making \(F\) primitive divides the displayed
integer \(F(X,1)\). Hence the truncated contact count in binary units
is at most \(1+\log R(\prod_i x_i)\).

For \(A_i\le cH\), one has \(i\le cH\) and
\(3^i+C_i\le 2^{1+3cH}\) by summing the geometric series. Thus the
projective coefficient height is at most \(m(1+3cH)\). Apply the
cited theorem with degree \(m+1\), field degree one and a positive
tolerance smaller than \(\epsilon/2\). After changing logarithm base
the error is at most \(C(1+m+3mcH)\), with C fixed **before** c.
Take c sufficiently small and then X sufficiently large to get (2).
In particular, the proof does not apply a fixed-form abc estimate
to a growing-degree polynomial.

## Why the clock cost is linear

Take \(0<\delta\le1\),
choose \(m\delta>2\), take \(\epsilon=1/4\), and shrink c until
\(c\le1/4\) and \(mc\le1/4\). Since \(x_i\le 2^i X\), any m
exceptional dates in the window have
\[
 \log R(\prod_i x_i)\le m(1-\delta)(1+c)H<(m-1-\epsilon)H.
\]
There are at most \(m-1\) exceptional dates per window.

Start a new window with its own X at the first unprocessed date.
If \(X<X_0\), process this one date at bounded cost. Otherwise take
all remaining consecutive dates with local \(A_i\le cH\). Their
exceptional weight is at most \(m(1+c)H\). When a next date exists
charge this to the elapsed clock **including the edge to that next
date**, which exceeds \(cH\). The charged edges are disjoint. A
last window costs \(O_m(\log x_0+N)\) by the growth bound.
On every edge \(a_i\le2+\log x_i-\log x_{i+1}\).
This proves the estimate with \(O_\delta(N+\log x_0)\).

The endpoint term matters. A single date at an arbitrarily large
square already costs the whole starting logarithm. For a closed lap
one may instead repeat the string to remove this cost.

## A restriction on multiplicative dependencies

Fix any positive integer K. On a sufficiently short window
\(A_i\le c_K H\) at a sufficiently large X, a product of between
3 and K distinct indexed entries cannot be a square. Indeed a square
has radical at most its square root. Shrink c so that (2) holds
at every required order with \(\epsilon=1/4\) and \(Kc<1/4\).
Then for \(m\ge3\),
\[
           m(1+c)/2 < m-1-1/4 .
\]
In fact the same proof excludes the product becoming a square
after multiplication by an integer of size at most \(X^{1/5}\),
since \(m(1+c)/2+1/10<m-1-1/4\).
These bounds permit exceptional pairs. In particular they do not
assume that adjacent large odd squares are impossible.

## Remaining issue

All these conclusions are compatible with an infinite trajectory
whose large states have large radicals. To infer termination one
would need, for instance, a lower bound larger than (1) on the
repeated prime contributions forced by a putative failure. Neither
a typical factorization heuristic nor the identity closing a cycle
gives such a bound here.

## Formal check

[Clock.lean](Clock.lean) proves the discrete summation step on the
actual positive odd equations. Its hypothesis `localCost` applies
to the list of selected dates. For (1) use the increasing list of
exceptional dates. The window proof above gives this hypothesis
with m as above, K an integer at least the reciprocal of c and C
at least the bit length of the fixed threshold. For the terminal
m dates the Lean proof pads the clock by the global bound, so no
assumption about future dates is required. Floor logarithms cost
at most one additional unit per date on returning to real logs.
The cited height inequality, its polynomial application and the
asymptotic consequences are outside Lean.

Replay here with Lean 4.36.0 and Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842` on LEAN_PATH
using `lean -DwarningAsError=true Clock.lean`.
