# Ternary lower bounds beyond the quadratic mask threshold

**Proposed application with analytical inputs.** In addition to
[Gain](GAIN.md) we use [PR 237, Clocks][clocks], the powered
extension and transfers of [PR 243, Masks][masks], and the
real entropy argument in [PR 232, Real Relative][real], with
their stated dependencies. The latter is a recovered proposed
argument. We give the needed modification of its hypothesis.
We have not independently verified the entire chain. Logs
here are natural.

For \(0<p<1\), let \(\mu_p\) be the law on \(\mathbb Z_3\) of
\[
     Y=\sum_{i\ge1}3^{i-1}2^{-G_1-\dots-G_i},\qquad
       \Pr(G_i=g)=p(1-p)^{g-1}\quad(g\ge1),
\]
with independent gaps. Use probability Haar measure.
Write \(W_{p,k}(y)=3^k\mu_p(y+3^k\mathbb Z_3)\).
From a ternary target y let \(N_n(k,y)\) count the length-n
words with k odd bits invertible from y, using the maps
\(z\mapsto 2z\) and \(z\mapsto (2z-1)/3\), with ternary
integrality required along the way. Put
\[
       R_{n,k}(y)=\frac{3^k N_n(k,y)}{\binom nk}
\]
and let \(C_{n,k}\) be the analogous density for the uniform
word conditioned to end in an odd bit in inverse order.
For a positive integer target these counts have their ordinary
predecessor interpretation.

## 1. Consequences

Let \(p_*\) be the root in \((0,1)\) of
\[
 H(p)=2p\log3,\qquad
 H(p)=-p\log p-(1-p)\log(1-p).
\]
Thus \(p_*=0.2615395\ldots\). There is \(\epsilon>0\)
such that the following strict extensions of Masks hold.

* For \(0<p<p_*+\epsilon\), uniformly on compact subintervals,
  \(W_{p,k}(y)\gg1\) on every unit y, for all \(k\ge1\).
  Also \(R_{n,k}(y),C_{n,k}(y)\gg1\) on every unit y when
  \(p=k/n\) lies in such a compact subinterval and n is
  sufficiently large.
* For \(0<p<1/5+\epsilon\), the density of \(\mu_p\) has
  an absolutely convergent Fourier series and is bounded above
  and bounded away from zero on units. The upper estimate for
  \(R_{n,k}\) holds as well as the lower one. The derivatives
  and fixed-count expansion in Masks (2)–(3) hold in the same
  Fourier norm.
* At \(p=1/3\) the Fourier coefficients of \(\mu_p\) belong
  to \(\ell^{u_0-\epsilon}\), where
  \(u_0=2\log3/\log5\). Thus its density belongs to \(L^v\)
  for some \(v>2\log3/(2\log3-\log5)=3.73813\ldots\).

The gains are existential. In particular we do not reach
a uniform positive lower bound at \(p=1/3\). Convergence of
the series in [PR 243, Atoms (2)][atoms] remains open here.

## 2. A reverse entropy estimate

Take the clock model of Clocks. Thus \(M=2^L\) is fixed,
a finite clock t has \(Q_t=3^{r_t}\), \(0\le r_t\le L\),
and the iid reference law \(\pi\) is positive with nonconstant
grade and positive mean of \(\log(M/Q)\). Let \(m_t,s_t\)
be continuous functions of the circle in \([0,1]\) taking
value one at zero. At some clock, \(s_t(x)=1\) implies
\(2^j x=0\bmod1\) for a fixed j. Put
\[
 A_t=\sup_z\frac1M\sum_{a=0}^{M-1}m_t((a+z)/M).
\]
Take centered lifts with integer labels
\[
 Q_{t_i}x_{i+1}=Mx_i+a_i,\qquad
           -1/2<x_i\le1/2,\quad x_0=0,\quad a_0\ne0 ,
 \qquad
 Z_n=\sum_{\rm paths}\prod_{i<n} m_{t_i}(x_{i+1})s_{t_i}(x_{i+1}).
\]
In this paragraph \(x_0=0\) is the initial condition only for
the finite paths. We claim the following variant of Clocks (1)
for \(1\le q<\infty\).
\[
 \boxed{\quad
     \mathbb E_\pi (Q A)^{1/q}<1
         \quad\Longrightarrow\quad
     \mathbb E_{\pi^n} Z_n^{1/q}\ll_B (1+n)^{-B}
                                   \quad(B>0).
      \quad}                                                       \tag{1}
\]
It is uniform on compact families of positive clock laws
satisfying the strict inequalities, for fixed masks and q.

