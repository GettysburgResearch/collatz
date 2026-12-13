# A one-sided test in an arbitrarily slowly growing band

**PROPOSED written theorem.** Use the shortcut T, odd-positive
sign $E_n=2(T^n x\bmod2)-1$ and Fourier projection $F_k$ of
[FILTER](FILTER.md). Let $X$ be positive integral,
$\log_2 X=\mu n+O(1)$ with
$\gamma=\log_2 3$, $\mu=1-\gamma/2$. Choose an integer k with
$$
      b=\log_2(2^n/(3^k X))\to+\infty,\qquad b=o(\sqrt n).
$$
For every such sequence we claim
$$
 \boxed{\begin{aligned}
     \frac{\sqrt n}{b} F_k\longrightarrow 0
          &\quad\text{if all positive starts hit one},\\
     \liminf\frac{\sqrt n}{b} F_k>0
          &\quad\text{if any positive start misses one}.
 \end{aligned}}                                                    \tag{1}
$$
Thus even $k=\lfloor n/2-\log\log n\rfloor$ can be used.
Here $F_k$ sums full-period parity coefficients against the
exact interval kernel at the centered indices divisible by
$3^k$. It itself tends to zero in both cases. The gain in
using this small projection is that the relevant frequencies
have **arbitrarily slowly growing cofactors**, in a precise
sense given in [PROFILE](PROFILE.md).

The argument uses the entire series of positive starts with
a known weight from the real density f. This gives strictness
directly, without the atomlessness argument needed for the
unprojected test [UNWEIGHTED](../local/UNWEIGHTED.md). The
additional signed term comes from the ordinary logarithmic
boundary. Even in the presence of escapes it cannot cancel
the persistent contribution from f.

**Prior work.** Compare [SIGNED](../trace/SIGNED.md) for
a smooth logarithmically averaged test on the limiting profile
and [PR 229, Balance](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md)
for the two sources of weights in an invariant distribution.
The expansion below retains the exact phase on a sharp
interval and applies to finite Fourier coefficients. We use
FILTER with its inputs, including TAO (1) for FILTER (4)
and the positivity of f from
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).

## 1. The whole transition at bounded multiples of the square root

Use $A_j,B_j,D_j,R_j,U_d$ as in FILTER. Write
$L=\log3$ with natural log, $\alpha=1/\gamma=\log_3 2$,
$\rho=\alpha-1/2$, $\theta=\log_3(2^n/X)$ and
$\delta=n/2-k$. Define
$$
 \begin{split}
    C_j(\theta)&=\sum_{r\in\mathbb Z}D_j(3^{r+\alpha j-\theta}),\\
    J_j&=\sum_{x>0,\ x\ {\rm odd}} f(x)E_j(x).
 \end{split}
$$
Both are bounded uniformly, using FILTER (4) and the
inverse-square envelope. $C_j$ is one-periodic in $\theta$.
For $0\le b\le C\sqrt n$, with C fixed, we have
$$
 \boxed{\displaystyle
  F_k=\frac2{\sqrt n}\sum_{1\le j\le b}
       \left[\phi\left(\frac{2\rho j}{\sqrt n}\right)C_j(\theta)
              +\phi\left(\frac{2\delta-j}{\sqrt n}\right)J_j\right]
                       +O_C(n^{-1/2}),}                          \tag{2}
$$
where $\phi(t)=e^{-t^2/2}/\sqrt{2\pi}$. In particular
$$
   F_k=\frac{2\phi(0)}{\sqrt n}\sum_{1\le j\le b}
               (C_j(\theta)+J_j)
              +O_C\left(\frac1{\sqrt n}+\frac{(1+b)^3}{n^{3/2}}\right).
                                                                    \tag{3}
$$

