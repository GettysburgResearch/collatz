# Finite-order phase tests for the actual correction

**Explore · PROPOSED · source-qualified.** Use the projection
estimate [Ordinary (O6)][ordinary] including [Sparse (F1)](Sparse.md)
and its inputs, and the signed trit bound [PR 237, TAO (1)][tao].
We use the endpoint calculation in Ordinary with a nonlinear
test depending on both the launch and the endpoint.

**Prior result.** [PR 246, Curvature (6)][prior] already proves
the inverse-log estimate for phases with second derivative
bounded away from zero on nonperiodic targets and escaping
components, including the log phase. That argument via strict
cells has a power saving at its selected finite scale. Below
we give a different proof, allowing any first-hit target
including periodic ones, and prove extensions to higher
derivatives, arbitrarily weak power-scale oscillatory curvature
and simultaneous first visits in §4. [PR 237, FOURIER (2)][fourier]
gives the distinct rate $(1+\log W)^{-1/2}$ under a hypothesis
allowing linear phases.

## 1. Result

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Set
$u(x)=3x/(3x+1)$ for odd x and 1 otherwise.
Use either of these two conventions.

* Fix a target b, **any** positive integer. Use all x whose path
  hits b, up to and excluding the first visit (empty at b).
  There is one label C.
* Use all positive starts whose paths never repeat, with the whole
  infinite path. Label C by the component under intersection of
  forward paths.

On a selected path put $U(x)=\prod_v u(v)$ over its indicated
states v. Since the paths are simple, $c_*\le U(x)\le1$ with
absolute $c_*>0$. Indeed in any simple path the number of
states up to $2^k$ is $O(2^{.99 k})$. Remove at most the last
k states in a finite path. There are $O(2^{H_2(.6)k})$
possible such launches with more than $.6 k$ odd departures
in k steps, by the parity bijection modulo $2^k$ and binary
entropy. The other launches map injectively k dates later in
the path to states at most
$3^{.6k}+(3/2)^{.6k}$, below $2^{k-1}$ for k large. This
bound uses that the intercept is largest when all odd
departures come last. Iterate the count, then sum reciprocals.

Let $\sigma_C$ be the limiting measure of $U(x)$ on label C
with weights $1/X$ over $1\le x\le X$ (existence below).
Thus for nonperiodic targets and the escaping labels these
are [PR 237, MOMENTS][moments] measures divided by
$\nu=\tfrac12\log(4/3)$ by partial summation.

Write $e(v)=\exp(2\pi i v)$ when used as a function.
Take complex g and real $\psi$ on $[c_*,1]$ with
$\|g\|_{C^1}+\|\psi\|_{C^2}\le C_0$ and $|\psi''|\ge c>0$.
Put $W=2+|\xi|$. Then for all $A>0$,
$$
 \boxed{\quad
   \sum_C\sup_{g,\psi}
        \left|\int g(u)e(\xi\psi(u))\,d\sigma_C(u)\right|
          \ll_{A,C_0,c} (1+\log W)^{-A}.\quad}                  \tag{K1}
$$
In the first convention the constants are uniform in b.
There is no conditioning by the possibly small mass of the
selected starts. In the second convention one can also use
the natural limit for the union of any set of labels,
with one common test. These estimates do not assert that
any escaping label exists.

## 2. Cutting the limiting average off at a power of W

Allow a different test on each label. Let $H(x)$ be
$g_C(U(x))e(\xi\psi_C(U(x)))$ on the labels tested and zero
elsewhere. With the possible exception of $x=b$ in the first
convention,
$$
                    |H(x)-H(Tx)|\ll W/x.                        \tag{K2}
$$
Indeed membership is preserved and $U(x)=u(x)U(Tx)$ on
the selected paths. Take natural logs here, $a=\log2$,
$s=\log(3/2)$, and set
$$
 V(t)=e^{-t}\sum_{1\le x\le e^t} H(x),\qquad
 R(t)=V(t)-\tfrac12 V(t-a)-\tfrac12 V(t+s).
$$
We have for every B,
$$
          |R(t)|\ll_B(1+t)^{-B}\quad(e^t=X\ge W^5).             \tag{K3}
$$
To see this, use (K2) in the launch sum at cost
$O((1+W\log(2X))/X)$. The even launches give the first
translate exactly. The odd launches give the second after
removing the trit condition at $y\le3X/2$ up to an endpoint
error $O(1/X)$. For this removal we need the sum of
$(3{\bf1}_{y\equiv2\bmod3}-1)H(y)$ on $1\le y\le3X/2$.
With $r=\lfloor(\log_2\lfloor3X/2\rfloor)/4\rfloor$
replace $H(y)$ by $H(T^r y)$. Below $X^{.8}$ use the trivial
bound. Else intermediate states are $\gg X^{.55}$, so
(K2) costs $O(rW X^{-.55})$ after normalization, apart from
at most $\sum_{i<r}2^i$ exceptional y by inverse branching
to b. Now apply TAO (1). This proves (K3).

