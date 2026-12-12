# The absolute-continuity threshold for the tilted ternary Syracuse laws

**Proposed written theorem.** Take independent positive geometric
gaps \(G_i\) with
\(\Pr(G_i=g)=\theta(1-\theta)^{g-1}\), \(0<\theta<1\).
On the ternary integers let
\[
  \mu_\theta=\mathcal L\left(
       \sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}\right),
 \qquad H(\theta)=-\theta\log\theta-(1-\theta)\log(1-\theta).
\]
Use probability Haar measure and let \(W_m\) be the density
of the projection to m trits, extended as a function constant
on cylinders. Our proposed conclusion is
\[
\begin{array}{ll}
 H(\theta)>\theta\log3:&
     \mu_\theta=g\,d{\rm Haar},\quad g\in L^{1+\epsilon},
        \quad \|W_m-g\|_{1+\epsilon}\ll_A (1+m)^{-A}
                                          \quad(A>0),\\[2mm]
 H(\theta)\le\theta\log3:& \mu_\theta\perp{\rm Haar}.
\end{array}                                                       \tag{1}
\]
Here \(\epsilon>0\) can depend on \(\theta\). In particular
the first case is exactly \(0<\theta<\theta_*=0.6090897679\ldots\).
The ratio \(H(\theta)/\theta\) decreases strictly from infinity
to zero by differentiation. We give no effective lower bound
on \(\epsilon\).

