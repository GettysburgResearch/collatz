# Harmonic finite parts under ternary unit multiplication

## Setup and prior integer result

Write \(U(x)=(3x+1)/2^{v_2(3x+1)}\) on positive odd integers.
Let \(\rho_j\) be the density, relative to normalized ternary Haar
measure, of the geometric-gap Syracuse offset reduced modulo
\(M=3^j\). Thus \(\rho_j\) is periodic with mean one,
\(\rho_0=1\), and \(\rho_j=0\) on \(3\mathbb Z_3\) for \(j\ge1\).
The densities are compatible conditional expectations. For
\(c\in G=\mathbb Z_3^\times\) put
\[
 H_j(c)=\lim_{X\to\infty}\sum_{\substack{n\le X\\n>0\ {\rm odd}}}
           \frac{\rho_j(c^{-1}n)-1}{n}.
\]
The limit uses ordinary increasing positive \(n\). Periodicity of the
mean-zero numerator gives convergence.

Weaver 176/v1 Theorem 1 already identifies
\[
 \lim_j H_j(1)/j=\delta b,\qquad
 \delta=\tfrac12\log(4/3),
\]
where \(b\) is the odd-relative logarithmic mean of the survival product
\(\prod_{i\ge0}3U^ix/(3U^ix+1)\). Its moment there differs from the
finite part here by \((\log3)j/2+O(1)\), as shown below. Theorem 2 there
also gives total variation convergence of the positive toll measures
\(\rho_j(n)/[n(3n+1)]\) on odd integers. Eventual periodicity of every
start gives \(b=0\); in the other direction any escaping component has
positive weight using positive predecessor density as in that paper.
Additional positive cycles contribute zero. These integer statements
are prior inputs, including the moving-height refinements in that paper.
The calculations here concern the parameter \(c\).

