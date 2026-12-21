# Arbitrary order of a bounded dictionary is impossible

**PROPOSED written theorem.** This uses a different argument
from the cycle estimate. It allows arbitrary reuse of words at
distant positions, with no bound on the number of changes of
pattern. The input is the rational $S$-adic Subspace Theorem
[Evertse, Thm. 9.2, p. 152][ST] with places $\infty,2,3$.
The constants are ineffective.

## Statement

Fix $b,C\ge1$. There is an integer $D$ such that, for every
integer $h\ge D$ and every positive shortcut launch
$x\le 2^{Ch}$, the following is impossible.

* The initial parity word is a concatenation of $D$ blocks
  taken in **any order** from at most $b$ different words of
  lengths in $[h,Ch]$.
* All the states through the end of this concatenation are
  distinct.

The dictionary can change completely with $h$. In particular on
any escaping orbit, for each fixed $b$, the number of distinct
length-$h$ words **among the first $D$ disjoint length-$h$
blocks** is greater than $b$ for all sufficiently large $h$.
One consequence is that **an automatic parity sequence of a
positive integer must be ultimately periodic, and the orbit
itself must enter a cycle**. For a base-$k$ automaton reading
digits from the most significant end, take $h=k^s$. A block of
indices $jh,\ldots,(j+1)h-1$ with $j>0$ is determined by the
state after reading $j$, followed by all $s$-digit suffixes.
Allow one extra word for $j=0$. This contradicts the theorem
if the orbit never repeats. A repeated state gives eventual
periodicity. Conversely a periodic tail can be generated with
finitely many states by tracking residues and a finite prefix.

## 1. Organizing a hypothetical family

Otherwise take counterexamples with $h$ and the number of blocks
both tending to infinity. Pad the dictionary by duplicating
entries if necessary. Pass to a subsequence on which the first
$j$ labels stabilize for each fixed $j$. Write the limiting
labels as $a_0,a_1,\ldots$. Here and below eventual assertions
about fixed prefixes are simultaneous for each finite list.

For a dictionary entry $u$, write its length as $n_u$, its odd
count as $q_u$ and its affine rule as
$(3^{q_u}v+C_u)/2^{n_u}$. Define rational sequences
$$
    z_u=2^{n_u}3^{-q_u},\qquad A_u=C_u3^{-q_u},\qquad
    \lambda_u=\lim n_u/h\in[1,C]
$$
after another subsequence. Indexing actual states at block
boundaries by $x_j$, the inverse rule gives
$$
   x_0+\sum_{j<m} Z_j A_{a_j}= Z_m x_m,\qquad
   Z_j=\prod_{i<j}z_{a_i}.                                      \tag{1}
$$
Every $x_m$ is integral. Each $A_u$ has denominator a power of
three and magnitude at most $2^{O(h)}$ by the affine rule. The
same assertions hold for $x_0$.

We work with sequences up to eventual equality. Thin once by a
countable diagonal argument so each polynomial over $\mathbb Q$
in the $z_u,A_u,x_0$ either vanishes eventually or is eventually
nonzero. For example decide one polynomial at a time on an
infinite subsequence and take a diagonal. This makes the
generated ring a domain and justifies passing to its field of
fractions. Every fixed nonzero rational expression has numerator
and denominator of size at most $2^{O(h)}$.

## 2. The grading

Let $R=\mathbb Q[z_u:u\le b]$ in this domain and $K$ be its
fraction field. Give $z_u$ weight $\lambda_u$. Every monomial
$z$ of weight $w$ is a $\{2,3\}$-unit with
$v_2(z)=wh+o(h)$. The grading by real weights is well defined
on $R$. In fact every nonzero homogeneous sum of weight $w$
still has $v_2=wh+o(h)$.

To prove this, choose a $\mathbb Q$-basis of monomials of
weight $w$ and retain just the terms with nonzero coefficients
in the sum. If the valuation exceeds $(w+\eta)h$ infinitely
often for some $\eta>0$, apply the Subspace Theorem to these
monomials. Use coordinates everywhere except at 2, replacing
one by this sum. The product of the local evaluations is
$\le2^{-\eta h+o(h)}$, since the coordinate products for
the units are one. Multiplying the whole vector by a power
of three clears denominators with no change to this product.
The sup norm is $\le2^{O(h)}$, so a fixed positive exponent in
the theorem applies. Some fixed rational dependence holds
infinitely often, contrary to our diagonal choice and basis.
For just one term the assertion is immediate. The reverse
valuation bound follows by the triangle inequality. Distinct
weights cannot cancel by the lowest valuation. This proves
the grading, including when there are relations within a weight.

