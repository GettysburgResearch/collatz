# Two odd counts with an arbitrarily short growing second block

**Proposed written criterion.** Use [PROFILE](PROFILE.md) and
[BALLOT](BALLOT.md), with the same input from
[Tao, Proposition 7.3](TAO.md). We can drop every intermediate
majority test and let the second block grow arbitrarily slowly.
The price is an interval of possible limiting values on escape.

Take the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$.
Write $q_j(x)$ for the odd count through j steps and
$r_j(x)=2q_j(x)-j$. For even n take any integers
$l=l_n\to\infty$ with $l=o(\sqrt n)$, for instance
$\lceil\log\log n\rceil$. Put
$$
 R=(4/3)^{n/2},\quad d=\lceil\sqrt n\log l\rceil,\quad
 \nu=\tfrac12\log(4/3),\quad
 \rho=\log 2/\log(10/3),\quad \alpha=\log 2/\log 3 .
$$
Here logs without subscripts are natural. Form the finite sum
$$
 \boxed{\displaystyle
 S_n=\sum_{\substack{R2^{-d}<x\le R2^d\\
                    r_n(x)=0,\quad r_{n+l}(x)>l^{2/3}}}\frac1x .}
$$
Let $d_E$ be the logarithmic density of starts never reaching one.
Then
$$
 \nu d_E\ \le\ \liminf S_n\ \le\ \limsup S_n\
                                 \le\ \frac{\nu d_E}{2\rho-1}.     \tag{1}
$$
Consequently full convergence is equivalent to $S_n\to0$ on
**some** unbounded subsequence. This uses the positive density
of each nonempty component from [CURRENT](CURRENT.md) and TAO.

For the part above $2R$, (1) holds with the escape density
$d_\infty$ and $\alpha$ replacing $d_E$ and $\rho$.
The rest converges to $\nu\sum_C d_C/m_C$ over extra cycles,
with $d_C$ the basin density and $m_C$ twice the cycle's odd
fraction minus one. Thus the two failure modes can be tested
separately. The required upper bound tending to zero remains open.

## 1. The short block in the transport formula

Set $P(y)=\mathbf1_{\{r_l(y)>l^{2/3}\}}$. In [PROFILE (6)](PROFILE.md)
take $f_j(x)=P(T^jx)$ with hard cutoffs $B=2^d,2,2^{-d}$.
This vanishes on the standard pair for all large l. The fair
probability of P is at most $\exp(-l^{1/3}/2)$ by Hoeffding.
On binary octaves starting at $2^i$ with $i\ge l$ the parity
bijection gives that probability exactly for uniform counting.
Bound the reciprocal contribution of a partial octave by that
of the full one. Thus the initial term of (6) is
$$
 O\left((l+(d+1)\exp(-l^{1/3}/2))/\sqrt n\right)=o(1).
$$

In the double sum write $r=\lfloor i/4\rfloor$ as in PROFILE §3.
For $j\ge r$, P is readable from the state at date r, so the
uniform tail bound there applies. For $j<r$ and $l<r$ the
test is periodic with period $2^{j+l}\le 2^{i/2}$ and the
same elementary cancellation applies. The edge estimate is
unchanged.

It remains to treat $j<r\le l$, hence $i\le4l+3$ and the
binomial factor is $O(1/\sqrt n)$. At $j=0$ use absolute
values, costing $O(1/\sqrt n)$ per octave. At $j\ge1$ apply
[TAO (1)](TAO.md) on successive intervals of length $2^j$.
For each grade restriction the entire remaining test, including
the binomial factor, is a function of $(q_j,T^jx)$. The cutoff
keeps whole grades and splits at most one. Thus on any subinterval
the discrepancy sum with $b(x)$ is
$$
                    O\big((j^{-2}+2^{j-i})/\sqrt n\big).
$$
Indeed partial summation gives this bound from the complete
intervals and a remainder of length at most $2^j$, using
$b(x)=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})$.
The sum over j is $O(1/\sqrt n)$ per octave. These cases
together cost $O((1+l)/\sqrt n)=o(1)$. The same arguments
apply to partial octaves, as needed for truncation.

## 2. A signed comparison at each fixed start

