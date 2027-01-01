# A multiscale bound from polynomials in actual columns

**Explore · PROPOSED written proof.** Ordinary Collatz is open. This
note estimates the cost of describing the parities of a hypothetical
counterexample in short periodic pieces.

The input to the arithmetic argument is [PR 268, General §§2–3][general],
including [Elimination][elim], at the head pinned below. We give a
different auxiliary polynomial and a new transfer of the nonvanishing
test. They give $O_\delta(d^8\log d)$ in place of that source's proposed
$O_\delta(d^9)$ exceptional scales. We do not need its exterior-space
variance estimates. We use [Evertse–Ferretti, Proposition 12.1][ef].
The orbit deduction uses [PR 268, Pieces][pieces] and [Orbits][orbits]
at the same pin. Logs are binary.

The [reciprocity guide][guide] for OpenAI's arithmetic tensor curve
explains [VII, Theorem 2.1][vii] through operations on separate
arguments of an alternating tensor. This suggests keeping the
**individual columns** even after passing to a determinant. Here it
lets us test one column on a large-height hyperplane and move it by
the others, reducing an exponential number of exterior coordinates to
a matrix of at most $d^2$ entries. The arithmetic proof requires no
conjecture or theorem from that series.

## 1. Results

Fix $0<\delta<1$. For sufficiently large $d$, outside a set of
$O_\delta(d^8\log d)$ powers of two $M\ge1$, the following holds for
**all** the indicated data at once. Suppose $2\le l\le d$,
$$
 x_i=U_i z_i,\quad U_i=2^{t_i}3^{b_i},\quad
 t_i,b_i\in\mathbb Z_{\ge0},\quad z_i\in\mathbb Z\setminus\{0\},
 \qquad \max_i|x_i|\le 2^M.
$$
If $\sum x_i=0$ with no nonempty proper vanishing subsum, then
for any distinct $a,j$,
$$
          \frac{|x_a|}{\gcd(U_a,U_j)}
                   <2^{\delta M}\prod_i |z_i|.                    \tag{1}
$$

On the ordinary positive shortcut $T(2s)=s$, $T(2s+1)=3s+2$,
write $b_i=T^ix\bmod 2$. For any fixed escape to infinity, any fixed
$0<\sigma<1$ and sufficiently large $F$ depending on the launch and
$\sigma$, a partition of $b_0\ldots b_{F-1}$ into words of periods
at most $F^{1-\sigma}$ requires
$$
    \gg \frac{(\sigma\log F)^{9/8}}{(\log\log F)^{1/8}}            \tag{2}
$$
internal cuts, allowing a different period and word on every piece.
The same bound holds for the number of disagreements at any one shift
$p\le F^{1-\sigma}$. On primitive cycles of least shortcut period $P$
the cyclic disagreement bound holds with $P$ in place of $F$. In
particular this bounds the number of local minima from below up to
a constant factor. A period is an integer in $[1,\text{length}]$
giving equality at all pairs of positions at that distance.

## 2. Retaining the columns

Assume a violation of (1) at $M\ge2^{d^2}$. We specify the input
from [General §§2–3][general] because it matters which heights are
large. Set
$$
     \eta=\frac{\delta}{16d^2},\qquad g=\frac{\delta}{4d^2}.
$$
After the shortening there, we have the following data.

* A full set of independent integral columns $X_1,\ldots,X_m$ in
  dimension $2\le m\le d$, with ordered log norms
  $\ell_1\le\cdots\le\ell_m$ in the box
  $\max_i 2^{-u_i}|X_i'|$ for a vector $X'$.
* An index $1\le k<m$ with $\ell_{k+1}-\ell_k\ge gM$. Every
  rational hyperplane containing $W=\langle X_1,\ldots,X_k\rangle$
  has height $>2^{\eta M}$, measured by the Euclidean norm of its
  primitive integral normal.
