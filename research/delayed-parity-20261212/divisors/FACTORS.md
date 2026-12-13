# Actual large prime labels in a terminal sample

**PROPOSED written theorem.** Let $\nu$ be a terminal sample on
an interval of length $N=2^L$ as in [SIEVE](SIEVE.md).
In particular arbitrary terminal tests at or beyond $J_*$
may be used, with mass at least $L^{-D}$ as in
[SPARSE](SPARSE.md). Let
$$
 Y=|ax+b|,\qquad a,b\in\mathbb Z,\quad a\ne0,\quad
 \gcd(a,b)=1,\qquad Y\le N^{1+\eta}
$$
throughout the interval, $0\le\eta=o(1)$. For a positive integer
m let $\mathcal P_\alpha(m)$ be the multiset of its prime factors
at least $N^\alpha$, with their actual labels and multiplicities.
Use the empty multiset if $m=0$. Let U be uniform on $[1,N]$
in the integers. Then for any fixed $0<\alpha<1$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\big(\mathcal L_\nu(\mathcal P_\alpha(Y)),
                      \mathcal L(\mathcal P_\alpha(U))\big)
            \ll_{D,\alpha,\epsilon} \eta+L^{-1/4+\epsilon}.}       \tag{1}
$$
Here $d_{\rm TV}$ is the supremum over events. In particular
this transfers arbitrary joint tests on all large prime labels,
including the case where the product of those primes is
close to or larger than N. It says nothing quantitative about
primality itself, whose comparison probability is only of
order $L^{-1}$.

Also the decreasing list of log prime factors of Y, with
multiplicities and zeros appended, divided by $\log N$
converges in law in $\ell^1$ to **Poisson–Dirichlet(1)**.
This is the decreasing rearrangement of
$$
       V_1,\quad (1-V_1)V_2,\quad (1-V_1)(1-V_2)V_3,\ \ldots
$$
for independent uniform $V_i$ in $[0,1]$. The largest prime
factor thus has the usual Dickman law on this scale. See
[CELLS](CELLS.md) for fixed-target inverse families.

This uses SIEVE and its dependencies plus elementary estimates
and Mertens' prime sums. The proof of (1) uses an upper-bound
sieve **only near the boundary of the product range**. A
different frequency projection on each dyadic scale there
recovers the rate of the interior estimate.

## 1. A small set under the Fourier projection

Use normalized counting on the interval and its coordinates
u modulo N. Fix $0<\epsilon<1/8$ and let
$$
 t_*=\max(L^{-1/4},\eta),\qquad
 t_*\le t\le t_0,\qquad t_0=\min(\alpha,1/8)/256 .
$$
For each such t project f as in SIEVE (2) with
$$
 \delta=L^{-1/2+\epsilon}/t,\qquad
 \|f-P\|_2^2\le\delta\rho,\qquad
 \log_2 M\ll_{D,\epsilon} t L^{1-\epsilon/2}.
$$
Use SPARSE with exponent $\epsilon/2$. Write $\sigma$ for
the nonnegative measure with density $|P|^2/\rho$, of mass
at most one and Fourier coefficient absolute sum at most M.

Let $\mathcal B_t$ be the event that $Y\ne0$ and Y is free
of primes in
$$
                  N^{4t}\le p\le N^c,\qquad c=\min(\alpha/2,1/16).
$$
We claim
$$
                  \sigma(\mathcal B_t)\ll_\alpha t,\qquad
                  \nu(\mathcal B_t)\ll_\alpha t+\delta .          \tag{2}
$$
The second assertion follows by the triangle inequality on
the event for the normalized amplitudes $f/\sqrt\rho$ and
$P/\sqrt\rho$.

For the first, omit primes dividing a, which cannot divide Y.
Use squarefree d built from the remaining primes with
$d\le N^{1/4}$, including 1. For real $\lambda_d$ supported
there with $\lambda_1=1$, the Selberg majorant
$$
             W(x)=\left(\sum_{d\mid ax+b}\lambda_d\right)^2
