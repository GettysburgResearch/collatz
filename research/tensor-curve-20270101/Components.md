# Differential independence counts escaping components using rational coefficients

**Explore · PROPOSED, unconditional.** This combines [Joint](Joint.md)
with [Overlap](Overlap.md) and the moving-time argument of
[Reciprocal](Reciprocal.md). It gives a one-variable alternative
to the component test of [Jets](Jets.md), which used comparison of
periods on the arithmetic tensor curve. The observables are
different. All coefficients here are rational and bounded.

Use $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. For squarefree
integers $d\ge1$ and integers $k\ge1$ put
$$
      B_{x,d,k}(t)=\sum_{n\ge0}\frac{t^n}{((T^n x)^2+d)^k}.
$$

**R3.** Take any finite list of starts $x_j$. Then all the series
$B_{x_j,d,k}$, for all those $j$ and **all** $d,k$ as above, are
jointly differentially algebraically independent over the field
$K_{\mathbb C}$ of Joint if and only if every listed orbit escapes
and no two intersect.

In particular for any **one** $d,k$ the differential transcendence
degree of the corresponding list of series is the number of
escaping components represented by the list. A repeated orbit gives
a rational series. Two launches reaching the same state give a
linear relation with a polynomial after time alignment, at the
same $d,k$. This proves the necessity and the counting implication.
The remaining proof concerns escaping, pairwise disjoint paths.

## 1. Two overlap estimates

Use all shortcut dates $n\in[N,2N)$, letting $N\to\infty$.
For a fixed integer shift $h$ write $X_n=T^{n+h}(x)$ on a fixed
escape. Consider finitely many such columns with possibly different
launches as in R3. Treat the same column only once for each $d$.
Set $F_d(X)=X^2+d$ and, for positive integers $a,b>1$, put
$$
    J(a,b)=\sum_p\log p\min(v_p(a)/\log a,v_p(b)/\log b).
$$
We claim, in probability for uniform $n$,

1. $J(F_d(X_n),F_e(Y_n))\to0$ for any distinct labelled columns,
   allowing the same column with different labels.
2. For any fixed nonzero $P\in\mathbb Z[z]$,
   $\log\gcd(F_d(X_n),P(n))=o(\log F_d(X_n))$.

For the first statement the proof of Overlap O1 works with the
following changes, detailed because shortcut histories can have
arbitrarily many successive halvings. For a fixed positive
proportion of bad dates, select a fixed large number of them in
a bounded window starting at a bad date, retaining a positive
proportion of starts. There are finitely many branches. The two
maps to offset $t$ have form
$$
          X\longmapsto(3^{q_t}X+C_t)/2^t
$$
and likewise on the other trajectory. The roots of
$2^{2t} F_d((3^{q_t}U+C_t)/2^t)$ at distinct offsets in one
column are disjoint: a common root would give a positive-length
word carrying $\pm i\sqrt d$ to $\pm i\sqrt d$. Its positive
multiplier $3^q/2^j$ would have to be one, impossible even
if the translation is zero. Thus the bounded-resultant argument
for two marked offsets holds, and the contribution of each fixed
prime to the normalized mass tends to zero in probability.
In particular two and three can still be removed.

The affine inverses have only three-power denominators. The
log heights change by $O(1)$ on bounded windows. Thus the full
argument of Overlap §§3–5 with degrees two applies: replace
$3^t$ by $3^{q_t}$ in each affine map, use the same two
degrees $(lD,D)$ with $l$ the integer part of the ratio of
log heights, and use half the overlap threshold if necessary
since the log heights there are those of the states. The
interpolation, lcm, derivatives and Wronskian bounds are
unchanged. An unbounded ratio is excluded, and for bounded
ratio the bad starts lie on finitely many fixed plane curves.
If the columns coincide, the first claim for $d\ne e$ follows
more simply from the fixed nonzero difference $d-e$.

