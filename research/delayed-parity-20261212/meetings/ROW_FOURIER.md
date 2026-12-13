# Fourier decay on one finite pair of clocks

**PROPOSED written theorem.** Use the strict inverse cells
of [INTERVALS §1](../renewal/INTERVALS.md), here with
$1/2<\beta<\log_3 2$. For the shortcut $T(2u)=u,\ T(2u+1)=3u+2$
let $Q_i$ be the number of odd departures up to date i.
Use
$$
 \begin{split}
  A_z(t,k)&=\{x\ge1:T^t x=z,\ Q_t(x)=k,\
               \beta t-k>\beta j-Q_j(x)\quad(0\le j<t)\},\\
    R&=2^t3^{-k},\quad h(t,k)=\log R,\quad
                            e(u)=\exp(2\pi i u).
 \end{split}
$$
The cell contains positive integers. For a nonempty one
$h(t,k)\asymp t$ and $z-C_\beta\le x/R\le z$ throughout.
Allow any interval I and either endpoint convention.
For $|\xi|\le R/2$,
$$
 \boxed{\displaystyle
  \left|\frac1R\sum_{x\in A_z(t,k),\,x/R\in I}
                     e(\xi x/R)\right|
    \ll \frac{1}{\sqrt{1+t}\sqrt{\log(2+|\xi|)}}.}                \tag{1}
$$
All constants are uniform, including in z.

This is the **finite** linear-phase version with local
clock normalization of [FOURIER](../renewal/FOURIER.md).
We use its exact two external inputs, local progression
comparison at exponent 4 and counted fusion with shifted and
affine inputs, with the references and dependencies there.
We also use [TAO (1)](../harmonic/TAO.md) and the strict row
bounds in [MOMENTS](../renewal/MOMENTS.md).
For a single finite row the factor $(1+t)^{-1/2}$ has to be
present even for frequencies comparable to the whole grid.
One must keep a single-cell estimate and a sum over clock
pairs at the same time. In §5 this yields compactness of
**exact integer sum** histograms as the inputs grow.

## 1. Two norms on a strip

For $B\ge1$ use the norm
$$
   \mathcal N_B(V)=\sum_{B\le h(t,k)<B+1}|V_{t,k}|
                  +\sqrt B\max_{B\le h(t,k)<B+1}|V_{t,k}|.
$$
Unless specified, only nonempty cells are used in these
norms. There are $O(B)$ clock pairs on a strip. Write
$F=F_{t,k}=\mathbf1_{A_z(t,k)}$ on all integers using
zero on nonpositive arguments. We have
$$
       \mathcal N_B\left(R^{-1}\sum_x F(x)\right)\ll1
$$
by [MOMENTS (4)](../renewal/MOMENTS.md) or the calculation
in [BARRIERS §1](BARRIERS.md), summing the decay in
$|k-t/2|/\sqrt t$ on this strip. The contribution of
$|k-t/2|>\epsilon t$ to this norm is $O_D(B^{-D})$
for all D with fixed $0<\epsilon<(\beta-1/2)/4$.
Use **central** pairs satisfying $|k-t/2|\le\epsilon t$
in (2)–(4) below.

For $m=\lfloor c B\rfloor$ with a sufficiently small
absolute $c>0$ and any set E of residues modulo $2^m$,
$$
 \mathcal N_B\left(R^{-1}
      \sum_{x\bmod 2^m\in E}F(x)\right)\ll |E|/2^m.               \tag{2}
