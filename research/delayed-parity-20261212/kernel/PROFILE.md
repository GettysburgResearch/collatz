# Uniform approximation by the primitive of the limiting profile

**PROPOSED written theorem.** Use the odd-positive shortcut
sign $E_n$ and its period-two cumulative sum
$\mathcal A_{n,k}$ from [TRANSLATES](TRANSLATES.md), with
$\epsilon n\le k\le(1/\gamma-\epsilon)n$,
$\gamma=\log_2 3$. There is a continuous period-two
function $\mathcal P$, $\mathcal P(0)=0$, such that for
every interval $I=(a,a+v]$, $0<v\le1$, writing
$\Delta_I g=g(a+v)-g(a)$, we have
$$
 \boxed{\begin{aligned}
   |\Delta_I\mathcal P|&\ll v\log(2/v),\\
   \Delta_I\mathcal A_{n,k}
      &=\pi_n(k)\Delta_I\mathcal P
           +O_\epsilon\big(v\log^2(2/v)/n+e^{-c_\epsilon n}\big).
 \end{aligned}}                                                    \tag{1}
$$
The phase a is arbitrary. For the profile constants $G_c$ of
[Wren and Weaver, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95/v2),
with $G_{3c}=G_c$ and conjugation for negative c, we have
$$
 \begin{split}
 \mathcal P(u)&=-\sum_{c\ {\rm odd}} G_c
                       \frac{e(cu/2)-1}{\pi i c},\\
 \left|\widehat E_n(3^k c)+\pi_n(k)G_c\right|
           &\ll_\epsilon \frac{\log^2(2+|c|)}n
                           +|c|e^{-c_\epsilon n}\quad(c\ {\rm odd}).
 \end{split}                                                       \tag{2}
$$
Here $e(t)=\exp(2\pi i t)$. The series converges absolutely.
The minus sign is due to our convention $E_n(x)=2(T^n x\bmod2)-1$
for the shortcut map T. In particular the second estimate
is a uniform error $o(1/\sqrt n)$ if $\log|c|=o(n^{1/4})$.

At the positive side of zero, for **every** real sequence
$M\downarrow0$,
$$
 \boxed{\begin{aligned}
  \mathcal P(M)/(M\log_2(1/M))&\longrightarrow0
                         &&\text{if all positive starts hit one},\\
  \liminf\mathcal P(M)/(M\log_2(1/M))&>0
                         &&\text{if any positive start misses one}.
 \end{aligned}}                                                    \tag{3}
$$
The second line denotes the lower limit of the same quotient.
No scale or phase averaging is required. Section 4 gives a
short weighted sum using **finite** coefficients in place of
the profile. None of these criteria supplies the missing
upper bound for convergence.

**Inputs and related work.** Use TRANSLATES, [FILTER](FILTER.md),
and the phase argument in [THIN §§2–3](THIN.md) with their
stated dependencies. For identification of the constants alone
use the fixed-c profile of Paper 95 or
[TERMINAL (10)](../trace/TERMINAL.md). The primitive here is
related to the odd frequencies of
[PR 229, Balance](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md)
and its [time expansion](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/PROFILE_ENERGY.md).
The interval estimate (1) compares that limiting object to
the finite sign at the original resolution, with an error
depending explicitly on the tested length. Compare also
[SIGNED](../trace/SIGNED.md) for a smooth averaged test.

## 1. The interval series

For functions g on the real line use
$$
 \begin{split}
 U_{d,I}(g)&=\frac1v\int_I3^{-d}
          \sum_{z\in\mathbb Z}E_0(z)g((z-u)/3^d)\,du,\\
 V_{j,I}(g)&=\frac1v\int_I
          \sum_{x\in\mathbb Z,\ x\ {\rm odd}}
                           E_j(x)g(x-2^ju)\,du .
 \end{split}
$$
These are the translated versions of FILTER §1.
Write $b=\log_2(1/v)\ge0$. For the unmarked real density f put
$$
     \Delta_I\mathcal P=v\left(
              \sum_{d\ge0}U_{d,I}(f)
                     +\sum_{j\ge1}V_{j,I}(f)\right).              \tag{4}
$$
The first series is absolutely bounded by the alternating
grid argument in [GRIDS §2](GRIDS.md). The second has
bounded terms by the pointwise envelope for f. For $j>4b$
they are $O_B((1+j)^{-B})$ for every B by
TRANSLATES (5) on the odd interval after integrating first
against f. This gives the asserted modulus of continuity.
Additivity on intervals follows term by term and defines
a continuous primitive anchored at zero. The summands are
periodic with period two in the interval translate, since
$E_j$ has period $2^{j+1}$. Each integral on a period is
zero, by pairing a shift by one which negates the signs.
For the odd-label sum this uses $j\ge1$ and
$E_j(x+2^j)=-E_j(x)$. Thus the primitive itself has period two.

## 2. Allowing a grade at a finite date

