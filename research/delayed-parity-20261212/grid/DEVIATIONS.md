# Exact exponential counts for absolute-gap deficits

**PROPOSED written results G18.** Use
\(T(2u)=u,\ T(2u+1)=3u+2\) and binary Haar input x. Let
\(Q_n\) count odd departures through n dates. For an odd
positive integer g put \(y=x+2^a g\) and
\[
     H=\mathbb E_x|Q_{a+k}(y)-Q_{a+k}(x)|,\qquad
     V=\mathbb E_x(Q_{a+k}(y)-Q_{a+k}(x))^2,\qquad
     D_H=1-H/\sqrt{k/\pi},\quad D_V=1-V/(k/2).
\]
Take \(a\to\infty,\ k/\sqrt a\to c\in(0,\infty)\). The outer
probability below is for a **uniform odd g modulo \(2^k\)**.
Each statistic depends only on this residue.

The inputs are [ABSORPTION G14](ABSORPTION.md),
[REALIZATION](../gates/REALIZATION.md) and
[CROSSOVER](CROSSOVER.md) with all dependencies there. For the
joint strict gap we also use [VARIANCE](../gates/VARIANCE.md).
No December 11 OpenAI preprint is required. The thresholds here
are ineffective. We make no assertion for a prescribed ordinary x.

## 1. The rate function

Put \(\gamma=\log_2 3,\ A=1/2,\ B=1/\gamma-1/2\) and
\(Z\sim N(0,1/(4c^2))\). For \(0\le m\le1\) put
\[
 \begin{split}
   M_c(t,Q)&=\Pr(Q-At<Z<Q+Bt),\\
   L_H(c,m)&=\max_{Q\in\mathbb R}
                \int_0^m \frac{M_c(t,Q)}{2\sqrt{1-m+t}}\,dt.
 \end{split}                                                       \tag{1}
\]
The function \(L_H(c,\cdot)\) increases strictly and continuously
from zero to the largest limiting deficit in CROSSOVER (1).
For \(m>0\) denote its unique maximizing center by \(Q_H(c,m)\).

**G18.** The random deficits \(D_H\) satisfy a large deviation
principle at speed k in base two, with good rate function
\[
        I_H(d)=
        \begin{cases}
           L_H(c,\cdot)^{-1}(d),&0\le d\le L_H(c,1),\\
           +\infty,&\text{otherwise}.
        \end{cases}                                                \tag{2}
\]
In particular for \(0<m<1\)
\[
 \boxed{\quad
   \#\{g\bmod2^k\ \text{odd}:D_H\ge L_H(c,m)\}
                       =2^{(1-m+o(1))k} .\quad}                   \tag{3}
\]
The same holds with strict inequality. At \(m=1\) the rate
refers to neighborhoods and does not guarantee attainment of
the exact limiting endpoint at finite k.

There is a unique limiting configuration responsible for (3).
In the \((Q,r,p)\) coordinates of CROSSOVER §1 it consists of
the **single final triangle**
\[
          \left(Q_H(c,m)+A(1-m),\quad1-m,\quad1\right).            \tag{4}
\]
For every open neighborhood of this list in the local topology
of REALIZATION §1, the fraction of the shifts in (3) outside
that neighborhood is exponentially small. In particular these
shifts typically have a q near
\(\lfloor a/2\rfloor+k(Q_H(c,m)+A(1-m))\) for which \(g3^q\)
has a signed residue prime to six with binary log near
\((1-m)k\) at precision near k. Here each tolerance may be any
fixed positive fraction of k. There are no other triangles
of height bounded away from zero in any fixed compact range of
the normalized spatial coordinate, with the same exponential
exception convention.

## 2. Erasing absorption intervals under a convex test

For a limiting list \(\mu\) write \(d_i=p_i-r_i\) and
\(m=\sum d_i\le1\). In the G14 limit the normalized absolute
moment is \(\sqrt\pi\,\mathbb E|X(1)|\). Conditional on \(Z=z\),
the gap X follows speed-\(1/2\) Brownian motion. In each of
finitely many disjoint active intervals it is absorbed at the
first zero, restarting at the right endpoint. With
\[
      C_i=Q_i-Ar_i,\qquad
      \tau_C(z)=\max((C-z)/A,(z-C)/B)
\]
the active interval for i starts at \(r_i+\tau_{C_i}(z)\)
and ends at \(p_i\), if nonempty. Its length is
\[
             a_i(z)=(d_i-\tau_{C_i}(z))_+,\qquad
             a(z)=\sum_i a_i(z).
\]
This holds for almost every z by G14.

