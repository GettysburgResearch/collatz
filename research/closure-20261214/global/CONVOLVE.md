# Uniform trit summability at every real frequency

**Proposed theorem using [PR 237, CLOCKS][C] with its sparse
pressure inputs, its endpoint in [MASKS](MASKS.md), and
[JOINT](JOINT.md).** Fix $0<p<1/2$,
including the critical tilt $p=1/3$ of [ATOMS](ATOMS.md).
Form the simultaneous real and trit intercepts $(B,Z)$ of
JOINT and use the same Fourier transform $\chi(s,\xi)$.
Then for every $1\le u<2$ satisfying
$(1-p)^2+3^{2/u}p^2<1$ we have
$$
                 \boxed{\displaystyle
                 \sup_{s\in\mathbb R}
                      \|\chi(s,\cdot)\|_{\ell^u}<\infty.}         \tag{1}
$$
In particular trit summability does not deteriorate even
at arbitrarily large real twists. This includes $u=1$ when $p<1/5$.
The proof balances the retained digit-list sizes over several
deterministic choices of omitted sub-blocks, then applies
Hölder and positive Fourier comparison. The range admits at
least one $u<2$ for every $p<1/2$.

Disintegrate the real law as $\mu_z=\mathcal L(B\mid Z=z)$
and denote the trit law by $\lambda$. For each fixed $A\ge0$
and some finite integer $q=q(p,A)$,
$$
       \boxed{\displaystyle
          \int_{\mathbb R}(1+\log(2+|s|))^A
             \left(\int |\widehat\mu_z(s)|\,d\lambda(z)\right)^q
                                                        ds<\infty.} \tag{2}
$$
In particular for $\lambda^q$-almost every tuple
$(z_1,\ldots,z_q)$ the additive convolution
$\mu_{z_1}*\cdots*\mu_{z_q}$ has a bounded continuous real
density vanishing at infinity. Its Fourier transform is
absolutely integrable, with finite expected absolute integral.
This follows directly by Tonelli and Fourier inversion.

The prescribed addresses here are independent. The theorem
does not settle the result for an arbitrary tuple, or for
repeated copies of a single random address. In the smoothing
of the joint distribution in JOINT only the sum of the trit
addresses was observed.

## 1. Clocks and omitted sub-blocks

Use the length-L iid clocks in [PR 237, TILTED §2][T], as
in MASKS §3. Each records the total grade r and the count h
in the first two bits in its digit convention. The scale
denominator is $M_0=2^L$ and the trit grade gives $Q=3^r$.
Write D for the integer digit, the numerator of the affine
intercept. For a fixed clock t its Fourier mask is
$$
          |\mathbb E(e(Dx)\mid t)|^2=f_t(x)s_t(x).
$$
Here $f_t$ comes from a digit list of $d_t=\binom{L-2}{r-h}$
integers distinct modulo $M_0$, with the mixed pair in one
fixed orientation. The independent swap gives $s_t$, either
one or $\cos^2(\pi 2^{L-2}x)$ in this convention. In particular
both masks have nonnegative Fourier coefficients. By monotonicity of
the norms and the strict parameter condition it suffices
to take u rational. Write $u/2=a/b$ for positive integers
$a<b$. Choose L large enough that
$$
         \mathbb E (Q/d^{a/b})^{1/u}<1.                         \tag{3}
$$
Indeed this follows from the estimate in MASKS §3.

Group K successive clocks into one new clock T. Use forward
order for assembling their numerators, writing
$$
 M=M_0^K,\qquad Q_T=\prod_{i<K}Q_i,\qquad
    D_T=\sum_{i<K} D_i M_0^i\prod_{i<j<K}Q_j.
$$
For each grouped clock choose b sets $I_j$ of retained
sub-block positions, $1\le j\le b$, so that each position
belongs to exactly a sets and
$$
   \prod_{i\in I_j} d_i
                  \ge M_0^{-1}\left(\prod_{i<K}d_i\right)^{a/b}.
$$
Indeed allocate each $\log d_i$ to the a lightest of b bins.
The spread never exceeds $\log M_0$, since between any two
bins where the lighter alone receives a new term, the spread
can at most grow to that term's size. On grouped clocks with
a single mixed pair and all other bits zero, the balance
inequality is automatic. Choose the assignments on those
clocks to ensure for each j some such clock retains the
mixed pair in $I_j$, taking $K\ge b$.

For each j form a modified digit law by setting $D_i=0$
outside $I_j$, retaining every multiplier. Its squared mask
$W_T^{(j)}$ is the product over $i\in I_j$ of
$f_{t_i}s_{t_i}$ evaluated at $M_0^i\prod_{i<l<K}Q_l$
times the given argument. It is of the form in CLOCKS.

* The f part is the squared mask for a list of
  $d_T^{(j)}=\prod_{i\in I_j}d_i$ digits distinct modulo M.
  Use the first differing position and oddness of the factors
  $Q_l$. If $Q_T=1$ the only digit is zero.
* The s part satisfies the dyadic test of CLOCKS by the
  preceding choice on grouped clocks with just one mixed
  pair. The multiplier on the swap argument is then a
  power of two and that clock has positive probability.
* Grade is nonconstant and $\mathbb E\log(M/Q_T)>0$ since
  $p<1/2$. For K large the balance gives
  $$
    \mathbb E(Q_T/d_T^{(j)})^{1/u}
       \le M_0^{1/u}\left(\mathbb E(Q/d^{a/b})^{1/u}\right)^K
          <1                                                     \tag{4}
  $$
  by (3). Crucially the loss $M_0^{1/u}$ is for the entire
  grouped block.