For completeness the bounded function V has a limit.
As in [PR 239, SOURCE §1][source], any sequence of translates
tending to positive infinity has a subsequence converging
uniformly on compact intervals to a continuous bounded function,
since the counting modulus for increments $|h|\le1$ is
$O(|h|+e^{-t})$. The limit solves the homogeneous translation
equation by (K3). Iterating and comparing the fair binomial
probabilities with their shift by one gives period $a+s$
(the sum-norm difference is twice the mode, tending to zero).
The equation gives also a, so the limit is constant by
irrationality of $\log_2 3$. Every such constant equals
$p_H=2\int_{\mathbb R} R/(a-s)$ by
$$
    2\int_{-\infty}^L R(t)\,dt
           =\int_{L-a}^L V(t)\,dt-\int_L^{L+s}V(t)\,dt .         \tag{K4}
$$
Here V vanishes below zero. This also gives the existence in §1,
using the same proof for each fixed Lipschitz test and then
continuous approximation.

By (K3)–(K4) with $L=5\log W$, it suffices to bound V on
$[L-a,L+s]$ by the right side of (K1). Ignore launches
below $O(W^4)$ at cost $O(1/W)$ there. It remains to bound
$\sum_{x\in I}H(x)/N$ for subintervals I of $[N,2N)$,
with $W^4\le N\le3W^5$.

## 3. Fourier expansion on an octave

Take $\kappa=.01$, $d=\log_2 N$ and apply Ordinary §§2–4
to the uniform input on this octave. The following are the
properties used.

* Except on a proportion $O(e^{-c_1 d^{1/25}})$ for some
  $c_1>0$, the trajectory is among at most
  $\exp(O(d^{1/25}))$ retained sequences of grades and
  integer offsets at the cuts. Each state at a cut of date
  t and grade q has form $\lfloor a_t x\rfloor+z_t$ with
  $a_t=3^q2^{-t}$, $N a_t\ge N^{.08\kappa}$ and at the
  last cut $N a_*\le N^{.12\kappa}$.
* For each sequence its exact indicator has an approximation
  P on the cyclic octave of length N with
  $\|\widehat P\|_1\le N^{\kappa/2}$ (normalized coefficients)
  and mean absolute error $O(e^{-c_2 d^{1/13}})$.
  This is the product in (O6), replacing the individual
  factors in order as in Ordinary §4. The error here does
  not involve the discarded mass above.

In the first convention, the proportion visiting b before
the last cut on any retained sequence is negligible uniformly
in b. From any prescribed cut there are at most
$\sum_{i\le\kappa d/1000}2^i$ states that can do this in
the following block. Any one state at that cut costs at
most $1/N+1/(Na_t)$ in proportion. Sum over all cuts and
sequences, still saving a power of N.

For each retained sequence let $y=\lfloor a_*x\rfloor+z_*$
on the whole octave. On its true paths, except for those
early visits, selection and label are read from y, and
$$
                   U(x)=a_* x\, U(y)/y
$$
on selected paths by multiplying the one-step identity.
Use this formula to define a bounded test on the entire octave,
zero outside I, for $y\le0$, for no selected label at y or
when the argument is outside $[c_*,1]$. Against this test
replace the sequence indicator by P. There is no need to
multiply the rare early-visit error by a polynomial norm.

For fixed y the test is supported on a subinterval and has
form $g_C(hx)e(\xi\psi_C(hx))$ with
$c_*/(2N)\le h=a_*U(y)/y\le1/N$ if nonempty. Uniformly
in every real additive frequency $\theta$,
$$
  \frac1N \left|\sum_{x\ {\rm in\ that\ interval}}
        g_C(hx)e(\xi\psi_C(hx)+\theta x)\right|
                       \ll W^{-1/2}.                             \tag{K5}
$$
Indeed for large W the second derivative has constant sign
and magnitude comparable to $W/N^2$. Consecutive phase
increments are monotone with steps $\gg W/N^2$, in a range
of length $O(W/N)=o(1)$. At most $O(1+N/\sqrt W)$ of them
are within $\sqrt W/N$ of an integer. On the other boundedly
many intervals, telescope by dividing the exponential
difference by $e(\Delta)-1$ at increment $\Delta$. Both
supremum and summed variation of the reciprocal are
$O(N/\sqrt W)$ on each interval by monotonicity and the
integral of its derivative. The amplitude costs bounded
supremum plus variation. This proves (K5).

Expand P in additive characters modulo N and use
(K5) for each y. The cost per retained sequence, besides the
mean approximation error, is at most
$$
       O\big(N^{\kappa/2}(2+N^{.12\kappa}) W^{-1/2}\big)
                    \ll W^{-.4}.