For distinct columns the proof in Overlap §6 now uses two
multipliers $3^q/2^j,3^{q'}/2^j$ on a common return of length
$j>0$. If $q\ne q'$ they are multiplicatively independent
by valuations at two and three, and if $q=q'$ they agree.
Neither is one. Either way, the invariant irreducible curve
must be a line by translating its fixed points to zero, which
may already be zero. A line met by many pairs has form
$Y=aX+b$ with rational $a>0,b$. The gcd stays bounded by a
fixed resultant unless $X^2+d$ and $(aX+b)^2+e$ share a
root. This requires $b=0$ and $e=a^2d$, forcing $a=1,e=d$.
The states at a common time in two different columns cannot
coincide by the disjointness and absence of repetitions.
This proves the first claim.

For the second claim ignore a constant $P$ and its finitely
many possible zeros in the nonconstant case. Distinctness gives
$X_n\ge\sqrt N$ except at $O(\sqrt N)$ dates. If the gcd log
is a fixed fraction of $\log F_d(X_n)$ at positive density,
then on these dates $X_n\le N^A$ for some fixed $A$ because
$P(n)$ has polynomial size. Use the interpolation of Reciprocal
§4 at $m$ such dates in a bounded window. The first polynomial
in the ideal at $t$ is now the indicated quadratic pullback
and the second is $P(V+t)$. Substitution is replaced by reduction
modulo both polynomials, so at most $2\deg P$ conditions per
date suffice. The gcds at different selected dates have bounded
common part by the fixed nonzero resultants in the state
coordinate. Their lcm is at least a constant times $N^{cm}$
for some fixed $c>0$, whereas a nonzero evaluated interpolant
has size at most $O_m(N^{O(\sqrt m)(1+A)})$. Thus we again get
a positive density on fixed curves in $(n,X_n)$ for sufficiently
large fixed $m$. Reciprocal §5 excludes this and proves the claim.

## 2. Why a linear combination has unbounded prime support

Take any finite rectangle of Euler derivatives $\theta^a B_{x_j,d,k}$,
$\theta=t\,d/dt$. A nontrivial polynomial combination with
coefficients in $\overline{\mathbb Q}[t]$ has for large $n$
the row
$$
            \sum_{\alpha}\sum_{k=1}^{k_\alpha}
                       P_{\alpha,k}(n)\, Z_{\alpha,n}^{-k},
       \qquad Z_{\alpha,n}=F_d(T^{n-i}x_j),                       \tag{1}
$$
indexed by the participating triples $\alpha=(j,d,i)$, with
$i\ge0$ the shift from multiplication by $t^i$. The nonzero
top polynomials $P_{\alpha,k_\alpha}$ have algebraic coefficients.
There is at least one such term since the distinct powers of
$n-i$ arising at the same shift are linearly independent.
Clear a common constant denominator.

Suppose all coefficients are integral outside some fixed finite
set $S$ of rational primes. At a given date choose a largest
$Z_{\alpha,n}$ among these finitely many terms. Put $Z=Z_{\alpha,n}$.
The log of its $S$ part is $o(\log Z)$ in probability by the
fixed-prime estimate in §1. The same holds for its gcd with
every other $Z_{\beta,n}$, since
$$
         \log\gcd(Z,Z_{\beta,n})\le J(Z,Z_{\beta,n})\log Z
$$
by maximality, and for its gcd with the fixed polynomial
$P(n)$ given by the norm of $P_{\alpha,k_\alpha}(n)$ by §1.
These estimates hold simultaneously for all the possible choices
off a vanishing proportion, in the sense that every fixed
positive tolerance is allowed.

But multiplying (1) by $Z^{k_\alpha}\prod_{\beta\ne\alpha}
 Z_{\beta,n}^{k_\beta}$ and reducing modulo the prime-to-$S$
part of $Z$ shows that this part divides
$$
                 P(n)\prod_{\beta\ne\alpha} Z_{\beta,n}^{k_\beta}
$$
over the integers. Indeed the corresponding divisibility first
holds with $P_{\alpha,k_\alpha}(n)$ in the ring of integers
outside $S$ at all places over each retained prime. Taking
norms then gives the displayed divisibility, or one can use
that the norm of an algebraic integer is a multiple of it.
The sum of the log gcd bounds, times the fixed exponents,
contradicts this divisibility for large $N$. This proves the
second hypothesis of Joint §1.

## 3. Sparsity at each large prime

In any one labelled unshifted column the repeated prime occurrences
in $F_d(T^n x_j)$ are separated by a distance tending to infinity
with the prime, uniformly for finitely many $d,j$. Indeed for any
fixed positive distance the finitely many branches give nonzero
resultants as in §1. Derivatives do not enlarge the set of possible
denominator positions. If there are $l$ labels and individual
spacing at least $D_p\to\infty$, group successive positions in
the union while gaps are less than $D_p/(l+1)$. There are at
most $l$ positions in any such group since $l+1$ positions
would repeat a label at distance less than $D_p$. The group
separation tends to infinity. This is the first hypothesis of
Joint §1. The lemma there and triangular change of derivatives
prove R3.

This arithmetic criterion counts components without using
algebraic independence of special values. It does not give a
differential equation on an actual launch. We do not obtain
a method for deciding in finite time whether a specified
trajectory escapes.
