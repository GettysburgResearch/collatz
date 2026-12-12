# A weighted test on the logarithmic grid of a fourfold cycle

**Proposed written necessary condition with finite Lean checks.**
Let a primitive cycle of odd positive integers have length p, minimum s
and maximum strictly below $4s$. Write $2^{a_i}x_{i+1}=3x_i+1$.
Consider a sequence with $p\to\infty$ and
$$
                    p^{2.53}\le s\le p^{3.01}.                    \tag{1}
$$
This range contains the possibilities for all sufficiently large such
cycles using the written theorem
[AXES, PR 233](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/AXES.md)
and the reported bound of
[Chudnovsky, Corollary 1.2](https://arxiv.org/html/2611.30820v1#S1.SS2).
In fact AXES gives $\limsup\log p/\log s<0.393$, and with
$A=\sum_i a_i$ one has $0<A\log 2-p\log 3\le p/(3s)$.
A lower bound $\gg p^{-2-\epsilon}$ on the latter form for each fixed
$\epsilon>0$ gives $s\le p^{3+o(1)}$. We have not replayed the reported
formal verification of the external bound. **Assuming (1) directly,
neither input is needed in this note.**

Put $e(t)=\exp(2\pi\mathrm it)$ and choose
$$
 n=\lfloor 2.52\log_3 p\rfloor,\quad Q=3^n,\quad
 K=\lfloor Q/(100p)\rfloor,\quad \Delta=Q/s.
$$
Define the purely real incidence set
$$
 \mathcal R=\{(l,k,k'):\ l,k,k'\in\mathbb Z,\quad 0<|l|<p,\quad
    1\le k,k'<K,\quad |k-2^{l/p}k'|\le\Delta\}.
$$
We prove that
$$
              p K\Delta\ll |\mathcal R|\ll p K\Delta\log p.       \tag{2}
$$
The same estimate holds if one includes $l=0$. Thus the unweighted
number of incidences is controlled to within a logarithm.

There exists a calendar $B_i=\lfloor u+iA/p\rfloor$ for $0\le i\le n$,
$0\le u<1$. Set $b_i=B_{i+1}-B_i$. Pair each one in the $b$ word
with the next date, when present, leaving single dates elsewhere.
For letter starts i and corresponding lengths $l_i\in\{1,2\}$ use
$$
 \begin{split}
 d_i&=3^{n-i-l_i}2^{B_i-B_n}\pmod Q,\\
 P_1(z)&=1+z+z^2/4,\\
 P_2(z)&=1+z^2+z^3/5+z^4/10+z^5+z^7/5,\\
 W(k)&=\prod_i |P_{l_i}(e(k d_i/Q))|.
 \end{split}
$$
The negative powers use modular inverses. Our claim is that **at least
one** of the following holds for this calendar:
$$
 \boxed{\begin{aligned}
  K^{-1}\sum_{1\le k<K} W(k)^2 &\gg p^2\Delta/(\log p)^2,\\
  |\mathcal R|^{-1}\sum_{(l,k,k')\in\mathcal R} W(k)W(k')
                       &\gg p/(\log p)^3 .
 \end{aligned}}                                                  \tag{3}
$$
In contrast, for **every** such calendar we have
$$
 \begin{split}
   Q^{-1}\sum_{0\le k<Q} W(k)^2 &< Q^{0.55} \le p^{1.386},\\
   \left(Q^{-1}\sum_{0\le k<Q} W(k)\right)^2
                          &< Q^{0.394} \le p^{0.99288}.             \tag{4}
 \end{split}
$$
In (3), $p^2\Delta\gg p^{1.51}$. Both alternatives therefore require
a power excess relative to the corresponding complete means.
The second comparison in (4) uses **independent** uniform frequencies,
whereas (3) uses close logarithmic ratios. Controlling the weighted
incidences is open.

Compared with [WIENER](WIENER.md) the present test uses a longer
frequency interval, $K=Q^{0.60317\ldots+o(1)}$, and a different
averaging problem. We enlarge the allowed alphabet by positive weights
in order to lower the complete first moment. We use the rank structure
of a full cycle in the strict fourfold range.

## 1. Rank sampling and the positive test

Here are details of the elementary rank rotation used in
[ORDER, PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
Double each odd state below $2s$ and keep the others, obtaining
distinct integer lifts $Y\in[2s,4s)$. Write $c=Y/x\in\{1,2\}$.
In time order,
$$
          2^b Y'=3Y+c,\qquad b=a+\log_2 c-\log_2 c'.
$$
Since $6s+1\le3Y+c\le12s-1$, we have $b=1,2$, with $b=2$
exactly when $Y'<3s$. Each of the two branches preserves strict
order between distinct integer predecessors. Every predecessor with
$b=1$ precedes every predecessor with $b=2$, since $3Y+c$ is below
$8s$ on the former and at least $8s$ on the latter. Thus, in increasing
rank $0\le r<p$, the permutation advances by the number of twos,
$A-p$. Its being one cycle gives $\gcd(A,p)=1$. On extending by
$Y_{r+p}=2Y_r$, one has
$$
              Y_{r+A}=3Y_r+c_r\qquad(0\le r<p).
$$
The winding b on rank r equals $\lfloor(r+A)/p\rfloor$.
Consequently n consecutive windings have a calendar as above, with
at most $n+1$ possibilities by the floor cuts. There are no adjacent
ones since $A/p>\gamma=\log_2 3>3/2$.

The product over the cycle gives $3<\rho=2^{A/p}\le3+1/s$.
For $Z_r=2^{-r/p}Y_r$, periodic with period p,
$$
 |Z_{r+A}-Z_r|=\rho^{-1}
   |(3-\rho)Z_r+2^{-r/p}c_r|\le 2 .
$$
As $Z_0=2s$, all ranks satisfy
$$
                 |Y_r-2s\,2^{r/p}|\le4p.                           \tag{5}
$$

Fix one n-step calendar accounting for a set I of at least $p/(n+1)$
**endpoint ranks**. Use local time indices on each window ending
at such a rank. The congruence
$$
            Y_n\equiv\sum_{i<n} 3^{n-1-i}2^{B_i-B_n} c_i\pmod Q
$$
uses all the consecutive departures. Write $c_i=1+w_i$, so $w_i$
is a bit. A one winding forces $w_i\le w_{i+1}$ since $a_i\ge1$.
Consequently the variable contributions on a single date and on
a pair have indices in $\{0,1\}$ and $\{0,2,5\}$ respectively after
extracting $d_i$. This last set comes from $3w_i+2w_{i+1}$.
Use the product of polynomials $P_{l_i}$ with exponents dilated by
$d_i$ on the cyclic group modulo Q. Translate by the constant
contribution of the ones in $c_i=1+w_i$, and denote the resulting
nonnegative mass by m. Every endpoint residue from I gets mass at
least one. Its unnormalized Fourier transform has absolute value W.

Since $A/p=\gamma+O(1/s)$, the numbers of singles and pairs are
$(2\gamma-3)n+O(1)$ and $(2-\gamma)n+O(1)$, respectively.
The total mass M satisfies
$$
 M=(9/4)^{(2\gamma-3)n+O(1)}(7/2)^{(2-\gamma)n+O(1)}
     < Q^{0.599}
$$
eventually. It follows that $M/K\ll p^{-0.01052}$.
Let $F_K(t)=K^{-1}|\sum_{j=0}^{K-1}e(jt)|^2$, and put
$$
       f(x)=\frac2K\sum_{y\bmod Q}m(y) F_K((x-y)/Q),\qquad
       g(v)=\frac1p\sum_{r=0}^{p-1}f(v2^{r/p}).
$$
We have $f\ge0$, and $f(x)\ge1$ if $|x-Y_r|\le6p$ for some
$r\in I$. Indeed $6pK/Q<1/8$, so the real parts in the kernel
are at least $1/\sqrt2$ at that residue. The expansion of f in
$e(kx/Q)$ has constant term $m_0=2M/K$, frequencies $|k|<K$ and
coefficients of magnitude at most $2W(k)/K$.

## 2. A mean square over the initial scale

For each integer $|j|<p$ use the interval of radius p about
$2s\,2^{j/p}$. These intervals are disjoint for large p since
$s/p\gg p^{1.53}$. On this interval the term of g indexed r
is at least one before division by p whenever $r+j\in I$, by
(5). The number $N_j$ of these terms satisfies
$\sum_{|j|<p} N_j=p|I|$. Since $N_j\le |I|$, at least $p/2$
of the shifts have $N_j\ge |I|/4$. Thus on at least $p/2$
of the intervals we have $g-m_0\gg1/n$.

Take
$$
        \varphi(t)=\left(\frac{\sin(\pi t/16)}{\pi t/16}\right)^2
$$
with the continuous value at zero. This is bounded below by a
positive constant on $[0,5]$, and has Fourier transform supported
on $[-1/16,1/16]$, by convolution of two interval indicators.
Consequently
$$
                \int |g(v)-m_0|^2\varphi(v/s)\,\frac{dv}{s}
                          \gg \frac{p^2}{s n^2}.                  \tag{6}
$$
Expand on the left. A pair of frequencies can contribute only if
$$
            |k2^{r/p}-k'2^{r'/p}|\le Q/(16s).
$$
Opposite signs cannot occur here. Taking absolute values and
putting $l=r'-r$, at most p rank pairs occur per difference.
For the frequency diagonal $l=0$ only $k=k'$ can contribute.
The integral in (6) is therefore
$$
  \ll \frac{1}{p K^2}
       \left(\sum_{1\le k<K}W(k)^2+
                  \sum_{(l,k,k')\in\mathcal R} W(k)W(k')\right).
$$
Since $K\asymp Q/p$, either the first alternative of (3) holds,
or the second sum is $\gg p^2 K\Delta/n^2$. This proves (3)
once we have (2).

## 3. Counting the near ratios

Fix $l$ and put $\lambda=2^{l/p}\in[1/2,2]$. We use
$$
       \Delta=o(1),\qquad K\Delta\to\infty,\qquad
                       p\Delta^2\gg p^{0.02},                     \tag{7}
$$
all direct consequences of (1). There are $\gg K\Delta$ solutions
for every l. Indeed split $[0,1)$ into $\lceil1/\Delta\rceil$ equal
intervals and take the fractional parts of $j\lambda$ for
$0\le j\le\lfloor K/4\rfloor$. Cauchy gives $\gg K^2\Delta$
pairs in the same interval, excluding the diagonal by (7).
Each positive difference occurs $O(K)$ times, and for each such
$k'$ there is an integer k in the required range.

If two linearly independent pairs $(k',k)$ are available, there
are $O(K\Delta)$ pairs. To see this, take a shortest nonzero
vector v in the lattice
$$
     \{(b/K,(a-\lambda b)/\Delta): a,b\in\mathbb Z\}.
$$
Use Euclidean norm, and write $r=|v|\le\sqrt 2$. Its covolume
is $1/(K\Delta)$. The parallel lines along v through lattice points
are separated by at least $1/(rK\Delta)$ by the determinant.
At least two lines meet the radius-$\sqrt 2$ disk, due to
independence. Hence $1\ll rK\Delta$, and at most $O(rK\Delta)$
lines meet it, each with $O(1/r)$ points there. This proves the count.

Otherwise all pairs for this l are multiples of a primitive $(b,a)$
with $b>0$, and their number is at most $K/b$. We can charge
$O(K\Delta)$ if $b\ge1/\Delta$. For smaller b, necessarily
$a\ll b$ and $|a/b-2^{l/p}|\le\Delta/b$. For each such rational
there are $O(1+p\Delta/b)$ possible l by the spacing of the grid.
The total exceptional contribution is therefore
$$
 \ll \sum_{1\le b<1/\Delta} b\,(1+p\Delta/b)K/b
      \ll K/\Delta+pK\Delta\log p.
$$
The first term is absorbed by (7). This proves (2).

## 4. Complete moments and finite arithmetic

Under uniform $k\bmod Q$, condition on $k\bmod 3^i$ at each
letter. The arguments of $P_{l_i}$ then range over a rotated
set of all $3^{l_i}$-th roots of unity. The second moments are
$33/16$ and $309/100$ by orthogonality since the exponents are
distinct modulo the respective orders. The first moment for
$P_1=(1+z/2)^2$ is exactly $5/4$. For $P_2$ we claim a uniform
upper bound of $1.534$. Once these estimates are known, removing
letters from last to first gives (4). Indeed
$$
 \begin{split}
  ((2\gamma-3)\log_2(5/4)+(2-\gamma)\log_2(1.534))/\gamma
      &<0.197,\\
  ((2\gamma-3)\log_2(33/16)+(2-\gamma)\log_2(3.09))/\gamma
      &<0.55 .
 \end{split}
$$
One may also use $33/16<2^{1.05}$ and $3.09<2^{1.63}$ for the
second line.

Here is the certificate for the first moment on ninth roots. Write
$U(a,b)=(b+\mathrm ia)/(b-\mathrm ia)$, $\omega=e(1/9)$,
$w=U(36397,100000)$. The cubic $8x^3-6x+1$ is increasing for
$x>1/2$ and vanishes at $x=\Re\omega$. Its signs at $0.766044$
and $0.766045$ put the root between them. Squaring gives
$0.642786<\Im\omega<0.642789$. The two components of w belong
to these same intervals. In particular $|w-\omega|<4\cdot10^{-6}$.

Take the 17 grid values $z_j=U(j,80)$ for $0\le j\le16$.
[RankMask.lean](RankMask.lean) supplies a nonnegative integer
bound $a_{jr}$ on $10^4 |P_2(z_j w^r)|$ for each $0\le r<9$ by
squaring and clearing denominators. It checks
$\sum_r a_{jr}\le137600$ for every j. Replacing $w^r$ by
$\omega^r$ increases the average by at most
$10\cdot8\cdot4\cdot10^{-6}$, since the sum of exponents
times coefficients of $P_2$ is below 10.

The argument of $z_j$ in radians is $2\arctan(j/80)$.
These grid points cover the arc from 0 to $\pi/9$ with angular gaps
at most $1/40$ including the segment containing the right endpoint.
Indeed $2\arctan(1/5)>\pi/9$. Between consecutive grid angles
linearly interpolate each **complex value** of
$P_2(e^{\mathrm i\theta}\omega^r)$. The second derivative has
absolute value below 43 by the sum of squared exponents times
coefficients. The error is at most $43/(8\cdot40^2)$ by scalar
linear interpolation applied to all real projections.
Taking absolute values, then averaging over r, gives the bound
$$
             137600/90000+0.00032+43/(8\cdot40^2)<1.534 .
$$
Periodicity and reflection give the bound on the entire circle.

The Lean file checks the rational grid, cubic and angular component
inequalities, and integer powers giving
$1.5849<\gamma<1.5850$, $\log_2(9/4)<1.1700$,
$\log_2(7/2)<1.8074$, $\log_2(5/4)<0.3220$ and
$\log_2(1.534)<0.6175$. The printed theorems have no axioms on
Lean 4.36.0 with Std and warnings as errors. The interpolation,
Fourier and cycle arguments are written proofs. Neither (3) nor
the estimates of the unweighted counts exclude such cycles.
