# Uniformly recovering ordinary paths from individual residue columns

**Explore · PROPOSED, source-qualified.** We prove an error estimate
simultaneous in the source modulus, the number of odd steps, the
endpoint and the total clock. The full conjecture corresponds to the
vanishing of a positive trace, with no comparison of time and modulus
in the limit. The critical trit law for the ordinary incoming operator
is recovered in a second version.

## 1. A finite rational matrix

For an odd positive integer $x$ set
$$
 x_0=x,\qquad 2^{g_i(x)} x_{i+1}=3x_i+1,\qquad
 x_{i+1}\text{ odd},\qquad B_n(x)=\sum_{0\le i<n}g_i(x).
$$
Write $Sx=x_1$ and $T(2a)=a$, $T(2a+1)=3a+2$. For an arbitrary odd
modulus $M\ge3$ let $I_M=\{1,3,\ldots,2M-1\}$. Use $r\in I_M$
for columns. For each word of $n$ positive integers $a_i$ in
**inverse** order write
$$
 s_j=\sum_{i=1}^j a_i,\qquad s=s_n,\qquad
 Z=\sum_{j=1}^n 3^{j-1}2^{-s_j}.
$$
Use rows $(y,s)$ where $y\in I_{3^n M}$, $s\le 7n/4$. For each word
of this total with $Z\equiv y\bmod 3^n$ put $u=2^s(y-Z)/3^n$.
By reversing the affine branches this is always a positive odd
integer, with $S^n u=y$ and $B_n(u)=s$. Form
$$
 D_{n,M}(y,s;r)=\sum_{\rm words}
   \frac{3^n2^{-s}}{y-Z}
        \left(\mathbf1_{u\equiv r\bmod M}-\frac1M\right).         \tag{1}
$$
The first indicator is equivalently
$Z\equiv y-3^n2^{-s}r\bmod 3^n M$. The case $n=0$ uses the
empty word and $s=Z=0$. There are no probabilities or infinite
series in (1).

On all positive odd columns $x$ and all positive odd endpoint
rows with nonnegative clock, define
$$
 E_n(\cdot;x)=\frac1x\mathbf1_{B_n(x)\le7n/4}\,
                      \delta_{(S^n x,B_n(x))}.
$$
Pad finite matrices by zero. For every $n\ge0$ and every odd $M$
as above we claim
$$
 \boxed{\begin{aligned}
   \sup_{r\in I_M}\|D_{n,M}(\cdot;r)-E_n(\cdot;r)\|_1
                     &\ll\frac{1+\log M}{M},\\
   \|D_{n,M}-E_n\|_{\rm HS}&\ll\frac{1+\log M}{\sqrt M}.
 \end{aligned}}                                                  \tag{2}
$$
All norms use counting measure. The first estimate retains a
genuine clock, not a time average. One may also group rows by
any deterministic function of the two coordinates. The error
order of the first bound cannot be reduced uniformly including
$n=0$, where each column loses exactly $M^{-1}\sum_{y\in I_M}1/y$.

An elementary alternative is $O((1+n+\log M)/M)$ for the
first bound, and $O((1+n+\log M)/\sqrt M)$ for the second.
Only the removal of the time factor requires the prior analytic
input below. The elementary alternative already proves the
trace conclusions of §4 when $n=o(\sqrt M)$.

## 2. Why the estimate is uniform

Every $x<2M$ has $S^n x<2M3^n$, since
$S^n x+1\le(3/2)^n(x+1)$ and the endpoints are positive odd.
Conversely any contributing source has
$x<2M2^{7n/4}$ by the formula for u. By uniqueness of forward
gaps, (1) is exactly the weighted sum of point masses
$$
 \sum_{x\ {\rm odd}}\frac{\mathbf1_{x\equiv r}-1/M}{x}
       \mathbf1_{S^n x<2M3^n,\ B_n(x)\le7n/4}\,
              \delta_{(S^n x,B_n(x))}.                          \tag{3}
$$
Peel off the mass at r. Up to height X the residual absolute
cost is $O((1+\log X)/M)$ for $X\ge2M$, by the harmonic series
on the progression starting at $r+2M$ and the centering term
on all odds. This proves the elementary bound. Take $X$ a
large fixed power of $M$ for the improved bound.

