# Polynomial tests and additive patterns for the actual component colours

**Proposed written theorems, source-qualified.** Use the ordinary
shortcut \(T(2n)=n,\ T(2n+1)=3n+2\) on positive integers.
Suppose \(f\) is bounded and complex valued with
\(f(Tn)=f(n)\) at every positive integer. Let d be its ordinary
mean, which exists as recalled in §1. Write \(e(u)=\exp(2\pi i u)\).
For every fixed integer \(k\ge1\),
\[
   \boxed{\displaystyle
      \sup_{P\in\mathbb R[x],\ \deg P\le k}
         \frac1N\left|\sum_{n=1}^N(f(n)-d)e(P(n))\right|
                  \longrightarrow0.}                              \tag{1}
\]
The polynomials may vary at every N. The assertion is uniform
over all such f of supremum norm at most one, using their respective
means.

For example choose any three unions \(B_i\) of components
with densities \(d_i\). A component is an equivalence class
for eventual intersection of forward orbits. The unions may
coincide. Uniformly for such choices,
\[
 \begin{split}
  \#\{x+y+z=N:\ x\in B_1,\ y\in B_2,\ z\in B_3\}
        &=d_1d_2d_3\,N^2/2+o(N^2),\\
  \#\{1\le x<y<z\le N:\ x+z=2y,\
                       x\in B_1,\ y\in B_2,\ z\in B_3\}
        &=d_1d_2d_3\,N^2/4+o(N^2).                               \tag{2}
 \end{split}
\]
In particular, **if there is a positive integer never reaching
one**, then every sufficiently large integer is a sum of three
distinct such failures. One can demand a single specified
nonstandard component containing all three, with the threshold
then allowed to depend on that component. These conclusions use
positive ordinary density for each such component.

The input about high frequencies is the finite-cell method of
[FIBRE_SUMS §1](FIBRE_SUMS.md) and
[FIBRE_FOURIER §§1–3](FIBRE_FOURIER.md), including their named
inputs. Ordinary density alone would give (1) for bounded phase
variation on the whole sample. In contrast, invariance under fixed
translations up to vanishing mean error already handles many
rapidly oscillating phases. We need the cell estimate between
these two ranges.

## 1. Reducing to strict record cones

