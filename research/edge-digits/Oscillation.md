# A frequency bound close to the least significant end

**Explore · PROPOSED, written proof.** We extend the range of
[Rotation][rot].
That result handles any fixed positive power gap between
a lower height and the test frequency. Here the gap can shrink
to a power of $\log N$ with exponent tending to infinity
arbitrarily slowly. The application is to the bottom digits
[at scales above $\log\log N$](Bottom.md), not to the parity
of a single departure. Logs are binary.

## 1. Claim

Let $x_0,\ldots,x_{N-1}$ be consecutive positive odd states
of the ordinary Collatz map,
$$
              2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
$$
They need not be distinct. Fix $0<a<B$, $\eta>0$ and a
nonnegative integer $d_0$. Suppose that for some
$N^a\le M\le N^B$ at most $N^{1-\eta}$ of the states are
below $M$, counting multiplicity. Put
$$
     \theta_i=\{\log x_i\},\quad m_i=2^{\theta_i},\quad
     e(z)=\exp(2\pi i z),\quad n=\log N .
$$
For intervals $J\subseteq[0,N)$, $I\subseteq[0,1)$, and a
real polynomial $P$ of degree at most $d_0$ define
$$
 \Phi(\xi)=\sup_{J,I,P}
   \frac1N\left|\sum_{i\in J,\ \theta_i\in I}e(\xi m_i+P(i))\right|.
$$
Uniformly at real frequencies $N^{a/2}\le|\xi|\le M/2$ we have
$$
 \boxed{\displaystyle
     \Phi(\xi)\ll2^{-c\,\omega(L)},\qquad
     L=\log(M/|\xi|),\qquad
     \omega(L)=\frac{L}{1+\max(0,\log(n/L))}.}                   \tag{1}
$$
Here and below $c>0$ and the implied constants can depend on
$a,B,\eta,d_0$ only. In particular (1) tends to zero whenever
$L/\log\log N\to\infty$. No equidistribution with a fixed
number of omitted low bits is asserted.

## 2. A single step

Use the same two inputs as [Rotation §§1–2][rot]. For
$\beta=\log 3-1$, take a fixed $D\ge1$ with
$\|q\beta\|_{\mathbb R/\mathbb Z}\gg q^{-D}$ for $q\ge1$,
by the two-logarithm estimate cited there. Choose
$0<\sigma<\min(1,\eta,a)/(100(D+1))$.
There is $c_0>0$ giving both interval discrepancy
$O(N^{-c_0})$ in $\theta_i$, uniformly on time intervals with
normalization $1/N$, and
$$
           \Phi(\xi)\ll N^{-c_0}\quad
        (N^{a/2}\le|\xi|\le M N^{-\sigma}).                     \tag{2}
$$
Indeed cover the allowed $M$ by finitely many ranges
$[N^v,N^{v+\sigma/4}]$ with $v\ge a$. In Rotation take
the upper frequency exponent $v-\sigma/2$ and the exceptional
and height parameter $\min(\eta,\sigma/4)$.

Suppose $L<\sigma n$ and choose a real $u$ satisfying
$$
                  10\le u\le\min(L/20,c_0 n/2).
$$
Set $R=\lfloor L-4u\rfloor$, $H=\lfloor 2^u\rfloor$.
By Dirichlet approximation take $1\le q\le2^R$ and an
integer $p$ with
$$
              2^{-DR}\ll |z|:=|q\beta-p|\le2^{-R},
                       \qquad z=q\beta-p .
$$
Van der Corput differencing with shifts $jq$, $1\le j<H$, gives
$$
         \Phi(\xi)^2\ll 2^{-u}
                   +\max_{1\le j<H}\Phi\big(\xi(2^{jz}-1)\big).  \tag{3}
$$

Here is the detail. Extend the summands with their two
indicators by zero, calling the resulting sequence $A_i$.
Cauchy–Schwarz on the average of $H$ translates gives the
bound on the squared normalized sum
$$
 (1+Hq/N)\left(\frac1H+
           \frac2H\sum_{j=1}^{H-1}\frac1N
                  \left|\sum_i A_{i+jq}\overline{A_i}\right|\right).
$$
The overlap of the time intervals is another interval. Discard
all starts with any state below $M$ between the two dates,
at cost $O((Hq+1)N^{-\eta})$. At all other starts in this overlap
$$
           \theta_{i+jq}=\theta_i+jz+O(Hq/M)\pmod1
$$
by summing the exact errors $\log(1+1/(3x_l))$.
Discard phases within $O(H2^{-R}+Hq/M)$ of either endpoint
of $I$ or a wrap. This costs
$O(H2^{-R}+Hq/M+N^{-c_0})$ by the discrepancy bound.
The successor angle test now agrees with the initial test,
and
$$
             m_{i+jq}=2^{jz}m_i+O(Hq/M).
$$
The polynomial difference still has degree at most $d_0$.
Reinstating the discarded starts in the approximating sum
costs the same error once more. All errors and $1/H$ are
$O(2^{-u})$ since $Hq\le2^{L-3u}$, $L<\sigma n$,
$H2^{-R}\le2^{1+5u-L}$ and $|\xi|/M=2^{-L}$.
This proves (3).

For each new frequency $\xi'=\xi(2^{jz}-1)$ we have
$$
         2L-6u\le L':=\log(M/|\xi'|)
                              \le (D+1)L+O(1).                 \tag{4}
$$
Indeed $|2^{jz}-1|\asymp j|z|$, bounded above by $2H2^{-R}$
and below by a constant times $2^{-DR}$. In particular
$|\xi'|\ge N^{a/2}$ for large $N$, even when $L'$ first
exceeds the threshold $\sigma n$.

## 3. Iteration with a growing error budget

If $L\ge\sigma n$, (2) suffices. Otherwise set
$$
 J_* = 1+\lceil\log(\sigma n/L)\rceil,\qquad
 \delta=\frac{c_1L}{1+J_*},\qquad u_j=2^j\delta ,
$$
where $c_1>0$ is small in terms of $c_0,\sigma$, at most
$1/100$. We can assume $\delta\ge10$ since otherwise (1)
is trivial after changing its constant. Take $c_1$ small
enough that $u_{J_*}\le4c_1\sigma n\le c_0 n/2$.

Start with $L_0=L$. At depth $j$, stop a branch if
$L_j\ge\sigma n$. Otherwise apply (3) with $u=u_j$.
By (4) each branch satisfies
$$
             2^{-j} L_j\ge L-3j\delta\ge L/2
                           \qquad(0\le j\le J_*).
$$
This proves inductively that $u_j\le L_j/20$ as required.
Every branch stops by depth $J_*$. The implied constants in
(3) do **not** depend on the depth. At a stopped frequency,
(2) bounds $\Phi$ by $A\,2^{-u_j/2}$ with a constant $A$.
The same bound propagates to each parent by (3), since its
children satisfy $u_{j+1}=2u_j$ and we may choose $A$ large
enough for $C(1+A)\le A^2$, with $C$ the constant of (3).
Hence $\Phi(\xi)\le A\,2^{-\delta/2}$. As
$\delta\gg\omega(L)$ this gives (1).

The growing $u_j$ is necessary for this estimate. Keeping the
same precision at every step would lose the saving to repeated
square roots.

[rot]: ../bulk-digits/Rotation.md
