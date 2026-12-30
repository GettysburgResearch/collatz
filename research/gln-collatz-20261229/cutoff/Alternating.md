# Transferring a growing number of blocks

**Explore · PROPOSED · source-qualified.** Use
[Code (Z1)](Code.md) with its projection input.
We prove a version of [Products](../analytic/Products.md)
for a bias that need only be exponentially small in a
**fractional power** of the depth. The method controls
products of approximate tests in two groups of alternating
blocks, using fresh ternary digits within each group under
the comparison law. Under the sampled law we do not assume
independence, conditional or otherwise.

## 1. Statement and parameters

Take $Q=3^d$, $\nu$ the uniform probability on the units p
represented in $(0,Q)$, and $\mu$ a probability on the same
set, with
$$
   \max_{k\bmod Q}
       |(\mathbb E_\mu-\mathbb E_\nu)e(kp/Q)|\le e^{-D},
                \qquad D=d^{.81},\quad e(z)=\exp(2\pi i z).       \tag{A3}
$$
Use Products §1 for notation. In particular $t_h(x)$ is the
index of the $(h+1)$-st odd digit counting dates from zero,
and $A_h(x)=T^{t_h(x)}x$. Put
$$
    m=\lfloor D/100\rfloor,\quad h=d-m,\qquad
    x=p/Q+j,\quad 0\le j\le\exp(d^{.002}),\quad j\in\mathbb Z .
$$
Then the joint distributions under $\mu,\nu$ of
$$
         (p\bmod 3^m,\ p\bmod2,\ t_h(x), A_h(x))                 \tag{A4}
$$
differ in sum norm by $O(\exp(-c d^{.003}))$, uniformly in j.
One may multiply both laws by any common function of $p/Q$
in $[0,1]$ of variation at most $\exp(\sqrt d)$.
In particular this compares the exact time, landing and
all later integer evolution at depth d.

Write $[z]_i$ for the canonical residue modulo $3^i$. Given
the grade g through time t, $g<d$, the fractional part at t
is
$$
        R(t,g)=[2^{-t}p]_{d-g}/3^{d-g}.
$$
It is the same for every integer initial offset. We call
a choice of t, g and integer part z a specified state,
with input $X=R(t,g)+z$ to the next block. Values of t
or g prescribed separately need not be realized on a
particular p. All block tests below are well-defined on p
without imposing any preceding observations.

## 2. A retained set under the reference law

For $h\le t\le 3h$ take $\lceil t/L\rceil$ blocks as equal
in size as possible, $L=\lfloor D/1000\rfloor$.
Every block length n is $(1+o(1))L$, uniformly. Consider
a prescribed sequence of grades and integer parts at all
its cuts, ending at grade h with odd parity at t and
starting at grade zero with integer part j. Retain just
the choices with
$$
       .45 n\le q\le .55 n,\qquad 0\le z\le\exp(d^{.01}),        \tag{A5}
$$
where q is the grade increase in each block and z is
any prescribed integer part. The exact events are disjoint,
including across t. We claim their union has
$\nu$-probability $1-O(\exp(-c d^{.003}))$.

Here is an elementary proof that avoids a union of growing
height caps over all the short blocks. Use separate stages
under $\nu$ starting at time zero. At starting grade $g\le h$
use $l=\lfloor(d-g)/3\rfloor$ bits. Stop after the first
stage ending with grade greater than h. At each specified
state the first l parity bits are within $e^{-\Omega(l)}$
in total variation of fair bits by counting units in binary
classes and applying the parity bijection.
At stage i starting with i zero use the cap
$M_i=\exp(d^{.003}1.001^i)$ for its initial integer part.
To give the constants explicitly, demand at least $.43l$
odd bits at each stage. This fails with probability
$e^{-\Omega(l)}$ at a specified state. Upon success the
remaining depth decreases by a factor at most $.87$ for
large d. Thus **two** times $\log d$ stages, rounded up,
are enough since $.87^{2\log d}d=o(m)$. Use only this many,
so $\log M_i=O(d^{.005})$. The total time through the
preceding stages is at most $h/.43$, and the last stage
adds at most $d/3$, less than $3h$ in total for large d.