We can now truncate first in x as in BALLOT §2. At fixed x
and $j\le D\sqrt n$ the outer cutoffs include everything and
nothing respectively, since $d/\sqrt n\to\infty$. The middle
cutoff keeps precisely the extra cycle contribution in the limit
by PROFILE §4. The edge has vanishing contribution at fixed x.
The contribution from a fixed start reaching one tends to zero.
For $x\in E$ the coefficient of $b(x)$ for the full window
is, up to $o(1)$, the following sum as in BALLOT (4),
$$
 K_n(x)=\sum_{j\ge0} w_j P(T^jx),\qquad
 w_j=\frac2{\sqrt n}\phi(r_j(x)/\sqrt n)
$$
with $\phi$ the standard normal density. Put $\gamma=\rho$,
or $\gamma=\alpha$ on escapes. Since $r_j\ge(2\gamma-1)j-O_x(1)$,
$\limsup\sum_j w_j\le1/(2\gamma-1)$ and the tails beyond
$D\sqrt n$ vanish uniformly as D grows. This gives the upper
bound for K. On each extra cycle the test is eventually always
one since $r_l=m_C l+O_C(1)$ on the cycle. Thus $K_n\to1/m_C$
there by summation of the Gaussian.

For a lower bound on every component use
$$
 P(T^jx)\ \ge\ (r_{j+l}-r_j)/l-l^{-1/3}.
$$
The weighted sum of the first term tends to one. To see this,
write $\Delta_j=r_{j+1}-r_j=\pm1$. Uniformly for $0\le t<l$,
$$
              \sum_{j\ge0} w_j\Delta_{j+t}
                        =\sum_{j\ge0} w_j\Delta_j+o(1).
$$
Indeed shifting the weights by t costs $O(t/\sqrt n)$ for
the omitted terms and $O_D(t/\sqrt n)$ on the first
$D\sqrt n$ terms by boundedness of $\phi'$ and $|r_j-r_{j-t}|\le t$
where defined. Then let D grow using the tail bound.
Finally $w_j\Delta_j$ equals the increment of
$2\Phi(r_j/\sqrt n)$ up to $O(1/n)$ by Taylor's theorem,
with $\Phi$ the standard normal distribution function.
Telescope through $\lfloor D\sqrt n\rfloor$ steps, use $r_0=0$
and the linear lower bound, and let D grow. This proves the
claim after averaging over t, hence $\liminf K_n(x)\ge1$.

As in BALLOT §2, the K values at any two fixed starts in the
same component differ by $o(1)$, since after a fixed shift the
future tests agree and their $r_j$ values differ by a constant.
Take simultaneous subsequential limits on components and apply
the absolutely summable component grouping of PROFILE §3.
Each limiting K is multiplied by $\nu d_C\ge0$.
This proves (1) and its split. The proof gives no way to
replace the later parity bits on this short interval of starting
integers by independent fair bits.

## 3. A probability test on a fixed window

Fix **any** $b>0$, for instance one, and now restrict to
$$
                  R2^{-b\sqrt n}<x\le R2^{b\sqrt n}.
$$
Sample integers here with probability proportional to $1/x$,
conditioning on $r_n(x)=0$ and $T^nx>2$. Then
$$
 \boxed{\displaystyle
  \liminf_{2\mid n,\ n\to\infty}
     \Pr\{r_{n+l}(x)>l^{2/3}\}=0
       \quad\Longleftrightarrow\quad
          \text{every positive start reaches one}.}               \tag{2}
$$
There is no required rate of decay. In the case of convergence
the probability actually tends to zero. Above $2R$ alone the
same criterion detects absence of escape and one may omit
$T^nx>2$. The second block length is still arbitrary subject to
$l\to\infty,\ l=o(\sqrt n)$.

Indeed the conditioning mass in reciprocal weights is bounded
above and away from zero by [PROFILE (3)](PROFILE.md) at
parameter $b\log2$, using U for the upper bound and V for the
lower. The numerator needs no terminal restriction since P
vanishes on the standard pair. It is bounded above by the sum
in (1), with the corresponding restriction for escape alone.

For the lower bound fix $0<c<b$. Minorize the window indicator
by $g_n(x/R)$, where $g_n(y)$ as a function of
$|\log_2 y|/\sqrt n$ is one up to $(b+c)/2$, then linear down
to zero at b and zero beyond. It is a mixture of differences
of two hard cutoffs, of total variation two. Thus §1 applies
uniformly, including to the edges. At fixed x the averaged
edge contribution tends to zero. Indeed for $j\le D\sqrt n$
the two log arguments for $x-1/2$ and x differ by at most one,
so the change in the weight is $O_{b,c}(1/\sqrt n)$. Use the
usual tail bound beyond this range.

