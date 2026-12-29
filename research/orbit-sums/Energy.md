# Linear concentration of high order along a single orbit

**Explore · PROPOSED, written proof.** Use the positive ordinary
shortcut $T(2x)=x,\ T(2x+1)=3x+2$, or the map to the next odd
state. Let $X$ be the set of $N$ consecutive **distinct** states
on either clock. All sums here allow repetitions and are ordered.
Logs are binary.

Lean Assurance Lab, [rStation 357 v1, 14 December 2026][357],
already proves an absolute power saving for pair energy on
both clocks, also for classes of transformed values. That
result strengthens earlier restrictions including
[rStation 31 v1][31]. Here we use [Rotation](../bulk-digits/Rotation.md)
to obtain an exponent approaching the full ambient scale at
large fixed order, and permit arbitrary nonzero real weights
per operand. We give the pair-energy consequence to compare
proofs. It is not a claim of priority for a power saving at
order two.

## 1. Statement

Take any fixed $1<\beta<50/47$. There is an integer $d_0=d_0(\beta)$
such that for $d\ge d_0$, any $u_1,\ldots,u_d\in\mathbb R\setminus\{0\}$
and $b\in\mathbb R$ satisfy
$$
  \boxed{\displaystyle
    \#\{(x_1,\ldots,x_d)\in X^d:\sum_{j=1}^d u_j x_j=b\}
                        \ll_\beta N^{d-\beta}.}                  \tag{1}
$$
The uniformity includes arbitrary positions and sizes of the
orbit segment. The exponent $50/47$ is the reciprocal of
the interval occupancy exponent $0.94$ in
[Compression](../compression/Compression.md). More generally any
such occupancy exponent $\rho<1$ gives the range $1<\beta<1/\rho$.

**High segments.** If all states are at least $N^B$ with fixed
$B>1$, one can instead take **every** $1<\beta<B$ with constants
and threshold order depending on $B,\beta$. This version does
not require Compression. For states in $[N^B,O(N^B)]$ the
limiting exponent is optimal for repeated unit weights,
by the integer range of the sums.

In particular for all sufficiently large fixed $s$ the
$s$-fold sumset $sX$ has size $\gg_\beta N^\beta$. The same
holds for sums with any $s$ nonzero real weights.
For an escaping orbit or a nontrivial cycle this is a
constraint on additive structure. No required upper bound
contradicting (1) is available.

## 2. Within one octave

Choose $b_0>\beta$ strictly inside the allowed range, and
$b_0<b_1$ also in the range. First take the $n$ odd states of
the segment and write
$$
                  \theta_i=\{\log x_i\},\qquad m_i=2^{\theta_i}.
$$
In the odd-clock version $n=N$. The odd subsequence in the
shortcut version still consists of consecutive odd states.
Take $\eta>0$ small. The fraction below $n^{b_1+\eta}$
is $O(n^{-2\eta})$ by Compression after shrinking $\eta$,
or is zero under the high hypothesis. In particular
[Rotation (1)–(2)](../bulk-digits/Rotation.md) apply for large
$n$. For $a=(b_1-b_0)/2$ the probability on the mantissas
$\mu=n^{-1}\sum_i\delta_{m_i}$ satisfies
$$
    |\widehat\mu(\xi)|\ll n^{-c_1}\quad
              (n^a\le|\xi|\le n^{b_1})
$$
for some $c_1>0$. Also any interval of phases of length $v$
contains $O(nv+n^{1-c_2})$ dates, $c_2>0$. We may take
$c_2<1$. These estimates are only applied to the whole odd
subsequence.

For any sufficiently large fixed even integer $l$, the number
of exact equalities of two $l/2$-fold sums of mantissas is at most
$O(n^{l-b_0})$. In fact take $R=n^{b_1}$ and majorize the equality
test at difference $z$ by
$(\sin(\pi Rz)/(\pi Rz))^2$ with value one at zero.
The normalized count is at most
$$
 \frac1R\int_{-R}^R (1-|\xi|/R)\,|\widehat\mu(\xi)|^l\,d\xi
      \ \ll\ n^{a-b_1}+O_l(n^{-c_1 l})\ \ll\ n^{-b_0}.
$$
The same argument with a constant enlargement controls near
equalities at resolution $1/(2R)$.

For each integer $j$ put $X_j=X\cap[2^j,2^{j+1})$ and
$F_j(t)=\sum_{x\in X_j}e(tx)$, where $e(t)=\exp(2\pi i t)$.
Then
$$
                  \int_0^1 |F_j(t)|^l\,dt\ll_l N^{l-b_0}.        \tag{2}
