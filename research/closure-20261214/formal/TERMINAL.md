# Testing the terminal trits of an inverse path

**PROPOSED theorem, conditional on [MARKOV](MARKOV.md).**
The initial object is a weighted inverse row at a prescribed
ternary address. Instead of its total mass, test the actual
terminal trits by an arbitrary function on a growing number
of digits. For zero-mean tests we obtain rapid decay in
$L^v$ of the starting address, with the same bound for
**every** test of unit $L^1$ norm at the indicated precision.
In fact there is a pointwise bound for the whole terminal
distribution in starting Haar norm. This includes individual
terminal trit cylinders of depth $n^{1-\delta}$.

## 1. Rows and claims

Use additive Haar probability $m$ on $\mathbb Z_3$,
$\chi_\xi(z)=e^{2\pi i \xi z}$ for ternary characters
$\xi\in\mathbb Z[1/3]/\mathbb Z$, and
$\Xi_l=\{\xi\ne0:3^l\xi=0\}$. Read inverse bits by
$z\mapsto2z$ and $z\mapsto(2z-1)/3$, killing a path if a
division leaves $\mathbb Z_3$. **All** terminal trits are
allowed. A word $w$ of $t$ bits and grade $n$ ones has
$$
    F_w(z)=(d_w+3^n z)/2^t,\qquad
    d_w=\sum_{j=1}^n3^{j-1}2^{t-t_j},
$$
where $t_j$ are its one positions. Put
$$
        A_w f(y)=3^n 1_{\{y\in F_w(\mathbb Z_3)\}} f(F_w^{-1}y).
$$
This is the density transform for $F_w$. The formula uses the
indicator before evaluating the inverse. Let $A$ denote
$\mathbb E A_w$ in any of these models, for a fixed $1<v\le2$.

* **Fixed count.** Uniform words with the stated $t,n$,
  either unrestricted or ending with one. Assume $p=n/t$
  belongs to a compact subinterval of $0<p<1$
  satisfying $(1-p)^v+3^{v-1}p^v<1$.
* **Geometric gaps.** Stop at the $n$-th one of iid
  Bernoulli-$p$ bits, with the same strict condition.
* **Finite memory.** Take $n$ gaps as in [MEMORY](MEMORY.md)
  with $\rho(A_v)<1$ there, from any given history.

For any fixed $0<\delta<1$, $l\le n^{1-\delta}$ and
every $B>0$,
$$
 \boxed{\quad
         \|Af-(A1)\textstyle\int f\,dm\|_v
                   \ll_{\delta,B} (1+n)^{-B}\|f\|_1
             \qquad (f\ \text{on the first }l\text{ trits}).\quad}   \tag{1}
$$
More strongly, for every fixed $d\ge1$ we have
$$
       \sum_{\xi\in\Xi_l}\|A\chi_\xi\|_v^d
                              \ll_{\delta,B}(1+n)^{-B}.          \tag{2}
$$
There is also a linear range. For any fixed
$$
             c< (\mathbb E G)\log_3 2-1,
$$
the left side of (2) is polynomially bounded for $l\le cn$,
taking $d$ sufficiently large depending on $c$ and the
source. Here $\mathbb E G$ is the stationary mean gap,
using $1/p$ in the first two models. In the fixed-count
model the inequality needs a fixed positive margin.
For sufficiently small fixed $c>0$ one may take $d=1$
in the linear range too.

**Full terminal distribution.** Use $A(y,z)=A1_{z+3^l\mathbb Z_3}(y)$.
Fourier inversion and (2) at $d=1$ give
$$
     \boxed{\quad
     \left\|\max_{z\bmod3^l}
       \left|3^l A(y,z)-A1(y)\right|\right\|_{L^v_y(m)}
                  \ll_{\delta,B} (1+n)^{-B}.\quad}                 \tag{2a}
$$
This also holds for small fixed linear depth with a polynomial
upper bound. Applying (2a) to the individual terms of a test
gives (1). For the fixed-count and geometric models $v=2$ is
available for $0<p<1/2$, and every $1<v<2$ at $p=1/2$.

The fixed-count row $A1$ is exactly $R_{t,n}$ or $C_{t,n}$
of [LOWER](LOWER.md). For example one may combine (1)
with [PR 237, BRIDGE][B] to give its full expansion times
$\int f\,dm$ for these tests. In the other two models
$A1=W_n$, the $n$-trit cylinder density of the corresponding
series. It can be replaced in (1) by the limiting density
by [TILTED][T] or MEMORY. The claims are bounds in
**starting Haar norm**. They allow exceptional individual
addresses.

