# A finite arithmetic bound for cutting and reusing parity words

**PROPOSED.** Consider the positive shortcut $T(2u)=u,\ T(2u+1)=3u+2$. This note gives a necessary condition for **one** trajectory to stay high. It allows repeated blocks of unequal lengths, changing odd densities, variable finite dictionaries and signed arithmetic rewrites of the blocks. All logarithms below have base two, $\gamma=\log 3$.

## 1. The result

For a binary word W of length l with q ones at positions $0\le i_1<\cdots<i_q<l$ put
$$
      D(W)=\sum_{j=1}^q 2^{i_j}3^{q-j}.
$$
For a nonzero rational a whose denominator has only primes 2 and 3 put
$$
      c(a)=\log |a|-v_2(a)-\gamma v_3(a).
$$
This is the logarithm of the absolute numerator with **all** powers of 2 and 3 removed. Set $c(0)=0$.

Fix $\eta>0$ and positive constants C and K. Let $x>0$ be an integer with $\log x\le CN$, write $y=T^N x$, and suppose
$$
                  T^t x\ge 2^{\eta N}\qquad(0\le t\le N).
$$
Cut its N-bit parity word into at most K nonempty blocks in any manner. Take the set $\mathcal D$ of distinct blocks in that cut. As $N\to\infty$, uniformly over these choices,
$$
 \boxed{\displaystyle
 N+v_2(y)+\gamma v_3(x)
       \ \le\ \log x+\sum_{W\in\mathcal D}c(D(W))+o(N).}             \tag{1}
$$
One can use the **smaller** of $c(D(W))$ and $c(D(W)+2^l-3^q)$ separately for each W, or use the stronger arithmetic version in §2. Identical absolute numerators after stripping need only be paid for once, even across different blocks. For the shifted convention applied to the entire path there is also (1) with $x,y$ replaced by $x+1,y+1$ and offsets $D(W)+2^l-3^q$. The threshold is ineffective.

For example, suppose a launch of bit length n stays at or above its launch for $N=4n$ steps. Divide the string into any fixed K consecutive equal-sized blocks, up to one bit in size. At least
$$
                  (3/(4\gamma)-o(1))K
$$
distinct blocks are necessary, since $D(W)\le 3^l-2^l$. More strongly, if the odd fractions of all the blocks approach $1/\gamma$ and the deviations of the odd count from this slope on their prefixes are $o(n)$, the bound is $(3/4-o(1))K$ by the defining sum for D. No minimum number of repeats is assumed. For just four blocks in the second case, any two distinct block values are inadequate, regardless of the order or where the repetitions occur.

The application to [the balanced sum](../signed/BRIDGE.md) is indirect. A counterexample has an infinite forward segment staying high, starting at its minimum, and all its high finite pieces must pay (1). This does not force a saving for an arbitrary trajectory. In particular even a constant number of unrelated blocks can have total cost greater than N. No growing-K estimate, absence of escapes or lower bound at the full balanced constant follows from this argument. For an explicit count of exceptional ranges of scales see [Escape](ESCAPE.md). For a result on the actual congruence-selected ensemble see [Sites](SITES.md).

### Relation to prior work

