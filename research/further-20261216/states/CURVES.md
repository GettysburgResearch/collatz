# Separation of products of three or more states

**PC9, PROPOSED, written theorem.** Assume rational abc as in [PC1](INCIDENCES.md) and the bounded-degree Vojta statement specified in [the moving-parameter lemma](MOVING.md). Use the simple positive odd path and linear clock bound of PC1, and fix $L\ge2$.

## Conclusion

The distance theorem [PC8](WINDOWS.md) holds for **every** $k\ge2$ and **every** pair of weighted windows each having at least three selected states and span at most $L$. There is no need for two distinct coefficients in a window. The nonzero coefficients can be arbitrary, and the two numbers of selected states may differ. Any pair failing the lower bound satisfies all the necessary conditions listed in PC8. No converse is asserted.

In particular, delete $o_{C,L}(N)$ starts. For each $3\le m\le L+1$, put
$$
                          P_{i,m}=\prod_{t=0}^{m-1}x_{i+t}.
$$
For every two different remaining pairs $(i,m),(j,n)$,
$$
          \boxed{\quad
            \log\operatorname{sf}(P_{i,m}P_{j,n})
               \ge \eta\,\max(\log x_i,\log x_j)
                   \quad}                                         \tag{1}
$$
with $\eta>0$ depending only on $C,L$. Here $\operatorname{sf}$ is the squarefree representative modulo squares, so a prime enters the log exactly when the parity of the two product valuations differs. The starts may be neighbors. The products may overlap. No individual clock bound is required.

For a fixed $m\ge3$ the same assertion holds for a positive fraction of disjoint $m$-tuples drawn from **any** positive-density marking, by the fixed-pattern extraction in PC8. The constants then also depend on the marking density. These conclusions address local products, without giving a contradictory upper bound on their number along a hypothetical exceptional orbit.

## 1. The moving equation

Use the same deletions and notation as PC8 §§1–2. If the separation fails with normalized distance tending to zero, pass to a subsequence with first and second window sizes $m\ge n\ge3$ fixed, interchanging sides if needed. Write $X,Y$ for the starts and $H=\max(\log X,\log Y)$. The prime transfer of PC8 §2 applies even with only one coefficient value. It gives
$$
          F(X)=\lambda G(Y),\qquad
          \log X,\log Y\gg_L H,\qquad h(\lambda)=o(H),           \tag{2}
$$
where $F,G$ are the monic products of **all** the selected transport forms on their respective sides, of degrees $m,n$. Here $\lambda>0$. The roots of each polynomial are zero and distinct negative rationals of height $o(H)$ with pairwise distinct 3-adic absolute values. In particular the two lists of roots and $\lambda$ form a parameter point $\theta$ of height $o(H)$, using one affine chart in projective space.

Apply the [moving-parameter lemma](MOVING.md) to these parameters and the integral coordinates $[X:Y:1]$. On its minimal closed locus $W$ the generic fiber has dimension at most one by (2). Therefore it is a curve and over the algebraic closure of the parameter function field at least one of its normalized components satisfies
$$
                              2g-2+b\le0,                       \tag{3}
$$
where $b$ counts points at infinity. Its components are among those of
$$
                         F(T)=\lambda G(Z),                     \tag{4}
$$
now interpreted over that algebraically closed field $K$ of characteristic zero. There is no component entirely at infinity since the original locus meets the affine chart densely.

## 2. Properties of the two generic polynomials

We give the arguments for $F$. The same statements hold for $G$.

* The roots are distinct. Sums over any two disjoint nonempty subsets of the roots differ. On the observed lists this follows from the unique nonzero term of largest 3-adic absolute value in each difference. These are finitely many polynomial nonvanishing conditions on the parameters, hence true generically.
* The $m-1$ critical points are simple. This holds at each observed polynomial by interlacing of the real roots and their derivative roots, so it too holds generically.
* There is at least one critical value with exactly one critical point above it. We verify this assertion first on the observed polynomials.

