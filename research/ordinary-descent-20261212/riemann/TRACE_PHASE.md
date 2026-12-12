# A logarithmic correction statistic and a single trit phase

**Proposed written theorem.** This uses [UNCORRECTED](UNCORRECTED.md)
and [FLUX](FLUX.md), with their stated inputs. All logarithms are
natural. On positive odd integers write
\[
 \begin{split}
 a&=\log 2,\quad b=\log3,\quad \nu=a-b/2,\quad D=2\nu,\\
 \ell(y)&=\log(1+1/(3y)),\qquad C_n(x)=-\log U_n(x)=
                                    \sum_{j<n}\ell(S^j x),\\
 L_n(x)&=\sum_{j<n}v_2(3S^j x+1),\qquad X_n=e^{Dn}.
 \end{split}
\]
For each bounded component B let \(\mathcal P_B\) be its set of
odd cycle sites and put
\[
  P_B=|\mathcal P_B|,\qquad
  \kappa_B=\frac1{P_B}\sum_{y\in\mathcal P_B}\ell(y).
\]
Then \(\kappa_B>0\), with \(\kappa_B=D\) on the standard cycle
and \(\kappa_B\le\log(10/9)<D\) on every other cycle. Write
\(a_B=\nu d(1_B)\) for any component, using ordinary density on
all positive integers. Put \(d_{\rm fail}=1-d(1_{B_1})\)
where \(B_1\) is the component of 1.

## 1. Results

For every Lipschitz function f on \([0,D]\) with \(f(0)=0\),
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\frac1n\sum_{x\ {\rm odd}}
        \frac{f(C_n(x)/n)}x
     =\sum_{B\ {\rm bounded}} a_B\int_0^1 f(u\kappa_B)\,du .}       \tag{1}
\]
The same limit holds with the sum restricted to \(x\le X_n\).
In particular for \(A_n=\sum_{x\ {\rm odd}}C_n(x)/x\) we have
\[
 \boxed{\displaystyle
      \lim_{n\to\infty}A_n/n^2
          =\tfrac12\sum_{B\ {\rm bounded}}a_B\kappa_B
          \le \nu^2-
              \frac{\nu}{2}\big(D-\log(10/9)\big)d_{\rm fail}.}     \tag{2}
\]
At **independent geometric gaps** the same statistic has
asymptotic \(\nu^2 n^2+O(n^{3/2})\), proved in §5. A one-sided
comparison from below at this scale would suffice for universal
convergence. Another equivalent condition using just a finite
sum is
\[
       \boxed{\displaystyle
       \limsup_{n\to\infty}\frac1{n^2}
       \sum_{\substack{x\le X_n\\x\ {\rm odd}}}
                     \frac{L_n(x)-2n}{x}\ge0 .}                   \tag{3}
\]
These tests involve the full n odd steps, including all steps
after a first visit to a bounded region.

Here is a separate, nonnegative test on the marked trit law. For
real t write
\[
 \begin{split}
  R_{n,t}(y)&=\sum_{S^n x=y}\frac{\exp(-it C_n(x)/n)}x,\\
  \Phi(s)&=\frac{s^2}{1+s},\qquad
         \psi(v)=\int_0^1 e^{-ivu}\,du .
 \end{split}
\]
Equivalently \(R_{n,t}\) is the trit sum (1) of UNCORRECTED
with the extra factor \((1-\beta_w/y)^{it/n}\).
For every real t,
\[
 \boxed{\displaystyle
    \lim_{n\to\infty}\frac1n\sum_y\Phi(|R_{n,t}(y)|)
       = \sum_{B\ {\rm escaping}}\Phi(a_B)
           +\sum_{B\ {\rm bounded}} a_B|\psi(t\kappa_B)| .}        \tag{4}
\]
Use \(t=2\pi/D\). The standard contribution is zero and every
other component would give a strictly positive contribution.
Thus a subsequence with the left side going to zero would rule
out **both** types of failure. The bounds proving (1)–(4) do not
establish that vanishing, or the inequality (3).

## 2. Cycle arrivals

