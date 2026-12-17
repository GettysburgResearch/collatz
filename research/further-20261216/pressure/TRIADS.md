# Positivity for three integer numerators at every interior target

**Proposed written theorem.** Under the inputs of
[Central](CENTRAL.md), fix three prescribed odd counts
$|k_i-n/2|\le A\sqrt n$ and take independent uniform length-n
words at those counts. Write $D_i$ for their numerator integers
as in [Grades](GRADES.md). For each fixed $R>0$,
$$
 \boxed{\quad
    \Pr(D_1+D_2-D_3=h)\asymp_{A,R}2^{-n}
          \qquad (h\in\mathbb Z,\ |h|\le R 2^n).
       \quad}                                                     \tag{1}
$$
For each fixed $0<\delta<R$ the same estimate holds for
$D_1+D_2+D_3=h$ on $\delta 2^n\le h\le R2^n$.
All estimates are uniform for n sufficiently large. For example
the number of **exact zero** sums $D_1+D_2-D_3=0$ is of order
$4^n/n^{3/2}$, for every one of the indicated count triples.

The new step beyond Central (2) is strict positivity throughout
the interior of the support on the product group. We use both
real and ternary coordinates at once. The short block assertions
in §2 have [Lean proofs](TripleDigits.lean). Positivity, the
local limit and the transfer from the earlier papers are written
arguments. This proof does not rely on numerical lower estimates
of any infinite Fourier series.

## 1. A bounded real representative with positive density

Use $G=\mathbb R\times\mathbb Z_3$, the diagonal integer
quotient $S=G/\Delta\mathbb Z$, and projection $\pi$. Denote
by $\mu$ the joint fair intercept law. Fix a sign pattern
$\sigma=(+,+,\pm)$, write H for the continuous density of
the signed sum of three independent copies on G given by Central,
and g for its projected density on S. By
[Three Numerators (6)][three] we have $\min g>0$.
We need some $C<\infty$ such that
$$
   \forall y\in S\quad\exists (x,z)\in\pi^{-1}(y):
                  \quad |x|\le C,\qquad H(x,z)>0.              \tag{2}
$$
An almost everywhere periodization would be insufficient at
this step. Here is a uniform tail argument.

For the first j outer letters of one series, write q for
the grade, $p_j(q)=2^{-j}\binom jq$, and $\nu_{j,q}$ for
the projected subprobability at that grade. On the discrete
dual $a\in\mathbb Z[1/3]$ of S write $a=v+2^j b$ with
$0\le v<2^j$ integral and $b\in\mathbb Z[1/3]$. Use the
Fourier sign of [Landings](LANDINGS.md). The prefix factor of
the transform of $\nu_{j,q}$ is $p_j(q)W_{j,q}(v)$. The tail
factor uses the parameter $3^q a/2^j=3^q b+3^q v/2^j$.
Its dyadic summand has zero trit fractional pairing with any
trit integer. Consequently, as b varies, the sum of cubes of
the absolute tail factors is bounded by an absolute constant
by Central (1) for real shift $3^q v/2^j$ reduced to $[0,1)$.
Indeed $3^q b$ runs through the entire dual, and an integer
change of real shift is absorbed by reindexing the dual.
By the distinct-numerator Parseval identity and $|W|\le1$,
$$
             \|\widehat\nu_{j,q}\|_3^3
                       \ll p_j(q)^3\sum_v |W_{j,q}(v)|^2
                        =p_j(q)^2 .                             \tag{3}
$$
Hölder with two unrestricted projected laws, also having
Fourier transforms in $\ell^3$ by Central (1), shows that the
projected triple law restricted to this one event has a
continuous density bounded by $O(p_j(q)^{2/3})$, with either
sign for any summand.

Choose $1/2<\beta<\log_3 2$. Except on a union of events
$q_j>\beta j$ over $j\ge L$ on one of the three tapes, the
absolute real sum is bounded by a constant $C_L$. Indeed
each series is bounded by the finite initial sum plus a
geometric tail. By (3) and binomial large deviations the
projection of the omitted part has density bounded almost
everywhere by $O(e^{-cL})$. Choose L large so this is less
than $\min g/2$. Multiply H by a continuous real cutoff
equal to one on $[-C_L,C_L]$, zero outside $[-C_L-1,C_L+1]$
and valued in $[0,1]$. The periodization of this product is
continuous, as it is locally a finite sum. It is at least
$\min g/2$ almost everywhere and hence everywhere. This proves
(2).

[three]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/THREE_NUMERATORS.md

## 2. Two short digit sets

Write $D_{n,k}^\pm$ for the set of the integers
$D_1+D_2\pm D_3$ with **all three** counts equal to k at
length n. Equality of these auxiliary counts is used only
for propagation of the limiting density. We need four finite
inclusions.

