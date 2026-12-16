# A polynomial Fourier lower bound on every primitive cycle

**PROPOSED.** This sharpens the [pair constraint](../../CYCLE.md)
using the real rotation on the same primitive positive integer cycle.
There is **no spread hypothesis**. The main bound in terms of the
reduced clock is elementary. A finite irrationality measure gives a
power of the full period. The bound does not exclude a high-rank cycle.

Let $M$ be the primitive shortcut period, $n$ its number of odd
departures and
$$
     D=\frac{M}{\gcd(M,n)},\qquad
     r=\#\{k\bmod M:\widehat x(k)\ne0\},\qquad
     \widehat x(k)=\frac1M\sum_{t\bmod M}x_t e(-kt/M)
$$
with $e(u)=\exp(2\pi i u)$. Write $o(k)=M/\gcd(k,M)$ for the order
of a mode. All unmarked logs in this note are natural.

**Theorem.** Along any primitive positive cycles with $M\to\infty$,
$$
 \boxed{\quad
   \max_{\widehat x(k)\ne0}\gcd(o(k),D)\ \ge\ D^{c-o(1)},\qquad
                        r\ \ge\ D^{c-o(1)},\qquad
   c=\frac13\left(1-\frac{13}{21\log3}\right)>0.1455 .
 \quad}                                                        \tag{1}
$$
The order statement also holds with *any divisor* $D'\mid D$ tending
to infinity in place of $D$ on both sides. The particular mode can
depend on the divisor.

The same $r$ is the rank of the circular matrix $(x_{i+j})$.
If $|B-k\log_2 3|\gg k^{-b}$ uniformly for $k\le B\le2k$, then
$r\ge M^{c/(1+b)-o(1)}$. In particular $r$ is at least a fixed
positive power of $M$ by the classical linear forms in logarithms
bound of Baker and Wüstholz. An alternative explicit exponent
$b=52$ follows from the proposed [elementary separation][L],
giving $r\ge M^{0.002745-o(1)}$.
Conditional on the stronger irrationality statement used in
[PR 242, Clock][C], $r\ge M^{c/2-o(1)}$.

## 1. The entire real phase is close to one character

Write $u_t=x_t\bmod2$, $2x_{t+1}=3^{u_t}x_t+u_t$, and
$$
            \Delta=M\log2-n\log3
                 =\sum_{t:u_t=1}\log(1+1/(3x_t)).
$$
Then $\Delta\to0$. For completeness here is a short elementary
count. In a cycle the $k$-step map is injective. For $Y\ge2$ take
$k=\lfloor\log_2 Y\rfloor$. Starts in $[Y,2Y)$ with at most
$0.6k$ odd departures in the next $k$ steps reach heights at most
$2Y3^{0.6k}2^{-k}+(3/2)^k=O(Y^{0.98})$. For the other starts
there are at most $2^{kH_2(0.6)}$ words by the binary entropy bound,
and each fixes one residue modulo $2^k$, hence at most three starts.
Here $H_2(0.6)<0.98$. The reciprocal sum over all states is therefore
$O((\min_t x_t)^{-0.02})$ by dyadic summation. The minimum tends
to infinity since it determines the cycle. Compare the stronger
[translated estimate](../renewal/CRITICAL.md).

Summing the logarithmic rule from zero to $t$ gives
$$
 \log_3 x_t = \log_3 x_0 - nt/M + m_t + \epsilon_t,\qquad
 m_t=\sum_{s<t}u_s,\qquad |\epsilon_t|\le\Delta/\log3 .            \tag{2}
$$
The error is the partial log correction less $t\Delta/M$, divided
by $\log3$. We need its bound at *every* date, even in high excursions.

Here $D\to\infty$ by irrationality. To see the stated comparison to
the period, put $g=\gcd(M,n)$ and $k=n/g$. Then
$\Delta=g(D\log2-k\log3)$, $k\le D\le2k$, using
$2^M=\prod_{u_t=1}(3+1/x_t)\le4^n$. The specified exponent $b$
gives $g\ll D^b$, so $M\ll D^{1+b}$.

## 2. A sharp real variance estimate on a rotating list

Fix an integer $j\ge1$, set $R=3^j$, $v=\log R$ and let
$$
 C_d(v)=\frac1d\tanh(v/2)\coth(v/(2d)),\qquad
 C_\infty(v)=\frac2v\tanh(v/2).
$$
Consider a finite positive list $Y$, indexed so that each of
$r=0,\ldots,d-1$ occurs equally often, with entries of the form
$$
                   Y_i=a R^{r_i/d+m_i}\exp(\delta_i),\qquad
 a>0,\quad m_i\in\mathbb Z,\quad |\delta_i|\le\eta .
