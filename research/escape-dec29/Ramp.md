# How long can a ramp keep the same periodic perturbation?

**Explore · PROPOSED written proof.** The motivating problem is the
free ramp in [plasma-ai, open leads §7][lead]. The public summary
reports exclusion of periods through seven on late intervals
$[s,40s)$, and points to an earlier stronger result for the constant
case. We give our own determinant argument, with shorter intervals
for periods two through seven. We have not seen the working proof
behind the summary. We make no priority claim for the determinant
method. Our sources for the method include [Weaver §4–6][weaver],
[RAMPS][ramps] and [CYCLOTOMIC][cyclo]. No theorem from those notes
is required here.

## 1. A window of factor sixteen

Use the shortcut $T(2y)=y$, $T(2y+1)=3y+2$. A run of depth $a$
means $a$ consecutive odd departures followed by one even departure.
Suppose a fixed positive integer makes successive runs of depths
$$
                     a_j=D+j+e_j,\qquad e_j\in\{0,1\},\quad D\ge1.
$$
For each $h$ below, on every sufficiently late interval
$[s,\lfloor R_h s\rfloor)$ the bits **cannot** have period $h$.
This includes changes of the repeating block with $s$.

| $h$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $R_h$ | 5 | 5.4 | 6.2 | 7 | 7.8 | 8.6 | 16 |

The case $h=1$ is included for uniformity. For that case see the
stronger earlier comparison in [§7][lead]. This result leaves the
existence of a free ramp open. It does not address the staircase
$2+\lfloor\sqrt j\rfloor$ in the same reference.

### A more general height estimate

Let $Q=3^A/2^S>1$ with integers $1\le A\le S$. Set
$\gamma=\log_2 3$, $\beta=A\gamma/S$, $\rho=S(\beta-1)=\log_2 Q$.
Let $b_n,t_n$ be fixed nonzero rational sequences of period $h$,
indexed over $\mathbb Z$. Write
$$
 B_0=1,\quad B_{n+1}=b_n B_n,\quad
 u_n=t_n/B_n,\quad u_{n+h}=\lambda u_n,\quad \lambda=1/B_h .
$$
We require only the following local lower bound on second differences,
where $v=v_2$ with $v(2)=1$.
$$
  v(u_{n+2})-2v(u_{n+1})+v(u_n)\ \ge\ -S .                        \tag{1}
$$
Write $\mathcal H(x)=\log_2\max(|a|,d)$ for $x=a/d$ in lowest terms
with $d>0$.

**Claim.** As $\tau\to\infty$, let $L=R_h\tau+O(1)$ and suppose that
a rational trajectory obeys
$$
             x_{n+1}=Q^n b_n x_n+t_{n+1}
                    \quad(\tau\le n<L),\qquad v_2(x_L)\ge0 .     \tag{2}
$$
Then, for all large enough $\tau$,
$$
 \boxed{\displaystyle
          \mathcal H(x_\tau)\ \ge\
             \rho\binom{\tau}{2}+S\tau^2/200 .}                  \tag{3}
$$
The entrance may change with the horizon. The implied threshold can
depend on the fixed periodic data, $A,S$ and the bound on the $O(1)$.

For the free ramp, put $n=D+j$ and $x_n$ equal to the run entrance
plus one. The odd branch multiplies this shifted coordinate by $3/2$.
The even branch sends it to $(x+1)/2$. Thus (2) holds on the interval
with $Q=3/2$, $b_n=Q^{e_j}/2$ and $t_n=1/2$. The periodic extension
of the block gives $v(u_{n+1})-v(u_n)=1+e_j$, so (1) holds.
Set $\tau=D+s$, $L=D+\lfloor R_h s\rfloor$. There are only finitely
many periodic extensions of this kind. Even with arbitrary earlier
bits, iteration gives
$\log_2 x_\tau\le \rho\binom{\tau}{2}+O(\tau)$ since $x_n\ge1$ and
$x_{n+1}\le 2Q^n x_n$. This contradicts (3).

## 2. The determinant

Let $b(r)=\binom r2$. Put $W_n=x_n/B_n$ and extend by
$$
                       W_n=Q^{n-1}W_{n-1}+u_n                    \tag{4}
