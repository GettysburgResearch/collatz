# All real frequencies of the integer lift

**Proposed written theorem.** Use the positive integer weights
$h_g(D)=H_g(D,D)$ from [PHYSICAL_PAIR](PHYSICAL_PAIR.md). Write
$\widehat h_g(\theta)=\sum_{D\ge1}h_g(D)e(\theta D)$,
$e(t)=\exp(2\pi\mathrm i t)$. Use the transforms
$\psi_m(a)$ of the stationary ternary coordinate and
$\varphi(t)$ of the stationary real coordinate, with positive
signs as in [PHYSICAL_MICRO](PHYSICAL_MICRO.md).

There exist constants $c_*>0$ and $\sigma>0$ such that for
each fixed $0<c\le c_*$ the following holds uniformly in
$\theta\in\mathbb R/\mathbb Z$. Use the disjoint intervals
$$
      \theta=a/3^m+t/3^g\bmod 1,\qquad
         0\le m\le c g,\quad |t|\le 2^{c g},                       \tag{1}
$$
with reduced centers, including zero, for large g. Then
$$
 \boxed{\displaystyle
   \widehat h_g(\theta)=
   \begin{cases}
    \psi_m(a)\varphi(t)+O_c(g^{-1/4-\sigma}) &\text{in (1)},\\
    O_c(g^{-1/4-\sigma}) &\text{outside (1)} .
   \end{cases}}                                                   \tag{2}
$$
Inside (1) we have the stronger bound of PHYSICAL_MICRO with
any fixed power on making c sufficiently small. The new assertion
here is the uniform estimate **everywhere else**. The strict
saving over $1/4$ matters when summing the square roots of
binomial probabilities. The constants may be ineffective.

The key point is to use short blocks repeatedly. At each block
the two frequencies must both admit short real and ternary
representatives at one common scale. The two representatives
need not be literal multiples by $3^g$. Their mismatch is an
integer after applying the prefix. As long as no new nonzero
representative is needed, this integer loses binary digits at
every step. When a new nonzero representative is needed, it
is multiplied by a random power of three. The count-resolved
estimate in [COUNTED_PHYSICAL](COUNTED_PHYSICAL.md) controls
the resulting average.

We also use [ALL_POWERS §1](ALL_POWERS.md),
[UNEQUAL_HORIZONS §1](UNEQUAL_HORIZONS.md), and the rational
Subspace Theorem as in [TWO_STARTS §2](TWO_STARTS.md), with
the dependencies indicated in these notes.

## 1. Uniqueness at one scale

Throughout, $s$ is an integer in $[g/2,2g]$, and k is a
positive integer comparable to g with $k\le g/10$.
Finitely many such scales with fixed implicit constants will
suffice. Let $\beta>0$ be a sufficiently small fixed constant.
$C_0$ is the constant of COUNTED_PHYSICAL. We take
$\beta<\min(10^{-4},1/(100 C_0))$, decreasing it further below.

We need an elementary consequence of the Subspace Theorem.
For large g, if $a,b\in\mathbb Z[1/3]$ both have denominators
dividing $3^{\lceil 3\beta k\rceil}$ and absolute values at most
$2^{3\beta k}$, then
$$
                 b\equiv3^s a\bmod 2^k
                     \quad\Longrightarrow\quad a=b=0 .             \tag{3}
$$
Congruences here use the odd denominators. Clear the displayed
power of three to get integers $A,B$ of size at most $2^{9\beta k}$
for large g. If either vanishes both do. Otherwise use
$x=B,\ y=3^s A$, the coordinate forms at infinity and three,
and $X-Y,Y$ at two. The product of the six absolute values
is at most $2^{-k+18\beta k}$. The height is at most
$\exp(O(k))$, and $|x/y|\to0$ with both coordinates nonzero.
The same primitive reduction and finite-lines contradiction as
in TWO_STARTS (5) proves (3).

