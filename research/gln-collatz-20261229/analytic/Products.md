# Quantitative clock and label transfer for all fixed positive powers

**Explore · PROPOSED · source-qualified.** This extends
[Segments (S2)](Segments.md) over the full range of
[Powers](../cutoff/Powers.md), with a rate and an exact
clock comparison. The main input here is [Sparse (F1)](Sparse.md)
from the counted merger estimate [PR 248, Pair (P)][pair].
For the application to powers of two we use
[PowerGrid (G2)](../cutoff/PowerGrid.md) **without conditioning**.
No independence of separate binary blocks is needed.
The argument does not use the Subspace Theorem or a limiting
map. It compares two finite experiments. It gives no lower
bound on their common limiting density at the origin.

## 1. An arbitrary sampling measure

Use the shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$ on positive
rationals with odd denominator. Let $Q_t(x)$ count odd
departures in t steps. Let $t_h(x)$ be the zero-based date
of the $(h+1)$-st odd digit, including any initial twos.
Write $A_h(x)=T^{t_h(x)}x$, the odd state after h odd
returns from the odd part.

Fix $\kappa>0$. Use $Q=3^d$ and take any probability $\mu$
on the units p modulo Q, represented in $(0,Q)$. Use $\nu$
for the uniform law of these units. Assume
$$
     \max_{k\bmod Q}\left|\mathbb E_\mu e(kp/Q)
                   -\mathbb E_\nu e(kp/Q)\right|\le e^{-\kappa d},
        \qquad e(x)=\exp(2\pi i x).                              \tag{D1}
$$
There is $0<\alpha<1/4$ depending only on $\kappa$ such
that, for $m=\lfloor\alpha d\rfloor$, $h=d-m$, both laws
of the following data differ in total variation by at most
$O_\kappa(\exp(-c_\kappa d^{1/25}))$,
$$
   \boxed{\qquad
      \big(p\bmod 3^m,\ p\bmod2,\ t_h(x),\ A_h(x)\big),
                           \qquad x=p/Q+j .\qquad}               \tag{D2}
$$
This is uniform for each integer $0\le j\le\exp(d^{1/30})$.
In addition, one may multiply both input measures by the
same $[0,1]$-valued function of $p/Q$ of variation at most
$\exp(d^{1/3})$, using sum norm on the output masses.

In particular (D2) gives the same rate for the joint law
of the odd landing $A_d(x)$, the entire elapsed time $t_d(x)$
and any subsequent observation of the integer path. For powers
$p=2^s b\bmod Q$, $3\nmid b$, with s uniform on any interval
of $H\ge Q^\delta$ consecutive exponents at fixed $0<\delta<1$,
(D1) holds for some $\kappa(\delta)>0$ and all sufficiently
large d. Indeed for conductor $3^q$ with $q\ge\delta d/2$
use (G2) and zero mean on units for $q\ge2$. For smaller
conductors remove complete periods of length $2\cdot3^{q-1}$
for $q\ge1$, costing $O(Q^{\delta/2}/H)$, and constants
match exactly.

## 2. One block input

For dates t and grades $0\le g\le h$ set
$$
       R(t,g) = [2^{-t}p]_{d-g}/3^{d-g}
$$
using positive representatives modulo $3^{d-g}$. At fixed
$Q_t(x)=g$ this is the exact fractional part of $T^t x$
by [PowerGrid §1](../cutoff/PowerGrid.md). For **arbitrary**
$t,g$ the numerator is uniform on the units at its depth
under $\nu$. Under $\mu$ each additive character mean on
that depth differs by at most $e^{-\kappa d}$ since the
argument pulls back to an additive character modulo Q.

A pure binary character of $R(t,g)+z$ at any precision l
and integral z has additive Fourier absolute sum $O(d+1)$
on the p group, after extending by zero representatives
at residue zero in the bracket. Indeed on the smaller
trit group its values, up to a phase, are
$e(a v/2^l)$ for the canonical numerator v, with the odd
denominator inverted into a. Normalized geometric summation
over $0\le v<N=3^{d-g}$ bounds coefficient k by
$\min(1,C/(N\|a/2^l-k/N\|))$, interpreting a zero distance
as the bound one. The sum costs $O(1+\log N)$. Pullback
does not increase this absolute sum. An interval of real
fractional parts has the same bound by summing geometric
progressions, and a bounded weight of variation V costs
$O((1+V)(1+d))$ by summation by parts.

Choose $\alpha$ so that $\alpha\log 3<\kappa/8$, using
natural logs. Choose a small $\lambda>0$ such that
$3\lambda\log2<\min(\kappa,\alpha\log3)/4$ and
$\lambda<1/20$. Uniformly for $l\le3\lambda d$, the law of
$(R(t,g)+z)\bmod2^l$ differs from uniform by $e^{-\Omega(d)}$
in total variation under **either** measure. For $\nu$ count
units in residue classes for error $O(2^l/3^m)$. For the
difference use the binary character estimate just proved,
bounding each point mass difference by $O((1+d)e^{-\kappa d})$
and summing. Also under either measure,
$$
     \Pr(R(t,g)\le\epsilon)\ll
          \epsilon+3^{-m}+(1+d)e^{-\kappa d}.                   \tag{D3}
$$
All constants in what follows can depend on $\kappa$.

## 3. Replacing one bounded test by a polynomial

Take a block of length $\lambda d\le n\le2\lambda d$
at date t starting from the prescribed positive input
$X=R(t,g)+z$ with $0\le z\le\exp(C_0 d^{1/25})$, for
any fixed $C_0$. Test a prescribed grade increase q,
$0\le q\le h-g$, and a prescribed integer part J of
$T^n X$. One may also prescribe its final parity. We
describe a test f in the form of Sparse §1 differing from
the indicator $f_*$ on a set of probability
$O(\exp(-c d^{1/4}))$ under either law.