$$
in both directions. Only $[\tau,L]$ needs to be physical. At any
fixed prime $p$, $v_p(u_n)$ is a linear function plus a bounded
periodic function of $n$. All $B_n,u_n$ for $|n|=O(N)$ have heights
$O(N)$ and involve only a fixed set of primes.

Use the proportions
$$
 m=\begin{cases}1/2& h=1,\\ 2/5& h\ge2,\end{cases}
 \qquad k=1-m,\qquad
 z=\begin{cases}1/2& h\le6,\\ 7/25& h=7.\end{cases}
$$
These give $R_h=1+(1+(h+1)m)/z$.
Take $N=\tau/z+O(1)$ a multiple of ten, $M=mN$ and $K=kN$.
We can round down by a further bounded amount so that
$\tau+h+N+(h+1)M\le L$. Choose $s\in[\tau,\tau+h)$ so that
(1) is strict at $n=s+M-1$. This is possible since the second
differences have mean zero over the period. Thus $s=zN+O(1)$.

Use $N$ rows $0\le i<N$ and two groups of columns
$$
 G_r(i)=Q^{ir}u_{s+i-r}\quad (0\le r<K),\qquad
 C_j(i)=W_{s+i+h j}\quad (0\le j<M).
$$
Write $H=\det[G\mid C]$. The columns $G$ have the same form as
the past terms produced by (4). They also belong to the same row
space as the periodic part of (4) at a root of unity. Both facts
will matter. In the formulas below, $O(N^2)$ may depend on the
fixed data but is independent of the height of $x_\tau$.

## 3. The future expansion and nonvanishing at two

In a physical column with $n=s+i+h j$, iterate (4) backwards to write
$$
 C_j(i)=-\sum_{r=1}^M Q^{-nr-b(r)}u_{n+r}
                  +Q^{-Mn-b(M)}W_{n+M}.                         \tag{5}
$$
All $x_a$ with $\tau\le a<L$ satisfy $v_2(x_a)\ge Sa-O(1)$.
Indeed (2) backwards preserves integrality at two for sufficiently
large $\tau$ and gives this valuation at every step.
Here $n+M<L$. Thus the last term of (5) has valuation strictly
greater than *each* summand, uniformly in $i,j$. Compare first at
$r=M$ using $W_{n+M}/u_{n+M}=x_{n+M}/t_{n+M}$. The summand
valuations increase with $r$ for large $\tau$ by the bounded first
differences of $v(u_a)$.

Expand by multilinearity in the $C_j$. A term of index $r$ in (5)
is a column proportional to $G_{-r}$ by $u_{n+h}=\lambda u_n$.
Two identical indices give zero. For terms with no remainders the
indices are thus a permutation of $1,\ldots,M$. The column factors
have joint valuation
$$
       \sum_{j=0}^{M-1} \big[S((s+h j)r_j+b(r_j))+jv(\lambda)\big],
$$
uniquely minimized by $r_j=M-j$. In the remaining determinant, if
row $i$ uses $G_{-a_i}$, the $a_i$ permute $1-K,\ldots,M$.
The row cost is
$\sum_i[S i a_i+v(u_{s+i+a_i})]$. Up to constants independent of
the permutation this is $\sum_i f(i+a_i)$ with
$f(d)=S b(d)+v(u_{s+d})$. By (1) $f$ is convex on the integers
and has a strict corner at $M$. Since the mean of $i+a_i$ is $M$,
only $a_i=M-i$ attains the minimum. For a term with remainders,
keep its distinct ordinary indices and assign unused indices to
the remainder columns in any order. Every permutation product then
has strictly lower valuation after replacement. The previous joint
minimum therefore stays unique.

Consequently $H\ne0$, with
$$
 v_2(H)= S P N^3+O(N^2),\qquad
 P=\frac16-\frac k2+\frac{(h+1)m^3}{6}+\frac{z m^2}{2}.           \tag{6}
$$
Here $\sum_i i(M-i)$ gives the first two terms after normalization.
The other terms come from $\sum_j ((s+h j)(M-j)+b(M-j))$.

