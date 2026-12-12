# Sparse real lifts with arbitrary return tails

**Proposed written theorem.** Fix \(M=2^l>Q=3^r>1\) and
\(\rho=M/Q,\ \beta=\log\rho\). On two-sided paths
\[
           Qx_{i+1}=Mx_i+a_i,\qquad
          |x_i|\le1/2,\qquad a_i\in\mathbb Z
\]
let m be shift invariant, ergodic, of infinite mass, with
\(E=\{a_0\ne0\}\) of finite positive mass. Assume almost every path
visits E infinitely often in both directions. Write T for the shift
and \(A_i=\sigma(a_j:j<i)\). Then
\[
                        H(a_0\mid A_0,x_0)=0.                   \tag{1}
\]
All real information quantities in this note are integrated against
the stated measure, using conditional **probability** kernels on
sigma-finite conditioning fields. We normalize \(m(E)=1\).
The comparison is [NOISE](../rational/NOISE.md), whose proof
uses the extra hypothesis \(\int_E\log(1+R)<\infty\) on the first
return R. We do not need any log moment of R. The alphabet of a
is finite throughout. See the two technical parts
[Residuals](DITHER_SCALE.md) and [Joint information](DITHER_JOINT.md).

The obstacle is that the raw integrated entropy of one letter given
the past can be infinite. The argument below uses a subsequence of
finite contexts on which the cost of dependence across a cut is
small, and uniform, bounded observation errors. We allow the
posterior variance to become very small on sets of very large
measure. The joint information lemma deals specifically with this
possibility.

## 1. Depth, age, and entropy

Counting the dates between consecutive visits to E gives m as a
tower over the return system with base measure \(m|_E\), by
decomposing according to the previous visit and using invariance.
In particular the system is conservative, and an event visited at
most once has measure zero. A phase equal to either half-integer
can occur only once, since one step later and thereafter the phase
modulo one has denominator a power of three. Also \(x_0=0\) is
null. After a first jump from zero the phase modulo one has
nontrivial ternary denominator which then strictly increases.

Write
\[
    d_i=\min\{k>0:a_{i-k}\ne0\},\qquad D_i=1+\log(1/|x_i|).
\]
The level sets of the age d have mass at most one. The mass of
each unit interval of depth D is bounded by a fixed constant,
since along every string of zero letters depth decreases by
\(\beta\) per step. Charge the dates immediately **after** one
jump through the next jump to the first. In particular
\(\int x_0^2<\infty\) and \(\int(1+D_0)^{-2}<\infty\).
Also
\[
                        \int_E\log(1+D_0)<\infty.                \tag{2}
\]
Here are details of the deterministic argument from
[GAPS §3](../rational/GAPS.md). For any sufficiently deep
jump i, at integer offsets \(1\le u\le c_0D_i\),
\(D_{i+u}\le C u\), since \(Q^u x_{i+u}\) equals
\(M^u x_i\) plus an integer nonzero modulo Q. Indeed
\(0<|a_i|<Q\) and the first term has size below 1/2 for small
\(c_0\). Take \(c_0 C<1/4\). Give the later dates in this
range weights \(1/u\). At any date t the distances to the
contributing jumps are geometrically separated, since for two such
jumps \(i<j<t\), \(t-j\le c_0D_j\le(j-i)/4\).
The total weight received between a jump at \(s-1\) and the
next jump at \(s+h\), counting s through \(s+h\), is bounded.
Indeed each contributing i is before s, and if contributing
anywhere in this range then \(\beta h\le D_s\le C(s-i)\).
Thus each date receives \(O(1/(1+h))\). Integrate, using
invariance and Tonelli to equate expected weights sent and
received. Each sufficiently deep jump sends
\(\log(1+D_i)+O(1)\), proving (2).

