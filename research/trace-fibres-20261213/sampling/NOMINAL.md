# An unsmoothed one-trit law and the stationary first-hit term

**PROPOSED written theorem, source-qualified.** Instead of
[EXTRA](EXTRA.md)'s reduced denominator, take the full displayed
number of odd steps before beginning the final test. At every
fixed input length there is a signed one-trit term from the
stationary mass that arrives at 1 on **exactly one specified
step**, and an explicit periodic correction of order $d^{-1/2}$.
The expansion below has error $O(d^{-1})$ uniform in the
post-landing time, however long. The correction converges
uniformly as this time tends to infinity. Its mean then compares
ordinary and stationary success probabilities.

The inputs are [EXTRA §3](EXTRA.md), the compact grid comparison
there including its dependencies, the one-trit estimate
[PR 237, TAO (1)][T], and [LOCAL](LOCAL.md).
We use binary logarithms and keep $S,o,\pi,\gamma,\lambda,R$
as in EXTRA.

## 1. The expansion

For integers $d\ge1,\ h\ge0$, real $t$ in a fixed bounded
interval, put $N=2d+tR$, $R=\sqrt{2d}$. Draw a uniform on
the positive integers at most $2^N$ and set
$$
 D_{d,h}(N)=\mathbb E\left[(3\mathbf1_{3\mid a}-1)
             \mathbf1_{S^{d+h}(o(a/3^d))=1}\right].
$$
We also allow $h=\infty$ to denote eventual arrival. For
positive odd integers y write
$$
 G_h(y)=\mathbf1_{\{S^h y=1\}},\quad b_h=\pi(G_h),\quad
 c_h=b_{h+1}-b_h,\qquad c_\infty=0 .
$$
Use $L_d$ for the date of the d-th one in independent fair bits,
numbered from one. There are bounded one-periodic functions
$P_h$ given by the rapidly convergent series (4) below with
$$
 \boxed{\displaystyle
 D_{d,h}(N)=c_h\Pr(L_d>N+1-\gamma)
              +\frac{2\phi(t)}{R}P_h(N)+O(R^{-2}).}                \tag{1}
$$
Here $\phi$ is the standard normal density. The error is
uniform for **all** the indicated h, including infinity.
Moreover $P_h\to P_\infty$ uniformly, $P_\infty$ is continuous
and, with $p$ the ordinary density of arrival at 1,
$$
                   \int_0^1 P_\infty(u)\,du
                             =\frac{\lambda}{2}(p-b_\infty).      \tag{2}
$$
For instance average h uniformly through the integers in
$[d,2d)$. The first term costs at most $1/d$ by telescoping.
After multiplication by R the answer is
$2\phi(t)P_\infty(N)+o(1)$ at each length N.

If all positive starts reach 1 then $P_\infty$ vanishes
identically. Indeed $D_{d,\infty}(N)=O(2^{-N})$, and any
fractional part of N can be used with bounded t.
The converse, even from vanishing oscillation, is given in
[RIGID (2)](RIGID.md). The reduced-denominator test
[EXTRA (1)](EXTRA.md) does give an equivalence. In that
test fewer than d rational steps can be charged and h must be
short. Here a is simply read at a single nominal odd date.

## 2. A uniformly summable error

Write
$$
 A_{j,h}(x)=2^{-x}\sum_{1\le a\le2^x}
                         G_h(S^j(o(a/3^j))),\qquad j\ge0 .
$$
Define $B_{j,h}(x)=A_{j,h}(x)$ when $x\ge\gamma j$ and
$B_{j,h}(x)=b_h$ otherwise. Use $\infty+1=\infty$. For $j\ge1$
put
$$
 E_{j,h}(x)=B_{j,h}(x)-\tfrac12 B_{j,h}(x-1)
                          -\tfrac12 B_{j-1,h}(x-1).
$$
At zero use instead
$$
 E_{0,h+1}(x)=B_{0,h+1}(x)-\tfrac12 B_{0,h+1}(x-1)
                       -\tfrac12 B_{0,h}(x-1+\gamma)
                       -\tfrac12 c_h\mathbf1_{x<0}.
$$
No $E_{0,0}$ is needed. Uniformly in h, for every A,
$$
                 |E_{j,h}(x)|\ll_A(1+j+|x|)^{-A}                 \tag{3}
$$
for all the defined indices.

For positive j the expression vanishes for
$x<\gamma j+1-\gamma$. For $x\ge\gamma j+1$ the parity
split of EXTRA (5) gives $O(2^{\gamma j-x})$ without the
$3^{-j}$ term, since here even an early integer uses the full
step count. In the remaining range through
$x=\gamma j+C\log(2+j)$, with C any fixed large constant,
the compact comparison gives $B_{j,h}(x)=b_h+O_{A,C}(j^{-A})$
and the same for the two terms subtracted. Use the nominal
odd grid comparison in EXTRA (6) **before** removing the
multiples of three. Initial even factors are removed as
there. This proves (3) for $j\ge1$.

