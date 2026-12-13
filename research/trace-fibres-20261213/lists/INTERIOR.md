# Fair binary digits inside a critical excursion

**PROPOSED written theorem.** The parity digits are biased, with
limiting local density $p=\log_3 2$ away from the ends. The input
digits become fair even if we retain nearly the entire parity tape.
The point is that varying the odd count randomizes a unit multiplier
in a finite binary ring. This works also when a long piece of
the input is read through a fixed invertible affine transformation.

## 1. Statement

Write $H=H_2(p)$ for Shannon entropy in bits. Use the setting
of [BALLOT](BALLOT.md) and condition $P_n$ on $Q_n=k$, where
$y=k-pn\in[0,A]$ with A fixed. Call this law $P_{n,k}$.
We can also take $P_\infty$, in which case set $n=\infty$.
Let $D=\min(m,n-m)\to\infty$. Fix $0<\delta<H/2$ and take
$$
     1\le t\le(H/2-\delta)\log_2 D .
$$
For a deterministic odd a and integer b, read
$$
     Z=\left\lfloor\frac{[a X+b]_{2^m}}{2^{m-t}}\right\rfloor ,
$$
using nonnegative representatives and the ordinary input X.
Take a window of B parity digits on either side of date m,
$B=\lfloor D^{1-\eta}\rfloor$ for sufficiently small
$\eta=\eta(\delta)>0$. Reveal **all parities outside the
window**, $Q_m$, and in fact all the digits within the window
except the order in the last
$d=\lfloor(1/2-\eta)\log_2 D\rfloor$ dates before m.
Call this information $\mathcal F$. Then, uniformly in a and b,
$$
    \boxed{\displaystyle
     \mathbb E\,d_{\rm TV}\big(\mathcal L(Z\mid\mathcal F),
                     {\rm Unif}[0,2^t)\big)\ll_{A,\delta} D^{-c_\delta}}
                                                                      \tag{1}
