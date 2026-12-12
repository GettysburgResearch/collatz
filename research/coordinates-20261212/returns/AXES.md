# Counting several differences on disjoint sets of dates

**PROPOSED.** Let $s$ be the minimum and $p$ the least odd period of
a positive ordinary Collatz cycle, with $2^{a_i}x_{i+1}=3x_i+1$ on
its odd states. Along any sequence of distinct cycles for which
$\#\{i:x_i>(4+o(1))s\}=o(p)$,
\[
                  \limsup\frac{\log p}{\log s}<0.393.                \tag{1}
\]
The threshold here uses the actual cycle minimum. The estimate
does not bound the size of exceptional states. It still leaves
a gap down to $1/3$, and gives no exclusion for a cycle spending
a positive proportion of its visits at large heights.

This refines the $0.397$ estimate of
[PR 229, DIRECTIONS](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DIRECTIONS.md).
The new counting argument below allows several different anchors
for taking differences. Each nonzero unit of symbolic difference
in a first pair forces *both* letters there. A second pair drawn
from its representations must have zero difference on all such
letters. Keeping the first difference as a coordinate, one can
charge for this disjointness in a single fourth moment. Three
applications of weighted Cauchy followed by a count in dimension
four give (1).

The arithmetic list bound uses the
[classical $p$-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
The subspace and counting arguments are written. [AxisRates.lean](AxisRates.lean)
checks the numerical inequalities and the single-axis moment
constants in Lean 4.36.0 with Std. [test_axes.py](test_axes.py)
independently computes the eight product-group moments by exact
pair convolution.

## 1. Setting up a uniform estimate

Take $\gamma=\log_2 3$, $N=\lfloor\log_3 s\rfloor$, and use binary
logs below. A family on $LN$ dates consists of paths of integers
$X_i$ in $[-8s,8s]$, with distinct values across paths at each
date including the final endpoint, and bits $w_i$ on departures.
Take windings $b_i=\lfloor u+(i+1)\gamma\rfloor-\lfloor u+i\gamma\rfloor$
with real $u$. For all pairs require
\[
   2^{b_i}(X_{i+1}-Y_{i+1})
       =3(X_i-Y_i)+w_i(X)-w_i(Y).                                    \tag{2}
\]
Partition the departure dates into singleton letters of size
$a=2$, or triangles at a winding-one edge with alphabet
$00,01,11$ of size $a=3$. A triangle takes two dates. A letter
may be frozen, with one common value across the entire family.
Charge each function of a letter at its first date, charging zero
on frozen letters and on the second date of a triangle. On
restricting to an interval, split cut triangles into singletons.
This changes sums of our bounded costs by $O(1)$ per interval.

Write $M$ for the number of paths. Define
\[
 \lambda=13/20,\quad \sigma=4(1-\lambda)/3=7/15,\quad
 u_a=\log_2 a,\qquad c_a=\sigma\log_2 v_a.
\]
All entries of the following table are in **thousandths**.
The three rows of parameters in the last columns of each line
are denoted $y_1,y_2,y_3$, each depending on $a$.

| $a$ | $z_a$ | $v_a$ | $y_1$ | $y_2$ | $y_3$ |
|---|---|---|---|---|---|
| 2 | 2626 | 3215 | 1305 | 1639, 1251 | 2001, 1523, 1216 |
| 3 | 4620 | 5746 | 1313 | 1661, 1265 | 2047, 1559, 1232 |

For any cost $h$ on dates let $\bar h(I)=|I|^{-1}\sum_{i\in I} h_i$.
We prove that for every $\eta>0$ and every sufficiently large
**fixed** positive integer $L$, on intervals $I$ of $LN$ dates
\[
        (\log M)/N\le \bar c(I)+\eta+o(1),                          \tag{3}
\]
uniformly over the families above as $s\to\infty$.

## 2. Differences with distinct anchors

At an anchor date $t$, take an ordered pair agreeing on all bits
from $t$ through $t+k-1$, $k=\lfloor\lambda N\rfloor$. Its difference
$H=X_t-Y_t$ has the form
\[
        H=Qh,\qquad Q=2^{\sum_{t\le i<t+k} b_i}\asymp 3^{\lambda N},
             \qquad |h|\ll 3^{(1-\lambda)N}.                         \tag{4}
\]
Indeed $Q\mid 3^kH$ by (2). Given $H$, on the whole past of $t$
we know the signed bit differences by reducing (2) modulo 3
successively from the newest bit. On one letter their signed
carry belongs to $\{0\}\cup D_a$, where
\[
 D_2=\{\pm1\},\qquad D_3=\{\pm2,\pm3,\pm5\}.
\]
For a triangle the carry is $3d_0+2d_1$ for bit differences
$d_0,d_1$. Nonzero carry determines both original letters.
Residues are distinct modulo $m_2=3$ or $m_3=9$ respectively.

For $1\le j\le4$, consider any set of distinct tuples
$\mathbf H=(H_1,\ldots,H_j)$ obtained as in (4), at fixed but
possibly different anchors $t_1,\ldots,t_j$. Coordinates need not
come from the same pair. In a common past interval $I$ assume
that at most one coordinate has nonzero signed carry at any
letter. Record its index $r$, or $r=0$ if all carries vanish.
Frozen letters have $r=0$.

Use any fixed positive weights $w_{a,0},w_{a,1},\ldots,w_{a,j}$,
and put weight one on frozen letters. Define $\mathcal M_a(w)$ to
be the total product weight of four copies of the vector letter
\[
    0 \text{ of weight } w_{a,0},\qquad
    d\,e_r \text{ of weight } w_{a,r},\quad d\in D_a,\quad 1\le r\le j,
\]
whose sum vanishes in $(\mathbb Z/m_a)^j$. Here $e_r$ is the
$r$-th coordinate vector. Set $E_a(w)=\log_2\mathcal M_a(w)$.
The same moment bounds the weight at every other residue, by
symmetry and Cauchy on two copies of the pair-sum histogram.

**Joint estimate.** Let $I$ have length $LN$, $L>5$, and all
anchors lie at or after its right endpoint and at most $CN$
dates from its left endpoint for fixed $C$. Then
\[
 \frac1N\log_2\sum_{\mathbf H}
       2^{\,N\sigma\overline{\log_2 w_{a,r}}(I)}
 \ \le\ \frac{\sigma}{4}\overline{E(w)}(I)+O(1/L)+o(1).             \tag{5}
\]
The weights in the exponent depend on $\mathbf H$ through $r$.
The constant in $O(1/L)$ does not depend on $C$. The $o(1)$ can
depend on all fixed lengths.

### Proof of (5)

Put $\ell=\lfloor(1-\lambda)N/3\rfloor$ and $n=4\ell$.
Use any $n$-date window $J\subset I$ followed by at least $2N$
dates before the end of $I$. Split $J$ into four consecutive
length-$\ell$ segments. We prove
\[
      \sum_{\mathbf H}\prod_{i\in J} w_{a,r(i)}
            \ \le\ 2^{o(N)}\, 2^{\tfrac14\sum_{i\in J} E_i(w)}.      \tag{6}
\]
Cut letters can be replaced by unrestricted signed bit differences
in each coordinate at bounded total cost.

Here are details of the arithmetic input, including the changed
lengths from DIRECTIONS. For an interval $U$ of dates and a signed
bit string $d$, write
\[
 B_U=\sum_{i\in U} b_i,\quad
 C_U=\sum_{i\in U} 3^{\#\{h\in U:h>i\}}2^{\sum_{h\in U:h<i}b_h}d_i.
\]
Then $|C_U|\le2|U|3^{|U|}$ by the rotation calendar. In one
coordinate let $G$ be the gap from the end of $J$ to its anchor,
of length $T$ with $2N\le T\le CN$. Reduction of (2) gives
\[
      2^{B_G}Qh\equiv C_G+3^T 2^{-B_J} C_J\pmod{3^{T+n}}.            \tag{7}
\]
A segment followed by $j'$ newer dates inside $J$ contributes
$3^{T+j'}2^{-B} C_{\rm seg}$ on the right, where $B$ covers that
segment and all newer dates of $J$. Thus $j'\in\{0,\ell,2\ell,3\ell\}$
and $2^B\asymp 3^{b}$ for $b=j'+\ell$.

In the congruence
\[
        2^{B_G}Qh\equiv F+3^{T+j'}2^{-B}D\pmod{3^{T+n}},            \tag{8}
\]
allow $|F|\ll N3^T$, $|D|\ll N3^\ell$ and $|h|\ll3^{(1-\lambda)N}$,
with any fixed constants. There are at most $2^{o(N)}$ possible $D$,
and at most one $(h,F)$ per $D$ for large $N$.

To check this, subtract two solutions, retaining notation. For some
integer $v$ set
\[
 U=3^{T+j'}D,\quad V=2^{B+B_G}Qh,\quad W=3^{T+n}v,
 \qquad e=V-U-W=2^B F .
\]
If $D=0$ then $2^B\mid W$. If also $h\ne0$, use the two coordinates
$V/2^B,W/2^B$ in the Subspace Theorem with first coordinate and
difference at infinity, both coordinates at 2 and 3. The form
product is $O(N3^{(1-\lambda)N-n})$. The ratio of coordinates
tends to one, yet equality is impossible since $3^{T+n}\nmid h$.
Finitely many rational lines cannot accommodate this. If $D=h=0$,
then $F=0$ by size.

Suppose $0<|D|<3^{\ell-\epsilon N}$ along a sequence for fixed
$\epsilon>0$. When $h=0$ and $j'\ge\ell$, (8) forces $F=0$ and
then $3^{n-j'}\mid D$. When $h=j'=0$, both $U$ and $e$ are
smaller than $3^{T+n}$ by an exponential factor, forcing $W=0$
and $2^B\mid D$. Both are impossible. Thus $h\ne0$, whence $V$
dominates $U,e$ exponentially and $e\ne0$ since $3^{T+j'}\nmid h$.

Use the three forms $U,V,V-U-W$ at infinity and 2 and the coordinates
at 3. The product is
\[
 \ll N\,3^{3(T+b)+N-\epsilon N}
             3^{-(T+2b+\lambda N)}3^{-(2T+j'+n)}
 = N\,O(3^{\ell+(1-\lambda)N-n-\epsilon N}).
\]
Both subspace applications have height at most $2^{O_C(N)}$.
Primitive division can only decrease the product by the product
formula. The displayed exponents are negative by a fixed linear
margin, so a fixed rational relation holds on a subsequence.
As $W/V\to1$ and $U/V\to0$, the coefficients on $V,W$ are opposite.
The relation therefore makes $e$ a fixed nonzero rational multiple
of $U$. This contradicts $2^B\mid e$ and
$v_2(U)=v_2(D)\le\log_2 |D|$. This proves spacing $3^{\ell-o(N)}$
between distinct values, hence the claimed list estimate.

To prove (6) work on the product of the $j$ cyclic groups in
(7), one per anchor. In each coordinate put triangular weights
$(1-|x|/(2R+1))_+$ on $h,F$ separately, with $R$ at least the
appropriate bound in (4) or on $|C_G|$, respectively. These are
normalized autocorrelations of interval indicators. Push them
to the group at the residues $2^{B_G}Qh$ and $-F$. Their Fourier
transforms are nonnegative. Take the product over coordinates.
In each segment form the measure on the vector of segment
contributions by summing over all allowed vector letters with
their product weights. Every tuple counted on the left in (6)
occurs in the resulting convolution at zero with at least a fixed
positive fraction of its weight. Distinct tuples have distinct
vectors of $h$'s, even when residues coincide.

Apply Fourier inversion and Hölder with exponent four to the
four segment transforms, taking the product of the auxiliary
transforms as a common positive measure on the dual. The fourth
moment of one segment thus counts solutions of (8) in all
coordinates, with $D$ the signed sum of four segment carries.
Signs can be absorbed by symmetry. The list estimate gives
$2^{o(N)}$ possible vectors $D$, each contributing at most one
unit of auxiliary weight. For fixed $D$ the newest remaining
letter has a prescribed signed-sum residue in every coordinate,
by reduction modulo $m_a$ after removing newer letters and their
powers of three. Powers of two are invertible. Its choices have
total product weight at most $\mathcal M_a(w)$, irrespective of
the later choices. Multiplication down the letters and taking
fourth roots gives (6).

Finally take the geometric mean of the weights over all such
windows $J$. Each interior date occurs $n$ times, and only $O(N)$
dates lie near the margins. Thus the mean log weight differs from
$N\sigma\overline{\log_2 w_{a,r}}(I)$ by $O(N/L)+O(1)$, uniformly
in the tuple. The same estimate holds for $E$. Hölder on the sum
over tuples now yields (5).

## 3. Iterating with disjoint supports

For $1\le j\le4$, set $x_1=(1)$, $x_j=(y_{j-1},1)$ for $j>1$.
Suppress the subscript $a$. For an axis label $r$ let
$\psi_j(0)=0$ and $\psi_j(r)=\sigma\log_2 x_{j,r}$ for $1\le r\le j$.
Use these letter weights in (5):
\[
 \begin{aligned}
  w_{j,0}&=z, & w_{j,r}&=x_{j,r}^2/y_{j,r}
                              &&(1\le r\le j<4),\\
  w_{4,0}&=v, & w_{4,r}&=x_{4,r} &&(1\le r\le 4).
 \end{aligned}
\]
Write $E_j=E_a(w_j)$. Define costs
\[
 d_4=\tfrac{\sigma}4 E_4,\qquad
 d_j=\tfrac{\sigma}8 E_j+\tfrac12d_{j+1}\quad(j=3,2,1).
\]
We need the inequalities
\[
 \lambda u_a\le \sigma\log_2 z_a,\qquad
             \tfrac12(\lambda u_a+d_1)\le c_a .                   \tag{9}
\]
They are checked below.

Suppose (3) holds with an error $\eta>0$ for all sufficiently
large fixed $L$. It holds initially with $\eta=2$ by the bound
on states. Take $L_4$ sufficiently large for that estimate, then
successively much larger $L_3,L_2,L_1,L_0$, all fixed integers.
At stage $j$ on $I$ of length $L_jN$, consider a set of tuples
as in (5). With each tuple associate a family of $m_{\mathbf H}$
paths satisfying the original constraints on $I$ and additionally
fixed across the whole family on each letter with $r\ne0$ for that
tuple. Fixed values here may depend on the tuple. The original
calendar, partition and frozen-letter mask are common. Use the sum
\[
 A_j(I)=\sum_{\mathbf H} 2^{N\bar\psi_j(I)} m_{\mathbf H},
\]
where the average in each summand uses the tuple's $r$. Empty
families may be removed. We claim
\[
  \frac{\log A_j(I)}N\le \bar d_j(I)+2^{j-4}\eta+
                  O\!\left(\sum_{k=j}^4\frac1{L_k}
                      +\sum_{k=j}^{3}\frac{L_{k+1}}{L_k}\right)+o(1).
                                                                         \tag{10}
\]
The constants in $O$ are absolute. All anchors can lie anywhere
to the right within the original $L_0N$ dates, fixed across tuples.

For $j=4$, apply (3) to each family with all additional letters
frozen. This gives
$\log_2 m_{\mathbf H}/N\le\eta+\overline{c\,1_{r=0}}(I)+o(1)$.
The remaining total exponent $\psi_4+c\,1_{r=0}$ is precisely
$\sigma\log_2 w_{4,r}$, so (5) proves (10).

For $1\le j<4$, take all anchor dates $t$ in $I$ admitting the
preceding interval $I_t$ of length $L_{j+1}N$ inside $I$ and the
following $k$-date prefix. For a fixed tuple partition its family
by this prefix. Let $D_{\mathbf H}(t)$ be the product of alphabet
sizes at letters in the prefix where $r=0$, excluding frozen
letters and allowing a bounded factor for the two boundaries.
There are at most this many prefix classes. For all equal-prefix
ordered pairs, let $K$ be their difference at $t$ and
$m_{\mathbf H,K}(t)$ its multiplicity. Cauchy gives
\[
    m_{\mathbf H}^2\le D_{\mathbf H}(t)\sum_K m_{\mathbf H,K}(t).
\]
For fixed $(\mathbf H,K)$ the first members are distinct because
the second is recovered at $t$ from the first and $K$. A new
nonzero letter of $K$ in $I_t$ forces its first member's letter
and cannot occur on any earlier nonzero axis. Thus the new family
and vector differences meet the next stage's hypotheses. This
property only needs to hold back through $I_t$.

Let $\mathcal G_t$ denote the geometric mean over these anchors.
Set
\[
 f_{\mathbf H}(t)=2^{N\bar\psi_{j+1}(I_t)}.
\]
This is independent of $K$, since the weight of the new axis
in $x_{j+1}$ equals one, the same as at zero. Take geometric means
in the Cauchy estimate, insert $f$ and $1/f$, then apply Cauchy
in $\mathbf H$ and Hölder for the geometric mean. This gives
\[
 A_j(I)^2\le
 \left(\sum_{\mathbf H}2^{2N\bar\psi_j(I)}
             \mathcal G_t\frac{D_{\mathbf H}(t)}{f_{\mathbf H}(t)}\right)
        \mathcal G_t A_{j+1}(I_t).                                  \tag{11}
\]
In particular no common maximizing anchor is needed for the
different families.

In the first factor the log of each summand divided by $N$ is at
most the average on $I$ of
\[
     2\psi_j(r)+\lambda u_a 1_{r=0}-\psi_{j+1}(r)
                       \ \le\ \sigma\log_2 w_{j,r}
\]
up to $O(L_{j+1}/L_j)+O(1/N)$. Indeed interior dates occur exactly
$k$ times in prefixes and $L_{j+1}N$ times in preceding intervals,
with only $O(L_{j+1}N)$ dates near margins. Equation (5) bounds
the first factor. The induction estimate (10) bounds the other,
with the same margin cost on averaging $\bar d_{j+1}(I_t)$.
Taking half the log yields (10).

Begin the construction on $I_0$ of length $L_0N$ by partitioning
the original family by prefixes at $t$ with preceding interval
of length $L_1N$. The same argument with no existing axes gives
$M^2\le 2^{\sum_{t\le i<t+k}u_i+O(1)}A_1(I_t)$, since $\psi_1=0$.
Taking geometric means, applying (10) and then (9), gives
\[
        (\log M)/N\le\bar c(I_0)+\eta/16+
           O\left(\sum_{k=1}^4\frac1{L_k}
                  +\sum_{k=0}^3\frac{L_{k+1}}{L_k}\right)+o(1).
\]
For any $\eta'>\eta/16$, the lengths can be fixed in the order
already specified so this proves (3) with $\eta'$ for every
sufficiently large fixed $L_0$. Finite iteration establishes
(3) for every positive $\eta$. In particular, the small errors
used for families or tuple counts are uniform before any sum
or mean, by taking a violating sequence if uniformity failed.

## 4. Finite verification and the cycle

For $k=2,3,4$ put $M_k=\#\{(h_i)\in D_a^k:\sum h_i=0\bmod m_a\}$.
The triples $(M_2,M_3,M_4)$ are $(2,2,6)$ and $(6,20,154)$.
With $S_k=\sum_{r\ge1}w_r^k$ the moment equals
\[
    w_0^4+6w_0^2 M_2 S_2+4w_0 M_3 S_3+M_4 S_4
                            +3M_2^2(S_2^2-S_4).
\]
Indeed nonzero choices must occur at least twice on any used axis,
so the only mixed case uses two axes twice each. The checks
`localMoments` and `axisMargin` in the Lean file evaluate the
triple and the cleared inequalities
\[
      z^{28}\ge a^{39},\qquad
        v^{64}> z^{32}\mathcal M_a(w_1)^4\mathcal M_a(w_2)^2
                               \mathcal M_a(w_3)\mathcal M_a(w_4).
\]
These imply (9) after taking logs, since $\lambda/\sigma=39/28$.
The Lean check `rate` verifies $1.5849<\gamma<1.5850$,
$\log_2 v_2<1.685$, $\log_2 v_3<2.523$ and the sufficient
integer inequality for
\[
                 \frac{(2\gamma-3)c_2+(2-\gamma)c_3}{\gamma}
                   <0.393.                                         \tag{12}
\]
To replay from this directory run

~~~sh
lean -DwarningAsError=true AxisRates.lean
python3 -B test_axes.py
~~~

For the application use the common-calendar reduction of
[DIRECTIONS](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/DIRECTIONS.md#actual-cycle-application)
and [BASIN](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/BASIN.md#counting-launches).
Here are the details relevant to this estimate. Distinct cycles have
$s\to\infty$ by disjointness. Fold each state by its unique integral
grade $g_i$ to $Z_i=2^{g_i}x_i\in[4s,8s)$. Then
\[
  2^{b_i}Z_{i+1}=3Z_i+2^{g_i},\qquad a_i=b_i+g_{i+1}-g_i .
\]
On the unit circle $\log_2(Z_i/(4s))$ advances by
$\gamma+\log_2(1+1/(3x_i))$ with winding $b_i$. The normalized
phase laws tend weakly to the uniform law, since every subsequential
limit is invariant by the irrational rotation. Thus the fraction of
marked sites $x_i\ge4s$ is $o(1)$, even with the stated $o(1)$
slack. On $LN$ departures for fixed $L$ the total correction is
$O(LN/s)$. The Subspace Theorem on $(3^h,2^{\operatorname{round}(h\gamma)})$
with first coordinate and difference at infinity and the coordinates
at 2 and 3 gives $\|h\gamma\|\ge2^{-o(h)}$ as $h\to\infty$ by
unique factorization. Thus the correction can meet at most one
of the rotation thresholds $\{-h\gamma\}$ for $0\le h\le LN$.
A single adjustment of the initial phase suffices to realize the
windings as a pure rotation calendar. If the only threshold met is
at the initial wrap, the unadjusted phase suffices.

At least half of the $p$ launches have unmarked endpoints and
$o(N)$ marked departures by averaging. Their calendars, marked
locations and grades there have $2^{o(N)}$ choices. Indeed there
are at most $LN+1$ calendars, the masks have subexponential count
by the binomial bound, and a run of $h$ marked dates begins at
grade zero, with negative grade magnitude increasing by at most
one per date since $a_i\ge1,b_i\le2$. Writing those magnitudes
as $d_i\ge0$, the nonnegative increments $1+d_i-d_{i+1}$ sum
to at most $h$, giving at most $4^h$ possibilities. Take a largest
class. At unmarked dates write $2^{g_i}=2+2w_i$, at marked dates
set $w_i=0$ and freeze the letter. Subtract a reference path and
divide by two, $X_i=(Z_i-Z^{\rm ref}_i)/2$. Equation (2) holds
because the marked tags cancel. The endpoint values are integers,
and (2) backwards forces the dyadic differences to be integers
throughout. Distinctness follows from primitivity and uniqueness
of the odd part of a dyadic ray.

Where $b_i=1$ with both sites unmarked the bits cannot be $10$
by $a_i\ge1$. Such edges are disjoint because $2\gamma>3$.
Use a triangle there and singleton letters elsewhere. The limiting
numbers per date of unfrozen triangles and singletons are
$2-\gamma$ and $2\gamma-3$ respectively, by the total winding
and the negligible number of marks. The class has
$\log_2 M\ge\log_2 p-o(N)$. Apply (3) with any fixed $\eta>0$
and sufficiently large fixed $L$, then let $\eta$ decrease to
zero. Since $\log_2 s=\gamma N+O(1)$, (12) proves (1).

**Open.** The disjoint-support estimate still pays separately for
the possible prefixes at every new anchor. It has not forced the
period below the cube-root scale, or excluded a high-excursion
cycle. No claim about an ordinary escaping path follows from (1).