$$
is at least one on $\mathcal B_t$. Its formal density is
$$
      \sum_{d,e}\frac{\lambda_d\lambda_e}{[d,e]}
       =\sum_r\varphi(r)\left(\sum_{r\mid d}\lambda_d/d\right)^2,
$$
where $[d,e]$ is the least common multiple. Use
$G=\sum_r1/\varphi(r)$ on the same support, and make
the inner sum equal to $\mu_{\rm M}(r)/(\varphi(r)G)$
by Möbius inversion with Möbius function $\mu_{\rm M}$.
Thus $\lambda_1=1$, $|\lambda_d|\le d/\varphi(d)\le2$
for large N, and the density is $1/G$. The bound follows
by summing over multiples of d and using multiplicativity
of $\varphi$, since $d$ has $O(1/t)$ prime factors.

We have $G\gg_\alpha 1/t$. Indeed before truncating r at
$N^{1/4}$ the Euler product is $\asymp_\alpha 1/t$ by
Mertens. Omission of prime factors of a costs a bounded
factor since $|a|\le 2N^{1+\eta}/(N-1)$ and $p\ge N^{4t}$.
In the normalized product the expected $\log r$ is
$\sum_p (\log p)/p\le(c+o(1))\log N$, so at least half
of its mass survives truncation by Markov.

For each lcm $l>1$ the expansion of W has one residue
condition modulo l with coefficient bounded by
$4\cdot 3^{\omega(l)}\le 2^{O(1/t)}$, using the number
$\omega(l)$ of distinct prime factors. All such l are at
most $N^{1/2}$ with prime factors at least $N^{4t}$.
By the Fourier calculation SIEVE (4),
$$
      \left\|\widehat{(W-1/G)}\right\|_\infty
              \ll 2^{O(1/t)}L^2 (N^{-4t}+N^{-1/2}).
$$
The right side times M is smaller than every negative power
of L uniformly in our range of t. Integrating W against
$\sigma$ proves (2). No supremum bound on W is needed.

## 2. Comparing inclusion probabilities

First ignore multiplicities. For each nonempty set S of
primes at least $N^\alpha$, put $d_S=\prod_{p\in S}p$.
Let $m_\nu(S)$ be the probability that all those primes
divide Y and $Y\ne0$. Define $m_U$ for U in the same way.
We prove
$$
              \sum_{S\ne\varnothing}|m_\nu(S)-m_U(S)|
                    \ll_{D,\alpha,\epsilon}\eta+L^{-1/4+\epsilon}. \tag{3}
$$
All $p\ge N^\alpha$ are coprime to a for large N by its
bound above. Thus $Y=0\bmod d_S$ uses one residue. All
nonzero Y have at most $2/\alpha$ prime factors in range,
so at most $2^{2/\alpha}$ sets can contribute on any sample.

Up to $d_S\le N^{1-t_0}$ use SIEVE (1) and compare both
to $1/d_S$. Deleting a possible zero of Y costs negligibly
in the sum. For U one may use the trivial rounding error.
For $d_S>N^{1-t_*}$ a contribution forces
$\mathcal B_{t_*}$, since the cofactor is at most
$N^{t_*+\eta}\le N^{2t_*}$ and $c<\alpha$.
Thus these terms sum to $O_\alpha(t_*+L^{-1/4+\epsilon})$
by (2) and the bounded number of sets at a sample. The
same proof applies to U, with constant test and $Y=U$.

For the intervening range use dyadic bands
$$
             N^{1-2t}<d_S\le N^{1-t},\qquad t=2^j t_*,
$$
stopping and truncating when $2t\ge t_0$. On one such
band use any signed sum H of the divisibility indicators
for these S, coefficients of magnitude at most one,
deleting the zero of Y. It is bounded by $2^{2/\alpha}$
and supported on $\mathcal B_t$, since the cofactor is
at most $N^{3t}$. By Cauchy on this event and (2),
$$
             |\mathbb E_\nu H-\textstyle\int H\,d\sigma|
                  \ll_\alpha \sqrt{t\delta}+\delta .
