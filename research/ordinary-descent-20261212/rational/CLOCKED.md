# Sparse recovery with a known clock sequence

**Proposed written theorem.** We extend [NOISE](NOISE.md).
Use all its recurrence, infinite ergodicity and log-return
hypotheses, keeping E defined by the nonzero labels. Let there
also be a two-sided sequence of clock symbols from a finite set.
Include the **entire** clock sequence in every past
\(\mathcal A_i\), even at negative times. The equation is
\[
     Q_i x_{i+1}=M x_i+a_i,\quad |x_i|\le1/2,\quad
     Q_i=3^{r_i},\quad M=2^L,\quad 0\le r_i\le L,                \tag{1}
\]
where \(r_i\) is read from clock i. Allow both representatives
of the half-integer. Suppose
\[
  b_i=\log(M/Q_i),\qquad \frac1n\sum_{i=0}^{n-1}b_i
                      \longrightarrow b>0\quad\text{a.e.}      \tag{2}
\]
Then \(H(a_0\mid\mathcal A_0,x_0)=0\).
The clocks can have arbitrary dependence. We give details of
the changes needed in the infinite-measure proof.

## 1. Changing real coordinates

First, endpoint ties cause no ambiguity on a set of full measure.
A half-integer at a date implies that the phase at the next
date modulo one has denominator a power of three. This property
persists, so the half-integer can occur at most once on a path.
Our hypotheses imply conservativity. Indeed almost the whole
space consists of the finite-height columns of the return map
on E, whose return map preserves the finite restricted measure
by decomposing according to the visits immediately preceding
each return. Recurrence there implies recurrence on every
level. Thus the exceptional set of ties has measure zero,
including at all dates by countability.

Choose \(0<d<b\). Define from the clocks
\[
 U_i=\sup_{j\ge0}\left(dj-\sum_{t=i}^{i+j-1}b_t\right),\quad
 z_i=e^{-U_i}x_i,\quad \beta_i=b_i+U_i-U_{i+1}.
\]
These variables are finite a.e. and \(d\le\beta_i\le C\) for
a constant C, by \(U_i=\max(0,d-b_i+U_{i+1})\).
Also \(U_n/n\to0\) a.e. Indeed for small \(\epsilon>0\) and n
sufficiently large, the sum from n through \(n+j-1\) is at least
\(bj-\epsilon(2n+j)\). Write
\(S_{i,j}=\sum_{i\le t<j}\beta_t\) and \(S_j=S_{0,j}\).
We have the bounded expanding recursion
\[
                 z_{i+1}=e^{\beta_i}z_i+e^{-U_{i+1}}a_i/Q_i .
                                                               \tag{3}
\]
In particular \(\int z_0^2<\infty\) by backward summation as
in NOISE. The symbolic estimates (4) and (5) there still hold.
For (5) include the entire clock sequence along with each
finite history in the approximation increasing to the past.

## 2. The moving bands of precision

Use the observation notation of NOISE with state z. All
precisions determined by the clocks are known in the conditioning.
The residual and variance at precision \(S_j+u\), after shifting
the state origin from 0 to \(-j\), are functions on
\[
                   \mathcal D=\{(\omega,u):0\le u<\beta_0\}
\]
with measure \(dm(\omega)\,du\), times the independent noise.
The fields in NOISE (8) are now
\[
 \sigma\big(u,\mathcal A_{-j},
          z_{-j}+e^{-S_{-j,0}-u}Z\big).
\]
They still decrease by (3), since u and all clocks are known.
Denote the integrated squared residual on this band by \(B_j\).
As before \(B_j\) is nondecreasing. We have
\[
     \sum_{j<n}B_j
        =I(z_0;z_0[S_n]\mid\mathcal A_0)
           -I(z_0;z_0[0]\mid\mathcal A_0)
        \le nh+\tfrac12\int z_0^2 .                             \tag{4}
\]
Indeed integrate the Gaussian information identity conditionally,
split at the clock-dependent boundaries \(S_j\), then shift
by j to get the individual bands. To bound the final information
give the first n labels. The remaining state is observed at
precision zero and has the original integrated second moment.
Thus \(B_j\le h\). The proof of (8) in NOISE applies to give
\(L^1\) convergence of the squared residuals on \(\mathcal D\)
times Gaussian probability. As there, the variance is approximable
with arbitrarily small \(L^1\) error and vanishing \(L^2\) error
by one fixed \(L^2\) function on this same space.

