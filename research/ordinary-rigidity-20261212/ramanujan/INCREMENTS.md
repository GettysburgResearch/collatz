# The one-sided increment for the fair physical clock

Use the shortcut map \(T(2m)=m,\ T(2m+1)=3m+2\).
On ternary residues set \(F_0=1\) and
\[
 F_{n+1}(y)=\tfrac12 F_n(2y)
    +\tfrac32\mathbf1_{y\equiv2\ (3)} F_n((2y-1)/3).
\]
These are Haar densities after n independent fair physical bits
applied to an initial Haar input on \(\mathbb Z_3\). They are
periodic modulo \(3^n\). Consider the ordinary **positive** analytic
part
\[
 D_n(z)=\sum_{y\ge1} d_n(y)z^y,\qquad
 d_n(y)=\frac{F_{n+1}(y)-F_n(y)}{y}.
\]
This is a difference in physical time, without first-visit trimming.

**Proposed written theorem.** For each escaping component C choose
one reference trajectory \(r_{C,j}=T^j r_{C,0}\), \(j\ge0\). There
are real numbers \(B_{C,k}\), \(k\in\mathbb Z\), such that
\[
 \sum_{C,k}|B_{C,k}|<\infty,\qquad
 \sum_k B_{C,k}
    =\nu\lim_{X\to\infty}\frac1{\log X}
                    \sum_{x\le X,\ x\in C}\frac{W(x)}x>0,
 \quad \nu=\log2-\tfrac12\log3,                                 \tag{1}
\]
using natural logarithms and
\[
 W(x)=\prod_{i\ge0}\left(1+\frac{\mathbf 1_{T^i x\text{ odd}}}
                                    {3T^i x}\right)^{-1}.
\]
In every Hardy norm \(H^p\), \(1\le p<\infty\),
\[
 \boxed{\qquad
 D_n(z)=\sum_C\sum_{k\ge-n} B_{C,k} z^{r_{C,n+k}}+o_{H^p}(1).
 \qquad}                                                        \tag{2}
\]
The coefficient error tends to zero in every \(\ell^q\),
\(1<q\le\infty\). In particular for fixed \(h\ge0\)
\[
 \lim_n\langle D_{n+h},D_n\rangle_{H^2}
      =\sum_{C,k} B_{C,k} B_{C,k+h}.
\]
The sequence is uniformly bounded in each indicated norm. No
positive orbit escapes if and only if **any one** of these norms
of \(D_n\) or its coefficients has zero liminf. Equivalently,
\(D_n\) tends to zero in measure on the circle along some subsequence.
This does not rule out a further cycle or prove that liminf is zero.

For comparison see PR215's
[signed reciprocal heat equation](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/SIGNED_RECIPROCAL_HEAT.md)
and [odd-clock first-arrival energy](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase10/ORDINARY_COLLISION_ENERGY.md).
The result here controls the **untrimmed physical-clock differences**
in a norm on the entire positive axis, uniformly discarding high
signed sources. Individual periodic components, including those of
unbounded possible periods, require no quantitative convergence rate.

## 1. Uniform removal of high signed sources

Write \(W_t\) for the first t factors of W. On masses put
\[
  V\delta_x=W_1(x)\delta_{Tx},\qquad
  b(x)=\frac{3\mathbf 1_{x\equiv2\ (3)}-1}{2x}.
\]
The positive coefficients \(F_n(y)/y\) evolve by V. Indeed the even
parent is \(2y\), and the odd parent when present is
\((2y-1)/3\) with survival factor \((2y-1)/(2y)\).
In particular \(d_n=V^n b\) coefficientwise and
\(V^t\delta_x=W_t(x)\delta_{T^t x}\). It is important that V is
a contraction on summable masses.

