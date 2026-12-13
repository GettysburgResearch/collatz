# A real correction with little new information would force full entropy

**PROPOSED written theorem, using [Endpoint](ENDPOINT.md) §§1–4
and its counting input.** This addresses unbounded sums of the
small additive corrections in limits of long integer paths.
It applies in particular throughout the candidate fourfold cycle
band. It does not exclude that band.

## 1. Statement

For fixed $\eta>0$ take $X\to\infty$, $N\ge X^\eta$ and
integers
$$
  X\le Y_i<2X,\qquad
  2^{b_i}Y_{i+1}=3Y_i+C_i,\qquad 0\le i<N-1,                        \tag{1}
$$
where $b_i$ are integers and $C_i$ lie in a fixed finite set of
integers. Write
$$
 u_i=\log_2(Y_i/X),\quad y_i=2^{u_i},\quad
 \gamma=\log_2 3,\quad D_i=\frac{C_i}{3 y_i}.
$$
In particular $u_{i+1}=u_i+\gamma+O(1/X)\pmod1$.
Pass to any weak limit $\mu$ of the local laws of $(u_i,C_i)$
from a uniformly sampled origin, obtaining a stationary two-sided
process with shift T. One may include further marks on compact
metric spaces. Write $D=D_0$ on this limit. Its angles satisfy
$u_i=\{u_0+i\gamma\}$ with $u_0$ uniform and the limiting windings
are $b_i=\lfloor u_i+\gamma\rfloor$ almost surely. Endpoints of
angular intervals and the cuts have zero mass.

Let E be an invariant event of positive probability. On the system
conditioned on E suppose there are measurable, almost surely
finite real functions f,g with
$$
             D=f+g\circ T-g,                                       \tag{2}
$$
where the stationary process of f has entropy zero. No moments
of f or g are required. Then the entropy of this conditional
system is **at least $\log 3$ per date**, with natural logs.
More precisely the circle process
$$
                  r_i=-y_i g\circ T^i\pmod1
$$
conditionally on the angles and the full f process has uniform
law on solutions of
$$
              2^{b_i}r_{i+1}=3r_i+3y_i f\circ T^i\pmod1 .          \tag{3}
$$
Uniform law here means Haar probability on the corresponding
translated compact subgroup on each finite interval.

Consequently, in the process with just the angles and the
$C_i$ from a common two-symbol alphabet, (2) is impossible on
**any** such E. The same conclusion holds whenever every positive
invariant restriction has entropy less than $\log 3$.

Here is an implication not requiring one to look for g. Under
this last entropy hypothesis, for any real f of zero process
entropy and any fixed $R<\infty$, $R\ge0$,
$$
 \boxed{\quad
  \lim_{n\to\infty}\sup_{a\in\mathbb R}
          \frac1n\sum_{m=0}^{n-1}
         \mu\left(\left|\sum_{j<m}(D-f)\circ T^j-a\right|\le R\right)
               =0 .
       \quad}                                                      \tag{4}
$$
In particular the sums do not remain tight after subtracting
any fixed mean, or any fixed measurable function of the irrational
rotation at each date. The process limit precedes the Cesàro limit
in (4).

For the ordinary Collatz application use consecutive odd states
$2^{a_i}x_{i+1}=3x_i+1$ in $[s,4s)$, with $s\to\infty$ and
length at least a fixed power of s. Choose $X=2s$ and $Y_i$
the unique dyadic lift into $[X,2X)$. Then
$C_i=Y_i/x_i\in\{1,2\}$, so $D_i=2s/(3x_i)$. This is also the
normalized logarithmic correction to within $O(1/s)$ per date,
$$
                 2s\log(1+1/(3x_i))=D_i+O(1/s).
$$
A growing sequence of primitive cycles with this spread has the
required polynomial length by the usual two-logarithm lower
bound applied to the cycle product. Thus (4) constrains the
fluctuations even when the cycle mean is subtracted. For cycle
means this follows by taking a subsequence where the means converge,
which they do along the process convergence. No bound on the rate
of departure from bounded intervals is obtained.