Put $u=\lfloor d^{1/4}\rfloor$. Read
$$
        Q_{n-u}(X),\qquad T^{n-u} X\bmod2^{u+1}.
$$
These data determine q for the actual path and the final
parity. For the integer part apply the final u branches to
the real input zero, using the bits just read, and take the
floor. The error of the real value before flooring is
$$
                   T^{n-u}X\cdot3^{Q_n(X)-Q_{n-u}(X)}2^{-u}.
$$
On the low-bit marginal of §2 use the fair parity bijection.
The first factor is bounded by running the same branches
from $z+1$, with expected square root at most
$C+\sqrt{z+1}$, since the one-step contraction factor is
$\chi=(1+\sqrt3)/(2\sqrt2)<1$ up to an additive constant.
The later multiplier has independent square root of mean
$\chi^u$ on this fair list. Hence except with probability
$O(\exp(-c u))$ the displayed error is at most $e^{-c u}$
for sufficiently small c. This event bound transfers by
§2 using at most $n+1$ bits. On the prescribed grade the
true fractional part is $R(t+n,g+q)$, by direct iteration
from X. Since the approximation is from below, (D3)
bounds the remaining floor errors as required. No statement
about a fractional part conditional on the grade is being used.

Apply (F1) at horizon $n-u$ and precision $u+1$, with
the fixed $\rho$ of §4 below and an integer r between
$d^{1/13}$ and $d^{1/7}$. Write P for the resulting
polynomial pulled back to the p group. We have
$$
 \begin{split}
   \mathbb E|P-f_*| &\ll_\rho e^{-c_\rho r}
                              \quad\text{under either law},\\
   \|P\|_\infty &\le e^{C r\log d},\\
   \log\big(1+\|\widehat P\|_1\big)
        &\le \rho n\log2+O(d^{1/4}+r\log d).
 \end{split}                                                       \tag{D4}
$$
The first bound uses §2 to transfer the norm estimate in
(F1), since the sup cost is subexponential in d. The
last follows from Cauchy–Schwarz on the binary coefficients,
the list size and the $O(1+d)$ cost per mode in §2.

## 4. Products, without an independence assertion

Partition a horizon $h\le t\le3h$ into $k\le K$ consecutive
blocks of lengths from $\lambda d$ through $2\lambda d$,
where K is a fixed constant depending on $\lambda$.
For example use $\lceil t/(1.7\lambda d)\rceil$ lengths
differing by at most one. Prescribe grades and integer parts
at every cut up to t, with grades nondecreasing from zero
to h. The initial integer part is j. Require odd parity at
the final cut. The conjunction of the block tests of §3
is exactly that path of observations, since each fractional
part at a cut is forced by its grade. On this event $t=t_h$.
One may multiply the product by a test of $p\bmod2$,
the variation weight from §1, and any function of
$p\bmod3^m$ bounded in modulus by one.

Fix $0<\rho<1/10$ so small that $3\rho\log2<\kappa/8$.
Choose fixed exponents
$$
                1/13<\xi_1<\cdots<\xi_K<1/7
$$
and use $r_i=\lfloor d^{\xi_i}\rfloor$ on block i. Replace
the block indicators by the polynomials (D4) from first
to last. Each error in the expectation of the product
under either law is bounded by
$$
           C e^{-c r_i}\exp\left(C\log d\sum_{l<i}r_l\right)
                       \ll e^{-c' d^{1/13}} .
$$
This uses the sup bound on the already replaced factors and
the fact all other factors are bounded by one. In particular
we never multiply separate small error probabilities.

The absolute sum of Fourier coefficients of the resulting
product is at most the product of the individual absolute
sums. The arbitrary mark of $p\bmod3^m$ costs at most
$3^{m/2}$ by Parseval. The parity and variation weights cost
$\exp(o(d))$ by §2. Since the block lengths sum to at most
$3d$, the resulting bound by (D4) is $\exp(\kappa d/2)$
for large d. The product expectations therefore differ
by at most $\exp(-\kappa d/2)$ by (D1).
Restoring the indicators gives a bound of
$O(e^{-c' d^{1/13}})$ **in sum norm over the lower trits**
at these prescribed values, by choosing the mark to be
the signs of the differences.

## 5. Truncation

Here are details allowing all the cut values to be summed.
Take $C_i=8^i$ and cap the i-th integer part by
$M_i=\exp(C_i d^{1/25})$. At the first excessive value
when the grade at the preceding cut is at most h, apply
§2 for each possible preceding integer part $z\le M_{i-1}$
and grade. The new real state is bounded by running the
branches on $z+1$. Its square-root estimate from §3
bounds the probability by
$$
    O((1+\sqrt{M_{i-1}+1})/\sqrt{M_i})+e^{-\Omega(d)}
$$
for each such z and grade without conditioning.
The union over $z$, grades, blocks and horizons costs
$O(e^{-c d^{1/25}})$ in total. This includes the partition
at horizon $3h$. If $t_h>3h$ then the grade after $3h$
steps is at most h and at least one of those blocks has
at most a third of its bits odd. Unless a previous cap
was exceeded this costs $e^{-\Omega(d)}$ by §2 and a
binomial tail, even after the same union.

The number of retained paths over all horizons is bounded
by $\exp(O_K(d^{1/25}))$, so §4 can be summed.
The retained data give $A_h$ exactly from the final
integer part and $R(t,h)$, the latter using only
$p\bmod3^m$ and t. Restoring the tails at their mass cost
proves (D2).

The truncation here deliberately uses a small exponent.
Only the existence of a positive power in the error and the
fact that it applies before subsequent integer evolution
are used in [Averages](Averages.md).

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