$$
Under the uniform distribution on this list,
$$
         \frac{(\mathbb E Y)^2}{\mathbb E Y^2}
                                \le e^{4\eta} C_d(v).             \tag{3}
$$
Indeed remove the perturbations at the displayed cost. For the
unperturbed list the ratio equals
$\max_{t>0}\mathbb E[2tY-t^2Y^2]$. For each fixed $t$, maximize
over the allowed integer exponents independently. This picks a
value of $tY$ closest to one on each geometric progression, hence
one in $[2/(R+1),2R/(R+1)]$, by comparing to its two neighbors.
Use a half-open choice at ties. The picked values are now $d$
consecutive points of a geometric progression of ratio $R^{1/d}$,
with equal multiplicities. Their ratio of moments is $C_d(v)$ by
summing two geometric series. This bounds the expression at the
chosen $t$. At zero perturbation the bound is attained. Also
$C_d(v)=C_\infty(v)+O_j(d^{-2})$ by expansion at zero.

## 3. Counting the prime powers using one energy distribution

For $Y_t=x_t^j$ define the probability distribution
$$
                 \pi(k)=|\widehat Y(k)|^2/\mathbb E_t Y_t^2 .
$$
Fix a prime $p$ with $A=v_p(M)$ and $a=v_p(D)>0$.
For $1\le b\le a$ average over each coset of the subgroup generated
by $h=M/p^{A-b+1}$. The projection onto these averages keeps exactly
those modes with $v_p(o(k))<b$, by the character criterion
$e(kh/M)=1$. On the coset the phase $-nt/M$ visits a complete
grid of size
$$
                  d=p^{a-b+1}
$$
with equal multiplicities. Apply (2) and (3) with $\eta=j\Delta$,
absorbing the common phase on the coset into its amplitude.
By summing the squared means over cosets and using Parseval,
$$
           \Pr_\pi[v_p(o(k))\ge b]\ \ge\ 1-e^{4j\Delta} C_d(v).
                                                                    \tag{4}
$$
The distribution $\pi$ is the same for every test. Thus for every
$D'\mid D$,
$$
 \begin{aligned}
 \mathbb E_\pi\log\gcd(o(k),D')
 &=\sum_{p\mid D'}\log p\sum_{b=1}^{v_p(D')}\Pr_\pi[v_p(o(k))\ge b]\\
 &\ge (1-C_\infty(j\log3)-o(1))\log D' -O_j(1).
 \end{aligned}                                                   \tag{5}
$$
Indeed the errors from $d^{-2}$ have bounded total by comparison
with $\sum_p (\log p)/(p^2-1)$.

Some frequency in the support of $Y$ realizes at least this lower
bound. Its index is the sum modulo $M$ of $j$ frequencies in the
support of $x$, by Fourier multiplication. The order of the sum
divides the lcm of their orders, so at least one of the latter
satisfies
$$
     \log\gcd(o(k),D')
       \ge \frac{1-C_\infty(j\log3)-o(1)}{j}\log D'-O_j(1).
$$
Taking $j=3$ gives (1), since $\tanh(3\log3/2)=13/14$.
For the rank conclusion use rational conjugacy of the integer word.
A mode of order $m$ brings all $\varphi(m)$ modes of that order.
The elementary estimate $\varphi(m)\ge m^{1-o(1)}$ follows by
bounding $m/\varphi(m)$ by $2^{\omega(m)}$ and noting
$\omega(m)!\le m$.

Only the order carried by the reduced clock is tested in (4).
If $p$ divides $n$ the phase can lose the highest layers of $p$
in $M$. In particular the assertion differs from joint coverage
of prescribed full prime powers of the primitive period.

[L]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md
[C]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/CLOCK.md

## 4. Long distinct segments

Apply the second bullet of [Grid §6](../audit/GRID.md). In its
notation use segment parameter $s$ in place of $n$. Under the
same launch and distinctness assumptions, with the stated separation
exponent $b$, a characteristic-zero fit satisfies
$$
              \operatorname{slice\,rank}\gg_\theta
                            \min(s^\theta,\epsilon^{-1/3})
 \qquad (0<\theta<c/(1+b)).
$$
Omit the second term at zero error. Indeed for $r$ below a small
multiple of $s^\theta$, Grid takes width $N\asymp r$ with
$s\ge C N^2$. Any actual primitive period exceeding $s$ and
annihilated by a polynomial of degree below $N$ would contradict
(1) and the period comparison. This rules out that alternative
in the minor argument, so Grid's cubic error estimate applies.

The script [check_spectrum.py](check_spectrum.py) tests the sharp
moment ratio on finite geometric lists and checks the subgroup
projections on perturbed real grids.