Call a residue $u\bmod 2^k$ admissible at phase $\theta$ and
level s if
$$
    \theta+u=2^k r+d,\qquad
    3^s(\theta+u)=2^k r'+d',                                     \tag{4}
$$
where $r,r'\in3^{-\lfloor\beta k\rfloor}\mathbb Z$ and
$d,d'$ are real with $|d|,|d'|\le2^{\beta k}$. There is at
most one such u. Indeed subtract two displays. The differences
of the real remainders are now ternary rationals and satisfy
(3), so both vanish. The two u agree modulo $2^k$. At fixed
integer representative of u the data in (4) are unique too.

## 2. An exact expansion and a finite choice of block lengths

For a fresh length-h prefix put
$$
       A_{h,j}(v)=\mathbb E\mathbf1_{Q_h=j}e(v C_h/2^h).
$$
With $h\le g/10$ and $s\in[g/2,2g]$, the exact expansion is
$$
 \widehat h_s(\theta)
   =\sum_{u\bmod 2^h}\sum_{p,q}
       A_{h,p}(3^s(\theta+u)) A_{h,q}(\theta+u)
            \widehat h_{s+p-q}\left(\frac{3^q(\theta+u)}{2^h}\right).
                                                                    \tag{5}
$$
Indeed PHYSICAL_PAIR (7) with counts p on U and q on V gives
the output $(3^q D+C_v+3^s C_w)/2^h$ at input D. Impose its
integrality by additive characters. The coefficient $2^{-h}$
of the prefix and $2^{-h}$ of the filter give the two uniform
word probabilities. The whole sum over a residue class
$u\equiv u_0\bmod2^k$, $k\le h$, is exactly the summand at
$u_0$ of (5) with length k. This also follows by applying
(5) a second time at length $h-k$, since multiplication by
the prefix factor $3^q$ permutes those lifts.

**Block assertion.** There is a fixed finite list of lengths
$k_i\asymp g$, all at most $h\le g/10$, for which
$\widehat h_s(\theta)$ is, up to $O(g^{-3})$, the sum of the
terms of (5) at the admissible u at those lengths, keeping only
the disjoint maximal residue classes under inclusion. The same
list works for every s and every real $\theta$ under consideration.

First choose $h=\lfloor b g\rfloor$, b positive sufficiently
small for [UNEQUAL_HORIZONS (3)](UNEQUAL_HORIZONS.md) at power
20 for all $s+p-q$ here. Also take $b<c/10$.
For $k_1=h$ successively take
$k_{i+1}=\lfloor\beta k_i/4\rfloor$. Use a fixed sufficiently
large number J of tested lengths $k_1,\ldots,k_J$, reserving
the last $k_{J+1}$ letters. We explain why the complement of
the union of the admissible classes costs $O(g^{-3})$.

Fix p,q and u. Read each word in chronological order, starting
with the innermost letter. On block i of length
$t_i=k_i-k_{i+1}$ the phase of the numerator in the unscaled
arm has coefficient
$$
       \vartheta_l=3^{q-l}(\theta+u)/2^{k_i}
$$
where l is the count already reached at the **end** of this
block. This is just concatenation of the words. Keep only
rows that can reach the prescribed total, so
$0\le q-l\le k_{i+1}$. The scaled arm has the analogous
coefficient with p and $3^s(\theta+u)$. The block operator
has second norm at most one by the binomial majorant. If all
its possible rows are ordinary in ALL_POWERS (3) its second
norm is $O(t_i^{-1/8})$. The proof there applies to the
present **real** phases. It only uses
$\vartheta_l=3^{l'-l}\vartheta_{l'}\bmod1$ for $l\le l'$,
real approximation by rationals, and the distinctness of
word numerators. The separate counting of exceptional binary
lifts in that note is not used here.