Use the vector $F_l=(f_{l,q})_q$ of GRIDS and increments
$a_{l,q}=f_{l+1,q}-\tfrac12(f_{l,q}+f_{l,q-1})$.
For either operator W in (4), define weights
$$
    w_U=(1+d)^{-2},\qquad
    w_V=\begin{cases}1& j\le4b,\\(1+j)^{-3}&j>4b.\end{cases}
$$
Then, with an absolute sufficiently large K, we have
$$
 \sum_h|W(f_{l,h})|\ll w_W,\qquad
 \sum_h|W(a_{l,h})|\ll_B w_W(1+l)^{-B}
                    \quad(l\ge K(1+b)) .                        \tag{5}
$$
The first bound follows as for (4), retaining the grade in the
alternating grid estimate of GRIDS (6), and using
$\sum_h f_{l,h}=f$ in the other bounds.

For the second bound at $j>4b$ use TRANSLATES (5) with the
integral norm of the increments in [MARKS (4)](MARKS.md).
For the other cases we need the estimate GRIDS (8) on a
translated mesh averaged over an interval of length
$Y\ge v$, allowing either $Y=v$ or $Y=2^jv$.
For clarity, in the notation $D=3^d$, use
$$
  \frac1Y\int_{a'}^{a'+Y}\frac1D
       \sum_z\sum_h |a_{l,h}((z-u)/D)|\,du\ll_B(1+l)^{-B}
$$
uniformly in $a'$ when $l\ge K(1+b)$.
For $d>l^{1/4}$ the proof of GRIDS (8) already works on
every shift separately. Otherwise use
$I'=\lfloor c l\rfloor$ with c small as in GRIDS §3.
The averaging measure has density at most $1+1/Y$, hence
at most $1+2^{I'/2}$ by choice of K. The exceptional cells
in GRIDS (5) have total length $2^{-I'+o(I')}$ on each
polynomial range. Off them use its pointwise estimate with
an increased exponent. Polynomial tails use the density
envelope on each shifted grid as before. After this
replacement, the small-displacement coupling in GRIDS §3
bounds the result by every inverse power of l. This proves
the translated estimate. In the U case we have both this
bound and every power of $(1+d)^{-1}$ by the first part
of (5) with increased exponent. Take their geometric mean.
This completes (5).

Take $L=\lceil K(1+b)\rceil$. If $L>\epsilon n/3$, (1)
already follows from the modulus of continuity and
TRANSLATES (1) for large n. Otherwise take $(t,q)=(n,k-d)$
for U with $0\le d\le k$, and $(t,q)=(n-j,k)$ for V with
$1\le j\le n-k$. In either case $t\ge\epsilon n$ and
$$
  f_{t,q}=
   \sum_{h=0}^L \pi_{t-L}(q-h) f_{L,h}
   +\sum_{l=L}^{t-1}\sum_{h=0}^{l+1}
             \pi_{t-1-l}(q-h)a_{l,h}.
$$
By the $O_\epsilon(1/n)$ maximum of a first difference
of a binomial law of length $\gg_\epsilon n$,
$$
 \begin{split}
 |\pi_{t-L}(q-h)-\pi_n(k)|
      &\ll_\epsilon (L+n-t+|q-k|)/n\qquad(0\le h\le L),\\
 |\pi_{t-1-l}(q-h)-\pi_t(q)|
      &\ll_\epsilon (1+l)/n\qquad(0\le h\le l+1).
 \end{split}
$$
Use the binomial recursion for changes in length, and the
trivial bound for the second estimate if $l\ge t/2$.
Since $\sum_h a_{l,h}=0$ and $\sum_h f_{L,h}=f$, (5) gives
$$
  |W(f_{t,q})-\pi_n(k)W(f)|
       \ll_\epsilon w_W (L+n-t+|q-k|)/n.
$$
Use $(1+d)^{-3}$ instead of $(1+d)^{-2}$ in (5) when
summing d, allowed by the same proof. The total cost is
$O_\epsilon((1+b)^2/n)$. The omitted tails of the series
in (4) at $d>k$ and $j>n-k$ are negligible by the same
bounds with larger exponents, since $4b<n-k$ by choice of K
and the upper restriction on k. Apply TRANSLATES (6)
to conclude (1).

## 3. Fourier normalization and the one-sided test

Use integrals with measure $du/2$ over a period.
The distributional derivative of $\mathcal A_{n,k}$ has
c-th Fourier coefficient
$$
   2^{-n-1}\sum_{z=1}^{2^{n+1}} E_n(z/3^k)e(-cz/2^{n+1})
               =\widehat E_n(3^k c).