Here and below an integral in precision s on an interval
\([0,C'n]\), with weight \(ds/n\), may be estimated for
nonnegative integrands by summing over the **whole** bands
\([S_j,S_{j+1})\) for \(j\le C'n/d+1\). This applies also to
random subintervals inside this range and fixed enlargements.
A bounded initial interval slightly below zero is harmless by
the integrated second moment. Thus the size and support
approximations used for (13) of NOISE stay valid.

For clarity, the coarser-scale assertion replacing (9) there is
\[
 \lim_{l\to\infty}\limsup_{n\to\infty}
 \frac1n\int_0^{C'n}\!
    (m\times\gamma)\left\{\frac1l\sum_{0\le k<l}V_{s-k}>\eta\right\}
                                                   ds=0,         \tag{5}
\]
for any fixed positive \(C',\eta\). Here \(V\) is the normalized
conditional variance defined with z. Use the suspension flow
on \(\mathcal D\) that adds real time to u, moving to the
next path shift whenever u crosses \(\beta_0\), and its
inverse for negative time. It preserves the displayed measure
by translation on the strips and shift invariance. The noise
coordinate stays fixed. At a point of band j the coarser
precision \(s-k\) is exactly the image in this suspension
at time \(-k\) after shifting the origin to j. Its new band
index differs from j by at most \(k/d+2\).

To check the error terms, approximate the shifted variances on
each band as after (4). In the normalized integral of the
average, the sum of the \(L^1\) errors is arbitrarily small by
summing the full bands for the variable \(s-k\), separately
for each k. The same holds with squared \(L^2\) errors by
Jensen. Fixed initial bands, or negative precisions, cost
\(o(1)\) for fixed l, using (4) and the second moment.
For the fixed approximant the whole-band sum after shifting
is bounded by a constant times the squared \(L^2\) norm of
its suspension averages at integer times. This tends to zero.
The time-one map has no nonzero invariant \(L^2\) functions.
Otherwise average the absolute square of such a function
over one time unit to obtain a nonzero integrable flow-invariant
function. On almost every noise slice, invariance forces
constancy along the vertical segments and then invariance
under the base shift (use Fubini for translations along the
flow). Infinite mass and ergodicity preclude that function.
This proves (5).

## 3. Separating the finite words

In NOISE §3 take
\[
                X=z_n,\qquad Y=e^{S_n}z_0,\qquad V=Y-X.
\]
The translation V is a function of P and the clocks. It
determines P given Y and the clocks by the same coprime
denominator argument, now with products of the \(Q_i\).
Conditional on clocks, it lies on the grid of step
\[
                          e^{-U_n}/\prod_{i<n} Q_i .
\]
Use \(K>L\log3+2\) in NOISE (10). For \(U_n\le n\)
the same rounding proof works. For the other clocks give P
in full. Their cost is
\[
   \sum_{i<n}\int 1_{\{U_n>n\}}\, f\circ T^i\,dm=o(n),
\]
where \(f\) is the integrable entropy of the probability
vector of \(a_0\) given \(\mathcal A_0\). Indeed after shifting,
the indicator is bounded by
\(1_{\{\max_{j\le n}U_j>n\}}\), which tends to zero almost
everywhere by §1. This proves the needed fine-grid estimate.
For NOISE (11) use (3) and choose the length multiplier of
the future labels greater than \(K/d\).

For the Y observation in NOISE (12), at date i the precision
is \(S_{i,n}+O(1)\), at least \((n-i)d-O(1)\). Conditional on
the clocks, more precise Gaussian observations dominate the
coarser ones. The same Cesàro upper bound for the conditional
entropy therefore works. The lower bound \(nc\) is unchanged.
This establishes (10)–(12) of NOISE. The two-sample argument
uses exactly those estimates and the consequences of (4)–(5)
here. For its Y variances take the precision
\(S_n+s-\log\sqrt2\) and use the random subinterval comparison
after (4). At the coarser observations in NOISE §6 replace
\(\rho^k\) by \(e^k\). The contradiction with (5) proves the
clocked assertion.
