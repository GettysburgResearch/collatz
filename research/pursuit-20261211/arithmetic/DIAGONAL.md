# A single joint cell at the integer 1

**Proposed theorem, using the real density estimate.** The following
finite test uses independent binary words, one congruence and one
inequality. For an integer \(d\ge2\) put \(m=128d\). For
\(w=(w_0,\ldots,w_{m-1})\in\{0,1\}^m\) put
\[
 B(w)=\sum_{j=0}^{m-1} w_j2^j3^{w_{j+1}+\cdots+w_{m-1}} .
\]
Count the words satisfying
\[
      3^d\mid 2^m-B(w),\qquad
             0\le d\,4^d(2^m-B(w))<2^m 3^d.                       \tag{1}
\]
Call the count \(N_d\). We propose that the limit
\[
                    L=\lim_{d\to\infty} d\,4^d\,2^{-128d} N_d     \tag{2}
\]
exists, is strictly positive and is at most \(1/2\).
**Equality holds if and only if every positive integer reaches 1.**
If p is the least positive integer avoiding 1, the deficit is
at least \(c/p^2\) for an absolute \(c>0\). An additional
upper bound in §4 uses the finite floor estimate.
We do not prove the requisite lower bound \(L\ge1/2\).

This argument uses neither a normal approximation for the hitting
time nor a limiting density of the basin for the equivalence. Its
substantial analytic input is [the real density theorem](DENSITY.md),
including the shifted Fourier estimate on which that theorem rests.
The integer to test and the exact value \(1/2\) are both fixed.
The window shrinks at the rate of the return multiplier of 1,
with a further factor \(1/d\).

## 1. The total mass on the odd mesh

Let \((R,Z)\) have the joint stationary law of the two simultaneous
fair affine branches on the real numbers and the 3-adic integers.
Use the density f of R from [Density](DENSITY.md), with f zero
on the nonpositive axis. For positive odd D put
\[
         a_D=\frac1D \sum_{p\ge1,\ p\ {\rm odd}} f(p/D).
\]
The pointwise density equation gives, for \(x>0\),
\[
 f(x)= f(2x)+\tfrac13 f((2x-1)/3)
     = \frac13 \sum_{j\ge1} f((2^j x-1)/3).                       \tag{3}
\]
The term at infinity vanishes. In the sum for \(a_D\), the
positive labels \(2^j p-D\) run through every positive odd
integer exactly once. Factor the sum of that label and D into a
power of two and its odd part. Thus \(a_D=a_{3D}\).
As \(D\to\infty\) the odd-mesh Riemann sums tend to half the
integral. Indeed f is bounded, continuous off a countable set
and \(O(x^{-2})\) at infinity. Hence
\[
          a_D=\tfrac12\qquad(D\ge1\ {\rm odd}).                    \tag{4}
\]

## 2. Deterministic transport along the diagonal

Let \(U(p)=(3p+1)/2^{v_2(3p+1)}\) on the positive odd integers.
For an odd y define
\[
      W_d(y)=\lim_{\delta\downarrow0}
        \frac{3^d}{\delta}\Pr(y-\delta<R\le y,\ Z\equiv y\bmod3^d).
\]
Then this limit exists and
\[
              W_d(y)=\sum_{p:\ U^d(p)=y} f(p).                    \tag{5}
\]
All sums with U take only positive odd p. In particular the
probability distribution \(2W_d\) is exactly the law of \(U^d\)
started from the distribution \(2f(p)\). The array retains the
entire pointwise system with full support.

To prove this, group the outer bits of the affine series into
geometric gaps \(g=(g_1,\ldots,g_d)\), each at least one. With
\(s=\sum g_i\), \(s_j=\sum_{i\le j}g_i\), each prescribed
tuple has probability \(2^{-s}\). Given g the sample is
\[
   \left(\frac{B_g+3^d R'}{2^s},\frac{B_g+3^d Z'}{2^s}\right),
   \qquad B_g=\sum_{j=1}^d3^{j-1}2^{s-s_j},
\]
where the primed pair is independent with the original law.
The ternary condition is \(3^d\mid 2^s y-B_g\). It says exactly
that g is the reverse list of odd gaps of some p with \(U^d p=y\).
Indeed the first gap requires \(3\mid 2^{g_1}y-1\). Replacing y
by the positive odd integer \((2^{g_1}y-1)/3\) leaves the analogous
congruence with one fewer gap. At the end
\[
          p=(2^s y-B_g)/3^d,\qquad 2^s y\le4^d p,                 \tag{6}
\]
the inequality following from \(3u+1\le4u\) at every odd input u.
Conversely the gaps are unique by successive forward iteration.
[Lean](Diagonal.lean) checks the peeling, positivity, actual path
and scale inequality. In particular no sign of \(2^s y-B_g\)
is needed as a hypothesis.

