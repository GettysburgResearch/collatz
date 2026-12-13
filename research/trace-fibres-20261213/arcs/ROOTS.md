# A polynomial test with a rational periodic exception

**PROPOSED, CONDITIONAL written theorem.** Assume the short
logarithmic tangent basis in [FOREST](FOREST.md) also over fixed
number fields, for points rational over the ground field. Use its
notation $x_i,g_i,t_i,R_i,K,D$. These are positive odd integer
trajectories, which may start anywhere. We take $1\le i\le H$.
The result is uniform as the start and H vary.

## 1. The bounded count and the exact exception

Fix a nonconstant irreducible $F\in\mathbb Z[X]$ and a real
$\delta>0$. Call i exceptional if $F(x_i)\ne0$ and
$$
                   D(|F(x_i)|)>\delta K.                          \tag{1}
$$
Thus we test how much of the value is lost on retaining each
prime only once. For a root $\alpha$, define
$$
                  u_i=R_i(x_i-\alpha),\qquad R_i=2^{t_i}/3^i .
$$

**Theorem.** The number of distinct $u_i$ at exceptional dates is
$O_{F,\delta}(1)$. The number of exceptional **dates** has that
same bound unless F is linear and $\alpha$ belongs to a periodic
orbit of the odd rational map
$$
              S z=(3z+1)/2^{v_2(3z+1)}
$$
on the rationals of binary valuation zero. In the periodic case
the dates are covered by $O_{F,\delta}(1)$ stretches following
the exact gap word of $\alpha$, observed at returns to its
starting phase. Single dates are allowed as stretches.

For example the bounded count holds for $x_i$, $x_i^2+1$,
$x_i^3-2$ and $x_i+2$. For $x_i+1$ the exceptional pattern is
a string of unit gaps. This exception cannot be dropped. With
$x_0=2^{H+1}-1$, one has $x_i+1=3^i2^{H+1-i}$ through $i=H$,
and (1) holds at every such date for $\delta=1/4$ and H large.

## 2. The generic estimate with algebraic coefficients

Write $d=\deg F$, take a positive leading coefficient a after
changing sign, and set $L=\mathbb Q(\alpha)$,
$z_i=a(x_i-\alpha)$, an algebraic integer. For k increasing
indices $h_1,\ldots,h_k$, on the complement of a fixed proper
algebraic subset of the k coordinates $a u_i=R_i z_i$, we have
$$
             \sum_i D(|F(x_i)|)\le 2d K+O_{F,k}(1).               \tag{2}
$$
Here and in this section the sums and products indexed by i
use the k selected dates. As in FOREST, use the logarithmic
compactification of distinct nonzero coordinates. Repeated or
zero coordinates are included in the excluded set. The lifts
have height $O_{F,k}(K)$.

Form $J'$ by dividing the determinant of the ordinary coordinate
differentials on the tangent basis by $\prod_i R_i$. At each
embedding use the chronological tree from the root 0. The first
coordinate after division by $R_i$ has size
$O_F((x_0+1)(3/2)^i)$. Each subsequent difference between
i and j after division by $R_j$ is
$$
      a\left(2^{-(t_j-t_i)}M_{ij}
          -\alpha(1-3^{j-i}2^{-(t_j-t_i)})\right).
$$
At every embedding this is $O_F((3/2)^{j-i})$. The basis
theorem with sufficiently small tolerance therefore gives
$\log|\sigma J'|\le 2K+O_{F,k}(1)$ at each embedding $\sigma$.