## 4. The past expansion at three

Put $x_\tau=a/d$ in lowest terms. For $|n|=O(N)$, forward iteration
from $\tau$ gives $v_3(W_n)\ge-v_3(d)-O(N)$ at $n\ge\tau$.
For earlier $n$ one may lose at most an additional $A b(\tau)$,
since the backward step at index $n$ multiplies a difference by
$Q^{-n}$, of nonnegative valuation when $n\le0$.

For $n=s+i+h j$ subtract the first $K$ past terms
$$
 \sum_{r=0}^{K-1} Q^{rn-b(r+1)}u_{n-r}
$$
from $C_j(i)$. This is a combination of the $G_r$. The remainder
is $Q^{Kn-b(K+1)}W_{n-K}$. Extract the column factor
$Q^{K(s+h j)-b(K+1)}$, leaving $Q^{K i}W_{n-K}$.

Let $E$ shift the argument of $W$ down by $h$. For $\ell\ge0$,
$$
 \prod_{r=0}^{\ell-1}(1-\lambda Q^{hr}E)W_a
 =
 Q^{\ell a-(h+1)b(\ell+1)}
 \prod_{r=1}^{\ell}(Q^{hr}-\lambda E)W_{a-\ell}.                 \tag{7}
$$
The first factor kills $u_a$. Each passage through $Q^{a-1}$
replaces $E$ by $Q^{-h}E$, proving the formula by induction.
In **decreasing** column order apply the left side to column $j$,
with
$$
              \ell_j=\max\left(0,\left\lfloor
                       \frac{h j-K}{h+1}\right\rfloor\right).
$$
This preserves the determinant since $\ell_j\le j$ and the leading
coefficient at $E^0$ is one. If $h j\ge K$ every argument on the
right of (7) is at least $s+i+h j-K-(h+1)\ell_j\ge\tau$.
Otherwise we use the earlier bound with the extra loss $A b(\tau)$.
The product in (7) costs at most $O(N)$ valuation per column since
$v_3(Q)>0$.

After including the extracted factors the coefficient of $A i$
in the valuation bound is $r$ in $G_r$ and $K+\ell_j$ in $C_j$.
These are nondecreasing. The minimizing assignment is therefore
$i=N-1-r$ for $G_r$ and $i=M-1-j$ for $C_j$. Write
$q(y)=\max(0,(h y-k)/(h+1))$. Summing the bound yields
$$
 \begin{split}
 v_3(H)&\ge A T N^3-M v_3(d)-O(N^2),\\
 T&=\int_0^k r(1-r)\,dr-\frac{z^2}{2}\min(m,k/h)\\
 &\quad +\int_0^m \left[
     k(z+m+(h-1)y)-\frac{k^2}2
      +q(y)(z+m-k+(h-1)y)-\frac{h+1}{2}q(y)^2\right]\,dy .
 \end{split}                                                     \tag{8}
$$
The integrals are the leading coefficients of sums over $r/N$ or $j/N$.
Rounding costs $O(N^2)$ since the summands are piecewise quadratic.

## 5. A polynomial divisor from both groups of columns

Define
$$
 E_h(y)=\max_{0\le a,c\le8,\ a,c\in\mathbb Z}
  \left[a+cm-y\left((h+1)b(a+1)+c(c+1)+ac\right)\right] .
$$
Treat $Q$ temporarily as an indeterminate. With all $u_i$ and $W_\tau$
held fixed we have the Laurent polynomial divisibility
$$
           \prod_{l\ge1}\Phi_l(Q^h)^{N E_h(l/N)}
                            \quad\mid\quad H .                  \tag{9}
$$
Here $\Phi_l$ is the $l$th cyclotomic polynomial and the exponents
are nonnegative integers vanishing for large $l$.

To prove this, take a root $\zeta$ for which $\zeta^h$ has order $l$.
Put $Q=\zeta\exp(t)$ in formal series. Work first with generic
$u_0,\ldots,u_{h-1},\lambda,W_\tau$ subject to
$u_{n+h}=\lambda u_n$. Introduce $\alpha^h=\lambda$. A particular
solution of (4) has the expansion
$$
        F_n=\alpha^n\sum_{p\ge0}t^p P_{p,n\bmod h l}(n),
                     \qquad \deg P_{p,r}\le p.                 \tag{10}
