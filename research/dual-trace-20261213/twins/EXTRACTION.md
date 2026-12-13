# Quadratic readings independent of the high coefficients and common Collatz future

**Proposed written theorem.** We use the minor-arc estimate of
[TWIST](TWIST.md), including its inputs from Lichtman, and the
row and merger estimates in [ROWS](ROWS.md) and [README](README.md).
This conclusion concerns **all** high coefficients jointly with
the future. A lower bound on their combined support gives a
matching threshold up to a diverging additive margin.

Take a fixed power q of an odd prime p with
$\log_2 q\ge720$ and $\sqrt q>1200 e p$, for example $3^{512}$.
Let n be large and
$$
    100\log_q(2n)\le m=o(K),\qquad
    K=\lfloor c_q n/\log(2n)\rfloor
$$
as in README. In a monic polynomial $F=T^n+\sum_{i<n} f_i T^i$
write $H$ for the row obtained by setting the lowest m coefficients
to zero. Select two m-vectors
$$
        A=(f_0,\ldots,f_{m-1}),\qquad
        B=(f_{\lfloor n/2\rfloor},\ldots,f_{\lfloor n/2\rfloor+m-1}).
$$
Identify each independently by a fixed linear isomorphism with
$\mathbb F_{q^m}$. Let $0\le d\le m$ and fix a surjective
$\mathbb F_q$-linear map $\pi:\mathbb F_{q^m}\to\mathbb F_q^d$.
The reading is
$$
                             Z(F)=\pi(A B).                         \tag{1}
$$
All the choices can vary with n but are made before sampling F.

Read the integer address
$X(F)=1+\sum_{i<n} b(f_i)q^i$ with **any** digit bijection b
fixing zero. For the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$
put $Y(x)=(Q_K(x),T^K x)$, with $Q_K$ the odd count in those
K steps. The polynomial indeterminate and the map are denoted
by the same letter only in their respective contexts.

## 1. One prime

For uniform F among monic irreducibles of degree n we have
$$
 d_{\rm TV}\left(\mathcal L(H,Z(F)),\
              \mathcal L(H_*,U)\right)\ll_q \sqrt{n q^{d-m}},     \tag{2}
$$
where $H_*$ is uniform over **all** high rows and U independent
uniform on $\mathbb F_q^d$. In fact the comparison holds in
mean square of the relative densities, with squared bound
$O_q(n q^{d-m})$. Conversely the TV distance is at least
$1-(1+o(1))q^{m-d}/n$ by support alone: there are at most
$(1+o(1))q^n/n$ samples and $q^{n-m+d}$ target pairs.
Hence the threshold for this distance is $d=m-\log_q n$
up to diverging additive margins.

There is a joint version. The TV distance from
$$
     (H,Z(F),Y(X(F)))\quad\text{to}\quad
                      (H_*,U,Y(X(H_*)))
$$
is
$$
              O_q\left(\sqrt{n q^{d-m}}+\sqrt{(m+1)/K}\right).      \tag{3}
$$
In particular after omitting H one can take the comparison law
to be an independent uniform reading and the actual Y of a
uniform ordinary integer $1\le x\le q^n$, with the same error.
Y allows inspection of all later states, not just a fixed number.

### Proof

Use $w=n\mathbf1_{\rm irreducible}$ and let H in expectations
be uniform over all rows. Put $R(H)=\mathbb E_A w(H+A)$
using A also for its low polynomial. By [ROWS (3)](ROWS.md)
$$
    \mathbb E_H(R-1)^2\ll_q n q^{-m},\qquad
    \mathbb E_H R=1+O_q(q^{-n/2})                                 \tag{4}
$$
since $m=o(n)$. For a nontrivial character $\chi$ on the output
space use the Fourier coefficient
$$
               C_\chi(H)=\mathbb E_A w(H+A)\chi(Z(H+A)).
