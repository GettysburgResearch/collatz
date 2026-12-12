# A terminal parity test in just one interval of ratio three

**Proposed written equivalence.** Let \(T(2a)=a,\ T(2a+1)=3a+2\)
on the positive integers and set
\[
 X_n=(2/\sqrt3)^n,\qquad
 P_n=\frac{\displaystyle\sum_{X_n\le x<3X_n,\ T^n x\ {\rm odd}}1/x}
           {\displaystyle\sum_{X_n\le x<3X_n}1/x}.
\]
The endpoints can be tested by integer arithmetic, using
\(4^n\le 3^n x^2<9\cdot4^n\). Our claim is
\[
 \boxed{\begin{aligned}
 \text{Every start reaches 1} &\ \Longrightarrow\ P_n\longrightarrow1/2,\\
 \text{Even one start avoids 1} &\ \Longrightarrow\ \liminf P_n>1/2 .
 \end{aligned}}                                                      \tag{1}
\]
All tested starts have comparable sizes tending to infinity. They
occupy an exponentially small fraction of a parity period. This
sharpens [the full-period criterion](ONEBIT.md). As there, the
missing step is the upper bound \(\liminf P_n\le1/2\).
No test of the earlier path, its stopping time, or other labels is
required in the definition of \(P_n\).

Write \(c=\ln(2/\sqrt3),\ d=\ln3\). More generally take
\(\ln X_n=cn+u\sqrt n+O(1)\) for fixed \(u\ge0\).
Let h denote the logarithmic density of starts avoiding 1 and let
\(\overline\Phi\) be the standard normal upper tail. We propose
\[
  \frac h7\overline\Phi(2u/d)
     \le\liminf (2P_n-1)
     \le\limsup (2P_n-1)
     \le h\overline\Phi(2u/d).                                      \tag{2}
\]
In particular at \(u=0\) the lower bound for the odd probability
is \(1/2+h/28\). We use the [written transfer and density arguments
of ONEBIT](ONEBIT.md), including the cited outside inputs there.
The conclusion permits oscillating odd frequencies on a hypothetical
escaping trajectory. The factor three in the interval matches the
spacing of a walk on logarithms.

An earlier [diffusive-window mean parity test in PR226](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_c/MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md)
uses a uniform octave of starts and a time average over a number
of consecutive dates proportional to the square root of the log
starting size. Here the date is fixed and the harmonic interval
is aligned with the spacing of the walk. For a uniform version at
one date see [the equal-weight test](../pointwise/Pointwise63Critical.md).

## 1. A tail recurrence with a uniform error

Put \(a_n(x)=2(T^nx\bmod2)-1\) and
\[
 S_n(s)=\sum_{x\ge e^s}a_n(x)/x,\qquad L_n=S_n(0).
\]
All sums are in natural order. From [ONEBIT, (2)–(4)](ONEBIT.md)
we use
\[
 \begin{split}
         &|L_{n+1}-L_n|\ll 1,\qquad
         ch/7\le\liminf L_n/n\le\limsup L_n/n\le ch,\\
         &\sup_n\left|\sum_{y\ge e^s}
              \left(\mathbf1_{y\equiv2\bmod3}\frac3{2y-1}
                         -\frac1{2y}\right)a_n(y)\right|
               \ll_A (1+s)^{-A}\qquad(s\ge0).                       \tag{3}
 \end{split}
\]
The bounded first difference follows also by taking \(s=0\) in
the second line. Each series converges by the parity flip and
the inverse branch calculation in the cited note.

Separate even and odd starts. For \(n\ge1,\ s\ge1\) we get
\[
 S_n(s)=\tfrac12 S_{n-1}(s-\ln2)
          +\tfrac12 S_{n-1}(s+\ln(3/2))+O_A((1+s)^{-A}).            \tag{4}
\]
Indeed even starts give the first term exactly. Odd starts lead
to \(y\equiv2\bmod3,\ y\ge(3e^s+1)/2\), with weight \(3/(2y-1)\).
Use (3) for the second term, with an endpoint error \(O(e^{-s})\).
In particular (4) also holds for the **bounded** difference
\[
           A_n(s)=S_n(s)-S_n(s+d)
\]
in place of S. The recurrence is uniform through arbitrary depths n.

## 2. Replacing a tail by the full sum at a shorter depth