$$
Indeed, in order $p$ the operator on arrays of polynomials of degree
at most $p$ is
$P_r(n)-\alpha^{-1}\zeta^{r-1}P_{r-1}(n-1)$ with cyclic indices.
Its right hand side has the same degree bound by induction.
A kernel vector would, after $h l$ steps, equal its translate times
a root of unity divided by $\lambda^l$. This is impossible by
the leading coefficient for generic $\lambda$. The operator is
therefore invertible. Subtracting (10) from the actual solution
leaves a scalar formal series times $Q^{b(n)}$.

Write $A_q(v)=\sum_{j\ge1}(v-jq)_+$. Choosing $v$ distinct vectors
in a list with $q$ vectors of each degree $0,1,\ldots$ costs at least
$A_q(v)$ in total degree. Expand the determinant according to the
choice of $H_0$ homogeneous columns and $P_0=M-H_0$ particular
columns among the physical ones. Each such determinant has order
in $t$ at least
$$
            A_l(H_0)+A_{h l}(K+P_0)+A_l(P_0).                   \tag{11}
$$

Here are details of the three counts.

* In the homogeneous block use the factorization
  $Q^{b(s+i+h j)}=Q^{b(s+i)}Q^{s h j+b(h j)}Q^{h i j}$.
  After the common row factor and the individual column factors,
  expansion of $Q^{h i j}$ gives $l$ row vectors of each degree $a$,
  with entries $\zeta^{h i j} i^a$, at cost $t^a$.
  Repeated vectors give zero, proving the first count.
  The common factor need only be common to these columns.
