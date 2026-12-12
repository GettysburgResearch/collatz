# Disk algebra tests that distinguish escape from periodicity

**Proposed written argument.** The implications constructing functions
from exceptional orbits use [BOUNDARY](BOUNDARY.md) and its analytic
inputs, the positivity estimate [JUMPS (2)](JUMPS.md) or the fixed
target result cited in [RENEWAL §4](RENEWAL.md), and, for escapes,
the reciprocal packing argument of [STRIP](../backward/STRIP.md).
The implications producing exceptional orbits from the tests are
elementary. [Disk.lean](Disk.lean) checks a finite coefficient
criterion and its passage to an actual counterexample.

## 1. Operators

Use the disk algebra of functions continuous on the closed unit disk
and analytic inside. Use its subspace of functions vanishing at zero.
For $b\ge1$ set
$$
 D_b G(z)=\sum_{w^b=z}G(w),\qquad JG(z)=\int_0^z G(w)\,dw,
 \qquad K=\{G:D_2 G=G\},
$$
with multiplicities. For real $a\ge0$ put
$$
          B_aG=(D_2-D_3)(zG-(1-a)JG).
$$
These are bounded operators, with $B_a-B_0$ compact, since J takes
the unit ball to a uniformly bounded and equicontinuous family.
For $G(z)=\sum g_n z^n$ we have, for every $n\ge1$,
$$
 [z^n]D_b G=b g_{bn},\qquad
 [z^n]B_a G=
 \frac{(2n-1+a)g_{2n-1}-(3n-1+a)g_{3n-1}}{n}.                    \tag{1}
$$
The factor $1/n$ in the second equation matters. The identities
also hold inside the disk for the excluded function
$\ell(z)=-\log(1-z)$. In particular $D_2\ell=\ell$ and
$$
 B_a\ell=aV,\qquad
 V=(D_2-D_3)J\ell=
 \sum_{n\ge1}\left(\frac1{2n-1}-\frac1{3n-1}\right)\frac{z^n}{n}
$$
where V belongs to the disk algebra by absolute convergence.

## 2. Three tests

For positive integers take $T(2x)=x,\ T(2x+1)=3x+2$.
A component consists of all starts whose trajectories eventually
meet one another, allowing different meeting times. An escape is
a trajectory tending to infinity. For **each** fixed $a>0$ we have
the following proposed equivalences.

| Orbit statement | Disk algebra statement |
|---|---|
| Some start misses 1 | $K\cap\ker B_0\ne\{0\}$ |
| There is at least one escaping component | $V\in B_a K$ |
| There are at least two escaping components | $K\cap\ker B_a\ne\{0\}$ |

To see the first test put $h(x)=xg_x$. The homogeneous equations
at zero parameter say exactly $h(x)=h(Tx)$. If all trajectories
hit 1 this forces $G=h(1)\ell$, hence $G=0$ by continuity.
If some start misses 1, take the indicator of its component C.
Its mean p exists by BOUNDARY and is strictly positive by the
positivity input, since C contains a target prime to three
(take an odd departure and then its successor). By BOUNDARY
$$
              \ell(z)-p^{-1}\sum_{x\in C}z^x/x                    \tag{2}
$$
is in the disk algebra, solves both equations, and has derivative
one at zero.

For a positive parameter the homogeneous equations in the open
disk correspond to
$$
    h(x)=r_a(x) h(Tx),\qquad
    r_a(x)=\begin{cases}
     1&x\ \text{even},\\
     (1+a/(Tx))/(1+a/x)&x\ \text{odd}.
    \end{cases}                                                   \tag{3}
$$
Every cycle includes an odd step with $Tx>x$, hence has product
strictly less than one. Thus h vanishes on every bounded orbit.
If $H\in K$ satisfies $B_aH=V$, then $\ell-aH$ gives an open disk
solution of (3) which cannot be identically zero by the divergence
of $\ell$ at one. There must be an escape.

