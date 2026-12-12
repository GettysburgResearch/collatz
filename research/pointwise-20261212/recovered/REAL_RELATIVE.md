# Conditional digit entropy on the real coordinate with known clocks

**Proposed written result.** Let a stationary ergodic finite-alphabet
clock process \(t_i\) prescribe \(Q_i=3^{r_i}\), \(0\le r_i\le L\),
with \(M=2^L\) fixed, and finite integer digit lists distinct
modulo M at each date. Assume
\[
        b_i=\log(M/Q_i),\qquad b=\mathbb E b_i>0 .
\]
The individual \(b_i\) need not be positive. Take any stationary
ergodic joint law of the clocks and chosen digits \(d_i\).
Write \(\mathcal E\) for the **entire** clock path,
\(A_i=\mathcal E\vee\sigma(d_j:j<i)\). Iterate
\[
                   Y_i=(d_i+Q_iY_{i+1})/M
\]
on the real line, using the almost surely convergent future
series. Put \(h=H(d_0\mid A_0)\). Then
\[
           \boxed{\displaystyle H(d_0\mid A_0,Y_0)=(h-b)_+.}    \tag{1}
\]
See [FINITE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md) for the corresponding
ternary formula, [CLOCKED](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md) for
the real coordinate normalization and moving precision bands,
and [DITHER](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DITHER.md) for the compact observation argument.
Here the measure is a probability. We give the details since
the conclusion permits clock-by-clock count estimates for
the real tilted series in [REAL_TILT](REAL_TILT.md).

## 1. Normalization and observations

Choose \(0<d<b\), and write
\[
 U_i=\sup_{j\ge0}\big(dj-\sum_{i\le t<i+j}b_t\big),\quad
 \beta_i=b_i+U_i-U_{i+1},\quad
 Z_i=e^{-U_i}Y_i,\qquad S_{i,j}=\sum_{i\le k<j}\beta_k .
\]
As in CLOCKED §1, \(U_i<\infty\) almost surely,
\(d\le\beta_i\le C\) for a fixed C and \(U_n/n\to0\)
almost surely. Indeed the supremum follows from the
positive mean excess over d, and for all large n the
sum of b from n to \(n+j-1\) is at least
\(bj-\epsilon(2n+j)\). Use
\(U_i=\max(0,d-b_i+U_{i+1})\) for the bounds on
\(\beta_i\). In particular \(\mathbb E\beta_i=b\)
by telescoping and the ergodic theorem. The rescaled
coordinates satisfy
\[
               Z_i=e^{-U_i}d_i/M+e^{-\beta_i}Z_{i+1}.
\]
They are uniformly bounded from the convergent series.
Let \(S_j=S_{0,j}\). Write \(P=d_{[0,n)}\) and put
\[
      X=Z_n,\qquad Y=e^{S_n}Z_0=X+V .
\]
Given the clocks, V is a function of P, on a grid of
step \(e^{-U_n}/\prod_{i<n}Q_i\). In fact
\[
 V=\frac{e^{-U_n}}{\prod_{i<n}Q_i}
       \sum_{i<n} M^{n-1-i} d_i\prod_{j<i}Q_j .
\]
The grid numerator determines P by reading the last digit
modulo M and repeating.

For a bounded real signal W use the observation
\(O_s(W)=W-e^{-s}u\), where u is uniform on \([0,1]\)
independent of the underlying system. Allow precision s
to be measurable from the clock data. Each additional
bit of u, beginning with the first bit, increases the
precision by \(\log2\), since the resulting finer
observation with an independent fair bit is equivalent
to the given observation and the revealed bit.

Write \(c=H(d_0\mid A_0,Z_0)\). We have
\[
     H(P\mid A_0,Z_0)=nc,\qquad
     H(P\mid A_0,O_{S_n+t}(Z_0))=nc+o(n)                         \tag{2}
\]
for bounded t (also clock-dependent). The exact equality
is the chain rule and affine invertibility given the
prefix. At i the precision of the corresponding observation
of \(Z_i\) is \(S_{i,n}+t\), uniformly tending to infinity
with \(n-i\). Conditional entropy therefore tends to the
exact-coordinate value. For detail use the lower bound
by exact information and an upper bound from any fixed
finite past, finite clock window and finite interval
partition of the observed value at continuity points of
the state law. These finite distributions converge to
those with the exact value partitioned, by the vanishing
uniform error. Then refine the conditioning. This argument
proves the needed Cesàro assertion. Since the signal is
bounded, its observation gives information at most
\(S_n+O(1)\) at fixed clocks by the maximum entropy
bound on the support. Hence (2) yields \(h-c\le b\).

