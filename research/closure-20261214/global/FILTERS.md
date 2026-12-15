# No summable dyadic filter can hide an escaping trajectory

**Proposed written theorem with the analytic inputs of
[DILATION](DILATION.md).** A fixed nonzero summable linear
combination of rescaled copies of the primitive series can
have a finite right derivative at zero only if **all** positive
integer trajectories are eventually periodic, with a common
period bound. This includes two-sided filters with infinitely
many terms in both directions. It gives a criterion for absence
of escape separate from the derivative criterion for convergence
to the standard cycle.

Use $V,M_i$ and $g_i$ of [DERIVATIVE](DERIVATIVE.md).
For a real sequence $b\in\ell^1(\mathbb Z)$ define
$$
 P_b(t)=\sum_{j\in\mathbb Z} b_j 2^{-j}
                          [V(2^j t)-V(0)],\qquad t\ge0 .
$$
The subtraction matters at large negative j. Write
$B(z)=\sum_j b_j z^j$ on the unit circle. Assume $b\ne0$.

## 1. Characterization

The following are equivalent:

1. $P_b$ has a finite right derivative at zero.
2. $P_b(t)=o(t)$ as $t\downarrow0$.
3. Every positive trajectory is bounded, and on every positive
   cycle the periodic sequence $s_k=(-1)^{T^k x}$ satisfies
   $\sum_j b_j s_{k-j}=0$ for every k.

In (3) the sequence at an integer x on the cycle is extended
periodically to all integers k. The filter condition just says
that $B(z^{-1})=0$ at each cycle frequency z whose exponential
$z^k$ has nonzero Fourier coefficient in s. In particular
$B(-1)=0$ is necessary. Every one of these equivalent conditions
forces a finite common multiple of the cycle lengths, depending
only on b.

Two consequences are
$$
 \boxed{\begin{aligned}
 &\exists\,b\ne0:\ P_b'(0+)\text{ exists finitely}\\
 &\quad\Longleftrightarrow\
 \text{all positive trajectories are bounded and there are
 finitely many cycles},\\[2mm]
 &\exists\,b\ne0\text{ with } B(1)\ne0:
                  \ P_b'(0+)\text{ exists finitely}\\
 &\quad\Longleftrightarrow\
                   \text{all positive integers reach one}.
 \end{aligned}}                                                     \tag{1}
$$
Indeed every binary word of period d can describe at most one
integer with that periodic itinerary by the parity dictionary.
A finite common multiple therefore implies finitely many cycles.
Conversely for a finite list of periods with common multiple m
use the polynomial $1-z^m$. For the second equivalence, a
nonstandard cycle has strictly more odd than even departures
by $3\le T^k x\le(10/3)^{Q_k(x)}2^{-k}x$ on such a cycle.
Its parity sign has nonzero mean. The standard cycle alone
is annihilated by $1+z$.

## 2. A derivative forces annihilation of all limit arrays

The function $(V(u)-V(0))/u$ is bounded for $u>0$ by
[DERIVATIVE §2](DERIVATIVE.md) near zero and periodicity away
from zero. Thus the series for $P_b$ converges absolutely
and locally uniformly. Put
$V_l(t)=M_l[V(t/M_l)-V(0)]$ also for negative integers l,
using $M_l=3\cdot2^{l+1}$. Then
$$
             M_i P_b(t/M_i)=\sum_j b_j V_{i-j}(t).               \tag{2}
$$
Each summand before multiplication by $b_j$ is bounded by
$C t$ independently of the indices.

Take any simultaneous parity limit array $H\in\Omega(V)$
as in [DILATION §1](DILATION.md), along a sequence of dates i.
Along those dates each $V_{i-j}$ converges locally uniformly
to the tangent for $\sigma^{-j}H$, so (2) converges as well.
By the secant formulas of DILATION §3 the limiting parent
slope minus the right child slope on
$[2^{-k}a,2^{-k}(a+1)]$, $a>0$ integral, $k\in\mathbb Z$,
is
$$
         \mathcal B(Y_k,a),\qquad
              Y_k(x)=\sum_j b_j H_{k-j}(x).
$$
Likewise the limiting parent slope itself is
$\mathcal S_a(Y_k)$ for $a\ge0$. The identities use
bounded linear functionals at each fixed a.

If the derivative exists, the limit in (2) is linear. Hence
$\mathcal B(Y_k,a)=0$ for every k and all positive a.
First average $(-1)^kY_k$ through increasingly long initial
intervals of k, extracting a pointwise limit F on all integer
arguments. The equality $Y_{k+1}(x)=Y_k(Tx)$ gives
$F(Tx)=-F(x)$, with convergence on the rational arguments
by first landing. The same truncation as in DILATION gives
$\mathcal B(F,a)=0$. Thus F is zero by [DILATION (5)](DILATION.md).
On the standard component the whole sequence $H_k(x)$ is
alternating, so this forces $B(-1)=0$. Now the vector
$Y=(Y_k)_{k\in\mathbb Z}$ vanishes on the standard component.
Apply [DILATION (4)](DILATION.md) in $\ell^\infty(\mathbb Z)$
to its norm, with the bilateral shift as isometry. This gives
$Y=0$ on every component.

Consequently every limit in (2) has zero secant slopes, and
hence is zero. Conversely, if b annihilates every such array
then (2) tends to zero uniformly on compact intervals by
subsequence compactness. Taking $1\le M_i t\le 2$ gives
$P_b(t)=o(t)$ at zero. Thus conditions 1 and 2 are equivalent
to annihilation of all the limit arrays. Condition 3 implies
this immediately, since every bilateral limit on each
coordinate is then a translate of the final cycle word.

