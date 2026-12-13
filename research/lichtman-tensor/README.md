# Iterated projection on the folded odd orbit

[Simultaneous rotations](Many.md) proves a separate proposed extension of
[Three](../lichtman-traces/Three.md) to arbitrary fixed arity. It uses
a degree count on minors and a periodic algebraic subvariety.
[Systems](Systems.md) treats many simultaneous polynomial equations.
[Synchronization](Synchronization.md) then compares arbitrarily many
ordinary Collatz dates through traces of any fixed odd power.
[Three translated traces](Coincidences.md) remove every reference
height for repeated comparisons. They detect two parity mismatches
between arbitrary launches, and force a periodic finite word at
sufficiently frequent modular returns.

[Five differences](AXES.md) gives a period exponent below **0.3797** even with a vanishing proportion of visits above the fourfold range.
[A shifted octave](TAIL.md) puts a positive fraction above **3.516**
times the minimum, conditional on the cube-root lower period exponent.

**PROPOSED, written argument with integer certificates.** Take the odd
Collatz recurrence $2^{a_i}x_{i+1}=3x_i+1$ on positive odd integers, with
$a_i\ge1$. This is the odd subsequence of the shortcut map
$T(2x)=x,\ T(2x+1)=3x+2$. For a primitive cycle denote by $s$ the minimum
and by $p$ the least odd period. We study the range $x_i<4s$ for all $i$.
The general cycle and escape problems remain open.

Fix $\lambda=0.43565$, write $\gamma=\log_2 3$, and use
$Q=3^n$, $e(t)=\exp(2\pi i t)$. Take a mechanical calendar
$B_i=\lfloor u+i\gamma'\rfloor$, $0\le u<1$,
$\gamma'=\gamma+O(e^{-cn})$ for any fixed $c>0$.
Pair each winding one with the following two to form an R of length
two. Remaining twos are singletons T. Use digit choices $0,2,5$ on R
and $0,1$ on T or an incomplete final one. For a letter beginning at i
of length j put
$$
 d_i=3^{n-i-j}2^{B_i-B_n}\pmod Q,\qquad
 W(k)=\prod_i\left|\sum_{z\ {\rm on\ letter}\ i}e(kd_i z/Q)\right|.
$$
All inverse powers inside congruences use modular inverses.

For every interval J of $K\asymp Q^{1-\lambda}$ consecutive integers,
our simultaneous estimates are
$$
 \frac{1}{K}\sum_{k\in J}W(k)\ll Q^{0.21782},\qquad
 \frac{1}{K}\sum_{k\in J}W(k)^2\ll Q^{0.5642}.                    \tag{1}
$$
The constants in the exponents clear **both** $2\alpha<\lambda$
and $\beta<1-\lambda$. These strict comparisons matter in the
following application.

For a hypothetical sequence of primitive cycles with
$p^{5/2}\le s\le p^{3+o(1)}$, $s\to\infty$ and all odd states below
$4s$, take
$$
 n=\lfloor\lambda^{-1}\log_3 p\rfloor,\quad
 K=\lfloor Q/(100p)\rfloor,\quad
 A=2s/Q,\quad U=\lceil32 AK/p\rceil,\quad
 D(t)=\sum_{1\le k<K} W(k)e(t\log_2 k).
$$
There is a calendar of slope $\gamma'=\sum_i a_i/p$ for which
$$
                 \sum_{m=1}^{2U}|D(mp)|^2\gg K^2p/n^3 .          \tag{2}
$$
Neither the zero mode $|D(0)|^2$ nor all the same-index terms
summed over the modes can supply this order. The conclusion uses the
**absolute** weights W and no continuous shift in the modes.
[Previous work](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/NEAR_RANK.md)
got this version up to $s\le p^{23/8+o(1)}$.
The statement here keeps the displayed numerical range as an
explicit hypothesis. It makes no assumption on the validity of an
irrationality-exponent announcement.

## 1. Arithmetic input

The new part is an **iterated** version of the projection from
[PR 237](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/PROJECTED.md).
The only outside arithmetic estimate needed for (1) is the classical
rational S-adic Subspace Theorem at $2,3,\infty$ in the form proved in
[PR 234, SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md).
Here is the precise consequence used below.

