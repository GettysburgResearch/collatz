# Lower tails inside every unit cylinder

**PROPOSED written theorem, source-qualified.** This concerns the
geometric-gap trit law and the fixed-count inverse rows, including
the tilt $p=1/3$ in [ATOMS](../global/ATOMS.md). Two ingredients
are used from earlier work. Fair strict rows give legal choices
from every supplied unit. A tilted density estimate in Haar
norm controls the effect of trits far out in the result.

## 1. Statements

Use additive Haar probability $m$ on $\mathbb Z_3$ and
$U=\mathbb Z_3^\times$. A legal inverse word from $y$ follows
$z\mapsto 2z$ at bit zero and $z\mapsto (2z-1)/3$ at bit one.
Kill any word on which the latter division leaves $\mathbb Z_3$.
With $G_i$ independent geometric gaps on $\{1,2,\ldots\}$,
$\Pr(G_i=g)=p(1-p)^{g-1}$, set
$$
 Y_p=\sum_{i\ge1}3^{i-1}2^{-\sum_{j\le i}G_j},\quad
 W_{p,k}(y)=3^k\Pr\{Y_p\equiv y\bmod3^k\},\qquad
 D_p(y)=\lim_{k\to\infty}W_{p,k}(y).
$$
Use the almost everywhere version of the limit. Write
$R_{n,k}(y)$ for $3^k$ times the proportion of legal words among
length $n$ binary words with $k$ ones, and $C_{n,k}$ for the same
quantity with the final bit required to be one in both counts.
These tests allow all terminal trits.

Take a compact interval $I$ inside
$$
 0<p<1,\qquad -p\log p-(1-p)\log(1-p)>p\log3.
$$
There is a constant $B=B(I)$ with the following property.
Fix **arbitrary first $h$ trits of a unit**, then draw the higher
trits from Haar. With conditional probability
$1-O_{I,A}(h^{-A})$ for every $A>0$, simultaneously
$$
\begin{aligned}
 D_p(y),\ W_{p,j}(y)&\ge e^{-Bh}
                &&(p\in I,\ j\ge1),\\
 R_{n,k}(y),\ C_{n,k}(y)&\ge e^{-Bh}
                &&(n\ge Bh,\ k/n\in I).
\end{aligned}                                                     \tag{1}
$$
In particular the negative logarithm of the infimum over all
tilts and depths in the first line has **all finite moments**
on the units. The conditional estimate at depth $h$ is uniform
even when the cylinder is chosen adversarially.

There is also a finite, deterministic statement. Starting at
**any given unit**, one may use $O(h)$ legal bits, with a fixed
number of bits and ones independent of the unit, to reach a
unit $z$ satisfying
$$
              W_{p,j}(z)\ge c_I>0\qquad (1\le j\le c h).          \tag{2}
$$
Here the steering can depend on $p\in I$. One choice works on a
whole neighborhood of that tilt. The random choices in the
construction succeed with probability bounded below.

The cost $O(h)$ in (2) is substantial. In particular (1) on
the cylinders of $-2$ permits the individual trit integer $-2$
to be exceptional at every depth. Whether the critical series
in ATOMS diverges remains open here.

## 2. Fair words for a supplied unit

For all sufficiently large $s$ there is a kernel $P_s$ from
units to units choosing uniformly among a family of legal
words of $2s$ bits and $s$ ones. The list depends only on $s+1$
input trits. Its size is at least
$$
                         c(4/3)^s/\sqrt s .                      \tag{3}
$$
All words retained have bounded real intercept. In detail, put
$\beta_w=\sum_{i=1}^s 3^{i-1}2^{-t_i}$ where $t_i$ are the one
positions. For the output $z$ one has
$$
               3^s z=2^{2s} y-d_w,\qquad d_w=2^{2s}\beta_w,
 \qquad       0\le d_w\le C\,2^{2s}.                             \tag{4}
$$

Here is the deduction from [PR 231, TERNARY_TRACE §1][T].
Use strict words, with $22t-35j>0$ on each nonempty prefix
of $t$ bits and $j$ ones. Their intercepts are bounded as in
that source. Its scalar strict count $U_y(t,j)$ weights each
word by $3^j2^{-t}$. With $K(t,j)=2^{-t}\binom tj$, the cited
estimate gives $U_y=K*J_y$, with $\sum_{t,j}J_y(t,j)=\Lambda(y)
\gg1$ on $U$ and $\sum_{t,j}(1+t)^A|J_y(t,j)|\ll_A1$.
Hence for fixed integers $b,d$ one has uniformly on units
$$
 U_y(2s+b,s+d)=K(2s,s)\big(\Lambda(y)+o(1)\big).
