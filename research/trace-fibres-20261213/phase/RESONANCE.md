# Two distinct fluctuation scales of resonant ordinary phase sums

**PROPOSED written theorem, source-qualified.** Use the several-scale
transport theorem [TRACK](TRACK.md) with its inputs. This test uses
the Fourier coefficients of a single positive ordinary hit measure.
It needs neither an estimate on the exceptional trajectories'
clocks nor uniform integrability of the quadratic energy.

## 1. The gap and its interpretation

Use $\eta,d,\mu,\gamma,\sigma$ of TRACK.
For integer k write $\epsilon_k=k\gamma-\operatorname{nint}(k\gamma)$.
Let h be a real Schwartz function with smooth transform supported
in a compact set avoiding zero. Use the signs
$$
    \widehat\eta(k)=\int e(-kv)\,d\eta(v),\qquad
    \widehat h(t)=\int h(u)e(tu)\,du,\qquad e(x)=\exp(2\pi ix).
$$
At the same uniform circle point v for all observations let
$$
 P_{N,L}(n,h;v)=\sqrt L\sum_{k\ne0}
     \widehat\eta(k)\,\operatorname{sinc}(\pi k2^{-n})
       \widehat h(L\sqrt N\,\epsilon_k)e(kv),
      \qquad \operatorname{sinc}(x)=\frac{\sin x}x .             \tag{1}
$$
Use $L^2(dv)$ summation. Take finite lists with $n_i/N\to s_i>0$.
In the successive limits N growing and then L growing, the
variables (1) converge jointly to centered Gaussian variables with
covariance
$$
       \boxed{\displaystyle
        \frac{4\sigma}{\sqrt\pi} d(1-d)
          (s_i\wedge s_j)^{1/2}\int h_i h_j .}                   \tag{2}
$$
One may repeat a time with multiple tests using the same n at that
time. We only need the case of strictly increasing distinct times
under this convention.

**If $d=1$**, the variables $L P_{N,L}(n_i,h_i;v)$ converge instead
to centered Gaussians of covariance
$$
        \boxed{\displaystyle
        \frac{8\sigma^3}{3\sqrt\pi}
             (s_i\wedge s_j)^{3/2}\int h_i' h_j' .}               \tag{3}
$$
Thus the terminal fate is visible in the order of the
fluctuations. At $b=1$ and any one nonzero h we obtain
$$
 \begin{split}
  &\text{all positive integers reach 1}\\
  &\qquad\Longleftrightarrow
       \lim_{L\to\infty}\lim_{N\to\infty}
              \int_0^1 e(P_{N,L}(N,h;v))\,dv=1 .
 \end{split}                                                       \tag{4}
$$
Indeed by (2) the limit is
$\exp(-8\pi^{3/2}\sigma d(1-d)\int h^2)$.
The hit density is positive. Any positive integer failing to reach
1 leads to a failing odd unit y prime to three by taking an odd
step and removing powers of two. Every predecessor of y fails,
and that predecessor set has positive density as in SOURCE.
Hence $d=1$ is equivalent to full success. Neither the required
cancellation in (4) nor the vanishing of (2) is proved here.

For instance if $d<1$, Parseval and truncation of the square
give the lower bound
$$
    \liminf_{L\to\infty}\liminf_{N\to\infty}
       L\sum_{k\ne0}|\widehat\eta(k)|^2
       \operatorname{sinc}^2(\pi k2^{-N})
       |\widehat h(L\sqrt N\,\epsilon_k)|^2
       \ \ge\ \frac{4\sigma}{\sqrt\pi}d(1-d)\int h^2 .             \tag{5}
$$
For $d=1$ the corresponding bound uses $L^3$ and the diagonal
constant in (3). We do not assert convergence of these second
moments.

## 2. The fixed-L limit

Put $D_n(v)=2^n\eta(v+2^{-n}[-1/2,1/2])$. With $A=L\sqrt N$
sufficiently large, Poisson summation gives
$$
              P_{N,L}(n,h;v)
        =\frac1{\sqrt{LN}}\sum_{j\in\mathbb Z}
                          h(j/A)D_n(v+j\gamma) .                  \tag{6}
$$
Indeed $\sum_j h(j/A)e(kj\gamma)=A\widehat h(A\epsilon_k)$
by the fixed compact support, and the zero frequency vanishes.
The sum converges absolutely for fixed parameters.
By TRACK at times $s_i$ the limit in (6) is
$$
       \frac1{\sqrt L}\sum_y H_y w_i(y)h(y/L).                    \tag{7}
$$
This applies first on compact intervals. The rapid tail of h
controls the remaining expected absolute values for fixed L by
the mean of the measures in TRACK.

Here and below $B_i$ is the coalescing map from time $s_i$ back
to zero in that theorem. Write $U_i(x)=B_i(x)-x$. Split (7)
into a sum with $H_y$ replaced by $H_y-d$ and d times
$$
          T_{i,L}(h)=\frac1{\sqrt L}\int_{\mathbb R}
                       [h(B_i(x)/L)-h(x/L)]\,dx .               \tag{8}
$$
We used $\int h=0$. We will prove that $LT_{i,L}(h)$ has limit
(3), whereas the centered mark sum has limit (2).

## 3. Stationary spatial estimates

