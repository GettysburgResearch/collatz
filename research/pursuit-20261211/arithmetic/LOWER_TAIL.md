# Counting odd steps without stopping at the first visit to 1

**Proposed written theorem.** For the shortcut map
\(T(2u)=u,\ T(2u+1)=3u+2\), choose x **uniformly** among the
integers in \([X_n,2X_n)\), with \(X_n=(2/\sqrt3)^n\).
Count the odd departures in the first n steps, continuing even
after entry into a cycle:
\[
 S_n(x)=2Q_n(x)-n,\qquad Q_n(x)=\sum_{0\le i<n}(T^ix\bmod2).
\]
Write \(d=\ln3,\ c=\ln(2/\sqrt3),\ \lambda=2c/d\).
For each periodic component C (all starts eventually reaching
one given cycle) let \(h_C\) be its density, \(\beta_C\) the mean
of the signs \(2(y\bmod2)-1\) around that cycle, and put
\[
                  v_C=1-\beta_C/\lambda .
\]
The component of 1 has \(v_1=1\). Every other cycle has
\(0<v_C<1/2\). Let \(\overline\Phi\) denote the standard normal
upper tail.

* For each fixed \(a>0\),
  \[
    \boxed{\quad\lim_{n\to\infty}\Pr(S_n\le-a\sqrt n)
             =\sum_{C\ {\rm periodic}} h_C\overline\Phi(a/v_C).\quad}   \tag{1}
  \]
  In particular equality of this **single probability limit**
  with the fair-sign limit at **any one** positive a is equivalent
  to universal convergence to 1. An escaping component contributes
  nothing on the right.
* For **any** \(a=a_n\to\infty\) with \(a_n=O(\sqrt{\ln n})\),
  \[
       \boxed{\qquad
       \frac{\Pr(S_n\le-a_n\sqrt n)}{\overline\Phi(a_n)}
                     \longrightarrow h_1 .
              \qquad}                                                \tag{2}
  \]
  The same ratio limit holds with the fair binomial tail in the
  denominator. For example one may use \(a_n=\sqrt{10\ln n}\),
  testing a fraction on the scale \(n^{-5}/\sqrt{\ln n}\).
  The upper estimate for the contribution outside the basin of 1
  in this range is \((1+o(1))\overline\Phi(2a_n)+O_A(n^{-A})\)
  for each fixed A.

Both formulas hold with any fixed interval ratio \(b>1\) replacing
2 and any \(\ln X_n=cn+O(1)\). We have **no lower estimate
matching the full fair tail** without the unknown factor \(h_1\).

