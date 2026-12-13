# How often can a proper arc share a large part of a closing denominator?

**PROPOSED written theorem.** The only Diophantine input is the
classical rational p-adic Subspace Theorem. We give the needed
case of the almost-unit gcd argument in §2. Compare
[Xiao, Theorem 1.3](https://arxiv.org/pdf/2110.01751) for the
more general polynomial gcd estimate. In contrast to
[FOREST](FOREST.md), here we use no short-tangent or abc preprint.
We count actual pairs, with all prime powers retained.

## 1. A uniform statement for every word

Let $g_0,\ldots,g_{H-1}$ be any positive integers with
$t_i=\sum_{l<i}g_l$ and $P=t_H\le CH$ for a fixed C. Use
$$
 D=|2^P-3^H|,\qquad
 M_{ij}=\sum_{l=i}^{j-1}3^{j-1-l}2^{t_l-t_i},
                        \qquad 0\le i<j\le H .
$$
These are the closing denominator before reduction and the
arc intercepts of the odd Collatz map. If this is an actual
path then $M_{ij}=2^{t_j-t_i}x_j-3^{j-i}x_i$. All these
integers are prime to six. Use binary logs.

For a proper pair $0\le i<j<H$ put $h=j-i,\ m=t_j-t_i$,
$$
 A_{ij}=\gcd(D,M_{ij}),\qquad
 B_{ij}=
 \begin{cases}
 \gcd(A_{ij},|2^m-3^h|),&mH=hP,\\
 1,&mH\ne hP .
 \end{cases}
$$
In the first case call the pair aligned. When
$h/H=m/P=a/b$ in lowest terms, write
$D_b=|2^{P/b}-3^{H/b}|$. Then
$B_{ij}=\gcd(D_b,M_{ij})$ by the ordinary gcd of differences
of coprime powers. In particular b divides $\gcd(P,H)$
and $b\ge2$.

**Theorem.** For every fixed $\delta>0$ the following bounds
are uniform in the word and H.

1. At most $O_{C,\delta}(1)$ pairs satisfy
   $$
                \boxed{\log (A_{ij}/B_{ij})\ge\delta H.}          \tag{1}
   $$
   If P and H are coprime this bounds the entire number of
   pairs with $\log A_{ij}\ge\delta H$.
2. The set of pairs with $\log B_{ij}\ge\delta H$ is a union
   of $O_{C,\delta}(1)$ strings
   $$
           (i,j),(i+1,j+1),\ldots,(i+L,j+L),                       \tag{2}
   $$
   where the two L-gap words starting at i and j coincide.
   Here L may be zero. Each string has constant $B_{ij}$ and
   a fixed fraction $a/b$ with $b\le\max(C,\log 3)/\delta$.

Thus apart from boundedly many individual pairs, a divisor
of exponential size common with D requires a precise rational
fraction of **both** clocks, and the part outside the indicated
smaller denominator is subexponential in the sense of (1).
Use part 1 at tolerance $\delta/2$ and part 2 at $\delta/2$ for
a cover of all pairs with $\log A_{ij}\ge\delta H$.

For actual primitive positive cycles one can always use $C=2$
by multiplying $2^{g_i}x_{i+1}=3x_i+1\le4x_i$. See §5 for
an additional conclusion on **all** pairs at small heights.
The full turn $(0,H)$ is expressly absent. The argument
does not exclude an integral cycle.

## 2. The arithmetic test on two nearby pieces

We will use the following sequential assertion. Let $H\to\infty$,
$1\le P\le CH$, $X=2^P/3^H$ and
$$
     Y=\pm2^u3^{-r} F/E,\qquad
     1\le u\le CH,\quad 1\le r\le H,\quad
     E,F\ge1,\quad \gcd(EF,6)=1,\quad \log(EF)=o(H).
$$
Suppose $X,Y$ are both 1 modulo an integer Q prime to six
and EF, with $\log Q\gg H$. Congruences of rationals here use
inverses of denominators. Then eventually
$$
          E=F,\qquad r/H=u/P=a/b                               \tag{3}
$$
with b bounded along the sequence.

For completeness take $S=\{\infty,2,3\}$ and the
$d=(k+1)^2$ different formal monomials $Z=X^iY^j$,
$0\le i,j\le k$, for k a sufficiently large fixed integer.
Apply the rational p-adic Subspace Theorem in dimension $d-1$
to the vector with coordinates $E^k(Z-1)$ for $Z\ne1$
(formally). At each place choose a monomial $Z_0$ of smallest
absolute value there, and use all differences $E^k(Z-Z_0)$
for the other monomials as the forms. They are a basis and
there are only finitely many choices. Each coordinate is
integral outside S and divisible there by Q. Making the vector
primitive integral decreases the product of the absolute
values over S by a factor at least $Q^{d-1}$, by the product
formula applied to the rescaling factor.

Before that reduction the product is at most
$$
           2^{O_C(kH)+o_k(H)} .
$$
Indeed at each place bound a difference by $2|Z|_v$ times
$|E^k|_v$, and reinsert the omitted smallest factor at cost
$2^{O_C(kH)+o_k(H)}$. For each monomial the product over S
is $2^{o_k(H)}$, by the small heights of E and F. The
primitive height is at most $2^{O_C(kH)+o_k(H)}$, by clearing
the powers of two and three. Thus choosing k large enough
gives exponential savings even against a fixed small negative
power of that height. The vector is nonzero since $X\ne1$.
The Subspace Theorem gives a finite list of nonzero polynomial
relations among the monomials. Bounded heights are covered by
finitely many lines as well.

Here is the passage from polynomial to multiplicative
dependence. On any putative countersequence take one fixed
relation on a subsequence, then a shortest sublist admitting
any fixed nonzero rational linear dependence on a further
subsequence. Its monomials $Z_1,\ldots,Z_l$ have projective
log height $o(H)$. To see this for $l\ge3$, omit the last
monomial, and at each place of S omit the **largest** monomial
instead by a fixed invertible change of basis, using the
relation. The product of the forms over S is at most
$$
     2^{o(H)}\left(\prod_{v\in S}\max_j |Z_j|_v\right)^{-1}.
$$
The omitted-place height contributions and the effect of
making the vector primitive have logarithms $o(H)$, because
all valuations off S come from E and F. The full and shortened
projective heights are comparable by the fixed relation.
Positive linear log height on a subsequence would now give a
shorter dependence by the same Subspace Theorem. For $l=2$
the height is already bounded by the fixed relation.

Consequently a quotient of distinct monomials $X^sY^t$
has log height $o(H)$. It is 1 modulo Q and so is **exactly**
1, since otherwise its reduced numerator and denominator
would differ by a nonzero multiple of Q. Here $t\ne0$ as X is
positive and different from 1. Orders off S now give $E=F$,
and the 2- and 3-orders give $u/P=r/H=-s/t$. The exponents
are bounded by k. This subsequence argument proves (3).

## 3. Four pairs with many common prime powers

Define the increasing rational coordinates
$$
 c_i=\sum_{l<i}2^{t_l}/3^{l+1},\qquad
 c_j-c_i=2^{t_i}3^{-j}M_{ij}.
$$
A divisor of $A_{ij}$ makes $c_i$ and $c_j$ congruent.

Here and below, if there are unboundedly many selected pairs
along a sequence, we can restrict to unboundedly many with all
four coordinates
$$
                         (i,j,t_i,t_j)
$$
in a box of side $o(H)$. Indeed partition after division by H
into a slowly increasing number of boxes. Suppose each selected
pair also carries a set of levels $(p,e)$ for $p^e\mid A_{ij}$,
$e\ge1$ and p prime, of total weight at least $\delta H$ with
weight $\log p$ per level. There are four different pairs
in the box carrying common levels of total weight $\gg_{C,\delta}H$.
In fact the whole universe of levels has weight $\log D\le
\max(C,\log 3)H$. Average the common weight over four uniform
independent choices and use convexity of the fourth power.
Duplicated choices cost $o(H)$ in this average. For each common
prime use the highest common level as exponent and denote the
resulting product by G. Thus $\log G\gg H$, and G divides the
four gcds. We keep track of the actual common levels, since
some lower levels may be missing.

There are no repeated first indices among the four pairs.
Otherwise G would divide the intercept between two different
second indices, an integer of log size $o(H)$ from the box.
The same holds for second indices. Consider any two pairs
$(i,j),(i',j')$ with $i<i'$. We have
$$
 c_{i'}-c_i\equiv c_{j'}-c_j\pmod G .
$$
Put $E=M_{ii'}$, $F=M_{\min(j,j'),\max(j,j')}$. They have
log size $o(H)$ and are prime to six. The congruence becomes
$$
                     3^r E\equiv \pm 2^u F \pmod G ,
 \qquad
 \begin{array}{c|cc}
           &u&r\\ \hline
    j<j'  & t_j-t_i & j'-i'\\
    j>j'  & t_{j'}-t_i & j-i'
 \end{array}                                                     \tag{4}
$$
with plus in the first case. Both exponents are positive.
To apply (3), one must take care with prime powers in E.
The congruence implies $\gcd(G,E)=\gcd(G,F)$.
Cancel this common factor from E,F and G. The resulting
coefficients are units for the remaining modulus, which still
has log size $\gg H$. By (3) the original E and F are equal
and $r/H=u/P$ has bounded denominator.

Sort the four pairs by increasing first index. For each of the
six comparisons the two entries in the r column formula differ
from the corresponding r in any other comparison by $o(H)$.
The bounded denominators show that all six r's are exactly
the same, and likewise all six u's. These conclusions hold
eventually on the chosen sequence.

The four second indices are increasing. Indeed for a triple
of pairs indexed $1,2,3$ in first-index order, r for the pairs
$1,2$ is $\max(j_1,j_2)-i_2$ and for $1,3$ and $2,3$ it is
$\max(j_1,j_3)-i_3=\max(j_2,j_3)-i_3$. Distinctness forces
$j_3$ to be largest. The u formula is
$\min(t_{j_l},t_{j_m})-t_{i_l}$ for $l<m$. Comparing $1,2$
and $1,3$ thus forces $j_1<j_2$. Apply this to every triple.

In particular both interior pairs have the same
$h=r,\ m=u$, are aligned and satisfy
$$
                    G\mid (2^u-3^r)M_{i_2 i_3}.                   \tag{5}
$$
This uses the original congruence (4) between those pairs
and $E=F$. Their two intervening gap words are identical.
Indeed their lengths, total times and intercepts agree.
For length at least two, the 2-order after subtracting the
first summand $3^{l-1}$ of an l-gap intercept gives the first
gap, by oddness of the remaining intercept. Peel this term,
divide by the corresponding power of two and iterate. The
total time recovers the last gap.

## 4. Proof of the counting statements

For (1), suppose there were unboundedly many exceptions.
Give each pair **only** the levels
$$
                  v_p(B_{ij})<e\le v_p(A_{ij}).
$$
Use §3. At either interior pair, for every common level
$(p,e)$ we have $e>v_p(2^u-3^r)$, since it is aligned
and $e\le v_p(A_{ij})$. By (5) the total weight of such
common levels is at most $\log M_{i_2 i_3}=o(H)$. This
contradicts the selection. Merely taking the gcd of the
quotients in (1) would not track the needed levels.

For part 2 join neighboring selected pairs along a diagonal
if the corresponding gaps agree. This partitions the selected
pairs into maximal strings. On stepping along such a string
the shift and the elapsed-time difference stay unchanged.
Moreover if $mH=hP$ and $g_i=g_j$, then
$$
 c_{j+1}-c_{i+1}-(c_j-c_i)=
          2^{t_i}3^{-j-1}(2^m-3^h)
$$
vanishes modulo $D_b$. Thus $B_{ij}$ is constant through
the whole stretch of matching words. Its size forces the
stated bound on b by the size of $D_b$.

If there were unboundedly many strings, take one pair per
string with all its B levels. The two interior pairs in §3
have matching intervening words. Every pair between them on
that diagonal therefore has the same B and belongs to the
same string, a contradiction. This proves both estimates.

## 5. Actual primitive cycles

For a proper aligned pair on an actual cycle,
$$
                B_{ij}=\gcd(D_b,|x_j-x_i|).                      \tag{6}
$$
Indeed $2^m\equiv3^h$ modulo $D_b$ and three is invertible
there. The difference is nonzero by primitivity. In a
string (2), writing $v=t_{i+L}-t_i$, we have
$$
  2^v(x_{j+L}-x_{i+L})=3^L(x_j-x_i).
$$
In particular the absolute state difference is at least
$2^v B_{ij}$ at the **start** of the string, and at least
$3^L B_{ij}$ at the end, by coprimality. A long string
requires exponentially large states.

In fact the reduced intercept has no large gcd on a sequence of
proper arcs with
$$
                 \log \operatorname{ht}(x_j/x_i)=o(H),           \tag{7}
$$
where ht is the maximum of numerator and denominator in
lowest terms. To see the precise qualification, put
$z=\gcd(x_i,x_j)$. We claim
$$
           \log\gcd(D,M_{ij}/z)=o(H) \quad\text{under (7).}       \tag{8}
$$
Both states are units at two and three. Apply §2 to
$Y=2^m3^{-h}(x_j/z)/(x_i/z)$ if the left side has positive
linear size. The common divisor used is prime to the two
reduced coefficients since they are coprime. The equality
of the coefficients is impossible. This proves (8).
For the unreduced intercept one must also charge
$\log\gcd(D,z)$.

In particular in **any** family of primitive positive cycles
with $\max_i\log x_i=o(H)$, we obtain uniformly on all proper
arcs
$$
                       \log A_{ij}=o(H).
$$
Use a cyclic rotation if necessary. The same small-height
conclusion for an individual pair only needs its two states
to have sublinear log size. For arbitrary cycles the bound
on the number of exceptional pairs in §1 also covers the
other orientation since $c_H$ is zero modulo D on an integral
cycle and $2^P/3^H$ is one there. The two orientations have
the same A and B.

These are restrictions on divisors of **proper** arcs.
All are compatible with $M_{0H}=Dx_0$ as required for
ordinary closure. There is no argument here that this full
divisibility makes many partial sums vanish modulo large
divisors of D.

## 6. Formal scope

[Contacts.lean](Contacts.lean) checks (4) in both orders in
an arbitrary commutative ring with a specified inverse of
$2^{t_i}$, the ordering test for the triple, and recovery of a
word from the length, time and intercept. Its inputs x and y
in the comparison are $3^i c_i$ and $3^j c_j$. Each list
letter n represents a gap $n+1$. The selection and asymptotic
number theory are outside the formalization.