Use
[PR 231, RECORD_CONES (1)–(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its ordinary positive-integer inputs. For each integer
\(Y\ge3\) let \(E_Y(t,q)\) be the positive sources of a
strict cell as in FIBRE_SUMS and put
\(A_Y=\bigcup_{t,q} E_Y(t,q)\). The union is disjoint and
\(A_Y\) has natural density \(d_Y\). The failures are the
disjoint union of these cones for
\[
   Y\in\mathcal E=\{Y\ge3:\ 22s-35 Q_s(Y)\le0
                            \text{ for all }s\ge1\},
\]
where \(Q_s\) is the ordinary count of odd departures.
Their natural density equals \(\sum_{Y\in\mathcal E}d_Y\).
Thus
\[
  f(n)= f(1)+\sum_{Y\in\mathcal E}
                   (f(Y)-f(1))1_{A_Y}(n),\qquad
  d=f(1)+\sum_{Y\in\mathcal E}(f(Y)-f(1))d_Y .                     \tag{3}
\]
The empirical mean error and the normalized absolute error in
any bounded test from dropping the tail can be made arbitrarily
small in limsup **uniformly** in f of norm at most one. This
follows by subtracting the finite union from the full union.
In particular the convergence of the empirical means is uniform.
A nonstandard component has positive density by taking any unit
\(Y\ge3\) in that component, for example the image of an odd
step there. Its cone lies in the component and has positive
density by RECORD_CONES.

For every fixed integer \(h\ge0\),
\[
              \frac1N\sum_{n=1}^N|f(n+h)-f(n)|=o(1) .              \tag{4}
\]
Indeed take \(m=\lfloor(\log_2 N)/2\rfloor\). Failure of
the states and grades of the pair to agree at m is a test
modulo \(2^m\). It has binary Haar probability \(O_h(m^{-1/2})\)
by the fusion input of FIBRE_FOURIER §2, with a rounding error
\(O(2^m/N)\) on the sampled integers. On agreement, invariance
gives equality of the f values. This proof is uniform on the
unit ball.

## 2. Phases with small one-step variation

Let \(W=W_N\to\infty\), \(W=o(N)\), and let \(\phi_N\)
be real polynomials of degree at most k with coefficients tending
to those of a nonconstant polynomial \(\phi\). We claim
\[
             \frac1N\sum_{n=1}^N f(n)e(W\phi_N(n/N))
                            \longrightarrow0                      \tag{5}
\]
uniformly on the same unit ball. The constant term of f in
(3) already satisfies this. Indeed the Riemann approximation
costs \(O(W/N)\), and the integral tends to zero by integration
by parts off arbitrarily small fixed neighborhoods of the
finitely many zeros of \(\phi'\). We can thus take one fixed
cone \(A_Y\) by (3), ignoring zero-density cones.

It suffices to insert a fixed smooth cutoff \(w(n/N)\)
supported in an interval \([a,b]\subset(0,1)\) on which
\(\phi'\) is separated from zero. Take finitely many such
cutoffs forming a partition away from the endpoints and
separated small neighborhoods of the derivative zeros.
The discarded contributions have arbitrarily small normalized
absolute size by counting all integers there.

Use \(R=2^t3^{-q}\), \(\gamma=\log_2 3\).
By the strict cell bounds of RECORD_CONES §1, a cell meeting
the support has
\[
   cYR\le n\le YR,\qquad
   R\asymp_{Y,a} N,\qquad t-\gamma q=\log_2 N+O_{Y,a}(1).
\]
Here and below Y and the cutoff are fixed. Since strictness
implies \(t-\gamma q\ge (1-22\gamma/35)t\), we have
\(t\asymp\log N\). We may restrict to
\(|q-t/2|\le C_1\sqrt t\) with limsup error tending to zero
as \(C_1\to\infty\). Indeed the weighted counts
\(|E_Y(t,q)|/R\) satisfy (3) of STRICT_ENTROPY. There are a
bounded number of grades per date under the scale restriction,
and
\[
       q-t/2=(1/\gamma-1/2)t-(\log_2 N)/\gamma+O_{Y,a}(1).
\]
The polynomial tail estimate there therefore sums to the
claimed tail, and the number of retained cells is
\(O_{C_1}(\sqrt{\log N})\).

A mark v in a retained cell has source \(n=R(Y-v)\).
In mark coordinates its test is
\[
   g(v)e(\xi\psi(v)),\quad
   g(v)=w(R(Y-v)/N),\quad
   \xi=WR/N,\quad
   \psi(v)=(N/R)\phi_N(R(Y-v)/N).
\]
The amplitude is uniformly bounded and Lipschitz. On the
interval mapping to \([a,b]\), the absolute derivative of
\(\psi\) is bounded above and below and its derivative has
bounded Lipschitz constant, uniformly for large N. Extend
linearly at the ends of this interval, which leaves the
test unchanged because of g. We have \(\xi\to\infty\)
and \(\xi/R=o(1)\).

The normalized cell sums are
\(O((\log(2+\xi))^{-1/2})\), by the proof of FIBRE_SUMS
(3). To be explicit, the case \(\log_2 R<D\) there is absent
for large N because \(\xi/R\to0\), with D the logarithmic
cutoff in that proof. In the signed cell expansion and the
boundary cancellation in its (5), use the test \(g e(\xi\psi)\)
throughout. The two strip and single-cell estimates it invokes
from FIBRE_FOURIER hold for precisely these tests, with the
same bounds for the zero trit mode and the two nonconstant
modes. The weight argument uses absolute values only, so the
proof is unchanged. This estimates each unnormalized sum by
\[
              O\left(\frac{R}{\sqrt t\sqrt{\log(2+\xi)}}\right).
\]
Summing the retained cells and then letting \(C_1\) increase
proves (5).

## 3. An elementary reduction of polynomial phases

Here are details of the inverse step so that no quantitative
version of a polynomial equidistribution theorem is needed.
For any sequence of real polynomials \(P_N\) of degree at
most k, suppose the ordinary means of \(e(P_N(n))\) on
\(1\le n\le N\) stay bounded away from zero in modulus.
After passing to a subsequence and reducing coefficients
modulo one, each nonconstant coefficient has the form
\[
                     a_j/q+O(N^{-j})                              \tag{6}
\]
with fixed integers \(a_j\) and fixed positive q.

We prove this by induction on the degree. Degree zero is
empty, degree one follows by the geometric sum. For higher
degree we give the first steps for a more general mean
\[
                   N^{-1}\sum_{n=1}^N u_N(n)e(P_N(n)),             \tag{7}
\]
with \(|u_N|\le2\) and the analogue of (4) at every fixed
positive shift. Constant weights are included.

Suppose (7) has modulus bounded below along a sequence.
Choose a sufficiently large fixed H, average the shifted sums
for \(0\le h<H\) and replace \(u_N(n+h)\) by \(u_N(n)\).
The error is \(o(1)\), including endpoints. Cauchy–Schwarz
now gives a fixed positive lower bound on the mean of
\[
            \left|H^{-1}\sum_{0\le h<H} e(P_N(n+h))\right|^2.
\]
The diagonal contributes \(1/H\). Hence for some fixed
\(1\le h<H\) after passing to a subsequence, the ordinary
unweighted mean for \(P_N(n+h)-P_N(n)\) stays bounded
away from zero in modulus. Translating the averaging interval
by another fixed shift costs \(o(1)\).
Apply the induction hypothesis in degree at most \(k-1\).
Descending in powers from \(k-1\) to 1, the coefficient of
degree \(j-1\) in this difference is \(jh\) times the old
degree-j coefficient plus a fixed integer combination of
higher ones. Therefore all old coefficients with \(j\ge2\)
are fixed rationals plus \(O(N^{1-j})\) modulo one.

Remove the rational polynomial Q of these coefficients,
with a common denominator q, so \(e(Q(n))\) has period q.
Ignore a scalar phase and write the rest as \(N\Psi_N(n/N)\).
The polynomials \(\Psi_N\) have bounded coefficients and
zero constant term after reducing the linear coefficient
modulo one. Pass to a coefficient limit \(\Psi\).
Average (7) over the shifts \(0,q,\ldots,(H-1)q\) for
any fixed H. Uniformly for each such shift the change in
phase modulo one is
\[
                  hq\,\Psi'(n/N)+o(1)\qquad(0\le h<H).
\]
By (4) for the weights, the limsup of the absolute means is
bounded by
\[
         2\int_0^1\left|H^{-1}\sum_{h=0}^{H-1}
                             e(hq\Psi'(v))\right|\,dv .
\]
Let H tend to infinity. Unless \(q\Psi'\) is an integer
constant, the integral tends to zero by dominated convergence,
since a nonconstant polynomial takes integer values on a
null set. Absorb that rational linear coefficient into Q.
Thus after this step the residual coefficients \(b_{j,N}\)
are \(o(N^{1-j})\) for **all** positive j.

Put \(W=\max_{1\le j\le k} N^j|b_{j,N}|=o(N)\). Either W
is bounded on a subsequence, giving (6), or we can assume
\(W\to\infty\). In the latter case divide the residual
polynomial by W on the normalized variable \(n/N\). This
gives \(\phi_N\) converging along a subsequence to a
nonconstant polynomial since the maximum absolute coefficient
is one. By averaging fixed shifts \(0,\ldots,q-1\), the
periodic multiplier \(e(Q(n))\) can now be replaced by its
period mean at cost \(o(1)\). Indeed the residual phase
changes by \(o(1)\) at each of these shifts. For constant
weights, (5) for the constant function gives a contradiction
in this latter case. This proves the unweighted induction.
For weighted degree one the same reduction starts directly
with \(q=1\) and the linear coefficient reduced modulo one.

Finally take \(u_N=f_N-d_N\) for any sequence in (1).
All the weighted steps are now valid using the proved
unweighted induction on the difference polynomial.
If \(W\to\infty\), (5) for the function and for the constant
gives the contradiction. For bounded W the same averaging
replaces the periodic multiplier by its period mean. The
remaining phases have uniformly bounded total variation on
\([1,N]\). By (3) and the uniform convergence there,
\[
       \sup_{M\le N}\left|\sum_{n=1}^M(f_N(n)-d_N)\right|=o(N).
\]
Partial summation gives a contradiction also in this case.
This proves (1).

## 4. Additive consequences and the open step

Apply Fourier inversion on the unit circle to each relation
in (2), using the colour indicators on \([1,N]\). Replace
them successively by their means on that interval. Each error
term is \(o(N)\) in Fourier supremum norm by (1), times
two \(L^2\) norms of size \(O(\sqrt N)\) by orthogonality.
The integer multiplier \(-2\) preserves circle measure.
For progressions first count all solutions to \(x+z=2y\),
then restrict to \(x<z\) as follows. Partition \([1,N]\)
into a large fixed number J of consecutive intervals of
nearly equal lengths. Use the same replacement on pairs of
intervals ordered strictly from left to right for x and z.
It holds on each interval by subtracting two prefix sums.
Pairs in the same interval cost \(O(N^2/J+N)\). Send J to
infinity after N. The elementary uncoloured counts are
\(N^2/2+O(N)\) for the triple sum and \(N^2/4+O(N)\) for
the ordered progressions. Repeated entries in a triple sum
cost only \(O(N)\). This proves (2).

For exclusion it would suffice, for example, to prove that
for each putative nonstandard component there are arbitrarily
large N with only \(o(N^2)\) monochromatic representations
of N as a sum of three of its members. It would also suffice
to forbid a single prescribed three-term progression colouring
by positive-density components. Neither assertion is obtained
here. The fixed-shift agreement in (4) controls a negligible
fraction of all progression differences in (2). A finite
defect of the invariance equation can also be invisible to
these asymptotic tests. The argument gives no proof that a
nonstandard component or an escape is impossible.

## 5. A larger class, including decaying defects and escape products

In fact the same uniform conclusion (1) holds for all
\(\|f\|_\infty\le1\) with
\[
             |f(n)-f(Tn)|\le C n^{-\delta}                         \tag{8}
\]
for fixed positive C and \(\delta\). In particular any fixed
finite list of defective edges is allowed. The mean d again
exists with uniform convergence. This needs an expansion
over **nested** record cones in place of (3).

First set \(f(2)=f(1)\), changing just one entry and enlarging
C at most by a fixed amount depending on \(\delta\), since
only bounded positive integers can map to two. For each Y put
\[
        s(Y)=\inf\{t\ge1:22t-35Q_t(Y)>0\},\qquad
        b_Y=\begin{cases}
           f(Y)-f(T^{s(Y)}Y)&s(Y)<\infty,\\
           f(Y)-f(1)&s(Y)=\infty .
        \end{cases}
\]
Then the modified f has the exact expression
\[
            f(n)=f(1)+\sum_{Y\ge3} b_Y 1_{A_Y}(n).                 \tag{9}
\]
Indeed, starting at n, list the strict upper record dates
of the score, including time zero. From a record state Y,
the next record is exactly \(s(Y)\) steps later if it exists.
Being a record at date t means precisely positivity of every
nonempty suffix score. For \(Y\ge3\) such an arrival occurs
at most once for each n by RECORD_CONES §1. For a failure,
the scores tend to minus infinity by that same section, so
the list terminates. On an orbit reaching one, the list
eventually stays on the standard cycle, and the two states
there have equal f values. In both cases the successive
differences telescope to (9).

The coefficients satisfy
\[
               \sum_{Y\ge3}\frac{|b_Y|}{Y}<\infty
\]
with uniformly vanishing tails. To see this, in an octave
\(M\le Y<2M\) take \(m=\lfloor(\log_2 M)/2\rfloor\).
If \(s(Y)\le m\), all states through that date are at least
\(\sqrt M\) since a step retains at least half the value.
Thus \(|b_Y|\le Cm M^{-\delta/2}\). Otherwise
\(Q_m(Y)\ge22m/35\), an event occupying \(O(M^{1-c})\)
entries in the octave for some absolute \(c>0\). This is the
binomial upper tail on complete binary periods, with an
incomplete period of size at most \(2^m\). Use \(|b_Y|\le2\)
on this second group and sum over octaves.

RECORD_CONES (3) and the uniform count bound following it give
\(\#(A_Y\cap[1,N])\ll N/Y\) for all Y and N. Therefore (9)
can be truncated with uniformly small normalized absolute error,
even before taking the limit. Every fixed cone has a natural
density. This proves uniform existence of the means and permits
the same reduction in §2, now using arbitrary Y with nonzero
density. For (4), discard \(n<N^{3/4}\) and use the same
fusion date m of §1. Both trajectories stay above \(N^{1/4}\)
through date m. On fusion, the initial values of f differ by
at most \(2CmN^{-\delta/4}\) by telescoping along the two
trajectories. Thus (4) holds and the remainder of the proof
of (1) applies unchanged.

For one application put
\[
        U(n)=\prod_{i\ge0:\ T^i n\text{ odd}}
                   \frac{3T^i n}{3T^i n+1}\in[0,1].
\]
It is zero on ultimately periodic orbits and bounded below
by an absolute positive constant on escaping ones. The latter
uses the uniform reciprocal sum on simple paths in RECORD_CONES
§1, applied to arbitrarily long finite segments. Removing one
factor gives \(|U(n)-U(Tn)|\le 1/(3n)\). Consequently (8)
applies, with suitable normalization, to every fixed Lipschitz
function of U. There is a limiting probability law on \([0,1]\)
under uniform sampling of \([1,N]\), by compactness and
uniqueness on the Lipschitz tests. Under either uncoloured
sampling in (2), the three U values converge jointly to
**three independent copies** of that law. Indeed the Fourier
replacement in §4 works just as well for three bounded
Lipschitz tests, and products of such tests determine the
joint law by polynomial approximation. This controls the
actual infinite-orbit products without deciding if the
law has any mass away from zero.