For $j=0$ the last term in the definition makes the result
zero for $x<1-\gamma$. On $x\ge1$ the even numerators cancel
exactly. Odd numerators a go to $y=(3a+1)/2\equiv2\bmod3$.
Thus, putting $H=2^{x-1+\gamma}$, we have
$$
 E_{0,h+1}(x)=\frac1{2H}\sum_{1\le y\le H}
  (3\mathbf1_{y\equiv2\bmod3}-1)G_h(o(y))+O(1/H).
$$
We claim the required arbitrary inverse powers of $\log H$
uniformly even in h. For large H take $r=\lfloor(\log H)/8\rfloor$.
If $h\ge r$, the mark is a function of $Q_r(y),T^r y$.
In fact use the remaining $h-Q_r(y)$ odd steps after
removing even factors. To apply [TAO (1)][T] at this r,
split into intervals of $\lfloor H^{1/3}\rfloor$ integers
and discard the last incomplete interval. For $h=\infty$
the same argument works. For $h<r$, expose
$\lfloor(\log H)/2\rfloor$ bits instead. Except for a
power-saving fraction of inputs they include more than r
ones by the binomial tail and completeness of binary
periods. On discarding also $y<H^{3/4}$ the state
$S^h(o(y))$ has then occurred and is still $>1$, because
no step more than halves. This gives the uniform bound.

## 3. Propagating exactly one signed trit

Here is the promised series
$$
 P_h(u)=\sum_{j\ge1}\sum_{l\in\mathbb Z}
             \big(E_{j-1,h+1}(u-l-\gamma)-E_{j,h}(u-l)\big).       \tag{4}
$$
It converges absolutely and uniformly, with faster than any
power decay of the tail in $j+|l|$ for $u\in[0,1]$, by (3).
Each finite truncation converges uniformly to the corresponding
one for $h=\infty$. Indeed only finitely many positive
integers are tested on a bounded range for each index. The
hitting indicators there eventually stabilize and $b_h\to b_\infty$.
This gives the asserted uniform convergence without an
effective rate in h.

Set $\Theta_{j,h}(x)=B_{j-1,h+1}(x-\gamma)-B_{j,h}(x)$
for $j\ge1$ and put $\Theta_{0,h}=0$. Then
$\Theta_{d,h}(N)=D_{d,h}(N)+O(2^{-N})$ by changing
$a=3a'$ in the divisible part. With
$V_{j,h}(x)=E_{j-1,h+1}(x-\gamma)-E_{j,h}(x)$, subtraction
of the definitions gives exactly
$$
 \Theta_{j,h}(x)=\tfrac12\Theta_{j,h}(x-1)
       +\tfrac12\Theta_{j-1,h}(x-1)+V_{j,h}(x)
       +\tfrac12 c_h \mathbf1_{j=1}\mathbf1_{x<\gamma}.
$$
Unroll on a fair walk until reaching depth zero. Write
$K_s(r)=2^{-s}\binom sr$ for its binomial probabilities.
Visiting depth j at date s has probability $K_s(d-j)$ for
$j\ge1$. The last forcing term sums to
$c_h\Pr(L_d>N+1-\gamma)$ since
$\frac12 K_s(d-1)=\Pr(L_d=s+1)$. Thus the rest of the
answer is
$$
              \sum_{j=1}^d\sum_{s\ge0}
                        K_s(d-j)V_{j,h}(N-s).                     \tag{5}
$$
Boundedness and the finite expected stopping time justify
unrolling, or use the absolute summability just proved.

For $j+|N-s|\le d^{1/4}$ Stirling's formula gives uniformly
$$
         K_s(d-j)=\frac{2\phi(t)}R+
                    O\big(R^{-2}(1+j+|N-s|)\big).
$$
Use (3) in (5), bounding other binomial entries by one and
extending the leading sum to (4) by the same rapid tail. This
proves (1).

For continuity at infinity take $N=2d+u$ with $0\le u\le1$.
Equation (1) approximates $P_\infty(u)$ uniformly by
$R D_{d,\infty}(2d+u)/(2\phi(0))$. Each jump of this
step function is $O(R2^{-2d})$ since only one numerator
is inserted. Linear interpolation changes it by at most
that bound. Hence the limiting periodic function is continuous.

Finally integrate (4) with $h=\infty$. All positive j
errors cancel after reindexing, leaving $\int E_{0,\infty}$.
The function $B_{0,\infty}$ tends to $b_\infty$ at minus
infinity and p at plus infinity by LOCAL. Integrating each
of its two finite differences on $[-L,L]$ and sending
$L\to\infty$ therefore gives
$(1/2+(1-\gamma)/2)(p-b_\infty)$. This proves (2).

[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
