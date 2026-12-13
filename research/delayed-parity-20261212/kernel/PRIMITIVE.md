# One valuation at a time, with no factors of three left

**PROPOSED written theorem.** Use [PROFILE](PROFILE.md),
[SHELLS](SHELLS.md) and their inputs, including the phase
argument of [THIN](THIN.md). Put
$$
  W(u)=\mathcal P(u)-\mathcal P(3u)/3,\qquad D(u)=W(u)/u\quad(u>0).
$$
Then
$$
       W(u)=-\!\!\sum_{(c,6)=1}G_c
                   \frac{e(cu/2)-1}{\pi i c},\qquad
       |D(u)|\ll 1.                                                \tag{1}
$$
Both signs of c occur. The following assertions are equivalent.

* All positive Collatz starts hit one.
* $W(u)+2W(u/2)$ has **right derivative zero** at zero.
* For some $a>0$, $\liminf_{N\to\infty}N^{-1}
   \sum_{m=1}^N D(a3^{-m})\le0$.

The second assertion is pointwise in scale, and uses no averaging.
In fact in the first case $D(u)$ is asymptotic, as $u\downarrow0$,
to a continuous function of $\log_2 u$ which negates on a unit
shift. In the contrary case the lower limit in the third assertion
is strictly positive uniformly for $1\le a\le3$. The same strict
positivity holds on replacing D in that average by
$D(u)+D(u/2)$. The unresolved step is to prove **any** of
these cancellation assertions unconditionally.

## 1. Localization in one late time range

Use $A_0,D_j,R_j,U_d$ of [FILTER](FILTER.md). The subscripted
$D_j$ is the ordinary correction on one residue class. The
unsubscripted D in (1) is the quotient of a primitive.
Write $u=2^{-b}$. By PROFILE §3 before the truncation at j=b,
subtracting at consecutive scales gives the exact formula
$$
 \begin{split}
 D(u)={}&A_0(3u)+D_0(3u)
          +\sum_{d\ge0}\big(U_d(f,u)-U_d(f,3u)\big)\\
       &+\sum_{j\ge1} L_j(2^ju),\\
 L_j(Y)={}&D_j(3Y)+R_j(f,Y)-R_j(f,3Y).
 \end{split}                                                       \tag{2}
$$
Here $0<u<1/3$. The first two terms vanish.
By FILTER (4), (6), for every A,
$$
   |L_j(2^ju)|\ll_A (1+|j-b|)^{-A},\qquad
   \sum_{d\ge0}|U_d(f,u)-U_d(f,3u)|\ll_A(1+b)^{-A}.
$$
This proves boundedness in (1), using continuity and periodicity
of $\mathcal P$ elsewhere. Its Fourier series follows by
$G_{3c}=G_c$ and absolute convergence in PROFILE (2).

Suppose all positive starts hit one. Write
$a_x=\lim_{j\to\infty}(-1)^j E_j(x)\in\{1,-1\}$. In $L_j(Y)$
replace $E_j(x)$ throughout by $a_x$ to define $L_*(Y)$.
Then
$$
     \sup_{1/R\le Y\le R}|L_j(Y)-(-1)^jL_*(Y)|\longrightarrow0
$$
for every fixed $R\ge1$. Indeed all terms use finitely many
signs on this compact set except for the odd-label integral,
whose tail is uniformly summable by the inverse-square bound
on f. Thus $L_*$ inherits the same estimate in $\log Y$.
We obtain
$$
   D(u)=Q(\log_2 u)+o(1),\qquad
   Q(s)=\sum_{\ell\in\mathbb Z}(-1)^\ell L_*(2^{\ell+s}).
$$
To see this uniformly, discard $|j-b|>C$ or $|\ell-b|>C$
by the summable bounds and use the compact-set convergence
above on the rest. Clearly $Q(s+1)=-Q(s)$. Although the
individual formula has cutoff jumps, Q is continuous since
$D(2^{s-2m})\to Q(s)$ uniformly on compact sets.
This proves the right derivative assertion under convergence.

For the statements on averages use the exact telescoping
$$
    \sum_{m=1}^N D(a3^{-m})
      =\frac{\mathcal P(a3^{-N})}{a3^{-N}}
                          -\frac{\mathcal P(a)}a.