## 2. A translated phase with a measurable correction

Let $f_i=f\circ T^i$, $g_i=g\circ T^i$ and extend f and g by zero
off E. The process formed by the angles, the indicator of E and
the $f_i$ has entropy zero. For the angle this follows first for
interval partitions by the linear number of cuts under rotation,
and then by approximation. The other conclusions follow by adding
the entropy bounds for finite names and conditioning on the
invariant event. We use only finite quantizations of observations
of this process, including functions of the full sequence.

As in [Rajchman §1](RAJCHMAN.md), augment the finite arrays by
observations $g_i^{(X)}$, $1_E^{(X)}(i)$ and any bounded
zero entropy marks needed below so that their joint local laws
converge to the indicated functions of the limiting process.
The binary observations can be chosen binary. Use ordinary finite
values for $g_i^{(X)}$ by truncation, allowing the truncations to
grow. In this section use unadorned subscripts also on these finite
arrays when there is no ambiguity. Define
$$
    Z_i=Y_i-y_i g_i,\qquad d_i=D_i-(g_{i+1}-g_i)
$$
on the finite arrays. On E the limit of the latter observation
is f in joint law. Off E no such assertion is needed.

For each fixed real $t\ne0$, and any bounded observation w of
the angles, indicator and f process with $|w|\le1$, we claim
for the finite arrays
$$
                \frac1N\sum_i 1_E(i) w_i e(t Z_i)=o(1).             \tag{5}
$$
The claim is along the chosen sequence of joint convergence.
In particular $e(tZ_i)$ itself need not be a function of the
unmarked limiting array for nonintegral t.

### Recording the translated test

Put $L=\log X$, $n=\lfloor L/10\rfloor$. Average the sum in (5)
over translates $0\le h<n$ as in Endpoint §4. On all but $o(N)$
launches i the windings over the window are
$B_h=\lfloor u_i+h\gamma\rfloor$ up to time h. This follows by
the power saving discrepancy in Endpoint §1 and the $O(n/X)$
maximum angular error. Put $\Gamma_h=3^h/2^{B_h}$,
$P_h=\sum_{j<h} D_{i+j}$. On such launches, uniformly for $h<n$,
$$
        Z_{i+h}=\Gamma_h Y_i+y_{i+h}(P_h-g_{i+h})+O(n^2/X).        \tag{6}
$$
Indeed the affine recurrence gives the correction
$\sum_{j<h}\Gamma_h C_{i+j}/(3\Gamma_j)$, and
$\Gamma_h/\Gamma_j=(y_{i+h}/y_{i+j})(1+O(n/X))$.
There is no error multiplied by $g_{i+h}$ in (6).

We show that to arbitrary fixed accuracy in mean over i and h
the translated tests can be replaced by
$$
                         a_{i,h} e(t\Gamma_h Y_i),
          \qquad |a_{i,h}|\le1,
$$
with only $\exp(o(n))$ joint records of $(a_{i,h},B_h)_{h<n}$.
The point here is the distinction between a zero entropy real
process and bounds for its fine quantizations on growing blocks.
We will use only **fixed** quantizations before taking a limit.

Fix an accuracy $\xi>0$ and a large integer H. Split the n dates
into consecutive blocks of H dates, discarding a final shorter
one. Use the following information.

* Record the $B_h$ and $u_i$ within $n^{-2}$ using $O(\log n)$
  bits. This gives $y_{i+h}$ to $O(n^{-2}+n/X)$ by the known
  windings. Record the bounded weights $w_{i+h}$ and the binary
  indicators to fixed accuracy $\xi$ and exactly, respectively.
  By (3) of Rajchman this uses $o(n)$ bits off $o(N)$ launches.
* At each block start $h_0$, record $P_{h_0}$ within $\xi$.
  The first is zero and consecutive values differ by $O(H)$
  since D is bounded. For an active block also record
  $g_{i+h_0}$ within $\xi$, or skip it if $|g_{i+h_0}|>H'$,
  with $H'\in[H,2H]$ a continuity threshold.
  The cost, including flags, is $O((n/H)\log(2H/\xi))$ bits
  for $0<\xi<1$. Blocks with no active dates use zero
  coefficients. Skip mixed blocks. Their proportion tends to
  zero for fixed H by invariance of E.