If both blocks have an exceptional row then for some bounded
integers $j,j'\ge0$ the phases multiplied by $3^j,3^{j'}$
are within $O(2^{-t_i})$ of integers. Multiplication back
by $2^{k_i}$ and division by the relevant powers of three
gives (4) for $k=k_i$. In particular the denominators have
exponents at most $k_{i+1}+O(1)$ and the remainders are
$O(2^{k_{i+1}})$. Off the union, at least one of the two
operators earns its saving on each block. Hence
$$
    |A_{h,p}(3^s(\theta+u))A_{h,q}(\theta+u)|\ll_J g^{-J/8}.
                                                                    \tag{6}
$$

To sum, at level $s'=s+p-q$ trim a nonnegative submeasure from
the weights $h_{s'}$ so that the retained weights w have
mass $O(2^{-h})$ on each residue modulo $2^h$. The removed
mass is $O(g^{-20})$ by UNEQUAL_HORIZONS (3) at phase zero,
using for example proportional trimming in each class above
the average. Its transform costs $O(g^{-20})$ in (5) for
these p,q since
$$
   \sum_{u\bmod2^h}|A_{h,q}(\theta+u)|^2=p_h(q),
$$
and similarly for the scaled factor, by orthogonality and
distinctness at fixed count. Here $p_h$ denotes the fair
binomial law. For the retained weights,
$$
    \sum_{u\bmod2^h}
     \left|\widehat w\left(3^q(\theta+u)/2^h\right)\right|^2
           \le 2^h \sum_{j\bmod2^h} w(j\bmod2^h)^2\ll1 .
$$
Cauchy–Schwarz and (6), using the first-power sum of the product
of the two A's bounded by one, cost $O_J(g^{-J/16})$.
Taking for instance $J=128$ permits summing over the $O(g^2)$
count pairs. Group the remaining terms by the maximal classes.
By (3) there are at most J, proving the block assertion.

## 3. Following the integer carry

Restrict p,q to within $\sqrt k\log k$ of $k/2$ at each
chosen length k. This costs less than any inverse power, by
the binomial majorant for each A and the bounded total masses
of the lifts. All lengths in the list are comparable with g,
with possibly very small fixed constants.

Start (5) at $s=g$ and a phase outside (1). For a retained
class (4) of length k the new phase and level may be taken to be
$$
       x=\frac{3^q d}{2^k},\qquad s'=s+p-q.
$$
Indeed $3^q r$ is an ordinary integer since $q>\beta k$.
There is a second small real number y and an integer N given by
$$
   y=\frac{3^p d'}{2^k},\qquad
   3^{s'} x=y+N,\qquad
   N=3^p\,\frac{3^s d-d'}{2^k}
      =3^p(r'-3^s r).                                             \tag{7}
$$
Both $|x|,|y|$ are at most $2^{-k/10}$ for large g.
At this first step N is nonzero. Otherwise $d'=3^g d$ and
$\theta\equiv2^k r+d\bmod1$ belongs to (1), by the choice of h.
In particular $|N|\le 2^{4g}$.

At a later step with phase x and $3^{s'}x=y+N$, apply the
block assertion again, with a chosen length K and a phase lift v.
Write its data in (4) as
$$
       x+v=2^K R+x+a,\qquad
       3^{s'}(x+v)=2^K R'+y+b' .
$$
Here $a=v-2^K R$ and $b'=N+3^{s'}v-2^K R'$ are ternary
rationals, with denominators dividing $3^{\lfloor\beta K\rfloor}$,
of magnitude at most $1+2^{\beta K}$. In particular
$$
                   b'\equiv N+3^{s'}a\bmod 2^K.                    \tag{8}
$$
If $a=b'=0$ then $2^K\mid N$ and the new integer in (7)
is exactly $3^P N/2^K$ where P is the scaled arm count in
this new block. It is nonzero and loses K powers of two.
Thus there must be a block with $(a,b')\ne(0,0)$ at or before
the block on which the sum of these later lengths first exceeds $4g$. More precisely a
branch of the expansion either stops with no retained classes
or has such a block within a fixed number of steps, since
$\min k_i\gg g$. The level stays in $[g/2,2g]$ throughout
for sufficiently large g, by the central count restrictions
and the fixed bound on the number of steps.

Every expansion has at most J classes and for each one the
sum of the absolute products of its A factors over the two
counts is at most one. Consequently the total of the errors
in this fixed-depth procedure is $O_c(g^{-3})$.

## 4. The first nonzero change

Fix all choices until the length k and phase lift of the block
**immediately before** the first nonzero $(a,b')$. Fix also
the chosen next length K. Leave p and q in the k-block free
over the central range. Equations (7) and (8) give
$$
      b'\equiv 3^p N_0+3^{s+p-q}a\bmod 2^K,\qquad
                       N_0=(3^s d-d')/2^k.                         \tag{9}
$$
Here $N_0=r'-3^s r$ is independent of p and q. In describing
this collection of possibilities one may omit any p,q for which
this K-class is not selected, and keep just those where the
nonzero change occurs.

There are **fixed** ternary rationals A,B, not both zero,
such that for every possibility in this collection
$$
                           a=3^q A,\qquad b'=3^p B.                 \tag{10}
$$
Indeed take any one pair $p_0,q_0$ with data $a_0,b'_0$.
Subtract (9) there multiplied by $3^{p-p_0}$ from (9) here.
This gives
$$
       b'-3^{p-p_0}b'_0
            \equiv3^{s+p-q}(a-3^{q-q_0}a_0)\bmod2^K.
$$
The differences meet the size and denominator requirements
of (3), since $|p-p_0|+|q-q_0|=O(\sqrt g\log g)=o(K)$.
Thus both vanish. This comparison uses actual centered counts
but imposes no independence assumption on the choice of classes.

If A is nonzero use the unscaled arm in the K-block. Its
numerator phase is $(R+(x+a)/2^K)C_K$.
The real perturbation x may be discarded at cost
$O(2^{-k/20})$ in the count sum norm by the half moment
of $C_K/2^K$. Since $R=(v-a)/2^K$, its residue modulo one
is $-2^{-K}a$ on the ternary character group. Consequently
$$
   \sum_j |A_{K,j}(x+v)|
                       \le B_K(a,a\bmod1)+O(2^{-k/20})             \tag{11}
$$
with $B_K$ as in COUNTED_PHYSICAL. The height of $(a,a\bmod1)$
is at most $4\beta K$ for large K, by its size and denominator.
As q varies, (10) permits (4) of that note with
$P=4\beta K$ and the set of q that actually occur.
The other arm's sum norm is at most one, and the remaining
lift transform is bounded. The k-block weights have absolute
values at most $p_k(p)p_k(q)$. Thus this entire two-block
contribution is bounded by
$$
       C\max_q p_k(q)\sum_{q\ {\rm occurring}}B_K(3^q A,3^q A\bmod1)
             +O(2^{-k/20})\ll_c g^{-1/4-\delta/2}.                 \tag{12}
$$
If A vanishes use the scaled arm instead. In that case
$R'=(N+3^{s'}v-b')/2^K$ has residue $-2^{-K}b'$ in the
ternary character group. Use the small perturbation y and
sum over p using B in (10). This gives the same estimate.

Sum over the bounded choices of the two lengths and preceding
classes, with preceding count weights of total norm bounded
per class as above. This proves (2) away from (1), with for
example $\sigma=\delta/2$. Inside (1) use PHYSICAL_MICRO at
power one after decreasing $c_*$. This completes the proof.

## 5. Scope

This argument is about the actual integer weights $h_g(D)$,
not just the projection modulo one. Nevertheless a bound on
each Fourier coefficient does not by itself bound the sum
of errors over a grid of exponentially many coefficients.
In particular (2) is much too weak to isolate the positive
contribution $2^{-n}h_0(x)$ at the state $T^n x$ in
PHYSICAL_PAIR (3).
