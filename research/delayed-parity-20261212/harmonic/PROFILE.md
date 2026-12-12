# A central grade splits the failure mass in space

**PROPOSED written theorem.** A single central grade of the ordinary shortcut
map has a signed reciprocal sum that isolates the failure mass. A cutoff in
the starting integer separates additional cycles from escapes. There are
also unsigned tests. The latter have an explicit baseline and a strict
gap above it in case of failure. Proving the necessary upper bound is open.

Use the notation and proofs of [the signed current](CURRENT.md) and
[the one-trit argument](TAO.md). The analytic input is still Tao's
Proposition 7.3 as used there. Thus \(T(2u)=u,\ T(2u+1)=3u+2\),
\(q_n(x)\) counts odd departures before date n,
\(a_n(x)=2(T^nx\bmod2)-1\), and
\[
 R_n(k)=2^n/3^k,\qquad
 \nu=\log 2-\tfrac12\log 3,\quad
 \rho=\log2/\log(10/3),\quad \alpha=\log 2/\log3 .
\]
Throughout, E denotes the starts never visiting one. Let \(d_E\) and
\(d_\infty\) denote the logarithmic densities of E and of the escaping
starts. A component C consists of all starts whose forward paths intersect
a given forward path. Write \(d_C\) for its logarithmic density. For a
component ending in a cycle outside the standard pair, put
\[
 p_C=\text{odd fraction on the cycle},\quad
 m_C=2p_C-1,\qquad \chi_C=\log2-p_C\log3 .
\]
Both \(m_C>2\rho-1>0\) and \(\chi_C>0\) by [CURRENT §4](CURRENT.md).
Write \(\phi,\Phi\) for the standard normal density and distribution.

## Results

Take \(k=\lfloor n/2\rfloor\) and \(R=R_n(k)\). All the sums below
are over **just** the grade \(q_n(x)=k\).

1. The signed reciprocal current of starts still outside the standard
   pair at date n satisfies
   \[
   \boxed{\displaystyle
      \lim_n \sum_{\substack{x\le2^n\\T^nx>2}}\frac{a_n(x)}x
       =\nu d_E=\nu-\lim_n c_n,\qquad
       c_n=\sum_{T^n x=4}1/x .}                                    \tag{1}
   \]

2. The **unsigned** reciprocal sum below the cutoff \(2R\) and the
   signed current above it have limits
   \[
     \boxed{\displaystyle
       \lim_n\sum_{\substack{x\le 2R\\T^nx>2}}\frac1x
                  =\nu\sum_{C\ {\rm extra\ cycle}} d_C/m_C,\qquad
       \lim_n\sum_{2R<x\le 2^n}\frac{a_n(x)}x=\nu d_\infty.}        \tag{2}
   \]
   The sums over C here and below are over components. The condition
   \(T^nx>2\) is automatic above \(2R\) by \(T^n x\ge x/R\).
   The low signed sum equals \(\nu(d_E-d_\infty)\) in the limit.
   Varying the cutoff recovers the cycle frequencies, see (9).

3. Fix **any** \(b>0\). For the **unsigned** sum
   \[
     U_n(b)=\sum_{\substack{x\le R\exp(b\sqrt n)\\T^nx>2}}\frac1x ,
     \qquad
     V_n(b)=\sum_{2R<x\le R\exp(b\sqrt n)}\frac1x
   \]
   one has, with \(W=U,\ d=d_E\) or \(W=V,\ d=d_\infty\),
   \[
   \boxed{\displaystyle
     2\nu d\,[\Phi(b/\log(3/2))-1/2]\ \le\
         \liminf_n[W_n(b)-b\sqrt{2/\pi}]
       \ \le\ \limsup_n[W_n(b)-b\sqrt{2/\pi}]
       \ \le\ \frac{\nu d}{2\rho-1}.}                             \tag{3}
   \]
   In particular \(V_n\) requires **no terminal condition** and uses no
   start below \(2R\). For either test, even an upper bound by the
   displayed baseline plus \(o(1)\) on an unbounded subsequence would
   exclude the indicated kind of failure. Indeed every nonempty
   component has strictly positive logarithmic density.

