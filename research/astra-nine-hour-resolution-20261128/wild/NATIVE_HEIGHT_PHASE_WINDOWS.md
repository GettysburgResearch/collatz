# Corrected phases on the actual forward and backward ordinary paths

Assume that a positive ordinary Collatz component escapes. Let
\(H\) be its finite homogeneous height, \(z(n)=n/H(n)\), and \(U\)
the odd map. On the unshortened Collatz orbit the height moves by
\(H\mapsto3H\) at an odd input and by \(H\mapsto H/2\) at an even one.
For \(n=2^a u\), \(u\) odd, define two commuting integer inflations
\[
 B_2(n)=2n,\qquad B_3(n)=3n+2^a.
\]
Their exact height multipliers are 2 and 3, respectively. The odd core
of \(B_3(n)\) is \(Uu\), and \(3n<B_3(n)\le4n\).

The earlier higher-rank packet proves a finite-window Furstenberg
theorem on schedules with gaps in \(\{1,2,3,4\}\), then prescribes
finite ordinary source coordinates at corrected class minima. Its lifting
already covers simultaneous phase and finite source residues. We use
its topological argument. The schedules below are the actual
unshortened forward path and any specified backward path with infinitely
many inverse odd steps,
whose gaps can be unbounded. On the backward path we retain its
terminal correction. All padding used to find a phase consists of
finitely bounded native inflations.
[Earlier theorem E1–E3](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-heavy-machinery-20261124/ergodic/proof.md)

## Both directions of a native path

Fix \(\lambda>0\), and write
\[
 P(w)=(H(w)/\lambda\bmod1,\ \log_2 H(w)\bmod1).
\]
For every nonempty open rectangle \(Q\subset\mathbb T^2\) there exist
integers \(R,d\ge1\) depending only on \(Q\). From any ordinary path
state \(v\) with \(dH(v)/\lambda\ge1\), the following hold.

* Within the next \(2\lceil\log_2(1+dH(v)/\lambda)\rceil\) ordinary
  steps, including the initial state, some visited \(w\) has
  \(P(B_2^rB_3^s w)\in Q\) for \(0\le r,s\le R\).
* On any specified backward path with enough odd inverse steps there
  is such a \(w\) by the time \(\lceil\log_3(1+dH(v)/\lambda)\rceil\)
  reverse odd steps have occurred. All intervening ordinary even
  states are eligible. The bound here counts odd steps.

In particular, for every fixed rational grid of denominator \(d\),
the *unmodified* ordinary heights themselves meet
\(\|dH(w)/\lambda\|\ge1/4\) within the same respective windows.