With \(v_+=\max(v,0)\), uniformly for \(s\ge0\) and \(r\ge0\),
\[
      S_r(s)=L_{\lfloor(r-s/c)_+\rfloor}+O(1+\sqrt s).               \tag{5}
\]
To prove it let \(s_i=s-ci-(d/2)D_i\), where \(D_i\) is the
sum of i independent fair signs. The increments of \(s_i\) are
\(-\ln2,\ln(3/2)\). Stop at \(\sigma=\inf\{i:s_i\le1\}\).
For \(s>1\) we have \(1-\ln2<s_\sigma\le1\).
The expected number of visits to any unit interval before stopping
is bounded independently of s. After the first visit a return at lag
j requires a displacement at least \(-1\), with probability at most
\(e^\eta\rho^j\) for small \(\eta>0\) and
\(\rho=\mathbb E e^{\eta(s_1-s_0)}<1\).
Thus iterating (4) until \(\min(r,\sigma)\) costs \(O(1)\) in
expected accumulated error, by summing over unit intervals with
\(A=2\). At the stopping boundary S differs from L by \(O(1)\).
If the depth runs out first, \(S_0\) is bounded by the alternating
series test. Consequently
\[
                S_r(s)=\mathbb E L_{(r-\sigma)_+}+O(1).
\]
For each s, \(\Pr(\sigma>j)\le e^{\eta s}\rho^j\). Stopping the
centered walk and its square minus time, first at bounded dates and
then taking limits by this tail bound, gives
\(\mathbb E\sigma=(s+O(1))/c,\ \mathbb E D_\sigma^2=\mathbb E\sigma\).
Thus \(\mathbb E|\sigma-s/c|\ll1+\sqrt s\).
Use the bounded first differences in (3) to obtain (5).
For \(0\le s\le1\) it follows directly.

## 3. A signed average with exactly the right spacing

Let \(r=\lceil n^{3/5}\rceil,\ k=n-r,\ N=k+1\), and
\(\ln X_n=cn+u\sqrt n+b_n\) for a bounded real sequence \(b_n\).
For the first k steps the walk from \(\ln X_n\) has deterministic
mean at least \(cr+u\sqrt n+b_n\). The probability of ever going
below \(cr/2\) during those steps is
\(O(n\exp(-c_1 r^2/n))\) by the fair-sign tail bound and a union
bound, for some \(c_1>0\). Apply (4) to A, stopping early in
this event. Since A is uniformly bounded, we may then finish the
walk on the exceptional paths at negligible cost. We get
\[
  A_n(\ln X_n)=
  \mathbb E\left[f(D_k+1)-f(D_k-1)\right]+O(n^{-2}),\qquad
  f(z)=S_r\left(cr+u\sqrt n+b_n-\tfrac d2(z-1)\right).               \tag{6}
\]
Here one takes A large enough in (4). This is where the interval
of ratio three enters. Its logarithmic width d agrees exactly with
the difference of the two next possible displacements.

For any function f, exchangeability gives
\[
 \mathbb E[f(D_k+1)-f(D_k-1)]=
                       \frac2N\mathbb E[D_N f(D_N)].                \tag{7}
\]
Indeed each of the N signs contributes equally to the expectation
on the right before scaling. Condition on the other signs.
[Lean checks this finite identity](Critical.lean) after clearing
the averaging denominators. This puts the small factor \(D_N/N\)
in front of the error from (5), which is important for a test on
a short interval.

For \(|D_N|\le cr/d\) the argument of S in (6) is between \(cr/3\)
and \(2cr\) for large n. Apply (5) and the bounded first differences,
including the bounded rounding changes. Outside this range both
\(f(D_N)\) and the replacement below are \(O(n+1)\), by (3) and
the size of the omitted harmonic sum. The probability is
exponentially small in \(r^2/n\). As \(\mathbb E|D_N|\le\sqrt N\),
we conclude
\[
 \boxed{\quad
 A_n(\ln X_n)=\frac2N\mathbb E[D_N L_{J_n}]+O(n^{-1/5}),\qquad
 J_n=\left\lfloor\left(\frac{dD_N}{2c}-
                          \frac{u\sqrt n}c\right)_+\right\rfloor .
 \quad}                                                             \tag{8}
\]
The constants may depend on u and the bound on \(b_n\).

## 4. Detecting a single exceptional component

For \(u\ge0\) every term in (8) with \(J_n>0\) has \(D_N>0\).
The terms with \(J_n\) bounded by any fixed constant together
cost \(O(1/\sqrt N)\), with a constant depending on that bound.
For the rest we may sandwich \(L_{J_n}/J_n\) between \(ch/7-\epsilon\)
and \(ch+\epsilon\), by (3). The coefficient for these bounds,
including bounded indices at negligible cost, satisfies
\[
 \lim_{n\to\infty}\frac{2}{N}\mathbb E[D_N J_n]
   =\frac dc\,\mathbb E[Z(Z-2u/d)_+]
   =\frac dc\,\overline\Phi(2u/d)
\]
where \(Z\) is standard normal. Use \(n/N\to1\), the central limit
theorem and uniform integrability from \(\mathbb E D_N^4\le3N^2\),
then integrate by parts. At \(u=0\) one can omit the normal limit
entirely, since \(\mathbb E[D_N(D_N)_+]=N/2\) by symmetry and the
second moment, [also checked in Lean](Critical.lean).

Let \(\epsilon\downarrow0\) and divide by the harmonic mass of
the interval, \(d+o(1)\), proving (2). By [ONEBIT, §2](ONEBIT.md),
h is strictly positive if even one start fails to reach 1.
This gives (1).

## Verification boundary

[Critical.lean](Critical.lean) proves the cleared finite exchange
identity, second moment, positive half and the lower bound for a
function above a positive linear ramp and zero on the other side.
The analytic estimates, density argument and implication for the
conjecture are written mathematics. In particular this argument
uses the uniform cancellation for a ternary discrepancy, and leaves
open the required cancellation of the terminal parity itself.