For fair bits run the real branches starting at $z+1$,
which dominate those from X with the same bits. At every
duration $v\le l$ the moment of order $\tau=.9999$ is
at most $C_\tau+\chi_\tau^v(z+1)^\tau$ where
$\chi_\tau=(1+3^\tau)/2^{1+\tau}<1$, by subadditivity
and strict convexity as a function of the exponent.
For $v=l$ the second term is bounded for $z\le M_i$.
Thus the probability of exceeding $M_{i+1}$ at stage end,
summed over all possible initial integer parts, costs
$$
       O(M_i M_{i+1}^{-\tau})+O(M_i e^{-\Omega(l)})
                          \ll\exp(-c d^{.003}),
$$
since $1.001\tau>1$. The same moment bound without the
exponential gain controls **all** intermediate dates at
the larger cap $\exp(d^{.01})$ after this union bound.
Union also over the polynomially many dates and grades
and over stages. This proves the cap and time assertions
for the actual path up through $t_h$. Finally, for the
shorter blocks of (A5), the binary law at each specified
state with $g\le h$ differs from uniform by $e^{-\Omega(L)}$,
since $3^m$ is much larger than $2^{L+1}$. The binomial
deviation in (A5) has this same bound before union over
$t,g,z$ and the partitions, which is affordable. This
proves the claim.

## 3. A block test and its approximation

Fix a retained sequence. In each block let f be the
indicator that the specified state $X=R(t_0,g)+z$ gives
the prescribed output integer part, grade increment q,
and, in the last block, odd output parity. Denote by
$\|\,\widehat{\cdot}\,\|_1$ the sum of absolute normalized
Fourier coefficients on the p group. Extend tests using
canonical representatives on the whole group including
zero, defining f by the same rational computation. As in
[Products §2](../analytic/Products.md), a binary character
of X costs $O(1+d)$ in this norm. An interval of the real
fractional part costs the same. Therefore
$$
                  \|\widehat f\|_1\ll 2^{n+1}(1+d)^2.            \tag{A6}
$$
Indeed fix the binary class through $n+1$ bits of X at a
cost $O(1+d)$ by Fourier inversion. This fixes the grade
and the terminal parity. The real output on this class
is increasing affine, so the integer-part condition cuts
out one interval. Sum over the classes.

There is a polynomial P on the p group with
$$
       \log(1+\|\widehat P\|_1)=O(d^{.61}\log d).                 \tag{A7}
