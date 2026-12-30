# Positive density of visible levels and a macroscopic cycle test

**Explore · PROPOSED.** Use the array and notation of
[Torsion](Torsion.md). We first strengthen (12). Then for the
difference of the two widths we avoid the large inverse factor
entirely and take a single low frequency on each dyadic grid.
For the Pareto experiment neither argument needs a regularity
theorem for the joint probability law.

## 1. Many digits carry a deficit

On either nonempty detected set let $K=\kappa(\mathbb Z_2)>0$.
Write $h=H_2(1/b)<1$ for binary entropy at the indicated argument,
using $b=\log_2(28/9)$. Along **every** limiting array of (8),
$$
 \liminf_{L\to\infty}\frac1L\sum_{l=4}^L
 \min\left(1,\frac{2^{(l-2)(l-4)}}{2K}
                          \|\Delta_l J_l\|_1\right)
              \ \ge\ 1-h.                                        \tag{13}
$$
In particular at a positive lower density of levels the normalized
term before truncation exceeds $(1-h)/2$.

Indeed, let X have law $\kappa/K$. By (7) each departure bit has
probability at least $1/b>1/2$ of being one. The first l bits are
a permutation of the l-bit input residues. Their joint entropy
is at most $lh$ by subadditivity. A sample from $\nu/(2K)$ in
Torsion (9) is obtained by applying $\Omega$ and either the
identity or $U_1$ with a single fair bit. Its residue entropy
$H_l$ is thus at most $1+lh$. For $l\ge1$, putting $H_0=0$,
$$
     1-(H_l-H_{l-1})
             \le \frac{\|\Delta_l\pi_l\nu\|_1}{2K}.
$$
This follows by conditioning on the lower digits and using
$1-H_2(p)\le |1-2p|$ for a binary law. Each left side lies in
$[0,1]$. Sum, discard the first three terms and apply (9).

## 2. The shape of the cycle part

Let $C_l$ denote the limit of the **difference** of the J arrays
at depth l, in the order full failure minus escape. It exists
by [Torsion §3](Torsion.md). Write $K_C$ for the total mass of
the corresponding difference of (6) in the limit. It is the sum
of (11) times the shortcut period over all nonstandard positive
cycles. For either the Pareto experiment or the stated stationary
variant it is positive exactly when at least one such cycle exists.

Draw a fresh real fair series
$Y=\sum_{j\ge1}3^{j-1}2^{-s_j}$ as in Quarters. For every
continuous function F on the circle,
$$
 \boxed{\quad\lim_{l\to\infty} 2^{1-l}
       \sum_{a\bmod 2^l,\ a\ {\rm odd}} C_l(a)F(a/2^l)
                   =K_C\,\mathbb E F(Y\bmod1).\quad}             \tag{14}
$$
In fact (14) holds for the array in (8) from **any** finite
measure supported on ordinary integers in place of $\kappa$,
using its total mass. To see it, fix the integer w. After the
first exterior bit the real input is $\Omega(w)/2$. There remain
$l-1$ independently fair branch maps when we normalize the counts
in (8) by $2^{l-1}$. The resulting real value modulo one equals
$a/2^l$. By reversing the random order in distribution, its
intercept converges almost surely to Y. The multiplier tends to
zero by the strong law since $\sqrt3/2<1$. Thus any fixed
initial real input disappears. Bounded convergence permits
summing over all w. This last step would not justify the argument
for an arbitrary law on the binary integers.

At the first sine frequency the right side has a strict lower
bound $.034K_C$ if $K_C>0$, as proved below. Since a half-turn
reverses this sine, for nonzero $K_C$ we get
$$
       \liminf_l 2^{1-l}\|\Delta_l C_l\|_1>.034 K_C .            \tag{15}
$$
Both a single macroscopic sine and the differences in (15)
therefore test for cycles. The test takes the long-time limit
before growing the denominator. It does not establish the
required cancellation in either measurement.

For one chosen odd launch v there is also an arithmetic argument.
Use an input density supported within distance $1/2$ of v with
$f(v)>0$. If v reaches a nonstandard cycle with j odd states,
all coefficients of $\Delta_l C_l$ are integer multiples of
$f(v)/(2j)$ by (11) and (8). For large l, the measure $\nu$ of
this difference has its finitely many atoms separated already
modulo $2^{l-1}$. So $\Delta_l\pi_l\nu$ is nonzero, and by (9)
so is $\Delta_l C_l$. Its sum norm is at least $f(v)/j$ since
the entries occur in opposite pairs. This weaker version needs
no real Fourier estimate.

## 3. An integer enclosure of the sine

For reproducibility [check_real.py](check_real.py) proves
$$
             .034<\mathbb E\sin(2\pi Y)<.039 .                  \tag{16}
$$
Here are the error bounds used with the finite computation.
Write $e(t)=\exp(2\pi i t)$,
$\rho=(1+\sqrt3)/(2\sqrt2)<.966$. In raw bit time the real
series is the iterated stationary sum with factors $3^b/2$
and increments $b/2$ for fair b. Then
$\mathbb E\sqrt Y\le 1/(2\sqrt2(1-\rho))$. Replacing the tail
after N raw bits by zero costs at most
$$
    \sqrt{4\pi}\,\rho^N\mathbb E\sqrt Y<50(.966)^N
$$
in the first coefficient, using $|e(t)-1|\le\min(2,2\pi |t|)$.
For $N=320$ this is below .001.

Compute the remaining coefficient by starting with $a_{N,j}=1$
and using
$$
 a_{i,j}=\tfrac12\left(a_{i+1,j}
           +e(3^j/2^{i+1})a_{i+1,j+1}\right)\quad(0\le j\le i).
$$
It conditions on bit $i+1$ after j ones. The scale of the integer
computation is $Q=10^{18}$. Machin's formula for $\pi$ and
alternating arctangent bounds enclose $2\pi$ between two consecutive
multiples of $1/Q$. Reduce each turn to within one eighth of a
turn of a quadrant, giving a reduced radian argument of absolute
value below one and error at most $2/Q$ after rounding. At this
rounded argument the Taylor terms up to degree 20 are formed by
successive multiplication and division, with floor error below
$1/Q$ per step. Term k has error at most $k/Q$, and the degree
20 remainder for the complex exponential is at most $1/21!$.
Quadrant rotation is exact. Thus each complex phase has error
below $220/Q$. The true entries have modulus at most one and
the computed entries at most two by induction: the maximum
complex error increases by at most $1000/Q$ per level, including
the floors in the averaging recurrence. At N levels this is below
$10^{-9}$. The computed imaginary part lies between .036 and
.037, proving (16) with room to spare.

For $l\ge6$ the inverse factor in (13) can be replaced by the
smaller of that factor and $K_l$ in
[Inverse (C14)](../critique/Inverse.md), by applying the latter
estimate at the step using (9).
