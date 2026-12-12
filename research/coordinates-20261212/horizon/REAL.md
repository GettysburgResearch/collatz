# High real frequencies with the counts of mixed pairs revealed

**PROPOSED lemma for the resonance calculation.** Use the paired
maps of [SUM §1](SUM.md) in the contracting real orientation.
Thus there are two distinct primes b and d from 2 and 3, and a
pair has map
\[
             z\longmapsto (c+M z)/Q,\qquad M=b^v,\quad Q=d^w,
\]
with v,w in \(\{0,1,2\}\), positive means, and
\(\mathbb E\log M<\mathbb E\log Q\). Concretely:

* The reverse of the dyadic law has b=3, d=2,
  \(v=t,\ w=2\) and \(p<\log_3 2\).
* For the reverse of the ternary law use b=2, d=3,
  \(v=2,\ w=t\) and \(p>\log_3 2\). Its fixed affine shift
  and scaling are applied separately.

The clock t counts ones in two iid Bernoulli-p bits, and
independent pairs are used. Given the clocks the digits c are
independent, uniform on \(\{1,2\}\) at t=1 and deterministic
otherwise.

For \(u\in\mathbb R\), put \(\theta_0=u\),
\(\theta_{i+1}=(M_i/Q_i)\theta_i\). For every fixed A,
for all large \(L=\log |u|\) and \(n\ge C L\),
\[
       \mathbb E \prod_{0\le i<n:t_i=1}
                 |\cos(\pi\theta_i/Q_i)|\ll_A L^{-A}.           \tag{1}
\]
This is the mean modulus of the Fourier factor from the first
n clocked pairs. It also bounds the modulus after imposing
any clock-measurable restriction and multiplying by any
further factor of modulus at most one independent of those
digit choices conditionally on the clocks. It applies even
when the individual real law is singular.

## 1. Nonzero labels on many scales

Use just \(\lceil C L\rceil\) clocks with large fixed C.
Call them regular if both exponent means on every subinterval
of length at least \(L^{1/4}\) differ from the iid means by
at most \(L^{-1/20}\). The exceptional probability is
\(O(\exp(-c L^{1/8}))\) by bounded-increment concentration.
Write
\[
 y_i=\theta_i-x_i\in\mathbb Z,\quad -1/2<x_i\le1/2,\qquad
              a_i=M_i y_i-Q_i y_{i+1}=Q_i x_{i+1}-M_i x_i.
\]
The labels are bounded integers. Let N be the first index
with \(y_N=0\). On regular strings \(c L\le N\le C L\) for
suitable positive constants, by the strict mean drift and the
one-step ratio bounds. In the following argument increase C
to accommodate integer rounding if needed.

Use reverse prefix sums \(V_j=\sum_{i<j}v_{N-1-i}\),
\(W_j=\sum_{i<j}w_{N-1-i}\). For \(0<l<s\le N\) the identity
is
\[
 b^{V_s-V_l}d^{-(W_s-W_l)} y_{N-s}
  =y_{N-l}+\sum_{i=l}^{s-1}a_{N-1-i}
                 b^{V_i-V_l}d^{-(W_{i+1}-W_l)}.                 \tag{2}
\]
In particular every prefix on the right is nonzero by the
first-zero rule. The first coefficient satisfies
\(|y_{N-l}|\le 1+d^{2l}\), by the bound on \(\theta_N\).

Take \(s=R l\) for large fixed integer R and \(l\ge\sqrt L\).
The sum in (2) has b-order at least \(V_s-V_l\), a positive
constant times s on regular strings. Choose R large enough
that \(\log_b(1+d^{2l})\le (V_s-V_l)/3\). If there were only
boundedly many nonzero labels on such an interval, their total
additional log coefficient cost would be bounded. This would
contradict [SEPARATION §1](SEPARATION.md) with b as the valuation
prime, since all powers of d have size \(O(s)\) in the
exponents. Thus the minimum count per interval tends to
infinity. Taking disjoint such windows with l running over
powers of R proves uniformly on regular strings
\[
                    \#\{i<N:a_i\ne0\}/\log L\to\infty .         \tag{3}
\]

## 2. Sampling at a large phase

Call \(|x_i|\ge\delta\) large for a small fixed positive
\(\delta\). Each jump \(a_i\ne0\) has at least one adjacent
large phase by bounded M,Q. At each large phase, determined
by the preceding clocks, a fresh active clock decreases the
mask product by a factor bounded away from one, because
\(\|\theta_i/Q_i\|\ge\|\theta_i\|/Q_i\). Here the double bars
mean distance to the nearest integer. Therefore for some
\(\lambda>0\) the expected product in (1), with an extra
factor \(\exp(\lambda)\) at each large incoming phase, is at
most one, by successive conditioning. On regular clocks the
number of those phases exceeds every fixed multiple of
\(\log L\) by (3), up to one final date. On other clocks
use the probability bound. This proves (1).