Partition the n dates into boundedly many intervals $[i,j)$. Write
$M_{ij}=3^{j-i}$. On each interval choose an integer $C_{ij}$ with
$|C_{ij}|\ll n M_{ij}$ and require
$$
 H\equiv\sum_{[i,j)}3^{n-j}2^{B_i-B_n} C_{ij}\pmod Q,
                       \qquad |H|\ll Q^\lambda .                  \tag{3}
$$
Suppose that intervals of total length at least $\lambda n-O(1)$
have their carries prescribed. Then there are only $Q^{o(1)}$
lists of H and all the remaining **integer interval carries**.

Indeed, each interval carry is realized by errors of size $O(n)$
in $2^{B_{i+1}-B_i}y_{i+1}=3y_i+e_i$. Read from the newest date
backwards, using $-1,0,1$ to match the next residue modulo three,
and put all the remainder at the first date. At each step division
by three and the bounded discrepancy of B show the first error
costs $O(n)$. Make the same choice for every prescribed carry.
Equation (3) gives integral states when starting backwards at H.
For any fixed $\epsilon>0$, two lists with
$n^3<|H-H'|\le Q^{\lambda-\epsilon}$ give a difference trajectory
with initial magnitude at most $Q^{\lambda-\epsilon/2}$ for large n,
all states nonzero and zero errors on the prescribed intervals.
Here every partial slope in either direction is bounded above
and away from zero, so the cumulative discrepancy is $O(n^2)$.
This contradicts SHORT_BLOCKS §1 with a parameter strictly between
$\lambda-\epsilon/2$ and $\lambda$. Cover the range of H by
$O(Q^\epsilon)$ intervals to leave $Q^{o(1)}$ choices. For each
fixed H, reduction from the newest interval determines each
successive interval carry modulo $M_{ij}$, with only $O(n)$ lifts.

## 2. A recursive inequality

There are three sorts of intervals in (3).

* A **fixed interval** has carry zero. Their total length is Z.
* A **free interval** has arbitrary integer carry of the indicated
  size, with nonnegative weight at most a fixed constant.
* A **weighted interval** is tiled by blocks of bounded length.
  Each block of length h has finitely many integer digits d with
  nonnegative weight $v(d)$, all bounded independently of n.
  Its envelope is a nonnegative even function f on $\mathbb Z/3^h$,
  satisfying $\sum_{d\equiv x\bmod 3^h}v(d)\le f(x)$.
  The overall carry on $[i,j)$ is the sum over its blocks $[l,l+h)$
  of $3^{j-l-h}2^{B_l-B_i}d_l$. Its weight is the product of digit weights.

The weight on H is bounded and nonnegative. Let the total length of
weighted intervals be T. For a fixed rational $0<r<1$ suppose
$$
                         Z+rT=\lambda n+O(1).
$$
There are only boundedly many intervals and types of blocks. On
each subinterval of a weighted interval assume the number of
blocks of each type is its length times a fixed density up to
$O(1)$, with the same densities throughout. In applying the
estimate we split intervals only at block boundaries.

For a finite sequence of rational numbers $u$ in $(0,1)$ use the
following price in bits **per block**, with logs here in base two.
For an empty sequence put
$$
 C_r(f;\varnothing)=r\log\sum_x f(x)^{1/r}.
$$
For a first entry u and remaining sequence V put
$$
 t=\frac{2r}{1+u},\quad 0<t\le1,\qquad
 C_r(f;u,V)=\frac{t}{2}
     C_u\left(f^{1/t}*f^{1/t};V\right),                           \tag{4}
$$
where $*$ is ordinary unnormalized convolution on the block group.
Each t in the recursion must satisfy the indicated restriction.
For the weighted count S of (3), we claim
$$
              \log S\le \sum_{\rm weighted\ blocks} C_r(f;V)+o(n).
                                                                    \tag{5}
$$
Zero weights or an empty sum may be omitted. All fixed interval,
type, length-discrepancy and size bounds are allowed in the $o(n)$.

### Base and selection

To select a rational fraction $a/b$ of the weighted dates, cut each
weighted interval into b consecutive parts of equal length up to
$O(1)$ at block boundaries. Use all b cyclic choices of a consecutive
parts, synchronously in every interval. In each selection use weights
$$
 v(d) f(x)^{b/a-1}\quad\text{on selected blocks},\qquad
 v(d)/f(x)\quad\text{elsewhere},\qquad x=d\bmod 3^h .
