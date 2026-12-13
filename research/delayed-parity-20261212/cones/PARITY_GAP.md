# Equidistribution inside a rare all-time ballot event

**PROPOSED, source-qualified written proof.** The principal input is
[PR 225, local ternary progression laws, (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md),
called LP below, including the analytic inputs cited there. We make
a gap in the parity observations at a date determined by the incoming
parities. This permits comparison of a rare event at its natural scale.

Use the positive shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\).
Let \(Q_t\) count odd departures in t steps and let
\(R_t=2Q_t-t\). Fix any bounded real mark \(|f|\le1\) on the
positive integers satisfying \(f(Tx)=f(x)\) everywhere. The mark
and the parameter \(\phi\ge0\) may vary with the interval. Put
\[
       F_\phi(x)=f(x)\,\mathbf1\{R_j(x)\ge\phi j
                                  \text{ for all }j\ge1\}.
\]
One may use a strict inequality throughout as well. Let I be any
interval of H consecutive positive integers, \(n=\lfloor
(\log_2 H)/2\rfloor\). Write \(\mathbb E_I\) for uniform average
over I and \(\mathbb E_{I,a;q}\) for uniform average on one class
modulo q in I. For any fixed \(0<\alpha<1\), uniformly in all the
above choices and in \(a\bmod q\) for **odd** \(q\le e^{n^\alpha}\),
\[
 \boxed{\displaystyle
       |\mathbb E_{I,a;q}F_\phi-\mathbb E_I F_\phi|
                              =o(n^{-1/2}).}                       \tag{1}
\]
The same conclusion holds if the barrier test ends at any date
\(\ge n\). An unconditional upper bound for the magnitude of
either average is \(O(n^{-1/2} e^{-c\phi^2 n})\) for \(0\le\phi\le1\).
The new point of (1) is the little-o at the ballot scale. It does
not claim relative precision if the true event is much rarer.

## 1. Elementary walk bounds

The parity dictionary modulo \(2^n\) is a bijection: at each
additional bit the two lifts have their next state differing by an
odd integer of the form \(3^j\), so the next parity is free. Since q is odd, under
either sampling rule the first n parities have total variation
distance \(O(q2^n/H)\) from independent fair bits. In fact every
word has probability \(2^{-n}(1+O(q2^n/H))\). Thus the barriers
through n can be estimated by a fair walk starting at zero.
Write \(p_j(b)\) for its time-j mass at b. By reflection, the
probability of staying nonnegative to n and ending at b, \(b\ge0\),
is \(p_n(b)-p_n(b+2)\). Summing over \(b\ge\phi n\) telescopes
and the binomial bound gives the claimed upper bound. Starting
at any nonnegative h, the probability of staying nonnegative for m
more steps is at most \(C(h+1)/\sqrt{1+m}\) by the same reflection
formula.

Fix \(\alpha<\beta<\gamma<1\) and a large constant \(A\ge2\).
Use the doubling dates \(r_i=2^i\lceil n^\beta\rceil\) through
\(n^\gamma\). Select the **first** such r with
\(R_r\ge A\sqrt r\). The event that the fair walk survives the
zero barrier to n but makes no selection has probability
\(o_A(n^{-1/2})\).

For details, \(h=R+1\) is a nonnegative martingale when stopped
at the first site \(R=-1\) and held at zero afterwards. At each
date r, from any \(1\le h\le A\sqrt r+1\) the surviving h-weight
at \(2r\) above \(A\sqrt{2r}+1\) is at least \(c_A h\).
Indeed the killed kernel to a positive integer k is
\[
                         p_r(k-h)-p_r(k+h).
\]
For admissible parities and
\(2(A+2)\sqrt r\le k\le2(A+3)\sqrt r\) it is at least \(c_A h/r\).
Telescope over the h differences using
\(p_r(b+2)/p_r(b)=(r-b)/(r+b+2)\) and
\(p_r(b)\gg_A r^{-1/2}\) in this range and its h-neighborhood.
Summing against k proves the weight bound for large r.
Consequently each doubling retains at most a \(1-c_A\) fraction
of the incoming h-weight on living paths still without a selection.
There are unboundedly many doublings, and the remaining transition
to n has survival probability \(O(h/\sqrt n)\). This proves the
assertion. It also bounds the no-selection part of the original
test, which implies nonnegativity.

## 2. Omitting a block after selection

Fix an integer K large enough for the progression argument in §3.
At a selected r keep the barrier through r. Skip the barrier in the
interior of the next \(m=Kr\) steps, checking it again at \(r+m\)
and at all later required dates. Set the modified test to zero when
there is no selection. Keep the mark f. For large n we have
\(r+m<n/2\).