At each finite place use just the star tree. At good primes
the residue rank is at most one also over the residue field of
L: the ground field is fixed, the point is L-rational and
ramified primes are omitted. With integer-normalized orders,
$$
   v_w(J')\ \ge\ \max(0,\sum_i v_w(z_i)-1)
        \ \ge\ \sum_i \max(0,v_w(z_i)-1).
$$
At each of the finitely many omitted places this lower bound
holds up to a fixed additive error by the star tree, since the
dlog forms are bounded in the fixed model norms. In particular
this treats the 2- and 3-orders of the $z_i$.

Now $|\operatorname{Norm} z_i|=a^{d-1}|F(x_i)|$. Outside
finitely many primes, any prime ideal dividing $z_i$ over p
has residue degree one and is unique over p **among the
divisors of this element**. Indeed $a\alpha$ generates an
order of finite index, and reduction there must send the
generator to $ax_i\bmod p$. At excluded primes one may
lose a bounded number of orders in replacing full valuation
by its excess above one at each place. The product formula
over L therefore gives (2), using the sum over all d embeddings
at infinity. No varying-field discriminant estimate is needed.

## 3. Recovering the exceptional pattern

Choose k with $k\delta>2d$. For large K any k exceptional dates
must lie on the fixed excluded algebraic set of §2. The
minimum-order argument of FOREST works at **any one** finite
place w of L: the numbers $v_w(a u_i)$ at exceptional dates
take only $O_{F,\delta,w}(1)$ distinct values. To see this,
use a nonzero polynomial over L for the excluded set enlarged
by permutations. Equality of the minimum for two monomials
gives a fixed finite list of affine linear tests on the k
orders. One can choose the entries successively avoiding
each test at the last variable with nonzero coefficient
and avoiding all earlier orders, unless the number of
available orders is bounded. Bounded K is harmless.

For $d>1$ take all places above 3. At each i at least one of
these places has $v_w(z_i)$ bounded by a fixed constant.
Indeed in a fixed 3-adic algebraic closure the images of
$a\alpha$ under two distinct embeddings have a nonzero
fixed difference, so both cannot be arbitrarily close to
$ax_i$. This includes the possibility of two embeddings
above the same place. Since $v_w(R_i)=-i v_w(3)$, the
finite lists of orders at places over 3 leave only boundedly
many i. This proves the assertion in degree greater than one.

For $d=1$ write $\alpha=b/a$. Separate exceptional dates
by the pair of orders at 2 and 3 of $R_i z_i$. In one class
and for $i<j$, put $m=t_j-t_i$, $n=j-i$. We have
$$
       2^m\mid z_i,\quad 3^n\mid z_j,\qquad
       2^m z_j-3^n z_i=a M_{ij}-b(2^m-3^n).
$$
The last integer is divisible by $2^m3^n$. Its absolute
value divided by $2^m3^n$ is at most
$(a+2|b|)2^{-n}$ by FOREST §2. Hence it vanishes when n
is at least a fixed constant. Splitting each class further
by i modulo a sufficiently large constant gives only
boundedly many classes and **one exact value of $u_i$**
within each class.

Finally $u_i=u_j$ implies $2^m\alpha=3^n\alpha+M_{ij}$,
so $\alpha$ is rational. The rational fixed point of this
affine word genuinely follows its gaps: its value is
$M_{ij}/(2^m-3^n)$, an odd rational, and after the next
affine step it is the fixed point of the cyclically rotated
word. This is again odd, since every rotated intercept is
odd and the denominator is odd. Thus each prescribed gap
is exact. The interval between the earliest and latest
occurrence in a class follows the periodic word, and equality
holds at all intermediate returns to the same phase. This
proves §1.

## 4. Relative size on long paths

Suppose F has no rational periodic root. For a path of H
**distinct** odd states with $\log(x_0+1)=O(H)$ we obtain
$$
      \#\{1\le i\le H: F(x_i)\ne0,\
       D(|F(x_i)|)>\delta\log x_i\}
                       \ll_{F,\delta} H/\log(2H),                 \tag{3}
$$
with the implied constant also allowed to depend on the
initial height bound. Discard at most $\sqrt H$ states
below $\sqrt H$. For each dyadic L from order $\log H$
through $O(H)$, consider the dates with $L\le\log x_i<2L$.
Start a block at the first such date, count this one date
separately and include the next $\lfloor L\rfloor$ dates
or as many as remain. On restarting there the new K is
at most $4L$, so §1 with tolerance $\delta/4$ bounds the
number of bad dates of this size in that block. Repeat at
the next uncovered date of this size. There are $O(1+H/L)$
blocks per scale. Summing proves (3).

This applies on a fixed escaping trajectory, and to **every
primitive cycle** as its least odd period H grows. For the
latter, one may start at its minimum s. Indeed
$1+3^{-H}\le2^{t_H}3^{-H}\le(1+1/(3s))^H$ gives
$\log(s+1)=O(H)$. No near-fourfold or irrationality
hypothesis is used.

The result bounds repeated prime factors of individual values.
It neither forces a large repeated factor on a counterexample
nor rules out a long stretch following a rational cycle.
