# A field norm forces a larger spectrum when the heights have small spread

**PROPOSED.** This supplements [Spectrum](SPECTRUM.md). It uses
both the exact degree of the real rotation model and the slow
variation of its relative error. Rank here means Fourier support
size, equivalently circular shift span dimension.

Use the same primitive positive shortcut cycle, with period $M$,
odd count $n$, $g=\gcd(M,n)$, $D=M/g$, rank $r$ and
$\Delta=M\log2-n\log3$. Put
$$
               X=\min_t x_t,\qquad R=\frac{\max_t x_t}{X}.
$$
For sufficiently large periods the following holds with absolute
constants
$$
 \boxed{\quad
   r \gg \min\left\{ \frac{D}{\log(eMR)},
                     \frac1R\sqrt{\frac{DX}{M\Delta}}\right\}
      \gg \min\left\{\frac{D}{\log(eMR)},\frac{X\sqrt D}{MR}\right\}.
 \quad}                                                         \tag{1}
$$
Here $e=\exp(1)$. In particular, along hypothetical cycles with
$R=M^{o(1)}$,
$$
  r\ge M^{-o(1)}\min\{D,M^{1/\theta-1}\sqrt D\},
  \qquad \theta=H_2(\log_3 2).
$$
Indeed $M\ll (RX)^\theta$ by [Critical](../renewal/CRITICAL.md),
or by the origin-interval count at the end of this note. Thus
$r\ge D^{1/\theta-1/2-o(1)}$ using any fixed finite separation
exponent as in Spectrum, to get $\log M\ll\log D$. The exponent
is about $0.55268086$. No conclusion $R=M^{o(1)}$ is assumed
in (1) or proved here.

## 1. An integer norm on a subgrid

Let $u_t=x_t\bmod 2$ and $m_t=\sum_{0\le j<t}u_j$ for $0\le t\le M$.
Choose date zero by cutting where $m_t-nt/M$ is smallest, then
recompute the prefix counts at this cut. The new differences
$m_t-nt/M$ are all nonnegative by periodicity of this walk. Set
$$
     \alpha=3^{1/D},\qquad J_t=Dm_t-(n/g)t,\qquad
     b_t=\alpha^{J_t},\qquad
     F(k)=\sum_{t\bmod M} b_t\exp(-2\pi i kt/M).
$$
The polynomial $f(z)=\sum_{0\le t<M}z^{J_t}$ has integer
coefficients. As $j$ runs modulo $D$, the conjugates
$f(\alpha\exp(2\pi i j/D))$ are exactly the $F(k)$ on
$$
                       \mathcal G=g\mathbb Z/M\mathbb Z,
$$
since $k\equiv j n\bmod M$. These $D$ conjugates are taken with
multiplicities. Eisenstein at 3 proves irreducibility of $z^D-3$,
and $f(\alpha)>0$. The norm is a nonzero integer, hence
$$
                       \prod_{k\in\mathcal G}|F(k)|\ge1.           \tag{2}
$$
The cut made all exponents nonnegative and the norm integral.

## 2. A distance-weighted Fourier estimate

Use hats normalized by $1/M$ and write
$\|w\|_2^2=M^{-1}\sum_t|w_t|^2$ in physical space. Put
$$
 \lambda_t=\log(1+u_t/(3x_t)),\qquad
 d_t=\exp(t\Delta/M-\sum_{j<t}\lambda_j),\qquad
                              b_t=(x_t/x_0)d_t .
$$
These identities follow by multiplication of the shortcut rule.
We have $\sum_t\lambda_t=\Delta\le M/(3X)$ and
$\Delta\le1$ eventually by Spectrum §1. Also
$e^{-\Delta}\le d_t\le e^\Delta$ and
$$
  \sum_t|d_{t+1}-d_t|^2
   \le e^{2\Delta}\sum_t|\lambda_t-\Delta/M|^2
   \le e^{2\Delta}\sum_t\lambda_t^2
   \le e^{2\Delta}\Delta/(3X).
