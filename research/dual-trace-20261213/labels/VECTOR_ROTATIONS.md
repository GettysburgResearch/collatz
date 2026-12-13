# A rotation obstruction for finite systems with a height bound

**Proposed written theorem.** This is the part of the higher-rank
argument that only needs a spatial bound on the coefficient support.
It allows both signs, odd denominators prime to three, and a matrix
of formal series acting from the right. We do not assume a
classification of signed cycles. A finite offset has a limiting
parity sequence, and the bound forces this sequence to end in zeros.

Let $k=\overline{\mathbb F}_2$, $\tau b=b^2\tau$, and let
$m\ge1$ be prime to six. Write $W=X^{1/m}$. Suppose
$$
 R=\sum_{j\ge0}\sum_{x\in m^{-1}\mathbb Z}g_j(x)X^x\tau^j,
 \qquad g(x)=\sum_{j\ge0}g_j(x)\tau^j ,
$$
where $g_j(x)$ are rows of fixed length s over k, each j has finite
support, and some entry is nonzero. Let C be an s by s matrix
over $k[[\tau]]$ with
$$
 C^h=\sum_{i\ge p} C_i \tau^i,\qquad C_p\in\mathrm{GL}_s(k),
              \qquad \lambda=p/h<\log_2 3                         \tag{1}
$$
for positive integers p,h. Suppose on this whole signed lattice
$$
                g(2x)=\tau g(x),\qquad
                \tau g(3x+2)=g(2x+1) C.                           \tag{2}
$$
Assume the spatial bound
$$
                |x|\le M 2^j\qquad\text{whenever }g_j(x)\ne0       \tag{3}
$$
for a fixed M. Then **all** the rotations $R(\xi W)$ for $\xi$ of
3-power order are left linearly independent over $k(W)[\tau]$.
Here $R(\xi W)$ replaces $X^x=W^{mx}$ by $\xi^{mx}W^{mx}$.
The same family is obtained by rotating X by all such roots,
using their unique m-th roots of 3-power order. A scalar skew
operator acts on each coordinate of a row.

### The order and the orbit

Matrix C is invertible over the skew Laurent series since its
h-th power is. For a nonzero row v denote by $\operatorname{ord} v$
the minimum of the exponents of $\tau$ with nonzero coefficient in
any entry. Then
$$
 w(v)=\min_{0\le a<h}(\operatorname{ord}(v C^a)-a\lambda)
$$
satisfies $w(\tau v)=1+w(v)$ and $w(v C)=\lambda+w(v)$,
since right multiplication by $C^h$ cannot cancel a leading row.
Also $\operatorname{ord}v-p\le w(v)\le\operatorname{ord}v$.
Put $w(x)=w(g(x))$ on the support. Thus (3) is equivalent up to
a constant to $|x|\le M'2^{w(x)}$. With $T(x)=x/2$ on even x
and $(3x+1)/2$ on odd x (parity of the numerator), (2) gives
$$
       \tau^t g(T^t x)=g(x) C^{Q_t(x)},\qquad
       w(T^t x)=w(x)+\lambda Q_t(x)-t.                              \tag{4}
$$
Here $Q_t$ counts odd steps before t. In particular the support
is forward invariant and closed under legal inverse steps.
There is a supported $y=a/m$ with $3\nmid a$: zero is excluded by
the first equation of (2), and after finitely many halvings the
next odd departure produces a ternary unit.

## 1. Isolating a finite residual

Fix that y, an integer $r\ge1$ and an integer c prime to three.
For arbitrarily large l for which it is integral consider
$$
                  N=(2^{l+r}a-c)/3^r .
$$
For a fixed integer b put $x_l=(N-b)/m$. Fix any integer J.
If $g_{l+J}(x_l)\ne0$ for infinitely many such l, then
$$
                  c+3^r b=m C_*,\qquad
         C_*=\sum_{u=1}^r 3^{u-1} 2^{r-u+k_u},\qquad
                         k_1\ge\cdots\ge k_r\ge0.                   \tag{5}
$$
In particular the residual on the left has a specified sign.

To prove this, pass to that sequence of l. The parity words of
$x_l$ tend prefix by prefix to those of the odd-denominator
rational
$$
                         z=-\frac{c+3^r b}{m3^r}.