[Weaver 176/v1](https://rstation.ai/problems/collatz/papers/176/v1)

## Exact finite formulas

For \(u=1,3,\ldots,2M-1\) put
\(w_M(u)=-(2M)^{-1}\psi(u/(2M))\), with \(\psi\) the digamma function.
Group the sum over the \(M\) odd classes. The common divergent term
cancels and gives
\[
 H_j(c)=\sum_{u=1,3,\ldots,2M-1}w_M(u)(\rho_j(c^{-1}u)-1)
       =\sum_{u=1,3,\ldots,2M-1}\frac{\rho_j(c^{-1}u)-1}{u}+O(1).
 \tag{1}
\]
Indeed \(\psi(t)+1/t=\psi(1+t)\) is bounded for \(0<t\le1\); the
sum of the absolute numerators is at most \(2M\). The error is uniform
in \(j,c\), and \(\sum |w_M(u)|\ll 1+j\). At \(c=1\) the positive
single-period sum in (1) equals \(M\,\mathbf E[1/K_j]\), where \(K_j\)
is the least positive odd representative of the Syracuse offset.

For comparison one can telescope the untwisted **exact** finite part.
Write \(I_j=\sum_{n>0\ {\rm odd}}\rho_j(n)/[n(3n+1)]\). The geometric
first gap gives the density identity, for \(j\ge1\),
\[
 \rho_j(y)=\tfrac12\rho_j(2y)
  +\tfrac32{\bf1}_{y\equiv2\ (3)}\rho_{j-1}((2y-1)/3).
\]
Sum over *all* \(1\le y\le X\) with weight \(1/y\). The first
right-hand part is the sum over evens \(m\le2X\) of \(\rho_j(m)/m\).
In the second, \(m=(2y-1)/3\) is odd and at most \((2X-1)/3\), and
\(3/(3m+1)=1/m-1/[m(3m+1)]\). The odd harmonic sum for any fixed
level is \(\tfrac12\log X+\mathrm{const}+H_j(1)+o(1)\). Its even
sum on \((X,2X]\) is \(\tfrac12\log2+o(1)\). Rearranging gives
\[
 I_{j-1}=\delta+H_{j-1}(1)-H_j(1).
 \tag{2}
\]
This identity is consistent with Weaver's stronger full-depth toll
law. Its increments need not be nonnegative.

The tempting stronger estimate `I_j >= delta` at every depth is false.
The [directed integer checker](check_toll_comparison.py) proves
\[
 I_{13}\le
 \frac{128513848482593320049}{897523777113549701120}
 <\frac{36263}{252105}<\delta.
\]
It bounds the full periodic density from above by fixed-point integers,
including the remainder of the infinite halving recursion, and bounds
the omitted positive harmonic tail by an integral. The final comparisons
are rational; decimal output is only for display. This rejects a proposed
monotonicity shortcut, without deciding the sublinear-growth target.

## Convergence for Haar multipliers

Denote unit-group Haar probability by \(m_G\). Each \(H_j\) is
continuous and constant on the cosets at depth \(j\). For \(j\ge1\)
the sequence is a martingale for the ternary cylinder filtration:
\[
 \mathbf E_{m_G}(H_{j+1}\mid c\bmod 3^j)=H_j,\qquad
 \int H_j\,dm_G=\tfrac14\log3 .
 \tag{3}
\]
For \(3\nmid n\), lifting \(c\) uniformly over its three children
averages \(\rho_{j+1}(c^{-1}n)\) to \(\rho_j(c^{-1}n)\). For
\(3\mid n\) both densities vanish. Apply this to partial sums and
then use finiteness of each quotient to pass to the limit. The full
mean of the numerator is \((3/2){\bf1}_{3\nmid n}-1\). Its odd
harmonic sum tends to \((\log3)/4\).

For every \(1\le p<2,\ A>0\), there is \(C_{p,A}\) such that
\[
 \sum_{j>k}\|H_j-H_{j-1}\|_{L^p(G)}\le C_{p,A}(1+k)^{-A}.
 \tag{4}
\]
Tao's Proposition 1.14 bounds
\(\|\rho_j-\rho_{j-1}\|_{L^1(\mathbb Z_3)}\ll_B j^{-B}\) for every
\(B>0\). The unrestricted stationary density is bounded in \(L^q\)
for \(q<2\), hence so are its projections. Interpolate with any
\(p<q<2\) to get superpolynomial \(L^p\) decay of the differences.
Apply the *exact* first formula in (1) to
\(\rho_j-\rho_{j-1}\), viewed on the finer period. Every unit \(u\)
acts by a Haar-preserving map on \(G\), and the other terms vanish.
Minkowski costs at most \(C(1+j)\) in this convolution. Summing gives
(4). The unscaled finite parts therefore converge in \(L^p\) and
absolutely in increments at Haar-almost every multiplier.

The same limit has an ordinary harmonic series representation at almost
every \(c\), with \(\rho\) any measurable version of the stationary
density, chosen zero off the units. Indeed on the odd block
\(3^s\le n<3^{s+1}\) replace \(\rho(c^{-1}n)\) by
\(\rho_{\lfloor s/2\rfloor}(c^{-1}n)\).
The \(L^p(G)\) norm of the sum of the absolute replacement errors with
weight \(1/n\) is \(O_{p,A}((1+s)^{-A})\), by the preceding bound on
density differences or Tao's estimate with a higher input exponent.
For the centered truncated density, every interval sum of its odd
numerator is \(O(3^{\lfloor s/2\rfloor})\) uniformly in \(c\), by the
period mean and nonnegativity. Partial summation bounds the centered
harmonic sum on each subinterval by \(O(3^{-s/2})\). These maximal
block estimates are summable; the physical partial sums thus converge
in \(L^p\) and pointwise almost everywhere. Their conditional
expectation at every depth \(j\ge1\) is \(H_j\), by finite partial
summation followed by the \(L^p\) limit. This identifies the limits.

[Tao, Proposition 1.14](https://doi.org/10.1017/fmp.2022.8)
[Weaver 146/v1, critical density bound](https://rstation.ai/problems/collatz/papers/146/v1)

## Exceptions and the ordinary integer

The finite parts satisfy \(\liminf_j \inf_{c\in G} H_j(c)/j\ge0\).
To verify this, use the stationary density's nonnegative lower
semicontinuous representative \(E\), of integral one. Its infimum on
each cylinder at fixed depth \(\ell\) gives a locally constant function
\(e_\ell\), with \(e_\ell\uparrow E\). Then
\(\rho_j\ge e_\ell\) for \(j\ge\ell\). The odd harmonic sum of
\(e_\ell(c^{-1}n)-1\) through \(2M\) has logarithmic coefficient
\((\int e_\ell-1)/2\) and \(O_\ell(1)\) remainder uniformly in \(c\):
there are only finitely many multipliers at that level. Use (1),
then let \(\ell\) tend to infinity.

For any fixed positive odd integer \(d\) prime to three,
\[
             \liminf_{j\to\infty} H_j(d)/j\ \ge\ \delta b/d .
 \tag{5}
\]
In the single-period sum (1), terms with \(d\mid n\) give \(1/d\)
times the untwisted centered sum through \(2M/d\). Extending its
cutoff to \(2M\) changes it by at most \(O_d(1)\) by period mass and
the lower endpoint. On the remaining terms use
\(\rho_j(d^{-1}n)\ge e_\ell(d^{-1}n)\). The Chinese remainder theorem,
using \((d,2\cdot3^\ell)=1\), gives the lower harmonic coefficient
\((1-1/d)(\int e_\ell-1)/2\). Let \(\ell\to\infty\) and use the
previously cited untwisted limit.

There is already an unconditional dense set of exponential exceptions.
At \(c=-d\) for the same positive odd units \(d\), the \(n=d\) term
in (1) samples \(\rho_j(-1)\ge(3/2)^j\), by the word having every gap
equal to one. The remaining positive summands can be discarded before
subtracting the uniform harmonic baseline. Consequently
\[
 H_j(-d)\ge (3/2)^j/d-O(j)\qquad (2M>d).
\]
The \(c=-d\) are dense in \(G\). For each positive integer \(L,N\),
the open set \(\bigcup_{j\ge N}\{H_j(c)>Lj\}\) is dense. Baire's
theorem gives a residual set on which \(\limsup H_j(c)/j=\infty\).
Thus almost-everywhere convergence of the unscaled finite part coexists
with generic topological divergence of the normalized one. Neither
assertion decides the value at \(c=1\). The signed integer parameter
and the depth-dependent arithmetic trace are essential.

[Valbuena, positive stationary envelope](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex)