$$
Indeed for shifts of bounded size the ratio of the binomial
kernels tends to one. For time shifts up to $s$ it is bounded
by the central binomial estimate, and larger shifts contribute
$o(1)$ to the quotient by the summability with weights.
The mass of strict legal words of length $2s+1$ and grade $s+1$
ending in one is exactly
$U_y(2s+1,s+1)-\tfrac12 U_y(2s,s+1)$.
Delete their final one to form the list. The resulting word ends
at $z\equiv2\bmod3$, since one more odd inversion was possible.
The displayed asymptotic gives (3).

Write $L_r(\nu)=3^r\max_a\nu(a+3^r\mathbb Z_3)$ for the largest
density of a probability at trit depth $r$. Two bounds are useful
for arbitrary input laws on units, including point masses.
Fix $0<\alpha<\log_3(4/3)$. Then
$$
 \begin{aligned}
 L_r(\nu P_s)&\le C\sqrt s                    &&(1\le r\le\alpha s),\\
 L_r(\nu P_s)&\le C L_{r+s}(\nu)               &&(r\ge1).
 \end{aligned}                                                      \tag{5}
$$
For the first bound, at fixed input and prescribed output mod
$3^r$, (4) puts $d_w$ in a single class mod $3^{s+r}$. These
integers are distinct since their lowest binary exponent
identifies $t_s$, and after subtraction one repeats. The bounded
range in (4) gives at most $1+C(4/3)^s3^{-r}$ choices. Divide
by (3). For the second bound, each of the at most
$\binom{2s}s$ possible words puts its input in a single class mod
$3^{s+r}$. Multiply that mass by the reciprocal in (3), then
sum over the words. The factors $\sqrt s$ cancel.

## 3. Simultaneous control of all resolutions

Choose an integer $b$ with $1/(b-1)<\alpha/2$, and a sufficiently
large fixed $s_0$. Starting with $h\ge s_0$, apply (5) successively
with $s_i=\lfloor h/b^i\rfloor$ for $i=0,\ldots,l$, stopping
before the first $s_i<s_0$. The total grade
$Q=\sum s_i$ is at most $b h/(b-1)$. Let $\nu_y$ be the resulting
law of the terminal trit integer at fixed starting unit $y$.
For constants $c,C,D>0$ one has
$$
                 L_r(\nu_y)\le C(1+r)^D
                                \qquad(1\le r\le ch).             \tag{6}
$$
Indeed take $c=\alpha/2$ and let $i$ be the last index
with $r\le c s_i$. Later blocks consume at most
$s_i/(b-1)$ trits. Use the first bound in (5) for block $i$
at $r+\sum_{j>i}s_j$ and the second for each later block.
Since $s_i=O(1+r)$ and $l-i=O(\log(2+r))$, this proves (6).

Steer now to any chosen unit cylinder $E$ of depth $d\ge1$
using two additional gaps and some fixed total $T>2\cdot3^{d+1}$.
As in [PR 230, SUPPLIED §3][S], the two gaps $T-f,f$ take $z$
to $v$ where
$$
                    9v=2^T z-3-2^f.
$$
For desired residue $v=e\bmod3^d$, the required $2^f$ modulo
$3^{d+2}$ is a unit. Take $1\le f\le2\cdot3^{d+1}$ representing
it, using that $2$ generates the units by $v_3(4^{3^i}-1)=i+1$.
Both divisions are legal and the intermediate state is a unit.
This rule uses only $d+2$ trits of $z$. Write $\sigma_y$ for
the resulting law on $E$. For $d\le r\le ch-2$,
$$
 \sigma_y(a+3^r\mathbb Z_3)
       \ \le\ C(1+r)^D\,m(a+3^r\mathbb Z_3\mid E).               \tag{7}
$$
Indeed for each $f$ only one class mod $3^{r+2}$ can contribute.
The $O(3^d)$ choices cancel the normalization of $m(\cdot\mid E)$.
In particular the constants in (7) are **independent of $d$**.

There is one more fact when $y$ is Haar in an arbitrary unit
cylinder of depth $h$. The mixed law of $v$ is *exactly*
$m(\cdot\mid E)$. The choices depend on the first
$Q+2+d\ge h$ trits of $y$ and independent coins. Once these are
fixed, (4) and the two-gap identity carry the unseen tail by a
translation and a ternary unit multiplication onto the full
tail beyond $d$.


## 4. A common good cylinder

Use a compact interval $J$ in the same entropy range with
$I$ in its interior. Let $E_r$ denote projection to the first
$r$ trits by Haar averaging and $\Delta_r=E_r-E_{r-1}$.
Consider the whole collection $\mathcal G$ of $D_p$ for $p\in J$
and of rows $R_{n,k},C_{n,k}$ for $k/n\in J$. We use
$$
 M_r=\sup_{g\in\mathcal G}|\Delta_r g|,
          \qquad \|M_r\|_{L^1(m)}\ll_{J,A}(1+r)^{-A}
                           \quad\text{for every }A>0.             \tag{8}