* At $v=2,3$ an integral row change $G_v$ with integral inverse,
  both with entries of absolute value at most one, such that
  $\log |(G_v X_j)_i|_v\le c_{iv}$. Use $|p|_p=1/p$ and
  $\log 0=-\infty$. At infinity $G_\infty=I$ and
  $c_{\pi(j),\infty}=u_{\pi(j)}+\ell_j$ for any permutation $\pi$.
  We have $|c_{iv}|\le5M$ and $\sum_{i,v}c_{iv}\le0$.

For clarity, the shortening minimizes length with losses
$\delta M/(4d)$ per removed term in both the input size and
the log excess in (1), and divides out the common gcd of the $U_i$.
A small hyperplane through the vector of terms omitting $a$ would
let [Elimination][elim] remove a term while retaining $a,j$, multiplying
each retained coefficient by a nonzero integer of log magnitude at most
$\eta M+2d+3+\log d\le\delta M/(4d^2)$. This contradicts minimality.
The lattice has coordinates divisible by $U_i$ for $i\ne a$ with
sum divisible by $U_a$, determinant $\prod U_i$, and
$u_i=\log|x_i|$ for $i\ne a$. The log determinant in the box is
at least $3\delta M/4$. Successive minima have log sum between this
log determinant minus $\log(m!)$ and the log determinant, and the
first log minimum is at most zero. Clipping to $[0,\delta M/(4d)]$
gives the gap with $\ell_{k+1}>0$, so the shortened vector belongs
to $W$. This explains the hyperplane assertion. For each prime at
which $U_a$ is divisible, replace a row of valuation zero by the sum.
Use the negative log prime powers of the row divisors as finite
weights. These add to $-\sum_i\log U_i$ including the omitted index.

Pivot as in [Gap §3][gap] on the columns scaled by $2^{-u_i}$
in row $i$. Each step takes the largest absolute entry of its
column, in row $\pi(j)$, and clears that row in later columns by
real operations. The resulting pivot columns $f_j$ have sup norms
$\le2^{m+\ell_j}$, since clearing at most doubles a later norm.
The scaled original column $j$ is $f_j$ plus a combination of
earlier $f$'s. In descending order of $i<j$, subtract integral
multiples of scaled original column $i$ to leave the coefficient
of $f_i$ of magnitude at most $1/2$. Undo the row scaling.
The resulting integral columns $Y_j$ retain the finite bounds
and the same initial spans. Row $\pi(s)$ sees only $f_i$ for
$i\le\min(j,s)$. Thus, setting $r=m-k$ and
$I^*=\{\pi(s):s>k\}$,
$$
 \log|(Y_j)_i|
    \le c_{i\infty}+m+\log m
                  -gM\mathbf1_{j\le k,\ i\in I^*}.                 \tag{3}
$$
This reduction takes place entirely in the original dimension.

We will evaluate on an $m\times r$ matrix. Its first column is a
small integral combination of $Y_1,\ldots,Y_k$, all other columns
are small integral combinations of $Y_1,\ldots,Y_m$. Each factor
from the first column on rows $I^*$ earns the discount in (3).

## 3. Weight calculation on actual minors

Let $B_R$ be the rational span of products of $R$ maximal minors
of an $m\times r$ variable matrix $A$. Write $\Delta_I$ for a minor
on rows $I$. Cauchy–Binet gives stability under invertible rational
row operations. For every $P\in B_R$,
$$
      P(AC)=\det(C)^R P(A),\qquad C\in\mathrm{GL}_r(\mathbb Q).
                                                                    \tag{4}
$$
Each column has degree $R$. A weight $b=(b_i)$ records row degrees
in a product, summing to $rR$. Count each weight with the dimension
of its subspace and normalize to a probability. We claim
$$
 \begin{aligned}
  \dim B_R &=\prod_{1\le i\le r<j\le m}\frac{R+j-i}{j-i},\\
  \mathbb E b_i &=rR/m,\\
  \operatorname{Var}\Big(\sum_i c_i b_i\Big)
    &=\frac{r(m-r)R(R+m)}{m(m^2-1)}\sum_i(c_i-\bar c)^2.           \tag{5}
 \end{aligned}
$$

