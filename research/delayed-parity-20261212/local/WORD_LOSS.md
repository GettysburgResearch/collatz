# A positive test on all words of one central grade

**PROPOSED written theorem.** Only one binary period, one odd
count and the ordinary endpoints of its words are used.
There is no later parity test and no extra starting window.
The argument compares two positive measures on the entire grid
of terminal integers in sum norm. Its inputs are the
[Tao comparison](../harmonic/TAO.md) from
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
[CURRENT](../harmonic/CURRENT.md) and [TRIT](../harmonic/TRIT.md).
The estimate that would settle convergence is still open.

## 1. The sum

Use $T(2u)=u,\ T(2u+1)=3u+2$. Let $q_j$ count the odd
departures through j steps and $r_j=2q_j-j$. For even n put
$k=n/2$. For each binary word w of length n and weight k write
$x_w\in[1,2^n]$ for its ordinary positive input representative
and $y_w=T^n x_w$. Define the finite sum
$$
       \boxed{\displaystyle
       L_n=\sum_{w:\ y_w>2}
               \left(\frac1{x_w}-\frac{3^k}{2^n y_w}\right).}     \tag{1}
$$
Every summand is nonnegative. More explicitly, write the affine
formula along the word as $2^n y_w=3^k x_w+c_w$. To calculate
$c_w$ start with zero and at index i starting from zero replace
c by $3^{w_i}c+w_i2^i$. Then $x_w$ is the positive representative
of $-3^{-k}c_w\bmod 2^n$. The summand is
$c_w/(x_w(3^k x_w+c_w))$. This calculation is entirely finite.

Let C range over components, grouping two positive integers
whenever their paths meet, possibly at different dates. Put
$E=\{x:T^j x\ne1\text{ for all }j\ge0\}$ and define
$$
 U_j(x)=\prod_{\substack{0\le i<j\\T^ix\ \mathrm{odd}}}
             \frac{3T^ix}{3T^ix+1},\quad U(x)=\lim_j U_j(x),
 \qquad \nu=\log2-\tfrac12\log3,\quad \rho=\log2/\log(10/3).
$$
Use $d_C$ for the logarithmic density of C and
$\bar U_C$ for the logarithmic mean of $\mathbf1_C U$.
The identities and positive density assertion of CURRENT and
TRIT give existence, $d_C>0$ and $0\le\bar U_C\le d_C$.
By [TERMINALS §5](TERMINALS.md) the component densities sum
to one. Define
$$
                 D_*=\nu\sum_{C\subset E}(d_C-\bar U_C).
$$
Then
$$
      \boxed{\displaystyle
          D_*\ \le\ \liminf L_n\ \le\ \limsup L_n\
                  \le D_* /(2\rho-1).}                            \tag{2}
$$
Every nonempty component in E contributes **strictly positively**
to $D_*$. On a cycle component $U=0$. An escaping component
contains an odd integer $v\ge3$ prime to three. Indeed an odd
departure yields a unit, and one may strip the following halvings.
Every start reaching v has $U\le U(v)\le1-1/(3v+1)$. By
[TAO (2)](../harmonic/TAO.md) those starts have lower logarithmic
density $\gg1/v$. In particular one such v would give
$D_*\gg1/v^2$. Thus
$$
        \liminf_{2\mid n,\ n\to\infty} L_n=0
         \quad\Longleftrightarrow\quad
                      \text{every positive start reaches one}.
$$
One may sum the same expression over **all** starts of grade k,
still excluding $T^n x\le2$. Indeed the summand is
$(1-U_n(x))/x$, and $1-U_n(x)\ll2^n/x$ by $T^i x\ge x/2^i$.
On each period of length $2^n$ there are $\binom nk$ such grade
members before the endpoint exclusion. Thus the entire tail
above $2^n$ costs $O(2^{-n}\binom nk)=o(1)$.

## 2. A joint law on the whole terminal grid

Allow now arbitrary $z=(2k-n)/\sqrt n$ in a fixed compact
interval. Put $\pi_j(t)=2^{-j}\binom jt$, zero off its range,
and write $\phi,\Phi$ for the standard normal density and
distribution function. At y define
$$
 M_n(k,y)=\sum_{q_n(x)=k,\ T^n x=y}\frac1x,\qquad
 A_n(k,y)=\sum_{q_n(x)=k,\ T^n x=y}\frac{U_n(x)}x.