$$
Indeed reduction of $z/3^k$ modulo $2^{n+1}$ is a bijection.
Take $k=\lfloor n/2\rfloor$. By (1) the primitives divided by
$\pi_n(k)$ converge uniformly to $\mathcal P$. The fixed-c
profile gives the derivative coefficients $-G_c$ at odd c,
and every even one vanishes by anti-periodicity of the
derivative. This identifies the nonconstant coefficients of
the primitive after division by $\pi i c$. They are absolutely
summable. In fact the squared sum over $H\le |c|<2H$ is
$O(\log^2(2H)/H^2)$ by applying Parseval to the difference
at shift $1/(2H)$, whose multiplier is bounded below on
this band. Cauchy–Schwarz and dyadic summation suffice.
Using the value at zero proves the first formula in (2).
For the second, take the c-th Fourier coefficient of (1)
in a at $v=1/|c|$. The increment multiplier has modulus two
and the derivative multiplier has modulus $\pi |c|$.

To prove (3), use (4) at $I=(0,M]$, $0<M<1$, and now put
$b=\log_2(1/M)$. The U sum is bounded. Use the notation of
FILTER for the V terms. The $R_j(f,2^j M)$ sum is
$\sum_{1\le j\le b}J_j+O(1)$ by FILTER (6)–(7).
For the remaining terms we have
$$
    \sum_{j\ge1}B_j(2^j M)
      =\sum_{r\ge1}A_0(3^r M)
         +\sum_{j\ge0}\sum_{r\ge1}D_j(2^j3^r M).
$$
This follows from the predecessor formulas in FILTER §2
as in SIGNED (8). For each total r the fair endpoint has
total coefficient $\tfrac12\sum_{t\ge0}\pi_t(r-1)=1$.
A correction at r has a direct coefficient one at $r=1$,
or $\tfrac12\sum_{t\ge0}\pi_t(r-2)=1$ at $r\ge2$.
The same computation with absolute values of the terminal
expressions justifies reordering by FILTER (4) and
$|A_0(Y)|\le\mathbf1_{Y\ge1}/Y$. The right side therefore
equals $\sum_{1\le j\le b} C_j(-\log_3 M)+O(1)$, with the
endpoint and tail bounds of THIN §1. It follows that
$$
      \frac{\mathcal P(M)}M
          =\sum_{1\le j\le b}(C_j(-\log_3 M)+J_j)+O(1).           \tag{6}
$$
Apply THIN §§2–3, which are uniform in phase. This proves
(3) without any relation between the size of M and a finite
sampling parameter.

## 4. A finite list with arbitrarily slowly growing cofactors

Take the X and k of THIN (1), so $M=3^k X/2^n=2^{-b}$
with $b\to\infty$ and $b=o(\sqrt n)$. Let
$H=\lceil(1+b)2^b\rceil$. Define $w_c$ as the c-th Fourier
coefficient of $|\sum_{l=0}^{H-1} e(lu/2)|^4$ divided by its
constant coefficient. These weights are nonnegative and vanish
for $|c|\ge2H$. Then
$$
 \boxed{\displaystyle
 F_k=\sum_{\substack{|c|<2H\\ c\ {\rm odd}}}
        w_c\,\widehat E_n(3^k c)\,K(3^k c)
                                      +O(n^{-1/2}).}             \tag{7}
$$
Here $K(h)=X^{-1}\sum_{x=1}^X e(hx/2^{n+1})$. The same formula
holds replacing all $\widehat E_n(3^kc)$ on the right by
$-\pi_n(k)G_c$ at cost
$O(n^{-1/2}+(1+b)^2/n)$ instead. In either version the
normalized error after multiplication by $\sqrt n/b$ vanishes.

Indeed $F_k=\mathcal A_{n,k}(M)/M+O(n/X)$ by SPLIT (2).
Convolve the primitive on the circle of length two with the
normalized fourth power just defined. Its kernel is
$O(H\min(1,(H|u|)^{-4}))$ on $|u|\le1$, by the geometric sum
and its integral on $|u|\le1/(4H)$. By TRANSLATES (1) the
uniform change to the primitive is
$O_\epsilon(\log(2H)/(H\sqrt n)+e^{-c_\epsilon n})$.
Use this at both endpoints, subtract, and divide by M.
Fourier expansion of the smoothed increment gives the sum
in (7) with $M^{-1}\int_0^M e(cu/2)\,du$ in place of K.
Replacing these integrals by the corresponding Riemann sums
costs $O(H^2 M/X)$ by boundedness of the coefficients. Here
$2H3^k<2^n$ eventually, so no representative wraps around.
For the profile version apply (1) before smoothing and use
the first modulus there on $\mathcal P$.

Since one may choose b to tend to infinity as slowly as
desired in steps of bounded size, (7) and THIN (1) give a
test on arbitrarily small growing lists. For example with
$k=\lfloor n/2-\log_3\log\log n\rfloor$ and
$X=\lfloor2^{\mu n}\rfloor$ the cofactors are
$O(\log\log n\cdot(1+\log\log\log n))$. There is no
uniform finite list here. The test still involves a limit of
signed sums, whose required upper bound remains open.
