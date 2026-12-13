# A local limit on the entire binary grid for four Collatz numerators

**Under repair.** Splitting off t outer letters in FINITE_SUMS §3
leaves the child denominator at $2^d$, not $2^{d-t}$. Consequently
the use of the finite Bessel estimate at that step is unjustified.
The conclusion in this file is pending a replacement argument.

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

## 3. Cooling at a primitive character

Set $D=\lceil n^{.60}\rceil$. For $D<d\le n$ put
$t=2\lfloor(d-D/2)/2\rfloor$, so $t\asymp d$ and $d-t\ge D/2$.
For some absolute $\delta>0$, if a is odd and
$$
 |\phi_d(a)|\gg d^{-1/4-\delta}
$$
with sufficiently large implied lower constant, then
$$
     a\equiv r\bmod 2^{d-D}
       \quad\text{for some } r\in\mathbb Z[1/3],\qquad H(r)\le d^{.01}. \tag{6}
$$
In fact the proof gives the congruence modulo
$2^{t-O(\log d)}$, which we will use as well.

Split after t outer letters. At prefix count q the remaining
transform is $\phi_{d-t}(3^q a)$ with prefix coefficient
$$
            A_q=2^{-t}\sum_{|w|=t,\ |w|_1=q} e(a C_t(w)/2^t).
$$
Here $\max |A_q|\ll d^{-1/2}$. The counts outside
$|q-t/2|\le\sqrt d\log d$ cost less than every inverse power of d.
On the inside, (5) applies since $\sqrt d\log d=o(D)$ uniformly.
Consequently it suffices by Cauchy–Schwarz to prove
$\sum_q|A_q|\ll d^{-c}$ for some $c>0$ when the stated short
lift does not exist.

We spell out the finite modification of TWO_COPIES §§3–4. Use
$M=t/2$ pairs, independent counts $l_i\sim\mathrm{Bin}(2,1/2)$,
$S_i=\sum_{j<i}l_j$. The phase for reordering a mixed pair is
$r_i=\langle 3^{S_i}a/4^{i+1}\rangle$. Put
$I_i=3^{S_i}a/4^{i+1}-r_i\in\mathbb Z$. Then
$$
       4r_{i+1}=3^{l_i}r_i+w_i,\quad
       4I_{i+1}=3^{l_i}I_i-w_i,\quad |w_i|\le7,\quad w_i\in\mathbb Z.
$$
A site is hot at $|r_i|\ge1/32$, so consecutive cold sites
force zero wrap. The same product as in (8) there, now with
no restriction on the total, bounds the sum of the absolute prefix
coefficients. The part with more than $c_1\log d$ hot sites has
a power saving for every fixed $c_1>0$.

Otherwise a run of at least $\lceil d^{.002}\rceil$ cold sites
begins at one of the first $1+\lfloor c_1\log d\rfloor$ beginnings
and at a date $j\le d^{.004}$. Condition on the state at such a
beginning as in that proof. Take $K=\lceil\log_2 d\rceil$.
If $I_j=0$ or $\lfloor v_2(I_j)/2\rfloor\ge M-j-K-1$, we have
$$
       a\equiv (4^{j+1} r_j)/3^{S_j} \pmod {2^{t-2K}} .
$$
The numerator is an integer of magnitude at most $4^{j+1}$,
so the lift has height at most $d^{.01}$ for large d.
Otherwise binary division occurs at a deterministic distance
$B=\lfloor v_2(I_j)/2\rfloor$ with
$\lceil d^{.002}\rceil-1\le B<M-j-K-1$. The real lift at B
is cold except with probability $O(e^{-c_2 d^{.002}})$ by the
binomial bound (10) there. As in (11), conditional on the K
subsequent labels, any wrap string fixes the binomial count
on the B preceding pairs modulo a period at least $2^{2K-3}>2B$.
Its atom costs $O(B^{-1/2})$. Taking $c_1$ sufficiently small
bounds the number of strings with at most $2c_1\log d$ nonzero
wraps by $d^{.0005}$. This proves the required power saving
even after the union over run beginnings, and establishes (6).

## 4. The exceptional set

For a function on a group of binary residues use
$$
    (\mathcal H_l P)(a)=
       \mathbb E_{Q\sim\mathrm{Bin}(l,1/2)}P(3^Q a).
