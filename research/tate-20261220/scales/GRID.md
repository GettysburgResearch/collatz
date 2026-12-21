# Counting lengths with different weights in every block

**PROPOSED written argument.** Use [Eliminate](ELIMINATE.md) and
[Wedge](WEDGE.md). The deep input for the count is
[Evertse–Ferretti, Prop. 12.1, p. 552][EF], a grid version of
Roth's lemma. We construct the auxiliary polynomial directly.
In particular this does not invoke uniformity in an unspecified
constant from a qualitative Subspace Theorem. Logs are base two.

## 1. Statement

With $K,H,g$ as in Eliminate, put
$$
 L=\lceil 10^6 K^{H+1}/g\rceil,\qquad
 E_K=K^2 L^{12}.
$$
There are **at most $E_K$ different powers of two $M\ge1$** for
which the input of Eliminate (including a nonzero-sum witness)
is possible, counting also every small power of two with
$M<2^{L^{10}}$ against this budget. In particular
$$
                  \log E_K=O(\sqrt K\log K).
$$
At each size we may choose different $d,n,t_i,b_i$ and different
vectors. The conclusion counts the union over all these choices.

## 2. Choosing sizes

Discard the $L^{10}$ small sizes. Apply Eliminate and Wedge at
each remaining size and group by the **retained** pair $d,k$.
Fix a group. Its ambient dimension $N=\binom d k$ satisfies
$2\le N\le K^H$. Use
$$
                 t=L^6,\qquad \epsilon=L^{-2}.
$$
Suppose there are $t$ sizes $M_1<\cdots<M_t$ in the group
with successive ratios at least $8t^2/\epsilon$. Write
$R=M_t$, $r_i=R/M_i$, $S=\sum_i r_i$. In particular all degrees
are positive integers, $r_i M_i=R$ and $S\le tR/M_1$.

In block $i$, write $T_i,y_{ij},F_{Jv},w_{iJv}$ for the
hyperplane, spanning vectors, forms and bounds of Wedge.
In fact the proof below would allow the forms to change with
$i$ too, provided the same bounds on both matrices hold.

## 3. Removing high-weight monomials

Consider the space of polynomials of multidegree $(r_i)$,
homogeneous in each of $t$ blocks of $N$ variables. Its dimension
$A=\prod_i\binom{N-1+r_i}{r_i}$ is at most $N^S$. For each of
the three places $v$, use monomials in the forms $F_{Jv}$ as
a basis. Call such a monomial, of exponents $b_{iJ}$, bad at $v$
when
$$
 \sum_{i,J}b_{iJ}w_{iJv}>
     \sum_i\frac{r_i}N\sum_J w_{iJv}+\frac{gtR}{16N}.        \tag{1}
$$
Under uniform counting of the monomials, the blocks are
independent. By symmetry the mean of $b_{iJ}$ is $r_i/N$.
Each block's weighted contribution has absolute value at most
$20KR$. Thus Chebyshev bounds the bad fraction by
$(320KN/g)^2/t$. The sum of the three fractions is below $1/2$.
This is counting in the polynomial space. It requires no
randomness or independence in the arithmetic data.

Set to zero the coefficients of all bad monomials in the three
respective expansions. This imposes at most $A/2$ integer linear
conditions on the ordinary coefficients. Entries have absolute
value at most $N^S$, by the inverse matrices and expansion.
Choose the ordinary coefficients from $0$ through $B=(4N)^{4S}$.
Each constraint has at most $2ABN^S+1<(B+1)^2$ possible values.
By pigeonholing and subtracting two choices there exists a
nonzero integer polynomial $P$ satisfying the constraints with
coefficients of magnitude at most $B$. In particular
$$
         H_2(P)\le \|P\|_1\le AB\le(10N)^{6S}.
$$
Here $H_2$ uses the Euclidean norm on primitive coefficients.

## 4. Nonvanishing

Use the cited Proposition 12.1 with $m=t$ and the grid of all
combinations of the $N-1$ spanning vectors in each $T_i$ with
integer coefficients of magnitude at most $N/\epsilon$.
The degree ratios exceed $2t^2/\epsilon$. The other required
inequality is
$$
 H_2(T_i)^{r_i}>
 \left(e^S H_2(P)\right)^{(N-1)(3t^2/\epsilon)^t}.
$$
The log of the left side is at least $R/(32K)$ by the primitive
normal bound. The log of the right side is at most
$10 S\log(10N)N(3t^2/\epsilon)^t$. Indeed
$$
 \log\!\left(320K t\log(10N)N(3t^2/\epsilon)^t\right)
 < L^{10}\le\log M_1,
$$
using $K,N\le L$, $L\ge10^6$. This proves the required inequality.

Consequently there are nonzero grid points $x_i$ and a divided
partial derivative indexed by $\alpha=(\alpha_i)$ with
$\sum_i|\alpha_i|/r_i\le2t\epsilon$ for which
$$
       Z=[U^\alpha]P(x_1+U_1,\ldots,x_t+U_t)\ne0 .
$$
In particular $Z$ is an integer.

## 5. Vanishing

Expand at each place in its own basis of forms. In each original
monomial contributing to $Z$ we remove $|\alpha_i|$ factors in
block $i$ to supply the variables $U_i$. The weight of what
remains is at most the right side of (1) plus
$$
          20K\sum_i M_i|\alpha_i|\le40KtR\epsilon .
$$
At finite places this bounds $\log |Z|_v$ directly by integrality
of all coefficients, the grid and the ultrametric inequality.
At infinity each remaining factor costs at most an extra
$N^2/\epsilon$ by the grid. The sum of absolute coefficients
before evaluation, including the choices of removed factors
and expansion of their linear forms, is at most
$AB N^S(1+N)^S$. Thus the extra log cost is at most
$20 S\log(10N/\epsilon)$. Summing at the three places yields
$$
 \sum_v\log|Z|_v\le
 -\frac{gtR}{2N}+\frac{3gtR}{16N}+120KtR\epsilon+
                 20 S\log(10N/\epsilon)<0.
$$
For instance each of the last two terms is below $gtR/(16N)$
by $L\ge10^6 NK/g$ and the lower bound on $M_1$. Other finite
places contribute at most zero. This contradicts the product
formula.

## 6. Count

Greedily choosing each next size as soon as the ratio allows it
shows that the group has fewer than
$t(2+\log(8t^2/\epsilon))$ sizes. Summing over at most $K^2$
groups and restoring the initial segment gives the claim. The
double exponential threshold in the size costs just $L^{10}$
in the **number of dyadic lengths**. There is no union over a
mesh of the exponent profiles.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