Here is the only analytic input for the improvement.
[PR 237, Progressions (1)][progressions] implies, for any fixed
$L$, an error $O((\log H)^{-L})$ in counting sum norm between
the laws on an interval of $H$ consecutive positive integers
and on a specified class modulo $M$, when $M\le H^{\delta_L}$
for a sufficiently small fixed $\delta_L>0$. Use its extra marks
consisting of initial binary valuation, next odd endpoint after
$\lfloor(\log_2 H)/32\rfloor$ odd steps from the initial odd
part, and the total gap to that endpoint. To apply (1) choose
the shortcut horizon large enough there, then forget it.
The stated exponent follows by making $\log(u/R)$ in that
result sufficiently large. We inherit the full proof dependencies
of that manuscript. Compare the sublinear trit range proved in
[TritMix](../geometry/TritMix.md) and the sum-norm starting
bands in [PR 246, Increments §3][increments].

On a dyadic interval $[U,2U)$ above X which can contribute,
$\log_2 U\le1+\log_2 M+7n/4$. Thus for X a sufficiently
large power of $M$ one has $\log_2 U\le 4n$. Partition it into
intervals of comparable length $H\asymp U/(\log U)^4$.
One may take lengths differing by at most one. Then
$M\le H^{\delta_4}$ and the observed odd-step count in the
preceding paragraph is at most n. Retain only binary valuation
zero. The complete pair $(S^n x,B_n(x))$ on odd starts and
both restrictions in (3) are functions of the retained data
by deterministic continuation. Hence on each interval the
**unweighted** signed array costs
$$
                    O\left(\frac{H}{M(\log U)^4}+1\right)
$$
in sum norm, including the rounding of the number of class
members. Freeze $1/x$ on each interval. The error costs at most
$O(H/U^2)$ times the unsigned count $O(H/M+1)$. Summing,
the octave costs $O(1/(M(\log U)^4)+(\log U)^4/U)$.
This is summable above X at cost $O(1/M)$ uniformly in n.
The Hilbert–Schmidt estimate follows by squaring the column
bounds and adding $\sum_{x\ge2M}x^{-2}=O(1/M)$.

The same proof allows a fixed finite list of sums of integer
functions of the gaps bounded in absolute value by one plus
the gap, using the corresponding marks of Progressions. Raise
the fixed power defining X so the allowed number of marks
in that result covers the list. The implied constant can
depend on its size. The exact time and endpoint alone are
used below.

## 3. The pure trit transfer

Take rows at **all** clocks. Replace $y-Z$ in (1) by $y$, and
call the resulting matrix $D^0_{n,M}$. Replace $E_n(\cdot;x)$ by
$$
 E_n^0(\cdot;x)=\frac{w_n(x)}x\,\delta_{(S^n x,B_n(x))},\qquad
 w_n(x)=\frac{3^n x}{2^{B_n(x)}S^n x}
      =\prod_{i<n}\frac{3x_i}{3x_i+1}\le1 .
$$
The same estimates (2) hold. To verify this first discard
$s>8n+8\lceil\log_2 M\rceil=:s_*$. The cost for one column
is at most
$$
   (1+\log(2M3^n))3^n 3^n(2/3)^{s_*}=O(1/M),
$$
since under independent gaps of probabilities $2^{-a}$ the
moment of $(3/2)^s$ is $3^n$. This also bounds the cost of
any excluded atom of $E_n^0$ at $r\in I_M$ by positivity of
its uncentered word. Now $x<2M2^{s_*}$, so the elementary
argument applies. On the large octaves in §2 use $\log_2 U\le
12n$ in place of $4n$, still sufficient. Through the first
$l=\lfloor(\log_2 H)/32\rfloor$ odd steps, the weight $w_l$
may be replaced by one at negligible cost outside $B_l>4l$.
Indeed on $B_l\le4l$ every departure has size at least
$U2^{-4l}$, so $1-w_l\ll l2^{4l}/U$. The discarded starts
have fewer than $l+1$ odd departures in the first $4l+1$
shortcuts or the next odd date is just beyond the cutoff.
More precisely on odd starts $B_l>4l$ implies at most $l$
ones in departure positions $0,\ldots,4l$. This has
exponentially small proportion in l by the parity permutation
on each complete binary period and the binomial tail. In a
fixed odd class the periods run over all binary residues too.
One remainder period costs $O(2^{4l+1})$ counts in either law,
negligible for the chosen large power X. All remaining weights
$w_{n-l}(S^l x)$ are known from the marks, so the argument
of §2 goes through. For $n=0$ no tail need be discarded.