$$
Its squared norm is exactly
$$
 \mathbb E_{h\in V_m}\mathbb E_{F\in M_n}
                  w(F)w(F+h)\chi(\pi(h B)).                       \tag{5}
$$
Indeed the sign of h amounts to ordering the two low vectors.
Here h is identified using the same isomorphism as A. The
$h=0$ term including its probability contributes $nq^{-m}
(1+O_q(q^{-n/2}))$. For every other h the character in B is
nonconstant, by bijectivity of multiplication by h and
surjectivity of $\pi$.

Any nonzero functional on this middle block has index at least
$n/4$ in [TWIST (1)](TWIST.md) for large n. In fact write
$u=\lfloor n/2\rfloor$ and let i be the **first** nonzero
coefficient position of the functional. If a nonzero polynomial
G has degree $e\le r<n/4$, the test $G T^{i-e}$ pairs nontrivially
with the functional, and $0\le i-e<n-r$ since $m=o(n)$.
Consequently [TWIST (2)](TWIST.md) applies at $\rho=1/4$ to
every off-diagonal term of (5). We get, uniformly in the
nontrivial character,
$$
             \mathbb E_H |C_\chi|^2
                 =n q^{-m}(1+O_q(q^{-n/2}))+O_q(q^{-\epsilon n}).
                                                                    \tag{6}
$$
Parseval over the output space, using (4) for the zero
frequency and dividing w by its overall mean, proves (2).
The proof shows the same if AB in (1) is replaced by any
bilinear map for which each fixed nonzero first argument
gives a surjection onto the output.

For (3) the single-prime row replacement from
[README, proof](README.md#proof) gives
$Y(X(F))=Y(X(H))$ outside probability $O_q(\sqrt{(m+1)/K})$.
This equality costs no factor depending on d even for a joint
test of the reading and the future. Apply (2) and then use
the unweighted row replacement if discarding the high row.

## 2. Many primes in the same row

Choose a uniform ordered s-tuple $F_1,\ldots,F_s$ of monic
degree-n irreducibles sharing one high row, with repetitions
allowed. This samples rows proportionally to the s-th power
of their prime counts. Let $Z_i=Z(F_i),\ Y_i=Y(X(F_i))$.
For $s\ge1$ the joint law of
$$
              (H,(Z_i)_{i=1}^s,(Y_i)_{i=1}^s)
$$
has distance from the comparison law
$$
           (H_*,(U_i)_{i=1}^s,(Y(X(H_*)))_{i=1}^s)
$$
at most
$$
  O_q\left(s\sqrt{(m+1)/K}+s\sqrt{n q^{d-m}}
                      +s n^{s-1}\sqrt{n q^{-m}}\right),             \tag{7}
$$
where the $U_i$ are independent uniform and independent of
$H_*$. The bound is intended for the range where it is small.
With $m=\lfloor n^{1/3}\rfloor$ and
$d=\lfloor m-3\log_q n\rfloor$, one may take
$s=\lfloor m/(4\log_q n)\rfloor$ and the error tends to zero.
The same example can require distinct primes.

Indeed $0\le R\le n$, whence
$\mathbb E|R^s-1|\le s n^{s-1}\mathbb E|R-1|$.
This and (4) give the third error for replacing the high row
by a uniform one. Conditional on the row, all s low vectors
are independent uniform choices among prime completions.
On empty rows assign any conditional laws. The average over
uniform rows of the conditional one-prime TV errors relative
to the uniform reading and deterministic future is bounded by
(3) plus the marginal error of the high row, by the triangle
inequality. Summing these errors proves (7).
For the stated example the probability of any repeated reading
is $o(1)$ by (7) and $\binom s2 q^{-d}=o(1)$ in the comparison
law. Repeated primes are a subset of this event.

Thus numerous prime addresses can have essentially independent
quadratic readings and yet share exactly the same future after
K with probability tending to one. The estimates do not supply
the missing law of that future in the ordinary convergence
problem. Also the shifts between these primes are random. This
is not an asymptotic for a prescribed list of prime translates.