$$
The operators form a semigroup of averages of permutations.
In particular for $d=n-v$ and a odd,
$$
                    \phi_n(2^v a)=(\mathcal H_v\phi_d)(a).         \tag{7}
$$
This follows by splitting off v outer letters.

Write $B_0=n^{.58}$. The only residues modulo $2^n$ we still
need in (3) are
$$
              r+2^{n-D}u,\qquad H(r)\le B_0,\qquad
                           u\bmod 2^D.                             \tag{8}
$$
The representation is unique since distinct short lifts are
incongruent already modulo $2^{n-D}$.

Indeed for $d\le D$ take $r=0$. When $d>D$ apply (6) to
$3^q a$ in (7), with the stronger modulus $2^{t-2K}$ from
the proof, where $K=\lceil\log_2 d\rceil$. If $v<n^{.56}$,
even a single exceptional q gives a lift for $2^v a$ as in (8)
by multiplying the lift in (6) by $2^v3^{-q}$. Its height is
$O(n^{.56}+d^{.01})$. If $v\ge n^{.56}$, discard the counts
outside $|q-v/2|\le\sqrt v\log n$ at negligible cost. Any two
exceptional counts $q\le q'$ in the retained interval give
short lifts satisfying
$$
                  3^{q'-q} r_q = r_{q'} .
$$
In fact this holds first modulo $2^{t-2K}$ and then exactly,
since the cleared difference has log size
$O(d^{.01}+\sqrt n\log n)=o(D)$ whereas $t-2K\gg D$.
The lifts are nonzero by oddness. Thus $q'-q\ll d^{.01}$,
using the upper and lower bounds for a nonzero rational of the
prescribed height. Their total binomial weight is
$O(d^{.01}/\sqrt v)=O(n^{-.27})$. Consequently off (8) the
bound is $O(d^{-1/4-\delta})$ after decreasing $\delta$.
For each dyadic band $L\le d<2L$, the sum of the squares there
is $O(\sqrt L)$ by (4) and (7), using the subgroup at
$k=\min(2L,n)$ and contraction of $\mathcal H_{n-k}$.
The sum of fourth powers off (8) therefore tends to zero.

## 5. Mixing the last D bits

For $l\asymp n$ we have
$$
               \sum_{0\ne u\bmod2^D}|(\mathcal H_l\phi_D)(u)|^4
                                  =o(1).                            \tag{9}
$$
Consider u of order $2^d$, $1\le d\le D$, so the value equals
$(\mathcal H_{l+D-d}\phi_d)(a)$ for some odd a. By (5),
partitioning the binomial count range into intervals of length
$\lfloor d/4\rfloor$, Cauchy–Schwarz gives
$$
   |(\mathcal H_{l+D-d}\phi_d)(a)|
             \ll_\epsilon d^\epsilon
                 \left(n^{-1/4}+d^{-1/2}\right).
$$
For detail take $d\ge8$. The sum of the squared values of
$\phi_d(3^q a)$ against the binomial probabilities is at most
$O_\epsilon(d^\epsilon)$ times the sum of the maximum probabilities
on the intervals. By unimodality this last sum is
$O(1/d+1/\sqrt n)$, by charging the mean and the variation
on each full interval and at most the peak on the final piece.
Since $d\le D$, the displayed bound is $O(d^{-5/12+\epsilon})$.
The fourth power sum on $L\le d<2L$ is therefore
$O_\epsilon(L^{-1/3+2\epsilon})$ using the same square sum as
in §4. This is summable over dyadic L for small $\epsilon$.

For each fixed d the binomial exponent modulo the order of
three tends to uniform by the finite Fourier expansion. The
orbit average of $\phi_d(3^q a)$ is zero. Indeed
$C_d\equiv-3^{|w|_1}x\bmod 2^d$ for the unique ordinary
input residue x of the reversed chronological word. These x
are uniform by the parity bijection, and the extra exponent
$|w|_1$ disappears under averaging over all powers of three.
This proves (9) including the fixed d range.

## 6. Separating a short lift and a high binary residue

