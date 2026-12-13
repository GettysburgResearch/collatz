# A local limit on the entire binary grid for four Collatz numerators

**Proposed written theorem.** For an n-bit word w written with the
outermost letter first define
$$
       C_n(w)=\sum_{i=0}^{n-1} w_i2^{n-1-i}3^{\sum_{j<i}w_j}.
$$
Thus a chronological shortcut itinerary read in reverse gives
$2^n x_n=3^q x_0+C_n(w)$, where $q=|w|_1$. In this note the
words are independent and uniform with all counts allowed.
Use $S=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z$,
$\tau(a/2^n)=\pi(a/2^n,a/2^n)$, and $\nu$ the projected joint
stationary law as in [SOLENOID](SOLENOID.md).

Let $C_1,\ldots,C_4$ be four independent samples of $C_n(w)$ and
let $g$ be the continuous density of $\nu^{*4}$ against Haar
probability. Then
$$
 \boxed{\quad\sup_{a\bmod 2^n}
  \left|2^n\Pr(C_1+C_2+C_3+C_4\equiv a\bmod 2^n)
                      -g(\tau(a/2^n))\right|\longrightarrow0 .\quad}   \tag{1}
$$
In particular **every** a has between $c\,2^{3n}$ and $C\,2^{3n}$
representing ordered quadruples for all large n, with absolute
positive constants. The limit and both bounds also hold for
$C_1+C_2-C_3-C_4$ with the corresponding density. At zero this gives
$$
   2^n\Pr(C_1+C_2\equiv C_3+C_4\bmod 2^n)
                 \longrightarrow \sum_{r\in\mathbb Z[1/3]}|f(r)|^4,    \tag{2}
$$
where f is the transform in SOLENOID. Thus even the two-sample
collision probability has no growing logarithmic factor.

The limit is an evaluation on the whole real and ternary solenoid.
The ternary coordinate in $\tau(a/2^n)$ is essential to the
Fourier indexing. This argument does not assert a pointwise bound
for one numerator. For that law there are exact multiplicities
from different counts and zero entries. Nor does it permit four
evaluations on the same word.

## 1. What has to be shown

Put $\phi_n(a)=\mathbb E e(a C_n/2^n)$ on $\mathbb Z/2^n$,
$e(x)=\exp(2\pi i x)$. For $r\in\mathbb Z[1/3]$ use the notation
$\phi_n(r)$ for reduction of r modulo $2^n$ and define
$H(r)=\log_2(2\cdot3^m+|J|)$ for $r=J/3^m$ in lowest terms.
Then $\phi_n(r)\to f(r)$ at each fixed r by convergence of the
joint series. Indeed the character $\chi_r$ on the solenoid at
$\tau(C_n/2^n)$ reads precisely $e([r]_{2^n}C_n/2^n)$.

We will show tightness to the fourth power,
$$
   \lim_{L\to\infty}\limsup_{n\to\infty}
   \sum_{\substack{a\bmod2^n\\
          a\ne [r]_{2^n}\ \text{for all }H(r)\le L}}|\phi_n(a)|^4=0.  \tag{3}
$$
Finite inversion now proves (1). The omitted part on the
solenoid side is bounded by $\sum_{H(r)>L}|f(r)|^4$, tending
to zero by SOLENOID, and the finitely many retained r are
eventually distinct on the finite side. Reflection simply
conjugates factors. The upper and lower bounds use the strict
positivity proved in SOLENOID.

Here and below we have the energy estimate
$$
                  \sum_{a\bmod2^k}|\phi_k(a)|^2\ll\sqrt{k+1} .       \tag{4}
$$
At each count q the numerators are distinct modulo $2^k$.
Its contribution to the transform has squared norm
$2^{-k}\binom kq$. Sum the norms as in
[TWO_COPIES §1](TWO_COPIES.md). This applies with the same
bound when each count q has a multiplier of modulus at most one.
Also the density of $C_k$ relative to the uniform law is bounded
by $k+1$, one representative per count.

## 2. Spaced powers of three in the finite group

Let a be odd. For J an interval of consecutive nonnegative integers
of length at most $k/4$, and every fixed $\epsilon>0$,
$$
            \sum_{q\in J}|\phi_k(3^q a)|^2\ll_\epsilon k^\epsilon.  \tag{5}
