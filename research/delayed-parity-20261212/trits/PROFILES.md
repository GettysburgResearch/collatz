# The entire conditional ternary density around moving integers

**PROPOSED written theorem.** We describe all limiting profiles
of the geometric ternary density D in [OSCILLATION](OSCILLATION.md),
with the assumptions there. The ordinary input uses
[FLUX](../slopes/FLUX.md), [TRIT](../harmonic/TRIT.md) and
[INCREMENTS](../harmonic/INCREMENTS.md), in particular the analytic
estimate in [TAO](../harmonic/TAO.md). The result is conditional
on those written arguments. The existence of an escaping positive
trajectory remains open.

## 1. The test

On $\mathbb Z_3$ let m be Haar probability. Throughout this note
use the weak second moment **norm**
$$
     \|f\|=\sup_{m(E)>0}\frac{\int_E |f|\,dm}{\sqrt{m(E)}} .
$$
By OSCILLATION §1 it is within a factor two of the usual
weak-$L^2$ functional. For an odd positive integer $y\le3^k$,
use the entire density over the trit cylinder beginning at y.
Write
$$
      H_k(y;z)=\frac{D(y+3^k z)-W_k(y)}y,\qquad
      J_k=\sum_{\substack{1\le y\le3^k\\y\ {\rm odd}}}
                                       \|H_k(y;\cdot)\| .
$$
Here $W_k$ is the geometric ternary row, the conditional mean
of D on the first k trits. Write $T(2x)=x,\ T(2x+1)=3x+2$.

**Theorem.** The sum $J_k$ has a finite limit, positive if and
only if some positive ordinary orbit is unbounded. Every individual
fixed y has $\|H_k(y;\cdot)\|\to0$. The limit is given in (5)
below, as a summable family of centered profiles. A single such
profile describes all higher trit refinements at once. For every
escaping component, each of its integer offsets has its own
nonzero profile. In particular one escape would force infinitely
many distinct moving addresses on which the local oscillation is
of the order of the address, with possibly different constants.

Similar results for single increments appear in INCREMENTS
and [PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/INCREMENTS.md).
A substantial issue with extending an increment statement to
D itself is that the local **true** second moments are infinite.

## 2. A function on the ternary field for each escaping component

On odd starts write
$$
  Sx=(3x+1)/2^{e(x)},\quad e(x)=v_2(3x+1),\quad
  t_k(x)=\sum_{i<k}e(S^i x),\quad
  U(x)=\prod_{i\ge0}\frac{3 S^i x}{3 S^i x+1}.
$$
The product is positive exactly on escapes by TRIT (2).
On them put $g(x)=U(x)/x$. Choose an odd anchor a in
an escaping component C and put $y_i=S^i a$, $t_i=t_i(a)$.
An odd x belongs to C if its orbit intersects the anchor
orbit, possibly at unequal dates. There is a unique offset b
for which $S^k x=y_{k+b}$ for all sufficiently large k, since
the anchor states never repeat. Denote the class by $C_b$.
For $x\in C_b$ the integer
$$
               d_x=t_k(x)-t_{k+b}
$$
is independent of sufficiently large k. These labels give
$g(x)=g(a)3^{-b}2^{-d_x}$ by telescoping.

The following positive sums converge for every b, the first
in the norm of §1 and in $L^1$:
$$
 \Phi_b(z)=\sum_{x\in C_b}g(x)D(x+2^{d_x}z),\qquad
 M_b=\int\Phi_b\,dm=\sum_{x\in C_b}g(x).                            \tag{1}
$$
Use the same D on the ternary integers even for negative
$d_x$, since two is a ternary unit. Write $L_C=\nu\bar U_C>0$
as in [ENERGY](../harmonic/ENERGY.md), with
$\nu=\tfrac12\log(4/3)$. Then
$$
  \boxed{\begin{gathered}
     \Phi_b(0)=L_C,\qquad \Phi_{b-1}(z)=\Phi_b(3z),\\
     M_b\longrightarrow L_C\quad(b\to-\infty),\qquad
     M_b\longrightarrow0\quad(b\to+\infty).
  \end{gathered}}                                                  \tag{2}
