# Recovering periodic masses from dyadic translates

**Explore · PROPOSED.** We continue [Quarters](Quarters.md).
The experiment can be taken with an elementary Pareto input
throughout. The stationary variant is conditional on exactly
the same density facts as in that note. The only measurements
below are at fractions with **odd numerator**. No decomposition
according to the words that produced each observation is supplied
to the reconstruction.

* Any joint subsequential array of averaged measurements determines
  the mass of **each atom** of a corresponding invariant law on the
  binary integers. All atoms are periodic. On subtracting two
  widths, the array recovers the individual basin weights of
  nonstandard positive cycles, without contributions from escape.
* Any failure forces a nonsummability statement on the parts of
  the array that change under a half-period translate. This uses
  only the positive law and the odd-frequency bias.
* No estimate proving summability or vanishing is established.
  The atomic argument alone does not assert recovery
  of a general signed nonatomic law. [Signed](Signed.md) now proves
  full uniqueness by a separate six-step merger.

## 1. What the array measures

Let $X_m,Z_m,f$ be as in [Quarters §1](Quarters.md). Set
$d_m=(4/5)^m/8$ for the full failure set F of odd starts, and
$d_m=1/(8m)$ for the escaping set E. Write D for the selected
set and $W=\sum_{v\in D} f(v)$. Use the same f for both widths.
For $l\ge1$ and odd a modulo $2^l$ form
$$
 J_{l,N}(a)=\sum_{m=l+1}^N p_{Nm}
       \frac{3^m}{d_m}\Pr\{\exists y\in a/2^l+\mathbb Z:\
       Z_m\equiv y\bmod3^m,\ 0<X_m-y<d_m\},
 \qquad p_{Nk}=\frac{2(N+1-k)}{N(N+1)}
$$
for $1\le k\le N$, with weights zero otherwise. Triangular
averaging prevents a final long string of halvings from spoiling
the end of a sum. Throughout the note l is fixed before N tends
to infinity.

Use the continuous shortcut map T on $\mathbb Z_2$, halving
on even inputs and sending $x$ to $(3x+1)/2$ on odd inputs.
Let $S$ be its odd return on ordinary positive odds. Write
$g_i(v)=v_2(3S^iv+1)$ and $s_k(v)=\sum_{i<k}g_i(v)$. Introduce
the auxiliary finite measures
$$
 \kappa_N=\sum_{v\in D} f(v)\sum_{k=1}^N p_{Nk}
                \sum_{t=s_{k-1}(v)+1}^{s_k(v)}\delta_{T^t v}.
                                                                    \tag{6}
$$
These measures have uniformly bounded mass by the product bound
of Quarters, summed by parts. Any weak limit $\kappa$ along a
subsequence satisfies
$$
 T_*\kappa=\kappa,\qquad
 \kappa(1+2\mathbb Z_2)=W,\qquad
 \kappa(\mathbb Z_2)\le b W,\quad b=\log_2(28/9)<2.              \tag{7}
$$
Indeed each inner block terminates at its unique odd state.
Its mass before the scalar weights is its length. For each v
the cumulative length through k is at most
$\log_2 v+bk$ on D. The T-invariance error in total variation
is at most $2p_{N1} W$ by telescoping consecutive states.

On $\mathbb Z_2$ define the maps and operators
$$
 \Omega(2n)=6n+1,\qquad \Omega(2n+1)=2n+1,\qquad
 U_i(y)=3y+2^i,\qquad P_i=I+(U_i)_*.
$$
Use $\pi_l$ for projection of measures modulo $2^l$. For any
subsequence on which (6) has limit $\kappa$, one has
$$
 \boxed{\lim_N J_{l,N}=\pi_l P_{l-1}\cdots P_1\Omega_*\kappa.}  \tag{8}
$$
For $l=1$ use the empty product. The equation is for masses,
with no normalization by the number of residues.

To see this, condition on the outer l fair bits, with j ones.
There remain $k=m-j\ge1$ gaps inside. Their true integer endpoint
w is positive by the argument of [Quarters §2](Quarters.md):
the inverse target is integral, its residue is a unit, and its
real window has width $2^l d_m/3^j<1$ for all sufficiently large m.
The finitely many exceptional m have vanishing averaged weight.
The factor $2^{-l}$ converts the normalization to that of the
inner width. The possible w for the start v run through the block
in (6), each once. Specifically $w=2^r S^k v$ for
$0\le r<g_{k-1}(v)$. The integral in Quarters (3) now has
$2^l$ in place of 4. As in that proof it can be replaced under
the average by $f(v)\mathbf1_D(v)$. The shrinking width $1/(8m)$
still detects exactly escape, since cycle multipliers decay
exponentially. The summable majorant is unchanged for fixed l.

For each of the finitely many exterior words one can replace
$p_{N,k+j}$ by $p_{Nk}$ after discarding bounded initial dates.
The difference for $1\le k\le N$ is at most $2l/(N(N+1))$,
so the cumulative length bound controls the error even when
a single gap is large. Finally read the l exterior bits from
inside to outside. For the numerator to be odd the first bit
must disagree with the parity of w. This gives numerator
$\Omega(w)$ over 2. At step $i+1$ the two choices either keep
the old numerator or apply $U_i$, now over $2^{i+1}$. This
gives (8). Compactness of the binary integers and the uniform
mass bound supply joint subsequences at all depths.

## 2. Inversion on newly visible digits