To verify (2), use FILTER (5) through order two. The U terms
are $O(n^{-1/2})$ by summation over d. The R terms with
$m>0$ are $O((1+b)/n)$ by the binomial difference bound
[SHELLS (2)](SHELLS.md) and FILTER (6). At $m=0$, FILTER (7)
on $j<b$ and the geometric bound on $j\ge b$ leave
$\sum_{1\le j\le b}\pi_{n-j}(k)J_j$ up to $O(n^{-1/2})$.
At equality $j=b$ use boundedness alone.

In $H_k$ of FILTER (2), the alternating mean $A_0(Y)$
vanishes for $Y<1$ and is at most $1/Y$ in absolute value
otherwise. Thus the first sum is $O(n^{-1/2})$. The terms
with $j=0$ and $j>b$ in its second sum have total cost
$O(n^{-1/2})$ by FILTER (4), since the log scales on the
latter range start at $(j-b)\log 2+\log 3$ and increase
by $\log3$ with r, and the binomial laws in nonzero terms
have length $\gg n$. For $1\le j\le b$ extend r to all
integers, since $D_j(Y)$ vanishes for $Y<1$, apart from a
possible single endpoint of cost $O(n^{-1/2})$.

For these j the elementary local normal estimate gives
$$
 \begin{split}
   \pi_{n-j}(k)&=\frac2{\sqrt n}
           \phi((2\delta-j)/\sqrt n)+O_C(n^{-1}),\\
   \pi_{n-j-1}(r-1)&=\frac2{\sqrt n}\phi(2\rho j/\sqrt n)
           +O_C((1+|\log Y_{j,r}|)/n).
 \end{split}
$$
For example use the uniform $O(1/t)$ absolute error from
Stirling on $|q-t/2|\le\sqrt t\log t$ and Hoeffding outside.
In the second display use
$r=\theta-\alpha j+\log_3 Y_{j,r}$ with
$\theta=n/2+O(1)$, evenness and bounded derivative of $\phi$,
and $j=O_C(\sqrt n)$. The weighted errors sum by FILTER (4),
giving (2). Equation (3) follows from the quadratic error
at zero and $\delta=b/\gamma+O(1)$.

## 2. A telescoping identity retaining the phase

We need a sign for the average of $C_j$ over an initial
sequence, **uniformly** in $\theta$. Put
$$
  W(s)=\tfrac{3L}{2}\,3^{s-\lceil s\rceil},\qquad
  Z_N(x,\theta)=\frac1N\sum_{j=0}^{N-1}
         E_j(x)W(\theta-\alpha j+\log_3 x).
$$
W has mean one on a period, is bounded, and takes its upper
value at its jump. We claim, for $M\ge3$,
$$
 \frac1N\sum_{j<N} C_j(\theta)
    =\frac{\rho}{\log M}\sum_{M<x\le M^2}\frac{Z_N(x,\theta)}x
            +O\left(\frac1{\log M}+\frac{\log M}N\right).         \tag{4}
$$
The argument retains the phase in the boundary calculation
of SIGNED §§4–5.

Write $Z_j^*(x)=E_j(x)W(\theta-\alpha j+\log_3 x)$.
For $H\ge3$, summing the geometric scales for each
$x\le H$ gives
$$
 \begin{split}
 L C_j(\theta)={}&\sum_{x\le H}
      \left[\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}\,E_j(x)
       W(\theta-\alpha j+\log_3(x-1/2))
                          -\frac{Z_j^*(x)}{2x}\right]\\
       &+O_A((\log H)^{-A})
 \end{split}                                                       \tag{5}
$$
for every A. Indeed
$\sum_{r:\,3^{r+\alpha j-\theta}\ge u}3^{-r-\alpha j+\theta}
  =W(\theta-\alpha j+\log_3 u)/(uL)$.
For the omitted part at each scale $Y\ge H-1/2$, use the
proof of FILTER (4) for the subinterval $H<x\le Y$.
If $j\ge\log_2 Y/4$, the trit comparison holds on every
subinterval of length at least $\sqrt Y$, and shorter ones
use the trivial bound relative to Y. Otherwise the complete
period bound applies on any subinterval. The shifted endpoint
costs $O(1/Y)$. Summation with a larger exponent proves (5).
In particular we have not reordered an arbitrary harmonic
series.