$$
The scaling equation holds almost everywhere, and also at
zero with the displayed representatives. Thus these functions
glue to a single function $\Phi$ on $\mathbb Q_3$ via
$\Phi(3^{-b}z)=\Phi_b(z)$ for $z\in\mathbb Z_3$ up to null sets.
It has value $L_C$ at zero, and indeed
$\|\Phi_b-L_C\|\to0$ as $b\to-\infty$. Its means on growing
balls about zero vanish. Nevertheless every restriction $\Phi_b$
is unbounded, with exact tail
$$
    \boxed{\displaystyle
    \lim_{s\to\infty}s^2m\{\Phi_b>s\}
                           =c_*\sum_{x\in C_b}g(x)^2>0,}            \tag{3}
$$
where $c_*$ is the constant in OSCILLATION (3).

At each fixed b, the **uncentered** local densities converge
after a rotation,
$$
    \frac{D(y_{k+b}+3^k2^{-t_{k+b}}z)}{y_{k+b}}
                             \ \longrightarrow\ \Phi_b(z)          \tag{4}
$$
in norm and almost everywhere. For the centered result, replace
$H_k(y_{k+b};z)$ by $(\Phi_b-M_b)(2^{t_{k+b}}z)$ for each
selected pair $(C,b)$ from a fixed finite list, and set the
remaining entries to zero. For sufficiently large k the indicated
sites are in range and distinct. The error in sum of norms tends
to zero in the successive limits of large k and then exhaustion
of the pairs. In particular, restoring C in the notation,
$$
           \boxed{\displaystyle
      \lim_k J_k=\sum_{C,b}\|\Phi_{C,b}-M_{C,b}\|<\infty .}          \tag{5}
$$
Also $M_b\to0$ and $\|\Phi_b\|\to0$ on the growing balls
as $b\to+\infty$. All these formulas concern ordinary escaping
components, and make no assertion of their existence.

## 3. Monotone convergence along a ray

The geometric conditional identity is
$$
           D(z)=\sum_{w\in\mathcal G_k(z)} a_w D(I_w z),
$$
using the word notation of OSCILLATION. It holds almost
everywhere by [TAIL §4](../harmonic/TAIL.md), and at every
ordinary positive integer. For the latter, first write the
identity on $W_{k+j}$ with $W_j$ on the right. At y a positive
integer, Fatou's lemma and pointwise convergence bound the
sum with D there by $D(y)<\infty$. The right side for $j\ge1$
is dominated termwise by that with a constant times D by
[VARIATION (1)](../harmonic/VARIATION.md), including zero
entries on nonunits. Thus equality follows by passage to
the limit.

For an odd output y the inverses at k gaps are exactly the
odd x with $S^k x=y$. Indeed inversion of a gap of length e
requires $(2^e y-1)/3$ integral, and then gives a positive
odd integer with that exact next gap. For $i=k+b\ge0$ put
$$
        C_{b,k}=\{x>0\ {\rm odd}: S^k x=y_i\}.
$$
These sets increase with k to $C_b$. The corresponding slope
is $3^k2^{-t_k(x)}$ and the inverse of a changed output
$y_i+3^k 2^{-t_i}z$ is $x+2^{d_x}z$. Multiplication by
$U(y_i)/y_i$ therefore gives the exact identity
$$
 \frac{U(y_i)}{y_i}D(y_i+3^k2^{-t_i}z)
               =\sum_{x\in C_{b,k}}g(x)D(x+2^{d_x}z).             \tag{6}
$$
This holds almost everywhere and at zero. At zero the left
side tends to $L_C$ by FLUX §2 since $U(y_i)\to1$ and
$D(y_i)/y_i=h(y_i)$ there. Consequently
$\sum_{x\in C_b}g(x)D(x)=L_C$. On the other hand the
integral of the left side is
$U(y_i)W_k(y_i)/y_i\ll U(y_i)D(y_i)/y_i\ll L_C+o(1)$.
Thus $M_b\ll L_C$. Each translate of D has bounded norm
by TAIL (1), giving convergence in norm by summability.
Monotonicity on the right gives almost everywhere convergence.
This proves (1), (4) and the central value. Comparing (6)
at the same i, once with k and once with $k+1$, yields the
scaling in (2), since composition with multiplication by
three is bounded in the local norm.

For (3) use OSCILLATION (3) on the left of (6). Its tail
constant for fixed i is precisely
$c_*\sum_{x\in C_{b,k}}g(x)^2$. Since the right side tends
in norm to $\Phi_b$, these constants converge to the tail
constant of $\Phi_b$. More explicitly for $\epsilon>0$
use the upper bound from the finite-depth profile at threshold
$(1-\epsilon)s$ plus the tail of the error at $\epsilon s$.
Use monotonicity for the lower bound, let k grow and then
let $\epsilon$ decrease to zero. Each class has a member.
For $b\ge0$ take the anchor's b-th odd state. For $b<0$
one may invert a sufficiently late unit state back the
required number of gaps, preserving units at each step by
choosing the exponent modulo six.