$$
Terms of weight zero can always be removed. Each original product is
the geometric mean of the modified ones. Hölder reduces the estimate
to each selection separately. Every unselected interval is now free
at bounded cost. In fact for a prescribed carry residue modulo three
to the length of that interval, the last digit's residue is specified.
Its total normalized weight is at most one. For each choice subtract
and divide by the modulus of this block, proceeding through the interval.

For the base case select the fraction r. For fixed actual selected
digits the selected and fixed intervals together reach the length
required by §1. Sum the resulting $Q^{o(1)}$ bound over all selected
digits. Every block type is selected with the required proportion up
to $O(1)$ occurrences. This proves the empty-sequence case of (5).

### Induction

Select the fraction t from (4). Split the selected intervals into
two groups A and B of lengths $tT/2+O(1)$ each, splitting one
interval at a block boundary if needed. The proportions of every
type in the two groups differ by $O(1)$ blocks. Majorize H and
each free integer carry by a constant times a triangular weight
$(1-|x|/R)_+$ with integer R at least twice its previous bound.
After pushing forward to the group of (3) their Fourier transforms
are nonnegative, since each unscaled weight is an autocorrelation
of an interval up to normalization.

Fourier inversion and Cauchy against the product of these
nonnegative transforms bound the weighted sum at zero by the
geometric mean of two sums. In one sum keep A twice, with opposite
signs, and set **all of B to zero**. In the other reverse the roles.
This is the identity behind the estimate
$|\int F_A F_B\,d\mu|^2\le\int |F_A|^2\,d\mu\int |F_B|^2\,d\mu$.
In the first sum take the difference of the two digits on each
block of A, with the product weights summed over representations.
Its envelope is bounded by $f^{1/t}*f^{1/t}$ by evenness. Sizes
remain bounded at any fixed depth. The old free intervals stay free
and all previously fixed intervals stay fixed. Crucially the new
parameters satisfy
$$
 Z'=Z+tT/2+O(1),\quad T'=tT/2+O(1),\quad
                    Z'+uT'=Z+rT+O(1).
$$
Thus the induction hypothesis with parameter u applies to the new
sum, including its **original** H bound and every previous free
interval. The same argument works for B. These estimates give (4)
and (5). No independence or uniformity of the arithmetic carries
after the first Cauchy step is required.

## 3. Fourier projection and numerical bounds

The block placement is important. The words 11, 222, 22122 and
1212121 are impossible on the mechanical winding string for large n
by summing the windings. Up to bounded ends, between consecutive T's
are two or three R's. Reserve the last two preceding R's for every T.
The resulting blocks are **RRT and RRTR**, of lengths 5 and 7
respectively. Their counts on any interval of m dates are
$(7\gamma-11)m+O(1)$ and $(8-5\gamma)m+O(1)$, by total length
and the number $(2\gamma-3)m+O(1)$ of singletons. Drop any incomplete
end blocks, paying a bounded factor.

The internal mask of a block $[l,l+h)$ is
$$
 G(z)=\left|\sum_{a\in E}e(az)\right|,\qquad
 E=\left\{\sum_{i\ {\rm in\ block}}
       3^{l+h-i-j}2^{B_i-B_l}z_i\right\}.
$$
Here j is the length of the letter starting at i. The values in E
are distinct modulo $q=3^h$ by reading the newest letter first.
For either power of G use a real even trigonometric polynomial
majorant with the absolute Fourier coefficients in each class
modulo q summing to at most $f(x)$. For $G^2$ use equality and
$f(x)=\#\{a,b\in E:a-b\equiv x\bmod q\}$.

For either moment majorize its interval sum by the weighted sum over
all integers k with weight a constant times
$\operatorname{sinc}^2((k-k_0)/(2K))$, where $k_0$ is the center
and $\operatorname{sinc}(v)=\sin(\pi v)/(\pi v)$. This weight is
bounded below on J. Expand the block majorants and apply Poisson
summation. The frequency contributed by a block of digit d equals
$3^{n-l-h}2^{B_l-B_n} d/Q$ with the numerator read modulo Q.
The sinc square forces the sum of these numerators to equal
$H\bmod Q$ for some $|H|\ll Q/K$, with weight $O(1)$ after division
by K. Taking absolute values gives (3), where $r=\lambda$,
$T=n+O(1)$ and dropped ends have zero carry. The fixed, finite
majorants below make every digit bounded.