In §2 the K sum gains a factor $g_n(\lambda_j x)$ with
$\lambda_j=3^{q_j(x)}2^{-j}$. The component grouping is valid
because after matching paths the log arguments differ by a
fixed constant, hence the weights differ by $O_x(1/\sqrt n)$
for each fixed pair. The weight equals one for every
$j\le c\sqrt n$ at each fixed x eventually, since
$2^{-j}\le\lambda_j\le(3/2)^j$. Keep just those terms by
positivity in K. The signed comparison of §2 on this initial
segment costs an additional $O(l/\sqrt n)$ at its right endpoint
when shifting the weights. The telescoping lower bound is now
$$
            \liminf K_n^{(g)}(x)
                      \ge 2\Phi((2\gamma-1)c)-1>0.
$$
This truncation is made **after** passing to the nonnegative
component coefficients, or equivalently as a bound on each
limiting K before multiplying by $\nu d_C$. For escape alone
multiply the minorant also by $\mathbf1_{y>2}$. The extra edge
is the fixed cutoff from PROFILE §4, which asymptotically
keeps the escaping components on the high side and none of the
extra cycles. More explicitly, on escape $\lambda_j x\to\infty$
by [CURRENT §4](CURRENT.md) and on an extra cycle it tends
to zero. Thus the same initial segment estimate applies on
escape after dropping finitely many dates at fixed x.

Letting c increase to b gives a lower bound on the unnormalized
liminf of $\nu d_E[2\Phi((2\rho-1)b)-1]$, or its escape analogue.
This proves (2). The standard-pair restriction in the full
window lets us use PROFILE (3) for a uniform upper bound
on the denominator.

[Finite checks](check_profile.py) compare direct and transported
reciprocal sums grade by grade with suffix lengths 2, 3 and 8,
including the cutoff edge. They do not verify the limits.

## 4. Removing the terminal restriction

In (2) we can condition **just on the central grade** in the
same window. The numerator is unchanged. To keep the denominator
bounded we need the following local estimate, uniform for $|k-t/2|\le2$,
$$
             \sum_{T^t x=4,\ q_t(x)=k}\frac1x\ll (1+t)^{-1/2}.
$$
Here is a direct argument. Use PROFILE (6) with
$f_j(x)=\mathbf1_{\{T^jx=4\}}$ and cutoff $B=4$.
Whenever this mask is one, $\lambda_j x\le4$, so the cutoff
is automatic and the edge is zero. The initial term is at most
$\max_k\pi_t(k)/4$. In the remaining sum over $j<t$, each x
contributes at most once because 4 never returns to itself.

On the octave of index i group all $j\le t/2$ together.
The binomial factor is bounded by $O(t^{-1/2})$. On large
octaves the unique visit cannot precede $r=\lfloor i/4\rfloor$
since $T^h x\ge2^{-h}x$. Hence its time, grade and inclusion
are all readable from $(q_r,T^rx)$. By TAO (1) and partial
summation against $b(x)$ the octave costs
$O((1+i)^{-2}t^{-1/2})$, using absolute values on bounded
octaves. For $j>t/2$ use the same grouping on $i>c t$ for
a sufficiently small fixed $c>0$, with the trivial binomial
bound one and exponent three instead of two. This costs
$O(t^{-2})$ summed over those octaves. On $i\le c t$ a hit
requires $q_j(x)\ge\rho j-O(i+1)$ as in PROFILE (8).
For $|k-t/2|\le2$ the residual binomial is exponentially
small in t, so the total cost there is exponentially small
as well. This proves the estimate **for $|k-t/2|\le2$**,
which is the only range needed.

Every sufficiently large x in the window ending in the
standard pair passes 4 at some $t<n$. From 4 the subsequent
odd count differs from half the remaining length by at most
one, so $|q_t(x)-t/2|\le1$. The bound
$x\le4\cdot2^t3^{-q_t(x)}$ and the lower window endpoint
force $n-t=O_b(\sqrt n)$. Summing the local estimate over
these times and the bounded number of grades costs $O_b(1)$,
as required. This removes the terminal test from (2).
