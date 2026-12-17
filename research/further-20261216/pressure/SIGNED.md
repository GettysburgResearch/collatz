# A six-word local limit and every signed target at bias one third

**Proposed written theorem using [Edge](EDGE.md),
[Small](../bands/SMALL.md) and the finite digit sets in
[TripleDigits.lean](TripleDigits.lean).** We use the elementary
parts of [Landings](LANDINGS.md) and [Triads](TRIADS.md).
No conditional arithmetic input is needed here.

## 1. Statement

Write $D(w)=\sum_{i:w_i=1}2^i3^{\sum_{j>i}w_j}$ for a word
of length n, indexing from zero. Use six independent uniform
words with exactly k ones each, and put
$$
                  C=D_1+D_2+D_3-D_4-D_5-D_6 .
$$
There is a closed interval I containing $1/3$ in its interior
such that, for every fixed $R>0$, uniformly for $k/n\in I$
and $|h|\le R2^n$, the number of ordered solutions of $C=h$
is
$$
                   \boxed{\asymp_R\ 2^{-n}\binom nk^6}            \tag{1}
$$
for all sufficiently large n. With $k/n\to p$ in I, we have
the following more precise formula, uniformly over **all**
integers h:
$$
 2^n\Pr(C=h)=g_p(-3^{-k}h)\, H_p(h/2^n,h/2^n)+o(1).              \tag{2}
$$
Here $g_p$ is the continuous density on $\mathbb Z_2$ of the
signed sixfold sum of the law $\eta_p$ of starting values with
iid Bernoulli-p parities. On $G=\mathbb R\times\mathbb Z_3$,
$H_p$ is the continuous density of the signed sixfold sum
of the law $\mu_p$ of the reverse series
$$
          B=\sum_{i\ge1}\epsilon_i 2^{-i}
                           3^{\epsilon_1+\cdots+\epsilon_{i-1}}
$$
with fresh iid Bernoulli-p bits. Use Lebesgue measure on the
line and Haar probability on the compact groups. The factors
in (2) are **strictly positive everywhere**. At $p=1/3$ the
first factor lies between $.996$ and $1.004$ everywhere.

## 2. Grids with a real shift

Use the notation of Landings §§1–2. We claim its (1) at
$d=6$ for p near one third, with tightness in sixth norm at
the indices
$$
       3^k v=2^n\xi+3^k a\bmod 2^n .
$$
For a bounded mark on the last J bits and zero real shift,
this follows directly from Edge (2)–(3) at $p'=k/n$ by
dividing by the binomial atom of size $\gg n^{-1/2}$. The
pointwise limit and eventual separation of the indices follow
exactly as in Landings §2, using only
$0<\inf I\le\sup I<\log_3 2$.

