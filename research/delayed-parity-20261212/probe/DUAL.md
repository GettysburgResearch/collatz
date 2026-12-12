# Terminal characters and an average over slopes

This note derives the form of
[PR 233, WIENER §§1–5](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md)
used in [Reflection](REFLECTION.md). The blocking argument is due to
that source. We keep arbitrary primitive terminal characters and
the common frequency coset within each grade. This lets the
slope-averaged majorant be independent of the terminal precision.

Use binary Haar $x$, shortcut T and count $Q_L$ as there. Put
$e(u)=\exp(2\pi i u)$. For $b\ge1$ and j odd define
$$
 F_{q,j}(x)=1_{Q_L(x)=q}\, e(j T^Lx/2^b).
$$
Residues in phases are taken modulo the indicated denominator.
For odd a modulo $2^{L+b}$ and fixed odd $j,k$, put
$$
 B(a)=\sup_{c\in\mathbb Z_2}\sum_{q,r=0}^L
             |\mathbb E_x F_{q,j}(x)F_{r,k}(ax+c)|.
$$
Then for an absolute $\rho<1$,
$$
     0\le B(a)\le1,\qquad
     \mathbb E_{a\text{ odd}}B(a)\ll 2^{-b}\rho^{2L}.               \tag{1}
$$
The expectation is uniform. Over the powers of 3 modulo $2^{L+b}$
the estimate holds with at most a factor two more by the order
of 3. The proof also works with complex conjugation on one arm
by negating its character.

## 1. Fixed terminal grade

Normalize finite Fourier transforms by the group order. A shift
of x by $2^L$ preserves grade q and adds $3^q$ to the output.
Thus $\widehat F_{q,j}(l)$ vanishes unless
$l\equiv 3^q j\bmod 2^b$. On this coset write
$\chi_l(w)=e(lw/2^{L+b})$ for $w\in\mathbb Z[1/3]$ with denominators
interpreted by modular inversion. For a word w let $C_w$ be the
ordinary affine numerator correction and $q(w)$ its grade.
On its input residue,
$$
        e(jT^Lx/2^b)\overline{\chi_l(x)}
                    =\chi_l(3^{-q}C_w).
$$
There are $2^L$ possible l for the fixed q. In the notation of
WIENER (3) this gives
$$
    \widehat F_{q,j}(l)=2^{-L/2}P_L(\chi_l)_{0,q}
    \quad (l\equiv3^q j\bmod 2^b).
$$
The $2^L$ characters are exactly the lifts of
$u(w)=e(3^q j w/2^b)$ by $2^L$. Applying WIENER (11) to
the unit vector at q, and absorbing the linear grade count in
the base of the exponential, yields
$$
               \sum_{q,l}|\widehat F_{q,j}(l)|
                              \ll 2^{L/2}\rho^L.                    \tag{2}
$$
The choice of u may change with q because the contraction is
uniform in u. For each slope the correlation sum is bounded by
$\sum_{q,r,l}|\widehat F_{q,j}(-al)|\,|\widehat F_{r,k}(l)|$.
For each odd l multiplication permutes the odd residues. Divide
the product of the two bounds (2) by $2^{L+b-1}$. This proves
the average in (1). Partitioning by the two counts gives the
trivial bound one.

## 2. Why the contraction is uniform

Here are details to make (2) auditable without an assumption
about decay already at any fixed frequency. They specialize the
preceding cited source to the finite dyadic phases needed here.

For a finite vector v on integer indices set
$$
 (P_m(\chi)v)_e=2^{-m/2}\sum_{w:\,|w|=m}
                 \chi(3^{-e-q(w)} C_w)\,v_{e+q(w)}.
$$
Expanding the numerator correction of concatenated words gives
$P_{m+l}(\chi)=P_m(\chi)P_l(\chi^{2^m})$.
Fix the lower character $u=\chi^{2^m}$, and average uniformly
over the $2^m$ dyadic lifts. For each e, $W_e=(P_m(\chi)v)_e$
is the normalized Fourier sum of the length-$2^m$ sequence
$$
           v_{e+Q_m(x)}u(3^{-e-Q_m(x)}T^m x)
$$
against $\overline{\chi(3^{-e}x)}$, using $0\le x<2^m$.
Over the lifts these phases are an orthogonal Fourier basis.
When shifted by $2^m$, the sequence gains $u(3^{-e})$,
which is canceled by the multiplier. Parseval consequently gives
$$
 \mathbb E\sum_e |W_e|^2=\|v\|_2^2,\quad
 \mathbb E\sum_e |(1-\chi(d3^{-e}))W_e|^2
                      \le4 A_d(m)\|v\|_2^2.                        \tag{3}
$$
Indeed take a difference with the shift by d before the transform,
including the phase when the shift wraps around. If $x,x+d$
have equal count and state at m, that difference is zero.
Otherwise summing its squared magnitude over e costs at most
$4\|v\|_2^2$. The proportion of unequal inputs is $A_d(m)$.

For $1\le d\le m^2$ the scalar estimate
[PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
gives $A_d(m)\ll\sqrt{\log(2m)/m}$. This is the only
probability input to the contraction. In particular, no theorem
about ordinary Collatz convergence is used.

Partition the integers into fixed blocks of
$k=\lceil\log^2 m\rceil$ successive indices, using a large
absolute m. The norm is the sum of Euclidean norms on blocks.
Take a vector v on one block with Euclidean norm one.
There are at most $m+k$ output rows. A row where
$\chi(3^{-e})$ has angle within $1/m^2$ of zero in turns has
probability at most $2/m^2+2/2^m$. Their expected sum norm
is at most $\sqrt{(m+k)(2/m^2+2/2^m)}$ by (3).
For all other rows, average the second estimate of (3) over
$1\le d\le m^2$. Geometric summation gives a multiplier of
at least one. Their expected squared Euclidean norm is therefore
$O(\sqrt{\log m/m})$.

Keep as central the rows within $3\sqrt{m\log m}$ of the
input block shifted by $-m/2$. They occupy
$O(1+\sqrt{m\log m}/k)$ blocks. The expected block norm on
the central rows outside the small-angle set is thus
$O((1+\sqrt{m\log m}/k)^{1/2}(\log m/m)^{1/4})=o(1)$.
For the remaining noncentral rows the first Parseval calculation
row by row gives expected total squared norm bounded by
$\Pr(|\mathrm{Bin}(m,1/2)-m/2|>3\sqrt{m\log m})\le2m^{-18}$.
The $m+k$ bound on the number of rows suffices.

This gives a contraction by $1/2$ for m sufficiently large,
uniformly in u and the input block. Sum by the triangle inequality
over input blocks. A shorter last step costs at most a fixed
constant by (3) and the bounded output support per block.
Iterating with the character of lower conductor fixed before
each lift gives the exponential bound on the expected block
norm used in (2).