We change only the finite retained component argument in
Clocks §4. Take such a component, normalized to an ergodic
probability, with one-clock law \(\gamma\). Use the two-sided
stationary indexing and let \(\mathcal E\) be the entire clock
path. Phases remain centered almost surely. Indeed either
half-integer boundary phase gives a ternary rational at the
next date and hence forever, preventing recurrence of either
boundary. Put
\[
 \begin{split}
    b&=\mathbb E_\gamma\log(M/Q),\\
    h&=H(a_0\mid\mathcal E,a_{<0})
       =H(a_0\mid\mathcal E,a_{>0}),\\
    h_-&=H(a_0\mid\mathcal E,a_{<0},x_0),\qquad
    h_+=H(a_0\mid\mathcal E,a_{>0},x_1).
 \end{split}
\]
The equality defining h follows by computing conditional
entropy rates in both time directions. The key inequality is
\[
                         h_->0\quad\Longrightarrow\quad
                            h_-\le h_+-b .                       \tag{2}
\]
We justify this in §3.

First apply the reverse chain rule locally. Given
\((\mathcal E,a_{>0},x_1)\), the possible labels \(a_0\)
correspond injectively to phases
\(x_0=(Q_{t_0}x_1-a_0)/M\) on one translated M-grid.
The nonnegative weights \(m_{t_{-1}}(x_0)\) on that grid sum
to at most \(M A_{t_{-1}}\). The entropy variational inequality
and stationarity give
\[
          h_++\mathbb E\log m_{t_0}(x_1)
                         \le\log M+\mathbb E_\gamma\log A .
\]
If \(h_->0\), use (2). If \(h_-=0\), just use \(m_t\le1\).
Consequently
\[
           h_-+\mathbb E\log m_{t_0}(x_1)
                    \le(\mathbb E_\gamma\log(Q A))_+.           \tag{3}
\]

To see the implication for Clocks, use its notation
\(h_0,k_0,\mathcal P\) for the causal label entropy,
causal clock divergence and past with current phase included.
Its §4 chain rule gives
\[
  \mathbb E(h_0-k_0)\le l^{-1}
      H(a_{[0,l)}\mid\mathcal P,t_{[0,l)})
                            -D(\gamma\Vert\pi).
\]
The entropy term on the right after division by l has limsup
at most \(h_-\). In the forward chain each summand at i can
use all past labels, all clocks before l and the known phase
\(x_i\), determined from the initial phase, clocks and previous
labels. Apply stationarity and martingale convergence as
\(l-i\to\infty\). Thus (3) replaces Clocks (6), keeping its
one-clock divergence term.

After accounting for the recovered divergence in Clocks (5),
the upper bound on that component is
\[
     (\mathbb E_\gamma\log(Q A))_+
         -qD(\gamma\Vert\pi)+\mathbb E\log s_{t_0}(x_1).
\]
This is strictly negative. If the expectation in the positive
part is positive use the strict test in (1) and the variational
inequality. Otherwise only \(\gamma=\pi\) needs examination.
Then equality would force dyadic phases infinitely often by
the hypothesis on s. These propagate backwards to every date.
Their orders decrease going forward until all phases are zero,
contradicting recurrence of nonzero labels.

All other portions of Clocks §§2–5 use only the original
phase paths, continuity and nonpositive log weights, and the
same dyadic test. In particular the infinite and marked
component arguments and the upper semicontinuity step are
unchanged. For \(q=1\) use the endpoint summation of Masks §2.
More explicitly, after strict loss per jump one combines
\(F_q\le-cB+C\log(n+1)\) with Masks (5), with small weight
on that latter bound, to get
\(F_q\le-c'(B+D_n)+C'\log(n+1)\). Here B denotes expected
jump count in their notation. This gives the required decay
on both the exceptional clock strings and their complement.
Compact uniformity follows as there, since the strict test
remains valid under the subsequential limit of clock laws.
This proves (1) subject to (2).

## 3. The two directions of label entropy

