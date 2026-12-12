# A singular limit on one side of the odd grid

**Proposed written theorem, source-qualified.** Two measurements on a
single shrinking scale separate the natural density of the basin of 1
from a weighted mass of individual failures. The extra limit on the
left is a singular periodic measure in log coordinates. The extra
limit on the right vanishes. This does not evaluate the natural
density or prove universal convergence.

## 1. Statement in terms of the joint law

Use independent gaps \(G_i\) with \(\Pr(G_i=g)=2^{-g}\) for
positive integers g. Write \(S_i=G_1+\cdots+G_i\). Let R and Z be
the real and ternary values of the same series
\(\sum_{i\ge1}3^{i-1}2^{-S_i}\). Set
\[
  L=4/3,\qquad D=\log L,\qquad \nu=D/2,\qquad m_j=\lfloor j/2\rfloor .
\]
For bounded Borel I on the real line set
\[
 \mathcal H_j(I)=4^j\sum_{y>0\ {\rm odd}}
       \Pr\{Z\in y+3^j\mathbb Z_3,\ L^j(R-y)\in I\}.
\]
This is locally finite since at fixed j a bounded I allows a bounded
number of y for each realization. Use the density \(H_j\) specified
in §2.

On positive odd x put
\[
 e(x)=v_2(3x+1),\qquad Ux=(3x+1)/2^{e(x)},\qquad
 E_j(x)=\sum_{i<j}e(U^i x).
\]
Let \(k(x)\) be the first arrival index at 1, possibly infinite.
With f the stationary real density, put
\[
 \beta=2\sum_{\substack{x>0\ {\rm odd}\\ k(x)=\infty}} f(x).
\]
Let \(d_1\) be the natural density among **all** positive starts that
reach 1. Here and below existence of the density uses the inputs in §5.

As \(j\to\infty\), for \(t>0\),
\[
 \begin{aligned}
        H_j(L^{m_j}t)&\longrightarrow \beta/2
                             &&\text{locally uniformly},\\
        H_j(-L^{m_j}t)\,dt&\longrightarrow \tfrac\beta2\,dt+\sigma
                             &&\text{vaguely}.                    \tag{1}
 \end{aligned}
\]
The measure \(\sigma\) is supported on a relatively closed set of
Lebesgue measure zero. It satisfies \(\sigma(LE)=L\sigma(E)\) and
\[
                 \int_{[b,Lb)}\frac{d\sigma(t)}{t}=\nu d_1
                    \qquad(b>0).                                 \tag{2}
\]
Away from the indicated closed set the left-hand densities in (1)
also converge locally uniformly to \(\beta/2\).

For \(\psi(t)=(1-|\log_L t|)_+\) this gives
\[
 \boxed{\displaystyle
 \lim_{j\to\infty}\frac{2}{D}\int_0^\infty \psi(t)
     \big[H_j(-L^{m_j}t)-H_j(L^{m_j}t)\big]\,\frac{dt}{t}=d_1 .}    \tag{3}
\]
The same expression with the positive argument alone has limit
\(\beta\). Each integral is a joint-law test. For example the term
at the negative argument integrates
\(\psi(-c/L^{m_j})/|c|\) over \(c<0\) against \(\mathcal H_j(dc)\).
The real distances tested are of order \(L^{m_j-j}\) from the
integer grid.

The limit in (3) equals 1 exactly under universal convergence.
This uses positivity of each component density from §5.
The positive-argument test has limit zero exactly under universal
convergence by positivity of f at every positive odd integer.
The missing step is an unconditional lower bound of 1 for (3),
or the vanishing bound for the positive-argument test. Almost
everywhere cancellation of the two densities would leave the entire
singular contribution undetermined.

## 2. Decoding and uniform approximation

The analytic inputs on f are boundedness, strict positivity and
continuity at positive integers, the tail bound \(f(z)\ll z^{-2}\)
for \(z>0\), and the identities
\[
 f(z)=\tfrac13\sum_{g\ge1}f((2^g z-1)/3),
 \qquad 2\sum_{x>0\ {\rm odd}} f(x)=1.
\]
Use zero extension on the nonpositive axis. The first identity then
holds for all real z.