For the positive coefficient in (5) take the odd predecessor
$y=(2x-1)/3$. Then $\log_3(x-1/2)=\log_3 y+1-\alpha$.
The even predecessor $y=2x$ satisfies
$\log_3 y=\log_3 x+\alpha$. Thus both preimages preserve
the indicated phase after advancing j to $j+1$. Adding
and subtracting the even term, (5) becomes
$$
 L C_j(\theta)=\sum_{y\le2H}\frac{Z_{j+1}^*(y)}y
     -\sum_{x\le H}\frac{Z_j^*(x)}x
     -\sum_{\substack{2H/3<y\le2H\\ y\ {\rm odd}}}
                 \frac{Z_{j+1}^*(y)}y+O_A((\log H)^{-A}),
$$
absorbing $O(1/H)$ at the lower odd endpoint. Average j from
0 to $N-1$ and then $M\le H\le M^2$ with normalized measure
$dH/(H\log M)$. Replacing $j+1$ by j in the averages costs
$O((\log M)/N)$. The two bands contribute factors $\log2$
and $\log3$ on the interior, up to $O(1/\log M)$ from their
fixed-ratio fringes. Also
$Z_N(2x,\theta)=Z_N(x,\theta)+O(1/N)$, so the odd harmonic
sum is half the full sum to the same accuracy after division
by $\log M$. This yields (4).

## 3. One term cannot cancel the other

For every fixed x reaching a cycle of odd frequency p,
$Z_N(x,\theta)\to 2p-1$ uniformly in the initial phase.
Indeed along each progression of dates modulo the period
the phase is an irrational rotation. The means of W there
converge uniformly to one by enclosing it in continuous
functions of integrals arbitrarily close to one. The standard
pair has $p=1/2$. Any other cycle stays at states at least
three. Its odd steps multiply by at most $(10/3)/2$, so
$p\ge\log2/\log(10/3)>1/2$.

If x escapes, its first N odd count is at least
$\alpha N-o_x(N)$. This follows from
$$
   \log(T^N x)=\log x+Q_N(x)L-N\log 2
      +\sum_{i<N:\,T^i x\ {\rm odd}}\log(1+1/(3T^i x))
$$
since the last sum is $o_x(N)$ and $T^N x\ge1$.
For the uniform phase variable s, the smallest $\alpha$
fraction of W lies in $(0,\alpha)$ up to endpoints, and
$$
                   \int_0^\alpha W(s)\,ds
                         =(3^\alpha-1)/2=1/2.
$$
As in UNWEIGHTED §3, write $e_i=T^i x\bmod2$ and bound
$e_i W(s)\ge c e_i-(c-W(s))_+$ at $c=(L/2)3^\alpha$.
Uniform rotation averages give
$\liminf_N\inf_\theta Z_N(x,\theta)\ge0$. This argument
permits arbitrary correlation between the escaping parities
and the phase.

Now take N to infinity at fixed M in (4) and then let M
increase. The lower limit of the $C_j$ average is nonnegative
uniformly in $\theta$. Under convergence its absolute value
tends to zero uniformly. For the second term we have
$$
 \liminf_N \frac1N\sum_{j<N}J_j
          \ \ge\ \left(\frac{2\log 2}{\log(10/3)}-1\right)
        \sum_{\substack{x\ {\rm odd}\\x\ {\rm misses\ one}}}f(x). \tag{6}
$$
Use the same cycle and escape bounds and summability of f on
the integers. The right side is strictly positive if any
start fails since some odd start then fails and $f(x)>0$
on all positive integers. If all starts reach one the average
of $J_j$ tends to zero by dominated convergence. This proves (1)
from (3), shifting the summation endpoints by at most one term.

In particular, a least failing start m would force
$\liminf \sqrt n F_k/b\gg f(m)\gg1/m^2$, using the two-sided
bound for f of DENSITY. We have no upper bound excluding
this gap.
