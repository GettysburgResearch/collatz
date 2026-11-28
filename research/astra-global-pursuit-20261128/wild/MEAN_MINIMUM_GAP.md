# A first-moment gap for the physical orbit minimum

Write \(m(v)=\min_{t\ge0}T^t(v)\), and let \(\mu\) be its ordinary
natural minimum law on all positive sources. Use the natural-law
existence and tightness from [Weaver 18](https://rstation.ai/problems/collatz/papers/18)
and the true first-landing floor in [Weaver 12, Theorem 14, (40)](https://rstation.ai/problems/collatz/papers/12).
There is an absolute \(c_0>0\) such that
\[
  \text{Collatz holds}\quad\Longleftrightarrow\quad
            \int (m-1)\,d\mu(m)<c_0.                                 \tag{1}
\]
Here the expectation is the nonnegative sum of the limiting atoms,
equivalently the limit of the expectations of the bounded truncations.
It need not be obtained by exchanging an unbounded observable with a
physical-source limit. Every escaping component forces the expectation
to be infinite. Each additional positive cycle costs at least \(c_0\)
in that expectation, independently of its height.

Indeed, if \(a\) is an odd ternary unit whose forward orbit always
stays at or above \(a\), then
\[
                            \mu(\{a\})\ge c/a                         \tag{2}
\]
with an absolute \(c>0\). Equation (40) gives at least \(cX/a\)
ordinary odd sources in \((X/4,X]\) whose first odd landing at or
below \(a\) is exactly \(a\), for all \(X\ge Ca\). Their earlier
even intermediate states exceed their next odd state. Hence their
global minimum is exactly \(a\). Divide by \(X\) for all-integer
sampling and use the fixed atom's natural density. This proves (2).

If \(C\) escapes, start at the least integer \(r_C\) in the component.
Its trajectory is simple and tends to infinity. Its successive
distinct future suffix minima \(a_j\) increase unboundedly. Each
jump follows the raw date at which the old minimum \(a_j\) occurs,
so \(a_{j+1}\le T(a_j)=(3a_j+1)/2\). All minima are odd, and all
after the first are units, since a positive odd image after an odd
departure is a ternary unit. For each integer \(M>r_C\) there is
therefore a minimum \(a_j\in[M,3M/2]\) satisfying (2). Different
components supply distinct such integers. If \(N(M)\) counts escaping
components having least source below \(M\), then
\[
              \mu([M,3M/2])\ge 2cN(M)/(3M).                          \tag{3}
\]
In particular, one escaping component forces
\(\int\min(m,R)\,d\mu(m)\gg\log R\) at large \(R\) by the tail-sum
formula. Infinitely many force that integral divided by \(\log R\)
to go to infinity, since \(N(M)\) then increases unboundedly.

The least state \(a\) of each positive cycle is also an odd unit.
A nonstandard cycle has \(a\ge3\), so its distinct minimum atom
contributes \((a-1)\mu(\{a\})\ge c/2\) to the excess mean.
Thus finite excess mean implies no escape and only finitely many
cycles. Conversely in that case every orbit reaches one of those
cycles, so its global minimum is bounded by the largest of their
minimum states: the natural minimum law has finite support.
Finally choose \(c_0=c/2\). A smaller excess mean excludes every
additional cycle and all escape; if Collatz holds the excess mean
is zero. This gives (1). The cited minimum-tail estimates give
arbitrary fixed inverse powers of \(\log M\), which do not by
themselves establish this first-moment bound.

The same floor gives a fully finite-source consequence. For any
fixed escaping component its distinct suffix minima between its
initial point and \(X/C\) number \(\gg\log X\) for all sufficiently
large \(X\), by their bounded successive ratio. Apply (40) at the
*same* physical scale \(X\) to every such minimum \(a\), omitting
bounded initial states. The source sets in \((X/4,X]\) are
disjoint since their genuine global minima differ, and each contributes
at least \((a-1)cX/a\ge cX/2\). Thus escape requires
\[
         X^{-1}\sum_{X/4<v\le X}(m(v)-1)\gg\log X
\]
at every sufficiently large cutoff. Each fixed additional cycle
similarly costs at least \(c/2\) on every sufficiently large cutoff.
In particular a liminf below \(c/2\) for that displayed finite
excess statistic, even after replacing \(m(v)\) by any computable
upper bound such as a finite-time orbit minimum, would prove full
Collatz. No favorable asymptotic liminf is established here.
