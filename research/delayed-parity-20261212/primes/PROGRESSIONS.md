# Arithmetic progressions of consecutive prime clusters

**PROPOSED written theorem.** Assume the inputs of
[CLUSTERS](CLUSTERS.md) and
[Conlon, Fox and Zhao, *A relative Szemerédi theorem*,
Definition 2.2 and Theorem 2.4](https://arxiv.org/pdf/1305.5440v2).
The arithmetic calculation below verifies the linear forms
condition in this application. It includes parallel forms within
each translated tuple.

Use $T(2v)=v,\ T(2v+1)=3v+2$ on the positive integers and
the choices of component C, fixed $m\ge1$, admissible tuple
$\mathcal H\subset[0,D]$ of size k and other optional arms in
[CLUSTERS (2)–(3)](CLUSTERS.md#2-the-criterion). Fix $\ell\ge3$.
For some $c_1,c_2>0$ and every sufficiently large N, there are
at least
$$
             c_1 N^2/(\log N)^{k\ell}                             \tag{1}
$$
pairs of positive integers $(n,r)$ with $r\ge c_2N$ such that
all the intervals
$$
          [n+jr,n+jr+D]\subset[N,2N],\qquad 0\le j<\ell,
$$
meet the following requirements.

* The set of offsets of **all** primes in the interval is
  identical in the $\ell$ intervals and includes at least
  $m+1$ positions in $\mathcal H$. This gives $\ell$ copies
  of the same pattern of consecutive primes in C.
* At each of the $\ell$ starts the full requirements in
  CLUSTERS (2), including prescribed labels on the other
  arms, and the larger simultaneous neighborhoods in
  CLUSTERS §4 may be imposed. Agreement is required within
  each of those neighborhoods, separately.
* All primes dividing the product of the k translates at
  each of those starts exceed $N^a$ for some fixed $a>0$.

The prime offset pattern need not be specified in advance.
The gaps between the clusters may contain primes. For instance,
the result would place arbitrarily long arithmetic progressions
of equal-gap pairs of consecutive primes in the component of
a hypothetical failure. It does not force gap two.

## 1. A dense subset after selecting a small modulus

Put $L=\log N$. By CLUSTERS there is a set of $\gg N/L^k$
starts meeting the stated conditions on one interval, with
a common fixed-in-N choice of $a>0$ (decrease a for strictness).
Keep the most frequent pattern of prime offsets in $[0,D]$.
There are at most $2^{D+1}$ patterns, which costs only a
constant. Write $\mathcal B$ for the remaining set.

Take $w\to\infty$ arbitrarily slowly with
$w\le\log\log\log N$, and put
$$
       W=\prod_{p\le w}p,\qquad B=L\phi(W)/W .
$$
The number of possible classes of $\mathcal B$ modulo W
is at most $W\prod_{p\le w}(1-l_p/p)\ll W(\phi(W)/W)^k$,
with $l_p$ as in CLUSTERS. Choose a class $b\in[1,W]$
containing $\gg (N/W) B^{-k}$ elements of $\mathcal B$.
Thus $(b+h_i,W)=1$ for every i. Choose a prime M between
$10N/W$ and $20N/W$, and for $z\in\mathbb Z/M\mathbb Z$
write $\bar z$ for its representative in $[0,M)$. Then
$$
     A=\{z:W\bar z+b\in\mathcal B\},\qquad
                                |A|\gg M B^{-k}.                  \tag{2}
$$
All $\bar z$ in this set lie in $[0,M/4]$. The lower
constant is independent of the choice of w.

Take a smooth real $F$ supported on $[0,\delta]$ on the
nonnegative real axis with $F(0)=1$, where
$$
        0<\delta<\min\left(a,(10 k\ell 2^\ell)^{-1}\right).
$$
Write $C_F=\int_0^\infty (F'(u))^2\,du>0$, and use
$\lambda_F$ as in [LOCAL](LOCAL.md). On the cyclic group put
$$
       V(z)=(B/C_F)^k\prod_{i=1}^k
                         \lambda_F(W\bar z+b+h_i)^2.
$$
For $z\in A$ every divisor sum here equals 1. In particular
$f=(B/C_F)^k\mathbf1_A\le V$ and $\mathbb E f\gg1$ by (2).

## 2. Checking the repeated forms

We claim the following slightly more local version of the
linear forms estimate. Let $L_1,\ldots,L_t$ be any fixed
nonzero pairwise nonproportional integer linear forms in u
variables with $t\le\ell 2^{\ell-1}$. For any fixed polytope
$Q\subset[0,1]^u$ we have
$$
 M^{-u}\sum_{\substack{x\in[0,M)^u\cap\mathbb Z^u\\ x/M\in Q}}
                         \prod_{j\le t} V(L_j(x))
                  =\operatorname{vol}(Q)+o(1).                    \tag{3}
$$
In particular this applies to any sublist of the forms
$\sum_{i\ne j}(i-j)x_i^{(\omega_i)}$ in Definition 2.2 of
Conlon–Fox–Zhao, as their different omitted variables or
different choices of copies have different supports. It
also applies to the $\ell$ forms $x+jd$.

Subdivide the polytope by the finitely many hyperplanes at
which a representative changes, so within each piece the
$K=kt$ affine arguments of the divisor sums are
$$
        A_{ji}(x)=W(L_j(x)-M b_j)+b+h_i
$$
with fixed integers $b_j$ on that piece. The separate use
of b for the residue and $b_j$ for a wrap count will be
understood. Expand each square, writing the pair of
divisors as $d_s,d'_s$ with s ranging over the K arguments.
The lcm q of all divisors is at most $N^{2K\delta}$.
For any required congruences the normalized lattice count
on this piece equals the piece volume times their joint
density modulo q, with error $O(q/M)$. Indeed tile by
complete q-boxes and bound the volume of the boundary
strip of thickness $O(q/M)$ after rescaling. With at most
$N^{2K\delta}$ divisor choices, the total error including
normalization is $O(L^K N^{4K\delta}/M)=o(1)$.

We evaluate the sum of the density terms before the
normalization $(B/C_F)^K$. This is the Fourier calculation
of [Polymath, Lemma 4.1](https://arxiv.org/pdf/1407.4897v4)
with the following local changes. At $p\mid W$ there are no
roots. At $p>w$ each argument vanishes on a fraction $1/p$.
Two distinct arguments in the same group j cannot vanish
together, since $0<|h_i-h_{i'}|<p$ for large N. Arguments
in different groups vanish together on a fraction $1/p^2$
since a fixed nonzero two-column minor of the two forms
remains nonzero modulo p. Thus every local requirement
involving two or more distinct arguments has density
$O(1/p^2)$, even with all coincidences allowed in the divisor
expansion.

For completeness write
$F(y)=\int_{\mathbb R} e^{-(1+i\xi)y}\varphi(\xi)\,d\xi$ for
$y\ge0$, where $\varphi$ is rapidly decreasing by smooth
extension and Fourier inversion. Substitute this expression
with $y=(\log d)/L$ in all divisor sums for the density,
extending their range to all squarefree integers. One may
do this here after the finite lattice count, since F vanishes
outside its support. With
$z_s=(1+i\xi_s)/L,\ z'_s=(1+i\xi'_s)/L$, the local density
sum at $p>w$ including the Möbius and power factors is
$$
 1+\sum_s\frac{-p^{-z_s}-p^{-z'_s}+p^{-z_s-z'_s}}p+O_K(p^{-2}).
$$
The product with absolute values inside the sums is
$\ll_K L^{O_K(1)}$ by the Euler product at $1+1/L$,
justifying the interchange. Without absolute values the
product equals, uniformly in the frequencies,
$$
   (1+o(1))\prod_s
  \frac{\zeta_W(1+z_s+z'_s)}
       {\zeta_W(1+z_s)\zeta_W(1+z'_s)},
$$
where $\zeta_W$ omits primes dividing W. This follows by
comparison factor by factor with relative error $O_K(p^{-2})$.

Frequencies larger than $\sqrt L$ contribute a negligible
amount even after normalization by rapid decrease. In the
remaining region,
$\zeta_W(1+(1+i\xi)/L)=(1+o(1))B/(1+i\xi)$, by the pole
at one and $\sum_{p\le w}\log p/p=O(\log(2w))$. The same
applies with numerator parameter $2+i\xi+i\xi'$. Hence the
density sum is $(C_F/B)^K+o(B^{-K})$. In detail, each pair
of frequencies gives the integral against
$\varphi(\xi)\varphi(\xi')$ of
$(1+i\xi)(1+i\xi')/(2+i\xi+i\xi')$, which equals $C_F$
by integrating the product of the two derivatives over the
positive half line. Rapid decrease absorbs the polynomial
growth in the errors. This proves (3) after normalization
and summing the pieces.

## 3. Recovering progressions of integers

The relative Szemerédi theorem now gives
$$
       M^{-2}\sum_{x,d\bmod M}\prod_{j<\ell} f(x+jd)\ge c
$$
for all large N with $c>0$ independent of w. Throughout,
$j<\ell$ in this product begins at zero. By $f\le V$
and (3) with the two forms variables x and d, the
contribution with $d$ of absolute representative less than
$\epsilon M$ is at most $2\epsilon+o(1)$ for any fixed
$\epsilon>0$. Take $\epsilon<c/4$. Since all terms of the
progression lie in $[0,M/4]$ in the chosen representatives,
successive differences are in $[-M/4,M/4]$, so they are
identical as integers. Reverse the sequence if needed.
After lifting by $z\mapsto W\bar z+b$, this gives at least
$$
          \gg M^2 B^{-k\ell}
                      \gg \frac{N^2}{W^2 L^{k\ell}}
$$
distinct progressions of the required kind, with integer
step $r\ge 10\epsilon N$. The constants and lower bound on
the normalized step are independent of how slowly w grows.

Finally the $W^2$ loss is removable. If the ratio of the
count for $c_2=10\epsilon$ to $N^2/L^{k\ell}$ tended to zero
on a subsequence, choose w tending to infinity on it so
slowly that the ratio times $W^2$ still tends to zero.
The preceding argument applies to exactly this sequence
and contradicts the lower bound. This proves (1).