**Positive drift.** If \(b>0\), the bounded real solution
\[
                 x_i=(-a_i+Q_{t_i}x_{i+1})/M
\]
is its convergent future series by the ergodic theorem. Thus
\(h_+=h\). Apply [Real Relative (1)][real] to the digits
\(-a_i\), with the following modification, to obtain
\(h_-=(h-b)_+\). This implies (2).

The digits are from a finite alphabet but need not be globally
distinct modulo M for a clock. The distinctness condition in
that argument is used to decode a length-n digit string P
from its grid numerator
\[
       R_n=-\sum_{i<n} M^{n-1-i}
                \Big(\prod_{j<i}Q_{t_j}\Big)a_i ,
                    \qquad 0\le i,j<n .
\]
We only need
\[
                        H(P\mid\mathcal E,R_n)=o(n).               \tag{4}
\]
Indeed the numerator first enters the argument at the end
of the high precision entropy estimate in Real Relative §3.
With (4), when the grid point is identified outside a set of
vanishing probability the residual label entropy is still
\(o(n)\), as required there. The exceptional set costs at
most its probability times n times the log alphabet size,
plus a bounded binary entropy. All earlier observation
formulas use only the finite alphabet, the affine recursion
and the drift. All subsequent steps there use the resulting
entropy estimates.

To prove (4), take two independent conditional samples given
\((\mathcal E,R_n)\) and write differences using \(\Delta\).
Denote the products of Q by \(Q_{[i,j)}\). For \(i\le n\),
the earlier numerator difference \(\Delta R_i\) is divisible
by \(Q_{[0,i)}\). Indeed \(M^{n-i}\Delta R_i\) is divisible
by it from the full equality, and M is coprime to Q. From
\(M^i x_0=R_i+Q_{[0,i)}x_i\) it follows that
\[
        \Delta x_i\equiv
           \frac{Q_{[i,n)}}{M^{n-i}}\Delta x_n\pmod1 .
\]
At a uniformly chosen index i below n the factor on the right
tends to zero in probability by stationarity and positive
drift, as it also does at \(i+1\). The phases are bounded,
and both sampled paths have the original marginal law,
which gives no mass to the phase endpoints. Thus both
\(\Delta x_i,\Delta x_{i+1}\) tend to zero in probability
as ordinary real differences. By the integer lift equation
the probability of a label difference tends to zero. Giving
the second independent sample as a predictor and applying the
finite-alphabet error entropy bound coordinatewise proves (4).

**Nonpositive drift.** For \(b\le0\) it suffices to show
\(h-h_+\le-b\) since \(h_-\le h\). Fix \(\eta>0\)
and quantize \(x_n\) to absolute precision
\(\exp((b-2\eta)n)\) at an entropy cost at most
\((-b+2\eta)n+O(1)\). Given the clocks, the future labels
from n on and this quantization, use the reverse chain rule
for \(a_{[0,n)}\). At index i the later labels are known,
so the quantization reconstructs \(x_{i+1}\) with error at
most \(\exp(-\eta n)\) whenever
\[
       \max_{0\le j\le n}\log(M^{n-j}/Q_{[j,n)})
                                     \le(-b+\eta)n .
\]
This event has probability tending to one by the ergodic
theorem, since prefix sums equal their linear terms with
uniform \(o(n)\) error up to n.

The entropy per date after quantization therefore has upper
limit at most \(h_+\). For detail, condition in each summand
on just fixed finite clock and future label windows and the
reconstructed phase in a fixed finite interval partition with
null boundary. These data are available, and their laws
differ from those of the true finite tests by vanishing total
variation, uniformly in i by stationarity and the error bound.
Apply continuity of finite conditional entropies and then
increase the windows and refine the phase partition. Before
quantization the conditional entropy is exactly \(nh\) by
the reverse chain rule. This proves \(h-h_+\le-b+2\eta\),
and (2) follows on decreasing \(\eta\) to zero.

## 4. Applying the parity-sum gain

Use the blocks in Masks §3 of length \(L=N+2\) with iid
Bernoulli-p bits. Reveal the grade h of the outermost pair
and grade k of the remaining N bits. Thus
\(Q=3^{h+k}\), \(d=\binom Nk\). A mixed outer pair has a
fair swap. Take
\[
 m_t(x)=\left|\frac{P_{N,k}(3^h x)}{d}\right|^u,\qquad
 s_t(x)=
   \begin{cases}
       |\cos(\pi 2^N x)|^u,& h=1,\\
       1,&h\ne1 ,
   \end{cases}
                   \qquad 1\le u\le2 .
\]
In fact the pair contributes its own digit at scale \(2^N\)
while multiplying the other digit by \(3^h\). The swap
gives exactly the displayed factor.