For large fixed K (take \(K>L\log3+2\)),
\[
 \begin{split}
 I(P;O_{Kn+t}(X)\mid A_0)&=o(n),\\
 H(P\mid A_0,O_t(Y))&=nc+o(n) .
 \end{split}                                                    \tag{3}
\]
For the first estimate give the next \(C'n\) digits F
after P with \(C'd>K+2\). The cost in information on P
is \(I(P;F\mid A_0)=o(n)\), since
\(H(F\mid\mathcal E)=C'n h+o(n)\) by the chain rule and
martingale convergence and conditioning further on
\(A_n\) gives \(C'n h\). More precisely the first
upper bound needed is
\(I(P;F\mid A_0)\le H(F\mid\mathcal E)-H(F\mid A_n)\).
The remaining X signal has length \(O(e^{-C'n d})\)
and contributes \(o(1)\) information. The second line
is (2).

## 2. An averaged residual

Let
\[
 R_s= u-\mathbb E(u\mid A_0,O_s(Z_0)),\qquad
                          D_s=|R_s|^2.
\]
Fix the same u when comparing samples at different scales.
On the suspension \(\mathcal D=\{(\omega,v):0\le v<\beta_0\}\)
with probability \(d\mathbb P(\omega)dv/b\), times the
independent u, the squared residuals
\[
                   D_{S_{-j,0}+v}(T^{-j}\omega,u)              \tag{4}
\]
converge in \(L^1\) to a bounded function F. Here the
precision is evaluated at the displayed original clocks
and T is shift. Indeed the predicting fields
\[
     \sigma(v,A_{-j},Z_{-j}-e^{-S_{-j,0}-v}u)
\]
decrease by the affine equation, since giving an extra
intervening digit converts the observation. Membership
in the suspension and all precision cutoffs are clock
data, so the same prediction kernels apply there.
Use the reverse martingale theorem. Put
\(d_* =\int F\). We have \(d_*\le1/12\) by the variance
of the uniform offset.

Write \(\overline D_s\) for the average of the sample
squared residual over u at a fixed actual path. For every
fixed \(K'>0\) and \(\epsilon>0\),
\[
 \lim_{a\to\infty}\limsup_n \frac1n
       \int_0^{K'n}\Pr\left\{
       \left|\frac1a\int_0^a\overline D_{s-t}\,dt-d_*\right|
                        >\epsilon\right\}\,ds=0.               \tag{5}
\]
Indeed split the s-axis into bands \([S_j,S_{j+1})\).
On band j, shift the state origin to j and use
\(v=s-S_j\). Formula (4) approximates the resulting
function by F with an error tending to zero in band
\(L^1\). This remains so after averaging over u.
Over the full range of s the sum divided by n of these
errors tends to zero, since at most \(K'n/d+1\) bands
are used. For each fixed a it also tends to zero on
averaging over \(s-t\) with \(0\le t\le a\), by translation
in s and a bounded initial interval. In the suspension
coordinates the new point at \(s-t\) is the image of the
point at s by the suspension flow for time \(-t\).
This flow adds time to v and shifts the base whenever
a band boundary is crossed, preserving the suspension
probability. Its invariant functions are constant almost
surely: by Fubini for translations they are constant on
vertical fibers, and then invariant on the base.
The mean ergodic theorem for the flow now gives (5)
upon summing full bands, since the fixed limiting function
averaged in u has mean \(d_*\).

If \(d_*=1/12\) then
\[
                             h-c=b .                            \tag{6}
\]
To verify, conditioning on the observation at each scale,
the mean squared deviation of the posterior mean of u
from \(1/2\) is \(1/12-\mathbb E D_s\), also conditionally
on the clocks with the expectation adjusted accordingly.
By (4) the integral of this deviation over \(0\le s<S_n\)
is \(o(n)\) after averaging paths. The same holds with s
replaced by \(s+\log2\), by the bounded endpoint errors.
Using \(u=(\lfloor2u\rfloor+\{2u\})/2\), and the fact
that the first bit is independent of the finer observation
and finer uniform offset, shows by conditional Jensen that
the posterior probability of the first bit being one
also has squared deviation from \(1/2\) of integrated
size \(o(n)\). Thus its entropy integrates to
\(nb\log2+o(n)\) by continuity.

This last entropy is the gain of information about \(Z_0\)
from one refinement, since the bit is determined given
\(Z_0\) and the observation. Integrate the difference
of the two information functions at fixed clock path
over \([0,S_n]\). The result is the upper endpoint band
of length \(\log2\) minus the lower one. At the upper
endpoint give P. Its information is at most the exact
\(I(P;Z_0\mid A_0)=n(h-c)\) in expectation, and the
remaining bounded signal \(Z_n\) has bounded observation
precision, contributing \(O(1)\). Hence
\(nb\log2+o(n)\le n(h-c)\log2+O(1)\), proving (6).

## 3. Conditional histories with a common observation

Assume \(c>0\). Use the two observations \(O_X,O_Y\)
at the same precision s of X and Y with independent
uniform offsets. Average s uniformly over \([0,Kn]\).
At bounded initial precision the P entropy given
\((A_0,O_X,O_Y)\) is at least \(nc-O(1)\), by giving
Y exactly and using boundedness of X for the remaining
observation. At \(s\ge Kn\) this entropy is \(o(n)\),
since the pair then determines the grid point V
whenever \(U_n\le n\), and on the exceptional clocks
one can give P at linear cost. Thus integrating the
information increment for a refinement by \(\log2\)
shows that the expected information of P in the pair
of first offset bits given the two observations and
\(A_0,s\) is bounded away from zero. Here the integration
telescopes over the first and last bands just as for
(6).

In contrast, the expected information of P in a fixed
number of refinements at either **single** observation
given \(A_0,s\) tends to zero. This follows by the same
integration and (3), using
\(H(P\mid A_0,Y)=nc\). It applies also to fixed changes
of the initial precision. Consequently the comparison
[DITHER (10)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DITHER.md) applies with \(A_0\) in place
of A. In the coordinates \((W-O_W)e^s\), for either
W, on any fixed interval I containing the actual offset,
the priors given \(A_0\) and given \((A_0,P)\), normalized
on I, agree up to a vanishing error in probability on
any fixed dyadic subdivision. Indeed a uniform observation
on I has precision \(s-\log|I|\), and the integral for
the event of actual membership is bounded by \(|I|\)
times that for the full uniform offset on I.

Draw two independent conditional samples given
\((A_0,s,O_X,O_Y)\). With probability bounded below,
the conditional laws of the pair of bits given these
data and respectively \(P_1,P_2\) have a fixed positive
separation in total variation. This follows by uniform
continuity of entropy on four letters and the positive
information just proved, since the probability space
has total mass one.

The averaged estimate (5) holds also for the X residual
at these precisions, with \(A_0\) as its conditioning field.
To see this first additionally condition on P, giving
precisely \(A_n\) and thus the stationary version of (5).
Removing P costs \(o(1)\) in averaged squared difference
of the posterior offset means, also for the finitely
shifted precision intervals in (5). In detail, expand
u in its binary digits and apply Jensen and Pinsker.
The cost is bounded by a constant times the weighted
sum with weights \(2^{-j}\) of the information gained
on P in the first j refinements, as in
[DITHER_SCALE (12)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DITHER_SCALE.md). For each fixed
j this tends to zero, and each is at most \(j\log2\).
Integrating also over any fixed shift range in s is
harmless by boundedness. This proves the claim, including
the version with the sample residual averaged over fresh
offsets.

## 4. A periodic local measure

We include details of the compactness step. Given a putative
strict inequality \(d_*<1/12\), fix
\(d_*<d'<1/12\). From the separated samples in §3 we
can choose a sequence of pairs on which all the following
hold.

* The two offsets \(u_i,v_i\) of each sample i have limits
  in \((0,1)\), different from the midpoint. The conditional
  laws given the observations and \(P_i\) give vanishing
  mass near endpoints and midpoints in the limit as the
  neighborhoods shrink.
* The single-observation comparison of §3 holds simultaneously
  on all fixed rational intervals containing the limiting
  offset in the interior, at each fixed dyadic resolution.
* The priors without P normalized on \([-1,2]\) have locally
  bounded mass, in the observed coordinates of each variable.
* For increasing lengths \(a_j\to\infty\) the averaged sample
  squared X residual of sample one, without P and with
  independent fresh offsets, integrated over coarser
  precisions \(s-t,\ 0\le t\le a_j\), has limsup after
  division by \(a_j\) at most \(d'\).

For the first condition use the original uniform offset
laws and Markov for the conditional probabilities, choosing
radii sufficiently small. For the third, on a fixed larger
interval \([-R,R]\), \(R\ge3\) integral, the event that
\([0,1]\) has relative prior mass below \(\epsilon\) has
probability at most \(2R\epsilon\). Indeed enlarge the
observation to a full uniform one on that interval and
require the actual sample to lie in \([0,1]\). Choose
errors summable in R. Apply (5) as justified at the end
of §3 for the fourth condition, with lengths giving
summable exceptional probabilities. Keep all exceptions
below half the positive probability of separation. Use
successively more of the finite requirements and pass
to a subsequence. This proves the assertions.

The normalized priors for X and Y without P have nonzero
vague limits \(\alpha,\zeta\) on a further subsequence.
For instance normalize instead by a continuous cutoff
one on \([-1,2]\), supported in \([-2,3]\). The same
limits in this normalization hold for the priors with
either \(P_i\), by applying the second condition on
arbitrarily large intervals and using the positive
lower bound for the relative mass of the cutoff.
With \(b_i=v_i-u_i\) the relative shift of the two
observed coordinates given \(P_i\), pass to limits
\(b_i^*\). Before normalization these two priors differ
exactly by translation by \(b_i\). Thus
\[
                   \zeta=C_i\tau_{b_i^*}\alpha
                           \qquad(0<C_i<\infty).
\]
The normalizer ratios have positive finite limits on
a subsequence by testing the vague convergence on compact
sets with positive mass, in each direction.

The shifts must differ. If their common limit were t,
the X law given both observations and \(P_i\) would be
the X prior given \(P_i\) restricted to
\([0,1]\cap[-b_i,1-b_i]\) and normalized. Choose a
rational interval just inside \([0,1]\cap[-t,1-t]\)
containing both limiting X offsets in its interior.
Trimming to it loses arbitrarily little probability
by the first condition. By the second condition the two
trimmed probability vectors agree on any fixed dyadic
subdivision up to vanishing errors. The thresholds for
the two bits are \(1/2,1/2-b_i\), and the first condition
controls the cells near them at sufficiently fine fixed
resolution. This contradicts separation.

Consequently \(d\alpha(z)=e^{t z}d\lambda(z)\) for some
real t and nonzero periodic locally finite measure
\(\lambda\), by removing the constant dilation of mass
under the nonzero difference shift. At a coarser width
factor \(R=e^v\), with a fresh offset \(u\in(0,1)\),
the same prior is restricted to
\[
                 [u_1-Ru,\ u_1+R(1-u)]
\]
in the original observed coordinates. For fixed v,u
the limiting restriction agrees with \(\alpha\) on
the open interval determined by the limiting \(u_1\),
with at most the endpoint atoms additionally included,
by vague convergence. For sufficiently large R the
interior mass is positive. The limiting mean divided by
R tends as \(v\to\infty\) to \(1-u\) for \(t>0\),
to \(-u\) for \(t<0\), and to \(1/2-u\) for t zero.
Indeed sum the masses over whole periods, with geometric
weights in the first two cases and constant weights in
the last. The result is uniform in any retention of
endpoint atoms. Since the actual point divided by R
tends to zero, the liminf along the samples of the
squared residual then tends, as v grows, to the square
of that limit. Averaging in the fresh offset gives
\(1/3\) for a nonzero tilt and \(1/12\) otherwise.
Fatou over the offsets and \(0\le v\le a_j\), followed
by \(j\to\infty\), contradicts the fourth condition
since \(d'<1/12\).

We conclude that \(c>0\) forces \(d_*=1/12\) and hence
\(h-c=b\). With the universal inequality \(h-c\le b\)
this proves (1).
