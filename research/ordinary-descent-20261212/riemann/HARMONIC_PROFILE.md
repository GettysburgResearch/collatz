# The full harmonic profile of the finite trit densities

**PROPOSED written theorem.** This is a joint profile for stationary
trit densities sampled along **positive odd integers**, with logarithmic
source size, congruence observables, and harmonic weight. Its excess
over the continuous trit prediction comes from deterministic orbit
occupations. A fixed positive proportion of any excess must lie on
explicit sets of trit cylinders of exponentially small Haar measure.

The argument uses [TERNARY_TRACE.md](TERNARY_TRACE.md) and
[RECORD_CONES.md](RECORD_CONES.md), with their stated signed source
input. For comparison see [rStation 176](https://rstation.ai/problems/collatz/papers/176)
on the scalar harmonic moments and survival products. The subject
here is the simultaneous profile, including the trit support of
any additional mass. We do not conclude there is or is not an
escaping trajectory.

## 1. Main formula

Write \(Sx=(3x+1)/2^{g(x)}\) on positive odds, with
\(g(x)=v_2(3x+1)\), and use \(a=\log 2,\ b=\log 3,\ \nu=a-b/2\).
Let \(\rho_j\) be the stationary trit density at precision j, H its
everywhere-defined limit, and \(\Lambda\) the mass of the strict
kernel. Define
\[
       U(x)=\prod_{i\ge0}\frac{3 S^i x}{3 S^i x+1}.
\]
On all positive integers use the same product along odd departures,
omitting initial even steps. Bounded trajectories have \(U=0\) and
on escaping ones \(U\ge c>0\) by the simple-path estimate. For
each escaping component C choose one odd \(x_C\) in it, and put
\[
                   w_C=\nu\,d(U1_C),\qquad W=\sum_C w_C .
\]
The ordinary means exist by the record note. The sum converges,
and \(w_C>0\) for each such C.

Take a bounded periodic function \(\phi\) on the integers, extended
to the profinite integers. Write \(\pi(\phi)\) for its average with
the following independent coordinates: the 2-adic coordinate is Haar
conditioned to be odd, the trit coordinate has stationary density
H against additive Haar, and every other prime coordinate is Haar.
Then, uniformly for real \(X\ge1\),
\[
 \boxed{
 \sum_{\substack{1\le y\le X\\ y\ {\rm odd}}}
               \frac{\rho_j(y)}y\,\phi(y)
 = \frac{\log X}{2}\,\pi(\phi)
   +\sum_C w_C\sum_{0\le d\le j}
       \phi(S^d x_C)1_{\{S^d x_C\le X\}} +o_\phi(j).
 }                                                                    \tag{1}
\]
For \(X\) arbitrarily large the leading coefficient on the right
must be replaced at small j by the exact cylinder integral of
\(\phi\) against \(\rho_j\). This integral equals \(\pi(\phi)\)
as soon as j is at least the trit depth in the fixed period, so
(1) as stated is uniform in the limiting regime.

For example let \(\sigma_j\) be the positive measure
\[
 \sigma_j=\frac1j\sum_{\substack{1\le y\le3^j\\y\ {\rm odd}}}
             \frac{\rho_j(y)}y\,\delta_{(\log y/j,\,y)}
\]
on \([0,b]\) times the profinite integers. For each C let
\[
 \omega_{C,j}=\frac1j\sum_{0\le d<j}
          \delta_{(\log(S^d x_C)/j,\, S^d x_C)} .
\]
If necessary clip the first coordinates of the latter measures
to b. Then
\[
     \sigma_j-\tfrac12\,ds|_{[0,b]}\otimes\pi
                          -\sum_C w_C\omega_{C,j}
                       \longrightarrow 0\quad\text{weakly}.        \tag{2}
\]
Any limit of \(\omega_{C,j}\) is supported at normalized heights
in \([0,\log(3/2)]\). Indeed
\(S^d x_C+1\le(3/2)^d(x_C+1)\). Continuous functions on the
product are approximated uniformly by step functions of height
times periodic tests. Thus (2) follows from (1), using the
bounded total mass obtained with \(\phi=1\). Clipping costs
nothing in the limit by summability of the \(w_C\).

## 2. A finite identity and the short cuts

Let \(L_d(x)=\sum_{i<d}g(S^i x)\), \(U_d(x)\) the first d factors
of U, and put
\[
           E_d=\{x\ {\rm odd}:
              22 L_i(x)-35i\le0\ (1\le i\le d)\}.
\]
Thus \(E_0\) is all positive odds and \(\bigcap_d E_d=E\), the
terminal roots of the record note. Indeed between successive odd
sites the score first falls and then increases, so it suffices
to check it at the odd sites. This excludes 1 automatically
in the intersection. Write \(s_k(x)=S_k^x(1)\) for the strict
column mass of the trace note, with \(s_0=1\). The exact equality
underlying (1) is
\[
 \sum_{\substack{y\le X\\ y\ {\rm odd}}}\frac{\rho_j(y)}y \phi(y)
   =\sum_{d=0}^j\sum_{\substack{x\in E_d\\ S^d x\le X}}
       \frac{U_d(x)}x\,s_{j-d}(x)\phi(S^d x).                     \tag{3}
\]
In the prefix sum (8) of the trace note the cut word w in
\(\mathcal N\) of grade d gives \(x=y_w\). A nonempty w ends
with a reverse 1, so x is an actual odd input. The target y
being odd means that the length of w is exactly \(L_d(x)\).
The score inequalities for w are exactly those of \(E_d\).
Conversely each such pair \((x,d)\) supplies one w, with
\(A_w/y=U_d(x)/x\). At \(d=0\) use \(x=y\).

Hold d fixed and let j tend to infinity. Define the continuous
trit function
\[
             h_d(v)=\sum_{\substack{w\in\mathcal N,\ \#1(w)=d\\
                                       w\ {\rm legal\ at}\ v}}
                                  A_w\Lambda(v_w).
\]
The d-th piece of (3) equals
\[
          \sum_{y\le X,\ y\ {\rm odd}} \frac{h_d(y)}y\phi(y)
             +O_{\phi,d,M}((1+j)^{-M}\log(2X))                    \tag{4}
\]
by the rapid strict-column convergence in (4) of the trace note,
since the list of possible w at this d is finite.
For a continuous function on the trits with modulus
\(O_M((1+k)^{-M})\) on depth-k cylinders, its values on integers
in \([Y,2Y)\), multiplied by a fixed periodic function, have
harmonic sum equal to the predicted integral times the log length
with summable error over the dyadic Y. The assertion holds for
all subintervals with the same error. Indeed approximate at depth
\(k=\lfloor(\log_3 Y)/2\rfloor\). The resulting period divides
a constant times \(3^k\), so the partial sums over any subinterval
differ from the mean prediction by \(O_\phi(3^k)\) for the
bounded approximants. Partial summation supplies the factor
\(1/Y\), and the approximation error is summable by taking
\(M>1\). This applies to \(h_d\) by (4) of the trace note,
since a fixed w changes the trit depth by d. Thus for fixed D
the total over \(d<D\) gives
\[
    \frac{\log X}2 \sum_{d<D}\pi_d(\phi) + o_{\phi,D}(j)
                    \qquad(1\le X\le3^j),
\]
where \(\pi_d\) is defined like \(\pi\) using \(h_d\) instead
of H. The nonnegative densities sum to H and
\(\sum_{d\ge D}\pi_d(1)\ll e^{-cD}\) by (5)–(7) of the trace
note and the exponential mean tail there.

## 3. Long cuts isolate the actual orbits

Uniformly in \(2\le L\), \(1\le X\le 3^j\), \(D\ge1\), the
absolute cost in (3) of \(d\ge D\) and \(x\ge L\) is at most
\[
                   C\|\phi\|_\infty j\,(e^{-c D}+L^{-c}).          \tag{5}
\]
Indeed the score constraint implies \(L_d\le35d/22\), so
\(x\le 2^{35d/22}X\). In each octave \(Y\le x<2Y\) use the
first \(m=\min(d,\lfloor\log_2 Y\rfloor)\) shortcut parities.
Membership in \(E_d\) forces at least \(22m/35\) ones.
Counting binary classes and using the binomial upper tail gives
reciprocal mass \(O(e^{-c d}+Y^{-c'})\). There are \(O(j)\)
relevant octaves. Summing the first part over d is geometric,
and the second part sums geometrically in the octave. Use
\(U_d\le1\) and the bounded strict columns. This proves (5).

For each fixed \(x<L\) outside E only finitely many terms in
d survive. On bounded components \(U_d(x)\to0\), so the whole
sum over d for such x is \(o(j)\). On escape from a terminal
root x the weight in (3) can be replaced by
\(U(x)\Lambda(x)/x\) at total cost \(o_x(j)\) by ordinary Cesàro
convergence of the errors in the two factors. The first D dates
can be inserted at bounded cost. Since \(\sum_{x\in E}1/x<\infty\),
first taking \(j\to\infty\), then D and L large, gives
\[
 \sum_{\substack{y\le X\\y\ {\rm odd}}}\frac{\rho_j(y)}y\phi(y)
 -\frac{\log X}2\pi(\phi)
  =\sum_{x\in E}\frac{U(x)\Lambda(x)}x
        \sum_{d=0}^j\phi(S^d x)1_{\{S^d x\le X\}}+o_\phi(j).
\]
Within one escaping component, the odd orbits coalesce with
possible clock shifts. Replacing each orbit by its representative
costs \(O_x(1)\) for a fixed x, even with the height cut, and
\(O_\phi(1+j)\) universally. Use domination in the summable
weights to replace all of them. The formula for the ordinary
mean in (19) of the record note, with test \(uU(x)\), gives
\[
                   w_C=\sum_{x\in E\cap C}
                                   \frac{U(x)\Lambda(x)}x .
\]
This proves (1) up to \(3^j\). For larger X the summand
\(1_{y\ {\rm odd}}\rho_j(y)\phi(y)\) has period dividing a
fixed constant times \(3^j\), total absolute mass \(O_\phi(3^j)\)
per such period, and mean \(\pi(\phi)/2\) for large j. Partial
summation gives error \(O_\phi(1)\) above \(3^j\). The tail of
the orbit expression is \(o_\phi(j)\) by the height bound after
(2), first on any finite group of components and then by summability.
This finishes the uniform estimate.

## 4. Every excess has a singular part at infinite trace

Project any subsequential limit in (2) onto the trits. Its form is
\[
             \frac b2 H\,d{\rm Haar} + \sum_C w_C\chi_C,            \tag{6}
\]
where each \(\chi_C\) is a limiting empirical trit measure of the
actual odd orbit from \(x_C\). Use a diagonal subsequence on the
countable set of representatives and compactness of the trits.
We show
\[
                        \chi_C\{H=\infty\}>0                         \tag{7}
\]
for every C, in every such limit.

Take the joint empirical law of \(z=S^i x_C\), \(g=g(z)\), and
\(z'=S^{i+1}x_C\), using trit coordinates for the two states.
The exact identity
\[
      a\sum_{i<j}g(S^i x_C)
         = bj+\log x_C-\log(S^j x_C)-\log U_j(x_C)
\]
gives tightness of g and in any subsequential limit
\(\mathbb E g\le b/a\), by the uniform positive lower bound on
the survival product. The two trit marginals are both \(\chi_C\),
and \(z'=(3z+1)/2^g\) almost surely. Both trits are units, since
at most the first odd site could be divisible by three.

The everywhere-defined trace satisfies
\[
              H(z')=\sum_{e\ge1:\ 2^e z'\equiv1\bmod3}
                         3\cdot2^{-e}H((2^e z'-1)/3).              \tag{8}
\]
For completeness one can use Fatou on the cylinder recursion
to obtain the inequality \(\ge\), which suffices. For equality at
a finite point, the resulting summable majorant follows from
\(\rho_j(v)\ll 1+H(v)\) and the preceding inequality. At an
infinite point a finite right side would give the same majorant
and finite limit. Among \(1\le e\le6\) there are two choices
giving an integral unit state, since 2 generates the units
modulo 9. Thus by the uniform lower bound on H there is an
absolute \(\kappa>0\) with
\[
                  H(z')\ge 3\cdot2^{-g}H(z)+\kappa .
\]
If both traces were finite almost surely, taking logarithms gives
\[
    Y'-Y\ge b-ag-\log(1-\kappa/H(z')), \qquad
                         Y=\log H(z),\quad Y'=\log H(z').
\]
The last term is strictly positive. The difference has integrable
negative part, and identical marginals force expectation zero.
To verify even for nonintegrable Y, truncate both Y and \(Y'\)
above at the same level. They have an absolute lower bound.
The positive and negative parts of the truncated difference
increase separately to their limits, so their expectations
agree in the limit. This contradicts \(\mathbb E g\le b/a\)
and proves (7).

In particular the trit projection of **any one** weak limit is
absolutely continuous exactly when there are no escaping components.
The singular part in the other case charges the set of Hausdorff
dimension \(h(\log_3 2)\) from [TRIT_SPECTRUM.md](TRIT_SPECTRUM.md).
It does not follow that the whole excess lies in this set.

## 5. Explicit short-word tests

Set \(\theta=b/a\), and choose \(r>\theta\) so close to \(\theta\)
that
\[
                  r h(1/r)<\theta,\qquad
                  h(p)=-p\log_2 p-(1-p)\log_2(1-p).
\]
For example \(r=8/5\) works. Let \(B_k\) be the union of
the trit cylinders for words stopped at the k-th 1, with every
one of their first i ones reached in at most \(ri\) bits
for \(1\le i\le k\). These are **nested decreasing** clopen
sets. By counting words of total length at most rk their Haar
measures are \(O(e^{-c k})\). Also \(\pi(B_k)\to0\) by
integrability of H.

Write \(\delta=(r-\theta)/(r-1)>0\). Along each escaping odd path
there are at least \(\delta j-O_C(1)\) dates \(1\le d\le j\)
at which
\[
             L_d(x_C)-L_{d-i}(x_C)\le ri
                           \qquad (1\le i\le d).                   \tag{9}
\]
Indeed mark the strict new maxima of \(rd-L_d\) from date zero.
The terminal value is at least \((r-\theta)j-O_C(1)\) by
the logarithm identity in §4. Each new record increases the
maximum by at most \(r-1\), and a record gives (9).
For a record \(d\ge k\), the terminal trit belongs to \(B_k\)
by reversing the last k gaps. Thus every limiting trit measure
\(\chi_C\) assigns at least \(\delta\) to the intersection of
the \(B_k\). This intersection has Hausdorff dimension at most
\(r h(1/r)/\theta<1\) by the same cylinder count.

There is also a **single-precision** test. Take any integer
sequence \(k_j\to\infty\) with \(0\le k_j\le\lambda j\) and
\(0<\lambda<\delta\), and put
\[
             B(j)=\frac1j\sum_{\substack{y\le3^j,\ y\ {\rm odd}\\
                                              y\in B_{k_j}}}
                              \frac{\rho_j(y)}y .
\]
Then
\[
   (\delta-\lambda)\,W\le\liminf_j B(j)
                \le\limsup_j B(j)\le W .                           \tag{10}
\]
For the upper bound use \(B_{k_j}\subset B_K\) for each fixed K
and all sufficiently large j. Apply (1) with this fixed cylinder
test, then let K increase. For the lower bound use (3) with the
actual moving test. Retain only finitely many escaping roots
\(x\in E\). Their first j odd images are at most \(3^j\) for
large j, and at least \((\delta-\lambda)j-O_x(1)\) of the dates
are marked records at or beyond \(k_j\). For each such x the
two factors \(U_d(x)s_{j-d}(x)\) can be replaced by
\(U(x)\Lambda(x)\) at cost \(o_x(j)\) summed over all dates,
as in §3. Exhaust the escaping roots by positivity.

For \(r=8/5\) one may for instance take \(k_j=\lfloor j/100\rfloor\).
This uses \(\theta<1.59\), checked by \(3^{100}<2^{159}\).
Thus either a zero lower limit or a zero upper limit in (10)
is equivalent to eventual periodicity of all positive orbits.
Additional cycles would still be allowed. The unresolved part is
the weighted sum over the actual positive representatives y.
The exponentially small Haar measure of the selected cylinders
does not by itself give the needed harmonic estimate.

## Finite scope

[HarmonicProfile.lean](HarmonicProfile.lean) proves the counting
step at \(r=8/5\) and cutoff \(\lfloor j/100\rfloor\). For any
positive gap sequence satisfying \(2^{L_j}\le2^C3^j\), if N
is its number of new maxima of \(8d-5L_d\) after the cutoff
through j, the checked inequality is \(j\le150N+250C\). It
also verifies the short backward sums at those dates.
[check_harmonic_profile.py](check_harmonic_profile.py) independently
compares the two sides of (3) at individual ordinary odd targets
through 751 and precision five, using the exact infinite geometric
sums of [the trit checker](check_ternary_trace.py). It tests nested
cylinders through depth eight and direct inclusion at marked records.
The limiting measure arguments are written mathematics.

~~~sh
lean -DwarningAsError=true HarmonicProfile.lean
python -X utf8 -B check_harmonic_profile.py
~~~