$$
We give the argument for large k. Split q into a fixed number of
classes modulo b, with $3^b>4h$ and $h>1/\epsilon$ a fixed integer.
In each class a sum of h frequencies minus h others can vanish
modulo $2^k$ only on the diagonal. Divide by a and by the smallest
power of three. The resulting integer has size at most
$2h3^{k/4}<2^k$, and its largest uncancelled term dominates the
rest. Hence under uniform measure the $2h$-th moment of a
trigonometric polynomial with these frequencies and coefficient
square sum one is $O_h(1)$ by the diagonal expansion. For the
law of $C_k$ this costs an additional factor $k+1$.
Hölder and duality prove (5).

## 3. Tightness by a count-resolved estimate

The previous §3 of this file made an invalid application of (5).
After splitting t outer letters the character on the remaining
numerator has denominator $2^n$, even though only $n-t$ letters
remain. The replacement proof is in
[ALL_COUNTS §§1–4](ALL_COUNTS.md). Its only inputs from the
present file are definitions and the elementary observations
in §§1–2. In particular it does not use tightness or the local
limit. It works with the true denominator, gives a rational
alternative to spacing, and uses per-count Parseval on the
full grid to handle errors on exponentially long subgroups.

Sum the vector in ALL_COUNTS (2) along the count axis to obtain
$$
       \|\phi_n-F_n\|_4\ll n^{-c}
$$
with $F_n([r]_{2^n})=f(r)$ on $H(r)\le n^{.58}$ and zero
elsewhere. This proves (3) by the summability in SOLENOID.

## 4. Two and three samples

Tightness (3) holds with a slightly smaller power $p=4-\epsilon$.
Indeed this holds for f by SOLENOID. The difference $\phi_n-F_n$
has second norm $O(n^{1/4})$ by (4) and SOLENOID (2), so its
p-norm tends to zero by interpolation for sufficiently small
$\epsilon>0$. In particular there is no need for spacing at
the reduced denominator.

For $j=2,3$, put $s_j=p/(p-j)$. The normalized counts of j-sums
$$
              h_{n,j}(a)=2^n\Pr(C_1+\cdots+C_j\equiv a\bmod2^n)
$$
have bounded normalized $L^{s_j}$ norms, with $s_2>2$ and $s_3>4$.
More precisely, let
$$
       P_{L,j}(s)=\sum_{H(r)\le L} f(r)^j\overline{\chi_r(s)} .
$$
Then
$$
        \lim_{L\to\infty}\limsup_n
       \|h_{n,j}(a)-P_{L,j}(\tau(a/2^n))\|_{L^{s_j}(da/2^n)}=0.  \tag{12}
$$
Indeed apply Hausdorff–Young on the finite groups using power p
tightness, and on each finite list use convergence of coefficients.
On S the polynomials converge in $L^{s_j}$ to the density of
$\nu^{*j}$. This is an approximation by continuous functions.
It requires no pointwise choice of the limiting density on the
countable union of grids.

Uniform counting measure on those grids converges to Haar
probability by testing each character. Consequently the normalized
counts at a uniform a converge in distribution to the corresponding
Haar-sampled densities, by (12) and bounded Lipschitz tests.
Since $\nu*\nu$ has density positive almost everywhere, so does
$\nu^{*3}$ by Fubini. It follows that for each $\eta>0$ and all
large n, at least $(1-\eta)2^n$ of the residues have between
$c_\eta 2^{(j-1)n}$ and $C_\eta 2^{(j-1)n}$ ordered
representations for positive constants depending on $\eta$.

## Finite replay

[check_four_sums.py](check_four_sums.py) compares the numerator
histograms with all 32,766 ordinary input classes at depths one
through 14 and computes both the four-sum counts and the energy
by integer convolution. Keep each exact numerator before growing
the word, since a discarded bit can be needed at the next depth.
For example at depth 14 the minimum and maximum unsigned four-sum
counts are 4,387,245,085,152 and 4,409,645,602,516 respectively,
and the signed count at zero is 4,414,956,545,554.
We used Python with optimization enabled and bytecode output disabled
(option -OB). These computations test the normalization and
finite algebra. The asymptotics are written proofs.
