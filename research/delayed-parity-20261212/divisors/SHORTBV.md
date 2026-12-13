# Arithmetic input for the inverse-cell sieve

**PROPOSED dependency proof.** We need essentially the
classical Bombieri–Vinogradov level on intervals whose length
is a fixed power **slightly below one**. We include a proof
to specify exactly what is used. The short-interval input at
small moduli is Timofeev's theorem in the form quoted by
[Maynard, (6.28)](https://arxiv.org/pdf/1405.2593v2).
For the unweighted prime count use
[Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2).
Nothing near the shortest interval in either input is needed.

Let $0<\theta<1/2$, $0<c<C$ be fixed and
$0<\eta<\min(1/500,(1/2-\theta)/2)$. Put $\ell=\log N$,
$\Lambda'(n)=\mathbf1_{n\text{ prime}}\log n$. For any interval
J in $[cN,CN]$ of length $N^{1-\eta}\le H\le N^{1-\eta/2}$,
for every fixed $A,K>0$,
$$
 \boxed{\displaystyle
   \sum_{q\le N^\theta}\tau(q)^K
    \max_{(a,q)=1}
       \left|\sum_{\substack{n\in J\\n=a\bmod q}}\Lambda'(n)
                       -\frac{H}{\varphi(q)}\right|
                 \ll_{c,C,\theta,\eta,A,K} H\ell^{-A}.}            \tag{1}
$$
Here $\tau$ counts positive divisors. This proof concerns
integers only and invokes no Collatz estimate.

## 1. The small conductors

Write $Q=N^\theta$, $D_0=N^{1/100}$,
$\pi_J=\#\{p\in J:p\text{ prime}\}$ and
$$
       E_d=\max_{(a,d)=1}
                |\pi_J(a;d)-\pi_J/\varphi(d)| .
$$
The Maynard quotation gives
$\sum_{d\le D_0}E_d\ll_B H\ell^{-B}$ for every B, since
the left endpoint is comparable to N and
$H\gg N^{0.99}$. We take the usual half-open convention,
or change endpoints at cost $O(1)$ per modulus. The same
holds with any fixed divisor power inserted by Cauchy
since $E_d\ll H\tau(d)/d$ and
$\sum_{d\le N}\tau(d)^k/d\ll_k\ell^{O_k(1)}$ for fixed k
by the Euler product and Mertens.

For a character $\chi$ put $S_J(\chi)=\sum_{p\in J}\chi(p)$.
No prime being counted divides any $q\le Q$ for large N.
By character orthogonality and grouping by primitive
conductor, the discrepancy at modulus q and reduced class a
is
$$
   \frac1{\varphi(q)}
         \sum_{\substack{d\mid q\\d>1}}
             \ \sum_{\chi\bmod d}^{*}\overline{\chi(a)} S_J(\chi).
$$
The star means primitive characters. Each inner sum equals
$$
      \sum_{h\mid d}\mu_{\rm M}(d/h)
                           \varphi(h)(\pi_J(a;h)-\pi_J/\varphi(h))
$$
by Möbius inversion. Hence the total absolute contributions
from $d\le D_0$, summed over q after taking maxima, are at most
$$
     \sum_{h\le D_0}\varphi(h) E_h
                 \sum_{\substack{q\le Q\\h\mid q}}\frac{\tau(q)}{\varphi(q)}
        \ll \ell^{O(1)}\sum_{h\le D_0}\tau(h) E_h,
$$
using $\varphi(hv)\ge\varphi(h)\varphi(v)$. This suffices
without summing absolute values over the individual small
characters.

## 2. The larger conductors

For dyadic $D\ge D_0/2$, $D\le Q$, we show
$$
   \sum_{D<d\le 2D}\frac1d\sum_{\chi\bmod d}^{*}|S_J(\chi)|
        \ll\ell^{O(1)}\left(N/D+\sqrt N D+N^{39/40}\right).       \tag{2}
$$
The elementary large sieve used here is
$$
  \sum_{D<d\le 2D}\sum_\chi^*
               \left|\sum_n a_n\chi(n)\right|^2
            \ll (M+D^2\ell)\sum_n|a_n|^2                          \tag{3}
$$
for coefficients on M consecutive integers. Indeed the
discrete Fourier transform of a primitive character modulo d
is a conjugate character times a Gauss sum of magnitude
$\sqrt d$. To see this, for a unit frequency change variables.
At a nonunit frequency b the transform vanishes by changing
variables by a unit congruent to one modulo $d/(d,b)$
where the character is nontrivial. Such a unit exists by
primitivity. Parseval supplies the magnitude. By orthogonality,
the left side of (3) is therefore bounded by the sum of
$|\sum_n a_n e(rn/d)|^2$ over reduced fractions in this
denominator range, with $e(t)=\exp(2\pi i t)$. These fractions
are $1/(4D^2)$ separated on the circle. In the Gram matrix
of the exponential rows the diagonal is M and off-diagonal
terms are bounded by inverse circular distance by a geometric
sum. Each absolute row sum is $O(M+D^2\ell)$, proving (3).
The same Gauss sum and a geometric sum over nonzero frequencies
give $\left|\sum_{n\in I}\chi(n)\right|\ll\sqrt d\log(2d)$
for any interval I and primitive $\chi$ of conductor $d>1$.

To prove (2) first replace the prime sum by the von Mangoldt
sum on J or any subinterval. The prime powers cost
$O(D\sqrt N\,\ell^2)$ in (2), and partial summation removes
the log weight uniformly. Use Vaughan's identity as in
[PRIMES §2](PRIMES.md) with cutoff $U=N^{1/20}$.
The first term vanishes. For the two terms with a free
variable, group the other variables into one divisor at
most $U^2$, with coefficients $O(\ell)$ as there. The
interval character bound and partial summation in the free
variable show that their total cost in (2) is
$\ll\ell^{O(1)} U^2 D^{3/2}$, which suffices.

For the remaining bilinear sum the variables m,n are
larger than U. Group in dyadic ranges of lengths M,R
respectively, $MR\ll N$ and $M,R\gg U$. Their separate
coefficients are bounded by $\tau(m)$ and $O(\ell)$, so
the sums of squares cost $M\ell^{O(1)}$ and $R\ell^{O(1)}$.
For each n the allowed interval of m under the product
restriction can be decomposed into disjoint aligned dyadic
blocks, at most two at each level. On each level, sum
over blocks B the products
$$
        \left(\sum_{m\in B} a_m\chi(m)\right)
        \left(\sum_{n:\ B\text{ used for }n} b_n\chi(n)\right).
$$
Apply Cauchy in the joint index of block and character and
use (3) at lengths M and R, respectively. Each m occurs
once at most on this level, and each n twice at most.
After summing the levels, the bound in (2) is
$$
    \ll \frac{\ell^{O(1)}}{D}
               \sqrt{(M+D^2)(R+D^2)MR}
    \ll \ell^{O(1)}
             \left(N/D+\sqrt N D+N/\sqrt U\right).
$$
This proves (2) by summing the ranges.

Now $\sum_{q\le Q:d\mid q}1/\varphi(q)\ll\ell^{O(1)}/d$.
Thus (2) bounds the remaining $d>D_0$ terms of §1 by
$O(H N^{-b})$ for some $b=b(\theta,\eta)>0$ after
summing dyadic ranges. We have proved the unweighted
bound $\sum_{q\le Q} E_q\ll_B H\ell^{-B}$, and insert
$\tau(q)^K$ as at the start.

## 3. The prime log weight

Write z for the left endpoint of J. Subdivide into pieces
of length $\lfloor N^{0.98}\rfloor$ and a final remainder.
Corollary 1.3 quoted above applies on all complete pieces.
Since the log varies by $O(H/N)$ and the last remainder
is a power smaller than H, we get
$$
                      (\log z)\pi_J=H+O_A(H\ell^{-A})
$$
for every A. On each progression replacing $\log p$ by
$\log z$ costs $O((H/N)(H/q+1))$. Summing these errors
with divisor weights and using
$\sum_{q\le Q}\tau(q)^K/\varphi(q)\ll_K\ell^{O_K(1)}$
proves (1).