## 2. The fixed-length Fourier calculation

First suppose the physical length $t$ and grade $n$ are fixed.
A direct change of variables gives
$$
       \widehat{A_w\chi_\xi}(\eta)
          =\exp(-2\pi i\,\eta\,2^{-t}d_w)
                      \,\mathbf1_{\{3^n 2^{-t}\eta=\xi\}}.       \tag{3}
$$
Powers of two in character indices are ternary units.
The supports for different $\xi$ are disjoint even after
averaging over words of these counts. In particular
$$
     \|Af\|_2^2=\sum_\xi|\widehat f(\xi)|^2\|A\chi_\xi\|_2^2,
       \qquad \|A\|_{2\to2}\le\|A1\|_2 ,                         \tag{4}
$$
using positivity for the inequality. The same formula holds
for subprobability weights.

Now use a string of $m_0$ full clocks of $L$ bits as in
MARKOV. Given the clocks use their independent digit choices
and the additional independent swaps. For an input character
$\xi\ne0$, the squared $L^2$ norm of the conditional average
output is precisely
$$
                         Z_{m_0}(2^{-L}\xi)                       \tag{5}
$$
on the reversed clock string. Indeed each clock of grade $r$
takes a character index $\xi_0$ to those $\xi_1$ with
$3^r\xi_1=2^L\xi_0$. In the phase coordinates
$x_i=2^{-L}\xi_i$, the squared multiplier is the clock
mask at $x_1$. The terminal character determines all earlier
indices, so Parseval sums the products without cross terms.