Work also with formal sums of homogeneous terms with finitely
many terms below each bounded weight. Products are well defined
and nonzero series multiply to a nonzero series, by their first
nonzero terms and the domain property.

## 3. Expanding the coefficients over the unit field

Choose a $K$-basis $B_1,\ldots,B_e$ from $x_0,A_1,\ldots,A_b$
for their span. Clear denominators to obtain $0\ne Q\in R$ and
polynomial row vectors $P_*,P_u\in R^e$ such that
$$
           Qx_0=P_*\cdot B,\qquad QA_u=P_u\cdot B.
$$
By a constant multiplier take all these polynomials with
integer coefficients in the generators. Define the formal vector
$$
                G=P_*+\sum_{j\ge0}Z_j P_{a_j}.
$$
We claim $G=0$. This is the step that uses the whole dictionary
instead of separately approximating each occurrence.

Suppose some component is nonzero, and call its first weight $w$.
Let $G_m$ denote the truncation after $m$ blocks. For all large
fixed $m$ this component of $G_m$ starts at $w$. By (1),
$$
                 G_m\cdot B= Q Z_m x_m,\qquad
                 v_2(G_m\cdot B)\ge mh.                         \tag{2}
$$
Let $W$ bound the weights in $G_m$. For $L\ge0$ let $R_{\le L}$
be the homogeneous part through weight $L$, of dimension $H(L)$.
It is spanned by monomials and $H(L)\le(1+\lfloor L\rfloor)^b$.
Choose $L$ with $H(L+W)\le2H(L)$, possible by iterating if it
failed. Fix homogeneous monomial bases compatible with weight.

Apply the Subspace Theorem to the vector of all
$$
             B_i z,\qquad 1\le i\le e,\quad
             z\text{ in the basis through }L+W.
$$
These sequences are $\mathbb Q$-independent by choice of $B$
and the monomial basis. The product of coordinate evaluations
at the three places is at most $2^{c h e H(L+W)}$ for an
absolute-in-the-family constant $c$ independent of $m,L$.
Indeed each monomial contributes product one, and the $B_i$
have log heights $O(h)$.

For every basis monomial $t$ through weight $L$ take the linear
form expressing $t G_m\cdot B$. In the chosen component the
first homogeneous parts $t(G_m)_{w}$ are independent within
each weight by injectivity of multiplication. Thus at 2 we can
replace $H(L)$ coordinate forms, choosing pivots in that
component at weights $\mathrm{wt}(t)+w$. More explicitly, for
each weight of $t$ choose a nonsingular square minor of the
first parts. The combined pivot matrix is block triangular
because no lower part occurs in the chosen component. Keep
the other coordinate forms. This is a fixed rational invertible
system. At infinity and 3 retain all coordinates.

The replaced evaluations have valuation at least
$(\mathrm{wt}(t)+m)h+o(h)$ by (2). Each old pivot valuation
is at most $(\mathrm{wt}(t)+w+c')h+o(h)$ for a fixed $c'$
bounding $v_2(B_i)/h$. Thus the base-two log product is at most
$$
       \big(2ce-m+w+c'+o(1)\big)H(L)h .
$$
Take $m$ sufficiently large **before** choosing $L$. The result
is exponentially small in $h$. The vector can again be cleared
by a common power of three and then has norm $2^{O_{m,L}(h)}$
or less. The theorem gives a fixed rational dependence infinitely
often, impossible. Dimension one also follows by the product
formula, or enlarge $L$ if needed. This proves $G=0$.

## 4. Actual equality of two states

Let $s$ be a positive integer greater than every weight in
$P_*,P_1,\ldots,P_b$. Write $l_m=\mathrm{wt}(Z_m)$. Since
$G=0$, the terms of $G_m$ of weights below $l_m$ vanish
identically in the sequence ring. For $m>s$, only summands from
the last $s$ labels can reach $l_m$. Dividing the remaining
terms by $Z_m$ gives the exact identity
$$
 Q x_m =
 \sum_{j=m-s}^{m-1}\frac{1}{z_{a_j}\cdots z_{a_{m-1}}}
   \sum_{v\ge l_m-l_j} (P_{a_j})_v\cdot B,                       \tag{3}
$$
where the subscript $v$ denotes homogeneous part. The right
side depends only on the last $s$ labels. In particular two
different fixed indices $m>s$ with equal suffixes exist by
pigeonhole. Equation (3) makes their states equal for every
sufficiently late member of our subsequence, since $Q\ne0$.
These are distinct dates within the finite paths. This
contradicts the initial assumption.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