Here is a derivation. Draw the $R$ strictly increasing row-index sets
as columns of height $r$. Products with weakly increasing rows form a
basis. To see spanning, if adjacent columns $A',B'$ violate the
condition at position $s$, alternate in the $r+1$ slots consisting
of the tail $A'_s,\ldots,A'_r$ and prefix $B'_1,\ldots,B'_s$.
The alternating sum vanishes since the row vectors have dimension
$r$. Grouping permutations internal to these two groups gives a
shuffle identity with the original product once. Every other
nonzero product has a lexicographically smaller first changed
column after sorting within columns, because every index in the
prefix is smaller than every index in the tail. This terminates.
For independence take a lexicographic monomial order prioritizing
earlier matrix columns and then smaller row indices. Leading
diagonal terms recover the tableau by sorting each tableau row.

For a partition $\lambda_1\ge\cdots\ge\lambda_m\ge0$ the generating
function of such tableaux of shape $\lambda$ with entries in $1,\ldots,m$,
weighted by $\prod_i z_i^{b_i}$, is
$$
 \frac{\det(z_j^{\lambda_i+m-i})_{i,j=1}^m}
      {\det(z_j^{m-i})_{i,j=1}^m}.
$$
Indeed deleting the letters $m$ leaves any shape $\mu$ with
$\lambda_i\ge\mu_i\ge\lambda_{i+1}$ for $1\le i<m$, with factor
$z_m^{|\lambda|-|\mu|}$. The ratio satisfies this recursion.
In the numerator set $a_i=\lambda_i+m-i$ and for $i=1,\ldots,m-1$
subtract $z_m^{a_i-a_{i+1}}$ times row $i+1$ from row $i$, in
that order. Expand at the last column and cancel $z_j-z_m$
for $j<m$ against the denominator. The remaining row entries
are $\sum_{b=a_{i+1}}^{a_i-1}z_j^b z_m^{a_i-1-b}$, giving the
recursion by multilinearity. The one-letter case starts induction.

Set $\lambda=(R,\ldots,R,0,\ldots,0)$ with $r$ copies of $R$
and $z_j=q^{j-1}$. Vandermonde gives
$$
     q^{Rr(r-1)/2}
       \prod_{i\le r<j}\frac{1-q^{R+j-i}}{1-q^{j-i}} .
$$
Taking $q\to1$ gives dimension. The second derivative of the natural
log at $q=\exp(u)$, $u=0$, is the variance of $\sum_i(i-1)b_i$.
Each factor contributes $((R+j-i)^2-(j-i)^2)/12$, totaling
$r(m-r)R(R+m)/12$. Row permutations preserve dimensions and
$\sum b_i$ is constant. The mean follows and the covariance matrix
is scalar on the sum-zero space and zero on constants. Divide this
variance by $\sum_i (i-(m+1)/2)^2=m(m^2-1)/12$ to finish (5).

When $R=100d^2 p$ with $p\ge1$ integral, the subspace
$\Delta_{I^*}^p B_{R-p}\subset B_R$ has relative dimension at least
$(1-p/R)^{r(m-r)}\ge1/2$ by (5) and injectivity. Each monomial
in it has at least $p$ factors in the first column on rows $I^*$.
Also for $|c_i|\le5M$ equation (5) bounds the variance by
$O(R^2 M^2)$ uniformly for $m\le d$.

## 4. A simultaneous polynomial

Assume witnesses from §2 at $t$ scales
$M_1<\cdots<M_t$, all powers of two, with
$$
 \begin{aligned}
    t&=\lceil C_0 d^4/g^2\rceil,\qquad
    \epsilon=1/\lceil 10^7d^2/g\rceil,\\
    \log M_1&>C_1 t\log d,\qquad M_{h+1}/M_h\ge4t^2/\epsilon .
 \end{aligned}                                                    \tag{6}
$$
Take $C_0$ sufficiently large absolute, then $C_1$ sufficiently
large depending on $\delta$. Index the data in §2 by $h$.
Set
$$
    L=M_t,\qquad p_h=L/M_h,\qquad R_h=100d^2 p_h,\qquad
    S=\sum_h R_h\le100d^2 t L/M_1 .