$$
All visits count. These are different from the first-visit
rows of [FIRST_HIT](FIRST_HIT.md). In terms of the trit word
count of [PEAK](PEAK.md), $A_n(k,y)=3^k N_n(k,y)/(2^n y)$.
In particular $y A_n(k,y)$ is periodic of period $3^k$ and
has period mean $\pi_n(k)$.

We take the output grid
$$
                 \mathcal Y=\{3,\ldots,3^k\}.
$$
The following law controls all coordinates simultaneously.
Take $u=\lfloor n^{1/4}\rfloor$. The common term is
$$
    H_n(y)=\sum_{q=0}^u\pi_{n-u}(k-q) A_u(q,y).
$$
Let $m_C$ be the least member of C. Put
$$
    K_C(y)=\frac2{\sqrt n}
              \sum_{j\ge0:\ T^j m_C=y}
                         \phi(z-r_j(m_C)/\sqrt n).
$$
Thus the time j and output y in K are ordinary forward data
from one start only. The joint assertion is
$$
 \boxed{\displaystyle
 \sum_{y\in\mathcal Y}
 \left\|
 \begin{pmatrix}M_n(k,y)\\ A_n(k,y)\end{pmatrix}
   -H_n(y)\begin{pmatrix}1\\1\end{pmatrix}
   -\nu\sum_{C\subset E}K_C(y)
                  \begin{pmatrix}d_C\\ \bar U_C\end{pmatrix}
 \right\|_1=o(1).}                                                 \tag{3}
$$
Here and below the error is uniform in bounded z. In addition,
$$
 \sum_{y\in\mathcal Y}H_n(y)= k\log3\,\pi_n(k)+o(1),\qquad
       \sum_{\substack{y\in\mathcal Y\\y\le Y}}H_n(y)=o(1),       \tag{4}
$$
where the second assertion is sequential, for every choice of
$Y=Y_n\ge1$ with $\log Y=o(\sqrt n)$.

The leading mass in (4) has order $\sqrt n$. Formula (3) gives
**additive** accuracy $o(1)$ after retaining the much smaller
component contribution. It immediately implies (2). By the exact
inverse formula of TRIT §1, for each word all positive outputs
form one residue class modulo $3^k$. The first positive input
gives its least positive output. Hence the grid includes exactly
the desired words with their correct masses.
Subtract the second coordinate of (3) from the first.
All component coefficients in this difference are nonnegative.

At each nonstandard minimum $m_C$ all states are at least $m_C$
and each odd departure multiplies by at most $5/3$.
Consequently
$$
            (2\rho-1)j\le r_j(m_C)\le j .
$$
Thus $\sum_{y\ge3}K_C(y)\ll1$ uniformly, and replacing the full
range by $\mathcal Y$ is harmless in the limit for each fixed
component, by $T^j m_C\le2^j m_C$ and a Gaussian tail. At $z=0$
the full mass is bounded between $1+o(1)$ and
$1/(2\rho-1)+o(1)$ by the two Gaussian integrals.
Summability of the coefficients proves (2).

## 3. Stopping the binomial recursion early

Here is a proof of (3). Use the table
$$
\begin{array}{c|c|c}
     \text{row }P & W_j(x) & a(x)\\ \hline
     M& 1 & 3\mathbf1_{x\equiv2\ (3)}/(2x-1)-1/(2x)\\
     A& U_j(x) & (3\mathbf1_{x\equiv2\ (3)}-1)/(2x)
\end{array}
$$
Splitting off the first step as in FIRST_HIT §3, but without
a first-visit condition, and iterating only down to date u gives
$$
 \begin{split}
 P_n(k,y)={}&\sum_q \pi_{n-u}(k-q) P_u(q,y)\\
 &+\sum_{u\le j<n}\sum_{T^j x=y}
       a(x)W_j(x)\,\pi_{n-1-j}(k-1-q_j(x)).
 \end{split}                                                       \tag{5}
$$
The first term for A is $H_n(y)$. For M it differs from $H_n$
in sum norm by $O((1+u)/\sqrt n)$, since after the binomial bound
it suffices to estimate
$$
         \sum_{x\ge1}(1-U_u(x))/x\ll 1+u .
