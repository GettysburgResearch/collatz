# A higher abc input for power classes

**Source-qualified auxiliary proof.** This is a derivation of the estimate needed in [PC6](HIGH_POWERS.md). The same higher abc bound is announced in [Zhang–Yang, A conditional higher abc bound without exceptional nondegenerate tuples](https://aixiv.online/abs/2612.04959), whose abstract describes a logarithmic determinant using all constant linear relations. We give the argument here to specify exactly what the forward application needs. No originality claim is made for the bound.

The arithmetic input is the first, bounded-degree part of VojtaBothDegrees in [VojtaConjecture.lean at 91ea0fd9](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean), one of the [41 checked challenges](https://math.mit.edu/~drew/alpoge-anon-claude/index.html). We use standard characteristic-zero [resolution and principalization](https://www.math.purdue.edu/~wlodarcz/singularities/Resolution.pdf) and [Weil functions and heights](https://math.berkeley.edu/~vojta/cime/cime.pdf). This written argument has not been formalized or independently reviewed. All logarithms are natural.

## Statement

For $m\ge3$ put $B_m=\binom{m-1}{2}$. Suppose $z_1,\ldots,z_m$ are nonzero integers with gcd one, $\sum z_i=0$, and no nonempty proper subsum zero. Then for every $\eta>0$,
$$
     \log\max_i|z_i|\le
          (B_m+\eta)\log\operatorname{rad}(|\prod_i z_i|)
                          +O_{m,\eta}(1).                         \tag{1}
$$

**Finite ratios.** For each $m$, uniformly over **all** $k>mB_m$, a minimal zero sum of $m$ signed $k$th powers of positive rationals has only finitely many possible ratios of bases. Indeed clear denominators and divide the bases by their gcd, giving positive coprime-as-a-tuple integers $t_i$. Set $z_i=\pm t_i^k$. Then the radical log is at most $(m/k)\log\max|z_i|$. Use (1) with $\eta=1/(2m)$. Since $k\ge mB_m+1$ this gives a height bound independent of $k$. Thus the $t_i$ belong to a finite set. For $m=2$ a cancellation has ratio one without (1). Taking the union for $m\le2r$ gives the set in PC6, since $(2r)B_{2r}=r(2r-1)(2r-2)$.

## 1. Geometry and the exact Vojta input

If (1) fails, choose a sequence of violating projective points for which the left side minus the first term on the right tends to infinity. Take a closed subvariety $Y\subset\mathbb P^{m-1}_{\mathbb Q}$ of least dimension containing infinitely many terms and pass to them. It is irreducible by minimality. It is geometrically integral because its rational points are Zariski dense in characteristic zero. Equivalently, geometrically distinct conjugate components would contain the rational points in their proper intersections. The dimension $d$ is positive. The sequence eventually avoids every fixed proper closed subset of $Y$. We have the hyperplane relation on $Y$, no coordinate vanishes identically, and no nonempty proper subsum vanishes identically.

Take a smooth projective resolution $\pi:X\to Y$ over $\mathbb Q$, followed as necessary by principalization so that the reduced inverse image $D$ of the coordinate hyperplanes is a simple normal crossings divisor. No exceptional component over the interior is included in $D$ unless it lies over a coordinate hyperplane. The map is an isomorphism over a dense open of $Y$ so the rational points in question lift eventually. Use the canonical class $K_X$, the log canonical bundle $\mathcal L=\mathcal O_X(K_X+D)$, and $A=\pi^*\mathcal O(1)$. The latter is big since the map is birational onto its image of dimension $d$. Its height is
$h_A(P)=\log\max_i |z_i|+O(1)$ for the primitive integer coordinates of $\pi(P)$.

For this smooth proper variety the indicated assertion, with both fields $\mathbb Q$ and degree cutoff one, gives off a proper closed set
$$
          h_{\mathcal L}(P)
           \le N_D^{(1)}(P;S)+\epsilon h_A(P)+O(1).
                                                                    \tag{2}
$$
The root discriminant term is zero. Here $S$ is fixed and includes infinity and all primes needed to spread out the models and morphism. In the specified normalization the finite-place summand is the minimum of the local Weil function and $\log p$. We can use model Weil functions away from a fixed finite set. A prime counted there must reduce $P$ onto $D$ and hence divide a primitive coordinate of $\pi(P)$. Thus
$$
               N_D^{(1)}(P;S)
                    \le\log\operatorname{rad}(|\prod z_i|)+O(1).
                                                                    \tag{3}
$$

For clarity about the formulation, a reduced simple normal crossings divisor satisfies the displayed local parameter test in the source. Bigness of $A$ also follows by pulling back the independent monomials in $d$ algebraically independent coordinate ratios, homogenized to the same degree. For a Cartier divisor one may use a difference of two very ample line bundles with generating sections and the associated max-norm metrics. In a simultaneous trivialization over an affine chart the local error after removing the log of the local equation is the difference of two log maxima. The two tuples are regular and generate the unit ideal on the chart. Express each tuple and coefficients of its unit-ideal relation as polynomials in affine generators. If the generators satisfy the source's place-dependent bound at $N$, polynomial evaluation and the two unit relations bound the maxima from above and below by powers of the bound at an integer $N'$ and its reciprocal. The integer is chosen with factors from $N$ and coefficient denominators and large enough at infinity. Enlarging it absorbs the powers. This is uniform under field extensions with the multiplicities in the definition of Place.norm. These metrics give the required Weil functions and agree with integral models outside finitely many primes. No claim about the explicit tower constants is needed.

## 2. Using all coordinate relations

We show, off a proper closed subset of $X$,
$$
                         h_A\le B_m h_{\mathcal L}+O(1).            \tag{4}
$$
Write $F=\mathbb Q(X)$ and $f_i=z_i/z_1$ as rational functions, so $f_1=1$. Put
$$
 C=\{c\in\mathbb Q^m:\sum c_i f_i=0\}.
$$
In particular $(1,\ldots,1)\in C$. All zeros and poles of each $f_i$ lie on $D$. Consequently $d\log f_i$ is a global logarithmic one-form on $X$. Choose $d$ of these giving a basis at the generic point, possible because the $f_i$ generate $F$. Denote them by $\theta_1,\ldots,\theta_d$, their dual derivations by $\partial_1,\ldots,\partial_d$, and the zero divisor of $\theta_1\wedge\cdots\wedge\theta_d$ by $E$. Then $E$ is effective with $\mathcal O(E)=\mathcal L$.

For $c$ in a fixed basis of $C$ and a word $w$ in the derivations, including the empty word, consider rows
$$
                         (c_i\partial_w f_i)_{i=1}^m
$$
over $F$. Their span has dimension $m-1$. Indeed the span is stable under every $\partial_j$. Its reduced row-echelon basis therefore consists of constant vectors. Differentiating a basis row gives a row in the span that vanishes in all pivot positions and hence is zero. The joint constants are $\mathbb Q$ by geometric integrality and characteristic zero.

All these rows annihilate the vector of ones. If their rank were smaller than $m-1$, there would be another rational annihilator $h$ with not all entries equal. The order-zero rows imply coordinatewise multiplication by $h$ preserves $C$. Polynomial interpolation on the finitely many values of $h$, applied to the vector of ones in $C$, would give a nonempty proper indicator vector in $C$. This contradicts the nonvanishing of proper subsums.

Select $m-1$ independent rows greedily in order of increasing word length. The ranks of the spaces spanned through each successive length strictly increase until $m-1$, since a plateau is stable under all the derivations by the product rule. Thus the $j$th selected row has order $b_j\le j-1$ and $\sum b_j\le B_m$. Divide column $i$ by $f_i$. The resulting matrix has kernel spanned by $(f_i)_i$, so its signed maximal minors give the projective coordinates $(z_i)_i$ at the generic point.

## 3. Why the pole cost is the sum of the orders

Each maximal minor of the normalized matrix has poles bounded by $B_m E$. Here it matters that the rows of lower order were included before selecting the next ones.

Work at the generic point of any prime divisor on $X$, with $e$ the coefficient of $E$ there. Choose a local basis of regular logarithmic vector fields for the pair $(X,D)$. Such fields preserve the local ring and send each $f_i$ to a regular multiple of $f_i$, because each $f_i$ is a unit times a power of the boundary parameter at this generic point. The same divisibility holds for all their iterated applications. Every $\partial_j$ is a linear combination of these fields with coefficients of valuation at least $-e$, by inverting the matrix of the $\theta_j$ in a local frame.

Expand a word of length $b$. The terms involving $b$ local differentiations have coefficients of valuation at least $-be$. The other terms may differentiate the coefficients, but use fewer than $b$ differentiations on $f_i$. For each selected row those lower-order terms, with the **same** $c_i$ and column normalization, lie in the span of the preceding rows. Indeed local fields in turn are $F$-linear combinations of the $\partial_j$ and the product rule never increases word length. The selection in increasing order includes a basis of all lower-order rows. Remove these terms by triangular row operations, which preserve every maximal minor. The remaining entries in row $j$ have valuation at least $-b_j e$. This proves the pole bound at every prime divisor.

The signed minors thus give sections of $\mathcal O(B_m E)$. They are proportional to the pullbacks of the projective coordinate sections of $A$, and those latter sections have no common zero. Taking the common ratio gives a nonzero regular section of $\mathcal O(B_m E)\otimes A^{-1}$, using on each open a nonvanishing coordinate to divide. The lower bound for the height of an effective divisor outside its support proves (4).

Combining (2)–(4) gives $(1-B_m\epsilon)h_A\le B_m\log\operatorname{rad}(|\prod z_i|)+O(1)$. Choose $\epsilon>0$ sufficiently small in terms of $m,\eta$. All exceptional sets encountered have proper closed image or are avoided on the dense isomorphism locus. This contradicts the choice of the sequence and proves (1).