$$
On the matrices $A_h$ work in the tensor product of the $B_{R_h}$
in §3. Seek a nonzero polynomial $P$ with these four conditions.

* For each $v\in\{\infty,2,3\}$, every monomial in the entries
  of $G_{hv}A_h$ in that expansion of $P$ has row degrees
  $b_{hi}$ satisfying
  $$
     \sum_{h,i} c_{hiv} b_{hi}
       \le\sum_h \frac{r_h R_h}{m_h}\sum_i c_{hiv}
                             +gtL/100.                             \tag{7}
  $$
* At infinity every monomial has at least $p_h$ factors in the
  first column on rows $I_h^*$ in each of at least $t/4$ blocks.

For one place the independent weight counts after substitution
work by row stability. The variance of the left side of (7)
is $O(td^4 L^2)$ by (5), so the relative codimension loss is
$O(d^4/(g^2 t))$ by Chebyshev. Choose $C_0$ so it is at most
$1/10$. For the last condition, extend a product basis of
$\Delta_{I_h^*}^{p_h}B_{R_h-p_h}$ to a product basis of $B_{R_h}$.
A uniform tensor of basis elements uses this subspace in at least
$t/4$ blocks except with probability at most $4/t$, by its mean
count $\ge t/2$ and variance $\le t/4$. Thus the four conditions
leave at least half the dimension. The adapted bases may differ.

As in [Polynomial §3][poly], these are integral linear equations in
a tensor basis of products of minors. Require forbidden entry
coefficients to vanish in the specified expansion, substituting
the integral inverse matrices. Basis size $D$ is at most $2^{dS}$
and matrix entries have magnitude at most $H=(d!d^d)^S$, by the
determinant expansions. Take at most $D/2$ independent equations.
At integer vectors in $[0,U]^D$ with $U=(4DH)^2$, each equation
takes at most $2DHU+1<(U+1)^2$ values. Two such vectors agree in
all equations. Their difference yields an integral nonzero $P$ with
$$
           \log\|P\|_1\le\log(DUH)=O(d\log(d) S),                  \tag{8}
$$
where the norm sums absolute coefficients in the original entries.

## 5. Nonvanishing on the prescribed columns

For a Taylor coefficient $[U^\alpha]P(A+U)$ use the order
$\sum_h |\alpha_h|/R_h$. We need a nonzero coefficient of small
order at a restricted grid point of §2.

**Grid observation.** Suppose a nonzero polynomial has degree at
most $D_h$ in the variables of each block to be specialized.
There may also be other indeterminates. At a point drawn with
independent uniform coordinates in $\{0,\ldots,B-1\}$ the expected
least order of a nonzero Taylor coefficient in those variables,
with the other indeterminates left formal, is at most
$\sum_h D_h/(BR_h)$. To prove this, choose one variable in block
$h$ of degree $a$ in it. Its leading coefficient has degree bound
$D_h-a$ in the remaining variables of that block. Apply induction
to this leading coefficient, leaving a nonzero polynomial of
degree $a$ in the chosen variable after the selected Taylor
operation on the remaining variables. Its expected multiplicity
at the last coordinate is at most $a/B$, by the univariate root
bound over the fraction field. This adds at most $a/(BR_h)$
to the expected order.

Take $B=\lceil100td/\epsilon\rceil$. Specialize columns
$2,\ldots,r_h$ in every block at such a grid, writing their
values as $w_{hj}$. We can arrange that

* the $w_{hj}$ in each block are independent modulo $W_h$,
* some Taylor coefficient in just these columns of order
  $\le t\epsilon$ leaves a nonzero polynomial $Q$ in the first
  columns.

Indeed for the first assertion a rank failure forces a nonzero
determinant polynomial of degree $r_h-1$ on quotient coordinates
to vanish, with probability at most $(r_h-1)/B$ by the observation
with unit denominator. Sum over blocks. For the second, the degree
per block is at most $dR_h$, giving expected order at most $dt/B$.
Use Markov and the union bound. Empty lists impose no conditions.