For \(d\ge1\) the exact finite-width identity is therefore
\[
 \frac{3^d}{\delta}\Pr(y-\delta<R\le y,\ Z\equiv y\bmod3^d)
   =\sum_{p:\ U^d(p)=y}\frac1{v_p}
                  \int_{p-v_p}^p f(t)\,dt,\qquad
   v_p=\delta\,2^s/3^d\le\delta(4/3)^d p/y.                       \tag{7}
\]
The density factor and the geometric probability have cancelled
exactly. As long as \(v_p\le p/2\), the corresponding term is
\(O(p^{-2})\). This proves (5) by dominated convergence and
left continuity, with \(d=0\) immediate.

Take \(\delta_d=(3/4)^d/d\). The difference between the left side
of (7) and \(W_d(y)\) tends to zero, uniformly in y and even in
the sum norm over all odd y. Indeed each p occurs once, and the
supremum error in replacing its one-sided mean for \(0<v\le p/d\)
by \(f(p)\) tends to zero with the same summable majorant.
Since \(U(1)=1\), the sets of p reaching 1 by d odd steps are
increasing. We obtain
\[
  \lim_{d\to\infty}d\,4^d
       \Pr(1-\delta_d<R\le1,\ Z\equiv1\bmod3^d)
       =\sum_{p:\ \exists j,\ U^j p=1} f(p).                      \tag{8}
\]
Every term in (4) for \(D=1\) is strictly positive, and every
positive even integer reaches its odd part. This proves the desired
equivalence for the joint cell.

## 3. Exactly \(128d\) bits suffice for the limit

Take the first m outer bits and let \((R_m,Z_m)\) be the affine
image of zero. Listing the bits in application order gives the
quantity \(B(w)/2^m\) in both coordinates. Thus the joint cell
for that finite sample is precisely (1). If the number q of ones
is at least d then \(Z_m\equiv Z\bmod3^d\). The exceptional
probability is \(\le 2^{d}(3/4)^m\) by the expectation of \(2^{-q}\).

Also \(R-R_m=3^q 2^{-m} R'\), so
\[
       \Pr(R-R_m>2^{-4d})\le 2^{2d}
         \left(\frac{1+\sqrt3}{2\sqrt2}\right)^m\mathbb E\sqrt R .
\]
Off this event a changed real decision requires R to be within
\(2^{-4d}\) of a boundary. Its probability is \(O(2^{-4d})\)
by boundedness of f. All three errors still tend to zero when
multiplied by \(d4^d\), since
\(16((1+\sqrt3)/(2\sqrt2))^{128}<1\).
This proves (2), with value given by (8).

## 4. Size of a possible deficit

An omitted odd p costs at least \(f(p)\gg p^{-2}\).
If p is the least omitted positive integer it is odd. All
omitted starts stay at least p for their entire trajectories.
In particular
\[
          p^{-2}\ll \tfrac12-L \ll p^{-1}.
\]
The upper bound simply sums the tail of f. With the additional
input [Barrier, (1)](BARRIER.md), it sharpens to
\[
                  \tfrac12-L \ll p^{-1.061}.
\]
Indeed set \(l=\lfloor\log_2 p\rfloor\). At binary rank \(j\ge l\)
the number of omissions is \(O(j^2 2^{j-0.06102 l})\), since they
all pass the finite floor test. Multiply by \(O(2^{-2j})\)
and sum, absorbing the logarithmic factors. This upper bound still
allows an isolated missing basin.

## Verification boundary

[Diagonal.lean](Diagonal.lean) checks the reverse congruence
and path arithmetic over the integers. It imports
[Local.lean](Local.lean) for realization. Equations (2)–(5),
the distributional conclusions, truncation estimates and analytic
inputs are written mathematics. The sign of the deficit is known
from its representation as a sum of positive masses. Showing it
is zero remains open.