Let P be the set of all odd periodic sites. Write \(R_n=R_{n,0}\).
For integer \(j\ge0\), let \(\mathcal I_j(y)\), \(y\in P\), be
the sum of \(1/x\) over x first entering P at y at odd step j.
These vectors are \(1/y\) on P at \(j=0\) and exactly \(I_{j-1}\)
of UNCORRECTED §3 at \(j>0\). In particular
\[
 \sup_j\sum_{y\in P}\mathcal I_j(y)<\infty,\qquad
       \|\mathcal I_j-I\|_{\ell^1(P)}\to0,\qquad
       \sum_{y\in\mathcal P_B} I(y)=a_B.                          \tag{5}
\]
On any trajectory simple through the last odd departure of a
segment, the sum of \(\ell(y)\) there is bounded by an absolute
constant by the reciprocal estimate of RECORD_CONES §1. On
entering P at step \(j\le n\) in B this gives
\[
                  C_n(x)=(n-j)\kappa_B+O(1).                     \tag{6}
\]
The constant is uniform even over large cycles. Indeed a partial
lap has bounded reciprocal sum, and \(P_B\kappa_B\) is bounded
by the same estimate on a whole lap of distinct departures.
Starting already on P is allowed.

The contribution from starts with \(S^n x\notin P\) obeys
\[
 \sum_{S^n x\notin P}\frac{C_n(x)}x
        \le\sum_{j<n}\sum_{y\notin P}\ell(y)R_j(y)
        \ll n .                                                   \tag{7}
\]
For \(j=0\) use \(R_0(y)=1/y\), and thereafter use
\(R_j(y)\ll F(y)\) off P, together with
\(\ell(y)\ll 1-c(y)\) and FLUX (3). Thus the part in (7) is
negligible in (1). On P the replacement in (6) costs a total
\(O_f(1/n)\) after both normalizations by n, by (5). Replacing
\(\mathcal I_j\) by I costs \(o_f(1)\) by Cesàro convergence.
The remaining Riemann sums converge uniformly in
\(\kappa_B\in[0,D]\). This proves the unrestricted (1) and hence
(2).

## 3. The cutoff and the division test

For any fixed nonperiodic odd y and \(\epsilon>0\),
\[
    \sum_{\substack{S^m x=y\\|\log x-Dm|>\epsilon m}}1/x
                             \longrightarrow0 .                  \tag{8}
\]
Use the cut sum of UNCORRECTED §2. We can keep just finitely
many pairs \((z,d)\) at arbitrarily small cost, uniformly in m.
For each such pair, the strict half-column of grade \(j=m-d\)
is concentrated on shortcut durations \(l=2j+o(j)\) in the
sense that the mass outside any fixed relative error tends to
zero. Indeed in the convolution \(U=K*J\) of TERNARY_TRACE §1
the signed scalar kernel J has summable absolute mass, so it
suffices to check this on each fixed shift of
\(K(l,j)/2=2^{-l-1}\binom lj\). At fixed j this is the
distribution of the time through \(j+1\) successes in fair bits
minus one, with mean \(2j+1\) and variance \(2(j+1)\).
Bounded reweighting keeps the concentration. The affine equation
now gives \(\log x=al-bj+O_z(1)\), using the simple-path bound.
This proves (8).

At a first entry to P at step \(m\ge1\) the preceding odd
site is nonperiodic. The sum of J in UNCORRECTED (3) over all
these possible preceding sites is finite by (5). Therefore
(8) and domination by that sum for \(m\ge2\) prove
\[
 \sum_{\substack{x\ {\rm first\ enters}\ P\ {\rm at}\ m\\
                  |\log x-Dm|>\epsilon m}}1/x=o(1).
\]
Consequently
\[
                  \sum_{x>X_n,\ S^n x\in P} 1/x=o(n).            \tag{9}
\]
In fact restrict first to \(m\le(1-\delta)n\); then the cutoff
violation pays the preceding tail for \(\epsilon<D\delta\),
apart from the finite mass at \(m=0\). Sum by Cesàro. The last
\(\delta n\) dates cost \(O(\delta n+1)\) by (5), so let
\(\delta\downarrow0\). Equations (9) and (7) give the cutoff
version of (1).

By the exact identity
\[
      a(L_n(x)-2n)=C_n(x)+\log x-Dn-\log(S^n x)
\]
and comparison of harmonic sums with integrals, the left side
of (3) multiplied by a is at most
\[
               \lim_{n\to\infty}A_n/n^2-\nu^2 .
\]
Indeed the contribution of \(\log x-Dn\) is \(-D^2/4+o(1)\)
and \(S^n x\ge1\). Thus (3) forces zero failure density by
(2), sufficient by positivity of the components.
Conversely under universal convergence, (5) and (9) put
\(\nu n+o(n)\) harmonic mass on \(x\le X_n\) with \(S^n x=1\),
out of total harmonic mass \(\nu n+O(1)\) there. Since
\(\log(S^n x)=O(n)\) on the cutoff by elementary growth, this
term contributes \(o(1)\) after normalization. The cutoff limit
in (2) now gives zero for the limit in (3).

