# Any diverging loss of sign bits suffices

**PROPOSED written sharpening.** Use [SYMBOLS](SYMBOLS.md)
and all its inputs. In particular $X$ is uniform in
$[2^L,2^{L+1})$, $z_i$ are the successive odd states
starting at index zero under the positive shortcut map, and
Y is any deterministic observation of X fixed before the
choice of prime. Write B for its cell size at X. The
reading consists of the Legendre symbols of the first d
odd states at a common public prime p, uniform among
primes in $[P,2P]$, $P=2^{16L^2}$. Use binary logs.

For every $A>0$ and $1\le h\le L$, except for an
$O_A(2^{-h/8})$ fraction of primes, **simultaneously**
for $0\le d\le L$ the total variation distance $D_p(d)$
in SYMBOLS satisfies
$$
 \boxed{\begin{aligned}
    \Pr(\log B<d-h)-2^{-h}&\le D_p(d)\\
       &\le\Pr(\log B<d+h)+O_A(2^{-c\sqrt h}+L^{-A}) ,
 \end{aligned}}                                                    \tag{1}
$$
where $c>0$ is an absolute constant. In particular with
no side information, **convergence to independent fair
signs in total variation, in probability over the prime,
holds exactly when $L-d\to\infty$**. Necessity follows
from [SYMBOLS §5](SYMBOLS.md) by passing to a subsequence
with constant nonnegative loss.

For a prescribed $k\le L$, recording the first k parities
costs exactly k bits in the support bound $B=2^{L-k}$.
Any diverging additional loss suffices for the upper bound.
Likewise a fixed finite-valued observation of the eventual
trajectory can be retained at any diverging loss. For
arbitrary labels one must still account for the distribution
of B, and a label designed after inspecting p is not covered.

The proof counts dependencies of squareclasses simultaneously.
A second tool is a small-degree comparison for ordinary products
of odd states in §3. It uses the order of their rational roots
to rule out permutations, including for a relation involving
many selected dates. A Selberg weight removes the loss from
the density of primes.

## 1. Counting the partners of a start