* On an active block the reconstruction uses
  $$
      P_h-g_{i+h}
        =P_{h_0}-g_{i+h_0}
                       +\sum_{h_0\le j<h}d_{i+j}.
  $$
  Quantize $d_{i+j}$ where active to accuracy $\xi/H$ in
  $[-M,M]$, using a separate overflow symbol and a dummy
  symbol where inactive. Choose the boundaries null for the
  active limiting law. This finite process converges in local
  law to the corresponding marked quantization of f, hence
  its word costs $o(n)$ bits outside $o(N)$ launches by
  Rajchman (3). Skip blocks with any active overflow.

Give skipped dates zero coefficients. Averaged over launches,
the proportion of active dates lost to skips is at most
$$
       \mu(E\cap\{|g|>H'\})+
                 H\mu(E\cap\{|f|>M\})+o(1).
$$
Indeed at each offset the launch average differs from the
ordinary empirical average by $O(n/N)$ for any bounded test.
The first term can be made arbitrarily small with H, and the
second with M for fixed H. On retained blocks $|P_h-g_{i+h}|$
is $O(n+H+HM)$, so the error made by the angular approximation
is $o(1)$ for fixed H,M. The remaining phase and weight error
is $O_t(\xi)+o(1)$. This proves the required approximation.
Formally choose $H\to\infty$ and then the corresponding M along
a diagonal tending to infinity sufficiently slowly that all
the preceding fixed-parameter estimates hold, including the
word sizes and exceptional proportions. Thus the logarithmic
record count divided by n tends to zero. No integrability or
uniform entropy estimate for increasingly fine quantization was
used.

### Applying the finite product estimate

If (5) fails with a fixed positive lower bound, take the preceding
accuracy sufficiently small. As in Endpoint §4 one then has one
record cell of mass $X^{-o(1)}$ on which the Fourier transform of
the conditional law of $y_i$ has mean modulus at least a fixed
$p>0$ at the frequencies $tX\Gamma_h$. Their signed sums are
distinct, separated by at least $|t|X/(2\cdot3^n)>1$ by the same
least-index argument modulo three. They lie in $[-XL,XL]$ for
$|t|\le1$. For larger fixed t, cover $[-2|t|XL,2|t|XL]$ by a
bounded number of intervals of length $XL$. The proof of
Endpoint (9), which uses only differences within each interval,
holds on each interval without change. Applying (9) to the
original angular array with its cell mask costs only $X^{o(1)}$
for each fixed r. If the constant in the angular error bound
is larger than one, apply that estimate with scale $X/C$ for a
sufficiently large fixed C, subdividing the frequency interval
again and decreasing $\eta$ if necessary. The exponential lower
bound from the Riesz product in Endpoint §4 contradicts this
upper bound exactly as there. This proves (5).

## 3. The circle process and entropy

On the limiting system conditioned on E, (3) follows from
$C_i=3y_iD_i\in\mathbb Z$ and (2). To check the conditional
Haar assertion on $[0,m]$, take an integer vector
$(l_0,\ldots,l_m)$. On one angular cell with fixed windings put
$$
              c=\sum_{j=0}^m l_j\Gamma_j.
$$
On the finite arrays, (6) for these fixed offsets gives, in
probability on active dates of the cell,
$$
    \sum_{j=0}^m l_j Z_{i+j}
     = c Z_i+\sum_{j=0}^m l_j y_{i+j}\sum_{k<j}d_{i+k}+o(1).
$$
The replacement of $\Gamma_j y_i$ by $y_{i+j}$ now incurs
$O_m(|g_i|/X)$, tending to zero in probability by joint
convergence to a finite real function. The exponential of the
second sum converges jointly to a mark of the angles and f.
A bounded test of those processes, the indicator of the cell
and this last exponential can be used together in (5). More
explicitly, augment by their limiting product as a mark. The
difference from the corresponding finite product tends to zero
in probability on active dates, by joint convergence including
the $d_{i+k}$ and nullity of angular boundaries. Since
$e(Z_i)=e(-y_i g_i)$ on the arrays, (5) for $t=c\ne0$ proves
that the conditional expectation of
$e(\sum_j l_j r_j)$ vanishes.

On this cell the homogeneous solution group of (3) is the circle
$$
           v\mapsto(3^j 2^{B_m-B_j}v)_{0\le j\le m}.
$$
The endpoint multipliers are coprime, which gives this
parametrization by the elementary argument of
[Boundary §2](BOUNDARY.md). Its characters are nontrivial exactly
for $c\ne0$. Thus all nontrivial conditional Fourier coefficients
on the translated solution circle vanish. This argument works for
each integer vector and every fixed interval. The use of (6)
before taking the limit avoids dividing a single circle coordinate
by an integer.

For fixed angles and f, the initial coordinate is uniform and
given each past the next coordinate has the $2^{b_i}$ roots with
equal weights. Indeed the projection of one finite solution
circle onto its prefix is a translated covering of that degree,
preserving Haar measure. Partition the circle into eight equal
half-open arcs, so each of at most four possible roots occupies a
different cell. Conditional on the continuous past of a finite
interval, the angles and f, the next cell has entropy $b_i\log2$.
Conditioning just on the past cells cannot give a smaller entropy.
The mean of $b_i$ on E is $\gamma$ by unique ergodicity of the
angular rotation. The entropy chain rule therefore gives a rate
at least $\gamma\log2=\log3$ for these names.

If the system consists just of the angles and binary $C_i$, its
rate is at most $\log2$ on any positive invariant restriction.
Indeed a fixed finite observation can be approximated with
arbitrarily small error probability by an interval partition of
the angle and a fixed finite window of symbols. An n-name of
the latter observations has $O(n)$ possible angular names and at
most $2^{n+O(1)}$ symbol names. The per-date cost of correcting
the approximation errors tends to zero with their probability
by the binary entropy bound. This proves the stated exclusion.

## 4. Passing from bounded sums to a transfer function

Let $F=D-f$. If (4) fails, choose $n_k\to\infty$ and centers
$a_k$ witnessing a fixed positive average. On the product of
the process space with $[-\infty,\infty]$ take the laws
$$
    \frac1{n_k}\sum_{m<n_k}
       \mathcal L_\mu\left(T^m z,                       \sum_{j<m} F(T^j z)-a_k\right).
$$
Pass to a weak limit. Its base projection is $\mu$ and it gives
positive mass to the finite strip with second coordinate in
$[-R,R]$, by closedness. It is invariant under
$(z,v)\mapsto(Tz,v+F(z))$, fixing both infinities in the
second coordinate. To see this, translation of the empirical
list costs only $2/n_k$ against bounded tests of norm one.
Approximate the finite measurable F in probability under
$\mu$ by bounded continuous real functions. Every law under
consideration has this same base projection. Translation by
a real error tending to zero changes bounded continuous tests
on the compactification uniformly little, as is seen in the
coordinate $\arctan v$. This proves invariance by approximation.

Restrict the invariant measure to finite second coordinate and
normalize. Its base projection is a nonzero invariant probability
absolutely continuous with respect to $\mu$. Its Radon–Nikodym
derivative is invariant since T is invertible. On the positive
set E of that derivative the conditional laws on the real line
satisfy $\nu_{Tz}=\nu_z+F(z)$, where the right side denotes
translation. Taking the lower median gives a finite measurable
$g(z)$ with $g(Tz)=g(z)+F(z)$ almost everywhere on E. This is
(2), impossible by the entropy hypothesis. This proves (4).

**Open.** The argument allows sums that spread on scales growing
arbitrarily slowly, with possible returns on a sparse set of
times. It gives no incompatibility with the full-period closing
identity of a cycle. A general convergence argument has not
been obtained.