A prefix of j gaps gives an outer-first affine map
\(F(v)=b+3^j2^{-S_j}v\). Trit legality at y gives
\(x=2^{S_j}(y-b)/3^j\) a positive odd integer. In fact successive
inverse branches \(z\mapsto(2^g z-1)/3\) preserve positive odd
integrality whenever legal. Each new numerator is positive and odd,
and legality of the remaining word follows by removing the outer
branch. Thus \(U^j x=y\), and the gaps in reverse are exactly the
forward gaps of x. Conversely every such x occurs once. In the
density of \(\mathcal H_j\) the weight \(4^j2^{-S_j}\) cancels the
real Jacobian \(2^{S_j-2j}\). Therefore a version is
\[
 H_j(c)=\sum_{x>0\ {\rm odd}} f(x+a_j(x)c),
 \qquad a_j(x)=2^{E_j(x)-2j}.                                    \tag{4}
\]
This version is bounded for each j. Enlarge the legal prefixes at
each y to all prefixes and use the density identity j times to bound
(4) by \(3^j\sum_{y>0\ {\rm odd}} f(y+L^{-j}c)\ll3^j\).

At \(j\ge k(x)\) with \(k(x)<\infty\), \(a_j(x)\) is constant,
say \(a_x\), since \(e(1)=2\). For \(j\le k(x)\),
\[
 \frac{2^{E_j(x)}U^j x}{x}
   =\prod_{i<j}(3+1/U^i x)\le(10/3)^j,
 \qquad a_j(x)\le x(5/6)^j .                                      \tag{5}
\]
Define
\[
 H(c)=\tfrac\beta2+\sum_{k(x)<\infty} f(x+a_x c)
\]
where sums over x always use positive odd x. Then for every
\(1<Q<6/5\),
\[
         \sup_{|c|\le Q^j}|H_j(c)-H(c)|\longrightarrow0.           \tag{6}
\]
Indeed the grades \(k(x)\le j\) agree. For the rest both arguments,
using x itself for \(k(x)=\infty\) in H, stay within
\(x(5Q/6)^j\) of x. They have a summable uniform majorant \(C/x^2\)
for large j and converge uniformly to x at each fixed x.
Continuity at these integers proves (6) and the bounds also give
local boundedness of H. On compact subsets of \(t>0\), the same
summable tail bound gives \(H(L^m t)\to\beta/2\) uniformly.
Since \(\sqrt L<6/5\), (6) permits this and the following negative
argument calculation with \(m=m_j\). More generally \(m_j\) may be
any integers tending to infinity with
\(\limsup L^{m_j/j}<6/5\).

## 3. Arrival measures

For \(k=k(x)<\infty\) put
\[
 u_x=3^k x\,2^{-E_k(x)}
     =\prod_{i<k}\frac{3U^i x}{3U^i x+1}
     =\frac{x}{a_x L^k},\qquad
 \eta_k=\sum_{k(x)=k}\frac{1}{x}\delta_{u_x}.
\]
There is \(c_0>0\) such that \(c_0\le u_x\le1\). Indeed the path to
first arrival is simple and the reciprocal sum on a simple path is
uniformly bounded by the record-cone input in §5. Use
\(-\log u_x\le\sum_{i<k}(3U^i x)^{-1}\). The closure K of all
these marks is null by the closed coding set theorem with root 1,
since its first-hit intercepts are \(1-u_x\).