Now $Q$ is homogeneous of degree $R_h$ in each first column and
$$
  \log H_2(Q)\le\log\|Q\|_1
       \le\log\|P\|_1+d S\log(2B)=O(d S\log(dB)).
$$
This follows from the binomial theorem. The hyperplane
$$
        T_h=W_h+\langle w_{h2},\ldots,w_{h r_h}\rangle
                     \subset\mathbb Q^{m_h}
$$
has height $>2^{\eta M_h}$ by §2. Pad to dimension $d$ by unused
variables and $T_h\times\mathbb Q^{d-m_h}$, preserving height.
The hypotheses of [Evertse–Ferretti, Proposition 12.1][ef] hold.
The ratios $R_h/R_{h+1}$ exceed $2t^2/\epsilon$, and
$$
   H_2(T_h)^{R_h}>
           \big(e^S H_2(Q)\big)^{(d-1)(3t^2/\epsilon)^t}.
$$
Indeed the left log is $>100\eta d^2 L$. The right log is at most
$O(d^2 S\log(dB))(3t^2/\epsilon)^t$, smaller by the bound on $S$
and (6), since $\log(t/\epsilon)=O_\delta(\log d)$. Take grids
of size $d/\epsilon$ in any rational bases as in that proposition.
It gives a nonzero Taylor coefficient of $Q$ of order at most
$2t\epsilon$ at first columns in the $T_h$ after dropping padding.
Consequently $P$ has a nonzero Taylor coefficient of order
$\le3t\epsilon$ there, with the other columns at $w_{hj}$.

Subtract rational combinations of those other columns from each
first column to bring it into $W_h$. **The least order for the
original $P$ is unchanged.** In fact (4) applies to these
unipotent column operations and their inverses, which act
linearly within each block on Taylor variables and preserve
each block's total degree. Applying this to $Q$ alone would
not justify the move. We now have a Taylor coefficient of $P$
of order $\le3t\epsilon$ whose restriction to
$$
        \prod_h\big(W_h\times(\mathbb Q^{m_h})^{r_h-1}\big)
$$
is a nonzero polynomial.

Parametrize this product linearly by the combinations of the
reduced columns in §2, using the first $k_h$ for the first
column and all $m_h$ for each other column. The restriction stays
nonzero and its degree per block is at most $dR_h$. Apply the grid
observation again to these parameters. At some grid point a further
Taylor coefficient of order $\le t\epsilon$ is nonzero. Expanding
the linear substitution in the Taylor variables expresses this
coefficient as a combination of entry derivatives of the same
additional block degrees, up to binomial factors. We have proved
the existence of integral matrices $A_h$ of the prescribed kind,
combination coefficients in $[0,B)$, and an integer
$$
             Z=[U^\alpha]P(A+U)\ne0,\qquad
                \sum_h |\alpha_h|/R_h\le4t\epsilon.                \tag{9}
$$

## 6. The product formula

At each place bound the contributing monomials using its own
expansion in (7). The three upper bounds before discounts sum
to at most $3gtL/100$ since the weight totals in §2 are nonpositive.
The last condition of §4 saves at least $gtL/4$ by (3) before
differentiation, as $p_h M_h=L$. Removing a factor for the Taylor
coefficient costs at most $6M_h$ at any one place, including lost
discount. At finite places coefficients and row substitutions
are integral and the ultrametric inequality applies. At infinity
each remaining factor costs an extra $O(d+\log(dB))$ by (3)
and the grid. There are at most $d S$ factors. The coefficient
sum including Taylor choices is at most $2^{d S}\|P\|_1$.
Consequently
$$
 \sum_{v=\infty,2,3}\log |Z|_v
   \le \frac{3gtL}{100}-\frac{gtL}{4}
     +18\sum_h M_h |\alpha_h|+O(d^2\log(dB)S)<0 .
$$
Indeed the third term is at most $7200d^2 t L\epsilon$ by (9),
and the last is $o(gtL)$ by (6). This is impossible for a nonzero
integer.