Put \(c=H(a_0\mid A_0,x_0)\). It is finite. At a known phase
assign probability \(\xi(1+D_0)^{-2}\) to a nonzero letter,
divided equally among the nonzero alphabet, and the rest to zero,
where \(0<\xi<1/2\). The expected code cost is finite by (2)
and the depth bounds. We will contradict \(c>0\).

## 2. A subsequence with small loss across a time cut

Let \(P=a_{[0,n)}\), \(B=\{P\ne0\}\), and use
\(m_n=1_B m\) as a finite measure. We have
\[
      m(B)=\int_E \min(n,R)=o(n),\qquad
      H_m(1_B\mid A_0,x_0)=o(n).                                \tag{3}
\]
For the second assertion give the first nonzero letter, censored
at n, by the successive tests with no earlier success. At i
the entropy contribution is at most the integral of the
conditional letter entropy given \(A_i,x_i\) on \(d_i>i\).
This tends to zero by finiteness of c. The affine equation
identifies the conditioning fields with the earlier tests given.

Choose once and for all an increasing partition of the positive
ages into finite consecutive bins, numbered by a nondecreasing
function g, so slowly increasing that \(\int_E g(R)<\infty\).
For instance take successive cutoffs with tails at most \(2^{-k}\).
Let \(A=g(d_0)\). Under \(m_n\),
\[
                 H(A)=o(n).                                    \tag{4}
\]
Use a geometric code and
\(\int_B g(d_0)\le\int_E\min(n,R)g(R)=o(n)\), by counting
dates in each preceding return interval.
All information quantities from now through §3 use \(m_n\)
unless indicated.

For every fixed positive integer C we can choose dyadic
\(n\to\infty\) such that, for \(F=a_{[n,n+Cn)}\),
\[
                         I(P;F\mid A)=o(n).                     \tag{5}
\]
We give the selection in detail. Let \(p_k=m(E,R=k)\) and
\[
 e_k=\int_{d_0=k} H_m(a_0\mid d_0),\qquad
 h(j,t)=\int_{d_0\le t} H_m(a_0\mid a_{[-j,0)}),\qquad j\ge t.
\]
The notation inside an integral means realized conditional
entropy. For h the relevant past cells all have a nonzero
letter and finite measure. The sum through N of the \(e_k\)
is bounded by the entropy of \(R\wedge(N+1)\) plus the log
alphabet size. This follows by the hazard chain rule with
the k-th test having mass \(m(E,R\ge k)\) and success mass
\(p_k\). Comparison to a code proportional to \((1+k)^{-2}\)
gives
\[
             \sum_{k\le N}e_k=O(1+\mathbb E_E\log(1+R\wedge N))
                                           =o(\log N).          \tag{6}
\]

First give whether F contains a nonzero letter, and its first
such date and label if so. Its cost is
\[
 O(m(B))+O(\log n)\sum_{k\le(C+1)n}\min(k,n)p_k .
\]
Indeed if P and F both contain jumps the gap across the cut
has length at most \((C+1)n\), with at most \(\min(k,n)\)
possible cut positions for gap k. Divided by n this cost tends
to zero in Cesàro mean over \(n=2^s\). For the second term
sum to \(s=S\), interchanging k and s. For each k the sum of
\(s\min(1,k/2^s)\) over \(2^s\ge k/(C+1)\) is
\(O_C(1+\log k)\), and only \(k\le(C+1)2^S\) occur.
The resulting bound is \(o(S)\) by dominated convergence
after division by S.

After that first jump, the step at offset \(j\ge1\) in F
contributes to \(I(P;F)\) at most
\[
                      h(j,j)-h(n+j,j).                          \tag{7}
\]
Indeed compare the conditional prediction given P and the F
prefix to the reference prediction from the F prefix alone
under m. With P nonempty the first prediction is exactly the
one under m from the \(n+j\) letters. Relative entropy
to the reference dominates the conditional mutual information.
Drop the nonnegative restriction to nonempty P in that
integral, retaining \(d\le j\). This gives (7) by the chain
rule. All first-jump data are already known once that jump
is in the prefix.