For \(U_n\) the lower estimate concerns a shrinking portion of one binary
period. In the special case \(n=2m\), the scale is \(R=(4/3)^m\).
The problem left by (3) is a sharp upper bound on that part of the
single parity grade. The whole period contains exactly \(\binom{2m}m\)
starts on the grade. That count alone does not bound this weighted
portion sharply enough.

## 1. Stopping the signed identity

Let \(\pi_n(k)=2^{-n}\binom nk\), zero outside the range, and let
\(p_n(k)=\sum_{h\ge k}\pi_n(h)\).
We use the discrepancy
\[
 b(x)=\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}-\frac1{2x}.
\]
The function \(b(x)\) is distinguished by its argument from the fixed
window parameter b in (3). Put
\(\tau(x)=\inf\{j:T^j x\in\{1,2\}\}\), allowing infinity, and
\(F_j(x)=p_{n-j}(k-q_j(x))\). For \(1\le k\le n\)
\[
 \sum_{\substack{x\le2^n,\ q_n(x)=k\\ T^nx>2}}\frac{a_n(x)}x
 =(\log2-\tfrac12)\pi_n(k)+
       2\sum_{x\ge1}b(x)(F_{\tau(x)\wedge n}(x)-p_n(k))
       +O(\pi_n(k)).                                               \tag{4}
\]
Indeed [CURRENT (4)](CURRENT.md) splits the first bit, iterates the
binomial recursion and telescopes \(2(F_{j+1}-F_j)\). With the
terminal restriction, the initial value becomes
\(\sum_{x\ge3}a_0(x)/x=\log2-1/2\), and each difference is multiplied
by \(\mathbf1_{j<\tau(x)}\). Each finite-date restriction removes only
finitely many inputs since \(T^j x\ge x/2^j\). At \(x>2^n\) on this
grade the terminal state exceeds two. The same alternating tail bound
therefore applies.

The series in (4) has a tail \(O_A((1+\log X)^{-A})\) above X, uniformly
in n and k for every \(A>0\). On a large octave \([Y,2Y)\) the pair
cannot be reached before \(r=\lfloor\log_2 Y/4\rfloor\). If \(n\ge r\)
the stopped test is a bounded function of \((q_r,T^r x)\), so apply
[TAO (1)](TAO.md) on subintervals of the octave and partial summation
as in [CURRENT §2](CURRENT.md). If \(n<r\) the grade alone suffices
and the elementary periodic bound there applies.

For fixed x with finite \(\tau\) the difference in (4) tends to zero
uniformly in k, by bounding the first \(\tau\) increments by
\(O_x(1/\sqrt n)\). On E, for \(\limsup k/n\le\rho\), one has
\(q_n(x)\ge k\) eventually by [CURRENT §4](CURRENT.md). Truncating
first in x and then removing the truncation gives
\[
 \sum_{\substack{x\le2^n,\ q_n(x)=k\\ T^nx>2}}\frac{a_n(x)}x
            =2\nu d_E(1-p_n(k))+o(1).                             \tag{5}
\]
Here we used \(\sum_{x\in E}b(x)=\nu d_E\) from
[CURRENT (6)](CURRENT.md). This proves (1). More generally for
\[
                 z_n=(2k-n)/\sqrt n\longrightarrow z\in\mathbb R
\]
the limit in (5) is \(2\nu d_E\Phi(z)\).

## 2. Transporting a height window exactly