$$
By PROFILE (3) division by N gives a zero limit under
convergence and a strictly positive lower limit otherwise,
uniformly with a on any compact subinterval of $(0,\infty)$.
Apply also at $a/2$ to rule out the right derivative
assertion if even one start misses one. This proves the
equivalences.

## 2. The finite shell

Let $\log_2 X=\mu n+O(1)$ for integer $X>0$, $M=3^k X/2^n$,
$b=\log_2(1/M)$ and $2\le b\le\sqrt n$. With the exact
centered sum $S_k(X)$ of SHELLS, we have
$$
    \boxed{\displaystyle
     \sqrt n\,S_k(X)
         =2\phi(0)D(M)+O((1+b)/\sqrt n).}                         \tag{3}
$$
This improves the direct subtraction of PROFILE (1), whose
error after normalization grows quadratically in b. Here
$\phi(0)=1/\sqrt{2\pi}$.

Use SHELLS §3. The second line of SHELLS (4) for $m=0$
costs $O((1+b)/n)$ after summing by FILTER (6) and the
uniform binomial difference estimate. For the first line
and SHELLS (3), replace both binomial laws by
$2\phi(0)/\sqrt n$ at cost $O((1+b+j)/n)$ per scalar
coefficient for $j\le n/4$, by the binomial recursion,
the first difference estimate, and Stirling at the center.
The localized bounds of §1 give a total cost
$O((1+b)/n)$. At $j>n/4$ both tails are negligible by
localization, also covering any missing indices. For the
two U sums replace $\pi_n(k-d)$ and $\pi_n(k+1-d)$ by
the same central value at cost $O((1+b+d)/n)$ per
coefficient and use the summable bounds of FILTER (6).
One may extend the d range to infinity by those bounds.
The remaining expression is exactly (2) times the central
value, proving (3).

Consequently for every $b\to\infty$, $b=o(\sqrt n)$, under
positive convergence,
$$
        \sqrt n\,(S_k(X)+S_k(\lfloor X/2\rfloor))\to0 .            \tag{4}
$$
The rounding of $M/2$ here is harmless by PROFILE (1)
and the exponentially small relative change in X.
Conversely put $k_0=\lceil\log_3(2^n/X)\rceil$. For **any**
integral $N=N(n)\to\infty$ with $N=o(\sqrt n)$, under any
positive failure the left side of (4) has a strictly positive
lower limit **after averaging** on $k=k_0-1,\ldots,k_0-N$.
Use (3) and §1 with $a=3^{k_0}X/2^n\in[1,3]$, discarding a
bounded number of initial terms by SHELLS (1) and (1) here.
In particular a positive fraction of this arbitrarily slowly
growing list has normalized sum bounded below by a fixed
positive constant. For necessity we do not assert a lower
bound on every single shell.

## 3. Finite support and exact removal of multiples

In (3) one may replace $S_k(X)$ by
$$
  \sum_{\substack{|c|<2H\\ (c,6)=1}}
          w_c\,\widehat E_n(3^kc)\,K(3^kc),
       \qquad H=\lceil(1+b)^2 2^b\rceil
$$
at extra cost $O(1/(1+b))$ on the **normalized** scale.
Here $K(h)=X^{-1}\sum_{x=1}^X e(hx/2^{n+1})$ and $w_c$
are the fourth-power smoothing weights in PROFILE §4.
Alternatively one may use $-\pi_n(\lfloor n/2\rfloor)G_c$
in this finite sum in place of the exact coefficients, with
the same total error $O((1+b)/\sqrt n+1/(1+b))$ in (3).

Indeed take the period-two primitive
$\mathcal A_{n,k}(u)-\mathcal A_{n,k+1}(3u)/3$. Its
derivative coefficients at multiples of three vanish by
the exact Fourier identity in PROFILE §3. Convolve **this
difference** with the kernel in PROFILE §4. By TRANSLATES
(1) the error after taking the increment on $(0,M]$ and
multiplying by $\sqrt n/M$ is
$O(\log(2H)/(MH))$ plus exponentially small errors. The
rounding and Riemann sum errors of PROFILE §4 remain
exponentially small here. For the limiting coefficients
apply the same smoothing argument to W, using the modulus
from PROFILE (1). Then use (3), boundedness of D, and
Stirling. Separate truncations of the two original
projections with independently chosen weights would
not give the exact cancellation of multiples.