Here is the change needed to handle the shift. Write
$L(m,b)=\|W_{m,b}\|_{\ell^6(\mathbb Z/2^m)}$ as in Landings
§4 with exponent six. Let $I_0$ lie strictly inside the interval
in Edge, and I strictly inside $I_0$, both containing $1/3$ in
their interiors. With $K$ the base-two binary relative entropy,
there are $\delta>0,C<\infty$ such that
$$
        L(m,b)\le C\,2^{(1-\delta)m K(b/m\mid p')}
                         \qquad(p'\in I).                        \tag{3}
$$
Take $L(0,0)=1$. For $b/m\in I_0$ the uniform bound on L
from Edge suffices. For $x=b/m$ outside $I_0$, choose the
endpoint q of $I_0$ between $p'$ and x. The unconditioned
law of binary starts at bias q has bounded Fourier sixth norm
by Edge (1), summing over all exact orders. Its restriction to
the words with b ones has no larger sixth norm. Indeed the
sixth power counts positive masses of congruences of two
three-term sums by orthogonality. On this grade the numerator
is obtained by an odd multiplier, so
$$
       \Pr_q(\operatorname{Bin}(m,q)=b)L(m,b)\ll 1 .
$$
Use the lower bound $(m+1)^{-1}2^{-mK(x\mid q)}$ for the
atom. The ratio $K(x\mid q)/K(x\mid p')$ is bounded strictly
below one by compactness and strict monotonicity, and the
denominator is bounded below away from zero. This absorbs
the polynomial and proves (3).

For clarity, the proof of Landings (5) works at the sixth
power by expanding three terms on each side of a congruence.
With r ones in the last j positions the grid norm for the
conditional law is at most $L(j,r)L(n-j,k-r)$, even after
inserting a mark of modulus at most one. Thus Landings (6)
and (3) bound the sixth norm of the j-th increment of the
real shift multiplier by
$$
 C\sqrt{1+j}\sum_r 2^{-\delta E}
                      \min(1,3^r2^{-j})\ll e^{-c j},
 \quad E=jK(r/j\mid p')+(n-j)K((k-r)/(n-j)\mid p').
$$
Omit a term of length zero. As in Landings, below a fixed
proportion strictly between $\sup I$ and $\log_3 2$ use the
minimum, and above it use the first entropy term. This proves
the required tightness by approximating with a bounded mark on
the last J letters, uniformly in the shift $0\le z\le1$.

Consequently the two series in Landings (1) at six converge
with the stated uniformity. In particular
$\widehat\mu_p\in L^6(\widehat G)$ by integration in z, and
the transform of the projection of $\mu_p$ to
$S=G/\mathbb Z_{\rm diag}$ belongs to
$\ell^6(\mathbb Z[1/3])$ by taking $z=0$. Fourier inversion
now gives (2) by the phase identity in Landings §5. The
binary factor has the indicated bound at one third by Small.
The bound $\sum_{\xi\ne0}|\widehat\eta_p(\xi)|^6<1/2$
persists on a smaller I by continuity at each level and the
summable bound of Edge (1). This proves binary positivity.

## 3. Positivity of the second factor

The argument here avoids pointwise assumptions on a
periodization. Write $\pi:G\to S$ for the quotient map.
Let $\sigma=\mu_p^{*3}$. By §2, $\sigma$ and its projection
have nonnegative square-integrable densities on G and S.
For L positive, let $J_L$ be the continuous density on G
of
$$
              81^L Z-Z',\qquad Z,Z'\ \text{independent of
              law }\sigma .
$$
Indeed multiplication by $81^L$ takes G onto an open subgroup,
and the scaled density is still square integrable. On S it is
an automorphism. The projected density of this difference
converges **uniformly** to 1 as $L\to\infty$. Its nonconstant
Fourier coefficients have absolute sum
$$
    \sum_{a\in\mathbb Z[1/3],\,a\ne0}
        |\widehat{\pi_*\sigma}(81^La)|
        |\widehat{\pi_*\sigma}(a)|\ \longrightarrow\ 0
$$
by approximation of the two square-summable sequences by
finite supports and eventual separation off zero.

The projected density is the sum of $J_L$ on every fiber, at
**each point** of S. To see this, use the convolution of the
two square-integrable densities on G as the representative
of $J_L$ everywhere. Split its integral into translates of
$[0,1)\times\mathbb Z_3$ by the diagonal integers. Summing
over the output fiber and using Tonelli gives exactly the
convolution on S of the two periodized densities. Those are
square integrable by the projection assertion and the
automorphism. At every fixed point their convolution is
independent of the chosen representatives by Cauchy–Schwarz.
Thus for one fixed large L there is a positive value of
$J_L$ above every point of S.

Set $A=256^L$. On the three positive tapes take outer blocks
of $8L$ bits, with four ones in each group of eight on each
tape. On the three negative tapes take all zeros in these
positions. The positive digit sum d runs through at least one
representative of every class modulo A, by the positive row of
[Triads §2](TRIADS.md) and iteration using that 81 is odd.
For instance with a new innermost block the new digit is
$256d+81^L d_1$ where $d_1$ runs through all residues modulo
256. These events have positive probability. Hence
$$
        J_L(x',z')>0\ \Longrightarrow\
        H_p((x'+d)/A,(z'+d)/A)>0 .                              \tag{4}
$$
The density inequalities hold everywhere by continuity and
the constant Haar scaling of the maps.

For $y\in S$ choose a lift $(x,z)$ and a positive point
$(x',z')$ of $J_L$ above $Ay$. Then $A(x,z)-(x',z')$ is a
diagonal integer. Choose d congruent to this integer modulo A.
By (4) there is a positive point of $H_p$ above y. By openness
of the projection, continuity and compactness of S there is
a common finite bound on the absolute real coordinate of a
positive lift for each y.

We can now propagate with the **same** outer grades on all
six tapes. Group them as $(+,+,-)$ and the negative of another
such triple. Use the mixed row of Triads §2 on the first and
digit zero on the second. With any number l of these eight-bit
blocks, every integer d with $|d|\le2\cdot256^l$ is available
by Triads §3. For $|x|<2$ and arbitrary trit z, take a bounded
positive lift of $256^l81^{-l}\pi(x,z)$, say $(u,v)$. Then
$$
           256^l(x,z)-81^l(u,v)
$$
is a diagonal integer in the indicated interval for l large.
Requiring the six blocks with that digit proves $H_p(x,z)>0$.
Finally use the mixed row at length nine and count six on
each tape. For the negative triple take digit zero, available
since the representative of zero modulo 729 in $[-402,402]$
must be zero. As in Triads §4 the real radius of positivity
increases from R to $(729R-402)/512$. Starting at 2 these
radii tend to infinity. This proves the claimed positivity.

If (1) failed, pass to a subsequence with $k/n\to p\in I$
and with all three arguments of the densities converging
in their respective compact sets. The right hand side of (2)
then tends to a finite strictly positive number. This proves
both bounds in (1).

The six words may be chosen freely subject to the count.
The theorem does not fix their final Collatz states, and
does not imply a local limit for the descendants of one
specified starting value.