From here through §5 assume \(z_n\to z\).
Write \(f_j(x)=\mathbf1_{T^j x>2}\), with an optional extra factor
\(a_j(x)\) for the signed version. For a bounded function g on the
positive reals, zero for large arguments, define
\[
 W_j(h;g)=\sum_{q_j(x)=h}\frac{f_j(x)}x\,g(x/R_j(h)).
\]
The argument of g rescales the **input** by the homogeneous part of
the affine iterate. Set \(\lambda_j=3^{q_j(x)}2^{-j}\) inside sums
over x. Then
\[
\begin{split}
 W_n(k;g)&=\pi_n(k)\sum_{x\ge1}\frac{f_0(x)}x g(x)\\
 &+\sum_{j<n}\sum_{x\ge1}
     f_j(x)\pi_{n-1-j}(k-1-q_j(x))\\
 &\quad\cdot\left[b(x)g(\lambda_j x)+
         \frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}
           \big(g(\lambda_j(x-\tfrac12))-g(\lambda_j x)\big)\right].
                                                                    \tag{6}
\end{split}
\]
Indeed splitting the first bit gives
\((W_j(h;g)+W_j(h-1;g))/2\) in \(W_{j+1}(h;g)\) plus a correction
on \(q_j(x)=h-1\). The even predecessor \(2x\) preserves the argument
of g exactly. The odd predecessor \((2x-1)/3\), present at
\(x\equiv2\bmod3\), gives the shifted argument in (6). Its reciprocal
minus \(1/(2x)\), with the odd term zero when absent, is \(b(x)\).
Iteration proves the formula. In particular for a cutoff
\(g(y)=\mathbf1_{y\le B}\) the final difference in parentheses
is exactly the indicator of
\[
         B R_j(q_j(x)) < x\le B R_j(q_j(x))+\tfrac12.              \tag{7}
\]
Dropping this half-integer correction would spoil the finite identity.

## 3. Uniform tails of the transported formula

For either sign convention, the double sum in (6), restricted to \(x>X\),
is \(O_{A,z}((1+\log X)^{-A})\) for every \(A>0\), uniformly over
all hard cutoffs B. Here and below a bound depending on z may depend
on an upper bound for \(\sup_n|z_n|\). The same result holds with the
bound multiplied by total variation for a function g of bounded variation
vanishing for large arguments and continuous from the left, by integrating
the cutoff formula.