The measures \(\eta_k\) converge weakly on K to a positive measure
\(\eta\) of mass \(\nu d_1\). To see this, first fix the last
nonperiodic odd site y before 1. These y are all the odd predecessors
of 1 other than 1. At depth \(n=k-1\) into y the stopped-prefix
measures
\[
      W_n^y=\sum_{U^n x=y} A\,\delta_b,\qquad
          A=3^n 2^{-E_n(x)},\qquad b=y-Ax
\]
converge weakly by the ternary trace theorem in §5, including its
finite positive integer conclusion. For these words \(y-b\ge c_0 y\)
by the same simple-path bound. Multiply by \(1/(y-b)\) and push
forward by
\[
                 b\longmapsto(1-b/y)\,\frac{3y}{3y+1}.
\]
These operations preserve weak convergence on the common compact
support. They give exactly the part of \(\eta_k\) with last site y,
including the weight \(1/x\). The uncorrected trace theorem gives
convergence of each of those masses to \(J(y)\), convergence of
their total to \(\nu d_1\), and \(\sum_y J(y)=\nu d_1\). Thus
finite truncation in y has arbitrarily small limiting tail. This
proves the asserted weak limit and also
\(\sup_k\eta_k(K)<\infty\).

## 4. The negative arguments

For continuous \(\varphi\) supported on \([A,B]\subset(0,\infty)\),
extend it by zero to the whole real line. The contribution from x
to the integral of \(H(-L^m t)-\beta/2\) against \(\varphi(t)\,dt\)
is, with \(k=k(x)<\infty\),
\[
 \frac{s}{x}\int_0^\infty f(v)\,\varphi\big(s(1-v/x)\big)\,dv,
 \qquad s=L^{k-m}u_x=\frac{x}{a_x L^m}.                            \tag{7}
\]
This uses \(v=x(1-t/s)\). No term with \(s<A\) contributes.
For \(s>2B\) the original density on the test interval is
\(O(x^{-2})\) since its argument is at least \(x/2\).
These terms have vanishing total by summability, since at each
fixed x the center s tends to zero. Thus we need only finitely many
differences \(r=k-m\), bounded independently of m by
\(A\le L^r\) and \(c_0 L^r\le2B\). We may include all x at those
grades because the discarded tails were negligible.

Along each such r the minimum possible x tends to infinity, since
each finite x has a unique first arrival grade. Uniformly for bounded
s the integral in (7) is \(\varphi(s)+o(1)\), by uniform continuity,
\(\int f=1\) and truncating the integrable tail. The error is summable
at each grade by the uniform mass bound of §3. Weak convergence there
now gives
\[
 \int\varphi\,d\sigma=
         \sum_{r\in\mathbb Z}
              \int_K L^r u\,\varphi(L^r u)\,d\eta(u).               \tag{8}
\]
This proves (1). The union \(K_*=\bigcup_{r\in\mathbb Z}L^rK\)
is locally finite in the positive half-line, hence relatively closed
and null. On a compact set disjoint from \(K_*\), every positive
argument \(x(1-t/s)\) is bounded below by a fixed positive multiple
of x. Use separation when \(s\le 2B\), and the earlier \(x/2\)
bound otherwise. For each fixed x these terms eventually vanish
on the compact set. The summable tail gives the stated uniform
convergence off \(K_*\).

The covariance and (2) follow from (8) by shifting r and using that
each \(u>0\) has exactly one rescaling \(L^r u\) in \([b,Lb)\).
Finally \(\sum_r\psi(L^r t)=1\) and
\(\int_0^\infty\psi(t)\,dt/t=D\). These give (3) without any
boundary-atom convention in the convergence argument.

## 5. Provenance and scope

The written argument is conditional on the cited research inputs
and their dependencies. The calculations in §§2–4 do not constitute
independent formal verifications of those inputs.

* The version of f and the odd mesh identity come from
  [DENSITY](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md)
  and [DIAGONAL §1](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md).
  Compare the positive-shift analysis in
  [Pointwise63Plateau](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/pointwise/Pointwise63Plateau.md).
* The simple-path reciprocal bound is in
  [RECORD_CONES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
  Closed nullity uses
  [ORDINARY_REAL_FIBRE_SUPPORT](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md)
  with its earlier references.
* Stopped prefix convergence uses
  [TERNARY_TRACE, especially (8) and (9)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
  Individual last-site and total entry mass limits, existence and
  component positivity use
  [UNCORRECTED §§1–3, especially (3) and (8)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md).
