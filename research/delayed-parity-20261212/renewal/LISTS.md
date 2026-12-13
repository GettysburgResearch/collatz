# The size of a Fourier list for small fixed error

**PROPOSED written theorem.** We use the projection and code
of [ENTROPY](../trace/ENTROPY.md), including its entropy
lower bound, and the translated-pair survival bound from
[FUSION](../probe/FUSION.md). The new estimate bounds
all moments of the information needed to give a lift of
a frequency, conditional on its earlier residue. This
rules out carrying the order-$\sqrt n$ entropy on a
vanishing mass of frequencies. Consequently the list
size in ENTROPY is sharp in n at sufficiently small fixed
error.

## 1. Results

Let $Q_j(x)$ be the number of odd departures through j
shortcut steps of the Collatz map T. Use arbitrary
complex numbers $|b_d|=1$ and put
$$
   f_{j,b}(x)=b_{Q_j(x)}(-1)^{T^j x},\qquad
   p_{j,b}(h)=|\widehat f_{j,b}(h)|^2
                     \quad(h\bmod 2^{j+1}).
$$
Fourier coefficients use normalized counting measure.
Take p equal to any $p_{n,b}$ or their average $\rho_n$
over independent uniform phases. For $0\le i<n$ write
$\pi_i h=h\bmod 2^{i+1}$ and $p^i=(\pi_i)_*p$.
Use base-two logarithms and define
$$
       I_{i,n}^{p}(h)=\log_2\frac{p^i(\pi_i h)}{p(h)}
                                  \qquad(h\sim p).
$$
Thus this is the nonnegative information of h given its
residue, with value $+\infty$ permitted off the support.
All the distributions are on odd frequencies, so
$I_{0,n}^{p}=-\log_2 p$ on their support.

**Theorem.** Uniformly in these choices and every $s\ge1$,
$$
  \boxed{\displaystyle
        \|I_{i,n}^{p}\|_{L^s(p)}\ll s^2\sqrt{n-i},\qquad
   p\{I_{i,n}^{p}>t\sqrt{n-i}\}\ll e^{-c\sqrt t}\quad(t>0).}       \tag{1}
$$
In particular there are absolute $c_0,\epsilon_0>0$ such
that **every** list of frequencies carrying at least
$1-\epsilon_0$ of p has at least $2^{c_0\sqrt n}$ elements
for large n. This applies separately to every vector b,
including the unweighted parity sign. The same lower bound
holds for each of $\omega_n,\nu_n$ in ENTROPY (2).
In the other direction the common list of ENTROPY gives
$2^{O(\sqrt n)}$ at fixed error, simultaneously in b and
for $\rho_n$. The constants here do not give an effective
range of errors, and no short-interval approximation in
the input variable is asserted.

We first show that a translated difference costs little
additional information, after weighting by the squared
size of the difference. This gives just the gain needed
at a bad interval of the code.

## 2. Energy of a translated difference under projection

Fix j and let p be either law at j. For an integer c
write $L_c=1+\log_2(1+|c|)$ and use the subprobability
$$
       \sigma(h)=\sin^2(\pi c h/2^{j+1})\,p(h).
$$
For $0\le k\le j$ the projection $\sigma^k$ satisfies
$$
 \boxed{\displaystyle
      \sigma^k\le \sum_{d=0}^{j-k}\lambda_d(3^d)_*p_{k,d},
       \qquad \sum_d\lambda_d\ll\sqrt{L_c/(1+j-k)} .}             \tag{2}
$$
Here the coefficients are nonnegative,
$(3^d)_*$ denotes multiplication on frequencies,
$p_{k,d}=p_{k,b^{+d}}$ for phase shift $b^{+d}_u=b_{u+d}$
in the first case, and $p_{k,d}=\rho_k$ in the second.

Indeed $\sigma$ is the Fourier energy of
$(f_{j,b}(x+c)-f_{j,b}(x))/2$, averaged over phases
in the second case. Put $a=j-k$ and $x=r+2^a y$
with $0\le r<2^a$ and $y\bmod2^{k+1}$. The energy
projected to a residue h modulo $2^{k+1}$ is the
average over r of the Fourier energy at h of these
functions of y. This follows by Parseval over r on
summing over the lifts of h.

