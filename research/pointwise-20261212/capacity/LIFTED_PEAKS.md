# Uniform Fourier cancellation through the native binary period

**Proposed written corollary of
[TERMINAL_PROJECTIONS](TERMINAL_PROJECTIONS.md).** With binary
Haar x, let $T(2z)=z$, $T(2z+1)=3z+2$ and let $Q_t$ be the
odd count through t steps. As there, take any separate complex
functions $b_q$ on $\mathbb Z_2$ with $\|b_q\|_2\le1$, and put
$$
                G_q(x)=1_{Q_t(x)=q}b_q(T^t x).
$$
There are absolute $c,\delta>0$ such that for every nonzero
dyadic frequency $\theta$ of order at most $2^t t^c$,
$$
          \boxed{\qquad
               \sum_{q=0}^t |\widehat G_q(\theta)|
                     \ll t^{-\delta}.
          \qquad}                                                \tag{1}
$$
The Fourier transform is normalized by Haar probability.
In particular any mean-zero functions of the joint grade and
terminal residue modulo a power of two up to $t^c$, bounded
in modulus by one, have a power saving on **every** Fourier
coefficient. Indeed their entire input period divides $2^t$
times that terminal modulus. With unrestricted terminal tests
the displayed range on the input frequency is needed in this
proof.

## 1. One carrier for all grades

Put $e(u)=\exp(2\pi i u)$. For a dyadic frequency v the expression
$3^{-q}v$ is its unique dyadic preimage under multiplication by
$3^q$. Define
$$
     C_{t,v,q}(x)=1_{Q_t(x)=q}e((3^{-q}v)T^t x),\qquad
     P_{t,v}(\theta)=\sum_q |\widehat C_{t,v,q}(\theta)|^2.
$$
Here $P_{t,v}$ is a probability distribution on dyadic points by
Parseval, supported on $2^t\theta=v$. In fact if a suffix input
digit block is translated by $2^t z$, the grade q stays fixed
and the terminal state translates by $3^q z$. Hence at the
frequency $\theta$ only the terminal Fourier coefficient of
$b_q$ at $3^{-q}(2^t\theta)$ contributes. Writing $v=2^t\theta$,
$$
         \widehat G_q(\theta)=
             \widehat b_q(3^{-q}v)\,\widehat C_{t,v,q}(\theta).
                                                                    \tag{2}
$$
One may first expand a finite Fourier sum and then use $L^2$
approximation. In particular the first factor has modulus at most
one.

Apply TERMINAL_PROJECTIONS (1) to the terminal exponentials defining
C. Summing over grades gives, uniformly over v, the arcsine law
with power error $O(t^{-\kappa})$ for
$-\log\|\theta\|/(\lambda t)$ under $P_{t,v}$, with the value
$+\infty$ assigned at zero. Here $\lambda=\log2-\tfrac12\log3$.
The omitted normal bins with grades outside $[0,t]$ have exponentially
small mass. Decrease $\kappa$ if necessary so $\kappa<1/10$.
In particular every segment
$$
                S=\{3^j y:0\le j\le L\}
$$
from a nonzero dyadic point has
$P_{t,v}(S)\ll\sqrt{(1+L)/t}+t^{-\kappa}$, exactly as in
[TERMINAL_ARCSINE (13)](TERMINAL_ARCSINE.md).
The initial part of logarithmic radius $\le L\log3+2$ costs this
much. Starting at the first deeper point all further products have
no wrap about zero, so the remaining logarithmic radii lie in one
interval of length $L\log3$.

## 2. Transfer with a moving carrier

With $[a]$ denoting multiplication by a, one has
$$
       [2]_*P_{t+1,v}=\tfrac12(P_{t,v}+[3]_*P_{t,v/3}).           \tag{3}
$$
Indeed split the two-point correlations with input shift $2h$
by common parity. On the even side use shift h with unchanged
grade and carrier in the lower row. On the odd side both
initial grades shift by one and the next shift is $3h$, giving
the carrier $v/3$. The sum of the grade-diagonal correlations
is exactly the corresponding Fourier coefficient of the measure.
Iterating (3) k times gives the binomial average of
$[3^j]_*P_{t-k,3^{-j}v}$ for $j\sim\operatorname{Bin}(k,1/2)$.

First take $\theta$ of order at least $2^t$ and at most $2^t t^c$,
so v has order at most $t^c$. With $k=\lfloor t/2\rfloor$,
$$
 P_{t,v}(\theta)\le
      \sum_{j=0}^k 2^{-k}\binom kj
              P_{t-k,3^{-j}v}(3^{-j}2^k\theta).                   \tag{4}
$$
Indeed the atom lies over its image point, and multiplication by
three permutes the dyadic points. For large t the indicated points
are distinct, since $2^k\theta$ has order at least $2^{t-k}$
and three has order $2^{l-2}$ modulo $2^l$ for $l\ge3$.
Restrict j to within $\sqrt t\log(2+t)$ of the mean at negligible
cost. These points lie in a single segment S read in reverse.
There are at most $t^c$ different carriers. For each one bound
the sum of masses by its mass of S, which is $O(t^{-\kappa})$.
The largest binomial probability is $O(t^{-1/2})$. With
$c=\kappa/2$ this gives $P_{t,v}(\theta)\ll t^{-1/2-\kappa/2}$.

Sum the absolute values in (2) by Cauchy–Schwarz on grades within
$\sqrt t\log(2+t)$ of $t/2$. Outside that band bound the second
factor by $\Pr(Q_t=q)$. We obtain (1) with exponent $\kappa/8$
in this order range.

## 3. Earlier denominators

For order $2^d$ with $1\le d<t$, v is zero. Write
$A_l(q)=\widehat{1_{Q_l=q}}(\theta)$ and
$p_l(q)=\Pr(\operatorname{Bin}(l,1/2)=q)$ for integer q.
At fixed low d digits of x the remaining count has law $p_{t-d}$,
independent of those digits. Thus
$$
                A_t=A_d*p_{t-d}
$$
in the grade variable. If $d\ge\sqrt t$ use the preceding result
at t replaced by d and contraction of the sum norm. If $d<\sqrt t$
use $\sum_q A_d(q)=0$ since $\theta\ne0$. Subtract the common
translate of $p_{t-d}$ by $\lfloor d/2\rfloor$ inside the convolution.
The sum distance between a binomial and its unit translate is
$O(1/\sqrt{t-d})$ by unimodality. Since $|A_d(q)|\le p_d(q)$,
the resulting sum norm is at most
$$
           \frac{C}{\sqrt{t-d}}\sum_q p_d(q)|q-\lfloor d/2\rfloor|
                    \ll\sqrt{d/t}.
$$
This proves (1) throughout, for instance with $\delta=\kappa/16$.
The argument concerns Fourier bias on a full binary period. It
gives no pointwise conclusion for an individual ordinary input.