For context, see Leen's [Brownian motion in Collatz orbits](https://doi.org/10.5281/zenodo.23252395)
and [Brownian structure](https://doi.org/10.5281/zenodo.23652463)
for passage clocks and [Paper 191, §7](https://rstation.ai/problems/collatz/papers/191/v2)
for a comparison with moderate deviations. The observable here
continues through all later laps. We give a proof using the
[proposed source transfer](../symbolic/Symbolic63Transfer.md)
and [component density argument](../pointwise/Pointwise63Critical.md)
with their cited inputs, without invoking a first-time Gaussian
law or assuming that only one cycle exists.

## 1. A finite certificate for repetition

If \(x\le2X_n\) at the original scale and
\[
                  3^{n-2Q_n(x)}>4(n+1)^2,                          \tag{3}
\]
two of the **departure** states have already been equal. Indeed for
n distinct positive integers \(y_i\), the product
\(\prod_i(1+1/y_i)\) is at most \(n+1\), by ordering them. Thus
with distinct departure states,
\[
             2^n T^n x\le3^{Q_n(x)}x(n+1).
\]
Square, use \(T^n x\ge1,\ x^2 3^n\le4\cdot4^n\), and cancel.
[Lean proves this implication](LowerTail.lean) in natural integers,
including the product bound. For another fixed b and bounded shift
of \(\ln X_n\) replace 4 by a fixed constant. Consequently a
negative excursion of order \(\sqrt n\) in this test eventually
comes **only** from periodic components.

For a cycle of length p with q odd departures the strictly positive
affine correction gives \(3^q<2^p\), whence \(\beta_C<\lambda\).
There must be an odd departure, since halving alone cannot return
a positive integer. Outside the cycle of 1, the all-prefix growth
inequality in [OneBit.lean](OneBit.lean) applied around the cycle
gives \(4p\le7q\), as [checked here](LowerTail.lean).
Thus \(\beta_C\ge1/7>\lambda/2\), using \(4^7<3^9\).
This proves the claimed ranges for \(v_C\).

## 2. A replacement at an intermediate scale

Write \(I_s=[e^s,b e^s)\), with the uniform law on its integer
points. Let \(D_i\) be a walk of independent fair signs with
\(D_0=0\) and put
\[
     s_i=\ln X_n-ci+\tfrac d2D_i,\quad L=\lceil n^{1/8}\rceil,\quad
     \sigma=\min\bigl(\{i:s_i\le L\}\cup\{n-L\}\bigr),\quad R=n-\sigma .
\]
Given this walk draw Y uniformly in \(I_{s_\sigma}\).
For **any** invariant binary label B, the joint laws
\[
        (S_n(x), B(x))\qquad\text{and}\qquad
        (D_\sigma+S_R(Y), B(Y))
\]
differ in total variation by \(O_A(n^{-A})\) for every fixed A.
This assertion compares distributions. It does not couple all
parities through \(\sigma\) with independent bits.

Here is the argument. For a bounded test of norm at most one, after
i synthetic steps with partial sign sum z one must average a test
of \((z+S_{n-i}(x),B(x))\) on \(I_{s_i}\). At a continuing state
\(s=s_i>L,\ m=n-i>L\), the even and odd starts have relative
weights \(1/2+O_b(e^{-s})\). The even images fill \(I_{s-\ln2}\)
up to endpoints. The odd images fill one class modulo three of
\(I_{s+\ln(3/2)}\), again up to endpoints. The remaining test
uses \(z-1\) or \(z+1\) respectively, the sign sum over \(m-1\)
steps from the image and the invariant label there.
Compare this one class with the full interval by
[the specified-residue estimate](../symbolic/Symbolic63Transfer.md)
at depth one. Indeed the test is determined by the pair of exact
state and odd count after \(t=\lfloor L/8\rfloor\) steps, since
\(t\le m-1\). One can partition the interval into full blocks of
length \(2^{\lfloor L/2\rfloor}\) with an exponentially small
relative remainder. The ratio of block exponent to t gives a fixed
margin for that estimate. The one-step error is \(O_{b,A}(L^{-A})\)
uniformly in z and the test. Iterate at most n times and increase
the power. This proves the replacement, including for tests
depending on n.

We will use a companion consequence for a fixed periodic component C.
For large s, a uniform integer in \(I_s\) lies in C with probability
\(h_C+o(1)\) by [the local density formula (9)](../pointwise/Pointwise63Critical.md).
Moreover except for probability \(o(1)\), those in C are already
on the cycle after \(\lceil 3s/c\rceil\) steps. For this last assertion
apply [the bounded local transfer (11)](../pointwise/Pointwise63Critical.md)
with test \(e^v\mathbf1_{[0,\ln b)}(v)/(b-1)\) in the starting
logarithm and terminal indicator of belonging to C but being off
its cycle. The normalization costs \(o(1)\). Stop at a fixed large
logarithmic cutoff M or remaining time M. With probability tending
to one the scale hits M before half the steps are used, by the
negative drift and the variance bound. The integers at that scale
belong to a finite set depending on M. All members of C in it reach
their cycle within a fixed time. The remaining error decreases to
zero as M grows. In particular the two conclusions hold uniformly
on \(L-\ln2\le s\le L\).

## 3. The random time left after reaching the cutoff

For any fixed \(u_0>0\), uniformly over
\(u_0\le u\le K\sqrt{\ln n}\), with fixed K, we have
\[
       \Pr\left(R\ge\frac{u\sqrt n}{\lambda}+O(L)\right)
                       =(1+o(1))\overline\Phi(u) .                   \tag{4}
\]
Here any bounded multiple of L may be used with either sign.
Set \(t=n-\lceil u\sqrt n/\lambda+O(L)\rceil\). For large n this
is less than \(n-L\). The event is first crossing by time t.
In the unrestricted walk its probability lies between
\[
               \Pr(s_t\le L),\qquad
               \Pr(s_t\le2L)+O(e^{-\eta L})
\]
for some \(\eta>0\). After crossing, the probability of rebounding
more than L by any prescribed additional time is at most
\(e^{-\eta L}\), by the negative drift and the exponential moment
at a sufficiently small positive \(\eta\). Condition on the first
crossing date.

Both thresholds give
\[
  D_t/\sqrt t\le -u+O((1+u^2+L)/\sqrt n),
\]
since \(2c/d=\lambda\). For completeness, on
\(|j|\le C\sqrt{t\ln n}\) with the correct parity, Stirling's formula
gives \(\Pr(D_t=j)=(1+o(1))\,2 e^{-j^2/(2t)}/\sqrt{2\pi t}\)
uniformly, by expanding the entropy through the quadratic term.
Take \(C>K+3\). The part beyond this window is negligible even
relatively by the exponential fair-sign bound. Summation of the
Gaussian on a mesh of size \(2/\sqrt t\) gives a relative error
\(O((1+u)/\sqrt t)\) by monotonicity and the normal tail bound.
The displayed shift of the threshold also has relative effect
\(o(1)\), as its product with \(1+u\) tends to zero. This proves
(4) and the binomial comparison in (2).

At a spatial crossing,
\[
                 D_\sigma=-\lambda R+O(L).                         \tag{5}
\]
If the walk instead reaches remaining time L while still above
the cutoff, \(D_\sigma\ge-O(L)\) and \(S_R(Y)\ge-L\).
This alternative cannot supply the requested negative deviation.

## 4. Resolving the negative tail

At a spatial crossing all possible Y have \(\ln Y=L+O_b(1)\).
By [the finite stopping bound](Delay.lean), uniformly in R and Y,
\[
 S_R(Y)\ge-O_b(L),\qquad
 S_R(Y)\ge R/7-O_b(L)\quad\text{if Y never hits 1}.                 \tag{6}
\]
Indeed take any integer \(j=O_b(L)\) with \(Y^4\le2^j\) in
`Delay.bounds`. [Lean](LowerTail.lean) also checks the resulting
cleared inequalities when a bound on the negative prefix sign sum
is given.

Fix a periodic component C. Use §2 with its membership indicator.
By (5)–(6) any contributing walk has
\(R\ge a\sqrt n/\lambda-O_b(L)\). On **each** such walk, except
for a conditional probability \(o(1)\), all Y in C have entered
the cycle by \(O(L)\) steps. For those Y,
\[
      D_\sigma+S_R(Y)=-(\lambda-\beta_C)R+O_{C,b}(L).
\]
This approximation holds by counting full laps and bounding the
initial segment and one remaining partial lap. The good Y in C
have conditional probability \(h_C+o(1)\) uniformly at the
stopping scale. For fixed a use (4) with \(u=a/v_C\) for both
bounds. This gives the summand of (1). By (3) the event excludes
every escape for large n. The union of periodic components left
after a sufficiently long finite list has arbitrarily small density
by [ONEBIT, §2](ONEBIT.md) and local convergence by
[the local density formula](../pointwise/Pointwise63Critical.md).
This proves (1).

Now allow a to grow as in (2). Use C equal to the basin of 1.
The approximation error from exceptional Y within C is
\(o(1)\) **times** the probability that R has passed the necessary
lower threshold from (6). Thus it is \(o(\overline\Phi(a))\),
also for these rare tails. Formula (4) gives the main term
\(h_1\overline\Phi(a)\). Outside C, (5) and the second inequality
of (6) require
\[
             (\lambda-1/7)R\ge a\sqrt n-O_b(L).
\]
In particular \(R\ge 2a\sqrt n/\lambda-O_b(L)\). Use (4) at
\(u=2a\) and the error of §2. The superpolynomial error is
negligible relative to \(\overline\Phi(a)\) since the upper
constant for a is fixed. Also
\(\overline\Phi(2a)=o(\overline\Phi(a))\). This proves (2).

## 5. What is identifiable from these counts?

Write \(M(a)\) for the limit on the left of (1). The densities of
nonempty components are positive. Since all \(v_C\le1\) and only
the cycle of 1 has \(v_C=1\), a single equality
\(M(a)=\overline\Phi(a)\) at any positive a forces the entire
density onto that cycle. The positivity follows ultimately from
[Mazur's positive lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/).
In fact
\[
 \frac{M(a)-\overline\Phi(2a)}{\overline\Phi(a)-\overline\Phi(2a)}
                   \le h_1\le \frac{M(a)}{\overline\Phi(a)} .
\]
The total density of escaping starts is \(1-2M(0+)\).
The function M on positive arguments even identifies the total
density at **each distinct periodic odd fraction**. To see this,
differentiate on compact subintervals of \(a>0\). This is justified
since \(v^{-1}\exp(-a^2/(2v^2))\) is uniformly bounded there over
\(0<v\le1\). For \(j=0,1,2,\ldots\),
\[
 -\sqrt{2\pi}M'(\sqrt{2(j+1)})=
      \sum_C \frac{h_C}{v_C}e^{-1/v_C^2}(e^{-1/v_C^2})^j .
\]
These are all the moments of a finite positive measure on
\([0,1]\). Polynomials approximate continuous functions uniformly
there, so the measure is determined. Recover the positive scales
and undo the weights. Cycles with the same odd fraction are grouped.
This is an identification result from limiting data, without any
assertion of an effective convergence rate.

[LowerTail.lean](LowerTail.lean) uses stock Lean and verifies the
integer repetition certificate, the cycle inequality, and the
finite stopping estimates. The probability limits, use of the
transfer bound and identification from the moments are written
mathematics.