$$
Here are the details from [PR 237, TILTED (2)][L] and
[BRIDGE (1)][B]. One common $v>1$ close enough to one satisfies
$(1-p)^v+3^{v-1}p^v<1$ throughout a slight enlargement of $J$.
For each fixed $j$ the rapid estimate in TILTED applies to
$\Delta_r\partial_p^j D_p$. Its $L^1$ estimate remains rapid
with the supremum over $p$ inside the norm, by adding the
estimate for the next derivative integrated over the interval.
This uses only derivatives of finite-cylinder averages.
For rows only $n\ge r$ can contribute. Use the full expansion
to fixed order $a$, with uniformly bounded coefficients and
$L^1$ remainder $O_a(n^{-a-1})$. For the composition row the
parameter $(k-1)/(n-1)$ lies in the enlargement for large $n$.
The sum of remainder bounds over both rows for all $n\ge r$
and all $k$ is $O_a(r^{1-a})$. Taking $a$ large gives (8).
In particular the trit limits for the $D_p$ may be taken
simultaneously almost everywhere, by absolute convergence
uniform in $p$.

Fix $p_0\in I$. For all sufficiently large $d$, the unit
cylinders $E$ of depth $d$ on which $E_d D_{p_0}\ge1/2$
have total Haar mass bounded below. Indeed these projections
have integral one, vanish off the units, and have bounded
$L^v$ norms. By (8), among such cylinders one can choose
$E$ with
$$
        \sum_{r>d} C(1+r)^D\int M_r\,dm(\cdot\mid E)
                        \le 1/100,                               \tag{9}
$$
where $C,D$ are those of (7). By continuity and BRIDGE at
order zero, there is a neighborhood $V$ of $p_0$ in $J$ and a
fixed $n_0$ such that $E_d g\ge 1/3$ throughout $E$ for every
$g=D_p$ with $p\in V$ and every row with $n\ge n_0,\ k/n\in V$.
For the rows, convergence in $L^1$ suffices on this one fixed
cylinder. The adjustment to $(k-1)/(n-1)$ is absorbed by
shrinking $V$.

For fixed arbitrary $y$, (7) and (9) imply
$$
        \mathbb E_{\sigma_y}\sum_{d<r\le ch-2} M_r\le 1/100 .
$$
Thus with probability at least $1/2$ the sum is at most $1/12$.
Every $W_{p,j}(v)$ for $p\in V$ and $d\le j\le ch-2$ is then
at least $1/4$. For $1\le j<d$ use the cylinder inclusion
$W_{p,j}(v)\ge 3^{j-d}W_{p,d}(v)$. A finite subcover of $I$
gives (2) after reducing $c$ and using one common sufficiently
large $T$.

Now draw $y$ in an arbitrary unit cylinder of depth $h$. By
the last fact in §3 and (8),
$$
          \mathbb E_y\mathbb E_{\sigma_y}\sum_{r>ch-2}M_r
                                     \ll_{E,A} h^{-A}.           \tag{10}
$$
Outside an exceptional set of conditional probability
$O_{E,A}(h^{-A})$, the inner expectation is at most $1/100$.
Combining both sums gives a terminal $v$ with **every** test
in this neighborhood and size range at least $1/4$, including
all projections of depths at least $d$. We may use actual
limits here since the exceptional null set for convergence
has zero mixed probability. Use finitely many of these
neighborhoods whose smaller interiors still cover $I$,
intersecting the resulting events for $y$.

## 5. Returning to the input

The prescribed prefix has $t=2Q+T$ bits, $q=Q+2$ ones, and
ends in one. For $j\ge q+d$,
$$
       W_{p,j}(y)\ \ge\ (3p)^q(1-p)^{t-q} W_{p,j-q}(v).
$$
This is just its contribution in the gap law. The coefficient
is at least $e^{-C_I h}$. The corresponding estimate holds
for $D_p$ by taking limits. For $j<q+d$, one may use repeated
gaps at most six that retain units, available by the cycle of
powers of two modulo nine. Each carries weight uniformly
bounded away from zero.

For $n\ge Bh$ with $B$ sufficiently large, the ratio
$(k-q)/(n-t)$ lies in the same neighborhood $V$ chosen for $k/n$
using the smaller interior. Also $n-t\ge n_0$. The contribution
of the prefix to $R_{n,k}(y)$ equals
$$
               3^q\frac{\binom{n-t}{k-q}}{\binom nk}
                              R_{n-t,k-q}(v).
$$
For $C$ replace $n,k$ in the binomial quotient by $n-1,k-1$
and use $C_{n-t,k-q}(v)$. Each quotient is the probability
of a specified prefix under sampling without replacement,
at least $\delta^t$ for fixed $\delta>0$ since the remaining
fractions stay away from zero and one. Taking $B$ larger
if necessary proves (1). Small $h$ are covered by adjusting
the constants in the exceptional probability.

The missing step for full uniformity is a replacement for
(10) at a single prescribed input. The fair words in §3
give (7) through linear precision. At greater precision we used
exactly the fresh Haar tail of the supplied cylinder.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[L]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
[B]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/BRIDGE.md
