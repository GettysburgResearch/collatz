# Dense radial singularities forced by one escaping integer

**PROPOSED written theorem.** This test uses a power series with
nonnegative integer coefficients. A single escaping positive integer
would force a natural boundary for every sufficiently large integer
moment. For each individual moment the radial limit at one positive
point detects escape. An explicit, slightly larger disk of holomorphy
for the second moment would imply **full convergence**, including
exclusion of nonstandard cycles. The required analytic upper bound
is open.

The two descriptions here are motivated by the comparison of trace
formulas in
[Lichtman §§1–2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
One is an integer sum with a trit leading-position weight. The other
gives singularity locations and radial coefficients via an irrational
rotation. Compare the different series of
[PR 232, RETURN_SERIES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/periods/RETURN_SERIES.md).
No trit mixing estimate or density theorem is needed here.

## 1. Integer coefficients

For each binary word $w$ of length $n$ with $k$ ones, start at zero
and apply $r\mapsto(3^e r+e)/2\bmod 3^k$ in order for the bits $e$,
using inverse two. Let $r_w\in[1,3^k]$ be the least positive final
representative, including $r_w=1$ at $k=0$. Put
\[
 b(y)=\lfloor\log_3 y\rfloor,\quad
 A_n(s)=\sum_{w\in\{0,1\}^n}3^{s(k-b(r_w))},\quad
 P_s(z)=\sum_{n\ge0}A_n(s)z^n .
\]
Take real $s>1$, in particular any integer $s\ge2$. For integer $s$
all summands are positive integers. With $\alpha=\log_3 2$, we have

* $P_s$ is holomorphic on $|z|<2^{-s}$.
* At the positive endpoint, $(1-r)P_s(2^{-s}r)$ has a finite
  limit as $r\uparrow1$, positive exactly when some positive
  trajectory escapes under $T(2u)=u,\ T(2u+1)=3u+2$.
* If escape occurs, **for every sufficiently large integer $s$**
  the circle $|z|=2^{-s}$ is a natural boundary. There is a dense
  set of points with nonzero radial coefficients of order one.
  This does not assert isolated meromorphic poles.
* Meromorphic continuation of even **one** $P_s$ to a neighborhood
  of $2^{-s}$ implies a strict exponential saving in its coefficients.
  In particular only finitely many positive cycles would be possible.
  With the finite descent check below it suffices for full convergence
  to prove
  \[
     \boxed{\displaystyle
           \liminf_n A_n(2)^{1/n}\le4(1-2^{-20}).}                 \tag{1}
  \]
  No implication in the reverse direction for (1) is claimed.

## 2. The radial coefficients

For $x>0$ write $Q_n(x)$ for the number of odd departures through
$n$ shortcut steps. Put $V_n(x)=2^n T^n x/3^{Q_n(x)}$ and
$V(x)=\lim_n V_n(x)\in[x,\infty]$. This limit exists since
$V_{n+1}/V_n$ equals $1+1/(3T^n x)$ at odd departures and one
otherwise. On a bounded orbit infinitely many odd departures occur
at bounded height and $V(x)=\infty$. On an escaping orbit the states
are distinct and the sum of their reciprocals is finite, so
$V(x)<\infty$.

For the last fact here is the elementary count from
[PR 237, CURRENT §4](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md).
In $[2^j,2^{j+1})$ all states of a simple ray have distinct
$j$-step images. Those with $Q_j\le3j/5$ have images at most
$2\cdot 3^{3j/5}+(3/2)^j$ by the affine formula. The other states
number at most $3^j2^{-3j/5}$ since $\sum 2^{Q_j}=3^j$ over a
complete parity period. All three exponential bases are below two,
giving summability.

Let $\mathcal E$ be the set of escaping starts. For every integer $l$,
\[
 \boxed{\displaystyle
 \lim_{r\uparrow1}(1-r)P_s(2^{-s}r e^{2\pi i l\alpha})
     =\frac{3^s-1}{s\log3-2\pi i l}
          \sum_{x\in\mathcal E}V(x)^{-s+2\pi i l/\log3}.}         \tag{2}
\]
The series in (2) is absolutely convergent. In particular $l=0$
requires no lower density estimate for an escaping orbit.

To prove (2), a word $w$ specifies exactly one start $x$ in
$[1,2^n]$ by the parity bijection. Its output is $r_w$. Indeed all
legal outputs have that residue by the affine formula, and the least
positive representative admits all inverse steps as positive integers
by reducing successively modulo 3 at odd inverse steps. The inverse
of each even step is doubling, so the input giving that least output
is the least positive one in the parity class. Therefore
\[
  2^{-sn}A_n(s)=
     \sum_{1\le x\le2^n} V_n(x)^{-s}
              3^{s\{\log_3 V_n(x)-n\alpha\}} .                    \tag{3}
\]
This is bounded by $3^s\sum_{x>0}x^{-s}$, proving holomorphy in
the stated disk.

For fixed escaping $x$, replace $V_n(x)$ on the right of (3) by $V(x)$.
The resulting error tends to zero in Cesàro mean of absolute values.
For any fixed $\epsilon>0$ the replacement in the fractional part
eventually costs at most $\epsilon$ away from an $\epsilon$-neighborhood
of the jump. The exceptional dates have upper density at most
$2\epsilon$ by equidistribution of the irrational rotation. The other
starts have terms tending to zero. The uniform summable bound justifies
summing over $x$. Equidistribution applied again, now with the factor
$e^{2\pi i l n\alpha}$, gives for each escaping start the coefficient
\[
    V(x)^{-s} e^{2\pi i l\log_3 V(x)}
                \int_0^1 3^{su}e^{-2\pi i lu}\,du .
\]
Cesàro convergence of the twisted coefficients implies the same Abel
limit by partial summation. Evaluating the integral gives (2).

## 3. Noncancellation and finite verification

If $\mathcal E$ is nonempty, the least $v=V(x)$ on it is attained
with finite positive multiplicity $m$ since $V(x)\ge x$.
In (2) the terms at $v$ have a common phase. All other terms, divided
by $v^{-s}$, have total modulus bounded by
$\sum_{V(x)>v,\ x\in\mathcal E}(v/V(x))^s=o(1)$ as $s\to\infty$
by dominated convergence. Thus for every sufficiently large $s$
the sum is nonzero **simultaneously for all integers $l$**.
The angles $l\alpha$ are dense modulo one, proving the natural
boundary claim.

Suppose instead that $P_s$ is meromorphic near the positive endpoint.
The growth bound in (3) allows at most a simple pole there. If it
is a pole, (2) gives an escaping start. For that same $s$ one still
needs nonzero coefficients at angles tending to zero. Choose integers
$l_j\to\infty$ such that $l_j\alpha$ and $l_j\log_3 V(x)$ tend to
zero modulo one simultaneously for every escaping $x$. This follows
by simultaneous Dirichlet approximation for the first $j$ phases and
$\alpha$, with an error tending to zero. Irrationality of $\alpha$
forces the denominators to tend to infinity. Then the sum in (2)
tends to $\sum_{\mathcal E} V(x)^{-s}>0$ by dominated convergence.
Distinct singularities accumulate at the alleged pole, impossible.
Thus the endpoint is regular, and by positivity of coefficients
the radius of convergence is strictly larger. For clarity, if $R$
were the finite radius and $P_s$ were analytic near $R>0$, its
Taylor series at a real $r<R$ sufficiently close to $R$ would reach
some $R+\delta$. Expanding those derivatives by the original power
series and interchanging nonnegative sums gives convergence there.

Finally on any cycle with least state $M$, time period $p$ and $q$
odd departures,
\[
        2^p\le (3+1/M)^q,\qquad
        3^{2q/p}\ge4\left(\frac{3M}{3M+1}\right)^2>4(1-1/M).
\]
The term of the fixed start $M$ in $A_n(s)$ at every sufficiently
large date gives $\liminf A_n(s)^{1/n}\ge3^{sq/p}$, since
$Q_n(M)=nq/p+O(p)$ and its terminal rank is bounded. A strict saving below
$2^s$ therefore bounds $M$. Under (1) there can be no cycle with
$M\ge2^{20}$, and (3) rules out escape because even one fixed escaping start
gives a strictly positive lower limit after normalization. The accompanying
`check_radial.py` tests strict descent of each start from 2 through
$2^{20}$ and checks the integer word identity through length 13.
Thus (1) would suffice. Holomorphy or a pole calculation at smaller
radii alone does not give that estimate.

## 4. How dense are the singularities at a fixed moment?

If there is escape, the natural-boundary assertion for $P_s$ holds
for **all but at most countably many real $s>1$**. In fact for any
fixed integer $l$ the sum in (2) is holomorphic as a function of
complex $s$ in $\Re s>1$ by locally uniform absolute convergence.
It is nonzero for real $s$ sufficiently large by §3. Its real zeros
are isolated in that open interval. Take the union over the integers
$l$.

Here is a necessary restriction on any possible exception. Partition
the escaping starts by $\log_3 V(x)$ modulo $\mathbb Z+\alpha\mathbb Z$.
Fix a nonempty class $C$ and $o\in C$. There are unique integers
$a(x),b'(x)$ with
\[
      V(x)=V(o)\,2^{a(x)}3^{b'(x)}\qquad (x\in C).
\]
This partition can be coarser than orbit components. For each fixed
$s>1$ form the absolutely convergent Laurent series on the circle
\[
        B_C(u)=\sum_{x\in C}V(x)^{-s}u^{a(x)} .
\]
If the radial coefficients in (2) vanish for all
$e^{2\pi i l\alpha}$ in an open arc $I$, **every** $B_C$ vanishes
on $I$. To prove this, take any smooth function $f$ on the circle
supported inside the arc, with absolutely convergent expansion
$f(u)=\sum_j f_j u^j$. Write $t_x=\log_3 V(x)$. For every integer $l$,
\[
       \sum_{x\in\mathcal E,j} V(x)^{-s} f_j
                          e^{2\pi i l(t_x+j\alpha)}=0 .
\]
By uniqueness of Fourier coefficients the corresponding finite
complex measure on the circle is zero. At the point $t_o$ modulo
one its mass is $\sum_{x\in C} V(x)^{-s} f_{-a(x)}$. This is the
circle integral of $f B_C$ and proves the assertion.

Consequently, at an exceptional $s$ where the radial singularities
are **not dense**, every such $C$ must have
\[
 \sup_{x\in C}\frac{a(x)}{1+\log V(x)}
      =\sup_{x\in C}\frac{-a(x)}{1+\log V(x)}=+\infty .            \tag{4}
\]
Indeed a bound in either direction would give convergence in an
open annulus on one side of the unit circle, continuous up to it.
Take the thickness sufficiently small that the extra weight is
$O(V(x)^{(s-1)/2})$. Vanishing on the arc would then imply identical
vanishing, by reflection across a zero boundary arc, contrary to
$B_C(1)>0$. We do not know how to exclude (4) in general.

## 5. A single extremal coefficient works at every moment

There is also a variant without any exceptional parameters. Take the
maximum exponent in the same integer word sum:
\[
     D_n=\max_w(k-b(r_w)),\qquad
     P^{\max}_s(z)=\sum_{n\ge0}3^{sD_n}z^n .
\]
For **every real $s>0$** and every integer $l$ we have
\[
 \lim_{r\uparrow1}(1-r)P^{\max}_s(2^{-s}r e^{2\pi i l\alpha})
     =\frac{3^s-1}{s\log3-2\pi i l}\,v^{-s+2\pi i l/\log3},        \tag{5}
\]
where $v$ is the least finite $V(x)$, or the right side is zero if
there is no escape. In particular a single escaping positive integer
forces a natural boundary at *every* such $s$ for this extremal series.
Taking a maximum here is a finite operation on the original set of
trit residues.

Indeed let $v_n=\min_{x>0} V_n(x)$. It is attained in $[1,2^n]$,
since $V_n(x)\ge x$ and $V_n(2^n)=2^n$. By the exact identity
$Q_n(x)-b(T^nx)=\lceil n\alpha-\log_3 V_n(x)\rceil$,
\[
             D_n=\lceil n\alpha-\log_3 v_n\rceil .
\]
The $v_n$ are nondecreasing and tend to the least finite $V(x)$ or
to infinity. In fact if bounded, some fixed positive integer attains
the minimum infinitely often since every minimizer satisfies
$x\le v_n$. Take limits on that subsequence, using $v_n\le V(x)$
for every $x$. This justifies passing from varying finite witnesses
to a fixed ordinary start. The proof of (2) now applies to the
single sequence $v_n$, proving (5).

The exponential target (1) also suffices with $3^{2D_n}$ in place
of $A_n(2)$ by (5) and the same cycle comparison. No bound strong
enough for this application is established here.

## 6. A short difference criterion for the maximum

It suffices even to find a positive upper density of a specified
shortfall, with a small explicit threshold. Let
\[
         B_N=\#\{0\le n<N:D_{n+8}-D_n\le4\}.
\]
Then
\[
                \limsup_{N\to\infty} B_N/N\ge 10^{-4}             \tag{6}
\]
would imply full convergence. This lower bound is open.

Indeed $D_n=\max_{x>0}(L_n(x)-b(x))$ by [LEADING (2)](LEADING.md)
and the minimization in §5. Its increments are zero or one and
$D_{n+2}-D_n\ge1$. Write $\theta_n=\log_3 v_n$. Each shortfall
implies $\theta_{n+8}-\theta_n>8\alpha-5$ by subtracting the two
ceilings. Hence
\[
              8\theta_{N+7}\ge (8\alpha-5)B_N
\]
by monotonicity and $\theta_0=0$. By (6) this gives
\[
 \liminf_n(3^{2D_n})^{1/n}
     \le 4\exp\!\left(-\frac{\log(256/243)}{40000}\right)
     <4(1-2^{-20}).
\]
For the strict inequality use $\log(256/243)\ge13/256$ and
$\exp(-u)\le1/(1+u)$ for $u\ge0$. Apply the extremal version of (1).
The argument only needs the shortfalls on one unbounded sequence of
prefixes, even if their proportion is much smaller elsewhere.