For G, put $M=256q$, $\bar a=|E|^{-1}\sum_{a\in E}a$ and
$$
 d_0=5M^{-2}\sum_{a\in E}(a-\bar a)^2,\qquad
 g_j=\frac1M\sum_{i=0}^{M-1}G(i/M)e(ij/M).
$$
The piecewise linear periodic interpolant of the M samples plus
$d_0$ majorizes G. To see this, interpolate the complex sum after
centering its exponents at $\bar a$. Its second derivative is at most
$4\pi^2\sum(a-\bar a)^2$ in magnitude, and the interpolation error
is at most $1/(8M^2)$ times this bound. Apply the triangle inequality.
The periodic interpolant has Fourier coefficients
$g_j\operatorname{sinc}^2(j/M)$ by the triangle kernel. The squared
sinc factors sum to one on each class modulo M by Parseval.
Truncate the absolutely convergent series symmetrically with
uniform error below $10^{-8}$ and add that error. Thus an envelope
for a finite polynomial is
$$
 f(x)=\sum_{0\le j<M,\ j\equiv x\bmod q}|g_j|
                    +1_{x=0}(d_0+10^{-8}).
$$

Use (4) with the two rows of parameters below. All entries u are in
thousandths. The two costs shown are individual upper bounds in
bits, rounded out.

| Power | Sequence | RRT | RRTR | Exponent in base Q |
|---|---|---:|---:|---:|
| 1 | 541, 523, 491, 434, 315 | 1.735801 | 2.402680 | 0.21782 |
| 2 | 352, 353, 346, 326, 264 | 4.514997 | 6.201424 | 0.5642 |

The exponent is bounded by the block count weighted sum divided
by $\gamma$, strictly below the stated bounds to absorb $Q^{o(1)}$.
This proves (1).

### Replay

Run from this directory with Python 3 and assertions enabled.

~~~sh
python3 -B check_projection.py
~~~

The [certificate](check_projection.py) uses only integers and
fractions for all decisions. It adapts the integer FFT proof of
[NEAR_RANK §3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/NEAR_RANK.md).
In units of $10^{-23}$ each component of the primitive root has
error below two by Machin's formula and alternating Taylor series.
The root table has Euclidean error below $10M$ by induction.
Sample magnitudes err by at most $1+10M|E|$ units. A normalized
FFT layer adds at most $2+10M(|E|+1)$ units since its input has
magnitude below $|E|+1$. Round all final magnitudes up with these
allowances and symmetrize by taking the larger bound in opposite
classes.

At every recursive stage normalize f by its maximum, charging its
logarithm with the current block-size factor. This follows from
positive homogeneity of $2^{C_r}$, also immediate from (4).
On $[0,1]$ round the exponent **down** to 36 fractional binary
places and round every root and product up with denominator
$2^{70}$. Pack nonnegative integers in a radix larger than the
total mass of the squared polynomial before convolution. For a
logarithm, normalize to $[1,2]$, successively square and divide by
two if necessary, rounding up throughout. The remaining normalized
logarithm is at most one. The final division by $\gamma$ is checked
at both endpoints using integer powers, since the expression is
affine in $1/\gamma$.

## 4. The nonzero modes

We include the transfer from (1) to (2) to make explicit which parts
of the earlier [rank argument](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/NEAR_RANK.md)
remain needed. Lift each odd state x by its unique factor
$c\in\{1,2\}$ to $Y=cx\in[2s,4s)$. In order of increasing Y the
map $Y\mapsto(3Y+c)/2^b$ with output in the same octave is a
cyclic rank rotation. Indeed $3Y+c$ increases strictly and its
range has ratio less than two. The higher inputs of winding two
land below the lower inputs of winding one. The number of winding
twos equals $\sum a_i-p$, since the tag exponents telescope.
Primitivity forces a transitive rotation. In particular
$\gamma'-\gamma=O(1/s)$ by taking logarithms and
$$
             |Y_r-2s\,2^{r/p}|\le 4p
$$
for all large s. For the latter, $\log_2(Y_r/(2s))-r/p$ starts at
zero and changes along each chronological step by
$\gamma-\gamma'+\log_2(1+1/(3x))$, of absolute value
$\le1/(3s\log 2)$. Exponentiating gives the bound.

