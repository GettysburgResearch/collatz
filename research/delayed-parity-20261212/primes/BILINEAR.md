# Small real frequencies of primes with many divisor restrictions

**PROPOSED written arithmetic estimate.** This is the cancellation
step in transferring the Maynard sieve to prescribed Collatz
components. It concerns ordinary integers. The proof uses Vaughan's
identity, elementary divisor bounds and elementary spacing. It does
not use a prime number theorem in growing progressions.

The starting suggestion is [Lichtman, equation (1)](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Expanding one primality condition into a divisor sum leaves a
second one on progressions. Here the expanded side will be a
smooth Selberg divisor weight, permitting a bounded *number* of
primes in a short interval to be detected. The second side is
an actual rational prime. We pay for long divisors by splitting
the modulus *inside* a bilinear sum. The frequency is small as
a real number, with a polynomial margin at both ends. No result
over a polynomial ring is a hypothesis.

## 1. Statement

Fix $\theta,\sigma>0$ with
$$
                2\theta+\sigma<1.
$$
We can always take $\sigma=\theta$ for $\theta<1/3$. Let
$\mathcal D$ consist of squarefree $d\le N^\theta$ with all
prime divisors at most $N^\sigma$. At each prime $p$ allow a
set $\mathcal A_p$ of at most $k$ invertible residue classes,
$k$ fixed. Write $\mathcal A_d$ for their CRT product. Sets may
depend on N. Let $e(t)=\exp(2\pi i t)$, $\Lambda$ be von
Mangoldt. For sufficiently small fixed $\kappa>0$ depending on
$\theta,\sigma$, take $H=N^{1-\kappa+o(1)}$ and an arbitrary
interval J of length at most H in $[cN,CN]$, $0<c<C$ fixed.

For every fixed $\epsilon>0$ there is $b>0$ such that
$$
 \boxed{\displaystyle
 \sum_{d\in\mathcal D}\sum_{r\in\mathcal A_d}
   \left|\sum_{\substack{v\in J\\v\equiv r\bmod d}}
           \Lambda(v)e(\beta v)\right|\ll H N^{-b}
 \qquad\left(N^{-1+4\kappa}\le|\beta|\le N^{-\epsilon}\right).
 }                                                               \tag{1}
$$
We may replace $\Lambda$ by $1$ or by the log-weighted prime
indicator. The bound for $1$ allows arbitrary residues. In that
case only $\theta<1$ is needed, with small enough $\kappa$.

Coefficients of absolute value $N^{o(1)}$ per residue may be
inserted *outside* the inner sum by decreasing b. Here and below
all such bounds are uniform. In particular $k^{\omega(d)}$ and
each fixed power of the divisor count are $N^{o(1)}$ by
[the elementary estimates](../slopes/PRIME_INPUTS.md#1-divisors-and-progression-upper-bounds).
Prime powers with exponent at least two cost $N^{1/2+o(1)}$
for the application where $r$ must be one of a fixed number
of nonzero integer translates modulo each p, since then d
divides the product of that fixed set of translates of v.
Even for general $\mathcal A_p$ the trivial cost
$N^{1/2+\theta+o(1)}$ suffices for the prime replacement in
(1), choosing $\kappa<1/2-\theta$.

## 2. An elementary test for too many near-integers

For a fixed number of integer variables $u_i$ in $[1,U_i]$,
$1\le U_i\le N^{O(1)}$, and exponents $a_i\in\{1,2\}$, let
$P(u)=\prod_i u_i^{a_i}$. If
$$
  \|\alpha P(u)\|\le r
     \quad\text{on a fraction at least }1/K
       \text{ of the box},\qquad K\ge2,\quad 0<r\le K^{-C_0},
$$
then for some positive integer $q\le K^{O(1)}$,
$$
                \|q\alpha\|\ll
                    \frac{K^{O(1)}r}{\prod_i U_i^{a_i}} .           \tag{2}
$$
Here $\|\cdot\|$ denotes distance from the nearest integer.
The constants and a sufficiently large $C_0$ depend only on the
number of variables. Intervals of the form $U/2<u\le U$ may
be used by enlarging the box. All lengths can be rounded.

For a single linear variable this is the spacing estimate
[WEYL (8)](../trace/WEYL.md#3-two-elementary-facts-about-polynomial-phases).
Indeed, unless the box is short, two successive hits at gap
$m\le2K$ give $\|m\alpha\|=w\le2r$. If $w>0$, in one residue
class modulo m of length L the count is at most
$(Lw+2)(2r/w+1)$. Summation gives $w\ll K^2r/U$.
For a single quadratic variable with $U$ sufficiently large
polynomially in K, consider the positive differences h of pairs
of hits. There are $\gg U/K^2$ values h with $\gg U/K^2$
pairs, by counting all pairs and using the trivial bound U per
difference. For each such h the affine function
$\alpha(2hu+h^2)$ hits $[-2r,2r]\bmod1$ with density
$\gg K^{-2}$. The same linear proof works with any additive
constant, so $\|m_h 2h\alpha\|\ll K^{O(1)}r/U$ with
$1\le m_h\le K^{O(1)}$. Pigeonhole $m_h$ and apply the linear
case in h to obtain (2). In either homogeneous case, if U
is smaller than a fixed large power of K, one hit supplies the
result after enlarging the exponent of K. For more variables,
fix all but one. A fraction $\gg1/K$ of the slices have
density at least $1/(2K)$. Use the one-variable result in each
and pigeonhole the multiplier. Iteration proves (2).

We use the following consequence. For
$X\ge N^\rho,\ 1\le U_i\le N^{O(1)}$ with $\rho>0$ fixed,
suppose
$$
       |\alpha|\le N^{-\rho},\qquad
       X|\alpha|\prod_i U_i^{a_i}\ge N^\rho .
$$
Then for some $b'>0$ depending on $\rho$ and the number of
variables,
$$
     \mathbb E_{u}\min(1,1/(X\|\alpha P(u)\|))\ll N^{-b'}.          \tag{3}
$$
The value at zero is one. Otherwise for arbitrarily small fixed
$\delta>0$ the average could be $\ge N^{-\delta}$ at arbitrarily
large N. A fraction at least $N^{-2\delta}$ then has
$\|\alpha P(u)\|\le N^{2\delta}/X$. In (2) the quantity
$|q\alpha|$ would be below $1/2$ and we would have
$X|\alpha|\prod_i U_i^{a_i}\ll N^{O(\delta)}$. Both facts use
$\delta$ sufficiently small relative to $\rho$. The latter
contradicts the required lower bound.

## 3. Short divisors

For the version with $1$ in (1) sum the geometric bound
$\ll\min(H/d,1/\|\beta d\|)$ in each dyadic block $d\asymp D$.
Here $H/d$ dominates one. Apply (3) with $X\asymp H/D$
and $|\beta|H\ge N^{3\kappa+o(1)}$, then absorb the subpower
multiplicity. This argument works for all $D\le N^{1-\delta}$
and $\kappa<\delta$, with any fixed $\delta>0$.

For the version with $\Lambda$, use [Vaughan's identity in
PRIME_GRIDS §1](../slopes/PRIME_GRIDS.md#1-a-local-exponential-sum-bound),
with both cutoffs $N^{1/5}$. The very short $\Lambda$ term
vanishes. For either term with an unrestricted factor, let
$u\le N^{2/5}$ denote the product of the remaining short
factors. We require $(u,d)=1$. The unrestricted integer variable
then runs over a progression of step d, and the phase increment
is $\beta du$. A logarithmic weight is removed by partial
summation. Group $du$ in dyadic blocks, at subpower multiplicity.
The preceding argument applies with
$D\le N^{\theta+2/5}$.

## 4. Long divisors and the choice of a split

It remains to bound the bilinear expression with coefficients
$\lambda_m,\gamma_l$ of size at most $N^{o(1)}$, $m\asymp M$,
$l\asymp R$, $MR\asymp N$ and
$$
   M\ge R\gg N^{1/5},\qquad ml\in J.
$$
This is the term $\mu_{>}*1*\Lambda_{>}$, grouping the first
two factors and interchanging the sides as needed. We can
linearize the absolute values in (1) with arbitrary unit
coefficients $c_{d,r}$.

Fix small $\tau>0$ such that
$2\theta+\sigma+4\tau<1,\ \theta+4\tau<1/2$ and $\tau<1/50$.
Take $\kappa<\tau/10$. For each d choose $d=ab$ with
$$
               a\le R N^{-\tau},\qquad ab^2\le M N^{-\tau}.        \tag{4}
$$
If $d\le R N^{-\tau}$ take $a=d$. Otherwise multiply the
prime factors of d in increasing order up to the last product
at most $R N^{-\tau}$. Then $a>R N^{-\tau-\sigma}$, so
$ab^2=d^2/a\le N^{2\theta+\tau+\sigma}/R$ suffices.
This is the only need for the bound on individual prime factors.

Dyadically localize $a\asymp A,b\asymp B$. Each residue r
splits into $(r_a,r_b)\in\mathcal A_a\times\mathcal A_b$.
Group the sum first over $a,r_a,m$, with coefficient
$\lambda_m$, then over $b,r_b,l$, with coefficient
$c_{d,r}\gamma_l$, keeping $(a,b)=1$ and $ml\equiv r_a\bmod a$,
$ml\equiv r_b\bmod b$. Cauchy–Schwarz on the first group
costs $AM N^{o(1)}$ in the square. In the expansion of the
second factor write $b',r_{b'},l'$ for the second copy and
$g=(b,b')$. The duplicate labels on b and $b'$ are independently
summed. Compatibility requires
$$
       l'-l=ah,\qquad |h|\ll K:=H/(AM),
       \qquad r_b l'\equiv r_{b'}l\bmod g .                       \tag{5}
$$
Indeed m and l are units at the moduli in their congruences,
and the common residue $r_a$ forces $l'=l\bmod a$.
The m sum is over at most one progression of step
$a[b,b']=abb'/g$ inside an interval of length $O(H/R)$.
Consequently it is bounded in absolute value by a constant times
$$
       Xg\min\left(1,\frac1{Xg\|\beta a^2bb'h/g\|}\right),
                   \qquad X=\frac H{R A B^2}.                    \tag{6}
$$
Both K and X exceed $N^{\tau/2}$ for large N by (4).
The crude scale in the square, before averaging the g factor
and the minimum, is
$$
            (AM)\cdot A B^2 R K X=H^2.                             \tag{7}
$$
All groupings and labels cost $N^{o(1)}$.

## 5. Common factors and oscillation

At $h=0$ use (6) directly. The number of pairs $b,b'$ at
given g is $\ll B^2/g^2$. The normalized cost relative to
(7) is $\ll N^{o(1)}(1+\log(2B))/K$, a power saving.

For $h\ne0$ put $s=(g,r_b-r_{b'})$. Since
$(a r_b,g)=1$, (5) requires $s\mid h$ and determines l in
one class modulo $g/s$. Thus the number of h and l pairs
is $\ll (K/s)(Rs/g+1)$. For $g>N^\delta$ with any
sufficiently small fixed $\delta>0$, bound the minimum by one.
The normalized cost is at most
$$
   \ll N^{o(1)}\sum_{N^\delta<g\ll B}
       g^{-2}\,g\left(\frac1g+\frac1R\right)
         \ll N^{o(1)}(N^{-\delta}+\log(2N)/R).
$$

Finally take $g\le N^\delta$ with
$\delta<\min(\epsilon,\kappa)/4$. Write $b=gu,b'=gu'$,
drop coprimalities and the remaining restrictions on
$a,u,u',|h|$. For a fixed g the average of the minimum in
(6) over the containing box is power-saving by (3) applied
with parameter $Xg$, coefficient $\beta g$, monomial
$a^2 u u'|h|$ and lengths comparable to $A,B/g,B/g,K$.
In fact $|\beta g|\le N^{-\epsilon+\delta}$ and
$$
            Xg\cdot|\beta g| A^2(B/g)^2 K
                = |\beta|H^2/(MR)\gg N^{2\kappa+o(1)} .
$$
This saving is uniform over the small g. Their remaining
factor in (7) is $\ll\sum_{g\ll B}1/g$, which is harmless.
Summing the dyadic blocks proves (1).

The distinction between the common small factor a and two
possibly different complementary factors in (5) is important.
It allows the modulus range in (1) even when an individual
modulus is longer than the shorter side of the bilinear sum.
