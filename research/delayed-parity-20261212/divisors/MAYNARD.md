# Transferring the smooth prime-cluster weights to one strict cell

**PROPOSED written estimate.** Work on the interval I of
[CELLWEIGHT](CELLWEIGHT.md), with length $N=2^L$,
$\ell=\log N$, strict inverse cell E with fixed target y,
grade $|j-t/2|\le C\sqrt t$, density $\rho\asymp_C1/\sqrt L$.
We transfer the arithmetic averages of
[CLUSTERS §3](../primes/CLUSTERS.md),
[SPLIT §2](../primes/SPLIT.md) and
[SHARP §1](../primes/SHARP.md) to E, using
[SHORTBV](SHORTBV.md), [CELLWEIGHT](CELLWEIGHT.md) and
[SPARSE](SPARSE.md) with their dependencies.
This argument uses the arithmetic results of those prime
notes, without using a component-law estimate or a
distribution hypothesis on finite or infinite components.

## 1. A transfer criterion

Let $w_N(x)$ be signed weights defined on a fixed larger
interval of positive integers comparable with N containing
I with a margin comparable with N. Write w for $w_N$.
Suppose they satisfy the following estimates with a
constant a or a bounded sequence $a=a_N$.

* For each sufficiently small fixed $\lambda>0$, on any
  subinterval of length $\lfloor N^\lambda\rfloor$ the
  average of $|w|$ is $O_\lambda(1)$.
* For some sufficiently small fixed $\kappa>0$, put
  $m=\lfloor\kappa L\rfloor$. For every binary residue u
  modulo $2^m$ and $|v|\le\sqrt N$,
  $$
     N^{-1}\sum_{x\in E,\ x=u\bmod 2^m}|w(x+v)|\ll\rho 2^{-m}.
                                                                    \tag{1}
  $$
  Take $\kappa$ small enough that all the strict checks
  through m are automatic on the final grade as in
  CELLWEIGHT §1.
* For all sufficiently small fixed $b>0$ and any
  sufficiently small fixed $\lambda>0$, there is a
  $\sigma>0$ such that
  $$
       \left|N^{-1}\sum_{x\in I}w(x)e(\beta x)\right|\ll N^{-\sigma}
       \qquad(N^{-1+4b}\le|\beta|\le N^{-\lambda/2}),
                                                                    \tag{2}
  $$
  where $e(t)=\exp(2\pi i t)$.
* On each subinterval of length $\lfloor N^{1-6b}\rfloor$
  the average of w is $a+o(1)$ uniformly, for every
  sufficiently small fixed $b>0$.

Then
$$
 \boxed{\displaystyle N^{-1}\sum_{x\in E} w(x)
                            =\rho(a+o(1)).}                       \tag{3}
$$

**Proof.** Take $H=\lfloor N^\lambda\rfloor$, $0<\lambda<1/2$
and average w over H backward shifts cyclically on I,
giving W. The first condition gives $\|W\|_\infty\ll_\lambda1$,
using at most two intervals even for a wrapped sum. The
change in the left side of (3) is
$$
                    O(\rho\sqrt{\lambda/\kappa})
                              +O_\lambda(H/N)+o(\rho),            \tag{4}
$$
with the first implied constant independent of $\lambda$.
Indeed for $0<v<H$, the shift of $\mathbf1_E$ from x
to $x+v$ vanishes whenever the two have fused with equal
odd count at date m. Charge a change to the member in E.
The corresponding weight in absolute value is bounded
by either $|w(x)|$ for $x\in E$ or $|w(z-v)|$ for
$z=x+v\in E$. Apply (1) to the failure events for v
and $-v$ on binary classes, as in [PRIMES §1](PRIMES.md).
The fraction of these classes failing is
$O(\sqrt{\log(2H)/m})$ by SPARSE (3). Handle wrap by the
first condition. This gives (4).