A length-n winding history has at most $n+1$ possibilities by
cutting its initial rank phase at wrap points. On a most frequent
history the paired tags $(c-1,c'-1)$ are among $00,01,11$, since
$a_i=b_i+\log_2 c'-\log_2 c\ge1$. Thus at least $p/(n+1)$
endpoint ranks belong modulo Q to a single translated digital sum
list with Fourier transform F satisfying $|F(k)|=W(k)$.
Use the negative sign in F. For a smooth nonnegative $\psi$
supported on $[-1,2]$ and one on $[0,1]$ put
$$
 f(x)=\frac{2}{K}\sum_{|k|<K}(1-|k|/K)F(k)e(kx/Q).
$$
By Fejér positivity, $f\ge0$ and $f(2s\,2^{r/p})\ge1$ at the
indicated ranks. The constant term is $O(Q^{0.5223}/K)=o(1/n)$
by counting the R and T choices. Consequently the average of
$\psi(r/p)f(2s\,2^{r/p})$ over integer r with divisor p is
$\gg 1/n$ even after removing the constant term.

Poisson summation in r leads for positive k to integrals
$\int\psi(u)e(Ak2^u-mpu)\,du$. Outside $m>0$ and
$|\log_2(Ak/(mp))|\le4$ these are
$O_j((Ak+|m|p)^{-j})$ for every j by integration by parts.
As A grows by a power of Q these tails are negligible. Use a smooth
cutoff one on $[-4,4]$ and zero outside $[-5,5]$ in
$z=\log_2(Ak/(mp))$. The remaining terms have $1\le m\le U$.
After changing variables $y=u+z$, each is
$e(mp z)(mp)^{-1/2}\Phi_{mp}(z)$ with
$\Phi_T(z)=\sqrt T\,\chi(z)\int\psi(y-z)e(T(2^y-y))\,dy$.
The compactly supported $\Phi_T$ and their first two derivatives
are uniformly bounded by the second derivative test, so
$|\widehat\Phi_T(v)|\ll(1+v^2)^{-1}$.

Fourier inversion followed by Cauchy with
$\sum_{m\le U}1/m=O(n)$ yields
$$
 \sum_{m=1}^U\int_{\mathbb R}
   \left|\sum_{1\le k<K}(1-k/K)F(k)e((mp+v)\log_2 k)\right|^2
          \frac{dv}{1+v^2}\gg K^2p/n^3.
$$
Majorize the m-sum by twice the triangularly weighted sum on
$|m|\le2U$. Upon expansion the resulting Fejér kernel at
$p\log_2(k/l)$ is nonnegative. Taking absolute values of all
coefficients yields the corresponding upper bound with $D(mp)$,
uniform in v. Now $|D(0)|^2\ll K^2 Q^{2\alpha}=o(K^2p/n^3)$ by
(1). By symmetry this proves (2). The diagonal summed over these
modes costs $O(UK Q^\beta)=o(K^2p/n^3)$ since
$Kp/U\asymp Qp^2/s\ge Q^{1-\lambda-o(1)}$.

**Open step.** An upper bound excluding this excess for the specific
multiples of p would rule out the indicated range of strict fourfold
cycles. The comparison with the same-index contribution does not
supply such an upper bound. The charged interval argument has no
input from the arithmetic tensor or abc preprints. It borrows
Lichtman's idea of using two descriptions of one sum, here the
original Fourier product and the successive weighted difference
sums. No finite-field weight bound is transferred to an integer orbit.

## Lean checks

[Projection.lean](Projection.lean) proves the finite translated
Cauchy inequality used in the recursion, including the convolution
identity for combining independent autocorrelation kernels. This
gives a direct proof of that step on any finite abelian group.
Choose the maps a and b as the carries of the two selected
groups, negating the second map. Take k to be the convolution of
the individual interval weights whose autocorrelations are the
triangular majorants on the free variables. The translate in
the theorem covers the fixed extra signs in [TAIL](TAIL.md).
[Tags.lean](Tags.lean) proves backward recovery in that calendar
and uniqueness of both regular words for a nonzero difference.

Tested with Lean 4.36.0 and Mathlib on the search path.

~~~sh
lean Projection.lean
lean Tags.lean
~~~

The files cover these finite lemmas only. They do not formalize
the Subspace Theorem, the entropy estimates, the numerical
certificates or the asymptotic conclusions.