For any \(X=2^j\), j a large integer, and any integer subinterval J
of \([X,2X)\), let \(b_J=b\mathbf1_J\).
For every \(A>0\), with \(t=\lfloor j/4\rfloor\),
\[
                \|V^t b_J\|_1\ll_A j^{-A}.                         \tag{3}
\]
Here we use the uniform comparison on translated intervals for a
fixed trit, from [PR225, local comparison (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
For a subinterval of length \(U\ge\sqrt X\) use that estimate
at date \(\lfloor(\log_2 U)/4\rfloor\), then continue deterministically
to t. It bounds every partial sum over J of
\((3\mathbf1_{x\equiv2\ (3)}-1)g(T^t x)\) by \(O_A(Xj^{-A})\)
for \(|g|\le1\), using the trivial bound on shorter intervals.
Partial summation supplies the factor \(1/(2x)\).
The initial t steps have states at least \(X2^{-t}\), so
\(1-W_t=O(j X^{-3/4})\) uniformly. Duality on finite sets gives (3).

The same bound holds for \(\|V^n b_J\|_1\) for \(n\ge t\).
If \(n<t\), there are at most \(2^n\) preimages per endpoint,
so \(\|V^n b_J\|_\infty\ll2^n/X\), and its 1-norm is bounded.
By interpolation and geometric summation of this last bound,
for every \(q>1\), including infinity,
\[
   \sup_n\|V^n(b\mathbf 1_{[X,\infty)})\|_q
                   \ll_{q,A} (1+\log X)^{-A}.                     \tag{4}
\]
Use (3) with a larger exponent in summing the other shells.
These bounds also cover cutoffs within a shell.

## 2. The surviving masses and their sum

For each x in an escaping C there is a unique integer \(k=k(x)\)
such that eventually \(T^n x=r_{C,n+k}\). Existence follows
from meeting the reference orbit, uniqueness from nonrepetition.
For every finite set J, retain the signed sums
\[
       B_{C,k}(J)=\sum_{x\in J\cap C:\ k(x)=k} b(x)W(x).
\]
Then \(V^n b_J\) differs in 1-norm by \(o_J(1)\) from the
masses \(B_{C,k}(J)\) at \(r_{C,n+k}\). Indeed the finite
escaping part has joined by then, with \(W_n(x)\to W(x)\).
Every other individual start has an eventual positive cycle, hence
\(W_n(x)\to0\). Distinct displayed indices correspond to distinct
sites. Applied to a subinterval of one dyadic shell, (3) thus gives
\[
                     \sum_{C,k}|B_{C,k}(J)|\ll_A j^{-A}.          \tag{5}
\]
Consequently \(B_{C,k} = \lim_{X\to\infty}B_{C,k}([1,X])\) exist
jointly in \(\ell^1\). The shell cancellation is made **after**
collecting the terms with their actual eventual offsets.
First truncating (4) and (5), then taking n large for the finite
set proves the coefficient statement in (2). Hausdorff–Young
gives the Hardy statement for \(p\ge2\) using the coefficient
exponent \(p/(p-1)\), and the smaller p follow by Hölder.
The correlation identity follows by orthogonality. The uniform
\(H^4\) bound makes convergence in measure to zero along a
subsequence sufficient for vanishing second moment there.

To verify (1), set \(m(x)=\mathbf1_C(x) W(x)/x\).
The exact edge relations are
\[
 m(2y)=m(y)/2,\qquad m((2y-1)/3)=3m(y)/2 \quad(y\equiv2\bmod3).
\]
Thus the finite cutoff has the flux form
\[
 \sum_{x\le X,\ x\in C}b(x)W(x)
       =\sum_{x\ge1}\left(\mathbf1_{Tx\le X}
                           -\mathbf1_{x\le X}\right)m(x).           \tag{6}
\]
Integrate in \(dX/X\) from 1 to Y. The right side is
\(\sum_{x\le Y}m(x)\log(x/Tx)+O(1)\), since a cut endpoint
can only affect \(Y/2\le x\le2Y\). Replacing \(\log(x/Tx)\)
by \(\log2-\mathbf1_{x\text{ odd}}\log3\) costs \(O(1)\).
The even mass up to Y is half the mass up to \(Y/2\), so this
is \(\nu\sum_{x\le Y}m(x)+O(1)\). Divide by \(\log Y\) and
use convergence of the left-hand cutoff, established by (5).

Finally [RELATIVE §1](RELATIVE.md) bounds the sum of reciprocal
heights on every simple path by an absolute constant. Thus W
is bounded below on C. The same input gives positive lower
density for each escaping component, by the ancestor bound for
any odd ternary unit on it. This proves strict positivity in (1).

## 3. A remaining analytic question

For fixed \(n\), \(D_n\) is a finite sum of logarithms of
\(1-z\omega\) for \(3^{n+1}\)-st roots of unity \(\omega\), by
Fourier expansion of the periodic sequence \(F_{n+1}-F_n\).
Finding a subsequence on which those logarithmic sums tend to
zero in measure would suffice for boundedness of every positive
orbit by (2). Testing at a fixed radius inside the disk cannot
do this, as (2) already gives locally uniform convergence to zero
inside the disk even in the escaping alternative.