Conversely, take one escaping component C. On C define
$h_C(x)=\prod_{i\ge0} r_a(T^i x)$ and set it to zero elsewhere.
Since $0\le-\log r_a(x)\le a/x$, reciprocal packing gives
$1\ge h_C\gg_a1$ on C. This mark satisfies (3), and therefore
$h_C(x)-h_C(Tx)=O_a(1/x)$. It has strictly positive mean $p_C$,
again by BOUNDARY and positivity. For
$G_C(z)=\sum_{x\ge1} h_C(x) z^x/x$,
$$
                      H=(\ell-G_C/p_C)/a                          \tag{4}
$$
belongs to K by BOUNDARY and solves the inhomogeneous equation.

Finally, on each escaping component every solution of (3) is a
scalar multiple of $h_C$, since the ratio is constant along each
edge. With a single escaping component the only such disk algebra
solution is zero since $G_C$ is unbounded by (4). With two, subtract
their normalized functions $G_C/p_C$ to obtain a nonzero element
of $K\cap\ker B_a$. The same argument for any finite number of
components gives dimension equal to their number minus one when
there is at least one escape, counting just the escaping components
for $a>0$. At $a=0$ count all components instead.

## 3. Approximation by polynomials

One can test the first line using polynomials of degree at most N.
Write $\|F\|_*$ for the supremum of the disk norms of all Taylor
partial sums (including the whole polynomial). Failure of Collatz
is equivalent, with the indicated inputs, to existence along an
unbounded sequence of N of polynomials P with
$$
 \begin{split}
   &P(0)=0,\quad P'(0)=1,\quad \|P\|_*=O(1),\\
   &\|D_2P-P\|_*+\|B_0P\|_*=o(1/\log N).                         \tag{5}
 \end{split}
$$
In the construction one may take every sufficiently large N, with
the extra bound $\sup_n n|[z^n]B_0P|=O(1/\log N)$.

Indeed take G given by (2), whose Taylor series converges uniformly
by BOUNDARY. Choose a fixed smooth real cutoff $\psi$, equal to one
on $(-\infty,1/2]$ and zero on $[1,\infty)$, and set
$\psi_N(x)=\psi(\log x/\log N)$. Use $[z^x]P=g_x\psi_N(x)$.
The uniform bound for P follows by partial summation.
The two errors have respective coefficients
$$
 g_n(\psi_N(2n)-\psi_N(n)),\qquad
 \frac{2n-1}{n}g_{2n-1}(\psi_N(2n-1)-\psi_N(3n-1)).
$$
Each parenthesis has supremum and total variation $O(1/\log N)$
and vanishes below $\sqrt N/3$. For the second assertion about
variation, differentiate in real n. The difference is bounded in
derivative by $O(1/(n\log^2 N)+1/(n^2\log N))$ on its support
by bounded second derivative of $\psi$ and the logarithmic
derivatives of the two affine forms. The additional factor
$(2n-1)/n$ has bounded variation. The series with coefficients
$g_{2n-1}$ converges uniformly on the circle by taking the odd
part, multiplying by z and passing to $z^2$. Hence both errors
satisfy (5) by partial summation on uniformly small tails. The
extra bound follows from boundedness of $xg_x$.

Conversely (5) alone suffices, even with the disk norm in place
of the partial sum norm and $o(1)$ in place of $o(1/\log N)$.
Pass to a locally uniform limit in the open disk by boundedness.
By (1) the limit solves both equations and has derivative one.
If all trajectories hit 1 it must equal the unbounded function
$\ell$, a contradiction.

The finite version in [Disk.lean](Disk.lean), theorem
Erasure.Disk.witness, takes $c_x=\Re [z^x]P$ with $c_1=1$.
Suppose all coefficients of $D_2P-P$ and all **n times** the
coefficients of $B_0P$ are bounded in absolute value by E.
If the partial sum $\sum_{1\le x<2^d}c_x$ is less than $d/4$
and $CE\le1/2$, there exists $0<x<2^d$ for which every time t
hitting 1 has $\sum_{i<t} T^i x>C$. This follows by summing
coefficient errors on a path and using a lower bound on each
dyadic shell. The theorem Erasure.Disk.exception turns witnesses
for arbitrarily large C at **fixed** d into an actual exceptional
start. The constructed polynomials would supply them by choosing
d larger than four times the uniform bound in (5).

None of the tests establishes triviality of the first kernel or
excludes the range membership in the second line. In particular
compactness of the perturbation alone gives no closed range or
Fredholm assertion.
