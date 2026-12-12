# Recovering sparse real lifts from an expanding rational correspondence

**Proposed written theorem.** This is a real counterpart of
[ERGODIC](../trit/ERGODIC.md) on a space of **infinite** mass.
The application we have in mind is the sparse-frequency obstruction
for smoothing a ternary series. We give a hypothesis on return times
explicitly. We do not deduce absolute continuity of the tilted
Syracuse laws.

Let M and Q be relatively prime integers with \(M>Q>1\), put
\(\rho=M/Q\) and \(\beta=\log\rho\). Consider two-sided real
paths with
\[
     -1/2<x_i\le1/2,\qquad Qx_{i+1}=Mx_i+a_i,\qquad a_i\in\mathbb Z.
                                                               \tag{1}
\]
Thus the alphabet of a is finite. Suppose the shift has an
invariant ergodic infinite measure m, the set
\(E=\{a_0\ne0\}\) has finite positive measure, and almost every
path visits E infinitely often in both directions. Suppose also
that the first return R to E satisfies
\[
                         \int_E\log(1+R)\,dm<\infty.              \tag{2}
\]
The expected return time itself has to be infinite. Then
\[
    \boxed{\quad a_0\text{ is determined almost surely by }
                    x_0\text{ and }(a_i)_{i<0}.\quad}           \tag{3}
\]
Consequently the entire future is determined given this information.
The issue is recovery of the integer choices in (1), even with
M arbitrarily close to Q in ratio. In a stationary Markov chain
on these circle representatives, the forward transition must
therefore be almost surely deterministic.

Here is the mechanism. A linear amount of ambiguity in n steps
would survive at finer scales of the real projection, because
different lifts have exponential separation. At a typical scale
of that ambiguity, two different translations would have to
describe the *same* local measure. This forces a nonzero period,
up to a constant multiplier of the measure. Such a measure has
Gaussian posterior variance of order the square of the noise
at every sufficiently large scale. On an infinite ergodic space
the corresponding normalized variance must instead average to
zero when looking at larger scales. We give the two estimates
separately, including the tightness needed for infinite mass.

## 1. Integrable conditional entropies

Use natural logs throughout. One can normalize \(m(E)=1\).
Write \(\mathcal A_i=\sigma(a_t:t<i)\), and let \(d_i\ge1\)
be the time since the most recent nonzero label strictly before i.
Its level sets have finite mass. All base spaces can be taken
standard Borel. Conditional entropies and conditional mutual
informations below are **integrals**, using probability laws
conditional on a sigma-finite field, always containing a past or
an age. They satisfy the usual nonnegative chain rules by
disintegration. The distribution of an unconditional symbol need
not even be finite.

One has
\[
  H(a_0\mid d_0)<\infty,\qquad
  h=H(a_0\mid\mathcal A_0)<\infty,\qquad
  c=H(a_0\mid\mathcal A_0,x_0)\le h .
\]
Indeed at age k there is mass \(m(E,R\ge k)\), of which
\(m(E,R=k)\) has a nonzero label. Sum the hazard entropies,
which gives the entropy of R by the chain rule applied first
to its truncations. This is finite by (2) and comparison with
probabilities proportional to \((1+k)^{-2}\). The nonzero
letters add at most the log alphabet size. Also
\(\int x_0^2\,dm<\infty\), since solving (1) backwards expresses
\(x_0\) as an absolutely summable linear combination of future
labels, each with the same finite \(L^2(m)\) norm.

Put \(A=\mathcal A_0\), \(P=(a_i)_{0\le i<n}\),
\(B=\{P\ne0\}\). We have
\[
 H(P\mid A)=nh,\qquad H(P\mid A,x_0)=nc,\qquad
 m(B)\log(n+1)=o(n),\qquad H(1_B\mid A)=o(n).                   \tag{4}
\]
For the second identity, after the initial labels are given,
\(x_i\) and \(x_0\) determine one another. For the mass bound,
\(m(B)=\int_E\min(n,R)\,dm\), and
\(n^{-1}\min(n,R)\log(n+1)\) is dominated by \(\log(1+R)\)
and tends pointwise to zero. For the entropy bound, reveal the
date of the first nonzero label, censored at n. The cost of
the test at i on paths with no earlier success is bounded by
the contribution to \(H(a_i\mid d_i)\) from \(d_i>i\), since on
that event \(d_i=d_0+i\) is known. These upper bounds tend to zero.