## 4. The phase limit

For nonperiodic y the paths arriving there are simple and
\[
   |R_{n,t}(y)-R_n(y)|\ll |t| R_n(y)/n .
\]
On the interval \([0,R_n(y)]\) the derivative of \(\Phi\)
is at most \(2R_n(y)\). Thus (2) of UNCORRECTED off P,
at \(p=2\), shows the total error off P in the normalized
quantity in (4) tends to zero. By (4) of UNCORRECTED, and
the \(\ell^1(P)\) convergence of \(R_n/n\) there, the limit off
P is \(\sum_{B\ {\rm escaping}}\Phi(a_B)\). Here the normalized
terms on P at \(t=0\) sum in the limit to
\(\sum_{B\ {\rm bounded}}a_B\), since \(\Phi(s)\le s\) and
\(\Phi(s)/s\to1\) at infinity.

On P let V be the permutation of UNCORRECTED §3. By (6), on
each cycle in B, the restriction of \(R_{n,t}/n\) is given up
to error tending to zero in \(\ell^1(P)\) overall by
\[
            \frac1n\sum_{j=0}^n
                   e^{-it\kappa_B(n-j)/n} V^{n-j}\mathcal I_j.
\]
Indeed the error bound uses \(|t|/n\) times a constant and (5).
Replace \(\mathcal I_j\) by I as before. The Riemann sum after
restricting \(n-j\) to any given class modulo \(P_B\) converges
to \(\psi(t\kappa_B)/P_B\) on each fixed cycle. Truncating to
finitely many cycles and using the summability of I gives
convergence in \(\ell^1(P)\) to
\((a_B/P_B)\psi(t\kappa_B)\) on the sites of each B.
As before, this implies convergence of the normalized sum of
\(\Phi(|R_{n,t}|)\) on P to the sum of absolute values of the
limit. This proves (4).

## 5. The independent comparison

Write
\[
      V_n(x)=\frac13\sum_{j<n}2^{L_j(x)}3^{-j}.
\]
Composition of the affine maps gives
\(C_n(x)=\log(1+V_n(x)/x)\). In the independent experiment take
\(L_j^*=G_1+\cdots+G_j\) with
\(\Pr(G_i=g)=2^{-g},\ g=1,2,\ldots\), and use \(V_n^*\)
with these partial sums. Then
\[
       \sum_{x\ {\rm odd}}\frac1x\,
              \mathbb E\log(1+V_n^*/x)
                       =\nu^2 n^2+O(n^{3/2}).                    \tag{10}
\]
In fact for any \(v>0\) the deterministic sum equals
\[
   \frac12\int_1^\infty \frac{\log(1+v/u)}{u}\,du
       +O(\log(1+v))
     =\tfrac14(\log^+ v)^2+O(1+\log^+ v)
\]
by monotonicity and integration in \(\log u\). For the last
step, the difference between \(\log(1+e^s)\) and \(s_+\)
is bounded by \(e^{-|s|}\). Finally
\[
 \left|\log V_n^*-Dn\right|
   \le a\max_{j<n}|L_j^*-2j|+O(\log(n+1))
\]
by the largest term bound and \(D>0\).
The centered sums form a martingale of variance \(2j\);
the \(L^2\) maximal inequality bounds the square mean of the
right side by \(O(n)\). Taking expectations gives (10).

The comparison required by (2) is on the scale where the
independent input has typically used many more random bits
than the initial integer contains. Matching the early gap
statistics to the independent ones would not suffice here.

## Finite checks

[Flux.lean](Flux.lean) proves the finite energy balance and
boundary telescope of FLUX, propagation of cycle inflows, a
finite quadratic strictness bound, and the logarithmic gap
identity and upper inequality used in §3.
[check_flux.py](check_flux.py) checks integral paths, stopped
trit marks and both energy updates with rational arithmetic.
It separately checks the inflow identity on synthetic finite
cycles. The analytic estimates and the limits are written proofs.
