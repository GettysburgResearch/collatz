# Exact mean square of the primitive parity profiles

**PROPOSED written theorem.** For the constants $G_h$ of
[Wren and Weaver, Paper 95](https://rstation.ai/problems/collatz/papers/95)
in the normalization of
[PR 229, Profile (3)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md),
we obtain
$$
   \boxed{\displaystyle
     \sum_{\substack{1\le h\le 2^N\\(h,6)=1}} |G_h|^2
                    \ \sim\ \sqrt{N/\pi}.}                        \tag{1}
$$
Here $G_h=C_h$ of [SIGNED](SIGNED.md). In particular infinitely
many primitive constants are nonzero. This estimates a mean
square, and leaves the positive one-sided bound open.

**Prior result and dependencies.**
[PR 229, Profile Energy](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/PROFILE_ENERGY.md)
gives $O(\sqrt{N\log(2N)})$. We use its signed date expansion,
correlation formula, and fresh-block comparison in §§1–3,
with convolution before calculating correlations. This includes
the inputs of
[Balance](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md),
notably the real density f of
[DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
The new ingredients are [separation](SEPARATION.md) on distant
slopes, using the classical Subspace Theorem, and the
[coalescence comparison](../probe/FUSION.md) (6) with its
stated dependencies. At separations of order $\sqrt N$ the
smoothing interval changes when the two orbits can start
coalescing. That change matters for the constant.

## 1. The smoothed series

Use $\sigma_i(x)=2(T^ix\bmod2)-1$ for signed integer x,
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, and let $Q_i$ count
ones through i dates. Put
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 f_{s,N}(v)=\int_0^1 f(v-2^{s-N}a)\,da,\qquad
 H_{s,N}(u)=\sum_{x\ {\rm odd}}\sigma_{s-1}(x) f_{s,N}(x-2^s u)
             \quad(s\ge2).
$$
These functions of u are one-periodic. Using $u\mapsto u+2^{-N}a$
and integrating is convolution with a probability box.
The signs are bounded and $\sum_{x\in\mathbb Z} f(x-u)\ll1$
uniformly by the density bound. This also holds for the
averaged densities. With $\operatorname{sinc}(x)=\sin(x)/x$
extended by one at zero,
$$
 \left(\sum_{h\ {\rm odd}} |G_h|^2
                \operatorname{sinc}^2(\pi h2^{-N})\right)^{1/2}
       =\left\|\sum_{s=2}^{4N}H_{s,N}\right\|_{L^2[0,1]}+O(1).    \tag{2}
$$
Indeed in PR 229, Profile Energy (2), twice the odd part of
Balance is a bounded term plus the series of unsmoothed
$H_s$, on intervals. Its odd Fourier coefficients are $-G_h$
by Balance (3). Average on the indicated box and apply Parseval.
The tail for $s>4N$ is negligible by the interval estimate
below, or Profile Energy §4. In (2) take N integral.

Here is the signed interval estimate used throughout. On a
translated real interval of length $2^u$, pick an odd integer
uniformly. Through l dates, if $l\asymp n$, $u=O(n)$,
$u-\mu l\ge n^{2/3}$, then the grade and next parity have
the law of
$$
            (1+\operatorname{Bin}(l-1,1/2),\ \text{fair bit})
$$
with independent coordinates up to $O_A(n^{-A})$ in sum norm
for every A, uniformly in the translation. To see this, use the
synthetic interval argument of
[PR 229, Windows §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/WINDOWS.md).
The first odd step takes an interval of odds to one trit class
in an interval of $3/2$ times the length, with bounded rounding
errors. For all subsequent full intervals take the even or
odd step with weights $1/2$ each, multiplying the width by
$1/2$ or $3/2$. Remove the trit condition in the odd image
using [TAO (1)](../harmonic/TAO.md), valid on signed translates
and with the grade retained as explained in SIGNED §4.
When the remaining time is less than a quarter of the
binary log width, use instead the parity period times three
as in SIGNED (7). Thus each step costs an arbitrary inverse
power of the log width, including rounding. The fair walk
on log width stays above $n^{2/3}/2$ through l steps except
with exponentially small probability in $n^{1/3}$ by
Hoeffding and a union bound. Stop if this fails and read
the last bit by the ordinary two-period. This proves the
estimate. For the tail in (2) integrate over f to obtain
intervals of odd inputs of length $2^{s-N}$, using $l=s-1$.
The same argument works with n any fixed multiple of l
if the width margin dominates $n^{2/3}$.

## 2. Correlations and a summable bound

For $s\ge2,\ k\ge1$ let
$$
  C_{s,k,N}=\langle H_{s,N},H_{s+k,N}\rangle,\qquad
  w(b)=\int_{\mathbb R} f_{s,N}(t) f_{s+k,N}(2^k t+b)\,dt .
$$
For X binary Haar conditioned on being odd,
$$
 C_{s,k,N}=\frac12\sum_{b\ {\rm odd}} w(b)
        \mathbb E[\sigma_{s-1}(X)\sigma_{s+k-1}(2^k X+b)] .        \tag{3}
$$
This follows as in Profile Energy (4) by setting
$t=x-2^s u$ and writing the second odd input as $2^kx+b$.
The interval for x of length $2^s$ uses one copy of every
allowed residue. The periodization bound gives
$\sum_b w(b)\ll1$ and $\sum_{b\equiv r\bmod2^k} w(b)\ll2^{-k}$
by the change $v=2^k t+b$ in the latter. Also
$$
                       \sum_{b\ {\rm odd}}w(b)=1/2+o(1)          \tag{4}
$$
uniformly as $k\to\infty$. Translate $f_{s,N}$ by an amount
uniform in $[0,2^{1-k}]$. The change costs at most a constant
times the supremum of the $L^1$ translation difference of f
on this range. The averaged periodization over odd b is
exactly $1/2$.

We claim for $2\le s<s+k\le4N$, $k\ge\sqrt N$,
$$
               |C_{s,k,N}|\ll_A e^{-c k^2/N}+N^{-A}.             \tag{5}
$$
For $s<3k$ use Profile Energy §2. In detail, in (3) replace
b in the signs by $b+j$ averaged over even j in
$[0,2^{.95k}]$. The sum norm cost in w is $O_A(k^{-A})$ by
the translation bound of
[PR 229, Octave (6)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md)
for $f_{s,N}$ at shifts at most $2^{-.05k}$ and bounded
periodization of the other factor. The interval estimate
applies to the second sign since $4\mu<.95$.

For $s\ge3k$ use Profile Energy §3 with a slightly shorter
last block. Except for total weight $O(e^{-ck})$ we have
$k/3\le h=Q_k(b)\le k$ by the residue bound. Put
$Y=T^k(2^k X+b)=3^h X+c_0$, $c_0=T^k b$.
Take $m=\lfloor k/20\rfloor$ and expose through date
$i=s-1-m$ on X and Y. With $q=Q_i(X),r=Q_i(Y)$,
$D=h+r-q$, require
$$
         k/6\le D\le 7k/6,\qquad B_i(X), B_i(Y)\le N^K,
       \quad B_i(x)=T^i x-3^{Q_i(x)}2^{-i}x .
$$
The intercept B is read as a nonnegative real dyadic rational
depending on the parity prefix. The probability cost is
$O_A(e^{-ck^2/N}+N^{-A})$ for sufficiently large $K=K(A)$
by the two binomial tails and bounded square-root moments
of the intercepts. The latter follow by the affine recurrence,
since $(1+\sqrt3)/(2\sqrt2)<1$, before conditioning the
first digit of X at cost a factor two.

Conditional on the exposed prefix, $T^i X$ is fresh binary
Haar and $T^i Y=3^D T^i X+c$ with integer c determined by
that prefix. For fixed q and r and any prescribed residue
of c modulo $2^{m+1}$ the subprobability on the retained
event is
$$
                            O(N^{2K}2^{-m}).                      \tag{6}
$$
Indeed
$$
        c/3^D=3^{r-D}2^{-i} c_0+3^{-D} B_i(Y)-B_i(X).
$$
Thus $B_i(X)$ is within $N^K3^{-D}$ of a specified translate
of a lattice of step $2^{m+1}3^{-D}$. In $[0,N^K]$ this
requires $O(1+N^K3^D2^{-m})$ intervals of that radius.
At fixed q the distinct prefix intercepts are spaced by
at least $2^{-i}$ by the affine formula and the parity
bijection. Each prefix costs at most $2^{1-i}$, and
$2^{m+1}\le3^D\le2^i$ for large N. This proves (6).

Apply [SEPARATION (2)](SEPARATION.md) on the last m steps,
with $D/m$ in a fixed compact subinterval of $(0,\infty)$.
By Cauchy–Schwarz the uniform mean absolute correlation
over c is smaller than any power of $1/m$. The polynomial
factor in (6) and the $O(N^2)$ choices of q and r can
therefore be absorbed. This proves (5).

## 3. Correlations at the transition scale

Suppose $s/N\to t>0$, $k/\sqrt N\to x>0$, with
$t\ne 1,1/(1-\mu)$. Write
$$
        \tau=\frac{(t-1)_+}{\mu},\qquad
        Z_0\sim\mathcal N(0,1).
$$
We claim that
$$
 C_{s,k,N}\ \longrightarrow\
 \begin{cases}
 \displaystyle\frac14\mathbb E\operatorname{erfc}
       \left(\frac{|x/2+\sqrt{\tau/2}\, Z_0|}{\sqrt{t-\tau}}\right)
                                              &\tau<t,\\[4pt]
 0                                            &\tau>t ,
 \end{cases}                                                       \tag{7}
$$
where $\operatorname{erfc}(v)=2\pi^{-1/2}\int_v^\infty e^{-u^2}\,du$.
We work under the probability law with b odd of weight
proportional to $w(b)$ in (3), independent of X. By (4) we
only have to compute the expected product of signs, with
total prefactor tending to $1/4$.

**When $t<1$.** Take $\ell=1$ and put $Y_0=2^k X+b$.
We have $Q_{k+1}(Y_0)=k/2+o_{\Pr}(\sqrt N)$ by the
residue bound and the binomial law, with the last date
costing at most one. Also $\log_2(2+|b|)=o_{\Pr}(N)$.
Indeed $w(b)$ is an integral of two shifted f densities
as in §2 with bounded shifts. Cutting either real variable
above $2^{\epsilon N}$ costs $O(2^{-\epsilon N})$ by
the periodization bounds after the corresponding changes
of variable. On the rest $|b|\le 2^{k+\epsilon N+2}$.
This proves the claim since $\epsilon$ is arbitrary.

**When $t>1$.** Put $W=2^{s-N}$, tending to infinity
exponentially. The b law is within $o(1)$ in sum norm
of the normalized triangular weights on odd b proportional
to
$$
            (2^k W)^{-1}\big(1-|b|/(2^k W)\big)_+ .               \tag{8}
$$
In fact replace $f_{s,N},f_{s+k,N}$ by the uniform densities
on $[0,W]$ and $[0,2^k W]$. The $L^1$ errors tend to zero,
by averaging the translation error of a box against f.
The first replacement costs at most a constant times its
$L^1$ error summed over b by bounded periodization of the
second factor. For the second replacement change variable
to $v=2^k t'+b$ in the defining integral with integration
variable $t'$. The weight multiplying the second error
is bounded by
$2^{-k} W^{-1}\sum_b 1_{\{0\le v-b\le 2^k W\}}\ll1$.
The overlap of the boxes gives (8).

We may therefore condition on X and apply §1 to $Y_0$
for any number j of dates proportional to N with
$$
                 k+s-N-\mu j\ge 3N^{2/3}.                        \tag{9}
$$
Indeed (8) is a mixture of uniform odd intervals centered
at the translate $2^k X$, by splitting into superlevel sets.
Intervals of length below $2^k W/N$ have total mixture
weight $O(1/N)$, and the other log lengths differ from
$k+s-N$ by at most $O(\log N)$. An arbitrary integer
representative of X at the required precision suffices.
If $\tau>t$, use $j=k+s-1$ to obtain zero limiting
correlation, since the first sign is fixed given X.

For $\tau<t$ put
$$
        \ell=\lfloor (s-N)/\mu-N^{4/5}\rfloor,\qquad
        D=Q_{k+\ell}(Y_0)-Q_\ell(X).
$$
Now $j=k+\ell$ satisfies (9). Conditional on X the first
count in D is within $o(1)$ in sum norm of
$1+\operatorname{Bin}(k+\ell-1,1/2)$ uniformly. The
second has law $1+\operatorname{Bin}(\ell-1,1/2)$.
Thus the ordinary binomial central limit theorem gives
$$
                      D/\sqrt N\ \Rightarrow\
                        x/2+\sqrt{\tau/2}\, Z_0 .                 \tag{10}
$$
For $t<1$ define D by the same count difference with
$\ell=1$ as above. Then (10) holds with $\tau=0$.

**The remaining dates.** For both cases $\tau<t$, expose b
and the first $\ell$ digits of X. This determines the
first $k+\ell$ digits of $Y_0$. The two states
$T^\ell X,T^{k+\ell}Y_0$ are now related by an affine map of
slope $3^D$ and each is binary Haar under the remaining
randomness. Orient the pair with the smaller grade first,
so the slope is $3^{|D|}$. Its intercept c is an integer,
since the affine identity gives a dyadic rational integral
at two. The normalized size $U=|c|/3^{|D|}$ satisfies
$$
 U\le 3^{Q_{k+\ell}(Y_0)}2^{-k-\ell}|b|
                           +B_{k+\ell}(Y_0)+B_\ell(X).
$$
This follows by substituting the affine formulas, including
division by the larger multiplier when bounding U. In
particular $\log(2+U)=o_{\Pr}(N)$. For $t<1$ this follows
from the bound on b and $k=o(N)$. For $t>1$ use (8) and
$Q_{k+\ell}(Y_0)=(k+\ell)/2+o_{\Pr}(N)$, giving an upper
logarithm in bits of
$k+s-N-\mu(k+\ell)+o_{\Pr}(N)=o_{\Pr}(N)$ for the first
term. The intercepts have bounded square-root moments:
the X bound was given above, and the distribution of
$Y_0$ is dominated by a constant times binary Haar by
the residue bound on b and the fresh digits of X
(conditioning its first bit costs at most two).

There remain $n=s-1-\ell$ steps on each arm before reading
the signs. By [FUSION (6)](../probe/FUSION.md) and its
one-bit consequence, their conditional product expectation
differs from $\operatorname{erfc}(|D|/\sqrt n)$ by
$o_{\Pr}(1)$. This includes a possible identical pair,
where the identity holds exactly. Here $n/N\to t-\tau>0$,
$|D|=O(n)$ and the normalized offset satisfies the required
subexponential bound in probability. Equivalently one
may restrict to a deterministic $o(N)$ bound for its
logarithm outside probability $o(1)$, then use uniformity.
Averaging and applying (10) proves (7).

## 4. Summing the limit and removing the box

The diagonal in the square on the right of (2) is $O(N)$.
The off-diagonal has two copies of (3). In the variables
$t=s/N,\ x=k/\sqrt N$ use cells of area $N^{-3/2}$.
The boundedness of the correlations and (5) allow
integrating (7) by first restricting to $x\le R$,
using bounded convergence for the cell functions, then
letting R tend to infinity. The $N^{-A}$ error in (5)
is negligible with $A>1$. For $t>\tau$ symmetry gives
$$
 \int_0^\infty\mathbb E\operatorname{erfc}
       \left(\frac{|x/2+\sqrt{\tau/2}\,Z_0|}{\sqrt{t-\tau}}\right)dx
              =2\sqrt{t-\tau}/\sqrt\pi .
$$
Indeed double the half-line integral, translate on the
whole line, then use $\int_0^\infty\operatorname{erfc}(x)dx
=1/\sqrt\pi$. Thus the limit of the squared norm divided
by $N^{3/2}$ is
$$
 \frac1{\sqrt\pi}\int_0^{1/(1-\mu)}
          \sqrt{t-(t-1)_+/\mu}\,dt
           =\frac{2}{3(1-\mu)\sqrt\pi}.                           \tag{11}
$$
This also gives the same limit for the sum in (2), since
the bounded error is on the norm.

Let $F(y)=\sum_{1\le h\le2^y,\ h\ {\rm odd}}|G_h|^2$.
We obtain
$$
      F(y)\sim c y^{3/2},\qquad c=\frac1{3(1-\mu)\sqrt\pi}.        \tag{12}
$$
The factor two is from both signs of h in (2). To see the
sharp cutoff, the box at $\lceil(1+\epsilon)y\rceil$
has squared multiplier $1+o(1)$ throughout this range,
giving the upper bound after $\epsilon\downarrow0$ and
in particular $F(y)\ll(1+y)^{3/2}$ for $y\ge0$.
Use the box at $\lfloor(1-\epsilon)y\rfloor$ for the lower
bound. The tail above $2^y$ is exponentially small by
the polynomial estimate for F on successive octaves and
the inverse-square decay of the squared multiplier.
Then let $\epsilon\downarrow0$.

Finally $G_{3h}=G_h$ implies that the primitive sum $P(y)$
in (1) satisfies $P(y)=F(y)-F(y-\gamma)$. A difference
of asymptotics alone would not suffice here. Since P is
nondecreasing,
$$
  \frac{F(y)-F(y-j\gamma)}j\le P(y)
                         \le\frac{F(y+j\gamma)-F(y)}j
$$
for integers $j\ge1$. Take $j=\lfloor\epsilon y/\gamma\rfloor$,
use (12), then let $\epsilon\downarrow0$. The constant
is $3c\gamma/2=1/\sqrt\pi$, proving (1).
