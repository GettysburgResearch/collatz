# No escape can have bounded periodic complexity on arbitrarily late octaves

**Explore · PROPOSED, unconditional using the classical Subspace
Theorem.** This is the qualitative last step of
[PrimePositions](PrimePositions.md). It removes the need there
for the stronger quantitative arguments of [Rows](reciprocity/Rows.md)
and their earlier dependencies. The signed endpoint expansion
is related to [PR 268, Pieces][pieces]. The argument below gives
all the details needed here.

Use $X_n=T^n(x)$ on one positive ordinary shortcut orbit, with
$T(2u)=u$, $T(2u+1)=3u+2$. Suppose $X_n\to\infty$.

**O.** For any fixed $K$ and all sufficiently large $A$, the
parities on $[A,2A)$ cannot be partitioned into at most $K$
consecutive pieces each of period at most $K$.

Assume otherwise along an infinite sequence of $A$. Split off
the remainders of incomplete periods as individual letters.
There are still boundedly many pieces, each a whole number of
copies of a bounded word. A word of length $d>0$ with $k$
odd letters acts by an affine map with multiplier
$\lambda=3^k2^{-d}\ne1$. Write $c$ for its rational fixed
point. The map of $h$ copies sends $Z$ to
$\lambda^h Z+(1-\lambda^h)c$. The possible $c$ form a fixed
finite set.

Let $q_t$ count the odd letters from date $A$ through date
$A+t-1$, and $Q=q_A$. Put $U_t=2^t3^{Q-q_t}$. For each
piece between cut offsets $t,s$, the formula just given yields
$$
             U_s X_{A+s}-U_t X_{A+t}=(U_s-U_t)c .
$$
Consequently
$$
        2^A X_{2A}=3^Q X_A+\sum_i C_i\,2^{t_i}3^{Q-q_{t_i}},     \tag{1}
$$
where $t_i$ are cut offsets, including possible endpoints,
and the $C_i$ come from a fixed finite rational set.

For every cut the corresponding term on the right is
$o(3^Q X_A)$. Indeed on one piece
$$
          X_{A+s}/X_{A+t}
              =\lambda^h \frac{1-c/X_{A+t}}{1-c/X_{A+s}}
              =(1+o(1))\lambda^h .
$$
This is uniform by escape and finiteness of the centers. Multiply
over the bounded number of preceding pieces to get
$X_{A+t}=(1+o(1))3^{q_t}2^{-t}X_A$, proving the assertion.

Take a subsequence with fixed number, order and coefficients of
the terms. For each gap between successive offsets pass further
so it is fixed or tends to infinity. Combine all consecutive
terms at bounded mutual distances into one at the earliest
offset, since the odd counts in the intervening fixed lengths
can also be fixed on a subsequence. Drop zero sums. This preserves
the asserted smallness. Clear fixed denominators by multiplying
(1) by one integer $B>0$. Denote the resulting nonzero integer
terms on the right by $z_0=B3^Q X_A,z_1,\ldots,z_m$.
If $m=0$, then $2^A\mid BX_A$, impossible since
$X_A\le(x+1)(3/2)^A$. Otherwise use the following system
of $m+1$ independent forms at each place.

* At infinity and at three use all coordinate forms.
* At two use $\sum_i z_i$ in place of $z_0$, leaving the
  others unchanged.

The product of the absolute values of these forms over the three
places is
$$
                      \ll X_A 2^{-A}\ll_x (3/4)^A .
$$
Indeed the terms $i>0$ are powers of two and three times fixed
integers, and the sum is divisible by $2^A$. The maximum
coordinate is at most $\exp(O(A))$. Thus
[Schlickewei's Subspace Theorem, as in Evertse Theorem 1.1][st]
applies with a fixed positive saving in the height. If primitive
coordinates are required, divide by the gcd: its absolute values
over these places have product at least one, so the left side
does not increase, and the allowed inverse height increases.

On a subsequence we get a fixed nonzero rational linear relation
among the $z_i$. Divide by $z_0$ and use the smallness proved
above. The coefficient of $z_0$ must vanish. But among the
remaining nonzero terms of the relation the smallest two-adic
valuation is unique for large $A$, since the offsets separate
and all coefficients are fixed. This is impossible and proves O.

The result is a fixed-complexity exclusion for a fixed launch.
It does not bound the number of pieces required when their
periods grow, and does not imply descent of any general start.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1
[pieces]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Pieces.md