$$
We will require the following **conditional** estimates
under $\nu$. If there is a next block of the same parity
of block index, let $g'$ be its prescribed starting grade
and condition on *any* admissible $p\bmod3^{d-g'}$.
Otherwise do not condition. Under each such law, writing
$\|\cdot\|_2$ for its norm,
$$
    \|P-f\|_2\le \epsilon,\qquad \|P\|_2\le1+\epsilon,\qquad
                   \epsilon=\exp(-c d^{.21}).                   \tag{A8}
$$

To construct P first use the observation
$(Q_{n-u}(X),T^{n-u}X\bmod2^{u+1})$, $u=\lfloor d^{.23}\rfloor$.
It gives q when the test succeeds, and in general the
actual grade increase and final parity. For the real integer
part, use the floor obtained by applying the last u branches
to zero. This gives a binary table test as in Code. Under
the conditional law with $g'$ above, the numerator of
$R(t_0,g)$ is uniform on a progression with spacing
$3^{d-g'}$ and $3^{g'-g}$ points in the canonical range.
Since $g'-g\ge(.9-o(1))n$ by (A5), its $n+1$ binary
bits after any odd division and translation are within
$e^{-\Omega(n)}$ in total variation of uniform. Also
$R(t_0+n,g+q)$ has a uniform grid with $3^{g'-g-q}$
points under this law, with $g'-g-q\ge(.45-o(1))n$.
In the unconditioned case the corresponding estimates
follow by counting units, since even the ending depth
is at least m.

As in Products §3, under fair bits the square-root moment
of the error in the real value is
$O((1+\sqrt{z+1})\chi_{1/2}^u)$, by the real upper branch
calculation and the independent last u bits. Here use the
upper calculation on the same bit word, whose law transfers
from uniform with the preceding total variation bound.
Thus this error exceeds $e^{-c'u}$ with probability
$O(e^{-c'u})$ for small $c'>0$. On the tested grade the
final fractional part must equal $R(t_0+n,g+q)$, so the
grid bound and approximation from below prove the same
order for a wrong floor. This step does not condition on
the actual grade.

Use (Z1) on the binary table at horizon $n-u$, precision
$u+1$ and cost parameter $d^{.21}$. Keep its listed
Fourier modes, pulling back to p. The logarithm of the
list size is
$O(d^{.23}+d^{(2\cdot.81+.21)/3}\log d)=O(d^{.61}\log d)$.
Thus (A7) follows by Parseval and the single-mode estimate.
It also bounds the supremum of P by $\exp(o(n))$, so the
squared approximation error transfers from uniform bits
to each conditional law above. This proves (A8).

## 4. Alternating products

Within either group of alternating indices, later factors
are functions of exactly the lower trits we conditioned on
at an earlier factor, or of a subset thereof. Integrating
the earliest squared factor first therefore gives, under
$\nu$, for any sublist S of that group,
$$
  \mathbb E_\nu\prod_{i\in S}|P_i|^2
       \le (1+\epsilon)^{2K},\qquad
  \mathbb E_\nu |P_j-f_j|^2\prod_{i\in S}|P_i|^2
       \le\epsilon^2(1+\epsilon)^{2K}                            \tag{A9}
$$
in the second inequality for j of the same group outside S.
Here $K=O(d^{.19})$ bounds the total number of blocks. Only
the **prescribed** grades are used for these comparisons.

Under $\mu$ the very same bounds hold with additive
$e^{-D/2}$. Indeed the logarithm of the Fourier cost of
the polynomial factors in either expectation is
$O(d^{.19+.61}\log d)=o(D)$ by submultiplicativity.
At most **one** block needs its exact indicator in the
error term, whose squared cost by (A6) has logarithm
less than $D/100$ for large d. Apply (A3).

Consequently, under either law, replacing $\prod f_i$
by $\prod P_i$ costs $O(K\epsilon)$ in mean absolute
error. Telescope by index. Drop the unreplaced indicator
factors in the absolute bound and use Cauchy–Schwarz
between the two groups on the remaining polynomials and
the single error. Now use (A9). This is why a loss in
supremum norm at every block need not be paid.

The product of polynomials may be multiplied by an
arbitrary bounded test of absolute value at most one on
the lower m trits, a parity flag on p, and the specified
variation weight. The extra cost in log norm is at most
$m\log(3)/2+\sqrt d+O(\log d)$ by Parseval on the smaller
trit group and bounded variation as in Products §2.
Applying (A3) again and restoring the indicators gives
a sum-norm error $O(K\epsilon+e^{-D/2})$ on the lower
trits for this sequence and parity. Choose the test as
the signs of the mass differences.

There are only $\exp(O(d^{.20}))$ retained sequences,
including choices of t, grades and integer parts. Thus the
errors remain exponentially small in $d^{.21}$ after summing.
The lower m trits and final t determine the last fractional
part, giving the exact output in (A4). Apply this comparison
also without weights to infer from §2 that discarded paths
have mass $O(\exp(-c d^{.003}))$ under **both** laws.
This proves (A4). See [Subpower](Subpower.md) for the
application to rational samples and a limitation.