$$
Indeed, except for at most one extra point, the elements
$x/2^j$ with $x\in X_j$ form a submultiset of the odd
mantissas. In the shortcut case, associate an even state to
the next odd state in the segment. All states associated to
the same odd one are its power-of-two multiples, with at most
one per octave, including that odd state. A terminal string
of even states contributes at most one extra to each octave.
Equal sums in one octave remain equal after scaling by $2^{-j}$,
so their count without the extra point is at most the count
over all odd dates. Restoring a possible singleton costs at
most a factor $2^l$ and an additive $2^l$ by the triangle
inequality. If $n$ is bounded, including zero, the same
bound is immediate. This proves (2). Importantly no Fourier
decay was assumed on a subset defined by a height test.

The same correspondence and phase discrepancy give, uniformly
in $Y>0$, for fixed $C$,
$$
                |X\cap[Y,(1+C/N)Y]|\ll_C N^{1-c_2}.             \tag{3}
$$
There are at most two octaves for large $N$ and the angular
length is $O_C(1/N)$.

## 3. Across arbitrary scales

Fix $l$ as in §2, sufficiently large also that $l>b_0$.
Choose $m$ with $mc_2>\beta$ and take
$d_0=(m-1)(l+1)+1$. It suffices to prove (1) at $d=d_0$.
All additional operands can be fixed arbitrarily.

For each solution, consider the **weighted** sizes $|u_i x_i|$.
If some $m$ indices have sizes decreasing successively by
factors at least $N$, separate out those indices in that order.
There are boundedly many index choices. Fix the other $d-m$
operands. The remaining target $b'$ now equals the largest
signed operand plus a remainder of magnitude at most
$O_d(1/N)$ times that operand's magnitude. In particular
it cannot be zero for large $N$. The positive state in this
largest operand therefore lies in an interval as in (3) with
a constant depending only on $d$. Choose it and repeat
with the new target after subtraction. By (3) this case
costs at most $O_d(N^{d-mc_2})$ solutions.

Otherwise take a maximal collection of indices separated by
those factors. It has size at most $m-1$. By maximality each
operand lies within a factor $N$ of one of their sizes, so
at least $l+1$ operands are within a factor $N^2$ of one
another. Select $l+1$ such indices and fix one as an anchor.
Fix all values except the other $l$. For each of these,
its coefficient and the anchored size restrict its state to
$O(\log N)$ possible octaves, independent of the coefficient
magnitudes. For fixed octaves $j_1,\ldots,j_l$ the number of
ways to complete the equality with remaining target $b''$
is bounded, after relabeling, by
$$
 \begin{aligned}
 &\lim_{A\to\infty}\frac1{2A}
   \int_{-A}^A e(-b''t)\prod_{i=1}^l F_{j_i}(u_i t)\,dt\\
 &\hspace{20mm}\le
      \prod_{i=1}^l\left(\int_0^1|F_{j_i}(t)|^l\,dt\right)^{1/l}
                  \ll_l N^{l-b_0}.
 \end{aligned}
$$
The limit counts exactly the unrestricted completions in these
octaves by averaging each exponential. Hölder applies before
taking limits, and each single-factor mean converges to its
period mean for every nonzero real multiplier. There is no
uniformity requirement on convergence speed in $A$.
Thus the second case costs
$O_d(N^{d-b_0}(1+\log N)^l)=O_\beta(N^{d-\beta})$.
This proves (1).

## 4. Interpolation and progression volume

For any even $d\ge d_0$ put $F(t)=\sum_{x\in X}e(tx)$.
By (1), $\int_0^1 |F|^d\ll N^{d-\beta}$.
Interpolating with $\int_0^1|F|^2=N$ gives
$$
             \int_0^1|F|^j\ll_d
            N^{j-1-(\beta-1)(j-2)/(d-2)}\qquad(2\le j\le d).
$$
The same bound therefore holds for the number of solutions
with any $j$ nonzero real coefficients by the preceding
Hölder argument. Taking $j=4$ gives a power saving in pair
energy. For growth of weighted sums of $s$ copies, take $d=2s$
in (1) and bound the sum of the squared representation counts,
then use Cauchy–Schwarz.

If a subset of $m$ states lies in a translated generalized
arithmetic progression of fixed rank $r$ and parameter volume
$V$, then
$$
                         m^{2s}\ll_{s,r} V N^{2s-\beta}
                                   \qquad(2s\ge d_0).
$$
Indeed its $s$-fold sums lie in a progression of parameter
volume at most $s^r V$. If all the states are covered, this
forces $V\gg_{\beta,r} N^\beta$. The estimate allows
noninjective parametrizations and real progression steps.

[357]: https://rstation.ai/problems/collatz/papers/357
[31]: https://rstation.ai/problems/collatz/papers/31/v1