On the two arms $z=r,r+c$ we have
$$
         Q_a(z+2^a y)=Q_a(z)=d,\qquad
         T^a(z+2^a y)=T^a z+3^d y.
$$
If the counts and states agree the difference vanishes.
This fusion test depends only on r even when one
representative wraps around the period, by the displayed
identities. Otherwise the squared difference divided by
four is bounded in frequency by the average of the
two squared moduli. Each arm gives $(3^d)_*p_{k,d}$
by the affine substitution in y. Thus the sum of the
coefficients can be bounded by the survival probability
through a. By the first bound argument of ENTROPY §1
using FUSION (2), this is $O(\sqrt{L_c/(1+a)})$,
using the trivial bound for large log height.
The case $c=0$ is immediate. This proves (2) including
$k=j$.

## 3. An estimate on high frequencies

Temporarily fix a horizon N. For integers $s\ge2$ let
$$
   M_s=\sup_{\substack{0\le i<j\le N\\p\text{ at }j}}
           \frac{\|I_{i,j}^{p}\|_{L^s(p)}}{\sqrt{j-i}},
       \qquad A_s=\max(M_s,s^2).
$$
These numbers are finite since the alphabets are finite,
uniformly even in the phase choices by
$\sup_{0<x\le1}x|\log x|^s<\infty$.
We claim that for every integer $l\ge1$,
$$
 \boxed{\displaystyle
   \int_{\|h/2^{j+1}\|\ge 2^{-l}}
         (I_{i,j}^p)^s\,dp
          \le C s A_s^s\sqrt l\,(j-i)^{(s-1)/2} .}                \tag{3}
$$
Here $\|\cdot\|$ denotes distance to an integer. All constants
written C may increase by absolute factors, independent of
s and N.

First estimate the moment with $d\sigma$ in place of the
restriction on the left. Set $m=j-i$. Split the digits
between i and j using the distances
$$
        m_0=m,\qquad m_{a+1}=\lfloor m_a/s^2\rfloor
$$
until reaching zero. At a positive distance $m_a$, put
$v=j-m_a$ and $k=j-m_{a+1}$. The contribution to
$I_{i,j}^p$ from the digits in $(v,k]$ is
$$
          Y=\log_2\frac{p^v(\pi_v h)}{p^k(\pi_k h)} .
$$
All these contributions add to $I_{i,j}^p$. For a possible
upper residue $x=\pi_k h$ define
$$
        Z(x)=\min_{0\le d\le j-k}
                       I_{v,k}^{p_{k,d}}(3^{-d}x)
$$
using inverses modulo $2^{k+1}$ and taking infinite
information off each support. This is finite almost
everywhere for $\sigma^k$ by (2). Then
$$
 \begin{aligned}
      \|Z(\pi_k h)\|_{L^s(\sigma)}
          &\le M_s\sqrt{k-v}
                           \left(C\sqrt{L_c/(1+j-k)}\right)^{1/s}\\
          &\le M_s (Cs)^{1/s} L_c^{1/(2s)}m_a^{(s-1)/(2s)} .
 \end{aligned}                                                    \tag{4}
$$
Indeed in each summand of (2) one can use just
that d in the minimum, and $1+j-k\ge m_a/s^2$.

The excess $Y-Z$ is inexpensive. For each lower residue
$y\bmod2^{v+1}$,
$$
              \sum_{\pi_v x=y} 2^{-Z(x)}\le j-k+1.
$$
This holds by bounding the maximum of the conditional
probabilities by their sum over d, since multiplying
by $3^{-d}$ respects the projection to v. As
$\sigma^k\le p^k$, it follows that
$$
        \int 2^{Y-Z}\,d\sigma\le j-k+1\le m+1 .
$$
Also $\|\sigma\|_1\ll\sqrt{L_c/m}$ by (2) at $k=0$.
Thus with $a_0=2\log_2(2+m)$ the mass of
$\{Y-Z>a_0+t\}$ is $O(\sqrt{L_c/m}\,2^{-t})$ for
$t\ge0$. Integrating this bound and using the total
mass below $a_0$ gives
$$
       \|(Y-Z)_+\|_{L^s(\sigma)}
                 \ll (\log_2(2+m)+s)(L_c/m)^{1/(2s)} .           \tag{5}