For measures modulo $2^l$ define $\Delta_l$ to subtract the
equal split of the projected mass modulo $2^{l-1}$ between each
pair of lifts. This operation commutes with pushforward by each
$U_i$. Set
$$
       \xi=\Omega_*\kappa,\qquad \nu=P_1\xi,\qquad
       J_l=\lim_N J_{l,N}
$$
along the chosen subsequence. At $l\ge4$ and $i\ge2$, the map
$U_i$ is a permutation on odd residues. Its $M=2^{l-3}$ power
exchanges the two lifts of every odd residue modulo $2^{l-1}$.
Indeed
$$
 U_i^M(y)-y=(3^M-1)(y+2^{i-1}),\qquad v_2(3^M-1)=l-1
$$
by starting at $3^2-1$ and squaring. On the range of
$\Delta_l$ the induced permutation to the M power thus acts
as minus the identity. In particular, on that range,
$$
 P_i^{-1}=\tfrac12\sum_{j=0}^{M-1}(-(U_i)_*)^j,\qquad
                 \|P_i^{-1}\|_{1\to1}\le2^{l-4}.
$$
The order of the factors must be reversed in the inversion. This
yields
$$
 \Delta_l\pi_l\nu=P_2^{-1}\cdots P_{l-1}^{-1}\Delta_l J_l,\qquad
 \|\Delta_l\pi_l\nu\|_1\le 2^{(l-2)(l-4)}\|\Delta_l J_l\|_1.       \tag{9}
$$
Consequently even if all bounded levels are omitted, the remaining
measurements determine $\nu$ up to a density locally constant on
residue classes. Indeed the missing bottom projection just splits
equally at all higher levels when the differences are prescribed.
In particular all point masses are determined, by shrinking the
residue cylinders of a point.

## 3. From the recovered masses to cycles

First recover $\xi\{y\}$ from $\nu$. At the fixed point $-1$ of
$U_1$ take half the mass of $\nu$. Elsewhere
$$
       \xi\{y\}=\lim_{n\to\infty}
             \sum_{j=1}^n(-1)^{j-1}\nu\{U_1^j y\}.
$$
The orbit has distinct elements since $U_1^j y=3^j(y+1)-1$.
The residual point mass tends to zero by finiteness.

Every atom of a positive finite T-invariant measure is periodic.
Its mass cannot decrease along its orbit. An infinite simple
orbit is impossible, and a strictly preperiodic atom would feed
a positive extra mass into a cycle whose masses are already equal.
The periodic points are rational numbers with odd denominators
by solving $2^p x=3^j x+C$ along a period. One can therefore
use the usual real ordering on the periodic points.

For a positive cycle choose its maximum x, necessarily even.
If c is the common point mass of that cycle then
$$
                         \xi\{3x+1\}=c+\kappa\{3x+1\}.           \tag{10}
$$
The last term vanishes unless $3x+1$ is itself periodic. If it is,
repeat at the maximum of that cycle. The maxima increase strictly,
so the alternating substitution for c has remainder tending to
zero. For cycles entirely below $-1$ use the minimum, again even
since the odd branch strictly decreases there. The successive
minima now decrease strictly. No cycle meets $(-1,0)$ since both
maps strictly increase there and nonnegative points stay
nonnegative. At $-1$ its possible partner $-2/3$ is nonperiodic.
At 0 its partner is 1, already treated in the positive case.
This proves the atomic assertion. The procedure uses full limiting
data and is a uniqueness statement. It need not provide a decision
procedure for periodicity of a point given by a rational.

In particular take the difference of the two width arrays.
It corresponds to (6) restricted to the positive odd starts
entering nonstandard cycles. On a cycle C with j odd states each
such v eventually contributes each site of C exactly once per
j consecutive odd blocks. The limit in (6) therefore exists on
this difference, with mass at **each** site
$$
                 \frac1j\sum_{v>0\ {\rm odd},\ v\to C} f(v).    \tag{11}
$$
The same summable domination as in §1 allows this limit over all
v. The difference thus needs no subsequence. Using either width
by itself would not exclude periodic atoms of empirical limits
along a nonperiodic trajectory.

## 4. A necessary failure of summability

If D is nonempty, then for every joint subsequential limit in (8),
$$
       \sum_{l\ge4} 2^{(l-2)(l-4)}\|\Delta_l J_l\|_1=\infty.    \tag{12}
$$
Indeed, otherwise (9) makes the densities obtained by spreading
each projection of $\nu$ uniformly on its residue cylinders Cauchy
in Haar $L^1$. The limit represents $\nu$ by agreement on all
cylinders. Positivity implies $\xi\le\nu$, so $\xi$ is absolutely
continuous. Since $\Omega$ on each parity class is affine with
unit slope over the binary integers, it takes Haar-null sets to
Haar-null sets. Thus $\kappa$ is absolutely continuous too.
But the only absolutely continuous T-invariant finite measures
are multiples of Haar. The parity bijection conjugates Haar to
independent fair bits and T to deletion of the first bit. For a
density depending on finitely many bits, sufficiently many
deletions give a constant density. Approximation in $L^1$ and
invariance give the claim for arbitrary densities. This contradicts
(7) when $W>0$. For the two main choices of f positivity on
the odd integers is guaranteed.

Conversely D empty gives the zero array. Thus even one common
subsequence satisfying the summability upper suffices. The
cost of the inversion in (9) is severe. No such upper has been
derived from decay of individual Fourier coefficients.

See [check_torsion.py](check_torsion.py) for finite permutation,
inversion and word checks.