The uniform M-grid after multiplication by \(3^h\) splits
into four uniform shifted grids of size \(2^N\). Thus by
[Gain (1)–(2)](GAIN.md), interpolating between powers one
and two, for any compact
\(I\subset(0,1)\setminus\{1/2\}\),
\[
       A_t\le d^{-u/2}
           \exp\left(-(2-u)c_I N\,
                         \mathbf1_{\{k/N\in I\}}\right)           \tag{5}
\]
for all large N. This is the improvement over the previous
quadratic test.

For the first assertion of §1 take \(u=1\) and a compact
neighborhood I of \(p_*\) avoiding zero and one half.
At \(p=p_*\) equation (5) gives
\[
    \mathbb E_\pi\log(QA)
       \le Lp\log 3-\tfrac12 NH(p)-c_I N(1-o(1))
                                      +O(\log(N+1)) <0
\]
for large N. We used
\(\mathbb E\log d=NH(p)-H(\mathrm{Bin}(N,p))\).
Choose a fixed such L coprime to six. The strict inequality
persists on a neighborhood. Reveal entire blocks with a small
fixed positive probability as in Masks §4, assigning those
clocks \(m_t=s_t=1\). This leaves the mean log negative,
and hence (1) holds for all sufficiently large fixed q on a
slightly smaller neighborhood.

For clarity the subsequent transfer is exactly the one in
Masks §4. Its identity (6) for the increments of the
conditional trit densities uses the power u on the Fourier
magnitudes, which here equals one. Thus (1) gives the
summable, rapidly decreasing expectations in Masks (9).
Clipping the conditional densities at one gives a continuous
minorant after averaging, positive in integral. Conditioning
on the exact total grade and optionally the last bit costs
\(O(\sqrt n)\). Truncate the clipped telescoping sum at
\(n^{1/4}\) bits, up to a block rounding, to absorb this cost.
On the retained bits sampling without replacement has
vanishing total variation distance from iid. This gives
Masks (10). A bounded initial gap enters a positive cylinder
of the minorant, choosing the gap modulo L since L is
coprime to six and two generates the units modulo any power
of three. The same minorant transfer gives the estimate on
\(W_{p,k}\). Together with the previously covered range in
Masks §4 these are the first claims.

For the other two assertions of §1 put \(q=u\).
Write
\[
         V=(1-p)^2+3^{2/u}p^2,\qquad
         \tau=3^{2/u}p^2/V .
\]
From (5), with \(b_k=\Pr\{\mathrm{Bin}(N,\tau)=k\}\),
\[
 \mathbb E_\pi(QA)^{1/u}
 \le(1-p+3^{1/u}p)^2 V^{N/2}
      \sum_k\sqrt{b_k}
       \exp\left(-\frac{2-u}u c_I N\,
                             \mathbf1_{\{k/N\in I\}}\right) .
\]
At \((p,u)=(1/5,1)\) and \((1/3,u_0)\), V equals one
and \(\tau\) equals \(9/25\) and \(5/9\), respectively.
In each case choose a compact neighborhood I of \(\tau\)
avoiding zero, one and one half. The sum decays exponentially
by Cauchy-Schwarz and the binomial tail estimate. Choose a
large fixed block length. The strict test in (1) persists
under small parameter changes by continuity, giving the
claimed increase in p at \(u=1\) and decrease in u at
\(p=1/3\).

For each fixed resulting u, apply the transfers in Masks §3.
There the expected Fourier norm of the conditional density
increment is \(\mathbb E Z_n^{1/u}\) after reversing the iid
clocks. Estimate (1) makes it summable even after multiplication
by any fixed polynomial, giving the derivative bounds and
the fixed-count transfer as there. For \(u=1\) positivity of
the continuous density on a cylinder again propagates to all
units by bounded initial gaps. At \(p=1/3\) the stated
integrability follows by inverse Hausdorff–Young.

[clocks]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[masks]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
[real]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_RELATIVE.md
[atoms]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ATOMS.md