Order the rational roots $r_1,\ldots,r_m$ with
$0=|r_1|_3<|r_2|_3<\cdots<|r_m|_3$. On putting $T=r_2 u$ and dividing by a constant we get
$$
  \frac{F(r_2u)}{r_2^2\prod_{j\ge3}(-r_j)}
                = u(u-1)\prod_{j\ge3}(1-r_2 u/r_j).
$$
This polynomial over $\mathbb Z_3$ reduces to $u(u-1)$. Its derivative reduces to $2u-1$, so [Hensel lifting](https://stacks.math.columbia.edu/tag/04GM) gives one critical point in the unit ball. It is unique even over the algebraic closure. After dividing the derivative by the lifted monic linear factor, the quotient reduces to the nonzero constant 2. At that critical point the displayed polynomial has 3-adic absolute value one.

At any other critical point $z$ of $F$ we have $|z|_3>|r_2|_3$. If $|z-r_j|_3<|z|_3$ for some $j$, then $1/(z-r_j)$ strictly dominates all other terms of $F'(z)/F(z)$, impossible. The critical points are not roots. Thus $|z-r_j|_3=\max(|z|_3,|r_j|_3)$ for every $j$, and
$$
                 |F(z)|_3>|r_2|_3^2\prod_{j\ge3}|r_j|_3 .
$$
The critical value found in the smaller ball is isolated.

The last property passes to the generic polynomial. The monic polynomial whose roots are the critical values, counted with multiplicity, has coefficients polynomial in those of $F$ over $\mathbb Q$, by symmetry in the derivative roots. The condition of having **no** simple root is closed. In the space of ordered root lists it is a finite union of equality patterns with no singleton blocks, and the coefficient map from that space is finite, hence closed. This proves all three generic properties.

## 3. Why the group is the full symmetric group

For $v$ transcendental over $K$, let the Galois group of $F(T)-v$ over $K(v)$ act on its $m$ roots. It is transitive because $F(T)-v$ is irreducible, being linear in $v$ with constant leading coefficient in that variable and primitive as a polynomial in $T$.

There is no invariant partition into blocks of size strictly between 1 and $m$. Suppose there is one, choose a root $a$, and let $s$ be the sum in its block. The stabilizer of $a$ fixes $s$, so $s\in K(a)$. Every root is integral over $K[a]$, hence $s=P(a)$ for a polynomial $P$ over $K$. By transitivity the same $P$ gives the block sum at every root. It has degree at most one. Indeed with $v=u^{-m}$ the roots have Laurent expansions starting with $\zeta u^{-1}$ for the distinct $m$th roots of unity $\zeta$, by simple-root lifting after multiplication by $u^m$ and substituting $T=w/u$. A sum has pole order at most one. If $P$ is linear nonconstant, two roots in the same block must agree. If it is constant, specialize at $v=0$ by the simple-root expansions there. The blocks specialize to disjoint subsets of the distinct roots of $F$ with equal sums, again impossible. These formal expansions can be used by embedding the splitting field into the corresponding Laurent series field, where all the roots exist.

The group also contains one transposition. At the isolated critical value $v_0$ of §2 there is one double root $a_0$ and all other roots are simple. With $v=v_0+u^2$ the simple roots are series in $u^2$. The remaining roots are $a_0+uw$ with the two series for $w$ coming from the distinct nonzero roots of $(F''(a_0)/2)w^2=1$ by simple-root lifting. The substitution $u\mapsto-u$ induces the required transposition.

The graph on the roots given by all conjugates of that transposition has an invariant partition into connected components. There is an edge, so transitivity and absence of nontrivial blocks make it connected. Its edge transpositions generate the full symmetric group $S_m$.

## 4. Components and points at infinity

Substitute $v=\lambda G(Z)$. The extension $K(Z)/K(v)$ has degree $n$. The Galois group on the roots after this base change is a subgroup of $S_m$ of index at most $n$. This follows from the degree formula for the compositum with the splitting field. An intransitive subgroup stabilizes a nonempty proper subset of size $j$, so its index is at least $\binom mj\ge m$.

Consequently (4) is irreducible for $m>n$. For $m=n$ it is either irreducible or the subgroup must be an entire point stabilizer, since a subset stabilizer of index $m$ fixes a singleton or its complement. In the latter case there are exactly two irreducible factors in $K(Z)[T]$, of degrees one and $m-1$. A linear root is integral over $K[Z]$, hence polynomial in $Z$ and by equal degrees affine. We have the polynomial identity
$$
                      F(aZ+b_0)=\lambda G(Z),\qquad a\ne0 .       \tag{5}
$$
Since the equation is monic in $T$, these irreducibility and factorization assertions apply to the affine curve as well.

For $m=n$ the highest homogeneous part $T^m-\lambda Z^m$ has $m$ different linear factors. These give $m$ distinct smooth points at infinity. Each component has as many such points as its degree. Thus (3) requires (5), and the selected component must be the line except possibly for the degree-two residual component when $m=n=3$.

## 5. Excluding unequal degrees

Suppose $m>n\ge3$. For a finite value $v$ write $f_v$ for the number of critical points of $F$ above it and $g_v$ for the analogous number for $\lambda G$. Then
$$
     \sum_v f_v=m-1,\qquad \sum_v g_v=n-1,\qquad
     f_v\le\lfloor m/2\rfloor,\qquad g_v\le\lfloor n/2\rfloor.
$$
If $m$ is even then $f_v<m/2$. Otherwise $F-v$ would be a square $U^2$ of degree $m$ and $v\ne0$. The two factors $U\pm\sqrt{-v}$ of $F$ would have degree $m/2\ge2$ and equal root sums, violating §2. The same strict bound holds for even $n$ after rescaling.

On the normalization of the irreducible curve take the degree $mn$ map to the common value $v$. At a finite fiber all ramification indices in each polynomial are one or two. A critical point of just one side paired with an unramified point on the other contributes one. Two critical points paired together give two branches each contributing one. This follows from the local equations $u^2=w$ and $u^2=w^2$ after absorbing units in local parameters. Thus total finite ramification is
$$
          n(m-1)+m(n-1)-2\sum_v f_v g_v .
$$
At infinity the contribution is $mn-b$ since $b$ counts all distinct poles of $v$. [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B) gives
$$
               2g-2+b=mn-m-n-2\sum_v f_v g_v .                  \tag{6}
$$

If $m$ is even, the right side of (6) is at least $n-2>0$ by the strict bound on $f_v$. Even $n$ works symmetrically. If both are odd, $m\ge5$. At most one value can have $f_v=(m-1)/2$, since there is a value with $f_v=1$ by §2. There are at least two values with $g_v>0$ by its upper bound and sum. Thus $2\sum_v f_vg_v<(m-1)(n-1)$, and the difference is an even integer. This again makes (6) positive, contradicting (3).

## 6. Specializing the affine identity

In (5) the coefficients $a,b_0$ belong to the parameter function field itself. Indeed the generic roots of $G$ and $F$ are among the named parameters, and two distinct roots and their images determine the affine map. After avoiding a proper closed set the identity specializes to the observed polynomials. If the selected component is the line, then the observed points satisfy $X=aY+b_0$ eventually, since the line equation holds on the generic fiber and the coefficients descend to the parameter field. In this case the slope is positive. A negative slope mapping the two sets of nonpositive roots bijectively would send $Y>0$ to a negative number.

In the remaining possibility $m=n=3$, the leading term in (5) gives $a^3=\lambda>0$, so here too $a>0$. Both root sets have largest element zero, hence $b_0=0$. Since $F$ is strictly increasing on positive reals, (2) and (5) imply $X=aY$ even in this residual case.

We therefore have the affine matching of starts and root sets used in PC8 §5. That argument gives the identical relative indices, clocks, proportionality of the selected states and equality of corresponding coefficients. It used only prime transfer and the affine identity. This proves the asserted separation and (1).

**Boundary of this argument.** For two states the conic in (4) can itself have just two points at infinity. For individual states it is a line. Neither geometry gives the positive log canonical degree needed in the moving-parameter lemma.