$$
Indeed $x_l=z+2^{l+r}a/(m3^r)$, and agreement modulo $2^t$
suffices for the first t decisions. For each fixed t let
$q=Q_t(z)$. Equation (4) and the bound give
$$
   |T^t x_l|\le M' 2^{l+J+\lambda q-t}.
$$
But $T^t x_l=T^t z+3^q 2^{l+r-t}a/(m3^r)$.
Divide by $2^{l-t}$ and let l tend to infinity:
$$
                    (3/2^\lambda)^q
                       \le M' 2^{J-r}m3^r/|a|.
$$
The right side is independent of t. Thus z has only finitely
many odd departures. Halving forever on a fixed odd-denominator
lattice forces the remaining state to be zero.

In reverse from zero, the odd inverse is $v\mapsto(2v-1)/3$.
The first such step produces denominator three, and each
subsequent odd inverse raises its 3-adic denominator exponent
by one, unaffected by doublings. Hence there are **exactly r**
of them by $3\nmid c$ and $3\nmid m$. Composition gives (5),
where $k_u$ is the number of doublings after reverse odd step u.
This reasoning is about a rational offset. There is no requirement
that a nonzero ordinary positive integer reach zero.

Conversely suppose (5) holds. For all sufficiently large l
with N integral, we have a path from $x_l$ to y with l even
and r odd steps. Indeed read the reverse word from y with
the displayed $k_u$, prepending $l-k_1$ doublings. Its result
is $(2^{l+r}a-m C_*)/(m3^r)$. This lies on the original lattice.
If any intermediate reverse step had introduced a denominator
of three it could never have disappeared. So every step is legal,
and (4) gives the exact identity
$$
                    g(x_l)=\tau^{l+r}g(y)C^{-r}.                    \tag{6}
$$
The number of initial forward halvings is exactly $k_r$ because
the reverse odd step produces an odd numerator. The exponents
in (5) are unique by removing their last term at each 2-adic
valuation, as in [ROTATIONS §1](ROTATIONS.md).

## 2. Extracting the rotation equations

Suppose that, after clearing denominators, a relation holds
$$
                 \sum_{\xi^L=1}\sum_{i=0}^d
                      A_{\xi,i}(W)\tau^i R(\xi W)=0               \tag{7}
$$
for some 3-power L and polynomials A. Choose $r>d$ and
$J=r+\operatorname{ord}(g(y) C^{-r})$. For any $v\bmod L$
we may take arbitrarily large l with $N\equiv v\bmod L$ by
prescribing $2^{l+r}a\equiv c+3^r v\bmod 3^r L$. This uses the
primitive root two as in ROTATIONS.

Take the coefficient at $W^N\tau^{l+J}$ in (7). For a monomial
$A W^b$ the contribution is zero unless $2^i\mid N-b$,
and otherwise is
$$
                  A \xi^{N-b}\,[\tau^{l+J}]g(x_l).
$$
This follows from the first equation in (2), applied i times,
including the square powers of the scalar twist. For fixed c
and large l the only possible nonzero terms have (5) and
$k_r\ge i$. The latter condition means the residual $C_*$
occurs in $H_r(Z)^{2^i}$, where $H_r$ is the Cartier series in
[ROTATIONS](ROTATIONS.md). In every such term (6) gives the
**same nonzero row** at the tested index by the choice of J.
Cancel that row.

The resulting scalar equation is
$$
   [Z^c]\sum_{\xi^L=1}\xi^v
       \sum_{i=0}^d A_{\xi,i}(\xi^{-1} Z^{-3^r}) H_r(Z^m)^{2^i}=0.
$$
It holds for every c prime to three, positive or negative.
There are no other supported exponents by (5). The identity
of Laurent series holds for every v. Fourier inversion now
gives the vanishing of each inner sum separately.
Independence of the first $d+1$ powers in
[ROTATIONS §3](ROTATIONS.md) also holds after substituting
$Z^m$ and extending scalars to $k(Z)$: clear denominators and
split by exponents modulo m. Hence all the A vanish.

## Formal check

[Offset.lean](Offset.lean) with Lean 4.36.0 and Std checks
the arithmetic of §1. Its theorem `exactResidual` takes
a path of numerators over $3^r m$ with uniformly bounded
odd count and both m and the initial numerator prime to three.
It deduces a hit at zero, the exact odd count r and the full
carry identity for the initial numerator. The spatial estimate
and the rotation argument are written mathematics.