Suppose the clock condition MARKOV (2) holds at $q=v/(v-1)$.
The conditional transform of a character has $L^1$ norm at
most one by positivity. Thus by interpolation and the
triangle inequality, the $L^v$ norm after further averaging
is at most the mean of the $1/q$ power of (5). This
bound also works on restricting to **any event of clock
strings**, keeping its probability in the weights. The
reversed chain satisfies the same conditions. Thus we have
the individual-frequency bound from MARKOV (3) through
$m_0^{1-\delta'}$ trits, for fixed $\delta'>0$, as well as
the sums of MARKOV (5) and §6, including first powers. We will use $\delta'<\delta$.
At linear depth the allowed bound on $l\log3$ is any fixed
fraction below $m_0\bar b$, the mean total log expansion.

A bounded extra **outer** bit string only costs a constant in
$L^v$ by its bounded grade. A bounded extra **inner** string
first replaces $\chi_\xi$ by the sum in (3) of boundedly many
characters of order at most $3^{l+O(1)}$. Distinct $\xi$ give
disjoint sets. Thus the summed estimate still holds, by
the triangle inequality and increasing the tested depth by
a constant. These observations apply equally to fixed strings
selected by conditioning and then summed with their weights.

## 3. Applying the clock estimates

For fixed counts generate iid Bernoulli-$p$ bits before
conditioning. The clock partition of [TILTED §2][T] has
MARKOV (2) at $q=v/(v-1)$ since
$(1-p)^v+3^{v-1}p^v<1$. Use an inner remainder of one to $L$ bits
so the optional last-one constraint is fixed there. Given
this remainder, the grade constraint is a clock event.
Normalize by its original total event probability, including
the last-one condition when present. This costs $O(\sqrt t)$
by Stirling. The number of full clocks is $t/L+O(1)$ and
the mean total log expansion is
$t\log2-n\log3+O(1)$. Equations (3)–(5) prove (1) and
(2), absorbing the polynomial loss. The linear range follows
in the same way.

For clarity the constants here are uniform over compact
parameter intervals. Use one sufficiently large $L$ as in
TILTED (4). The iid clock alphabet, digit lists, masks and
lift equation are fixed. The clock atom bound, drift
concentration and spectral margin are uniform. For the
strict-loss argument in MARKOV use a convergent subsequence
of parameters in any putative failure. The finite-past
divergences pass to the limiting law since all symbol
probabilities stay positive. The transition costs of finite
types likewise pass to that law, and the component
strictness uses its strict spectral margin. Thus the
argument by contradiction and the summation bounds hold
uniformly, as in the parameter argument of TILTED §2.

For geometric gaps sum over total physical length $t\ge n$.
When $n/t$ is close enough to $p$, the fixed-count calculation
with last bit one applies uniformly, including the strict
margin for a chosen linear depth. Use the triangle inequality
also in $\ell^d$ of the norm list indexed by $\xi$.
For the other lengths compare the path weights
$p^n(1-p)^{t-n}$ to those at one of two nearby parameters
$p_-<p<p_+$ in the same strict range. Use $p_-$ for $n/t$ too small and $p_+$
for $n/t$ too large. The ratio is at most $e^{-c_0t}$
by choosing the comparison parameters close enough to $p$,
as follows by differentiating the log likelihood per bit.
At either comparison parameter the mass row for this one
length is dominated by $W_n$, bounded in $L^v$ by TILTED.
Thus positivity bounds the omitted single-character norms by
$O(e^{-c_0t})$. On $\Xi_l$ the extra factor $3^{l/d}$
in the $\ell^d$ norm is harmless for sublinear $l$, and
for linear $l$ by increasing $d$ or reducing $c$.

For finite memory, use the bit chain and the $L$-clocks
in MEMORY §3. At fixed total $t$ leave the outermost
$t\bmod L$ bits separate. Conditional on them the remaining
clock chain has law dominated by a constant times the
stationary one. Requiring grade $n$ and a final renewal
is a clock event since the exit age is recorded. This
gives the estimates of §2 with the original path probabilities
at this total, without dividing by the probability of the
event. Sum over $n\le t\le Kn$. For $l\le n^{1-\delta}$
there is only a polynomial loss. For linear $l$ the mean
expansion of the reference chain on this length is
$t(\log2-\log3/\mathbb E G)+O(1)$, sufficient when $t/n$
is near $\mathbb E G$.

Here are details to bound the remaining lengths in the
finite-memory case. Tilt each row by replacing $p_{s,g}$ by
$$
        p_{s,g}^{(u)}
          =\frac{p_{s,g}e^{u g}h_u(\sigma(s,g))}
                         {\lambda(u) h_u(s)}
$$
where $\lambda(u),h_u$ are the positive Perron eigenvalue
and right eigenvector of the matrix with entries
$\sum_{g:\sigma(s,g)=s'} p_{s,g}e^{u g}$.
For small $u$ these positive probabilities still satisfy
the strict spectral condition by continuity.
Since $(\log\lambda)'(0)=\mathbb E G$, the likelihood
ratio of the original law to the tilted one is
$O(\lambda(u)^n e^{-ut})$, exponentially small for
$t/n$ separated from the mean and $u$ of the corresponding
sign sufficiently small. Apply positivity and the uniform-in-$n$
$L^v$ bound for the two comparison laws from MEMORY, then
choose $d$ and $c$ as in the geometric case. This completes (1)–(2).


## 4. Keeping arbitrarily supplied initial trits

For geometric or finite-memory gaps one may prescribe
**any** $j$ trits first and retain (1)–(2a) at total grade
$j+n$, using the same $n$ in their right sides. More
precisely, condition Haar on a particular $j$-trit cell,
form the operator of grade $j+n$, and divide it by the
mass $W_j$ on that cell. Assume $W_j>0$ and take the
$L^v$ norms in (1)–(2a) over this conditional Haar law.

Indeed the legal prefixes of $j$ gaps are fixed throughout
the cell, with constant weights summing to $W_j$. For each
prefix the new trit state is Haar on the full trit space
when the unseen input tail is Haar. The remaining gap law
starts in a specified history. The normalized output is
therefore a convex mixture of terms each satisfying the
same $L^v$ estimate. For (2) use the triangle inequality
in the sequence norm as well. The same argument gives
the linear-depth polynomial estimate.

There is also a version in which the prefix chooses an
arbitrary terminal test for the remaining $n$ steps.
Given the cell and the prefix, let this test have mean zero
and norm at most one, using $l\le n^{1-\delta}$ trits.
The conditional $L^v$ bound still holds, since it did
not require the same test for all terms.

## 5. Additive smoothing to larger linear depths

At $y$ let $\nu_y$ be the unnormalized measure on terminal
trits at depth $l$ obtained from the weighted inverse row,
so $\nu_y(f)=Af(y)$. Draw $d$ independent starting addresses
$Y_i$ from Haar, where $d$ is a sufficiently large integer.
One can also use the conditional cells and normalized operators
of §4 independently, with arbitrary prescribed prefixes. Put
$\Lambda=\nu_{Y_1}*\cdots*\nu_{Y_d}$ on $\mathbb Z/3^l\mathbb Z$,
allowing also any prescribed unit dilations of the factors.
Then at $l\le n^{1-\delta}$,
$$
  \boxed{\quad
   \mathbb E\max_{z\bmod 3^l}
      \left|3^l\Lambda(\{z\})-\prod_{i=1}^d \nu_{Y_i}(1)\right|
                         \ll_{\delta,B} (1+n)^{-B}.\quad}         \tag{6}
$$
For the linear range of §1 the left side is polynomially
bounded. Indeed Fourier inversion bounds the expected maximum
by the sum over nonzero characters of the product of the
mean absolute coefficients. Bound each by its $L^v$ norm,
and apply Hölder over characters and (2). Unit dilations
permute the character lists. This use of independence
does not give the same estimate when all launches coincide.

## 6. A chain with exactly uniform row mass

A particularly direct case is the inverse chain $P$ on
$U=\mathbb Z_3^\times$ choosing uniformly between the two
legal **unit-preserving** gaps through six. Use probability
Haar $m_U$ on $U$. The iid uniform law on the six gaps has
second-moment eigenvalue $1/2$. Its inverse operator on
tests extended by zero off the units is exactly $P^n$ when
restricted to $U$, since any intermediate state allowing
another division is a unit. Thus for any $m_U$-centered
test $f$ of depth $l\le n^{1-\delta}$,
$$
           \|P^n f\|_{L^2(m_U)}
                     \ll_{\delta,B}(1+n)^{-B}\|f\|_{L^2(m_U)}.   \tag{7}
$$
Both sides have the same change of measure factor.
The normalized terminal probabilities themselves approach
uniform over all unit residues of depth $l$ at this rate.
Indeed apply (2a) to the six-gap law, restrict $z$ to units,
and change from the full mass $3/2$ on input units to the
unit row mass one. Explicitly the controlled maximum becomes
$$
 \max_{z\in U\bmod3^l}
 \big|2\cdot3^{l-1}P^n(y,z+3^l\mathbb Z_3)-1\big|.
$$
This and (7) also hold after $j+n$ steps in any specified unit
cylinder of depth $j$ for the starting norm. Indeed
$|P^{j+n}f|^2\le P^j |P^n f|^2$ and the reverse Haar kernel
of $P$ resets any $j$-trit test in $j$ steps, as in
[MEMORY §6](MEMORY.md). This is a fixed-time result.
The actual starting address still has an unseen Haar tail.

### Lower tails for finite-memory laws

Take $K\ge6$, all gap probabilities strictly positive and
$h>\log3$ in MEMORY, allowing a second-moment eigenvalue
above one. Then for all histories $s$ the density $D_s$
has negative logarithm with **all finite moments on units**.
More precisely there is $C>0$ such that on every prescribed
unit cell of depth $j$,
$$
       m_U\{D_s<e^{-Cj}\mid \text{cell}\}\ll_B (1+j)^{-B}
                                            \qquad(B>0).         \tag{8}
$$
To see this, use (7) first for the projection of a fixed
$D_{s_0}$ to $\lfloor\sqrt j\rfloor$ digits, subtracting
its unit mean $3/2$. If its available norm is $L^v$ with
$1<v<2$, truncate that projection at $(1+j)^R$ with $R$
large depending on the desired power, and center again.
The truncation error in $L^1$ is $O((1+j)^{-R(v-1)})$.
The projection error is rapidly small by MEMORY (1).
The conditional operator $P^{2j}$ has norm at most one
from $L^1(m_U)$ to $L^1$ of any depth-$j$ unit cell, by
the same adjoint reset. Thus $P^{2j}D_{s_0}$ is within a
rapidly small $L^1$ error of $3/2$ there.

Iterate the first-gap density identity, keeping only gaps
through six and unit ends. All history densities are bounded
below by a common positive multiple of $D_{s_0}$ almost
everywhere by MEMORY §6. With $p_*=\min_{s,g}p_{s,g}>0$
we therefore have
$$
                 D_s\ge c(6p_*)^{2j}P^{2j}D_{s_0}
$$
almost everywhere. This proves (8). The argument permits
exceptional individual trit points, as in [LOWER](LOWER.md).

[B]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/BRIDGE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
