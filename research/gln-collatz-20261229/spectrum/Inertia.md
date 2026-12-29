# Linear negative index at finite time

**PROPOSED, written proof.** For the positive shortcut $T$ put
$$
 H=(1_{T^t(i+j+1)>2})_{0\le i,j<N}.
$$
This label tests for a miss of the standard cycle by time t.
For any fixed $\alpha>0$, write $n_+(u),n_-(u)$ for the numbers
of eigenvalues strictly above u and strictly below $-u$ respectively.

**Result.** For all sufficiently large N, uniformly in
$t\ge\lceil\log_2 N\rceil$, if even one start through N has
missed the cycle then
$$
 \min\{n_+(N^{-\alpha}/2),n_-(N^{-\alpha}/2)\}
 \ \ge\ \left(\frac{\alpha}{256(\alpha+1/2)}-o(1)\right)N.       \tag{1}
$$
In fact, writing r for the real rank, each sign occurs
$r/2+O(\sqrt N\log(2N))$ times when counting all nonzero
eigenvalues. By [Deadline](Deadline.md), $r\ge N/128$.

Here is one way to use (1). It suffices to find **one** sequence
$N\to\infty,\ t\ge\lceil\log_2 N\rceil$ on which H is a
positive semidefinite matrix plus a symmetric correction of rank at
most $N/400$ and a symmetric error of norm at most $1/(2N)$.
Take $\alpha=1$, giving the coefficient $1/384$. This would force
all positive integers to reach the standard cycle, since the first N
starts would all have reached it at those times. Conversely if all
starts do reach 1 then choosing a sufficiently late time for each N
makes the whole matrix zero. No decomposition of the required kind
has been obtained.

The [first-pass test](../first-pass/Inertia.md) concerned signed
parity averages, different entries and different thresholds. The point
here is the simultaneous quantitative conclusion for an actual finite
deadline. There is no asymptotic density input and no condition on the
size of the smallest eventual counterexample.

## 1. Pairing eigenvalues without any Collatz input

For every real symmetric Hankel matrix H of size N with entries
of magnitude at most B, $B\ge1$, and every $0<\epsilon<1$,
there is a decomposition over the complex numbers
$$
 H=H_0+R+E,\quad
 \operatorname{spec} H_0=-\operatorname{spec} H_0,\quad
 \operatorname{rank} R\ll \log(2N)\log(2NB/\epsilon),
 \quad \|E\|_{\rm op}\le\epsilon .                              \tag{2}
$$
All matrices are Hermitian and spectra are multisets. The proof uses
a Cauchy kernel after an elementary change of basis. The inspiration
was the interaction between dimension, interpolation and height in
the [marked line](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/MarkedLine/CauchyMatrix.lean)
and [block matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Bubble/CauchyMatrix.lean)
files. The estimate actually used here belongs to the elementary
displacement-rank approach. Compare [Bounds on the Singular Values
of Matrices with Displacement Structure](https://doi.org/10.1137/19M1244433).
We claim no priority for the matrix inequalities.

Let S be the cyclic unit shift and $J=i(S-S^*)$. The matrix
$D=JH+HJ$ vanishes except in the first and last rows and columns,
by cancellation at every interior entry. Thus its rank is at most four.
Diagonalize J by the discrete Fourier transform. Its real eigenvalues
are the numbers $2\sin(2\pi j/N)$ up to a common sign. At most two
are zero and nonzero magnitudes lie in $[1/N,2]$ (for $N\ge3$).
Remove rows and columns of zero modes at a cost of rank at most four.
Keep both opposite-sign blocks of H in this basis as $H_0$, with
zero diagonal blocks. Conjugating by the sign of J on the retained
space negates this matrix.

On the positive block the entry in row a and column b is
$D_{ab}/(x_a+x_b)$, with the positive eigenvalues x.
In the negative block use their magnitudes and a minus sign.
Partition only the rows into $O(\log(2N))$ dyadic intervals
$[d,2d]$, resolving endpoints consistently. Put $c=3d/2$.
Use the expansion
$$
 \frac1{x+y}=\sum_{\ell=0}^{K-1}
 \frac{(c-x)^\ell}{(c+y)^{\ell+1}}
   +\left(\frac{c-x}{c+y}\right)^K \frac1{x+y}.
$$
Each term after entrywise multiplication by D has rank at most four,
since it is a row and column scaling of D. The remainder is bounded
entrywise by $3^{-K}$ times the corresponding magnitude of H in
the new basis. Its Frobenius norm is at most $3^{-K}NB$ over both
blocks. Choose $K=\lceil\log_3(NB/\epsilon)\rceil$. Symmetrizing
the approximation at most doubles its rank and preserves the error
bound. Conjugate back. This proves (2), with the tiny sizes immediate.

## 2. Integrality keeps a linear proportion away from zero

Suppose H has integer entries bounded by one. The product of its
r nonzero eigenvalues has absolute value at least one, by the first
nonzero coefficient of the characteristic polynomial at zero.
Put $u=N^{-\alpha}$ and let m count magnitudes strictly above u.
For $N>1$ and $r>0$ we have $m>0$. The squared magnitudes sum to
at most $N^2$, so the arithmetic-geometric mean inequality gives
$$
 1\le (N^2/m)^{m/2} u^{r-m},\qquad
 \alpha r\le(\alpha+1/2)m+O(N/\log N).
$$
Here $m\log(N/m)\le N/e$. Apply (2) with $\epsilon=u/4$.
With $k=\operatorname{rank}R$, interlacing for rank k and norm
perturbation give
$$
   n_+(u)\le n_-(u/2)+2k,\qquad
   n_-(u)\le n_+(u/2)+2k.
$$
Indeed first pass to $H_0$ at $3u/4$, reverse sign there and
pass back. Thus each count at $u/2$ is at least $m/2-k$.
For fixed $\alpha$ we have $k=O_\alpha(\log^2 N)$, proving (1).

For the statement about all eigenvalues take $u=\exp(-\sqrt N)$.
The product bound using only $\|H\|\le N$ leaves
$r-m\le\sqrt N\log N$ small eigenvalues. The rank cost in (2)
is $O(\sqrt N\log N)$. The two lower bounds and total count r
give the assertion. The sign comparison uses no integrality, but
the count above a prescribed scale does.

## 3. The actual obstruction in a positivity approach

For these bounded Hankel matrices, a sufficiently accurate one-sided
positive approximation at low rank also forces an approximately
low-rank matrix of **both** signs by (2). A positivity certificate
therefore has to confront the arithmetic rank question. Using a
Fourier square with complex conjugation artificially changes that
question. The missing upper bound would need cancellation beyond
pairing the two frequency half-circles.