$$
for some $c_\delta>0$. The right-hand law is discrete. Consequently
for any odd a,
$$
    \mathbb E\left|
       \mathbb E(e(aX/2^m)\mid\mathcal F)
       \right|\ll_{A,\delta} D^{-c'_\delta},
       \qquad e(u)=\exp(2\pi i u).                                 \tag{2}
$$
In (2) use the largest permitted t and approximate the exponential by
its value at the left endpoint of each bin. One can further multiply
by any bounded $\mathcal F$-measurable variable. By truncating the
endpoint using BALLOT (1)–(3), the corresponding unconditioned $P_n$
limits also hold with error $o(1)$.

## 2. Making room for a random count

For $S_i=Q_i-pi$ we have
$$
      P_{n,k}(S_j\le v)\ll_A(1+v)^3
              (1+\min(j,n-j))^{-3/2}.
$$
Use the two polynomial killed-kernel bounds in BALLOT §3, divide by
$K_n(0,y)\gg_A n^{-3/2}$ and sum. The same holds at infinity by
the prefix limit (the fixed-endpoint limit follows from BALLOT (3)).
Set $j=m-B$ and $v=\sqrt B\log D$. The probability of
$S_j\le 4v$ is polynomially small.

The probability that a centered partial sum within the length $2B$
window exceeds v in absolute value is superpolynomially small in D.
Indeed the law through the end of the window relative to iid is
$O_A(1+D)$ if $m\le n/2$, by the completion kernel and $n-m-B\gg n$.
At infinity use BALLOT §3. If $m>n/2$ read backwards from y, using
the same bound for the reversed walk. In either direction the
maximal partial sum is controlled by twice the maximum from the
end first read. Apply Hoeffding and the union bound.

Thus except at polynomial cost we can condition on the exterior
and total count L of the window, with $S_j>4v$ and
$|L-2pB|\le v$. The order given this information is uniform
subject to the barrier, by the constant mass of words of fixed
grade. At infinity use the prefix formula (7) of BALLOT and
condition first on finite exterior data, then take the limit.
Removing the barrier in this conditional experiment changes TV
by a superpolynomially small amount by the hypergeometric
concentration bound and a union bound over partial sums. This
replacement is legitimate for (1), since expected conditional TV
is the TV of the joint law against its marginal times the fixed
target, changing by at most twice the joint perturbation.

## 3. A permutation followed by a random multiplier

In this uniform order model let q be the number of ones on
$[m-d,m)$. Except with probability $D^{-c}$ it satisfies
$|q/d-p|\le\epsilon$ for any fixed sufficiently small $\epsilon>0$.
Condition on q. In the remaining $2B-d$ dates the count on
$[m-B,m-d)$ is hypergeometric with both sample and complement
of order B and success proportion near p. Its point masses are
unimodal with maximum $O(B^{-1/2})$ by the adjacent ratio and
Stirling's bounds. The distribution modulo any integer h therefore
has atom bound $1/h+O(B^{-1/2})$, by splitting either side of
the mode into groups of h. This bound also holds for $Q_m$ modulo h.

Holding fixed the rest of the tape, the remaining random permutation
w gives
$$
   X\equiv x_0-2^{m-d}3^{-Q_m} C_w\pmod {2^m},
   \qquad 2^d T^d z=3^q z+C_w
$$
on its d-bit parity class, for an exterior-dependent $x_0$.
The $M=\binom d q$ values of $C_w$ are distinct modulo $2^d$ by
the parity bijection. Hence Z is obtained by dividing the circle
$\mathbb Z/2^d$ into $2^t$ equal bins after multiplying these M
points by $-a3^{-Q_m}$ and translating. The translation may depend
arbitrarily on the revealed data.

For any odd multiplier u define
$$
       F_u(l)= M^{-1}\sum_w e(l u C_w/2^d).
$$
For each nonzero frequency $l\bmod2^d$ of conductor $2^r$ the
law of $lu$ for $u=-a3^{-Q_m}$ given q and the window exterior
and total has atom bound $O(2^{-r})$. Indeed the order of three
modulo $2^r$ is $2^{r-2}$ for $r\ge3$ by successive squaring,
and $2^d\ll\sqrt B$. For low conductors the projection of the
point set may have repetitions, with multiplicity at most
$2^{d-r}$. It follows by Parseval that
$$
          \mathbb E |F_u(l)|^2 \ll 2^{d-r}/M.                       \tag{3}
$$

## 4. Binning, including low conductors

To avoid any loss at low conductors, smooth the discrete
distribution on the circle with the uniform probability on a
consecutive interval of length $J=\lfloor 2^{d-t}D^{-\zeta}\rfloor$
for small fixed $\zeta>0$. Denote that kernel by K. The expected
squared $L^2$ distance of the smoothed **density relative to uniform**
from one is at most
$$
      \ll M^{-1}\sum_{r=1}^d 2^{d-r}
            \sum_{h\ {\rm odd}\bmod 2^r}
              \left|\frac1J\sum_{j=0}^{J-1} e(jh/2^r)\right|^2
      \ll d\, 2^d/(JM).
$$
Indeed the inner sum is $O(2^r/J)$ by the geometric progression
bound summed over the two directions from zero. This estimate
uses no independence of the translation. The TV after smoothing
is at most half the square root in expectation. For an arbitrary
union of bins its probability under the original law is bounded
by the smoothed probability of the J-neighborhood, and conversely
use the complement. Under uniform measure the neighborhood costs
at most $2^{t+1} J/2^d$ additional mass. This proves (1) since
$\log_2 M\ge d(H-O(\epsilon))-O(\log d)$ and we can choose
$\eta,\epsilon,\zeta$ small in terms of $\delta$.

The same proof applies to a finite collection of disjoint windows
with all their selected d-bit permutations hidden and all their
counts retained. For the joint conclusion order the output bins
chronologically. Earlier bins are known when all permutations
except a later one are revealed. Conditional TV and the triangle
inequality give the sum of the individual errors, even if the
number of windows grows. The uniformity in a is a supremum over
deterministic choices before the experiment. A choice based on
the revealed grade could undo the random multiplier.
