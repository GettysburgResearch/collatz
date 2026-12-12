# Frequency multiplicity on shorter arithmetic progressions

**Proposed written estimate, with a finite rational spacing check.** Put
\(\gamma=\log_2 3\), \(r_d=3^d/2^{\lfloor d\gamma\rfloor}\),
also for negative integers d. Suppose
\[
                  \|d\gamma\|\ge d^{-2-o(1)}\quad(d\to+\infty).
                                                                    \tag{1}
\]
Here and below the norm means distance to the nearest integer. One
external input giving (1) is the upper bound on the irrationality
exponent stated in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
The argument applies equally to any fixed irrational rotation satisfying
(1), with \(r_d=2^{\{d\gamma\}}\) in that formulation.

For an integer T growing to infinity and any fixed constant C, define
\[
 N_T(v)=\#\{(h,l):1\le h\le T,\ l\in\mathbb Z,\ |l r_h-v|\le C/T\}.
\]
Let J be an arithmetic progression of integers of length L, positive
integer step A and arbitrary initial term. Uniformly for \(1\le j\le T\),
\(L\ge T^{3/2}\), and \(1\le A\le T\), we obtain
\[
 \boxed{\quad
 \frac1L\sum_{k\in J} N_T(k r_j)
         \le T^{o(1)}\max\{A,\ T\sqrt{A/L}\}.\quad}                \tag{2}
\]
In particular the mean is subpolynomial on every ordinary interval
of length at least \(T^2\). The exact-product argument of
[CROWDING](CROWDING.md) used longer intervals near \(T^3\), without
an external exponent bound. Here rational products need only lie in a
small number of short intervals. We include repeated approximants.

## A denominator estimate

For \(d=j-h\) the ratio \(r_j/r_h\) is \(r_d\) or \(r_d/2\).
A contribution to \(N_T(k r_j)\) requires
\(\|k r_d\|\le 2C/T\). For each h and k there is at most one
such l for large T. For \(-T\le d\le T\), choose a reduced
positive approximation
\[
                    1\le q_d\le L,\qquad
                  |q_d A r_d-p_d|\le 1/L .                         \tag{3}
\]
This follows by pigeonholing multiples modulo one and reducing.
As k runs through any \(q_d\) successive terms of J, the phases
\(k r_d\) differ from a translate of the complete grid of mesh
\(1/q_d\) by at most \(1/L\). Use the first term as the anchor.
Consequently the contribution of this d to the mean in (2) is
\(O_C(1/T+1/q_d)\), by covering J with at most \(2L/q_d\)
such blocks. The denominators \(q_d\ge T\) already cost \(O(1)\)
in total.

Group the others by dyadic \(R\le q_d<2R\), and consider one group.
Put \(X=\max(1,T^2/L)\), so \(1\le X\le T^{1/2}\). The multiplicity
of any one rational approximant in this group is at most
\[
                        T^{o(1)}(1+\sqrt{X/(A R)}).                 \tag{4}
\]
Indeed, if two coincide, their indices differ by some
\(1\le D\le2T\) with \(\|D\gamma\|\ll1/(A R L)\), by taking
binary logarithms after (3). By (1) this means the indices are
separated by \(\gg (A R L)^{1/2}T^{-o(1)}\). Here (1) may be used
uniformly as \(\|D\gamma\|\ge D^{-2}T^{-o(1)}\) for
\(1\le D\le 2T\), adjusting a constant for bounded D.

Keep one index per distinct approximant and call the resulting set D.
For every fixed positive integer m we claim
\[
     |D|\le T^{o(1)}
       \left[T\left(1+\frac{A^{m-1}R^{2m-1}}{L}\right)\right]^{1/m}.
                                                                    \tag{5}
\]
Take all ordered m-fold products of the approximants. Their
corresponding products of \(A r_d\) have the form
\(A^m r_{d_1+\cdots+d_m}2^u\) with \(0\le u<m\). There are
\(O_m(T)\) possible sums and boundedly many u. Each rational
product is within \(O_m(A^{m-1}/(RL))\) of one of these centers,
by telescoping (3), since all individual factors are at most \(3A\).
The denominator of the product is at most \((2R)^m\). In each
such interval there are therefore at most
\[
                 O_m\left(1+A^{m-1} R^{2m-1}/L\right)
\]
distinct products, by the spacing of rational numbers with bounded
denominators.