For fixed \(C>0\) let F be the next \(\lceil Cn\rceil\) labels
after P. Then
\[
                         I(P;F\mid A)=o(n).                      \tag{5}
\]
To bound \(H(F\mid A)\), first give \(1_B\) and on B give the
last J nonzero labels before n and their dates, using A for
earlier labels if needed. For fixed J the cost is \(o(n)\) by
(4). Continue predicting F from the last J nonzero labels
and their dates. These histories include the age. Their
single-letter conditional entropies decrease to h as J increases,
by martingale convergence at each age and summability of
\(H(a_0\mid d_0)\). Subtract \(H(F\mid A,P)=\lceil Cn\rceil h\),
let n tend to infinity, then J. This proves (5).

## 2. Gaussian observations of one state

For a real random variable X write
\[
  X[s]=X+e^{-s}Z,\qquad
  b(X,s\mid D)=e^{2s}\!\int |X-\mathbb E(X\mid D,X[s])|^2,
\]
where Z is an independent standard Gaussian, and integration
includes the added noise. In information comparisons at different
precisions we may couple by degrading the finer observation
with independent Gaussian noise. We use the scalar
[I–MMSE identity of Guo, Shamai and Verdú](https://arxiv.org/abs/cs/0412108).
In our notation
\[
   I(X;X[v]\mid D)-I(X;X[u]\mid D)=\int_u^v b(X,s\mid D)\,ds .   \tag{6}
\]
Apply the probability identity on each conditional law and
integrate by Tonelli. All applications at fixed precision have
finite information by the upper bound
\(e^{2s}\int X^2/2\), from comparison to centered Gaussian noise.
The same formula for \(I(P;X[s]\mid D)\) uses the difference
of the two errors, before and after additionally conditioning
on P. The tail of a finite integrated symbol entropy gives
\(H(a_0\mid A,x_0[s])\to c\) as \(s\to\infty\). For example use
nested Gaussian observations with noise tending to zero, obtained
by Brownian noise at times decreasing to zero, and apply
martingale convergence on each age, then domination by the
age contributions above.

Write \(b_s=b(x_0,s\mid A)\). At fixed s the numbers
\(b_{s+k\beta}\) are nondecreasing in k. Indeed revealing the
first label reduces the mean squared error and changes the
problem exactly to the one a scale \(\beta\) coarser, by (1).
Moreover
\[
  \int_s^{s+\beta} b_u\,du= I(a_0;x_0[s+\beta]\mid A)
                                     \le h .                     \tag{7}
\]
This follows from (6) and the same change of scale, now for
information conditional on the first label.

We will use two consequences. Define the random normalized
squared error and the normalized conditional variance by
\[
 D_s=e^{2s}|x_0-\mathbb E(x_0\mid A,x_0[s])|^2,\qquad
 V_s=e^{2s}\operatorname{Var}(x_0\mid A,x_0[s]).
\]
Use the **same** Z when comparing their sample values at
different scales. Denote the left shift of the path by T.
For \(u\) in any fixed interval of length \(\beta\),
consider the two families
\[
    D_{u+j\beta}(T^{-j}\omega,Z),\qquad
    V_{u+j\beta}(T^{-j}\omega,Z).                              \tag{8}
\]
The first converges in \(L^1(dm\,d\gamma(Z)\,du)\) as \(j\to\infty\),
where \(\gamma\) is standard Gaussian probability.

To see this, put
\[
   \mathcal G_j=\sigma(u,\mathcal A_{-j},
                     x_{-j}+e^{-u-j\beta} Z).
\]
These fields decrease, by (1). The signed residual for (8)
is, up to sign, \(Z-\mathbb E(Z\mid\mathcal G_j)\).
Although Z itself need not be globally square integrable,
the residuals are. For \(k\ge j\) the squared norm of their
difference equals the difference of their squared norms by
orthogonality, first on finite \(\mathcal G_k\)-pieces and
then by integration. Their norms are bounded by (7).
This proves convergence of the squares in \(L^1\). For the
conditional variance take the conditional expectation of the
square on \(\mathcal G_j\). Conditional expectations of a
fixed \(L^1\) function on these decreasing fields need not
converge in \(L^1\) on an infinite space. We will instead use
only the following bound for their averages.

Let \(J\) be any interval of length \(\beta\). For every \(\eta>0\),
\[
 \lim_{l\to\infty}\limsup_{j\to\infty}
  (m\times\gamma\times du|_J)
  \left\{\frac1l\sum_{k<l}V_{u+(j-k)\beta}>\eta\right\}=0.       \tag{9}
\]
Indeed approximate the limit of the first family of (8) in
\(L^1\) by a bounded integrable function. Its conditional
expectations on \(\mathcal G_j\) converge in \(L^2\) by
orthogonal projection onto decreasing closed subspaces.
Thus, after undoing the shifts in (8), the second family is
approximated by shifts of a single \(L^2\) function with
arbitrarily small \(L^1\) error and an \(L^2\) error tending
to zero. In the average of l terms, the \(L^1\) and \(L^2\)
errors have the same bounds for all sufficiently large j
depending on l. Averages of shifts of that single function
tend to zero in \(L^2\) by the mean ergodic theorem. Indeed,
for fixed u and Z there is no nonzero shift-invariant
\(L^2(m)\) function by ergodicity and infinite mass.
This proves (9).

A further consequence of (8) is that the squared residuals
\(D_{u+j\beta}\), before undoing the noise, are uniformly
integrable in size for large j and, up to an arbitrarily small
\(L^1\) error, supported on sets of bounded measure. Here and
below these assertions integrate u over J. They follow by
approximating the first limit in (8) by a bounded function
of support of finite measure and translating the approximation.

## 3. A translation visible at some scale

Suppose \(c>0\). Use the variables
\[
              X=x_n,\qquad Y=\rho^n x_0,\qquad V=Y-X .
\]
The letter V without a subscript now denotes a translation.
By (1), V is a function of P on the grid \(Q^{-n}\mathbb Z\).
It determines P when \(x_0\) is given. Indeed two continuations
with equal \(x_n\) and common \(x_0\) have every intermediate
difference both a rational modulo one of denominator dividing
a power of M and one of denominator dividing a power of Q.
The representatives are therefore identical. Thus by (4),
\[
                    H(V\mid A,Y)=nc .
\]
This argument uses actual paths, so it still works if a label
at a given date is impossible from some of the other sources.
For later use, the conditional law of X given \(A,P\)
corresponds precisely to the state law given \(\mathcal A_n\).

Observe \(X[s],V[s]\) with **independent** noises N and W.
Write \(\mathcal C_s=(A,X[s],V[s])\) and observe also
\(Y+e^{-s}(N+W)=X[s]+V[s]\).
Take \(K>\log Q\), fixed. The key inequality is
\[
  \int_0^{Kn} e^{2s}\int \operatorname{Var}(V\mid\mathcal C_s)\,ds
                                      \ge nc-o(n).              \tag{10}
\]
Here is a detailed check. First,
\[
                  I(P;X[Kn+O(1)]\mid A)=o(n).                  \tag{11}
\]
Use (5) with \(C\beta>K\). Given F, the remaining contribution
of X to the signal is the rescaled state at the end of F,
with integrated second moment \(O(e^{-2Cn\beta})\).
The Gaussian information upper bound proves (11).
Second, at scale Kn the integral of the entropy of V lost
in a noisy observation given A is \(o(n)\). Reveal \(1_B\)
at cost \(o(n)\) by (4). On its complement V vanishes.
On B use nearest-grid rounding, with error probability at most
\(\Pr(|W|> e^{Kn}Q^{-n}/2)\) and at most exponentially many
possible words. Fano's inequality and \(m(B)\le n\) suffice.

At scale zero the gain from revealing Y once V is observed
in noise satisfies
\[
              I(V;V[0]\mid A)\le I(V;Y\mid A)+O(1),
\]
because \(V=Y-X\) and \(\int X^2\,dm\) is bounded independently
of n. Consequently the information gained from zero to Kn
is at least \(nc-o(n)\). We can condition also on the single
fine observation \(X[Kn]\) throughout, losing at most (11)
by the chain rule. Apply (6) and then degrade this last
observation to precision s inside the integral, which can
only increase the mean squared error. This gives (10).

Two further estimates will be used at these scales.
\[
\begin{split}
 \int_0^{Kn}\!\big(b(X,s\mid A)-b(X,s\mid A,P)\big)\,ds&=o(n),\
 \int_0^{Kn}\! I(P;U+e^{-s}Z'\mid A,U+e^{-s}Z'')\,ds&=o(n)
                              \quad (U=X,Y).                    \tag{12}
\end{split}
\]
In each instance of the second line take two independent
Gaussian noises of the same fixed positive variance, one for X
and two for Y **in variance units**. The first line is (6)
and (11). For the second, the pair supplies one observation
at a fixed finer precision plus independent noise. Integrating
the difference of two translated information functions costs
at most a fixed multiple of their total increase over the
slightly enlarged interval. For X use (11). For Y use
\[
 H(P\mid A,Y+e^{O(1)}Z)
     =\sum_{i=0}^{n-1} H(a_0\mid A,x_0[(n-i)\beta+O(1)])
     = nc+o(n),
\]
where the bounded shift of precision is fixed by the noise
scale, and conditioning on the first i letters permutes the
affine observations by (1). This is already within \(o(n)\)
of exact information by (4).

## 4. Two samples under the same observations

In the rest of the proof integrate s with \(ds/n\) over
\([0,Kn]\) as well as using m and Gaussian probability. This
is generally an **infinite** measure. Draw two conditionally
independent paths with their noises given \(\mathcal C_s\).
Both have the stated marginal measure, with the same pair of
observed values. Use subscripts 1 and 2 for samples. Set
\[
               \Delta=e^s(V_2-V_1).
\]
By (10), the integral of \(\Delta^2\) is at least
\(2c-o(1)\). In fact there exist constants \(d>0,L<\infty\)
and sets of measure bounded below independently of n on which
\[
       d\le |\Delta|\le L,\qquad
       |N_i|,|W_i|\le L\quad (i=1,2).                           \tag{13}
\]

To verify the assertion first compare the two samples to the
**same** estimates of X given \((A,X[s])\) and of Y given
\((A,X[s]+V[s])\). The square of the difference is bounded
by four times the sum of the four normalized squared errors,
using \(V=Y-X\). For X one may replace the estimator by the
one given \((A,P,X[s])\) up to \(o(1)\) in integrated squared
error by the first line of (12) and orthogonality. These last
errors have exactly the distributions in (8), at precision s
with date origin n. The Y errors have those distributions up
to factor two at precision \(s+n\beta-\log\sqrt2\) with
original date origin. Partition s into intervals of length
\(\beta\) and use the consequence of (8) following (9).
Thus the squared difference has integrable tails uniformly
as n grows, and outside sets of bounded measure its integral
can be made arbitrarily small. More explicitly it is bounded
by a constant times a sum of four nonnegative functions
approximable in \(L^1\) by bounded functions of bounded support
measure, plus a term of integral \(o(1)\). The finitely many
initial precision bands cost \(o(1)\) by (7).
This proves the bounds on \(\Delta\) on sets of positive
measure. One can first bound both noise pairs on these sets
by a possibly larger constant. For detail, for sample 1 the
part of the squared-error estimates of sample 1 where either
of its noises is large has uniformly small integral by the
same shifted \(L^1\) approximation. For the estimate of sample 2
on that event, split first according to its own noises.
On the set where \(|\Delta|\) is bounded, the two W's differ
by a bounded amount. If the N's differ by more than R, at
least one of the X normalized errors for the common estimate
exceeds \(R/2\), an event of measure \(O(R^{-2})\).
Otherwise a large N for one sample requires a large N for
both up to R. Interchange the samples for the other event.
This justifies (13) without using Gaussian tail probability
alone against an infinite measure.

## 5. The two local measures

Restrict to sets as in (13) of measure bounded below.
These have bounded measure also, by the squared error bound.
We can moreover require the following.

* The posterior second moments of the standardized offsets
  from the observation for X and Y are bounded, for either
  sample, both given A and given \(A,P_i\). For the same Y
  observation with noise increased by \(\rho^k\) we can
  require finite bounds depending on each integer \(k\ge0\),
  using the same standardized noise in sample 1.
* For an increasing sequence \(l_j\to\infty\), at sample 1
  the averages of the normalized Y posterior variances given
  A over \(0\le k<l_j\) such coarser scales are at most \(1/4\).
  We require this for an increasing number of j as n grows.
  Here normalization is by the **actual** noise variance
  \(2e^{-2s}\rho^{2k}\).
* For X and for Y the posterior laws of the standardized
  offset from the observation, given A and given \(A,P_i\),
  convolved with an independent standard Gaussian, have total
  variation difference tending to zero, for both samples i.

For the first requirement the actual offsets in units of the
noise standard deviation are bounded by (13). A large
posterior mean offset thus requires a large normalized
prediction error. These errors and the conditional variances
have bounded integrals in the limit by (7) and (12), using
conditioning to reduce the latter integrals when P is given.
For fixed k the Y scales in question still tend to infinity.
For the second requirement use (9), splitting into bands
as above. Select the lengths and bounds with exceptional
measures summable and smaller in total than half the lower
bound in (13), and impose successively more of the finitely
many requirements by a diagonal choice as n increases.
The last requirement follows from (12) and Pinsker, since
the extra observation, standardized relative to the first,
is exactly the offset convolved with a standard Gaussian.
It suffices that the marginal errors tend to zero in measure.
We use no conditional independence of X and V at the chosen
precisions.

Choose one pair satisfying these conditions for each n on
a subsequence. Denote the common observations by
\(o_X=X[s]\) and \(o_Y=X[s]+V[s]\). Use coordinates
\(z=e^s(X-o_X)\) and \(z=e^s(Y-o_Y)\), respectively.
The conditional probability laws given A in each of these
coordinates **before** the Gaussian observation will be
called priors. We only use the priors up to normalization
on compact sets. For X, the posterior is the prior multiplied
by \(e^{-z^2/2}\) and normalized. For Y the multiplier is
\(e^{-z^2/4}\). This description applies also when giving
\(P_i\). All conditional kernels can be used simultaneously
away from null sets by disintegration and positivity of the
Gaussian densities.

Pass to a further subsequence so that all the posterior laws
just used converge weakly, and all the bounded noise variables
and \(\Delta\) converge. Tightness follows from the first
requirement. The third requirement and the nonvanishing
Fourier transform of a Gaussian show that the posterior limits
at scale zero for X coincide, with and without \(P_i\).
The same holds for Y. Undo the two Gaussian multipliers.
The normalized priors therefore converge vaguely on the line
to nonzero locally finite measures \(\alpha,\zeta\),
respectively, the same limits with and without \(P_i\).
The normalizations here divide by the prior integral of the
Gaussian multiplier.

Given \(A,P_i\), the Y prior is a translate of the X prior
by \(-W_i\) in these coordinates, because
\(o_Y=o_X+V_i+e^{-s}W_i\). Consequently, using the limits w
of the noises,
\[
                   \zeta\ \propto\ \tau_{-w_1}\alpha,
       \qquad      \zeta\ \propto\ \tau_{-w_2}\alpha,             \tag{14}
\]
where \(\tau_t\) translates by t and proportionality has a
strictly positive finite factor. Indeed when two vaguely
converging sequences differ by bounded translations and
positive scalar factors, nonzero limits and convergence of
the translations force positive finite limiting factors.
Test against a compactly supported continuous function
positive on pieces of both limiting measures.
By (13), \(w_1-w_2\ne0\). Thus for a number \(b>0\)
and real t,
\[
                         d\zeta(z)=e^{tz}\,d\lambda(z)            \tag{15}
\]
with a nonzero b-periodic locally finite measure \(\lambda\).
This follows by undoing the constant dilation of the measure
under translation by b.

## 6. Contradiction at coarser scales

For fixed k, the Y posterior at the coarser observation
of sample 1 given A uses the **same** Y prior, multiplied
in the above coordinate by
\[
     \exp\big(-(z-u_k)^2/(2S_k^2)\big),\qquad
     u_k=(\rho^k-1)(N_1+W_1),\qquad S_k=\sqrt2\,\rho^k.
\]
Its limiting probability measure is proportional to the
same multiplier (with limiting noise values) times \(\zeta\).
Indeed take a weak limit by the first requirement and undo
the Gaussian on compact sets just as in (14).
The variance of that limit is at most the liminf of the
variances. This follows also by applying lower semicontinuity
to half the squared difference of two independent samples.
The second requirement now gives averages of these limiting
variances divided by \(S_k^2\) of at most \(1/4\) at every
selected length \(l_j\).

But by (15) the limiting probability is a Gaussian weight
of width \(S_k\) centered at \(u_k+t S_k^2\) against a
periodic measure. Its variance divided by \(S_k^2\)
tends to **one**. To check this, for the zeroth, first and
second moments in the centered standardized variable,
split into full periods, integrate over a single period
and sum the translates. The Riemann sums of the Gaussian
times each of the three polynomials converge uniformly
in the shift of the grid of mesh \(b/S_k\), by truncation
and the Gaussian tail. Normalizing gives the ordinary
normal moments. This contradicts the averages and proves (3).

The argument is a written proof using (2), ordinary
disintegration, martingale and mean ergodic theorems, and
the scalar Gaussian information identity specified in §2.
No inference about a finite invariant measure follows from
the infinite-measure averaging step. In particular (9) would
be false in general on a probability space.