$$

Sum (4)–(5) by the triangle inequality. There are
$O(\log(2+m))$ pieces and
$(\log(2+m)+s)\log(2+m)\ll s\sqrt m$. Consequently
$$
  \|I_{i,j}^p\|_{L^s(\sigma)}
     \le \sqrt m\,(L_c/m)^{1/(2s)}
        \left(\frac{(Cs)^{1/s}}{1-s^{-1+1/s}}M_s + C s\right).
$$
The s-th power of the parenthesis is at most
$C' s A_s^s$. Indeed $s^{1/s}$ stays bounded,
$(1-s^{-1+1/s})^{-s}$ is bounded on integer $s\ge2$,
and $Cs/A_s\le C/s$. The ratio $s^2$ in the successive
lengths above keeps the constant after exponentiation
polynomial in s.

Finally average over $1\le c\le2^{l+1}$. On the indicated
frequency event this average of the squared sines is
bounded below by an absolute positive constant, by
the geometric sum bound in ENTROPY (4). As $L_c\ll l$,
we obtain (3).
## 4. Coding from the last small information value

Fix $0\le i<n\le N$, $m=n-i$, and couple the centered
integer frequencies $h_j$ through date n using ENTROPY §2.
Thus
$$
            h_{j+1}\equiv3^{e_j}h_j\bmod2^{j+1},
                            \qquad e_j\in\{0,1\}.
$$
Put $d_j=\sum_{a=j}^{n-1}e_a$. Conditional on $d_j$ the
law of $h_j$ is $p_{j,d_j}$ as in §2 with phases shifted
from n. Indeed the construction in ENTROPY first chooses
the e's from n downwards and uses the corresponding law
at j, then samples all later lifts by their conditional
probabilities. Later lifts do not reweight the choices
already made. Set
$$
                 X_j=I_{i,j}^{p_{j,d_j}}(h_j)\qquad(i\le j\le n)
$$
with $X_i=0$.

For every $i\le r\le n$, let $\mathcal L_{r,n}$ be the
following prefix description length of $h_n$ from $h_r$.
Use all maximal aligned dyadic intervals in $[r,n)$,
processing in increasing order. Here an aligned interval
$[a,a+l)$ has $l=2^b$ and l divides a. For each such
interval encode according to ENTROPY §3, recursively
halving bad intervals. A good interval has
$h_{a+l}=3^d h_a$ as centered integers for some
$0\le d\le l$. Use one flag bit and on good intervals
$\lceil\log_2(l+1)\rceil$ bits for d. For a bad singleton
give the e and lift bits. Every description recovers the
final frequency given $h_r,r,n$, without needing any
phases.

There is a nonnegative random variable W with
$\Pr(W>t)\le 2^{-t}$ for $t\ge0$ such that simultaneously
for all r,
$$
            X_n-X_r\le\mathcal L_{r,n}
                                  +2\log_2(1+m)+W.              \tag{6}
$$
To see this fix r and condition on any value
$y=\pi_i h_n$ of positive probability. Then
$$
    \mathbb E\left[2^{X_n-X_r-\mathcal L_{r,n}}
                                    \mid \pi_i h_n=y\right]
                          \le n-r+1 .
$$
Indeed for a given $d_r$ we know $\pi_i h_r=3^{-d_r}y$.
Each value of $h_r$ and valid description specifies
one $h_n$. The conditional probability of this triple
of $d_r,h_r$, description is no larger than that
of the specified $h_n$, namely $2^{-X_n}$. For each
$h_r$ the sum of $2^{-\mathcal L_{r,n}}$ over distinct
descriptions is at most one by the prefix property.
Also $\sum 2^{-X_r}\le1$ over possible $h_r$ for the
given $d_r,y$, by conditional probability normalization.
These estimates give the displayed bound, including
$r=i$. Sum over r and use Markov's inequality for the
positive part of the maximum excess in (6).