The sum of (7) over \(1\le j<Cn\), divided by n, also tends
to zero in dyadic Cesàro mean. To see it, write
\(L_i=h(2^i,2^i)-h(2^{i+1},2^i)\ge0\).
Then \(\sum_{i\le S}L_i=o(S)\) by telescoping and (6),
since increasing the age cutoff costs at most the added
\(e_k\)'s. For \(2^i\le j<2^{i+1}\) and
\(n+j\le2^{s+b}\) with fixed b, (7) is at most
\(\sum_{d=i}^{s+b-1}L_d+\sum_{2^i<k\le2^{i+1}}e_k\).
This uses the nonnegative entropy losses at each fixed age
and their monotonicity in history length. The weight of that
j-block is at most \(2^{i-s}\). Summing in s to S now costs
\(O_b(1)\) per \(L_d\) and per \(e_k\) through index
\(S+b\) or age \(2^{S+b}\), respectively, by geometric
summation. Thus (5) follows by (4) and subsequence selection.

## 3. Observation and translation information

For a real variable W use \(O_s(W)=W-e^{-s}U\), U uniform
on \([0,1]\), independent of the path. Observations of two
different variables use independent offsets. At each increase
of precision by \(\log2\), giving the first binary digit of U
is equivalent to giving the finer observation together with
an independent fair bit. Indeed
\[
 O_{s+\log2}=O_s+e^{-s}\lfloor 2U\rfloor/2
\]
uses the new offset \(\{2U\}\). We use this coupling for nested
information comparisons. When comparing sample predictions
across scales we instead fix the same U.

Put
\[
 X=x_n,\qquad Y=\rho^n x_0,\qquad V=Y-X.
\]
Then V is determined by P and lies on the grid
\(Q^{-n}\mathbb Z\). Take \(K>\log Q+2\), then fix an integer
C with \(C\beta>K+2\) in (5). We claim, along that subsequence,
\[
\begin{split}
 H(P\mid A,Y)&\ge nc-o(n),\
 H(P\mid A,O_s(Y))&\le nc+o(n)\qquad (s\text{ in a bounded interval}),\
 I(P;O_s(X)\mid A)&=o(n)\qquad (s\le Kn+n).                    \tag{8}
\end{split}
\]
The first inequality follows from \(H_m(P\mid A_0,x_0)=nc\)
by the chain rule, removing \(1_B\) at cost (3), and using
that P is known on the complement. For the last estimate
give F. The remaining X lies in an interval of length
\(\rho^{-Cn}\) by the affine equation. A signal known to lie
in an interval of length L observed with uniform noise of
width h gives information at most \(\log(1+L/h)\), by the
maximum entropy bound on its enlarged support. Use (5).