$$
For indices modulo $M$, let $|k|_M$ be the least absolute
representative. Put $S=\operatorname{supp}\widehat x$ and
$\delta(k)=\min_{s\in S}|k-s|_M$. For every real $L\ge0$,
$$
   \sum_{\delta(k)>L}|\widehat b(k)|^2
                    \le R^2\sum_{|l|_M>L}|\widehat d(l)|^2 .
$$
In the product for $b$, the low-frequency part of $d$ cannot reach
these indices. Bound the remaining product in physical space by
$\|x/x_0\|_\infty\le R$ and use Parseval. Integrating against
$2L\,dL$ and using
$|\exp(2\pi i l/M)-1|\ge4|l|_M/M$ yields
$$
 \begin{aligned}
   \sum_k \delta(k)^2 |F(k)|^2
      &\le M^2 R^2 \sum_l |l|_M^2|\widehat d(l)|^2 \\
      &\le \frac{M^4 R^2}{16}\|d_{t+1}-d_t\|_2^2
       \ll M^3 R^2 \Delta/X.                                     \tag{3}
 \end{aligned}
$$

## 3. Counting distances to the support

Assume $r\le D/2$, otherwise (1) holds. Let $s=|S\cap\mathcal G|$
and $m=D-s\ge D/2$. Each interval of radius $L$ covers at most
$1+2L/g$ points of $\mathcal G$. Thus at most
$r-s+2rL/g$ points there have $0<\delta\le L$. Since all nonzero
distances are at least one,
$$
 \begin{aligned}
 \sum_{\mathcal G\setminus S}\log_+\frac{M}{r\delta(k)}
 &\le\int_1^{M/r}\left(r-s+\frac{2rL}g\right)\frac{dL}{L}\\
 &\le (r-s)\log(M/r)+2D.
 \end{aligned}
$$
Here $\log_+ y=\max(0,\log y)$. Off $S$, take geometric means of
$\delta(k)|F(k)|$ using (3) and the quadratic mean. Divide by the
geometric mean of the distances, and bound $|F(k)|\le eMR$ on $S$.
By (2),
$$
  1\le (eMR)^s\exp(2D)(M/r)^{r-s}
                  \left(C R r\sqrt{\frac{M\Delta}{DX}}\right)^m .
$$
In particular
$$
             r(eMR)^{2r/D}\gg \frac1R\sqrt{\frac{DX}{M\Delta}}
                        \qquad(r\le D/2).                        \tag{4}
$$
If $r\le D/\log(eMR)$ the extra factor on the left is bounded.
This proves (1). For example (4) also gives $r\gg_\eta D$
if $R=M^{o(1)}$ and $X\ge M^{3/2+\eta}$ with fixed $\eta>0$.

## 4. Elementary count sufficient for the exponent

Let $N(Y)$ count states of the cycle up to $Y$. For large $Y$ put
$k=\lfloor\log_2Y\rfloor$. A start at most $Y$ with at most
$k\log_3 2-1$ odd departures through $k$ steps maps to a height
$\le Y/3+(3/2)^k\le Y/2$. This bounds the number of such starts
by $N(Y/2)$ by injectivity on the cycle. All other words number
$O(2^{k\theta})$ by the binary entropy estimate, and each fixes a
residue modulo $2^k$, with at most two starts in this window.
Iterating $N(Y)\le N(Y/2)+O(Y^\theta)$ gives $N(Y)\ll Y^\theta$.

The norm concerns a model defined by the parity counts. Its
degree and the error estimate exploit different aspects of the
same rotation. The large-spread case and the exclusion of cycles
of high rank remain open.

## Related work

A related product of Fourier coefficients as a resultant on the
accelerated clock appears in
[An Algebraic-Diophantine Framework for Collatz Cycles, §10](https://doi.org/10.5281/zenodo.24945417).
The argument here uses the reduced shortcut grid and a derivative
estimate to bound distance from the spectrum of the **actual**
height word. No priority claim or verification of that manuscript
is intended.

The finite checks in [check_norm.py](check_norm.py) include exact
multiplication determinants, subgrid products, rational parity
schedules and the Fourier distance estimate.
