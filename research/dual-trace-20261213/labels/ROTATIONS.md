# Rotation independence on the negative tree

**Proposed written theorem.** Keep the negative first-visit
polynomials $p_j(Y)$, their series $R(Y)=\sum p_j(Y)\tau^j$
and the ground field $k=\overline{\mathbb F}_2$ of
[NEGATIVE](NEGATIVE.md). For any $L=3^a$ the operators
$$
                     R(\zeta Y),\qquad \zeta^L=1
$$
are left linearly independent over $k(Y)[\tau]$, with
$\tau b=b^2\tau$. This stronger rotation test at one scale
is what is needed in [LABELS](LABELS.md). A relation with
$R(Y^3)\tau$ would have an extra index shift relative to
the dilation test in NEGATIVE. We use rotations to keep the
index fixed throughout this proof.

## 1. Finite tails under a microscope

Fix $r\ge1$. The first-visit paths with r reverse odd steps
and j reverse doublings give
$$
   3^r n=2^{j+r}+C,\qquad
   C=\sum_{s=1}^r 3^{s-1} 2^{r-s+k_s},\qquad
           j>k_1\ge\cdots\ge k_r\ge0.                              \tag{1}
$$
Here $k_s$ counts doublings **after** reverse odd step s.
This follows by composition from 1, with maps $u\mapsto2u$
and $u\mapsto(2u+1)/3$. Conversely, the displayed integrality
condition suffices. A denominator of three once introduced
would persist, so all steps are legal. The first doubling
prevents the loop at one. The integers C are distinct since
their 2-adic valuation gives $k_r$, after which we subtract
the last term and recurse. Allowing arbitrarily large $k_1$
defines the series
$$
                      H_r(Z)=\sum_C Z^C,\qquad H_0(Z)=1 .
$$
They are precisely the series $y_r$ of
[the Cartier tower](../cartier/CARTIER_TOWER.md), with the
exponents listed in the opposite order. In particular
$$
                H_r+H_r^2=Z^{3^{r-1}} H_{r-1}^2.                  \tag{2}
$$

We will read coefficients near the normalized value $(2/3)^r$.
By [NEGATIVE §2](NEGATIVE.md#2-the-accumulation-points-of-scaled-exponents),
if $n/2^j$ tends to this value along first-visit paths then their
odd counts are eventually r. Indeed in that classification the
3-adic valuation forces $h=r$, and $D=1$ forces the fixed
prefix to be empty. The same statement holds for
$2^i n/2^j$ when n has $j-i$ even steps with i fixed.
In particular no other odd count contributes after any fixed
additive shift of the exponent. This is a coefficient-by-coefficient
assertion for a fixed residual C as j increases.

## 2. Reading one residue at a time

Assume a relation, cleared of denominators by multiplication on
the left,
$$
             \sum_{\zeta^L=1}\sum_{i=0}^d a_{\zeta,i}(Y)
                             \tau^i R(\zeta Y)=0                   \tag{3}
$$
with $a_{\zeta,i}\in k[Y]$. Fix r and any integer c prime to 3.
For every $v\bmod L$ there are arbitrarily large j with
$$
                        N=(2^{j+r}+c)/3^r\equiv v\pmod L
$$
integral. This just prescribes $2^{j+r}\bmod 3^r L$ as a unit
and two generates that unit group.

Read $[Y^N\tau^j]$ in (3). For a monomial $a Y^b$ in
$a_{\zeta,i}$, a contribution requires the residual
$c-3^r b$ in (1), now with all $k_s\ge i$ since the exponent
of $p_{j-i}$ is multiplied by $2^i$. More explicitly the original
residual must be $(c-3^r b)/2^i$. If this is in $H_r$, the equation
for $N-b$ forces divisibility by $2^i$ for large j. Integrality
of the original n and the bound on $k_1$ then follow from the
large j choice and (1). Conversely this test is necessary for
large j by §1. The twist contributes $\zeta^{N-b}=\zeta^{v-b}$,
including the $2^i$-th power on its coefficient. Therefore
$$
   0=[Z^c]\sum_{\zeta^L=1}\zeta^v\sum_{i=0}^d
              a_{\zeta,i}(\zeta^{-1}Z^{3^r})H_r(Z)^{2^i}.           \tag{4}
$$
All supported exponents in this series are prime to three by
(1), so (4) holds at every coefficient. We have it for all v.
Fourier inversion on the odd order group yields, for each $\zeta$,
$$
          \sum_{i=0}^d a_{\zeta,i}(\zeta^{-1}Z^{3^r})
                                  H_r(Z)^{2^i}=0 .                 \tag{5}
$$

## 3. Independence of the first r squares

For completeness the required linear independence of
$1,H_1,\ldots,H_r$ over $k(Z)$ follows directly from sparsity.
For fixed s the number of exponents of $H_s$ at most M is
$\asymp_s(\log M)^s$ for large M by (1), using distinctness.
For any fixed B, requiring all $k_i\ge B$ still gives that
order of magnitude, whereas the excluded terms number
$O_{s,B}((1+\log M)^{s-1})$. In a polynomial relation take s
largest and $2^B$ larger than all coefficient degrees. The
retained terms of the top series are divisible in exponent by
$2^B$, so their shifts by the monomials of its coefficient
polynomial cannot collide with each other. All excluded terms
and all smaller series put together have too few exponents to
cancel them. This proves independence.

It follows that $H_r,H_r^2,\ldots,H_r^{2^d}$ are linearly
independent for $0\le d<r$. In a relation $\sum b_i H_r^{2^i}=0$
we have $\sum b_i=0$ by (2) and independence, since each of the
powers equals $H_r$ plus a combination of lower series.
Factor $\sum b_i\tau^i$ on the right by $1+\tau$, by ordinary
telescoping with coefficients on the left. Using (2) gives a
relation of one lower operator degree on $H_{r-1}^2$ with
nonzero operator if the original was nonzero. Independence of
squared lists over $k(Z)$ follows from that of the original
lists by splitting coefficients over $k(Z)^2$ on $1,Z$.
Induct on d, starting with a single nonzero series.

Choose $r>d$ in (5). Every coefficient polynomial is zero by
the last paragraph, proving the theorem.