All the joint maps are stationary under simultaneous translation
of input and output, and their displacement fields are strongly
mixing in space with a Gaussian bound on the mixing coefficient.
Here is a justification sufficient also for the spatial averages
below. Regard the maps as motions from finitely many launch times
$s_i$ toward zero, run independently until meeting.
For input half-lines $(-\infty,a]$ and $[a+D,\infty)$ couple
the two collections to independent ones until paths from one
side meet paths from the other. At a given launch time the
extreme path from each side orders all paths started there.
A meeting requires at least one of the finitely many extreme
paths to travel by $D/2$ or more. The probability is
$O(\exp(-cD^2))$ by reflection for $D\ge1$.
One can first couple finite collections including their
endpoints and then use monotone classes on countably many
rational evaluations. This proves the bound for the fields
$B_i$ on the input half-lines. Events about inverse images
in a fixed bounded output interval are approximated in
probability by restricting the input to a larger compact,
by the one-point Gaussian tails and monotonicity. Thus
the stationary sequences of any measurable functions of
the translated maps on full unit output intervals are
mixing as well. Equivalently, mixing on all events follows
by approximating them by finite evaluation events in the
countable construction. In particular the shifts by
integers are ergodic.

Let $s_i\le s_j$. The expectation of the random measure
$\sum_y w_i(y)w_j(y)\delta_y$ is
$$
                 \frac{4\sigma}{\sqrt\pi}\sqrt{s_i}\,dy.        \tag{9}
$$
Indeed conditional on the earlier maps, each inverse interval
keeps its length in expectation under a further inverse map,
by the Gaussian marginal or [PALM §2](PALM.md). For the
sum of squares at i the mean on an interval of length one
is the mean length of the cluster of input zero, by spatial
translation as in PALM. Integrate the pairwise meeting
probabilities $\operatorname{erfc}(|x|/(2\sigma\sqrt{s_i}))$
over x to give (9). Similarly the mean measure of any
positive integral power of the weights is finite on bounded
intervals by the Maxwell law there.

For the displacement fields write
$C_{ij}(z)=\mathbb E[U_i(0)U_j(z)]$. At a single time,
$$
        C_{ii}(z)=\sigma^2\int_0^{s_i}
                 \operatorname{erfc}(|z|/(2\sigma\sqrt r))\,dr .
$$
The displacements have cross-variation at rate $\sigma^2$
exactly after the two paths meet. For $s_j>s_i$ convolve this
function with the Gaussian density of variance
$\sigma^2(s_j-s_i)$, by following the later path until time
$s_i$ independently of the earlier maps. Thus
$$
          \int_{\mathbb R} C_{ij}(z)\,dz
                   =\frac{8\sigma^3}{3\sqrt\pi}s_i^{3/2}.         \tag{10}
$$

## 4. Centered marks and displacement fluctuations

Condition on the maps. The centered mark sums have independent
mean-zero summands indexed by y, common across rows. Their
conditional covariances converge in probability to (2).
Indeed (9), ergodicity and averaging on the scale L give
$$
          \frac1L\sum_y w_i(y)w_j(y)h_i(y/L)h_j(y/L)
             \longrightarrow
        \frac{4\sigma\sqrt{s_i\wedge s_j}}{\sqrt\pi}\int h_i h_j .
$$
For step functions of compact support this is the ordinary
ergodic theorem on unit output intervals, with end fragments
controlled in first moment. Approximate the product in $L^1$
using (9). The sum of conditional third absolute moments of
any fixed linear combination is $O(L^{-1/2})$ in expectation
by the cubic-weight bound. Taylor expansion of the conditional
characteristic functions now gives (2), even conditionally in
probability. This argument applies to the countable sums by
their summable second and third moments at each L.

For (8), Taylor expansion gives
$$
           LT_{i,L}(h)=\frac1{\sqrt L}\int h'(x/L)U_i(x)\,dx
                                      +O_{L^1}(L^{-1/2}).         \tag{11}
$$
For the error integrate the second derivative along
$x+\theta U_i(x)$, $0\le\theta\le1$. Since the one-point law
is constant, integrating its expected absolute value with
the squared displacement costs at most
$L\|h''\|_1\mathbb E U_i(0)^2$ before the factor $L^{-3/2}$.

The integral on the right has a joint Gaussian limit with
covariance (3) by (10). We include details of the central
limit step. Approximate the derivatives in $L^2$ by smooth
compactly supported functions with the error controlled in
second moment by the $L^1$ covariance kernels. For any
linear combination with such weights, the variance tends
to the claimed integral by translation continuity and
dominated convergence in the covariance variable.
On the input interval of length $O(L)$ containing the
support, use blocks of length $L^{1/5}$ and separating
gaps of length $\log L$. The remainder and gaps cost
$o(1)$ in normalized variance by the same integrable
covariance bound. By §3 the characteristic function of
the blocks differs from that of independent copies by
$O(L\exp(-c\log^2 L))$. Their summed variances have the
same limit, since the omitted cross-covariances involve
only separations at least $\log L$ in the integrable
kernels. By the marginal Gaussian fourth moments and
Hölder, the sum of fourth moments of the normalized
blocks is $O(L^{-1}L^{3/5})=o(1)$. The independent
central limit theorem gives the assertion. Thus
$T_{i,L}(h)\to0$ in probability, and if $d=1$ the
centered mark sum vanishes identically. This proves
both limits.