At fixed $b,\lambda$ average W again, over
$\lfloor N^{1-6b}\rfloor$ backward shifts, to give V.
Then $V=a+o(1)$ uniformly away from the ends by the last
condition, and $|V|\ll_\lambda1$ everywhere. The omitted
boundary has length $O(N^{1-6b}+H)=o(N\rho)$. Also
$\|\widehat{W-V}\|_\infty\ll_{b,\lambda}N^{-\sigma'}$
for some $\sigma'>0$ by (2). As in PRIMES (5), at
frequencies smaller than $N^{-1+4b}$ the second averaging
multiplier differs from one by $O(N^{-2b})$, and above
$N^{-\lambda/2}$ the first multiplier is $O(N^{-\lambda/2})$.
Use the trivial transform bound by the average of $|w|$
at both ends.

By [CELLS](CELLS.md), the indicator of E is approximated
in squared norm with error smaller than every power of
$1/L$ by an indicator on the pair at $J_*$. Thus SPARSE
gives a trigonometric polynomial P on I with
$N^{o(1)}$ modes, $\|P\|_2^2=O(\rho)$ and
$\|P-\mathbf1_E\|_2=o(\sqrt\rho)$ in normalized norms.
For instance take error parameter $L^{-1/8}$ and
exponent $1/8$ there. Consequently
$\||P|^2-\mathbf1_E\|_1=o(\rho)$ and the Fourier absolute
sum of $|P|^2$ is at most $N^{o(1)}O(\rho)$ by Cauchy.
This gives
$$
     N^{-1}\sum_{x\in E}(W(x)-V(x))=o_{b,\lambda}(\rho)
$$
using the uniform bounds on W,V and the transform bound
above. Now take N to infinity and then $\lambda$ down
to zero in (4), proving (3).

## 2. The inputs for prime clusters

Take the fixed shifts $h_1,\ldots,h_k$ of an admissible
tuple and let
$$
 P_0(x)=\prod_i(x+h_i),\quad
 W_0=\prod_{p\le\log\log\log N}p,\quad
                    U(x)=\mathbf1_{(P_0(x),W_0)=1}.
$$
Use a fixed finite real combination A of products of
k smooth $\lambda_F(x+h_i)$ from CELLWEIGHT. Let $B_i$
be an auxiliary combination of products with coordinate
i omitted. Use exactly the support restrictions after
scaling and approximation in SPLIT §2 or SHARP §1.
Consider
$$
 \begin{split}
          w_0&=\ell^k U A^2,\\
          w_i&=\ell^{k-1}U \Lambda'(x+h_i)(2 A B_i-B_i^2),
                                  \qquad 1\le i\le k
 \end{split}                                                       \tag{5}
$$
with $\Lambda'$ the log-weighted prime indicator. For
CLUSTERS without auxiliary approximation take $B_i$ to
be A with each i-th factor replaced by its value $F(0)$
at a prime. Then (5) just tests the original square.

We verify (3) with a the corresponding **ordinary**
mean in those notes.

* The first condition is [LOCAL (1)](../primes/LOCAL.md).
  On primes at coordinate i we can insert a factor
  $\lambda_F(x+h_i)$ equal to one there using $F(0)=1$
  and support in $[0,1/2]$. Thus absolute values of
  all the weights are bounded by constants times
  $\ell^k$ times finite sums of k-factor squares,
  by $2|A B_i|\le A^2+B_i^2$. This gives (1) of the
  present note by CELLWEIGHT, with a choice of $\kappa$
  valid for all these weights. Also
  $$
              N^{-1}\sum_{x\in E}w_0(x)^2\ll\rho\ell^k           \tag{6}
  $$
  by the fourth power bound there.
* Equation (2) follows on partitioning I into intervals
  of length $\le N^{1-b}$ and using
  [BILINEAR (1)](../primes/BILINEAR.md), with the
  split of [SPLIT §1](../primes/SPLIT.md) when needed.
  For clarity, after expansion each modulus is the lcm
  of $W_0$ and the individual divisors. For the untested
  square the modulus stays below a fixed power less than
  one. With a prime tested, the tested coordinate's
  factors equal their constants at zero and disappear.
  At every remaining prime outside $W_0$ the residues
  for $x+h_i$ lie among differences $h_i-h_j$, $j\ne i$,
  all units for large N. At $W_0$ split into its
  $N^{o(1)}$ allowed classes. Each lcm has $N^{o(1)}$
  decompositions. The support check is precisely
  SPLIT (3), including SHARP (4) after the strict scaling
  and small box approximation there, with $W_0=N^{o(1)}$
  allowed in the slack. Thus the bound on each interval
  is $\ll N^{1-b-\sigma}$ for a common $\sigma>0$
  and the desired frequency range. Summing gives (2).
* For the last condition we compare the average on such
  a short interval with the ordinary one on $[N,2N)$.
  For the square alone after expansion each residue of
  an lcm d has frequency $1/d$ up to rounding. There
  are $N^{\theta_0+o(1)}$ terms including allowed
  $W_0$ classes for some fixed $\theta_0<1$ by the
  support bound. This suffices for all sufficiently
  small b. For the prime terms each lcm is
  $\le N^\theta$ with some fixed $\theta<1/2$ by
  SPLIT (3) or the support restriction of CLUSTERS.
  In each allowable class the main term for $\Lambda'$
  is $1/\varphi(d)$ in the normalized average. In the
  error sum the total absolute multiplicity per d is
  bounded by $\ell^{O_k(1)}\tau(d)^{O_k(1)}$ up to
  constants for the fixed test. Indeed all individual
  divisors divide d and there are at most $W_0$ choices
  of class at the small primes, with
  $W_0=\ell^{o(1)}$ by Chebyshev. Apply SHORTBV (1) on
  the translate of the short interval with $\eta=8b$.
  For comparison on $[N,2N)$ use the ordinary
  Bombieri–Vinogradov input of CLUSTERS, or partition
  into complete intervals of that short length using
  the just obtained statement and handle the remainder
  by the first condition. Thus the arithmetic main
  terms are identical up to $o(1)$. The ordinary limits
  are those of CLUSTERS §3 or SPLIT §2 using Polymath's
  Theorems 3.5(i) and 3.6(i) there.

This verifies all conditions and proves (3) for (5).
In the prime terms one may replace
$\Lambda'(x+h_i)/\ell$ with the prime indicator since
$\log(x+h_i)/\ell=1+O(1/\ell)$ on I and the conditional
mean of the absolute majorants is $O(\rho)$ by (1).