* The $G$ block expands in row vectors
  $(\alpha^i i^a\mathbf1_{i\equiv r\bmod h l})_i$
  of cost $t^a$. In fact $u_{s+i-r'}$ is $\alpha^i$ times a periodic
  function of $i$ of period $h$, and $\zeta^{i r'}$ has period dividing
  $h l$.
* The particular block uses those same row vectors, paired with
  column vectors $(\alpha^{h j} j^b\mathbf1_{j\equiv r\bmod l})_j$.
  The cost of a pair is at least $t^{a+b}$ by the total degree
  in $i,j$ in (10). Consequently its row vectors must be distinct
  among themselves and from the ones used by $G$, while its column
  vectors must also be distinct. Formally, truncate at any order,
  factor the particular block as row vectors times a coefficient
  matrix times column vectors, and expand by Cauchy–Binet.
  The coefficient matrix has factors $t^a$ on the left and $t^b$
  on the right. This proves the remaining two counts.

In (11) keep the first $a+c$, $a$ and $c$ summands respectively,
dropping the positive parts in each retained summand. The result
is exactly
$$
             aN+cM-l\left((h+1)b(a+1)+c(c+1)+ac\right).
$$
Maximizing gives (9) at this root. The argument applies to all
simple roots of $\Phi_l(Q^h)$ and the root sets are disjoint in $l$.
After clearing monomials the identity specializes to our rational
data, including resonant $\lambda$, by monic polynomial division.
No division by a specialized resonance factor is used.

### Valuations away from six

At any prime other than two and three the Laurent coefficients in
each $C_j$ have denominators dividing $d$ times a number of log size
$O(N)$, and for $G_r$ one can omit $d$. This follows directly by
iteration of (4), since $B_n$ and $u_n$ use only fixed primes.
A common denominator away from six for the coefficients of $H$ thus
costs $M\log_2(d/3^{v_3(d)}2^{v_2(d)})+O(N^2)$.
Monic division by the polynomial in (9) preserves that allowance.
Each integer $2^{S h\varphi(l)}\Phi_l(Q^h)$ is prime to six and has
binary logarithm
$$
                   A\gamma h\varphi(l)+O(1).
$$
Here $\varphi$ is Euler's totient. The error is bounded by
$\sum_{j\ge1}|\log_2(1-Q^{-h j})|$ by the product formula for
$\Phi_l$. Thus
$$
 \sum_{p>3}v_p(H)\log_2 p
 \ \ge\ A\gamma N^3\frac{6h}{\pi^2}
        \int_0^\infty y E_h(y)\,dy
        -M\log_2(d/3^{v_3(d)}2^{v_2(d)})-o(N^3).                \tag{12}
$$
Only the elementary asymptotic $\sum_{l\le X}\varphi(l)
=3 X^2/\pi^2+O(X\log(2X))$ is needed here. It follows by counting
coprime pairs with Möbius inversion and $\sum n^{-2}=\pi^2/6$.
Partial summation applies to the compactly supported piecewise
linear $E_h$. The divisor contribution does not require different
cyclotomic values to be coprime.

## 6. Real size and the margin

For $\tau\le n\le L$, (4) gives
$$
        |W_n|\le\max(1,|x_\tau|)\,Q^{b(n)-b(\tau)}2^{O(N)} .
$$
In the determinant, the leading real exponents are $i r$ on the
geometric columns and $b(s+i+h j)$ on the physical columns before
deducting $b(\tau)$. The largest sum pairs rows in increasing
order within each group. In fact the physical columns take the last
$M$ rows. To check this, sort within each group and move any adjacent
physical column followed by a geometric one into the other order,
viewing the assignment in row order. If the physical column has
index $j$ and the geometric one index $r$, the first row index is
$i=j+r$. The change is $s+i+h j-r=s+(h+1)j\ge0$.
Hence
$$
 \begin{split}
  \log_2|H|&\le M(\log_2\max(1,|x_\tau|)-\rho b(\tau))
                  +\rho R N^3+O(N^2),\\
  R&=\frac{k^3}{3}+\frac12\int_0^m(z+k+(h+1)y)^2\,dy.
 \end{split}                                                    \tag{13}
$$

The binary log of the absolute value of a nonzero rational is the
sum of its prime valuations weighted by $\log_2 p$. Combining
(6), (8), (12) and (13) gives
$$
 \begin{split}
 M(\mathcal H(x_\tau)-\rho b(\tau))&\ge S N^3(\delta-o(1)),\\
 \delta&=P+\beta\left(T+\frac{6h}{\pi^2}
       \int_0^\infty y E_h(y)\,dy\right)-(\beta-1)R .
 \end{split}                                                    \tag{14}
$$
For each $1\le h\le7$ we have $\delta>1/1250$.
[The rational replay](check_ramp.py) evaluates the affine function
in $\beta$ at $1$ and $317/200$, replacing $\pi^2$ in the positive
term by $9.88$. These bounds follow from $3^{200}<2^{317}$ and
$\pi<22/7$. It integrates each line on exactly the interval where
it dominates the other lines. At period seven the lower bound exceeds
$1033/10^6$. Since $m z^2\le1/8$, (14) implies (3).

Run `python -X utf8 -B research/escape-dec29/check_ramp.py`.
In addition to the margin calculation the script checks the exact
valuation at two, the column subtraction and (7) on finite inverse
launches for all 254 binary blocks of lengths one through seven. Those launches need not be positive ordinary
integers. The script does not certify the full asymptotic argument.

## Boundary

The proof uses the period in (5) to identify repeated columns, in
(7) to eliminate the forcing and in (10) to count available modes.
None of those steps currently supplies a bound uniform in an
arbitrary string of bits. The displayed coefficients do not even
give a positive margin at period eight with the period-seven
parameters. A further idea is needed to exclude that case by this
method, let alone to control arbitrary escapes.

[lead]: https://github.com/plasma-ai/collatz/blob/main/wiki/research/kills_and_linear_floor/open_leads.md
[weaver]: https://rstation.ai/problems/collatz/papers/70
[ramps]: https://github.com/GettysburgResearch/collatz/blob/763d7fd01069a6082412ce80e5a4668b37c2d387/research/transfer-20261222/constraints/RAMPS.md
[cyclo]: https://github.com/GettysburgResearch/collatz/blob/763d7fd01069a6082412ce80e5a4668b37c2d387/research/transfer-20261222/constraints/CYCLOTOMIC.md
