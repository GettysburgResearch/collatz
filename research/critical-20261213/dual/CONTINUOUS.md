# Why smooth signed predecessor inequalities cannot work

**PROPOSED elementary obstruction.** Use the shortcut $T(2n)=n$,
$T(2n+1)=3n+2$ on positive integers. Write
$$
     D h(n)=\sum_{Ty=n} h(y)-h(n)
           =h(2n)+\mathbf1_{n\equiv2\pmod3}h((2n-1)/3)-h(n).
$$
One route to Collatz would be a signed summable $h$ with $D h(n)>0$
outside a verified finite initial segment. Indeed the set $B$ of starts
never visiting one satisfies $T^{-1}B=B$, so absolute summability gives
$\sum_{n\in B}D h(n)=0$. Both cycles and escape are covered.

Here is a limitation of that route. Fix any $s\ge1$, let
$h(n)=n^{-s}a_n$ with $a_n$ real and bounded, and assume the following
mild uniformity in congruences and real scale. For each $\epsilon>0$
some positive integers $Q,N$ and $\eta>0$ give
$$
 n,m\ge N,\quad n\equiv m\pmod Q,\quad
 |\log(n/m)|<\eta\quad\Longrightarrow\quad |a_n-a_m|<\epsilon.
                                                               \tag{1}
$$
If outside a set of natural density zero
$$
                       n^s D h(n)\ge-o(1),                       \tag{2}
$$
then **$a_n\to0$**. Thus a nonzero leading term periodic in the
residues is impossible, even with bounded uniformly continuous
dependence on log height. Neither signed cancellations nor an
exceptional set of density zero rescue that leading term.

The obstruction uses points in the profinite integers, not claimed
ordinary orbits. The proof compares an average with what happens to individual
points that eventually move by the odd branch alone.

## 1. The limit inequality

On $\widehat{\mathbb Z}\times\mathbb R$, write a point as $(z,t)$.
The profinite coordinate specifies a compatible residue at every
positive modulus. Apply the same shortcut at $z$, with its parity
determining the branch. Add $\log\lambda$ to $t$, where $\lambda$
is the branch slope, $1/2$ or $3/2$. Call this map $V$.
For any bounded uniformly continuous real function $F$ consider
$$
 \mathcal D_s F(v)=\sum_{V u=v}\lambda(u)^s F(u)-F(v).
$$
Its two possible predecessor points at $v=(z,t)$ are
$(2z,t+\log2)$ and, when $z\equiv2\pmod3$,
$((2z-1)/3,t+\log(2/3))$. In particular this difference is continuous.
We will prove
$$
                     \mathcal D_s F\ge0\quad\Longrightarrow\quad F=0.
                                                               \tag{3}
$$

To see why this suffices, otherwise choose $n_i\to\infty$ with
$|a_{n_i}|$ bounded away from zero. Pass to a subsequence with
$n_i\to z_*$ in the profinite coordinate. Place each value $a_m$
at $(m,\log(m/n_i))$. In every fixed residue class and fixed nonempty
bounded open interval of the real coordinate there are $\gg n_i$
points for large $i$, even after removing the exceptions in (2).
On a countable dense subset of $\widehat{\mathbb Z}\times\mathbb R$
choose approximating sequences of these points. By boundedness and
diagonal extraction their values converge along a common subsequence.
Condition (1) gives a bounded uniformly continuous limit on that dense
set. It extends to $F$ on the full product. By the same condition the
values along **every** sequence of points tending to a fixed $(z,t)$
converge to $F(z,t)$ on this subsequence, whether or not they avoid
the exceptions. In particular $F(z_*,0)\ne0$.

For an arbitrary point take an approximating sequence avoiding the
exceptions. Its predecessor points converge to the indicated
predecessors, since the congruence test is locally constant and
$(2m-1)/(3m)\to2/3$. Passing (2) to the limit gives
$\mathcal D_s F\ge0$. This contradicts (3).

## 2. Averaging in congruences and real scale

On the product space write
$$
       S G(v)=\sum_{V u=v}\lambda(u)G(u).
$$
If $\mathcal D_s F\ge0$, the bounded uniformly continuous function
$G=(\max(F,0))^{1/s}$ satisfies $G\le S G$. Indeed take positive
parts and then use subadditivity of the $1/s$ power.

Let $K(t)$ be the mean of $G(z,t)$ in the profinite variable, under
the uniform measure on compatible residues. The distribution gives
each class modulo $q$ mass $1/q$. The map $z\mapsto2z$ sends it to
uniform measure on even points. Conditional on $z\equiv2\pmod3$,
the map $z\mapsto(2z-1)/3$ gives uniform measure on odd points.
Consequently, **with $K_0,K_1$ denoting the conditional means on
even and odd points**, the averaged inequality is
$$
       K(t)\le\tfrac12 K_0(t+\log2)
              +\tfrac12 K_1(t-\log(3/2)).
$$

Define the bounded function
$$
 J(t)=\tfrac12\int_t^{t+\log2} K_0(u)\,du
          -\tfrac12\int_{t-\log(3/2)}^t K_1(u)\,du .
$$
Since $K=(K_0+K_1)/2$, its derivative is exactly the mean of
$S G-G$ at height $t$, hence nonnegative.

We use a separate pointwise fact. Every bounded nonnegative
function $B$ with $S B\le B$, continuous in the profinite
variable, is identically zero. Indeed
$$
                       B(Vv)\ge\lambda(v)B(v).
$$
Points eventually taking only the odd branch are dense. To see
this, prescribe any congruence class and follow its required
first $k$ bits, where $2^k$ is the exact power of two in the
modulus. The $k$-step affine formula has odd numerator multiplier
$3^p$. So one can choose the initial 2-adic coordinate in this
class to land at $-1$ in that coordinate, retaining all prescribed
odd-modulus residues independently. More explicitly, if the
numerator is $3^p z+C$, use $z=(-2^k-C)/3^p$ in the 2-adics.
The bit word remains legal since this choice preserves the
residue modulo $2^k$. All subsequent bits are ones because the
odd branch fixes $-1$. The product of slopes on this trajectory
grows without bound, forcing $B$ to vanish there, and hence
everywhere by continuity.

Translate $G$ in the real coordinate by a sequence tending to
$+\infty$. By boundedness and uniform continuity a subsequence
converges uniformly on compact sets to a bounded continuous
nonnegative function $G_*$ satisfying $G_*\le S G_*$.
The corresponding $J_*$ is constant, since $J$ has a limit
at $+\infty$. Thus $S G_*-G_*$ has mean zero at each real height.
It is continuous and nonnegative, and every nonempty open set of
profinite points has positive measure. Hence $G_*=S G_*$.
The pointwise fact forces $G_*=0$, so $J(+\infty)=0$.
The same argument gives $J(-\infty)=0$.

Monotonicity now implies $J=0$. The identical zero-mean argument
gives $G=S G$, so $G=0$ and $F\le0$.
Finally put $B=(-F)^{1/s}$. The inequality $\mathcal D_s F\ge0$
gives $B(Vv)\ge\lambda(v)B(v)$ directly, by keeping just the
term for $v$ in the predecessor sum at $Vv$. The same pointwise
argument finishes (3).

**Scope.** This is an obstruction to a proof via signed inequalities,
not a counterexample. It uses independent profinite coordinates,
which ordinary integers do not have. At $s=1$ one would additionally
need to justify summation over the failing set. The result leaves
open rapidly varying coefficients outside (1), tests that require
positivity only on sets not dense at the indicated scales, and
terms with no nonzero profile in this normalization.