$$
Indeed apply the proof of FOURIER (4), keeping also
its estimate for each pair. At a fixed residue of x
with $Q_m=u$, the values $T^m x$ run injectively in one
class modulo $3^u$ within the suffix cell of indices
$t-m,k-u$ and scale $R'=R3^u2^{-m}$. Here
$\log R'\asymp B$. The progression estimate there gives
for this one residue
$$
 R^{-1}\#\{\text{contributing }x\}
 \ll 2^{-m}
       \left(\frac{|A_z(t-m,k-u)|}{R'}+B^{-4}\right).
$$
To recall the hypotheses, the suffix cell lies in an
interval of length $O(R')$ and its final score
$\beta(t-m)-(k-u)\gg B$. On pieces of length
$\lfloor e^{c_1 B}\rfloor$, for sufficiently small
$c_1>0$, membership is readable from the state and grade
after one quarter of the binary log length rounded down.
Enlarge the last piece if needed. Take c small enough
after $c_1$ that $3^m$ lies in the permitted range
in the progression comparison. This proves the estimate.
For fixed m,u the suffix pairs lie without repetition
in another strip of width one. Thus the bound at the
start of this section applies to them with **both**
norms. Sum over the residues to get (2).

For $1\le D\le e^{B/2}$ integral,
$$
 \mathcal N_B\left(R^{-1}\sum_x |F(x+D)-F(x)|\right)
                          \ll (1+\log(2+D))/\sqrt B .            \tag{3}
$$
If $D=3\cdot2^d$ for $0\le d\le m/2$ then, separately
for each $0\le r<D$,
$$
 \mathcal N_B\left(R^{-1}
    \sum_{b\ge1}|F(Db+r)-F(Db)|\right)
                          \ll 2^{-d}(1+d)/\sqrt B .              \tag{4}
$$
The arguments are those of FOURIER (5)–(6) with (2).
At central grades membership on positive inputs depends
only on $(Q_m,T^m)$. For the shifted pair the failure
of these two coordinates to match depends only on the
residue modulo $2^m$, since matching counts give equal
affine slopes there. Its fraction is
$O((1+\log(2+D))/\sqrt B)$ by counted fusion. Apply (2)
to each arm, translating the bad classes, and allow
$O(D/R)$ per pair for straddling zero. For (4), after
d steps the two states are $3^u(3b)+v$ and $3b$ with
counts u and zero, where $u=Q_d(r)$, $v=T^d r$
using $T(0)=0$. The affine formula gives
$0\le v\le4\cdot3^u$. Apply affine counted fusion in
the remaining $m-d$ steps to binary Haar input $3b$.
For each of the two original arguments the residue
conditions modulo $2^m$ now have proportion
$O(2^{-d}(1+d)/\sqrt B)$ because the low d digits
were specified. Use (2).

## 2. A frequency at an initial boundary and above it

Write
$$
   w(x)=\mathbf1_I(x/R)e(\xi x/R),\qquad
        M_{t,k}=R^{-1}\sum_x F(x)w(x).
$$
We can assume $|\xi|$ large, by the initial strip bound.
Take $H=\log|\xi|+C_0$ with $C_0$ an absolute sufficiently
large constant, and $s=B-\log|\xi|$ on each strip.
On the strips $H-1\le B\le H+1$,
$$
                         \mathcal N_B(M)\ll H^{-1/2}.             \tag{5}
$$
Indeed $|\xi|/R$ is bounded away from both zero and one
by fixed constants there. Apply summation by parts with
(3) at shift one, using bounded exponential partial sums
even after the interval cutoff. Also, **at an individual
output** with $\log R<H$, $|\xi|\le R/2$, the same
argument gives $|M_{t,k}|\ll1/(1+t)$, since the second
part of $\mathcal N_B$ gives the additional square root.
The noncentral pairs here and below are covered by the
arbitrarily rapid strip tail from §1.

For $B\ge H-1$ and every P we claim
$$
 \begin{split}
 \mathcal N_B\left(R^{-1}\sum_x d_3(x)F(x)w(x)\right)
                              &\ll_P (1+s)^{-P} B^{-1/2},\\
 \mathcal N_B\left(R^{-1}\sum_{x\equiv2\ (3)}
                   F(x)(w(x-1/2)-w(x))\right)
                              &\ll_P (1+s)^{-P} B^{-1/2},
 \end{split}                                                       \tag{6}
$$
where $d_3(x)=3\mathbf1_{x\equiv2\bmod3}-1$.
For the second bound, shifting the interval costs at most
two points per pair. The other difference has a factor
$O(e^{-s})$. When $s>B/2$ this suffices alone.
Otherwise sum by parts along progressions with a common
step D divisible by three and comparable with $e^s/10$,
chosen so that $|D\xi|/R$ stays between two positive
constants below $1/2$ over the whole strip.
The partial sums along each progression are bounded
uniformly, and (3) bounds the total variation cost.
Here $D\le e^{B/2}$. This proves the second line.

For the first bound let
$d=\lfloor\min(m/2,s/(4\log2))\rfloor$ and $D=3\cdot2^d$.
Thus $1+d\asymp 1+s$ and $D\ll e^{s/4}$.
Freeze w at each starting point $Db$, denoting the
blockwise result by $w_0$. The block at zero is negligible.
In every other positive block group $0\le r<D$ by
$\ell=(Q_d(r),T^d r)$. The sums $c_\ell$ of $d_3(r)$
over these labels satisfy
$$
        \sum_\ell c_\ell=0,\qquad
        \sum_\ell|c_\ell|\ll_N D(1+d)^{-N}
$$
by TAO (1) with the grade kept, allowing the single
nonpositive point separately. For central pairs F is
constant within each label in the block, since d early
steps suffice to read it. For representatives $r_\ell$
the block thus contributes
$$
    w(Db)\sum_\ell c_\ell
             \big(F(Db+r_\ell)-F(Db)\big).
$$
Apply (4) separately per representative and then use
the bound on the sum of absolute coefficients.
This proves the first line for $w_0$.

To restore w put $G(x)=D^{-1}\sum_{j<D,\,j\ge0}F(x+j)$.
Against $F-G$ use $|w-w_0|\ll De^{-s}$ and (3)
averaged over the shifts. The at most two blocks meeting
interval boundaries cost $O(D/R)$ per pair and are
negligible. For G itself the partial sums of both
$d_3w$ and $d_3w_0$ are bounded. For w this follows by
expanding $d_3$ into the two nonconstant characters
modulo three, and for $w_0$ by complete blocks of zero
sum. Summation by parts costs the total variation of G,
which equals $D^{-1}\sum_x|F(x+D)-F(x)|$. Both costs
meet the first bound of (6). This proves (6), including
its single-cell term.


## 3. Propagating to a prescribed pair of clocks

For all integer grades, with zero outside the valid
range, put $M^+_{t,k}=\mathbf1_{h(t,k)\ge H}M_{t,k}$.
For $t\ge1$ let
$$
     E_{t,k}=M^+_{t,k}
            -\tfrac12(M^+_{t-1,k}+M^+_{t-1,k-1}).
$$
On a strip $B\le h(t,k)<B+1$ including **all**
cells where E may occur,
$$
        \mathcal N_B(E)\ll_P
                 H^{-1/2}(1+|B-H|)^{-P},\qquad B\ge H-1.         \tag{7}
$$
There is no contribution for $h(t,k)<H-1$.
Indeed both changes of h on prepending a bit have
magnitude below one. For a valid child the even parent
gives exactly half of its M, and the odd parent gives
half of its M plus one half the first error in (6)
and three halves the second at that parent. This follows
from sending $x\equiv2\bmod3$ to $(2x-1)/3$, changing the
normalized position from $x/R$ to $(x-1/2)/R$. For a
child excluded by the full-length strict condition the
only possible contributions require a parent grade at
least $\beta(t-1)-1$ and cost arbitrarily small inverse
powers of B. Where the truncation at H changes a parent
term use (5), covering the parent range $[H-1,H+1]$
by the strips indicated there. This proves (7).

Since $M^+_{0,0}=0$, exact iteration gives
$$
       M^+_{t,k}=\sum_{j=1}^t\sum_l \pi_{t-j}(k-l)E_{j,l}
$$
with fair binomial probabilities. Write $B_*=h(t,k)\ge H$.
For $B_*\le4H$, (7) gives a pointwise bound
$O_P(H^{-1}(1+|B-H|)^{-P})$ per source on each strip.
The binomial probabilities cost a bounded sum over sources
within one strip. Indeed this is bounded by the expected
visits of a walk with steps $\log2,\log2-\log3$ of positive
mean to an interval of length one. After its first entrance
the probability of another visit m steps later is bounded
by $\Pr(\text{displacement in m steps}\le1)$, exponentially
small in m by a Chernoff bound. Thus $|M^+_{t,k}|\ll1/H$.

For $B_*>4H$ the total absolute source mass from
$h(j,l)>B_*/2$ is negligible by (7) with large P.
Every contributing source below that height has
$t-j\ge B_*/(2\log2)$ since the increases in h are at
most $\log 2$. Here use the binomial maximum
$O(B_*^{-1/2})$ and the total stripped source mass
$O(H^{-1/2})$ of (7), using its **sum** term.
Both ranges give $|M_{t,k}|\ll(B_*H)^{-1/2}$.
With (5) for the lower range this proves (1).

## 4. Tail of the fourth powers

Fix a compact subinterval of $(0,\infty)$ for $R/X$,
where X is a large integer. Use the measure
$$
        \lambda_X=\frac{\sqrt{\log X}}{X}
                \sum_{\substack{x\in A_z(t,k)\\x/X\in I'}}
                       \delta_{x/X},\qquad I'\subset[0,1]
$$
for any interval $I'$. All forthcoming bounds are uniform
over the choices in this class, with constants allowed to
depend on the fixed compact range. Its total mass is bounded.
Take the Fourier transform with $e(\xi x)$.
By (1) for the rescaled interval,
$$
    |\widehat\lambda_X(\xi)|\ll(\log(2+|\xi|))^{-1/2}
                                      \qquad(|\xi|\le X/2).      \tag{8}
$$
For $1\le K\le 2X$ we also have
$$
               \sum_{|j|\le K}|\widehat\lambda_X(j/4)|^2
                                         \ll\sqrt{\log(2+K)}.     \tag{9}
$$
Indeed for $K\le e^{c t}$ with sufficiently small $c>0$,
on the partition into intervals of length $1/K$
the sum of squared masses of $\lambda_X$ is at most
$O(K^{-1}\sqrt{\log(2+K)})$ by [MOMENTS (5)](../renewal/MOMENTS.md)
for the finite strict displacement measures and $p=2$.
The change $x/X=(R/X)(z-b)$ from displacement b changes
lengths by bounded factors. Use the Fejér kernel of order
$\lceil2K+2\rceil$ and period four, whose Fourier weights
on this range are at least $1/2$ and which is bounded on
$[-1,1]$ by $O(K/(1+K^2 x^2))$. Grouping the double
integral by mesh displacement and applying Cauchy–Schwarz
gives (9). For $K>e^{c t}$ use Parseval on the grid of
size $4X$, allowing one repeated frequency. The bound is
$O(\sqrt{\log X})$ by the bounded total mass and the
single atom size, sufficient since $t\asymp\log X$.

On each range $2^l\le\log(2+|j|)<2^{l+1}$ in
$-2X\le j<2X$, (8) bounds one square by $O(2^{-l})$
and (9) sums the other at cost $O(2^{l/2})$. Hence
$$
        \sum_{\substack{-2X\le j<2X\\|j|\ge T}}
                 |\widehat\lambda_X(j/4)|^4
                                  \ll(\log(2+T))^{-1/2}.         \tag{10}
$$

## 5. Exact integer sums

Take any two measures $\lambda_X,\lambda'_X$ as in §4
with independent choices of cells. On $0<v\le4$ let
$$
 f_X(v)=X(\lambda_X*\lambda'_X)
                    (\{\lceil Xv\rceil/X\}).
$$
These histograms form a relatively compact family in
$L^2(0,4)$ as $X\to\infty$.
To see this take a subsequence where both measures converge
weakly on $[0,1]$. At each fixed j the products of the
two Fourier coefficients at $j/4$ tend to the corresponding
product for the two limits. The sum of squares of the
products on $-2X\le j<2X$ has uniformly small tails, by
(10) and Cauchy–Schwarz. Thus for the limiting measures
their convolution has square-summable coefficients and
an $L^2$ density on the circle of length four. There is no
wrap-around ambiguity since the convolution is supported
on $[0,2]$ and has no atoms. By discrete Parseval,
$$
         \|f_X\|_2^2
             =\tfrac14\sum_{-2X\le j<2X}
                 |\widehat\lambda_X(j/4)\widehat\lambda'_X(j/4)|^2
$$
tends to the squared norm of this density. Since at each
fixed frequency the histogram coefficients also converge
to those of the density, this is strong $L^2$ convergence.
In particular there is no need to widen the test at an
integer sum by even a single neighboring value.