For the middle estimate it suffices to omit A. Let t be
the first nonzero date in P. Use
\[
       z=\rho^{-n}O_s(Y),\qquad
       t'=\left\lfloor-\log_\rho\max(|z|,e^{-s}\rho^{-n})
                                                 \right\rfloor .
\]
Since \(x_0=\rho^{-t}x_t\), we have
\(|t'-t|\ll_s1+D_t\), uniformly on compact s-intervals.
Thus giving t and its label costs \(o(n)\). Indeed a code
uses \(O_s(1+\log(1+D_t))\) nats, whose integral is bounded by
the integral over E of that cost at the origin times
\(\min(n,d_0)\), by counting first hits. Use (2).

Step i after that first hit has conditioning consisting of
the previous i labels and \(O_{(n-i)\beta+s}(x_i)\). On
\(d_i\le i\) these are ordinary conditional kernels under m,
since B is already certain. At bounded ages their integrated
entropies converge to the corresponding contributions to c
as both i and \(n-i\) increase. For detail on a finite age
slice, conditioning further on the exact phase and full
past gives the lower bound. For an upper bound use only
a fixed finite past and partition the observed phase at
continuity points of the phase law on the slice. The
resulting finite distributions converge, and refining gives
the assertion by martingale convergence. At precision
\(v=(n-i)\beta+s\) use the code of §1 with depth estimated
from \(\max(|O_v|,e^{-v})\), clamping below at one.
This estimates \(\min(D_i,1+v)\) to bounded error for
\(v\ge0\). Thus for the contribution from ages greater than
J the jump cost is bounded by the tail of the integrable
jump cost in §1. The zero cost is bounded by a constant
times
\[
        \int_{d_0>J}(1+D_0)^{-2}\,dm
               + m(B)/(1+\max(v,0))^2.
\]
This includes the bounded negative precisions with an
enlarged constant. The last term sums over i to \(o(n)\).
Taking J large proves (8).

Let \(O_X=O_s(X),O_Y=O_s(Y)\). Write \(L_s\) for the
**realized** mutual information, given \((A,O_X,O_Y)\), of P
with the pair of first bits of the two offsets. Thus
\(0\le L_s\le2\log2\). From the two extreme precisions,
\[
               \frac1n\int_0^{Kn}\int L_s\,ds
                                   \ge c\log2-o(1).             \tag{9}
\]
Indeed for the initial precision \(0\le s\le\log2\), give
Y exactly as extra data, then \(O_X\) costs at most a
constant per path since X is bounded. Hence the remaining
P entropy is at least \(nc-o(n)\). At \(s\ge Kn\) the two
observations determine V for large n. Given V and Y each
intermediate \(x_i\) is determined modulo one. More
explicitly
\[
   x_i=\rho^{i-n}Y+c_i,\quad c_i\in Q^{-i}\mathbb Z,\qquad
                -V-\rho^{n-i}c_i\in Q^{-(n-i)}\mathbb Z .
\]
The two arithmetic conditions determine \(c_i\) modulo one
by coprimality. With \(O_Y\) in place of Y the possible
representatives at date i thus lie in one interval of length
\(e^{-Kn}\), or two such intervals near the endpoints.
For each i with two possibilities pay a single bit.
The expected cost is at most
\((n+1)\log2\,m\{1/2-|x_0|\le 2e^{-Kn}\}=o(n)\).
The chosen pieces determine each letter for n large by
integrality. This bounds the final conditional entropy.
Now integrate the information difference at step \(\log2\)
to obtain (9), using the initial and final bands.

For comparison, the integrated information gains at either
**single** observation tend to zero after division by n,
by (8). We record a local form. For \(W=X,Y\), let the
prior of W given A in coordinates \(z=(W-O_s(W))e^s\)
be denoted by \(\lambda_W\), and the one given \((A,P)\)
by \(\lambda_W^P\). These are the measures **before** applying
the observation, expressed in coordinates using its realized
value. For any fixed interval I of positive length and any
fixed equal dyadic subdivision of it, consider the two
probability vectors of its subintervals in these measures
normalized on I. Write \(D_I^W\) for the relative entropy
of the second vector against the first. Then
\[
       \frac1n\int_0^{Kn}\!
           \int 1_{\{U_W\in I\}}D_I^W\, ds=o(1).               \tag{10}
\]
Indeed on \(U_W\in I\), the offset relative to I is uniform,
and the observation becomes a dither at precision
\(s-\log |I|\), by subtracting a known multiple of
\(e^{-s}\). More precisely the integral on that event is
bounded by \(|I|\) times the integral for a fresh full
uniform offset at the new precision, since the allowed
offsets are cut down by \([0,1]\). The latter relative
entropy is the information gain for a fixed number of
binary refinements, which integrates to \(o(n)\) by (8)
and telescoping. This argument takes place on finite
measures and all the conditioning kernels can be chosen
simultaneously for countably many tests.

## 4. Two different local translations

Suppose \(c>0\). Use [DITHER_SCALE](DITHER_SCALE.md) and
the selection (12) of [DITHER_JOINT](DITHER_JOINT.md),
including its convention of two conditional samples. We work
on events of bounded measure and measure bounded below where
\[
                    \|W_{P_1}-W_{P_2}\|_1>\eta .
\]
These are the conditional laws of the pair of half-interval
indices given the observations and the indicated P.

We list properties on a subsequence of pairs of samples.
All offsets here are relative to the same observed left
endpoints \(O_X,O_Y\), in units \(h=e^{-s}\).
Write their values in sample i as \(u_i,v_i\), and the
relative translation as
\[
             b_i=v_i-u_i=(O_X+V_i-O_Y)/h .
\]
Pass to limits of the four offsets and both translations,
using the same symbols with a superscript * for limits.
We may and do arrange the following properties.

1. All four limiting offsets avoid \(0,1/2,1\).
   In each conditional sample law given P and both
   observations, the mass of either offset near these three
   points tends uniformly to zero with the radius, in
   limsup along the selected pairs.
2. For every fixed interval I from a countable list and
   either W, when the corresponding actual limiting offset
   lies in its interior, the single-observation priors
   \(\lambda_W\) and \(\lambda_W^{P_i}\) normalized on I
   have vanishing differences on every fixed equal dyadic
   subdivision. We use all nondegenerate rational intervals
   and the intervals \([-\rho^k,\rho^k]\), \(k\ge1\).
3. For the first sample there are increasing lengths
   \(l_j\to\infty\) such that the averages over
   \(0\le k< l_j\) of each of
   \[
        D^X_{s-k\beta},\quad
        \overline D^X_{s-k\beta},\quad
        \overline D^Y_{s-k\beta}
   \]
   have limsup at most \(1/j\). These residuals do not
   condition on P. The coarser observations use the same
   offset, or average over it in the barred versions.

Indeed the shrinking-offset property in the selection
also bounds the corresponding integrals of conditional
probabilities on its observation event. Use Markov's
inequality there and take radii decreasing sufficiently
fast to give summable exceptional measures for item 1.
Use (10), Pinsker and the (11) of DITHER_SCALE for
items 2 and 3. In item 3 choose lengths with summable
exceptional measures. Take all the exceptional upper bounds
to have sum below half the lower measure given by (12).
Impose successively more of the finite requirements and
pass to a diagonal subsequence. This proves the assertions.

We claim \(b_1^*\ne b_2^*\). Otherwise call the common
value b. Conditional on P and both observations, the X
offset law is the prior given P restricted to
\([0,1]\cap([-b_i,1-b_i])\) and normalized there.
The Y offset is the X offset plus \(b_i\). Choose a rational
interval strictly inside the common limiting intersection
that contains both limiting X offsets in its interior and
misses only narrow strips at the endpoints. By item 1,
truncating the two conditional laws to this interval
costs arbitrarily little probability. Now item 2
compares the two normalized X priors there at every fixed
dyadic resolution, via the same prior without P. The
four probabilities of the bit pair must agree in the limit
up to the cost of truncation. In detail, the thresholds
in X coordinates are \(1/2,1/2-b_i\); cells containing a
threshold or lying between the two moving thresholds for
the second bit have arbitrarily small total probability
at sufficiently fine fixed resolution, again by item 1.
Thus the asserted separation of the two bit-pair laws
is impossible.

## 5. Normalizing the local measures

By a passage to a subsequence, for each \(W=X,Y\) and each
k normalize its three priors (without P, and with either P)
on \([-\rho^k,\rho^k]\), and take weak limits there,
viewing them as probabilities on a compact interval.
Item 2 shows that the three limits coincide. We explain
why none of the needed mass can escape through successive
interval boundaries.

For arbitrarily large **fixed** \(k\) we may require, along
the subsequence, that for \(L=\rho^k\) both priors without
P give at least half their mass in \([-L,L]\) to
\([-L/4,L/4]\), up to a harmless change of those fractions.
Here is a verification. Fix an integer d with \(\rho^d>5\).
If the prior mass in the radius \(2Lh\) about the actual
signal of sample 1 exceeds twice that in the radius
\(Lh/8\), then the offset-averaged squared residual at
width \(\rho^d Lh\) is bounded below by a fixed constant,
as in (13) of DITHER_JOINT. For L large, the ball of
radius \(Lh/8\) lies in \([-L/4,L/4]\) in observed
coordinates and \([-L,L]\) lies in the larger ball.
Thus every failure forces that lower bound. Pass also to
limits of the bounded residual numbers at each k.
Item 3 shows that the indices with either limiting number
at \(k+d\) above half the lower bound cannot contain a tail.
This proves the claim.

At such an L denote the two common weak limits by
\(\alpha_L,\zeta_L\). On \((-L+3,L-3)\) one has
\[
            \zeta_L=C_i\,\tau_{b_i^*}\alpha_L,\qquad i=1,2,
                          \qquad 0<C_i<\infty ,                \tag{13}
\]
where \(\tau_b\) is translation by b. Indeed before
normalization the priors with \(P_i\) are exactly related
by this translation with shift \(b_i\). After restriction
and normalization test against continuous functions
supported in the interior, taking limits of the shifts.
A cutoff equal to one on \([-L/3,L/3]\) bounds the ratios
of the normalizers above and below, by the positive central
mass for both limits. A further subsequence gives (13).

Consequently \(\alpha_L\) is proportional to its translate
by \(b_1^*-b_2^*\ne0\) on \((-L+5,L-5)\). In particular
it gives positive mass to \((-3,3)\): a point of support
in \([-L/4,L/4]\) can be moved there in steps of size
at most two, staying in the interior in question.
The same holds for \(\zeta_L\). Take L large enough for
these inclusions. Normalize all priors instead by the
integral of a fixed continuous cutoff positive on
\((-3,3)\) and supported on \([-4,4]\). For arbitrarily
large L above, these integrals in the L-normalization
have strictly positive limits. Hence in the new
normalization the priors converge vaguely to nonzero
locally finite measures \(\alpha,\zeta\), the same with
or without \(P_i\). This follows by testing each compactly
supported continuous function inside one such interval.
The two translation relations now hold on the whole line,
with positive finite constants, by taking the normalizer
ratios as above.

As in [NOISE §5](../rational/NOISE.md), this gives
\[
                    d\alpha(z)=e^{tz}d\lambda(z)
\]
for some real t and a nonzero periodic locally finite
measure \(\lambda\) of period \(|b_1^*-b_2^*|\).

## 6. Coarser observations

Look at the first X sample and noise width \(Lh\),
\(L=\rho^k\), with the same offset \(u_1\). Its conditional
mean without P is obtained by restricting the same X prior
to the interval
\[
           [-(L-1)u_1,\ u_1+L(1-u_1)]
\]
in the original observed coordinates. Its squared residual
is the square of the difference of this mean from \(u_1\),
divided by \(L^2\). For each fixed large k, any limiting
mean is obtained by using \(\alpha\) on the open limiting
interval, possibly including fractions of either endpoint
mass. Indeed the cutoff-normalized restrictions have bounded
mass on compact sets, and their subsequential weak limits
agree on the interior and are bounded by \(\alpha\) at
the endpoints, by vague convergence. The interior has
positive mass for L large.

If \(t>0\), the resulting mean divided by L tends as
\(k\to\infty\) to \(1-u_1^*\), uniformly over the endpoint
choices. If \(t<0\), it tends to \(-u_1^*\). These are
the two geometric-tail estimates obtained by summing
over periods from the favored endpoint, with at least
one whole period in the interior next to it. For \(t=0\)
the mean divided by L tends to \(1/2-u_1^*\) by the
equal masses of the complete periods. All three numbers
are nonzero by item 1. Thus the limiting squared residuals
are bounded below by a fixed positive constant for all
large k. This contradicts item 3 and proves (1).