For any convex terminal test of at most linear growth the
conditional expectation is at least that for free Brownian
motion run just for time \(1-a(z)\) at the same speed.
Indeed process the intervals backwards, retaining every free
interval. Gaussian convolution preserves convexity, and an
absorbed Brownian segment acting on a convex test dominates
the unchanged test by conditional Jensen, since it is a
martingale. Each transition preserves pointwise inequalities
of test functions. This proves the assertion by deleting the
absorbed segments one at a time from last to first. In
particular
\[
      \sqrt\pi\,\mathbb E(|X(1)|\mid Z=z)\ge\sqrt{1-a(z)}.         \tag{5}
\]
This deletes the **entire active interval**, including its
motion before the first hit.

Put \(G(v)=1-\sqrt{1-v}\) on \([0,1]\), increasing and convex.
For \(m>0\), pointwise in z,
\[
     G(a(z))
        \le\sum_i\frac{d_i}m G\!\left(\frac m{d_i}a_i(z)\right)
        \le\sum_i\frac{d_i}m G((m-\tau_{C_i}(z))_+).             \tag{6}
\]
Indeed \(0\le(m/d_i)a_i(z)\le(m-\tau_{C_i}(z))_+\).
Finally
\[
       \mathbb E G((m-\tau_C(Z))_+)
                 =\int_0^m\frac{M_c(t,C)}{2\sqrt{1-m+t}}\,dt     \tag{7}
\]
by integration of \(G'\).
Together (5)–(7) give the bound \(D_H(\mu)\le L_H(c,m)\)
on the limiting deficit. The empty list gives zero deficit.

Equality for \(m>0\) requires just one triangle. With more
than one, take an index with \(d_i<m\). The second inequality
in (6) is strict whenever \(0<\tau_{C_i}(Z)<d_i\), an event
of positive probability. For a single triangle with \(p<1\),
on the event \(0<\tau_C(Z)<m\) there is positive initial free
time and positive final free time. The final convolution of
absolute value is strictly convex by its positive Gaussian
second derivative. The initial state of the absorbed segment
is nonzero almost surely, and the segment has positive variance
given that state by the stopped second moment formula. Thus (5)
is strict on this event. When \(p=1\), the absolute value
through a final absorbed segment is a martingale by the fixed
sign until zero. Hence (5) is an equality, and (4) gives the
matching configuration.

To see uniqueness of the center, the derivative of \(M_c(t,Q)\)
in Q divided by the density of Z at Q is strictly decreasing
in Q for each \(t>0\), as in CROSSOVER (12). The optimum lies
strictly between zero and \((A-B)m/2\) by the sign change there.
This applies with the new weight in (1). Continuity of the
maximum in m follows from (7) by bounded convergence and
compactness of the center range. Strict increase follows
pointwise in the expectation in (7), using positive density
on every nonempty interval.

## 3. From limiting lists to finite counts

By REALIZATION (2), the cost of a list \(\mu\) is exactly
\(m=\sum d_i\) on the compact admissible set and infinite
elsewhere. Convergence of actual lists to an admissible one
implies convergence of the corresponding gap laws by G14.
The normalized first absolute moments converge too since
\(\mathbb E_x (Q_{a+k}(y)-Q_{a+k}(x))^2/k\le1\).
The limiting deficit is continuous on the compact admissible
set by the diagonal realization argument of REALIZATION §6.
The same open and closed set argument therefore transfers its
large deviation principle to \(D_H\): the rate at d is the
infimum of m among admissible lists with that limiting deficit.
Indeed a closed target set can only receive lists tending to
its compact inverse image, and an open target set eventually
contains all experiments from a neighborhood of each point of
its inverse image.

By §2 and strict increase, this infimum is (2), attained by
(4) for positive d. The singleton is admissible since
\(0\le1-m<1\). The closed tail and open strict tail have the
same infimum at all interior thresholds, giving (3).
Restricting the closed tail to lists outside any prescribed
open neighborhood of (4) raises the infimum strictly by
uniqueness, compactness and lower semicontinuity. This proves
the exponential concentration assertion. For the concrete
residue statement, take a small open parameter box about (4)
inside a larger compact window and exclude all additional
labels on that larger window, using that the limit has just
one atom.

For comparison [VARIANCE](../gates/VARIANCE.md) gives the
parallel exponent with
\[
      L_V(c,m)=m\max_Q\int_0^1 w_V(t)M_{cm}(t,Q)\,dt,
      \qquad w_V(t)=(2/\pi)\sqrt{(1-t)/t}.
\]
Its optimizing configuration at \(m>0\) is a single **initial**
triangle, \(r=0,p=m\). Consequently for \(0<m<1\)
\[
     \limsup_k k^{-1}\log_2
        \Pr(D_H\ge L_H(c,m),\ D_V\ge L_V(c,m))<-m .               \tag{8}
\]
Indeed no list of cost at most m attains both bounds.
Compactness and the closed-set argument give the strict gap.
At \(m=1\) the centers are different by G13, so simultaneous
attainment of the two limiting thresholds is impossible for
all sufficiently large k. No exact joint rate in (8) is claimed.