See Leen, [Tilted 3-adic Syracuse laws](https://doi.org/10.5281/zenodo.23268832),
for the entropy threshold, tilted laws and an earlier
absolute-continuity range. See also
[Wren 154 §4.3](https://rstation.ai/problems/collatz/papers/154)
for discussion of the scalar criterion at larger tilts.
Our argument uses a fractional moment **over the revealed clock
sequence** of the conditional second moment on the ternary
group. For \(\theta>1/2\), the unconditional second moment
has exponential growth by [FLATTENING](../kepler/FLATTENING.md).
It would be incorrect to replace the fractional-moment
argument by a uniform \(L^2\) assertion for the original law.

## 1. A random clock with an unused binary choice

Generate the gaps as distances between consecutive ones in
iid Bernoulli-\(\theta\) bits, with the first distance measured
from the initial boundary. Split the bits into blocks of a fixed
large length L. A block with r ones at positions
\(1\le s_1<\cdots<s_r\le L\) represents the outer map
\[
                   z\mapsto (d+3^r z)/2^L,\qquad
                d=\sum_{j=1}^r3^{j-1}2^{L-s_j}.                \tag{2}
\]
Here the first block is outermost. Empty blocks have \(d=0\).
Different position lists at fixed r have distinct d modulo
\(2^L\), by the least differing binary exponent and its odd
coefficient as in [INVERSE §1](../trit/INVERSE.md).

Reveal the clock t consisting of r and the number of ones in
the first two positions, and no other data. For each clock
take the list \(D_t\) from all allowed words, always putting
a single one in those first two positions at position **two**
if there is exactly one there. Conditional on t the true digit
is uniform on \(D_t\) plus an independent displacement.
When the initial pair is mixed, the displacement is uniform
on \(\{0,2^{L-2}\}\). Otherwise it vanishes. This follows
because all words at fixed weight have the same probability,
and interchanging the first two letters changes no later
coefficient in (2). Thus the squared Fourier mask at x is
\(f_t(x)s_t(x)\) of [PRESSURE](PRESSURE.md), with
\[
 s_t(x)=
 \begin{cases}
    \cos^2(\pi\,2^{L-2}x), &\text{the initial pair is mixed},\\
    1, &\text{otherwise}.
 \end{cases}
\]
It satisfies PRESSURE (2). Write p for the law of the clock.
Then
\[
 \mathbb E_p\log|D_t|\ge
       L H(\theta)-\log(3(L+1))-\log2,\qquad
 \mathbb E_p\log Q_t=L\theta\log3,\qquad Q_t=3^r .
\]
This is the chain rule, removing the entropy of the clock
and of the one reserved choice. The strict inequality in
the first case of (1) gives PRESSURE (1) by taking L large.
Indeed \(H(\theta)\le\log2\), so the real drift is positive
as well. Individual blocks may have negative real drift or
have only one possible digit.

## 2. Summing the new Fourier levels

Fix the whole clock sequence \(\omega\), leaving only the
independent choices just described. Write \(g_{\omega,n}\)
for the conditional density on cylinders through n blocks,
that is modulo \(P_n=\prod_{i<n}Q_i\), using zero-based block
indices. Set \(P_0=1,\ g_{\omega,0}=1\).
These are exactly the conditional projections of the
infinite series, since the remaining tail is multiplied by
\(P_n\) times a unit. By orthogonality and the computation
of FINITE §3,
\[
 \|g_{\omega,n}-g_{\omega,n-1}\|_2^2
                         =Z_n(t_{n-1},t_{n-2},\ldots,t_0).       \tag{3}
\]
Indeed the full norm squared sums all lifts with these
reversed clocks and the true squared masks. Those with
first lift zero give precisely the preceding norm squared
because the first weight is one. This includes the case
\(Q_{n-1}=1\), where the difference vanishes.

By independence, reversing a finite clock string preserves
its distribution. Increase q in PRESSURE (3) to be at least
two if necessary, using concavity of smaller moments.
Thus for every A,
\[
  \mathbb E_\omega \|g_{\omega,n}-g_{\omega,n-1}\|_2^{2/q}
                                             \ll_A n^{-A}.       \tag{4}
\]
Almost surely the sum of the \(2/q\)-powers is finite.
The densities therefore converge in \(L^2\) at almost every
clock sequence, and increasing trit depth identifies the
limit as a density for the conditional law.

Take \(p_1=q/(q-1)>1\). For any difference f of two
probability densities, interpolation gives
\[
                \|f\|_{p_1}\le 2^{1-2/q}\|f\|_2^{2/q}.
\]
Consequently the unconditional density g exists by mixing,
and the \(L^{p_1}\) norm of its difference from
\(\mathbb E_\omega g_{\omega,n}\) is \(O_A((1+n)^{-A})\)
for every A, by summing (4) and Minkowski. For any m take
\(n=\lfloor m/L\rfloor\). Every \(g_{\omega,n}\) is constant
on m-trit cylinders. Conditional expectation on these cylinders
is contractive in \(L^{p_1}\). Applying that fact to the last
approximation and using the triangle inequality proves (1)
with \(\epsilon=p_1-1\).

## 3. The other side, including equality

At a sample y of the infinite ternary series the first m
gaps give a lower bound
\[
      \log W_m(y)\ge\sum_{i=1}^m
                 \big(\log3+\log\theta+(G_i-1)\log(1-\theta)\big)
\]
by keeping their cylinder alone. The iid summands have mean
\(\log3-H(\theta)/\theta\) and positive finite variance.
If the mean is positive use the strong law, and if zero
use the law of the iterated logarithm. In both cases the
limsup is infinite almost surely under \(\mu_\theta\).
Under Haar the nonnegative martingale \(W_m\) converges to
a finite limit almost surely. The two laws are singular.

## 4. Scope and reading order

The proposed advance is the first line of (1) over the full
strict range. It would supply the tilted-measure route to the
same inverse threshold as [INVERSE](../trit/INVERSE.md).
That earlier argument works without this one. The present
result is an averaged estimate on the ternary group, even
though the norm error beats every fixed inverse power of
the depth. A prescribed positive integer lies in cylinders
of Haar mass \(3^{-m}\). This estimate gives no such rate,
or even boundedness of the density approximants, at a
specified positive integer.

1. [PRESSURE](PRESSURE.md) proves the summability estimate.
   [FINITE](FINITE.md) supplies its ordinary probability case.
2. [GAPS](GAPS.md) bounds the entropy when lifts can jump
   from very small phases. [CUTS](CUTS.md) predicts the choices
   preceding extremely long gaps, using the rational p-adic
   Subspace Theorem even for two different future clock strings.
3. [NOISE](NOISE.md) proves the infinite-measure recovery
   theorem by comparing conditional distributions at many
   Gaussian noise levels. [CLOCKED](CLOCKED.md) allows random
   real expansions and contractions with positive average drift.

All these analytical arguments are written proofs subject
to review. The external inputs, including the Gaussian
information identity and the two Diophantine estimates,
are identified at their uses.

[ClockLift.lean](ClockLift.lean) checks the transport identity
and the persistent nonzero difference after a first disagreement
at a common clock, even with different future clocks.
[ExitTest.lean](ExitTest.lean) checks the depth bound in
integer coordinates and the modular exclusion in the middle
exit test, given the stated small-error inequality. These checks
do not formalize the estimates for probabilities of the tests,
the Subspace Theorem argument, or the information inequalities.