Take the fair prefix through r with \(R_r=b\ge A\sqrt r\), alive
and selected there. First work in the range
\(\phi\sqrt n\le L\) for fixed L. Here
\(\phi(r+m)=o_{K,L}(\sqrt r)\) uniformly in the selection dates.
A violation of either barrier convention inside the gap requires
a downward fluctuation of at least \(b/2\). The reflection inequality
or the exponential martingale bounds its probability by
\(C\exp(-b^2/(C m))\). To affect the modified test, the walk must
also be nonnegative from the end of the gap through n.
Conditioning there and using Cauchy–Schwarz gives a bound
\[
     \frac{C}{\sqrt n}(1+b+\sqrt m)\exp(-b^2/(C m))
     \le \frac{C_K}{\sqrt n}(1+b)\exp(-c_K A^2).
\]
In this calculation only the bits through n are used. Summed over
the selected surviving prefixes the expected weight \(1+b\) is
at most one by the stopped martingale above. Therefore under either
integer sampling rule the change in average, including no selection,
is bounded by
\[
             n^{-1/2}\big[ C_K e^{-c_K A^2}+o_{A,K,L}(1)\big].
                                                                        \tag{2}
\]
This is why a gap after just one predetermined prefix could lose
too much. The walk gets repeated chances to be far from its barrier
before the hidden block.

## 3. Comparing the remaining data

Fix any accepted selection prefix of length r and grade j. The
corresponding x in I form one progression of step \(2^r\).
Their actual states \(T^r x\) form a progression with step \(3^j\)
and length \(M=H/2^r+O(1)\). Restricting x to the chosen class
modulo q selects exactly one class of the progression index
modulo q. In the integer interval of length \(3^j M\) starting
at the first state, the two populations are thus single residues
modulo \(3^j\) and \(3^j q\). This assertion does not require
coprimality between 3 and q.

Partition that state interval into blocks of length \(2^{4m}\),
discarding a final incomplete block. Its relative cost in either
population is \(O((2^{4m}+3^j q)/(3^j M))\), exponentially small
in n. On the full blocks the marginal weights differ from uniform
block weights by relative \(O(3^j q/2^{4m})\). Choose the fixed
K so large that
\[
                  3^j q\le (2^{4m})^{\min(c_B,1/2)}
\]
with the LP exponent for, say, \(B>2/\beta\). This works because
\(r\ge n^\beta,\ \log q\le n^\alpha\). In each full block LP
compares either residue to the full population in the complete pair
\((T^m u,Q_m(u))\), with \(u=T^r x\), at cost \(O_B(m^{-B})\).
Given the prefix, the pair determines the entire remaining test,
including f by invariance. This proves \(o(n^{-1/2})\) discrepancy
conditional on the prefix, uniformly. Prefix weights under the two
population laws differ in total by \(O(q2^n/H)\), since the
selection uses at most n bits. Averaging proves the comparison of
the modified tests.

With K fixed let n grow, then let A grow in (2). This handles
bounded \(\phi\sqrt n\). When \(\phi\sqrt n>L\) the initial
upper bound gives \(O(n^{-1/2} e^{-c L^2})\) for \(0\le\phi\le1\).
For \(\phi>1\) the event is empty. Let L grow to conclude (1).

## 4. Harmonic roots on the ordinary line

Now take \(\phi>0\) and use the non-strict test. Its support for
\(f=1\) is exactly \(E_\phi\) of [SMALL_DRIFT](SMALL_DRIFT.md),
since neither 1 nor 2 passes. For a fixed odd q, any residue a and
any fixed invariant mark as above, the result implies
\[
  \phi\sum_{y\in E_\phi}
     \frac{f(y)}{y}\big(q\mathbf1_{y\equiv a\bmod q}-1\big)
                       \longrightarrow0.                           \tag{3}
\]
The conclusion holds also on any interval of y, uniformly in
its endpoints. To verify it, first work on any subinterval of
\([2^k,2^{k+1})\). If its length is below \(2^{k/2}\), use the
trivial bound \(O((q+1)2^{-k/2})\) after dividing by \(2^k\).
Otherwise \(n\asymp k\) and (1), the ballot bound and residue
rounding give after division by \(2^k\)
\[
                   \ll \frac1{\sqrt k}
                              \min(o(1),C e^{-c\phi^2 k})
                            +O(q2^{-k/2}).
\]
Partial summation gives the same bound with \(1/y\) in place of
\(1/2^k\). Summation after multiplying by \(\phi\) gives (3)
by first truncating at \(k\le M/\phi^2\), then letting M grow.
These bounds also give \(\phi\sum_{E_\phi}1/y=O(1)\).
By uniform approximation by functions on finite ternary quotients,
(3) therefore allows any continuous ternary weight to be replaced by
its Haar integral. Applying (2) and (3) of SMALL_DRIFT gives
\[
       \boxed{\displaystyle
                 \lim_{\phi\downarrow0}2\phi\sum_{y\in E_\phi}1/y
                         =\nu d_{\rm fail}.}                       \tag{4}
\]
The same identity holds within any fixed union of nonstandard
components with its own density by taking f to be the indicator.

More generally, on any fixed window
\(0<a_0\le\phi^2\log y\le b_0<\infty\), the harmonic discrepancy
in (3) is \(o(1)\) uniformly for individual odd residue classes
modulo \(q\le\exp(\phi^{-2+\epsilon})\), \(0<\epsilon<2\).
Choose \(\alpha>1-\epsilon/2\) in (1) for this application.
The restriction away from zero matters for large moduli because
a bounded root could occupy a single residue.