For the topological input put \(\beta=\log_2 3\),
\(S(x,t)=(2x,t)\), and \(V(x,t)=(3x,t+\beta)\).
The compact set of points avoiding \(Q\) under every \(S^rV^s\)
is forward invariant under both maps. Its first projection must be
finite. Indeed, an infinite projection would equal the circle by
Furstenberg's closed-set theorem. For each closed interval \(I\)
of positive length in the second coordinate, the irrational rotation
enters \(I\) within a bounded number of steps. If \(K_I\) denotes the
first projection over \(I\), finitely many preimages of \(K_I\) under
tripling powers consequently cover the circle. The compact \(K_I\)
has interior and is doubling-invariant, so equals the circle.
Shrinking \(I\) would make the invariant set all of \(\mathbb T^2\),
contrary to its missing \(Q\). The finite first projection consists of
rationals, because it is forward doubling-invariant. Take a common
denominator \(d\), or \(d=1\) for an empty projection. Nested
compactness supplies a finite \(R\) such that avoidance for
\(0\le r,s\le R\) already gives \(\|d x\|<1/4\). This is the
closed-set argument of the earlier packet, including its derivation from
Part IV of Furstenberg's paper.
[Furstenberg, Part IV](https://doi.org/10.1007/BF01692494)

If the stated window misses, round each \(dH(w)/\lambda\) to its
nearest integer \(m_w\), with error strictly less than \(1/4\).
The starting integer is positive. At an odd forward step,
\(|3m_w-m_{Cw}|<1\). At an even forward step,
\(|m_w-2m_{Cw}|<3/4\). Thus both rounded relations hold exactly.
Every \(2k\) ordinary forward steps include at least \(k\) halvings,
because two odd inputs cannot be consecutive. The initial rounding
would be divisible by \(2^k\), which exceeds it for the displayed
choice. In reverse, \(j\) odd inverses force \(3^j\) to divide the
initial rounding, giving the second contradiction. For the unmodified
rational-grid corollary use the same rounding directly, for the
specified \(d\). Treating a long native division as one rounded
operation would lose the uniform \(1/4\) error margin.

## Ordinary source cylinders at the selected phase

Fix two finite source residues, an odd class modulo \(2^h\) with
\(h\ge1\) and any class modulo \(3^k\). With an adjusted rectangle and scale,
the preceding window can
supply an odd positive \(x\) in both classes with \(P(x)\in Q\).
Its size lies between constant multiples of the selected actual
ordinary \(w\), and its odd path rejoins that of \(w\) after a
bounded number of odd steps on each path. The rectangle, residues
and \(\lambda\) may change the constants in the window.

Here are the details that control the cost. The binary class fixes
a shortcut word of length \(h\), with \(q\) odd inputs and affine
integer intercept \(c\):
\[
 T^h x=(3^q x+c)/2^h .
\]
It suffices to choose an odd endpoint \(y\) in one specified class
modulo \(3^{k+q}\). Indeed \(x=(2^h y-c)/3^q\) is then a positive
integer in both required classes. The congruence makes each inverse
branch integral, as follows by reducing the composed inverse numerator
successively modulo powers of three from the endpoint. Each inverse
branch preserves positivity when integral on a positive input. The
source follows the specified word by its residue modulo \(2^h\). This endpoint
is a ternary unit since \(q\ge1\). The height multiplier from \(y\)
to \(x\) is \(b=2^h/3^q\). Use scale \(\lambda/b\) and translate
the requested logarithmic arc by \(-\log_2 b\) when preparing the
endpoint.

Write \(M=3^{k+q}\) and \(L(u)=4u+1\) for odd \(u\). Then
\(H(Lu)=4H(u)\), \(U(Lu)=Uu\), and \(L\) cycles through every residue
modulo \(M\): \(3L^j u+1=4^j(3u+1)\), and 4 generates the principal
units modulo \(3M\). Choose a small open seed arc \(I_0\) in the
first circle with the following property. For each residue
\(j\bmod 2M\) a fixed nonnegative representative \(j'\equiv j\)
sends \(I_0\) into the desired first arc by multiplication by
\(2^{j'}\). To construct it, take a point with dense orbit under
multiplication by \(2^{2M}\), for instance a base-\(2^{2M}\) expansion
containing every finite digit word. Each of its finitely many shifted
orbits \(2^j\) times that orbit is also dense. Select one hitting time
per class, then take a common open neighborhood of the point.

Apply the native window theorem to this seed arc and the translated
second arc. Its inflated state is \(v'=2^a u\) with \(u\) odd. Put
\[
 y=L^{\lceil a/2\rceil+l}u .
\]
One residue \(l\bmod M\) imposes the desired ternary condition. The
height of \(y\) is \(2^{(a\bmod2)+2l}H(v')\). Choose \(l\ge0\)
from the fixed seed list, so both endpoint phase conditions hold.
The resulting \(l\) is uniformly bounded, including when \(a\) is
large. The formula \(L^m u=4^m(u+1/3)-1/3\) puts \(y/v'\) between
fixed positive constants. The formula for \(x\) gives the same for
\(x/y\) at large \(y\), and the finitely many smaller permitted
endpoints have positive ratios. The two initial inflations give
\(1\le v'/w\le2^R4^R\). Finally \(U^q x=y\) because the shortcut
word ends at an odd endpoint, and \(U y=Uu\). If \(w\) has odd core
\(u_0\), then \(u=U^s u_0\). Thus \(U^{q+1}x=U^{s+1}u_0\).

## Keeping the physical correction

Let \(K^*\) be the closure of \(z(y)\) over odd ternary units of the
component. For every \(z_0\in K^*\), every two prescribed circle
coordinates and every binary odd and ternary source coordinate,
there are odd ordinary sources simultaneously approaching all five
values
\[
 (z(x),\,H(x)/\lambda\bmod1,\,\log_2H(x)\bmod1,\,(x)_2,\,(x)_3).
\]
Every fixed finite number of their future odd states can be required
to tend to infinity. At \(z_0=1\) the witnesses can have grades
tending to \(+\infty\), with the comparison states \(w\) on any
one prescribed escaping ordinary ray. On the negative end the
statement holds along every individual backward ray with infinitely
many odd inverses, at its own limiting correction. The normalized ordinary leading phase
\(\log_2 x\bmod1\) differs from the third coordinate by \(\log_2 z(x)\).

To prove this, on the forward end or a backward end containing
infinitely many odd steps, all visited ordinary states tend to
infinity by simplicity. The odd cores along that end
also tend to infinity: they are successive odd states of the same
path, possibly repeated through a finite halving block. The same is
true after moving any fixed number of odd steps. The corrected ratio
increases toward 1 on the forward odd ray, and has a positive limit
on each backward ray by uniform reciprocal packing. The change in
\(z\) in each \(B_3\) inflation is \(1/(3H(u_0))\) for its current
odd core. A sibling substitution \(L^m u\) changes \(z\) by
\((1-4^{-m})/(3H(u))\), uniformly in \(m\). The fixed binary
prefix changes it by \(-c/(2^hH(y))\). Thus all the selected
witnesses retain the limiting physical correction. Starting further
out on the chosen end compensates for any fixed finite choice of
precisions and window constants.

Every unit mark \(z(y)\) is a limit of backward-ray terminal marks.
Start its inverse with a unit predecessor of arbitrarily large
exponent, then choose all later inverse exponents large enough to
at least double the height at each step and preserve unit status.
The successive changes are \(1/(3H)\) at the inverse sources. Their
sum is at most \(2/(3H)\) at the first, arbitrarily high predecessor.
Taking closures and a diagonal sequence supplies \(K^*\). An isolated
nonunit leaf need not have a backward ray and is not required in
this argument.

These are topological and finite-window statements. The comparison
point lies on the prescribed true forward or backward ray, while the
two phase coordinates can require a bounded inflation and the
residue conditions can require a sibling. A lower bound for the
ordinary density or proportional canonical trace of those selected
sources does not follow. In particular, a bound tied to the selected
source's own macroscopic trace would still require additional
arithmetic input.

## The unmodified grid witness retains the full-clock trace

Use \(h\) for Valbuena's canonical shortcut profile on all positive
integers, including its even arguments. As suggested by the
coordinator, its full-clock version is
\[
 h_{\rm full}(u)=h(u)\quad(u\ {\rm odd}),\qquad
 h_{\rm full}(2v)=2h(v).
\]
Indeed it obeys the full-clock parent equation
\(h_{\rm full}(v)=h_{\rm full}(2v)/2+
3{\bf1}_{v\equiv4\bmod6}h_{\rm full}((v-1)/3)\).
At an odd \(v\) only the even parent occurs. At \(v=2w\) this is
twice the canonical shortcut parent equation at \(w\).

Fix an odd escaping ray \(y_i\) and put \(M_i=h(y_i)/H(y_i)\),
\(E_i=v_2(3y_{i-1}+1)\) for \(i\ge1\). The odd-parent flow gives
\(M_i\uparrow J>0\). For every \(a\ge0\),
\[
\begin{split}
 0&\le {h_{\rm full}(2^a y_i)\over H(2^a y_i)}
          -M_{i-1}{\bf1}_{a\le E_i}\ \le M_i-M_{i-1},\\
 0&\le {h(2^a y_i)\over H(2^a y_i)}
          -M_{i-1}{\bf1}_{a<E_i}\ \le M_i-M_{i-1}.
\end{split}
\]
The error bound is uniform in the entire dyadic tower, and its sum
over \(i\) is at most \(J-M_0\). To see this write
\(x_e=(2^e y_i-1)/3\) whenever it is an integral odd parent.
Equation (32) in Weaver's Paper 12 and homogeneous height transport
give the exact shortcut ratio as the sum of \(h(x_e)/H(x_e)\) over
\(e>a\). Its total at \(a=0\) is \(M_i\), and the parent at \(e=E_i\)
contributes precisely \(M_{i-1}\). The full-clock ratio is the sum
over \(e\ge a\) when \(a\ge1\), with the same total at \(a=0\).
[Weaver, Theorem 6, Corollary 7 and equation (32)](https://rstation.ai/problems/collatz/papers/12/v1)
· [Concentration of the ordinary rank flow](TWO_ENDED_RANK_FLOW.md)

Every actual unshortened state within this odd block has \(a\le E_i\).
Consequently the unmodified rational-grid witnesses above satisfy
\(h_{\rm full}(w)/H(w)\to J\) on the positive end. In contrast,
\(B_2^rB_3^s(2^a y_i)\) over \(y_{i+s}\) has dyadic exponent
\(a+r+E_{i+1}+\cdots+E_{i+s}\). For \(s\ge2\) this exceeds
\(E_{i+s}\), so its full-clock trace ratio tends to zero uniformly
in \(a,r\) and \(s\ge2\) as \(i\to\infty\). For \(s=1\) the
inflation stays inside precisely when \(a=r=0\). Thus the rational
grid separation is genuinely present at macroscopic trace, whereas
the arbitrary two-phase rectangle can require off-ray witnesses.