The number of ordered pairs of m-tuples with equal products is
at most \(|D|^m T^{o(1)}\), by the prime-matching Cauchy argument
of [CROWDING, (7)](CROWDING.md#how-many-rational-products-can-agree).
The input fractions here are distinct, with numerators at most
\(6AR\) and denominators at most \(2R\). Both are polynomial
in T, as required by that divisor estimate. Cauchy from below,
using the number of distinct products just obtained, gives (5).

Fix a large integer M. For \(T^{1/M}\le R<T\) take
\(2\le m\le M\) with
\(T^{1/m}\le R\le T^{1/(m-1)}\). By (5),
\[
 \frac{|D|}{R}
  \le T^{o(1)} \left(1+A^{1-1/m} X^{1/m}\right).
\]
The second term is at most \(\max(A,\sqrt{AX})\). Multiplying
by the extra factor \(\sqrt{X/(AR)}\) in (4) costs at most
\(\sqrt{AX}\) on either term, since \(X^{1/m}\le\sqrt R\).
For \(R<T^{1/M}\) take \(m=M\) in (5). Now
\[
 \frac{|D|}{R}
  \le T^{o(1)}\left(T^{1/M}/R + A^{1-1/M} X^{1/M}\right).
\]
After the factor in (4) this is at most
\(T^{1/M+o(1)} O(\max(A,\sqrt{AX}))\), using
\(X^{1/M}\le T^{1/(2M)}\) for the extra product.
Sum over the logarithmically many groups and let M be arbitrarily
large. This proves (2).

## Consequence for a near-four stretch

Use the hypotheses and notation of [TILT](TILT.md), in particular
\[
 T=\lfloor P^{0.718}\rfloor,\quad \delta=P^{-0.718},\qquad
 Q=3^{\lfloor2.282\log_3 P\rfloor},\quad K=\lfloor Q/(4096T)\rfloor.
\]
Suppose that P consecutive odd states are all at least \(P^3\)
and all but \(o(P)\) are at most \((4+o(1))P^3\). If the rotation
energy in that note obeys \(E(P)\le P^{2+a}\), with fixed
\(0\le a<0.172\), define
\[
 \mathcal B_j=\{1\le k\le K:N_T(k r_j)>P^{0.172-a}\},
                    \qquad C=2.
\]
The ordinary launch sum F of that note would have to satisfy, for
all but \(o(T)\) rows j,
\[
  \sum_{k\in\mathcal B_j}|F(k r_j/Q)|^4
     \ge(1-o(1))\sum_{1\le k\le K}|F(k r_j/Q)|^4.                  \tag{6}
\]
Indeed the lower bound in TILT after (6) there, with
\(\rho<0.801\), gives the same lower estimate in each row.
Outside \(\mathcal B_j\) the frequency intervals of radius
\(P^{-3}\) have multiplicity at most \(P^{0.172-a}\), since
\(2Q/P^3\le2/T\). The sampling inequality in
[SPREAD](../arithmetic/SPREAD.md) bounds the total fourth power
there by \(O(P^{0.172-a} E(P)P^3/T)\). Its ratio to the sum of
the T identical row lower estimates is at most
\[
             P^{0.172+2.282\rho-2+o(1)}=o(1)
\]
since \(2.282\cdot0.801=1.827882\). This proves (6) by averaging.

On the other hand (2) gives, **for every row j** and every progression
J as in that estimate,
\[
 \frac{|\mathcal B_j\cap J|}{L}
     \le P^{-0.172+a+o(1)}\max\{A,T\sqrt{A/L}\}.                     \tag{7}
\]
For example, if \(E(P)=P^{2+o(1)}\), the fraction is at most
\(P^{-0.172+o(1)}\) on each ordinary interval of length at least
\(P^{1.436}\), including the whole multiplier range. Even on
ordinary intervals of length at least \(P^{1.10}\) the fraction
is at most \(P^{-0.004+o(1)}\). One can also use steps up to
\(P^{0.10}\) and lengths at least \(P^{1.436}\) for a saving of
\(P^{-0.072+o(1)}\). These statements follow by taking arbitrarily
small fixed a, or directly by retaining the subpower factor in (6).

## Verification boundary

[Direct63ClusterBins.lean](Direct63ClusterBins.lean) checks the
rational packing step without requiring fractions in lowest terms.
For denominator bound D, the integer
\(\lfloor D^2p/q\rfloor\) separates distinct fractions p/q,
and the span of the integers over an interval of width W/B is at
most \(1+\lfloor D^2 W/B\rfloor\). Enlarge the product intervals
to rational widths of the stated orders if necessary. Run
`lean -DwarningAsError=true Direct63ClusterBins.lean` with Lean 4.36.0
and its standard library. The two printed lists use only
`propext`, `Classical.choice` and `Quot.sound`.

The Diophantine input, divisor argument, analytic estimates and
asymptotic consequences are written mathematics. Equations (6) and
(7) require concentrated Fourier mass and do not preclude it.