$$
Summing the errors over the sequences and restoring the
discarded mass gives a bound $O(e^{-c_3(\log W)^{1/25}})$
on this octave average, sufficient for §2. Finally choose
tests on any finite family of labels and rotate their
amplitudes independently to align the integrals. Take suprema
and exhaust the family to prove (K1).

## 4. Extensions

**Higher derivatives.** Fix $0<\delta\le1$ and an integer
$k\ge2$. In (K1) one can instead assume
$$
      \|g\|_{C^1}+\|\psi\|_{C^k}\le C_0,\qquad
                 |\psi^{(k)}|\ge c W^{-1+\delta}.                \tag{K6}
$$
Constants can depend on $k,\delta$. The test can vary with W.
Only §3 changes. For $k=2$ the monotone increment proof now
uses cutoff $W^{\delta/2}/N$, giving $O(W^{-\delta/2})$ in
(K5). For general k one has there
$$
                 O(W^{-\sigma}),\qquad
                \sigma=\delta/(k 2^{k-1}).                       \tag{K7}
$$
To see this, first remove the amplitude by partial summation.
Apply $k-2$ steps of differencing. For a unit-modulus phase
sequence on a subinterval of length at most N, zero elsewhere,
the squared absolute sum divided by $N^2$ is bounded by
$1/N$ plus twice the mean over $1\le l\le N$ of the absolute
normalized correlation at shift l, by expanding the square.
Each new sum is on an interval again. Discard shifts
$l<N W^{-\delta/(2k)}$ at cost $O(W^{-\delta/(2k)})$ at
each step. The last phase has second derivative of constant
sign, given by integrating the original kth derivative over
the box of shifts. Its absolute value lies between
$c' W^{\delta/2}/N^2$ and $C' W/N^2$ on the remaining
interval. Apply the same monotone increment proof with
cutoff $W^{\delta/4}/N$. Taking successive square roots,
using $\delta/(2k)\le\delta/4$, proves (K7).
Choose $\kappa=\sigma/100$ in Ordinary throughout §3.
Then $N^{\kappa/2}(2+N^{.12\kappa})=O(W^{.04\sigma})$,
so §3 gives the same conclusion. Finite interval partitions
with boundedly many pieces satisfying (K6) at possibly
different orders also work, provided the original test has
the global first derivative bound used in (K2). Thus every
fixed nonaffine real analytic phase on a neighborhood of
the interval works by a finite cover.

**Several targets.** Let P be any set of positive integers
with $\#(P\cap[1,Y])\le C_1 Y^{.97}$ for $Y\ge1$. For
each launch stop at the first member of P, naming that
member as the label. One may also use the full escaping
labels on simple infinite orbits avoiding P. Formula (K1)
holds for the sum over **all these labels together**, and
likewise (K6), with constants also depending on $C_1$.
The set of all periodic sites is permitted. Indeed on this
set $T^k$ is injective, and in the counting argument in §1
one may use $.61k$ in place of $.6k$ since
$H_2(.61)<.97$ and $3^{.61}<2$.

To prove the extension, (K2) may now fail on P. For (K3)
the basic replacement costs $O(X^{-.03})$ extra.
For the trit estimate use the same short computation
on many pieces. Divide the y interval into pieces of length
$M=\lfloor X^{.01}\rfloor$ and apply TAO (1) with
$r=\lfloor(\log_2 M)/4\rfloor$ on each full piece,
ignoring a final partial piece. All launches under
consideration remain below $O(X(3/2)^r)$ through r
dates, so the **total** number encountering P within r
dates is
$$
             O_{C_1}\big(2^r(X(3/2)^r)^{.97}\big)=O_{C_1}(X^{.98}).
$$
This suffices for (K3), with the remaining arguments in §2
unchanged.

At a prescribed cut in §3 all possible states have size
$O_\kappa(Na_t)$ by the offset caps in Ordinary §2.
With $L=\lfloor\kappa d/1000\rfloor$ the states that can
encounter P in the next block therefore cost a proportion
$$
     O_{\kappa,C_1}\big((Na_t)^{-.03} 2^L(3/2)^{.97L}\big)
             \ll_{\kappa,C_1} N^{-.0007\kappa}.
$$
Here $.03\cdot .08-(1+.97\log_2(3/2))/1000>.0007$.
The sum over sequences is still negligible. This verifies
the only change to §3 and proves the simultaneous version.

## 5. Limitation

For a linear phase in U the whole oscillation at fixed endpoint
is an additive character. The same proof loses (K5) for the
nearby Fourier indices of P. The result above applies directly
to log U, including each winding of the first-hit phase. It
does not estimate the mass of a basin.

[prior]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/further-20261216/sieve/CURVATURE.md
[ordinary]: https://github.com/GettysburgResearch/collatz/blob/20d90d613937e5e1025bc9641a15eabf54cbe6c4/research/gln-collatz-20261229/cutoff/Ordinary.md
[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[fourier]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/FOURIER.md
[moments]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MOMENTS.md
[source]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/phase/SOURCE.md