[Lyapunov Weaver, rStation 173/v1](https://rstation.ai/problems/collatz/papers/173), especially §§5–8, uses a field of varying units, an adapted basis, many shifted rational forms and the Subspace Theorem to exclude bounded local factor complexity on sufficiently long windows. That result already gives superlinear factor complexity for aperiodic rational orbits. The point here is a different, **finite ratio** statement. One can charge just the prime-to-six part of each distinct amplitude, with coefficient **one**. A change of basis over the field of varying units can introduce a denominator of the same exponential scale as the proposed saving. We order the entire finite list of shifted coordinates by real size before choosing a rational basis, so all required binary replacements survive. Section 4 gives an explicit linear dependence for the factor-count window. None of the earlier asymptotic estimates on Collatz distributions is needed.

## 2. Arithmetic form and reduction

Let $S=\{\infty,2,3\}$. An S-unit is $\pm 2^a3^b$ with integral exponents. An S-integer is a rational with denominator supported on 2 and 3. The height H of a reduced rational is the maximum of its absolute numerator and positive denominator.

Suppose $X,Y_1,\ldots,Y_m$ are nonzero S-integers of log height $O(N)$ and
$$
     Z=X+\sum_{j=1}^k U_jY_{a_j}\ne0,\qquad
              |U_jY_{a_j}|\le 2^{-\delta N}|X|                    \tag{2}
$$
where the $U_j$ are S-units of log height $O(N)$, $1\le a_j\le m$, and $\delta>0$. Counts k and m are bounded. All data may vary with N. We prove
$$
               v_2 Z\le v_2 X+c(X)+\sum_i c(Y_i)+o(N).             \tag{3}
$$
The error is uniform for fixed parameter bounds. A version with 3 in place of 2 uses $\gamma v_3$ in place of $v_2$. In particular one need not assume independence of the $Y_i$ or distinctness of the units.

Apply (2) with $X=x$ and $Z=2^N3^{-Q_N}y$, where $Q_s$ counts odd departures before s. The term at a block W beginning at time a is
$$
        2^a3^{-Q_a-q}D(W)
         = \frac13\sum_{a\le s<a+l,\ T^s x\ {\rm odd}}
                                  2^s3^{-Q_s}.
$$
Each nominal inverse multiplier $2^s3^{-Q_s}$ for $s\le N$ is at most
$$
             x\,2^{-\eta N}\exp(N 2^{-\eta N}/3)
$$
by the exact product of $1+1/(3T^i x)$ over odd steps. Thus we can replace D on any block by $D+2^l-3^q$ by adding two signed boundary terms with amplitude 1 and the two endpoint multipliers. Either choice satisfies (2) for any fixed $\delta<\eta$ at large N. When shifting the whole path by 1, the odd step in the new coordinate is multiplication by $3/2$ and the even step is $(u+1)/2$, giving exactly the stated offsets. Absorb the 2 and 3 parts and signs in the units and ignore zero terms. Formula (3) proves (1) in all these versions.

For an example of a more general cut, a block changed at one bit can be split at the edit. Reuse its identical subwords with any new prefix multipliers and charge the isolated bit zero. Boundedly many edited copies present no difficulty. More generally any sparse expression (2) for the total correction is allowed, even if its partition has no dynamical interpretation. The real size requirement on the **individual** terms is essential. Using large cancelling copies of the launch itself to encode the unknown endpoint would violate it.

## 3. The arithmetic inputs and the field

We use the finite-rank nondegenerate unit equation theorem of [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604), and the rational S-integer form of the [Subspace Theorem](https://arxiv.org/abs/0907.2098) as in Weaver §2. In dimension $d\ge2$, choose d independent fixed rational forms separately at each place of S. For nonzero S-integer vectors z satisfying
$$
      \prod_{v\in S}\prod_{a=1}^d |L_{a,v}(z)|_v
                          \le H_{\rm pr}(z)^{-\epsilon}
$$
with fixed $\epsilon>0$, the vectors belong to finitely many proper rational linear subspaces. Here $H_{\rm pr}$ is the product over all places of the maximum coordinate norm. The finite norms have $|p|_p=1/p$.

Assume (3) fails by a fixed positive multiple of N on a sequence with N tending to infinity. Fix the numbers of terms and all index choices and signs of the $U_j$ on a subsequence. Use the list of coordinates
$$
                A=(X,Y_1,\ldots,Y_m,Z).
$$
For each place of S put $w_{iv}=\lim N^{-1}\log |A_i|_v$, passing to a subsequence. The log heights are $O(N)$ by construction. Use the finitely generated multiplicative group generated by the positive parts of the units in (2), including $2^N$ in the generators, modulo constant positive S-units. Here positive part means absolute value. As in Weaver §5, stabilize tests of equality of any multiplicative word to any constant unit, and of vanishing of every fixed rational linear combination of monomial multiples of the coordinates. For each of these countably many tests keep a subsequence on which the answer is eventually constant, then take a diagonal. Take limits of all normalized place weights of generators as well. All finite tests so stabilized persist on subsequent subsequences.

The quotient group is torsion-free by uniqueness of a positive root. It is free of finite rank $h\ge1$. Choose actual lifts of a basis. We write $z^e$ for the associated unit sequence with exponent vector $e\in\mathbb Z^h$. A nonzero member of $R=\mathbb Q[z_1^{\pm1},\ldots,z_h^{\pm1}]$ evaluates eventually to a nonzero rational. Indeed a minimal vanishing subsum on an infinite restriction would by the unit equation theorem make a ratio of distinct monomials constant on a further restriction. This contradicts stabilization. Thus the field $F=\operatorname{Frac}(R)$ acts by evaluation modulo eventual equality. We use the F-vector space spanned by A. Independence over F here and independence over $\mathbb Q$ of finite lists of shifted coordinates both persist on further subsequences by stabilization.

Put $g_v(e)=\lim N^{-1}\log |z^e|_v$. These are additive and $\sum_v g_v(e)=0$. Write
$$
             d_v(P)=\max_{e\in\operatorname{supp}P}g_v(e)
$$
for a nonzero Laurent polynomial. Use $-\infty$ for the zero polynomial. This is an algebraic degree with $d_v(PQ)=d_v(P)+d_v(Q)$ by taking leading parts in the domain R.

### Choosing the rational basis by real size

First, for any fixed nonzero Laurent polynomial P we have
$$
               \lim N^{-1}\log |P|_\infty=d_\infty(P).
$$
This is the argument of Weaver §5. If the normalized log were smaller by a fixed positive amount infinitely often, take the S-unit vector of the distinct monomials in P. Replace one maximizing coordinate at infinity by the fixed sum P. The original product of place norms is one. The replacement saves an exponential factor while projective height is at most exponential. With at least two terms the Subspace Theorem gives a rational relation on a further infinite restriction, which was excluded above. A monomial needs no argument.

Each $U_j$ is a fixed rational constant times a monomial $z^{b_j}$. Fix a large L and write $E=[0,L]^h\cap\mathbb Z^h$ and $I=\{s\in E:s+b_j\in E\ \forall j\}$. The ratio $|I|/|E|$ tends to one. Consider the finite list of sequences
$$
            z^s X,\quad z^sY_i\qquad(s\in E,\ 1\le i\le m).
$$
Order the list by **increasing** limiting normalized log absolute value at infinity. In a tie put **all** shifts of X before the shifts of the other coordinates. Choose a rational basis greedily in this order, regarding equality of sequences as eventual equality. Every discarded item is a fixed rational linear combination of earlier retained ones.

Every shift of X is retained. Otherwise a nonzero rational combination of its shifts, including the discarded one, equals a combination of entries of strictly smaller real weight. The left side is X times a Laurent polynomial whose normalized log absolute value attains the maximum monomial weight by the preceding paragraph. The right side is exponentially smaller.

Use the retained basis as the vector in the Subspace Theorem. Use coordinate forms at infinity and 3. At 2 replace each $z^s X$ for $s\in I$ by the rational form giving $z^s Z$. By (2), every correction term in this form is a constant times an item of strictly smaller real weight and hence a linear combination of earlier basis elements. All replacements together therefore form a triangular change with diagonal 1.

Before the replacements, the log product of norms is at most $|E|(c(X)+\sum_i c(Y_i))$. This is the exact cost of the full list, and discarded S-integers had nonnegative cost. Each replacement saves $v_2 Z-v_2 X$. If (3) fails on our subsequence by at least $\epsilon N$, choose L sufficiently large **and fixed**. Since $c(X)+\sum_i c(Y_i)=O(N)$ the resulting log product is at most $-\epsilon |E|N/2$. The log projective height is $O_L(N)$ and the dimension is at least $|E|\ge2$. The Subspace Theorem now gives a rational dependence on a further infinite subsequence, impossible by the stabilization above. This proves (3). The same proof interchanges the two finite places.

The ordering argument was suggested in developing the finite-sample proof in [Escape](ESCAPE.md). The appendix gives a separate proof through a determinant inequality that applies to arbitrary families of S-integers without the special form (2).

## 4. Reusing unaligned and overlapping intervals

Here is a consequence for ordinary factor counts. Write $p_w(n)$ for the number of distinct length-n contiguous factors of the finite parity word $w$ of length N. Under the size and floor assumptions of §1, for every fixed $\rho>0$ and every $\rho N\le n\le N$,
$$
   \boxed{\displaystyle p_w(n)\ \ge\
     \min\left\{N-n+1,\frac{N+v_2(y)+\gamma v_3(x)-\log x}{\gamma}\right\}
     -o(N).}                                                       \tag{4}
$$
If $p_w(n)<N-n+1$ the second bound holds even without the minimum. For example take $n=\lfloor\log x\rfloor$ and $N=\lfloor Kn\rfloor$ with fixed $K>1$. For any fixed $A>0$, $K>1+\gamma A$ forces $p_w(n)>An$ eventually if all the states are at least $x^\epsilon$ for fixed $\epsilon>0$. This specifies a linear dependence of K on A for these integer launches. The starting threshold for x remains ineffective.

### Cost of copies

Partition the word into a bounded number of intervals of two kinds. A literal interval contributes its length to a total B. A copy interval $[a,b)$ comes with a distance $d$ in $[1,a]$ and satisfies $w_t=w_{t-d}$ for $a\le t<b$. Copies may overlap their sources, and sources may cross any partition boundaries. We claim
$$
       N+v_2(y)+\gamma v_3(x)\ \le\ \log x+\gamma B+o(N).          \tag{5}
$$
In fact each literal can be charged the sum of $c(D)$ over a suitable subdivision into pieces, in place of $\gamma$ times its length.

To prove the uniform estimate, suppose it fails by a fixed positive multiple of N and work on a subsequence. Fix the interval types and let each $d/N$ have a limit. For the distances with positive limit, recursively replace any requested part of that copy by its translation to the left by d and split the translated request at all crossed boundaries. Along each branch the start retreats by at least a fixed positive multiple of N for large N. Depth and branching are bounded on this subsequence. Thus the whole word is a concatenation of boundedly many requested pieces of literals and pieces of copies with $d=o(N)$. Split each literal at **all** endpoints of requests to it, so that common subpieces are paid for only once.

Each remaining copy is periodic with period $d=o(N)$. The following argument works for every requested subinterval, even one shorter than d. Extend the periodic string indefinitely in both directions. In each phase t let $P_t$ be the next d bits and put
$$
            \xi_t=D(P_t)/(2^d-3^{q(P_t)}).
$$
The formal affine maps $f_i(u)=(3^i u+i)/2$, $i=0,1$, carry $\xi_t$ to $\xi_{t+1}$ along this string. Indeed $\xi_t$ is the unique fixed point of the d-step composition, and applying the first map rotates the composition. Each $\xi_t$ has log height $O(d+1)=o(N)$. A requested piece occurring at $[a,b)$ of the final word contributes exactly
$$
       (2^b3^{-Q_b})\,\xi_{\rm end}-(2^a3^{-Q_a})\,\xi_{\rm start}
$$
to the correction in (2). This follows by applying the formal composition to its starting phase value. The two terms separately satisfy the real bound in (2), by the multiplier estimate in §2.

Clear all the endpoint denominators by a single positive integer of log size $o(N)$, multiplying the **whole** identity including X and Z. There are boundedly many endpoint values, so these new amplitudes cost only $o(N)$ in total. Multiplying the bounded list of literal amplitudes increases its cost by at most $o(N)$ as well. Apply (3), then use $D(W)\le 3^{|W|}-2^{|W|}$ on every literal subpiece. This proves (5).

### From copies to the count

Suppose a length-n factor repeats at start s from an earlier start. For any $1\le l\le n$ call an l-factor start new if that l-factor has no earlier occurrence. None in $[s,s+n-l]$ is new. Map new starts $i<s$ to i and those $i>s+n-l$ to $i-(n-l)$. These are distinct, valid length-n starts, and each is new at length n because it contains the corresponding new l-factor at a fixed offset. Thus $p_w(l)\le p_w(n)$.

Choose $l=\lfloor\theta N\rfloor$ with fixed $0<\theta<\rho$. In each residue class modulo l take the disjoint full l-blocks with starts in that class. Treat the end fragments as literals. Use a copy for each full block with an earlier occurrence and a literal otherwise. The number of pieces is bounded for fixed $\theta$. Averaged over the classes the literal length in full blocks is exactly $p_w(l)$, since each new start is used once and charged l. The average uncovered length is $l-1$ since there are $N-l+1$ starts. Some class therefore has $B\le p_w(n)+l-1$. Now (5) gives (4) on taking first a limit in N and then $\theta\downarrow0$. The case with no repeated n-factor is immediate.


[Finite checks](check_surgery.py) test the offset, phase, first-occurrence and averaging identities through word length 11. They do not test the asymptotic inequalities.

## Appendix. An independent determinant inequality

The main results above do not rely on this appendix. Here consider any finite list A of nonzero S-integers of log height $O(N)$, with the same construction of the field F and weights as in §3 using any finite list of S-units of log height $O(N)$. Stabilize the tests and limits there as before.

## A. The determinant inequality

Let $r=\dim_F\langle A\rangle$. Take the maximal minors $D_B$ of the coordinate columns in any reference basis, with B ranging over r-element index sets. Clear denominators and divide out the greatest common Laurent polynomial divisor of the resulting minors. The resulting **primitive** list is unique up to a common unit in R, which is a rational times a monomial. We claim
$$
            \boxed{\displaystyle
      \sum_{v\in S}\min_{B:D_B\ne0}
           \left(\sum_{i\in B} w_{iv}-d_v(D_B)\right)\ \ge\ 0.}   \tag{A1}
$$
Common monomial changes cancel in the sum. Sections C–D prove (A1). Here we give its consequence first.

## B. The consequence for (2)

Specialize back to A from §3. Choose a basis B minimizing $\sum_{i\in B}w_{i\infty}-d_\infty(D_B)$ among bases **excluding Z**. Such bases exist by (2). We can include X in this choice. Indeed if not, write X in B by Cramer's rule, multiplying through by $D_B$. Use the numerical degree equality in §3. Consequently some replacement of a basis index by X has equal or smaller objective, by the triangle inequality in the Cramer identity for X and that equality. Use the resulting basis containing X. Let $B'$ replace X by Z. At the level of the primitive list, with signs from column order,
$$
          D_{B'}=\pm D_B+\sum_j \pm U_j D_{B-X+Y_{a_j}} .          \tag{A2}
$$
Here a repeated column gives zero, and units include their constant rational factors in the Laurent representation. Every nonzero term after the first has real degree at most $d_\infty(D_B)-\delta$, by optimality of B and (2). A monomial $z^e$ of degree $d_\infty(D_B)$ therefore survives unchanged up to sign. In particular $B'$ is a basis and
$$
        d_\infty(D_B)+d_3(D_B)+d_2(D_{B'})\ \ge\
                      \sum_{v\in S}g_v(e)=0.
$$
In (A1) use B at infinity and 3, and $B'$ at 2. The sum of the three coordinate costs must be nonnegative. This says exactly
$$
  -w_{Z,2}\le w_{X,\infty}+w_{X,3}
                  +\sum_{i\in B\setminus\{X\}}\sum_{v\in S} w_{iv}.
$$
Each omitted S-integer has nonnegative sum of place weights. This contradicts the assumed failure of (3).

## C. A finite matrix calculation

We need a statement about a matrix P of polynomials in h variables, whose rows map input indices a to output indices b. We only need matrices obtained by setting the companion variables $u_i=1$ in a multihomogeneous map over
$$
 \widetilde R=\mathbb Q[z_1,u_1,\ldots,z_h,u_h],\qquad
                \deg z_i=\deg u_i=\mathbf e_i .
$$
The modules are finite free with fixed multidegree shifts on their generators and the map preserves multidegree. In degree $(L,\ldots,L)$, the monomials in each type of shift $d=(d_i)$ are indexed by $0\le s_i\le L-d_i$ via $z^s u^{L\mathbf1-d-s}$. Dehomogenization identifies this piece with the corresponding space of ordinary polynomials in z. Write k for the rank of the resulting polynomial matrix P over F. Fix an additive real weight g on exponent vectors and real weights $\alpha_a,\beta_b$ for the input and output types. A term $p_{ab,e}z^e$ adds $p_{ab,e}$ to the entry from $(a,s)$ to $(b,s+e)$ for every allowed shift s of type a. Each input type has the indicated box, containing $[c,L-c]^h$ and contained in $[-c,L+c]^h$ for fixed c. Use integral points throughout. Retain all reached outputs and permit extra zero columns. Call this rational matrix $P_L$. Give indices the weights $\alpha_a+g(s)$ and $\beta_b+g(s)$ respectively.

For a minor, its displacement is the sum of output weights minus the sum of input weights. With $d(P_0)$ denoting the maximum g of a monomial of a scalar polynomial $P_0$, let
$$
  d_*=\max_{\substack{|I|=|J|=k\\ \det P_{I,J}\ne0}}
       \left[d(\det P_{I,J})+\sum_{b\in J}\beta_b-\sum_{a\in I}\alpha_a\right].
$$
Then $P_L$ has rank $kL^h+O(L^{h-1})$ and
$$
  \max_{\text{nonzero minors of size }\operatorname{rank} P_L}
                  \text{displacement}
                    = L^h d_*+O(L^{h-1}).                         \tag{A3}
$$
Use zero throughout for rank zero. All implied constants in this calculation are for one fixed symbol P and fixed weights.

### Lower estimate by interpolation on a torus

Take a maximizing $k\times k$ submatrix and a common interior cube E of side $l=L-O(1)$ for its input shifts. Project to its k output types. Apply on the right the matrix sending a monomial at $(b,u)$ to its evaluations $(\zeta z)^u$ in type b, for $\zeta$ in the product of h groups of l-th roots of unity. The product is square. Its determinant is, up to a nonzero constant,
$$
         z^{k\sum_{s\in E}s}
              \prod_{\zeta}\det P_{I,J}(\zeta z).
$$
Indeed the evaluation of the input monomials is an invertible Fourier matrix times a diagonal monomial matrix for each type, and the intervening evaluated maps are independent blocks indexed by $\zeta$. By multiplicativity of degree the displayed degree is $k\sum_{s\in E}g(s)+l^h d(\det P_{I,J})$. In the Cauchy–Binet expansion every surviving evaluation minor uses exactly $l^h$ indices of each output type and is a constant times the product of the selected output monomials. Thus a nonzero minor of the projected rational matrix achieves displacement at least $l^h d_*$. We have also obtained the lower rank estimate.

For an upper rank estimate, project the image of P over F onto k output types giving an injective projection. This remains injective on the finite image, where each of these types occupies at most $(L+O(1))^h$ monomials. The torus estimate is for a minor possibly short of full rank by $O(L^{h-1})$. Simply appending indices might cost order L per index, so we will justify the passage to full rank separately.

### Uniform comparison of maximal minors

Here is a direct argument covering the extension issue as well as the upper bound. Work over the field of fractions of formal finite sums of powers $t^\lambda$ with real exponents and rational coefficients. Use the nonarchimedean logarithmic norm given by the largest exponent and extend by subtraction to quotients. For Laurent polynomials in z use the Gauss logarithmic norm, the maximum over coefficients, also multiplicative by reduction of normalized leading terms. Extend it to rational functions in z.

Replace every symbol entry by
$$
       \sum_e p_{ab,e}\ t^{g(e)+\beta_b-\alpha_a} z^e .
$$
Its finite matrix is obtained from $P_L$ by scaling each column by t to its weight and each row by t to the negative of its weight. Thus nonzero minors have logarithmic norms exactly equal to their displacements. The maximum logarithmic norm of the k-rowed minors of the symbol is $d_*$, since the monomial weight substitution respects multiplication. The symbolic rank stays k.

Over the valued field of rational functions in z, pivot on an entry of maximal norm and eliminate its row and column, then continue on the remaining block. Elementary multipliers have norm at most one, as do those of the inverse operations. This gives a factorization of the weighted symbol into two matrices with entries of norm at most one surrounding a diagonal rectangular matrix with k nonzero scalar entries of logarithmic norms $\delta_1,\ldots,\delta_k$. We can take those entries to be $t^{\delta_i}$ by absorbing factors of norm one. Cauchy–Binet in both directions gives $\sum_i\delta_i=d_*$. All statements that a norm is at most one refer to the norm before taking logarithms.

Clear the denominators in each flanking matrix by a scalar Laurent polynomial normalized to Gauss norm one. This has the effect of multiplying the original weighted symbol on the output side by a scalar polynomial of Gauss norm one. On any finite output space multiplication by this scalar preserves every exterior norm when all reached positions are kept. In fact its matrix has entries of norm at most one and reduces to an injection over the residue field by multiplication by a nonzero Laurent polynomial. A full column or row minor, according to orientation, is therefore a unit. Inverting that minor gives an inverse on the image with norm at most one. Cauchy–Binet gives the assertion on every exterior power.

Now the three factors are Laurent polynomial matrices. In the finite multiplication allow a fixed-width enlargement of the boxes to retain every intermediate index. Each flanking matrix has all minors of norm at most one. In a minor of full size $k L^h+O(L^{h-1})$, the diagonal factor uses at most $L^h+O(L^{h-1})$ entries per nonzero type, hence $L^h+O(L^{h-1})$ of **each**. Another application of Cauchy–Binet gives the required upper bound.

### Passing to full rank with bounded cost per missing row

Work first on the original rational homogeneous map. Order output monomials by total degree including the module shift, then by output weight, then by a fixed lexicographic monomial and type ordering. This respects multiplication by a common monomial and has finite degree slices. The leading monomials of nonzero multihomogeneous image vectors generate a monomial submodule. It has a finite generating list of those very monomials by Noetherianity. Fix a multihomogeneous image vector and a multihomogeneous input lift for each generator.

In the finite piece let J be the output indices which occur as leading monomials of its image vectors. Row reduction gives $|J|=\operatorname{rank}P_L$ and a basis of image vectors whose J-coordinates are the identity. For each such basis vector indexed by b, all its nonzero coordinates have weight at most the weight of b. Indeed its largest index must be in J. Reduce this vector successively by monomial multiples of the fixed generators above, cancelling the largest remaining monomial each time. The reductions terminate in the same multidegree, always in the image. Applying the corresponding multiples of the chosen lifts gives a preimage in which every input monomial has weight at most the weight of b plus a fixed C. This is because multiplication by the same monomial adds exactly the same weight on both sides, and there are only finitely many chosen lifts.

Return to the finite matrix weighted by powers of t. Let G be its projection onto the columns J. Then the full matrix is GE with every entry of E of logarithmic norm at most zero, by the image basis above. Also $HG=I$ for a matrix H of logarithmic norm at most C, by rescaling each preimage by its output weight and the inverse input weights. Thus any d-rowed minor of the weighted matrix has norm at most the largest d-rowed minor norm of G. For a selected minor of G append the rows of $HG$ for the remaining output columns. This determinant equals the selected minor up to sign. Expanding the appended rows in rows of G costs at most $C(|J|-d)$ in logarithmic norm, by the nonarchimedean inequality. The resulting full minors of G are full minors of the weighted matrix. Apply this with $d=kl^h$ in the torus estimate to obtain the lower half of (A3).

## D. Proof of (A1)

Index the coordinates by $1,\ldots,m'$ for this section. Their module of Laurent polynomial relations is
$$
       \mathcal K=\{(P_i)\in R^{m'}:\sum_i P_i A_i=0\}.
$$
We use the free resolution below to keep track of the dependencies among these relations. In each multidegree d take exactly those polynomial rows in $\widetilde R^{m'}$ whose dehomogenization is in $\mathcal K$. Together these homogeneous pieces form a multigraded submodule $\widetilde{\mathcal K}$, since multiplication by $z_j$ or $u_j$ preserves the defining test. It is finitely generated by Noetherianity.

Take a finite multigraded free resolution
$$
       0\to F_b\longrightarrow\cdots\longrightarrow
       F_2\overset{P_2}{\longrightarrow}
       F_1\overset{P_1}{\longrightarrow}F_0=\widetilde R^{m'},
                    \qquad\operatorname{im} P_1=\widetilde{\mathcal K}.
$$
Here we use Hilbert's syzygy theorem for polynomial rings over a field. For clarity on the multigrading, resolve the submodule itself by taking at each stage multihomogeneous lifts of a basis modulo the ideal of all variables. These generate by induction on total degree. The resolution so constructed is minimal in the total grading, hence finite by the usual graded theorem. The zero submodule case needs no resolution steps. After inverting the $u_i$, changing variables to $z_i/u_i$ and taking multidegree zero, the sequence is still exact at positive indices. Inverting the remaining variables now gives matrices over R, the Laurent versions of the evaluations $u_i=1$. The image at index zero is exactly $\mathcal K$ since any Laurent relation can be translated to nonnegative exponents and homogenized. We keep the same symbols for the matrices.

### Exact finite dimensions and weights

Return to the original homogeneous sequence in multidegree $(L,\ldots,L)$. It is an exact sequence at positive indices of rational spaces, and the first image is precisely the space of rational relations among the finite list
$$
                   \{z^e A_i:0\le e_j\le L\}.
$$
At place v give $F_0$ type weights $w_{iv}$, all higher free modules type weights zero, and use $g_v(e)$ on monomial exponents everywhere. Let $C_{j,v}$ be the **maximum** weight sum of an output coordinate set onto which the finite image of $P_j$ projects isomorphically. Put $C_{b+1,v}=0$. Let $W_{j,v}$ be the total weight of the finite basis of $F_j$.

The minimum total weight of a rational basis sublist of the displayed finite list is $W_{0,v}-C_{1,v}$ by taking complementary columns of the relation space. The Subspace Theorem gives
$$
                   \sum_{v\in S}(W_{0,v}-C_{1,v})\ge0.            \tag{A4}
$$
Indeed for fixed L take any one rational basis sublist as an S-integer input vector. At each place take the rational forms specifying a minimizing basis sublist in these coordinates. All forms are fixed after L is chosen, independent of N. A negative sum would save an exponential factor in N while projective height is at most exponential in N, with constant depending on L. This contradicts rational independence on further infinite restrictions. Dimension one also follows directly from the product formula and S-integrality.

For the finite matrix of $P_j$, a full rank minor is nonzero exactly when the selected outputs project the image isomorphically and the selected inputs project to a basis modulo the kernel. These choices are independent and the kernel is the image of $P_{j+1}$. Thus the largest displacement is
$$
                 C_{j,v}+C_{j+1,v}-W_{j,v}.
$$
Write $d_{j,v}$ for the right-hand degree $d_*$ from (A3) on the symbol $P_j$ at v. Since $\sum_v W_{j,v}=0$ for $j\ge1$, (A3) gives
$$
               \sum_v C_{1,v}
                = L^h\sum_{j=1}^b(-1)^{j-1}\sum_v d_{j,v}
                    +O(L^{h-1}).                                  \tag{A5}
$$

### Cancellation of the intermediate determinants

Over F let $K_j$ be the image of $P_j$ in the free space of index $j-1$. Use primitive Laurent Plücker coordinates $p_{j,I}$ for $K_j$, defined by taking maximal row minors of any basis matrix, clearing denominators and removing their common divisor. Use the single value 1 in rank zero. Put
$$
       a_{j,v}=\max_I\left(d_v(p_{j,I})
                     +\sum_{i\in I}\text{type weight of i in } F_{j-1}\right).
$$
For $K_{b+1}=0$ put $a_{b+1,v}=0$. A full-rank minor of $P_j$ at output set I and input set J is
$$
              \pm h_j\,p_{j,I}\,p_{j+1,J^c}                       \tag{A6}
$$
with the same nonzero rational function $h_j$ up to sign. This follows by factoring through a basis of the image. The input minors are the complementary coordinates of the kernel, by extending a basis of the kernel to a full basis and taking complementary minors of the inverse change of basis.

In fact $h_j$ is a **unit in R**. To check this, localize at each irreducible Laurent polynomial. The resulting ring is a discrete valuation ring. Each image over this ring is saturated in its target. At positive target indices this holds by exactness, and in $F_0$ it follows because $\mathcal K$ is the kernel of a map into a vector space over F. Over the discrete valuation ring a saturated submodule of a finite free module is a direct summand. Hence some rank minor of $P_j$ is a unit there, as one can choose bases splitting both the kernel and the image. The minimum valuation of all products $p_{j,I}p_{j+1,J^c}$ is zero by primitivity. Equation (A6) now gives valuation zero for $h_j$ at each irreducible. The Laurent polynomial ring is a unique factorization domain, proving the assertion.

The input type weights are zero for all $j\ge1$. Therefore (A6) gives
$$
       d_{j,v}=d_v(h_j)+a_{j,v}+a_{j+1,v},\qquad
                    \sum_v d_v(h_j)=0.
$$
All intermediate $a_{j,v}$ cancel in (A5). The first image is the relation space, so $p_{1,I}=\pm D_{I^c}$ up to a common Laurent unit, again by complementary minors. Substitute in (A4), divide by $L^h$ and let L tend to infinity. As $\sum_v W_{0,v}=(L+1)^h\sum_{i,v} w_{iv}$, the result is precisely (A1). With no relations (A4) alone gives the same result.

This concludes the argument. The limits were taken first in N for each fixed L, then in L. The proof gives no permission to use an unbounded list of amplitudes or monomials in (2).