For a pair $x,x'$ of starts and $0\le d\le L$, let
$r=r_d(x,x')$ be the dimension over $\mathbb F_2$ of the span
of the d classes
$$
    z_i(x)z_i(x')\bmod (\mathbb Q^\times)^2,
                                   \qquad 0\le i<d .
$$
There are $2^{d-r}-1$ nonempty square masks, meaning sets S
with $\prod_{i\in S}z_i(x)z_i(x')$ a square.

We will use a good set $\mathcal G$ of starts independent
of d and Y. For an integer $1\le D\le L^{1/10}$ it has
complement of proportion $O_A(2^{-c_0\sqrt D}+L^{-A})$.
We claim that for fixed $x\in\mathcal G$ and $r<d$,
$$
      \#\{x'\in\mathcal G:r_d(x,x')=r\}
                  \ll_A 2^{0.9r+C_0D}                            \tag{2}
$$
for absolute $c_0,C_0>0$. In particular
$$
    \sup_{x\in\mathcal G}\sum_{x'\in\mathcal G}
               (2^{d-r_d(x,x')}-1)\ll_A 2^{d+C_0D}.              \tag{3}
$$

Start with the good set of [SYMBOLS §2](SYMBOLS.md)
at accuracy exponent $A+1$. If $r<d$, the first $r+1$
classes are dependent. Choose a nonempty square mask S
supported there. By the argument of SYMBOLS (4), for
$j=\min S$ the large primes retained at $z_j(x')$ lie
in the pool from $\prod_{i<d} z_i(x)$. Use this **whole**
pool even though S is unknown. Thus the count over all
possible masks is bounded by
$$
      \sum_{0\le j\le r} 2^{0.8j+O_A(\log^2 L)}
                         \ll 2^{0.8r+O_A(\log^2 L)} .
$$
This proves (2) whenever $r\ge R_0=\lceil C_A\log^2 L\rceil$
for $C_A$ sufficiently large. For smaller r, put $u=r+1$.
We need a stronger statement for the first $u\le R_0$ odd
states, using only their initial binary digits.

## 2. Typical initial words at every short length

Write $t_i$ for the shortcut date of $z_i$, so
$z_i=3^i2^{-t_i}x+\beta_{t_i}$ with the actual affine
displacement $\beta$ of the parity prefix. Outside
$O(2^{-c_1D})$ of the starts require
$$
    t_i\le2.28 i+D\quad(i<R_0),\qquad
    \beta_t\le 2^D(t+1)^3\quad(0\le t\le L).                     \tag{4}
$$
Indeed the first L parities on this octave are exactly
fair. If the first $\lfloor2.28i+D\rfloor+1$ dates
contain at most i ones, this costs $O(2^{-c_1(i+D)})$
by the binomial lower tail. Also $\mathbb E\beta_t=t/4$
by [README (5)](README.md), so Markov's inequality and
summation give the second assertion.

For each $1\le u\le R_0$ let $T_u=u+D+2$ and
$H=2^{\sqrt{T_u}}$. Require at each of the first u odd
states that the product of its prime powers at $p\le H$
be at most $2^{T_u/100}$. Require all primes larger than H
to occur to exponent at most one **among these u states
combined**. The total cost of these requirements over
all u is $O_A(2^{-c_2\sqrt D})$.

Here are details. We can condition on each entire initial
word of length $l=\lceil 3u+D+2\rceil<L$ for large L.
For those with the required dates available, each observed
integer is in an arithmetic progression of length $2^{L-l}$
with step $2^{l-t_i}3^i$. All terms are odd, and at $i\ge1$
they are prime to three. At $i=0$ the step is prime to
three. For the small prime conditions use only primes
coprime to the step. If their product with multiplicities
exceeds $2^{T_u/100}$ then a divisor supported on them lies
in $(2^{T_u/100},2^{T_u/100}H]$. Sum the divisibility bounds
$1/v+2^{l-L}$ for these possible divisors v. As in
[RADICAL §4](RADICAL.md), the sum of reciprocals is bounded
by
$$
   2^{-\sqrt{T_u}/100}
       \prod_{p\le H}(1-p^{-1+1/\sqrt{T_u}})^{-1}
                       \ll 2^{-c_3\sqrt{T_u}}.
$$
The sum of the endpoint errors is exponentially small in L.
The finitely many small $T_u$ can always be absorbed in the
constant.

Every term is at most $2^{L+O(l)}$. For square divisors
$p^2$ with $p>H$ sum $1/p^2+2^{l-L}$ up to
$p\le 2^{L/2+O(l)}$. This costs $O(1/H+2^{-L/2+O(l)})$.
For repeated p between distinct dates use the nonzero
subword constant of [README (3)](README.md) starting
at the earlier odd state. It is at most $3^l$, hence has
$O(l)$ candidate primes. For each one above H the cost
is at most $1/H+2^{l-L}$. Union bounds over dates and
then u sum to the stated error by decreasing $c_2$.

## 3. Products at short words force equal individual ratios

Outside a further $O_A(L^{-A})$ fraction of starts x,
the following holds simultaneously for $u\le R_0$.
Take any $x'$ satisfying the requirements of §2, and
any nonempty $S\subseteq\{0,\ldots,u-1\}$ for which
$\prod_{i\in S}z_i(x)z_i(x')$ is a square. Then
$$
       \frac{z_i(x')}{z_i(x)}=\lambda_0 \quad(i\in S),
       \qquad \operatorname{ht}(\lambda_0)\le 2^{T_u/100},        \tag{5}
$$
where height means the maximum of reduced numerator and
denominator. We require x to pass §2 as well.

Write $t_i'$ for the dates on the second path and put
$$
   \rho_i=\sum_{a<i} 2^{t_a}/3^{a+1},\qquad
          z_i(x)=3^i2^{-t_i}(x+\rho_i)
$$
and similarly with primes for the second path. These
nonnegative rational numbers are strictly increasing with i.
All primes above H cancel exactly between the two selected
products, since each is simple within a path. Therefore
$$
    \prod_{i\in S}(x'+\rho_i')=a\prod_{i\in S}(x+\rho_i),
       \qquad a>0,\qquad \operatorname{ht}(a)\le 2^{O(T_u^2)}.    \tag{6}
$$
Indeed a is a ratio of two products of the small parts
times $2^{\sum_{i\in S}(t_i'-t_i)}$. Each $\rho_i,\rho'_i$
has height at most $2^{O(T_u)}$. The number of possible
parameter tuples, including both lists of dates, S and a,
is $2^{O(T_u^2)}$.

Let $m=|S|$, $\lambda=a^{1/m}>0$, and let bars indicate
averages over S. Taking the positive m-th root of (6) gives
$$
      x'=\lambda x+\delta+O(2^{-L+O(T_u^2)}),\qquad
                      \delta=\lambda\bar\rho-\bar\rho'.          \tag{7}
$$
For example, expand $\log(1+\rho_i/x)$ to first order,
average and exponentiate. The additive error in the
resulting geometric mean is $O((\max_i\rho_i)^2/x)$.

If $\lambda$ is irrational, two different x satisfying
(7) for the same parameters give integers $q\ge1,b$
with $q$ their distance and
$|q\lambda-b|\le2^{-L+O(T_u^2)}$. Write $a=A_1/B_1$
in lowest terms. Then
$$
    1\le|q^m A_1-b^m B_1|
       \le B_1 m (q\lambda+|b|)^{m-1}|q\lambda-b|.
$$
The first inequality uses irrationality of the positive
root. As $|b|\le q\lambda+1$, this implies
$q\ge2^{L/(2u)}$ for large L, using $T_u=O_A(L^{1/10})$.
Thus for each tuple at most $1+2^{L-L/(2u)}$ starts are
exceptional. Even after the union over tuples and u this
has proportion $O_A(L^{-A})$, since
$u\le C_A\log^2 L+1$.

For rational $\lambda$, both $\lambda$ and $\delta$ have
height $2^{O(T_u^2)}$, by the height bounds on a and the
rational means. Hence (7) forces $x'=\lambda x+\delta$
exactly. Substitute in (6) and clear denominators. We have
a polynomial of degree at most u with integer coefficients
of size $2^{O(T_u^4)}$ vanishing at $x\ge2^L$. The elementary
root bound forces the polynomial to vanish identically.
The linear factors match in increasing order because
$\lambda>0$, so $\delta+\rho_i'=\lambda\rho_i$ for every
$i\in S$. In particular
$$
      z_i(x')/z_i(x)=2^{t_i-t_i'}\lambda\qquad(i\in S).
$$
All ratios have zero two-adic valuation. Thus the exponent
$t_i-t_i'$ is constant on S and all ratios agree. If S
has at least two elements, any prime above H remaining
in the reduced numerator or denominator would divide two
states on one path. For a singleton, the square condition
already forbids such a remaining prime. The small part
bounds now give (5).

## 4. From the forced ratios to rank

Use the intersection of the good sets in §§1–3 for
$\mathcal G$. Fix $x\in\mathcal G$ and $r<R_0$.
For each partner of rank r there exists a nonempty mask
within the first $u=r+1$ dates in odd time. By (5) some
$i\le r$ has $z_i(x')=\lambda_0 z_i(x)$ with at most
$2^{2T_u/100}$ possibilities for $\lambda_0$. For each
such choice and each possible $t_i'$ in (4), the affine
formula places $x'$ in an interval of length at most
$$
      2^D(t_i'+1)^3\,2^{t_i'-\gamma i}
                   \le 2^{2D+(2.28-\gamma)r}(3T_u+1)^3 .
$$
Including all i and dates and integer rounding now gives
(2), since $2.28-\gamma+0.02<0.8$ and the polynomial
factors can be absorbed into $2^{0.1r+O(D)}$.
The estimate (3) follows by summing the geometric series
with ratio $2^{-0.1}$.

## 5. Retaining the prime density

For completeness use the elementary Selberg weight below.
Put $Z=\lfloor P^{1/10}\rfloor$, $G=\sum_{b\le Z}\mu(b)^2/\phi(b)$
with $\mu$ here the Möbius function and $\phi$ Euler's totient.
Then $G\gg\log Z$ by the elementary positive density of
squarefree integers. Set
$$
   \lambda_d=d\sum_{b\le Z:\,d\mid b}
                      \mu(b/d)\mu(b)/(G\phi(b)),\qquad
          w(m)=\left(\sum_{d\mid m,\ d\le Z}\lambda_d\right)^2 .
$$
Thus $|\lambda_d|\le d$, $\lambda_1=1$, and $w(p)=1$
at all primes considered. By divisor inversion,
$$
   \sum_{d,e\le Z}\frac{\lambda_d\lambda_e}{[d,e]}
    =\sum_{b\le Z}\phi(b)
             \left(\sum_{d\le Z:\,b\mid d}\lambda_d/d\right)^2
    =1/G ,
$$
where $[d,e]$ is the least common multiple.
It follows that $\sum_{P\le m\le2P} w(m)=P/G+O(Z^4)$.

For a nonempty S write $Z_S(x)=\prod_{i\in S} z_i(x)$.
As in [SYMBOLS §3](SYMBOLS.md), majorize a nonnegative
sum of squares over p by the corresponding sum over odd m,
now weighted by $w(m)$. For a pair $x,x'\in\mathcal G$,
$R=Z_S(x)Z_S(x')\le2^{4L^2}$. If R is square, the resulting
coefficient divided by the prime count is $O(1)$ by the
weight estimate. Otherwise, expand the weight. On odd m
divisible by $[d,e]$, either that multiple is even and
the sum is empty, or multiplicativity reduces the inner
sum to a constant times the Jacobi sum on an interval of
odd cofactors. As in SYMBOLS this is $O(R)$ by periodicity
and a zero complete sum. Therefore the coefficient divided
by the prime count is $O(R Z^4\log P/P)=O(2^{-5L^2})$
for large L.

For arbitrary complex weights $a_x$ on $\mathcal G$ we
obtain
$$
   \mathbb E_p\sum_{\varnothing\ne S\subseteq[0,d)}
       \left|\sum_x a_x\left(\frac{Z_S(x)}p\right)\right|^2
           \ll_A 2^{d+C_0D}\sum_x|a_x|^2 .                       \tag{8}
$$
Indeed the nonsquare terms are negligible even after
summing over all masks and using
$(\sum|a_x|)^2\le2^L\sum|a_x|^2$.
For square terms sum (3) with
$2|a_xa_{x'}|\le |a_x|^2+|a_{x'}|^2$ and use symmetry.

## 6. Total variation and simultaneous lengths

The support lower bound of (1) is immediate on each
cell with $\log B<d-h$. For the upper bound in a cell
of size b use weights $1/b$ on its good starts. As in
SYMBOLS (6), (8) and Walsh Parseval give an expected
sum norm error against the uniform law of the same mass
bounded by $O_A(2^{(d+C_0D-\log b)/2})$. Sum over **all**
$d\le\log b-h$ inside the cell. The geometric series
costs $O_A(2^{(C_0D-h)/2})$. Average over cells.
Outside these comparisons charge at most the probability
of the smaller cells in (1) for each d, and the discarded
bad mass once for that d.

Take $D=\max(1,\lfloor\min(h/(4C_0),L^{1/10})\rfloor)$.
The bad mass is $O_A(2^{-c\sqrt h}+L^{-A})$, using
$2^{-c_0 L^{1/20}}\ll_A L^{-A}$ when the cap applies.
Markov's inequality bounds the probability that the
summed good error exceeds $2^{-h/8}$ by $O_A(2^{-h/8})$.
This proves (1).