For length $l=2^b\le m$ let $\mathcal J_l$ be all
multiples of l in $[i,n]$, and put
$$
           B_{j,l}=\{\|h_j/2^{j+1}\|\ge 2^{-2l-2}\}.
$$
There are at most two maximal intervals of each length
in $[r,n)$, since any other such interval would have a
sibling also in that range. Their flags and any
associated d or singleton bits cost $O(\log^2(2+m))$.
All other visited intervals are children of bad parents.
A bad parent of length l has some endpoint j satisfying
$B_{j,l}$, by the small-endpoints argument of ENTROPY §3.
Each endpoint belongs to at most two parents of that
length, and the two children cost $O(1+b)$ bits at
their own level. Endpoints equal to r cost at most
$O(\log^2(2+m))$ overall, whether or not bad.

For $t\ge0$ take r to be the last index with $X_r\le t$.
It exists since $X_i=0$ and may depend on the entire
path. Every later endpoint satisfies $X_j>t$.
By (6), enlarging an absolute constant C and setting
$$
                  Z=(X_n-C\log^2(2+m)-W)_+ ,
$$
we have the pathwise estimate
$$
     (Z-t)_+\le C\sum_{\substack{l=2^b\le m\\ b\ge0}}
                    (1+b)\sum_{j\in\mathcal J_l,\ j>i}
                            \mathbf1_{B_{j,l}}\mathbf1_{X_j>t}.
                                                                    \tag{7}
$$
No conditional independence at this last index is used.
The same W works for every t.

## 5. Closing the moment bounds

For integer $s\ge3$ integrate (7) against
$s(s-1)t^{s-2}\,dt$ and take expectations. This gives
$$
  \begin{aligned}
      \mathbb E Z^s
        &\le C s\sum_{l=2^b\le m}(1+b)
            \sum_{j\in\mathcal J_l,\ j>i}
                         \mathbb E[\mathbf1_{B_{j,l}}X_j^{s-1}]\\
        &\le C' s^2 A_{s-1}^{s-1}
            \sum_{l=2^b\le m}(1+b)(1+m/l)\sqrt l\,m^{(s-2)/2}\\
        &\le C'' s^2 A_{s-1}^{s-1}\,m^{s/2}.
  \end{aligned}                                                     \tag{8}
$$
For the second line apply (3) at $2l+2$ conditional
on each $d_j$. The last sum converges after dividing by
$m^{s/2}$ since $\sum_b(1+b)2^{-b/2}<\infty$.
By the tail bound on W, $\|W\|_s\ll s$. Also
$\log^2(2+m)\ll\sqrt m$. Return to $X_n$ and take
the supremum to obtain
$$
          M_s\le C_0 s+
                 (C_1 s^2)^{1/s}A_{s-1}^{1-1/s}.                 \tag{9}
$$
Since $M_2\le M_3$, the case $s=3$ bounds $M_3$ by
an absolute constant independently of N. Inductively
$M_s\le C_2 s^2$ for all integers $s\ge2$. Indeed choose
$C_2\ge\max(1,C_0,C_1)$ large enough for the initial
cases. The second term on the right of (9) is then at
most $C_2 s^2(1-1/s)^{2-2/s}\le C_2(s^2-s)$.
This proves the moment estimate in (1), including
real exponents by rounding up. Markov with an integer s
a small constant times $\sqrt t$ gives the tail bound.

For the list consequence apply ENTROPY (1) and the
second moment in (1) here. For any list A of p-mass
at least $1-\epsilon$,
$$
    c\sqrt n\le\mathbb E I_{0,n}^{p}
        \le\log_2 |A|+O(1)+C\sqrt{\epsilon n}.
$$
The estimate on A uses the entropy bound by the log
of its size after conditioning, that on the complement
uses Cauchy–Schwarz. Take $\epsilon_0$ sufficiently small.
A list for $\omega_n$ projects to one for $\rho_n$.
From a list for $\nu_n$ take its images under all
multipliers $3^q$ for $0\le q\le n$ to obtain a list
for $\rho_n$, costing a factor at most $n+1$.
This completes the lower bound with a possibly smaller
$c_0$.