Take $s=\lceil n^{.62}\rceil$ and $l=n-D-s$. For the residues
in (8), write $Q$ for the count on the outer s bits and
$P=\mathcal H_l\phi_D$. We have
$$
  \phi_n(r+2^{n-D}u)=
       \mathbb E\big[\chi_r(\tau(C_s/2^s))\,P(3^Q u)\big]
                       +O(\exp(-c s)) .                            \tag{10}
$$
Indeed the high residue reads the last D letters and the
total number of ones preceding them, exactly by (7).
In the short character we can discard all letters after the
first s. Except on an event of probability $e^{-c s}$, the
count Q is between $.45s$ and $.55s$. This kills the
ternary component of the character on the remaining increment
and bounds its real frequency by
$2^{B_0}3^{.55s}2^{-s}\le e^{-c' s}$.
The remaining real series has uniformly bounded half moment,
including for every finite truncation, so this replacement
has the indicated accuracy by $|e(z)-1|\ll |z|^{1/2}$.
The same proof gives $\phi_s(r)=f(r)+O(e^{-c s})$ in this range.
All these errors are negligible in the fourth power sum since
there are at most $\exp(O(B_0+D))=\exp(o(s))$ indices.

We claim that on the right of (10) one can replace
$P(3^Q u)$ by $P(3^{q_0}u)$, $q_0=\lfloor s/2\rfloor$, at
a cost tending to zero in $\ell^4$ jointly over r and u.
The replacement needs an estimate summable on an exponential grid.
We use the entire binomial kernel with its weights.

Let $e_q(u)=P(3^q u)-P(3^{q_0}u)$, and
$p_q=2^{-s}\binom sq$. Denote the error transform in r by
$B(r,u)$. For fixed u, the triangle inequality and the
per-grade Parseval bound in (4) give
$$
 \sup_r |B(r,u)|\le\sum_q p_q |e_q(u)|,\qquad
 \left(\sum_{H(r)\le B_0}|B(r,u)|^2\right)^{1/2}
                \le\sum_q\sqrt{p_q}|e_q(u)|.
$$
Here r's are distinct modulo $2^s$. The variation of the
binomial kernel defining P under shift by one is at most
twice its largest atom, so
$$
       \|e_q\|_{\ell^4(u)}\ll |q-q_0| n^{-1/2}\|\phi_D\|_4.
$$
By Hölder over u and the triangle inequality in the preceding
two estimates,
$$
 \sum_{r,u}|B(r,u)|^4
      \ll n^{-2}
       \left(\sum_q p_q |q-q_0|\right)^2
       \left(\sum_q\sqrt{p_q}|q-q_0|\right)^2\|\phi_D\|_4^4
      \ll n^{-2}s^{5/2}\sqrt D=o(1).                               \tag{11}
$$
The q sums are $O(\sqrt s)$ and $O(s^{3/4})$, respectively,
by the binomial bounds, and (4) controls the fourth power
by the second. For example the second q sum follows from
Cauchy–Schwarz with weight $1+(q-q_0)^2/s$ and the fourth
central moment $O(s^2)$. The exponent of n in (11) is $-.15$.

We have thus replaced (10), in the indicated norm, by
$$
                           f(r)P(3^{q_0}u).
$$
The part $u\ne0$ tends to zero by (9) and $\sum |f|^4<\infty$.
At $u=0$ the second factor is one. Removing the remaining tail
in r proves (3), hence (1) and (2).

## 7. Two and three samples

Tightness (3) holds with a slightly smaller power $p=4-\epsilon$.
Indeed this is already so for f by SOLENOID. In §4 the dyadic
cost becomes $O(L^{1/2-(p-2)(1/4+\delta)})$ which is summable
for sufficiently small $\epsilon$. In §5 replace $-1/3+2\epsilon'$
by $1/2-(p-2)(5/12-\epsilon')$ using an arbitrarily small fixed
$\epsilon'>0$ in (5), and (9) still follows for power p. For
(11), the error has squared norm $O(n^{.61})$ on the exception
set (8) by (4), the negligible pointwise errors in §6 and the
same bound applied to the product
$\phi_s(r)P(3^{q_0}u)$ with squared norm $O(\sqrt{sD})$.
Interpolating with
(11) gives a vanishing p-th power sum. This proves the assertion.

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