For $M=3^m$, forgetting the clock now gives the matrix
$$
 \frac{K^n(\mathbf1_{r\bmod M}-1/M)(y)}{y}
$$
on the first positive odd period, where $K$ is precisely
the operator in [TritBoundary](../geometry/TritBoundary.md).
The estimates above prove a uniform **ordinary** column law.
The strong Haar Gram estimates in [PR 237, Dispersion][dispersion]
and [Spectrum][spectrum] have different normalization. They
do not bound the individual ordinary contributions by their
Haar averages.

## 4. Operator limits and the gap

For the matrix (1) the Gram matrices $D_{n,M}^*D_{n,M}$ converge
in trace norm as $n,M\to\infty$ in **any relative order of growth**.
The limiting matrix on odd positive starts is
$$
 \mathcal G(x,x')=
 \frac{\mathbf1_{\text{both fail}}}{xx'}\,
 \mathbf1_{\exists j:\ (S^jx,B_j(x))=(S^jx',B_j(x'))}.           \tag{4}
$$
If the clock was forgotten in (1), omit its equality in (4).
In both cases
$$
        \lim_{n,M\to\infty}\|D_{n,M}\|_{\rm HS}^2
                    =\sum_{x\ {\rm odd,\ fails}}x^{-2}.         \tag{5}
$$
Here failure means never hitting 1. For a failure
$B_n(x)\le n\log_2(10/3)+\log_2 x$, by telescoping the step
ratios and using $x_i\ge3$. Since $(10/3)^4<2^7$, the cutoff
eventually holds. For a start reaching 1, $B_n(x)=2n+O_x(1)$,
so it eventually fails the cutoff. Equality of the two
endpoint labels persists with n. This proves entrywise
convergence for $E_n^*E_n$. Uniformly truncate columns at X
with squared Hilbert–Schmidt cost $\sum_{x>X}x^{-2}$ and use
$$
    \|U^*U-V^*V\|_{\rm tr}\le
          (\|U\|_{\rm HS}+\|V\|_{\rm HS})\|U-V\|_{\rm HS}.
$$
This proves trace norm convergence first for $E_n^*E_n$ and
then, by (2), for the displayed Gram matrices. The limit is
a direct sum of rank-one positive matrices on the equivalence
classes in (4). Its nonzero eigenvalues are exactly the sums of
$x^{-2}$ on those classes with multiplicity.

For $D^0$ the same argument gives (4) with failure indicators
replaced by $w(x)w(x')$, where $w=\lim_n w_n$. It is zero on
eventually periodic orbits and strictly positive on escapes
by the simple-path reciprocal bound in [Finite §2](../diagonal/Finite.md).
The trace is the scalar of [PR 244, Mass (4)][mass] at exponent
two. Our result keeps the entire Gram matrix and simultaneous
input and output clocks. Dropping those clocks before taking
the Gram matrix changes the limiting blocks.

The first unresolved step is a bound driving the **left**
of (5) to zero on one cofinal sequence. There is a potentially
useful simplification. For (1) even the weaker estimate
$\sup_r\|D_{n,M}(\cdot;r)\|_\infty=o(1)$ on one such sequence
suffices, by (2) at a fixed failing start. If one only proves
a Haar-average gain for the columns, a fixed start can be
missed. The elementary proof by itself does not permit taking
$M$ very small compared with the horizon. The improved estimate
does, for instance $M$ may be the nearest odd integer to
$\log\log(n+10)$. This statement needs the cited class law.

[progressions]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
[increments]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md
[dispersion]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/DISPERSION.md
[spectrum]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/SPECTRUM.md
[mass]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/MASS.md

## 5. Replay

[check_columns.py](check_columns.py) compares two independent finite
enumerations with exact fractions for moduli 3, 5, 9 and 15 at five
depths through seven. It checks both choices of denominator on the
same clock cutoff, before and after centering. It does not verify
the infinite-clock tail or the asymptotic mixing estimate.
