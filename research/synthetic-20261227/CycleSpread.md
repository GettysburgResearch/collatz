# A rank bound for positive integer cycles without any spread hypothesis

**Proposed written theorem.** The small-rank case from [CycleLayers](CycleLayers.md) can also be tested when the heights range over arbitrarily many octaves. We use the same rotation labels. Grouping all sheet characters keeps a second direction in which to interpolate. The argument compares the sizes of minors of one shift at the real and finite places. It uses no BSD assertion.

Take a primitive positive odd cycle, $2^{a_i}x_{i+1}=3x_i+1$, of odd period $p$, total halving count $A$, and $(A,p)=g(e,q)$ in reduced form. Use $\gamma=\log_2 3$ and an exponent $\kappa\ge1$ satisfying
$$
       \|b\gamma\|_{\mathbb R/\mathbb Z}\ge c_0 b^{-\kappa}
                        \qquad(b\in\mathbb Z_{>0}).
$$
For each order $d\mid g$ take the nearly square ordinary Hankel rank $r_d$ of the $q$ coefficients in [CycleLayers §1](CycleLayers.md#1-statement). Count zero if the layer vanishes. Define
$$
                       F=\sum_{d\mid g}\varphi(d)\,r_d .
$$

**Theorem.** For each fixed $\epsilon>0$, as $p\to\infty$,
$$
                 \boxed{\quad F\ \ge\
                     q^{1/(\kappa+1)^2-\epsilon} .\quad}         \tag{1}
$$
In particular the classical linear forms input already gives a positive power. Using the additional December 11 [curve-period input](CycleLayers.md#1-statement) gives $F\ge q^{1/4-\epsilon}$ for every fixed $\epsilon>0$. For $g=1$ this concerns just one matrix. For general $g$ the sum counts a separate rank for each character, and $q=p/g$.

The proof gives a dichotomy. A small rank forces small logarithmic spread of the powers of two in the labels. Then the arithmetic index in the averaged layer contradicts the resulting coefficient bound. The statement by itself does not exclude large rank.

## 1. A table of individual powers of two

Use the notation $S_i,\ell_i,j_i,k_i,k_*,v,w$ of CycleLayers. Place the power $2^{k_i-k_*}$ in row $j_i$, column $t_i=vi+w\ell_i\bmod g$ of a $q$ by $g$ table $y$. Each cell is used exactly once because increasing $i$ by $q$ preserves the row and increments the column by one. Its Fourier transform in the column coordinate gives the lists $B_\zeta$ there. Put
$$
              L=\max k_i-k_* .
$$
Suppose, towards a contradiction along a sequence of cycles, that
$$
                   F\le q^{1/(\kappa+1)^2-\epsilon}.               \tag{2}
$$
We can assume a positive exponent. We have $F\ge1$ and, by the first estimates of CycleLayers §6 which use no spread hypothesis,
$$
 q\to\infty,\qquad \log p\ll\log q,\qquad |e-q\gamma|\ll\log q .
$$
The main new estimate under (2) is
$$
                 L\ll F^{\kappa+1}+F^2\log q .                   \tag{3}
$$

## 2. Extending a middle interval under the two shifts

For every nonzero character list of rank $r_d$, take $m=2r_d<q/2$. Its $(q-m)$ by $(m+1)$ Hankel matrix has rank at most $2r_d$ by the two overlapping column selections at the end of CycleLayers §6. Use any column relation. After deleting zero coefficients at the two ends, the relation gives a recurrence with both endpoints nonzero on a subinterval containing rows $2F,\ldots,q-1-2F$. A one-term relation makes the list zero on this interval. Otherwise extend that interval to a two-sided sequence by the recurrence. All such extensions have order at most $2r_d$. Take conjugate choices on conjugate characters, possible since the linear equations are over $\mathbb Q(\zeta)$.

By inverse Fourier transformation we obtain a rational two-sided table $Y_{j,t}$, $j\in\mathbb Z$, $t\bmod g$, agreeing with the integer table on $N=q-4F$ consecutive rows. Move their origin to zero. Let $V$ be the rational linear span of all translates in both variables. Over the complex numbers, the column shift separates the characters by Fourier projection. In the component with character $\zeta$ the row shift spans dimension $n_\zeta$ equal to the degree of the minimal monic annihilator $P_\zeta$ of its two-sided list. Ignore zero lists, including those discarded on trimming. Thus
$$
      D=\dim V=\sum_\zeta n_\zeta,\qquad 1\le D\le 2F .
$$
Write $C$ for the row shift on $V$. Its characteristic polynomial is $\prod_\zeta P_\zeta$ since each component is cyclic for that shift. This counts repeated roots with multiplicity. The shifts are invertible.

### A height estimate for the row shift

For each place $v$ of $\mathbb Q$ use the ordinary normalized absolute value extended to a splitting field and let
$$
           M_v=\prod_{\lambda}\max(1,|\lambda|_v)
$$
for the roots of the characteristic polynomial with multiplicities. We claim
$$
                   \sum_v\log M_v\ll
                   D(L+\log(2D))/q .                            \tag{4}
$$
This is the two-shift version of the determinant idea in [PR 247, Mahler §1][mahler]. We include the argument to cover all characters at once.

Choose a basis of $V$ consisting of translates of $Y$ with row offsets in $[0,D)$ and arbitrary column offsets. Such offsets suffice by Cayley–Hamilton and invertibility. Select a basis of the dual from evaluations with row offsets also in $[0,D)$, since $D$ consecutive zero rows determine the zero sequence. Let $B_j$ be the matrix evaluating the basis translates after a further row shift by $j$. Then $B_j=B_0 C^j$ in this basis. With $J=N-2D+1\ge q/2$ for large $q$, both $B_0,B_J$ have integer entries of size at most $2^L$, and $B_0$ is nonsingular.

At a finite prime $\ell$ each minor of $B_0^{-1} B_J$ has $\ell$-adic absolute value at most $|\det B_0|_\ell^{-1}$ by the complementary-minor identity and Cauchy–Binet. At infinity the corresponding bound is
$$
       2^D(\sqrt D\,2^L)^D/|\det B_0|
$$
by Hadamard, with another factor $2^D$ for a row sum. For each place choose the exterior power of order equal to the number of roots with $|\lambda|_v>1$. The largest absolute eigenvalue of that exterior power of $C^J$ is $M_v^J$, bounded by the maximum row sum at infinity and by the maximum entry at a finite place. The order-zero case is included. Multiplying the bounds cancels $\det B_0$ by the product formula, giving (4).

## 3. A short relation on arbitrarily selected entries

Fix $1\le W\le N$. Among **any $2D$ cells of the first $W$ rows** there is a nonzero integral linear relation among their values with maximum coefficient size $B$ satisfying
$$
             \log B\ll D\log(2q)+W(L+\log(2D))/q .              \tag{5}
$$
The absolute constant here is independent of the characters and $g$. The rank parameter appears only once in the first term and is absent from the coefficient of $WL/q$.

For a cell $(j,t)$ form a row with a block of $n_\zeta$ entries for each retained character. That block is the vector of coefficients of
$$
                    \zeta^{-t}(X^j\bmod P_\zeta(X)).
$$
The remainder uses the monic polynomial. A fixed linear functional of this row gives the cell value by the recurrence and inverse Fourier transformation. These rows, allowing $0\le j<D$ and all $t$, span the full space of dimension $D$ by the character projection and the first $n_\zeta$ powers of $X$ in each component. Include those rows as well as the selected ones. Write $W'=\max(W,D)$.

### Bounding the maximal minors

Consider first one character of degree $n=n_\zeta$. In a minor using $n$ rows and all its columns, omit the unit factors $\zeta^{-t}$. Its determinant, in terms of the roots $\lambda_1,\ldots,\lambda_n$ of $P_\zeta$, is the symmetric polynomial
$$
                \frac{\det(\lambda_b^{j_a})_{a,b=1}^n}
                     {\prod_{a<b}(\lambda_b-\lambda_a)} .       \tag{6}
$$
For distinct roots this follows by evaluation. The alternating numerator is divisible over $\mathbb Z$ by the Vandermonde product. The identity therefore holds as a polynomial identity also at repeated roots, since the remainder coefficients are polynomials in the coefficients of the monic divisor. The degree of (6) in each variable is at most $W'$. Its coefficient $1$-norm is at most
$$
                     n!\,(W'+1)^{n(n-1)/2}.
$$
Indeed each exact division by $\lambda_b-\lambda_a$ costs a factor at most $W'+1$ by univariate synthetic division in $\lambda_b$. Its steps add translates of the previous coefficient polynomials, and degrees in each variable do not increase under exact division.

Expanding an arbitrary $D$-row minor by these column blocks, there are at most $D!$ terms. Every minor at each finite place has size at most $M_v^{W'}$. At infinity the bound is $\exp(O(D^2\log(2q))) M_\infty^{W'}$. These estimates use the per-variable degree, including multiplicity of roots, so no extra degree factor multiplies $W'$.

The maximal minors are rational up to one common scalar. Indeed every Galois automorphism permutes their character blocks by the same permutation of columns because the minimal recurrences are conjugate. Divide by any nonzero maximal minor and clear denominators to obtain a primitive integral list. Its largest absolute value $H$ then obeys
$$
 \log H\ll D^2\log(2q)+ W'D(L+\log(2D))/q .                     \tag{7}
$$
To see this directly, the product over all places of the largest absolute value of a coordinate of the rational list equals $H$, by primitivity. The product formula for the common dividing minor can be used after squaring, since its square is rational by the same permutation property. Equivalently, multiply the original minors by that minor, giving rational products, and cancel its absolute values across places. Now use (4) and the local estimates just proved.

### Counting in the row lattice

Suppose the $2D$ selected rows have rank $r\le D$. The case $r=0$ is immediate. Complete their span by $D-r$ fixed rows from the larger matrix. Choose $r$ of the selected rows maximizing the absolute completed determinant. In that basis the selected rows have zero last $D-r$ coordinates. Their first $r$ coordinates form a rational matrix with entries of magnitude at most one by Cramer's rule. Every $r$-row minor has denominator dividing one integer at most $H$, namely the absolute primitive coordinate of the chosen determinant. The row lattice contains $\mathbb Z^r$ because it includes the basis rows. Its index over $\mathbb Z^r$ is at most $H$. Indeed the determinant of a lattice basis is an integral linear combination of the $r$-row minors, so its nonzero magnitude is at least $1/H$.

Form linear combinations of the $2D$ selected rows with integer coefficients from $0$ to $B-1$. They lie in at most $H$ translates of $\mathbb Z^r$ and in a box with coordinates bounded by $2DB$. Hence there are at most $H(4DB+2)^r$ possible values. Choosing $B=\lceil 8D H^{1/D}\rceil+1$ gives fewer than $B^{2D}$ possibilities. Subtraction supplies a relation valid for the rows and thus for their values. Equations (7) and $D\ll q$ give
$$
      \log B\ll D\log(2q)+(W+D)(L+\log(2D))/q .
$$
For (5) it suffices to use $W\ge D$, which is the only range needed below. If $W<D$, the same proof gives (5) by using rows with $j<W$ throughout and restricting each character block to $\min(n_\zeta,W)$ columns. In blocks with $n_\zeta>W$ these are simply the coordinate rows of the first $W$ powers, so their nonzero block determinants have modulus one. The reduced matrix has full column span by Fourier projection. The same estimates use $D$ as an upper bound on its dimension, and the denominator in the pigeonhole exponent remains $D$ since there are $2D$ selected rows.

## 4. A descent through the exponents

Choose a small constant $c>0$ and let $W=\lfloor c q/D\rfloor$. Under (2) this lies in $[D,N]$ eventually. Every run of
$$
                         Q\ll_{c,\kappa,c_0} D^\kappa
$$
successive *chronological* dates meets the chosen interval of $W$ rows of the table. To verify this, use the first convergent denominator $Q>32D/c$ for $\gamma$, as in CycleLayers §6. The $Q$ phases with increment $-\gamma$ differ by at most $1/Q$ from a translate of a complete mesh of step $1/Q$. The actual increment for the row indices divided by $q$ is $-e/q$, adding at most $O(Q\log q/q)=o(1/D)$ to that error. This uses $D^{\kappa+1}\log q=o(q)$ from (2). The phases therefore hit any interval of length $W/q$, with the same conclusion if the rows are indexed by grid cells of length $1/q$.

Write $K_i=k_i-k_*$ in chronological order and extend it periodically. Because $1<e/q<2$ eventually and $a_i\ge1$, we have
$$
                            K_{i+1}\ge K_i-1 .
$$
Start at a maximum $L$ and follow the table until the first subsequent zero. For each integer $0\le u\le L-Q$, at the first descent to $u$ the preceding $Q$ dates, including that arrival, have values in $[u,u+Q]$. At least one is in the chosen rows. Hence those rows contain exponents within $Q$ above **each** such level.

If $L<4D(Q+1)$, (3) is immediate. Otherwise set $a=\lfloor L/(2D)\rfloor$ and take the $2D$ levels $0,a,\ldots,(2D-1)a$. The resulting $2D$ cells have exponents separated by at least $a-Q$. A nonzero integral relation on their powers of two must have
$$
                         2^{a-Q}\le B ,
$$
where $B$ is its largest absolute coefficient. Indeed factor out the smallest power occurring with nonzero coefficient. All other terms are divisible by $2^{a-Q}$, forcing that same divisibility on the nonzero coefficient of the smallest power.

Apply (5) and the choice of $W$. It follows with absolute implied constants that
$$
              L\ll D(Q+1)+D^2\log(2q)+c(L+\log(2D)).
$$
Choose $c$ sufficiently small to absorb the last occurrence of $L$. The constant in the estimate for $Q$ may then depend on this choice. Since $D\le2F$, this proves (3).

## 5. Using the integer orbit

In [CycleLayers §5](CycleLayers.md#5-small-rank-produces-a-short-polynomial) the logarithmic height budget is $B_0=O(L+\log q)$ by the bounds on $p$. Therefore (2) and (3) give
$$
           B_0\ll q^{1/(\kappa+1)-\eta}
$$
for some $\eta>0$. Use only the averaged layer $\zeta=1$ now. It is active by positivity. Take $m=4F<q/2$. Its $(q-m)$ by $(m+1)$ Hankel matrix has rank at most $2r_1\le2F$, so the polynomial in CycleLayers (6) has degree below $m$ and $H(P)\ll B_0$.

Use [CycleLayers (5) and (8)](CycleLayers.md#6-separating-the-coefficient-and-degree-costs) with $Y=C_2 B_0$ for a large fixed constant $C_2$. Since the cycle is integral, the averaged class has order one. We get
$$
 \log(2^e-3^q)\le
 O(q/C_2)+
 O_{C_2}\big(B_0^{\kappa+1}\log q+ F B_0^\kappa+F\log q\big).
$$
The second group of terms is $o(q)$ since $1/(\kappa+1)^2+\kappa/(\kappa+1)<1$. But the left side is at least $q\log 3-O(\log q)$ by the assumed irrationality estimate. Taking $C_2$ large proves the contradiction and (1).

[Finite controls](check_cycle_spread.py) exercise the determinant and lattice calculations and the chronological level selection. They do not constitute formal verification. The argument supplies a necessary rank lower bound. It gives no opposing upper bound for general positive integer cycles and says nothing about escaping orbits.

[mahler]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/dynamics/MAHLER.md