$$
Use $1-U_u(x)\le1$ up to $2^u$ and $\ll 2^u/x$ above.

For (4), $y H_n(y)$ is periodic modulo $3^u$ with mean
$\pi_n(k)$ by binomial convolution. Up to $3^u$ the sum of
$H_n(y)$ is $O((1+u)/\sqrt n)$, by the binomial maximum and
the fact that $T^u x\le3^u$ forces $x\le6^u$. Beyond $3^u$
partial summation from the period mean costs $O(\pi_n(k))$
since a partial period of the difference in $yH_n$ costs
$O(3^u\pi_n(k))$. This proves (4). We will also use
$$
                 H_n(y)\le 3^u\pi_n(k)/y .                        \tag{6}
$$

## 4. The signed forcing in sum norm

Test the second line of (5) by **any** $|F|\le1$ supported on
$\mathcal Y$. On the octave $2^i\le x<2^{i+1}$ set
$r=\lfloor i/4\rfloor$. Write $P_j^*=\pi_{n-1-j}(k-1-q_j(x))$
and $Q_j^*=2\phi(z-r_j(x)/\sqrt n)/\sqrt n$.
On the support of $F(T^j x)$, the path has avoided the standard
pair. Hence $r_j(x)\ge(2\rho-1)j-O(1+i)$.
The proof of [TERMINALS (4)](TERMINALS.md) now applies to give
$$
 \sum_{j<n}\sup P_j^*+\sum_{j\ge0}\sup Q_j^* \ll 1+i,\qquad
 \sum_{j\ge0}\sup|P_j^*-Q_j^*|\ll (1+i)^2/\sqrt n .                \tag{7}
$$
Here P is extended by zero for $j\ge n$ and the suprema
are on the indicated support. The only change to the proof
there is the linear lower bound on $r_j$ in place of its
cutoff bound. In particular for fixed i, dates above $D\sqrt n$
have arbitrarily small cost as D grows.

For $j\ge r$ the marked endpoint and grade are readable from
$(q_r,T^r x)$. The product $U_j$ if present can be replaced
by $U_{j-r}(T^r x)$ at a pointwise cost $O(2^{r-i})$.
Hence on this octave the part of the forcing with
$j\ge\max(r,u)$ costs $O_N((1+i)^{-N})$ for every N by
[Tao cancellation in TERMINALS (5)](TERMINALS.md), clipping
the binomial factor to its bound and using (7).
This is uniform over all output tests.

For $u\le j<r$ we have $x\le2^j3^k$ when the output is on
the grid, giving $i=O(n)$. Drop the initial product altogether
at cost $O(2^{j-i})$ pointwise. The second line of TERMINALS (5)
gives cost
$$
                     O_N((1+j)^{-N}+2^{j-i})
$$
per octave and date even with the trivial binomial bound one.
Since $u=\lfloor n^{1/4}\rfloor$ and $i\ge4j$, summing these
terms gives $O_A(n^{-A})$ for every A by increasing N.

It remains to evaluate the forcing on finitely many x. At each
fixed x one can replace P by Q and retain all $j\ge0$, by
(7) and $u=o(\sqrt n)$. If x reaches the standard pair only
finitely many dates contribute, with vanishing cost. Else
$W_j(x)$ tends either to one for M or to $U(x)$ for A.
Replacement by the limit costs $o_x(1)$ by the bounded mass
and vanishing cost of any fixed number of dates. After finitely
many steps the path of x agrees with that of $m_C$ after a
fixed shift. As in TERMINALS §5 the bounded excess difference
and Lipschitz continuity of $\phi$ give a uniform $o_x(1)$
cost in matching the kernels over $j\le D\sqrt n$, followed
by the Gaussian tail. Thus the limiting coefficient attaches
to $K_C$ independent of x within the component.

Finally remove the truncation. The signed source coefficients
grouped by component converge in sum norm to $(\nu d_C)_C$
or $(\nu\bar U_C)_C$, respectively, by the argument of
[PEAK §2](PEAK.md). The kernels on the component minima have
bounded mass uniformly by §2 above. This proves (3).