To prove it use an octave \([2^i,2^{i+1})\). On \(f_j(x)\ne0\)
the orbit has stayed above two. Its odd steps multiply by at most
\(5/3\), so
\[
       q_j(x)\ge\rho j-K(i+1)
\]
for an absolute K. The binomial mass multiplying \(f_j\) is at most
\[
 L_{ij}=C(n-j)^{-1/2}
    \exp\left[-c\frac{
       ((\rho-\tfrac12)j-K(i+1)-K_z\sqrt n)_+^2}{n-j}\right].
                                                                    \tag{8}
\]
This uses the elementary Gaussian upper bound on binomial mass, from
Stirling in the central half and a binomial tail estimate farther out,
including \(j=n-1\) by increasing constants.
We have \(\sum_{j<n}L_{ij}\ll_z 1+i\).
For \(j\le n/2\) sum a plateau of width
\(O_z(i+1+\sqrt n)\) and a Gaussian tail of width \(O(\sqrt n)\),
both with prefactor \(O(n^{-1/2})\). For \(j>n/2\) the sum is
exponentially small for large n if \(i+1\le c'n\) for sufficiently
small \(c'>0\). Otherwise the trivial \(O(\sqrt n)\) suffices.
For fixed i, the same argument shows
\(\lim_{D\to\infty}\limsup_n\sum_{D\sqrt n<j<n}L_{ij}=0\).

At fixed i,j the cutoff \(x\le B R_j(q_j(x))\) keeps some grades
throughout the octave and rejects others. At most one grade has a
threshold in its interior since consecutive thresholds have ratio
three. On any subinterval the term with \(b(x)\) thus has sum
\(O_{A,z}((1+i)^{-A}L_{ij})\) by the argument of §1.
In detail, for \(j\ge\lfloor i/4\rfloor\) the test consisting of
\(f_j\), binomial mass and any grade restriction can be read at date
\(\lfloor i/4\rfloor\), and can be clipped to absolute value
\(L_{ij}\) before using [TAO (1)](TAO.md). For smaller j the mask
is automatically one on large octaves, and the remaining test is
periodic with period \(2^{j+1}\). Partial summation handles
\(b(x)\) in both cases. For (7) there are \(O(1)\) candidate integers
in the entire octave, again by geometric spacing, so its absolute
cost is \(O(2^{-i}L_{ij})\). Summation in j and i with a larger A
proves the uniform tail claim.

Finally one may group the numbers \(b(x)\) in an invariant set by
components, after summing within each component in increasing order.
Indeed the tail estimate [CURRENT §2](CURRENT.md) for bounded invariant
tests is uniform over arbitrary choices of signs separately on each
component. On any finite interval of the tail this bounds the sum of
the absolute component subtotals by \(O_A((1+\log X)^{-A})\).
The component vectors therefore converge in sum norm. In particular
\(\sum_{C\subset E}d_C=d_E\), by [CURRENT (6)](CURRENT.md), and
likewise on the escape set. This argument avoids presupposing countable
additivity of logarithmic density.

## 4. Exact lower cutoff and cycle terms

For any \(B>0,\ u\ge0\) fixed, use (6) with cutoff
\(B\exp(-u\sqrt n)\). Then
\[
 \boxed{\displaystyle
 \lim_n \sum_{\substack{x\le B R\exp(-u\sqrt n),\ q_n(x)=k\\T^nx>2}}
     \frac{1}{x}\begin{cases}1\\ a_n(x)\end{cases}
   = 2\nu\sum_{C\ {\rm extra\ cycle}} d_C\,
          \Phi(z-m_C u/\chi_C)
          \begin{cases}1/m_C\\ 1.\end{cases}}                    \tag{9}
\]
The top and bottom lines give the unsigned and signed formulas.

Indeed the initial term in (6) tends to zero. By §3 it suffices
to analyze a fixed x in the double sum. For starts reaching one only
finitely many j contribute. For escaping starts,
\(\lambda_j x\to\infty\) by [CURRENT (7)](CURRENT.md), so again
only finitely many j can contribute to either term. In these cases
the limit is zero. For a start reaching an extra cycle,
\[
   q_j(x)=p_C j+O_x(1),\qquad
   \log(\lambda_j x)=-\chi_C j+O_x(1).
\]
The hard cutoff can be replaced by \(j\ge u\sqrt n/\chi_C\) up to
\(O_x(1)\) exceptional dates. The edge (7) also concerns only
\(O_x(1)\) dates. Their cost tends to zero by (8). For \(j\le D\sqrt n\)
the binomial local limit, uniformly by Stirling, is
\[
 \pi_{n-1-j}(k-1-q_j(x))=
        \frac2{\sqrt n}\phi(z-m_C j/\sqrt n)+o_{x,D}(n^{-1/2}).
\]
The signed case averages the eventually periodic \(a_j(x)\) of
mean \(m_C\), by grouping into periods. Riemann summation and the
large-j bound in §3 give the integral
\(2\int_{u/\chi_C}^\infty\phi(z-m_C t)\,dt
  =2\Phi(z-m_C u/\chi_C)/m_C\),
with factor \(m_C\) in the signed case. Grouping by component as in
§3 proves (9). Taking \(u=z=0,\ B=2\) and subtracting the signed
formula from (5) proves (2).

The entire signed curve in u at \(z=0\) determines the density of
each cycle frequency. In fact the measure of rates
\(r=m_C/\chi_C\) with masses \(d_C\) is supported on positive r,
bounded away from zero. Differentiating the curve for \(u>0\)
gives its Laplace transform in \(r^2\) with weights \(r d_C\)
at argument \(u^2/2\), up to a known constant. Exponential damping
makes the measure finite, and uniqueness of the Laplace transform
recovers it. The rate is strictly increasing in \(p_C\).

## 5. Windows above the cutoff

We give the subsequential profile, allowing an escaping path whose
odd frequency has no limit. From any subsequence of n one can extract
a further subsequence along which for every fixed \(x\in E\)
the polygonal paths
\[
       s_{x,n}(j/\sqrt n)=(2q_j(x)-j)/\sqrt n
\]
converge uniformly on compact time intervals. Indeed these paths
are 1-Lipschitz and vanish at zero. Use compactness on each interval
and a countable diagonal argument. For starts in the same component
the limits agree, since a fixed time shift changes \(2q_j-j\) by a
bounded amount. Denote the common limit by \(s_C(t)\) and set
\[
             H_C(t)=\tfrac12\log3\,s_C(t)-\nu t .
\]
Thus \(H_C(t)\) is the limit of \(\log(\lambda_j x)/\sqrt n\) at
\(j/\sqrt n\to t\). On a cycle component \(s_C(t)=m_Ct\) and
\(H_C(t)=-\chi_C t\). For an escape component (7) of
[CURRENT](CURRENT.md) gives
\[
   (2\alpha-1)t\le s_C(t)\le t,\qquad
   0\le H_C(t)\le t\log(3/2).
\]
In particular \(s_C(t)\ge(2\rho-1)t\) on all components in E.

Let G be bounded and continuously differentiable, constant sufficiently
far to the left and zero sufficiently far to the right. Take
\(g(y)=G(\log y/\sqrt n)\). The **unsigned** profile is
\[
 \boxed{\displaystyle
 \lim W_n(k;g)=
     2\phi(z)\int_0^\infty G(v)\,dv+
     2\nu\sum_{C\subset E} d_C
            \int_0^\infty \phi(z-s_C(t))G(H_C(t))\,dt .}            \tag{10}
\]
The signed formula omits the first term and replaces \(dt\) by
\(ds_C(t)\) in the second term, using the same extracted subsequence.

To verify this, the unsigned initial sum is
\(\sqrt n\int_0^\infty G(v)\,dv+O_G(1)\) by integral comparison.
The signed initial sum is \(O_G(1)\) by alternating partial summation.
Multiply by \(\pi_n(k)\sim2\phi(z)/\sqrt n\). In the double sum use
the uniform x tail from §3 and then (8) at each fixed x. The edge
tends to zero by the derivative bound
\(|g(\lambda_j(x-1/2))-g(\lambda_j x)|\ll_G1/(x\sqrt n)\).
Starts reaching one contribute zero in the limit. On E the same
local limit as in §4 uses \(s_C(j/\sqrt n)\) in place of
\(m_Cj/\sqrt n\). In the signed version
\(a_j(x)/\sqrt n\) is exactly the increment of \(s_{x,n}\)
over its mesh interval. Uniform convergence on compact intervals,
with uniformly bounded variation there, gives convergence against
continuous integrands to the Stieltjes integral. This follows first
for smooth integrands by integration by parts, then for continuous
ones by uniform approximation. The tails in t are bounded by an
integrable Gaussian uniformly over C since \(s_C(t)\ge(2\rho-1)t\).
The component grouping in §3 proves (10).

Finally at \(z=0\) sandwich the cutoff at \(v=b>0\) by smooth tests
converging to \(\mathbf1_{v<b}\) from below and
\(\mathbf1_{v\le b}\) from above. Positivity in the unsigned case
and dominated convergence in (10) give the required one-sided
bounds even if the limiting profile has an atom at b. The first
term gives \(2\phi(0)b=b\sqrt{2/\pi}\). For every C the second
integral with the lower cutoff test is at least
\[
         \int_0^{b/\log(3/2)}\phi(t)\,dt,
\]
since \(0\le s_C(t)\le t\) and \(H_C(t)\le t\log(3/2)\).
The integral with the upper test is at most
\(\int_0^\infty\phi((2\rho-1)t)\,dt=1/(2(2\rho-1))\).
All extra cycles contribute their *full* integral \(1/(2m_C)\)
for either cutoff. Subtraction of (9) with \(B=2,u=0\) deletes those
terms exactly for \(V_n\), even if slow escapes have a limiting
atom at \(v=0\). Since every subsequence admits the extraction, (3)
follows for the original sequence.

[Finite controls](check_profile.py) check the transported recursion,
its edge term, and the stopped difference identity. They do not test
the asymptotic conclusions.