| Set | Included integers | Lean theorem |
| --- | --- | --- |
| $D_{8,4}^-$ | $[-593,593]$ | mixed_first |
| $D_{8,4}^+$ | $[431,1489]$ | positive_first |
| $D_{9,6}^-$ | A representative in $[-402,402]$ of each class modulo 729 | mixed_second |
| $D_{9,6}^+$ | $[4039,4767]$ | positive_second |

[TripleDigits.lean](TripleDigits.lean) verifies explicit
witnesses for all four rows by kernel reduction in Lean 4.26.0.
Each unsigned word is encoded with its last chronological bit
in the units position. Removing that bit e from an n-bit
word gives the numerator recursion
$D_n=3^e D_{n-1}+2^{n-1}e$. Thus the recursion in that file
computes exactly the numerator used here.

If $H(x,z)>0$ then for every $d\in D_{n,k}^\pm$ of the
matching sign we have
$$
        H((3^k x+d)/2^n,(3^k z+d)/2^n)>0 .                       \tag{4}
$$
Indeed fix one choice of the three outer blocks giving that
digit. This event has positive mass, and the remaining tails
are unrestricted independent series. The image map on G
is a homeomorphism onto an open subgroup translate, with
constant positive Haar scaling. The resulting lower bound on
continuous densities holds throughout that translate.

## 3. Covering an initial real interval

Put $B=256,\ Q=81$. For L consecutive eight-letter blocks each
of grade four, write
$$
        \widetilde d_L=d_L-c(B^L-Q^L),\qquad
                 c=0\text{ in the mixed case},\quad c=4
                              \text{ in the positive case}.
$$
All integers in $[-2B^L,2B^L]$ in the mixed case, and in
$[-B^L,3B^L]$ in the positive case, occur as $\widetilde d_L$
for $L\ge1$. Indeed at $L=1$ subtract 0 or 700 from the
appropriate row of the table. With an extra innermost block
we have
$$
           \widetilde d_{L+1}= B\widetilde d_L+Q^L\widetilde d_1 .
$$
Given a target d for the left side, choose $\widetilde d_1$
of the same weak sign as d with
$Q^L\widetilde d_1\equiv d\bmod B$ and
$|\widetilde d_1|\le255$. This is possible by coprimality
and the table. If subtraction preserves the sign, the desired
$\widetilde d_L$ lies in the induction interval by division
by B. If it crosses zero, its absolute value is at most
$255Q^L/B<B^L$, also sufficient.

Fix any $(x,z)$ with $-2<x<2$ in the mixed case or $3<x<7$
in the positive case. On the quotient S multiplication by
three is an automorphism, as is seen on its dual. Apply (2)
to $(B^L/Q^L)\pi(x,z)$, obtaining a point $(x',z')$ with
$|x'|\le C$ and $H(x',z')>0$. Then
$$
                   B^L x-Q^L x'= B^L z-Q^L z'=d_L
$$
in the sense of a common diagonal integer. For large L the
required adjusted digit lies inside the appropriate interval,
since $Q/B<1$ and $x'$ is bounded. Thus (4) proves positivity
for these open real intervals at **every** trit coordinate.

## 4. Expansion in the real coordinate

Set $\lambda=729/512>1$. If the mixed density is positive
for $|x|<R$ and all z, it is also positive for
$$
                      |x|<\lambda R-402/512 .
$$
Indeed choose a digit in the third row of the table congruent
to $512z\bmod729$. The inverse point in (4) is integral at
three and has real absolute value less than R. At $R=2$,
the new radius is strictly larger since $2\cdot217>402$.
Iteration gives positivity everywhere.

For the positive density use $I_0=(3,7)$, and replace an
interval $(a_j,b_j)$ by
$$
            (a_{j+1},b_{j+1})=
              \left(\lambda a_j+\frac{4767}{512},
                    \lambda b_j+\frac{4039}{512}\right).
$$
The last row of the table supplies every trit class and proves
positivity on each such interval. Dividing by $\lambda^j$,
the limiting endpoints are $3+4767/217$ and $7+4039/217$,
strictly ordered since $4\cdot217>728$. Requiring initial
zeros on all three tapes preserves positivity when dividing
both coordinates by any power of two. The fractional parts of
$j\log_2\lambda$ are dense by irrationality. Thus for any
$x>0$ there are large j and nonnegative l with
$2^l x\in(a_j,b_j)$, by using a fixed closed subinterval
inside the limiting interval. Positivity follows for all
$x>0$ and every z.

Take the positive minimum and finite maximum on the indicated
compact real intervals times $\mathbb Z_3$ in Central (2).
This proves (1) and the assertion for three plus signs.

The result counts three independent tapes with a single
additive equation. It leaves open forcing a given tape among
them or prescribing an entire positive forward orbit.