## 3. A finite alphabet with a spectral gap

We supply the remaining implication without any regularity
assumption on B beyond absolute Fourier convergence. Let
$\mathcal Y$ be all bilateral words with values in
$\{-1,1\}$ annihilated by b. This compact shift-invariant
set consists of finitely many periodic words.

To prove it, first observe that two such words agreeing at
all negative indices must coincide. Otherwise their difference
is a nonzero bounded sequence d supported in $[0,\infty)$,
with $b*d=0$. Regard $D(\theta)=\sum_k d_k e^{ik\theta}$
as a distribution on the circle, in fact as a bounded
functional on the algebra of absolutely convergent Fourier
series with the sum norm of the coefficients. Pair using
ordinary normalized integration without conjugation.
Associativity of convolution by summable sequences on
bounded sequences gives $B D=0$.

There is a nonempty open arc on which D vanishes. For
completeness, choose $\theta_0$ with
$c=B(e^{i\theta_0})\ne0$, and a smooth cutoff $\rho_\epsilon$
obtained by rescaling a fixed compact bump about $\theta_0$,
equal to one on a smaller open arc. Then
$$
            \|\rho_\epsilon(B-c)\|_{\rm sum}\to0 .
$$
Indeed $\|\rho_\epsilon\|_{\rm sum}=O(1)$ and
$\|\rho_\epsilon(e^{ik\theta}-e^{ik\theta_0})\|_{\rm sum}
\to0$ for each fixed k. Both follow by the Fourier
Cauchy–Schwarz estimate
$$
        \|f\|_{\rm sum}
           \le C\epsilon^{-1/2}(\|f\|_2+\epsilon\|f'\|_2)
$$
using weights $1+\epsilon^2 j^2$. Sum by dominated convergence
against the coefficients of B. Thus
$c+\rho_\epsilon(B-c)$ has a reciprocal in the algebra by
a geometric series for small $\epsilon$. It equals B on
the inner arc, so every smooth test supported there is
B times an element of the algebra. This proves the assertion.

The analytic function $\sum_{k\ge0}d_k z^k$ on the disk
equals the pairing of D with $(1-ze^{-i\theta})^{-1}$.
The same pairing gives zero for $|z|>1$, since d has
no negative indices. Across the open arc just obtained
the pairing continues analytically: multiply the kernel
by a smooth cutoff vanishing near a chosen point of
the arc and equal to one near the support of D. This
does not change either pairing and removes the singularity.
Analytic uniqueness forces the disk function to vanish
identically, contradicting the choice of d.

By compactness, some finite number l of preceding letters
therefore determines the next letter throughout $\mathcal Y$.
Otherwise extract two limit words agreeing on the whole past
and disagreeing at zero. The shift on the occurring length-l
blocks is now a deterministic map of a finite set onto itself,
hence a permutation. All words have period dividing the
order of that permutation.

Finally if b annihilates all limit arrays, then on each
positive integer every limit word belongs to $\mathcal Y$.
Each sufficiently late block of length $l+1$ of the original
itinerary must occur in $\mathcal Y$, since an infinitely
recurrent block would occur in a limit. Thus the itinerary
eventually follows the same finite permutation. The parity
dictionary then forces actual eventual periodicity with
period dividing its order, proving condition 3 and the
common bound.

The argument identifies an exact obstruction to proving
convergence by searching over filters. Even filters chosen
to match the observed cycles would have to exclude every
unbounded orbit. No differentiable example with $b\ne0$
is proved here.


## 4. A bound from one arc of nonvanishing

The common period bound in §1 can be made explicit given **any**
open arc of normalized length $\epsilon>0$ on which B is
nonzero. Every cycle length must then divide
$$
       \boxed{\displaystyle
           \operatorname{lcm}\{1,\ldots,\lfloor30/\epsilon^2\rfloor\}.}
                                                                    \tag{3}
$$
In fact one may omit from this least common multiple any
order d for which some primitive d-th root is not a zero
of B.

To see this, a period-m word of signs has Fourier coefficients
obtained by evaluating a polynomial with integer coefficients
at m-th roots of unity and dividing by m. If a frequency
of order d occurs, all primitive d-th roots occur by
cyclotomic conjugacy. Annihilation forces B to vanish on
the entire set. By inclusion-exclusion the number of
primitive d-th roots in an open arc of normalized length
$\epsilon$ differs from $\epsilon\varphi(d)$ by at most
$2^{\omega(d)}$, where $\omega$ counts distinct prime
factors. This uses the discrepancy of at most one for a
uniform grid on an arc. But
$$
    \frac{\varphi(d)}{2^{\omega(d)}\sqrt d}
       =\prod_{p^a\parallel d}\frac{p^{a/2-1}(p-1)}2
                        \ \ge\ 1/\sqrt{30}.
$$
Indeed only $2,3,5$ can give factors below one, and the
product of their minimum factors is $1/\sqrt{30}$.
Hence every occurring order satisfies $d\le30/\epsilon^2$.
The least period is the least common multiple of the
occurring orders by finite Fourier inversion, proving (3).

For instance $1-z^2$ vanishes at both 1 and $-1$, but
at no other root of unity. Thus **even the difference
$V(t)-V(4t)/4$ has a finite right derivative at zero
exactly under ordinary Collatz**, since periods dividing
two admit only the standard positive cycle.

[check_filters.py](check_filters.py) checks short sign words
and the elementary order bound on finite ranges.