$$
The second integral equals the corresponding signed sum of
$1/d_S$ times the mass of $\sigma$, up to negligible error
by SIEVE (4) with $\beta=1-t$. Deletion of the zero changes
the Fourier bound by at most $N^{-t}$, still negligible
after multiplication by M. The signed density is bounded
by $2^{2/\alpha}+o(1)$ by the same estimate at frequency
zero. As $1-\sigma(\text{whole})\le\delta$, the cost of
using mass one is $O_\alpha(\delta)$. For U again use
rounding. Thus each band's absolute errors cost
$O_\alpha(\sqrt{t\delta}+\delta)$ up to negligible errors,
by choosing signs. Since $\sqrt{t\delta}=L^{-1/4+\epsilon/2}$
and the $\delta$ sum is $O(L^{-1/4+\epsilon})$, (3) follows.

On subsets of size at most $2/\alpha$, inclusion–exclusion
recovers probabilities of exact sets from inclusion
probabilities at cost at most $2^{2/\alpha}$ in sum norm.
Indeed each S contributes only to its subsets. Finally
a repeated factor in range costs negligibly, since
$$
   \nu\{p^2\mid Y\text{ for some } N^\alpha\le p\le N^{(1+\eta)/2}\}
      \le L^D\sum_{p}\left(p^{-2}+N^{-1}\right)
        \ll L^D(N^{-\alpha}+N^{-(1-\eta)/2})
$$
over the same range. This also bounds the exceptional
probability for U. This proves (1).

## 3. Passage to the ranked law

We recall the elementary size-biased argument so no
distribution theorem beyond the prime sums is required.
For U sample prime factors without replacement with weights
$\log p$, using multiplicities, putting zero log sizes
after exhaustion. Divide each log size by $\log N$. For
fixed r test the first r sizes against a continuous
function supported compactly in
$\{u_j>0,\ \sum_{j\le r}u_j<1\}$. The limiting density is
$$
                \prod_{j=1}^r\frac1{1-\sum_{i<j}u_i}.            \tag{4}
$$
Indeed on the support all factors exceed $N^b$ for some
$b>0$, and their product is at most $N^{1-b}$ after
decreasing b. Their repeated occurrences cost $o(1)$ as
above. Since $\log U/\log N\to1$ in probability, the
sampling weights may be replaced by
$u_j/(1-\sum_{i<j}u_i)$ with error $o(1)$ in expectation.
The denominators stay bounded below on a high probability
event, and the number of candidate tuples is bounded
in terms of b and r. The probability for an ordered
tuple of distinct primes all to divide U is the reciprocal
of their product up to $O(1/N)$. The errors sum to $o(1)$
since each possible product occurs at most $r!$ times.
Mertens gives the weak limit $du/u$ for the prime measures
$\sum_p p^{-1}\delta_{\log p/\log N}$ away from zero on
$[0,1]$, and the diagonals have negligible product mass.
This yields (4).

The density integrates to one by the successive uniform
fractions $V_j$ above, so there is no boundary mass. The
expected remaining sum of log sizes converges to $2^{-r}$
by the finite-dimensional law and the convergence of the
total log size. This controls the tails for convergence in
$\ell^1$ by finite truncation. Decreasing rearrangement is
a contraction in $\ell^1$ on nonnegative lists by uncrossing
two entries at a time and passing to the limit.

Now (1) transfers the truncated ranked list above every
fixed threshold $\alpha$ to Y. The total log size for Y
converges to one in mean by the upper bound and
$\nu\{Y<N^{1-b}\}\ll L^D N^{-b}$ for fixed $b>0$, since
at most two x give each value. Use total log size zero
for $Y=0$. The expected discarded mass therefore tends
to zero in the iterated limit $N\to\infty$, $\alpha\downarrow0$,
as it does for U. This proves ranked convergence for Y.

If Z denotes the largest limiting entry then Z has no
atoms, since it is attained at a positive entry in a
countable list of continuously distributed variables.
For $F(v)=\Pr(Z\le1/v)$ the first uniform split gives
$F(v)=1$ for $0<v\le1$ and
$v F(v)=\int_{v-1}^v F(s)\,ds$ for $v>1$, hence
$v F'(v)=-F(v-1)$. This is Dickman's function.