There are $O_\delta(t\log d)$ dyadic positions below the first
threshold in (6). Thereafter choose the first available witness
and greedily continue subject to the ratio threshold. Each choice
consumes at most $1+\lceil\log(4t^2/\epsilon)\rceil
=O_\delta(\log d)$ dyadic positions, and fewer than $t$ choices
are possible. Since $t=O_\delta(d^8)$, this proves (1).

## 7. Orbit deduction and boundary

As in [General §4][general], take $l\le d$ terms
$U_i z_i$ with $0\le t_i,b_i\le M$, $t_0=0$, $z_i$ nonzero signed
integers, and no vanishing subsum containing the zeroth term.
Outside $O_\delta(d^8\log d)$ dyadic scales,
$$
      2^M\mid\sum_i U_i z_i
               \quad\Longrightarrow\quad
                 \sum_i\log|z_i|>(1-\delta)M.
$$
Under failure discard vanishing subsums and adjoin the negative
of the sum as $2^M z_a$. The resulting relation is nondegenerate,
has magnitudes $\le2^{8M}$ for $M\ge2^{d^2}$, and
$\gcd(2^M,U_0)=1$. Use (1) at $8M$, dimension bound $d+1$ and
margin $\delta/8$, cancelling $|z_a|$. The discarded small scales
fit the count.

Apply [Pieces §§1–2][pieces] with this signed congruence in
dimension $3d+2$ and margin $1/10$. It trims the periodic pieces
so the leading term is in no zero subsum. Uniformly for $M$ outside
$O(d^8\log d)$ powers of two and $y\le2^{3M/4}$ positive with
$y,Ty,\ldots,T^M y$ distinct, the $M$ bits require more than $d$
pieces of periods at most $M/(10^6 d^2)$. In particular this holds
with the smaller cap $M/(10^6 d^3)$ in [Orbits §2][orbits].

For a segment with $x,Tx,\ldots,T^{2^J}x$ distinct, use disjoint
intervals $[2^j,2^{j+1})$ with
$$
 j_0=\left\lceil\max\{\log(10^6d^3 p),\log(8\log(x+1))\}
                    \right\rceil\le j<J.
$$
The launch bound holds since $\log(T^{2^j}x+1)\le
\log(x+1)+2^j\log(3/2)$. Thus the number of internal cuts with
period cap $p$ is at least $d(J-j_0-Cd^8\log d)$. Cutting just
before the later member of every disagreeing pair at shift $p$
gives pieces of period $p$ or their own shorter length, so the same
lower bound applies to disagreements.

Take $J=\lfloor\log F\rfloor$ and
$d=\lfloor c(\sigma J/\log J)^{1/8}\rfloor$ for sufficiently small
absolute $c>0$. Then $j_0\le(1-\sigma)J+O_x(\log J)$ for the
specified shifts, proving (2). On cycles start at the minimum and
use $F=P-1$, $p\le P^{1-\sigma}$. The two-logarithm estimate in
[Orbits §3][orbits] gives $\log(x+1)=O(\log P)$, so the loss from
$j_0$ is again admissible. The count of cyclic disagreements at
shift one is twice the number of local minima.

The estimate only counts exceptionally compressible scales.
It gives no contradiction for an orbit whose parities require
many pieces on each large interval. A proof excluding such
ordinary orbits is missing. Nor does (1) locate the last exceptional
dyadic scale.

The bounded check [check_columns.py](check_columns.py) enumerates
85,260 tableaux in 84 rectangles for the dimensions and full
covariances in (5). It also checks 6,000 translated minor evaluations
for (4), including Taylor directions. These checks only concern
finite algebra. Run `python -B check_columns.py` in this directory.

[guide]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L742-L800
[vii]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex
[general]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/General.md
[elim]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Elimination.md
[gap]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Gap.md
[poly]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Polynomial.md
[pieces]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Pieces.md
[orbits]: https://github.com/GettysburgResearch/collatz/blob/621617329d8a8ebfed2bd7a9d6c59aef8ec33e9e/research/cycle-count-dec29/Orbits.md
[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=40