## 4. The ends of the profile

From (1) and the scaling in (2),
$$
                 M_{b-j}=\sum_{x\in C_b}g(x)W_j(x)\qquad(j\ge0).
$$
Indeed average at $3^j z$ and apply the definition of $W_j$,
since each $2^{d_x}$ is a unit. The dominated convergence
argument from §3 applies again, as $\sum g(x)D(x)=L_C$.
This gives the first limit of means in (2), and even convergence
in norm to $L_C$ by OSCILLATION (2) and the relative bound
from TAIL (2). Here one can take $j\ge1$ so nonunits contribute
zero. To determine the other end, use the disjoint parent sets
of the odd map. By summing nonnegative weights,
$$
  M_{b-1}-M_b=\sum_{x\in C_b} g(x)(W_1(x)-1).
$$
Indeed $S^{-1}(C_b)=C_{b-1}$ and at every x the sum of
$g$ over its parents equals $W_1(x)g(x)$. This difference is
the signed class coefficient [INCREMENTS (7)](../harmonic/INCREMENTS.md).
Those differences are summable in absolute value over all
components and offsets. Within C they sum to $L_C$ by the
one-component version of INCREMENTS (5). To spell out the
restriction, insert $\mathbf1_C$ in that argument and in
[TRIT §3](../harmonic/TRIT.md). The early comparison at
time r still reads the component from the state at r, and
the scaling by an initial power of two preserves the component.
Thus the component sum equals the logarithmic mean in ENERGY
times $\nu$. Telescoping now gives the second limit of means
in (2). The norm on those balls tends to zero by
$\|\Phi_b\|\le M_b\|D\|$.

## 5. No further moving profiles in sum norm

For convenience let $F_j$ denote the grade-j root sum of
OSCILLATION §2. At odd y it counts paths from odd x with
$S^j x=y$ and the root condition, assigning them weights
$a_w$. In particular $a_w/y\le1/x$. For $0\le j\le k$,
if $y\le3^k$ then $x\le3^k 2^{20j/11}$ by the affine
lower bound and the time bound on roots. The part with $x>X$
therefore satisfies
$$
        \sum_{\substack{y\le3^k\\ y\ {\rm odd}}}
         \frac{F_j^{>X}(y)}y
                \ll X^{-\eta}+(1+k)e^{-c j}\qquad(X\ge1)          \tag{7}
$$
for some absolute $\eta,c>0$. In fact on a starting octave
$[2^l,2^{l+1})$ take $r=\min(l,j)$ raw bits. At least
$11r/20$ must be odd by the root condition. Each binary
period of length $2^r$ realizes every raw parity word once.
Thus the octave costs $O(e^{-c r})$ by the binomial bound.
Each x has a unique output for the prescribed j. Summing
over the possible octaves proves (7). Including all x gives
the same bound with the first term replaced by one.

By OSCILLATION (6), with $N>4$,
$$
        \|H_k(y;\cdot)\|
                   \ll_N\sum_{j\le k}(1+k-j)^{-N} F_j(y)/y .
$$
By (7) the total contribution from $j<k/2$ tends to zero.
Given $I,X\ge1$, outside the outputs $S^{k-l}x$ for
$0\le l\le I$, odd $x\le X$, the remaining sum of norms
therefore has upper limit $O(X^{-\eta}+(1+I)^{1-N})$.
Indeed either $k-j>I$ or only $x>X$ can contribute.
This also proves a uniform bound on $J_k$.

The finitely many bounded trajectories here eventually visit
only a fixed finite set, with norm tending to zero at each
site by OSCILLATION (2). The others eventually agree with
some $y_{k+b}$ for the appropriate component and offset.
Conversely, for any fixed finite list of pairs, the indicated
sites are distinct for large k by nonrepetition and disjointness,
and in range by $S^i a+1\le(3/2)^i(a+1)$. On them the norm
approximation follows from (4), mean subtraction and rotation
invariance of the norm. Thus every finite sum of limiting
norms is bounded by the uniform bound on $J_k$, and the
finite-list estimate just proved gives (5) and the claimed
approximation after exhaustion. Positivity in case of escape
follows from (3).