Write $W_T$ for the original squared mask of $D_T$. We have
the pointwise identity
$$
                     W_T^{u/2}
                          =\prod_{j=1}^b(W_T^{(j)})^{1/b}.         \tag{5}
$$
Each original factor occurs exactly a times.

## 2. Lifts at arbitrary starting phase

Take n grouped clocks in forward order with
$P=\prod_{i<n}Q_{T_i}=3^k$. Write
$$
       Q_{T_i} x_{i+1}=M x_i\bmod1,\qquad i=0,\ldots,n-1 ,
$$
and let $A_{n,j}(x_0)$ be the sum over **all** such lifts
of $\prod_{i<n} W_{T_i}^{(j)}(x_{i+1})$. For every fixed
clock string,
$$
                         A_{n,j}(x_0)\le A_{n,j}(0).              \tag{6}
$$
Indeed the trigonometric polynomials have nonnegative Fourier
coefficients. Summing each character over the permitted
preimages of $M x_i$ either kills it or gives $Q_{T_i}$
times a character of $x_i$. Iterate backwards as in
[PR 231, FINITE §3][F].

Moreover
$$
                         \sup_n \mathbb E A_{n,j}(0)^{1/u}<\infty. \tag{7}
$$
The all-zero lift contributes one. Group the rest by their
first nonzero step. Each shorter suffix starting there is
exactly a primitive sum in [CLOCKS §1][C] with moment parameter
u by (4), using MASKS §2 at parameter one when $u=1$.
The preceding zero phases contribute factors one.
Use subadditivity of the $1/u$ power and sum the rapidly
decaying bounds for all suffix lengths. This proves (7).

We now connect the initial phase with the real frequency.
The chronological numerator of the n grouped blocks is
$$
       D_{\rm tot}=\sum_{i<n} D_{T_i} M^i\prod_{i<j<n}Q_{T_j}.
$$
Given these clocks, the real and trit Fourier factor of
the finite prefix at arguments $s,\xi$ is
$$
            \Phi(s,\xi)=
          \mathbb E\big[e(D_{\rm tot}\theta)\mid T_0,\ldots,T_{n-1}\big],
       \qquad \theta=s/M^n+M^{-n}\xi .
$$
The trit division is in the character group. For characters
of order dividing P, put
$$
       x_{i+1}=M^i\prod_{i<j<n}Q_{T_j}\theta\bmod1,
                  \qquad x_0=P s/M^{n+1}\bmod1.
$$
These are precisely the lifts from $x_0$ as $\xi$ ranges
over the P characters. The last coordinates are distinct
by coprimality and the cardinalities agree. This calculation
is valid for every real s, with no condition on its size
relative to k.

Conditional independence of the digit choices, (5), Hölder
over the lifts and (6) give
$$
 \begin{aligned}
    \sum_{\operatorname{ord}(\xi)\mid P}|\Phi(s,\xi)|^u
      &=\sum_{\rm lifts}\prod_{i<n}W_{T_i}(x_{i+1})^{u/2}\\
      &\le\prod_{j=1}^b A_{n,j}(x_0)^{1/b}
       \le\prod_{j=1}^b A_{n,j}(0)^{1/b}.
 \end{aligned}                                                    \tag{8}
$$
Take the $1/u$ power and expectation. Hölder over the clock
strings and (7) give a bound independent of s and n.

In the infinite series use the first n grouped blocks in
inverse order. The clocks in forward order still have the
iid law. Given them, the remaining transform depends only
on their product multiplier, so has modulus at most one and
factors from the conditional prefix transform. For each fixed
m the triangle inequality and (8) bound the norm of $\chi$
on the first m trits by
$$
                     C+3^{m/u}\Pr(k<m).
$$
Here we bounded the conditional transform by one on the
exceptional clocks. Send n to infinity and then m to infinity.
This proves (1).

## 3. Real fibres

Write $f_s$ for the trit density relative to probability Haar
of the complex measure $\widehat\mu_z(s)\,d\lambda(z)$.
This exists since the trit law has a density by (1) at zero
or by MASKS. Its trit Fourier coefficients are $\chi(s,\xi)$.
Thus
$$
       \int |\widehat\mu_z(s)|\,d\lambda(z)
                  \le\|f_s\|_{L^2}
                      =\|\chi(s,\cdot)\|_{\ell^2}.
$$
Fix a sufficiently large d for the desired logarithmic
weight A in JOINT (2). In Hölder interpolation write
$1/2=\theta/u+(1-\theta)/d$. Then
$$
   \|\chi(s,\cdot)\|_{\ell^2}^{d/(1-\theta)}
                          \ll \sum_\xi|\chi(s,\xi)|^d
$$
by (1). Integrate with weight $(1+\log(2+|s|))^A$ and
use JOINT. Rounding up $d/(1-\theta)$ on the left of (2)
is harmless since each conditional characteristic function
has modulus at most one. This proves (2).

There is also a uniform real Fourier decay estimate averaged
over the trits. By (1) and JOINT (1),
$$
      \|\chi(s,\cdot)\|_{\ell^2}
           \ll (1+\log(2+|s|))^{-\delta(1-u/2)} .
$$
These are estimates in a norm over the trits. They leave
individual addresses such as $-2$ open.

[check_convolve.py](check_convolve.py) checks the finite support
balancing and lift enumeration identities.

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md

