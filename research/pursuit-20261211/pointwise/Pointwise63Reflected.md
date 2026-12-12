# Extra ternary digits of a fixed-width test and reflected integer paths

**PROPOSED written theorems.** Use the joint stationary law
\((R,Z)\), its real density f, and the positive odd map U, all as in
[the translation test](Pointwise63Plateau.md). Define for
\(b\bmod 3^n\)
\[
 G_n(b)=3^n\Pr\{\lfloor R\rfloor\text{ odd},
                    \ \lfloor R\rfloor-Z\equiv b\pmod{3^n}\}.      \tag{1}
\]
The normalized value at zero converges to the total weight of
escaping positive odd sources, with weights f. Here we consider
the values on its ternary refinements.

Let \(\beta=H_2(\log_3 2)\) as in Plateau. Take any
\[
               0<\kappa<1/(\beta\ln(4/3)),\qquad
               l=\lfloor\kappa\ln N\rfloor,\qquad D=3^l .
\]
If one positive orbit escapes, there is a constant \(c>0\) such
that, for all but \(o(N)\) dates d in **any N successive positive
dates**, at least \(cD/\sqrt l\) residues b modulo D satisfy
\[
                    G_{d+l}(3^d b)\ge c\sqrt l .                  \tag{2}
\]
If no orbit escapes, then for every \(c>0\) the number satisfying
(2) is \(o(D/\sqrt l)\) as d and l tend to infinity independently.
In particular the question of escape is equivalent to the occurrence
of (2) on this scale.

There is a direct arithmetic source for (2) in a family of
**negative** paths that share both an endpoint and an odd count.
These families exist unconditionally, even for the cycle of 1.
The real weight of the paths distinguishes the two behaviors.
Consequently the unweighted count of these reflected paths cannot
on its own prove the missing upper bound.

The mesh and translation estimates used below are from
[Meshes](../symbolic/Symbolic63Meshes.md),
[Sections](../symbolic/Symbolic63Singular.md) and
[the real density theorem](../arithmetic/DENSITY.md).
Compare the growing precision argument in
[Residual, §2](../symbolic/Symbolic63Residual.md), which concerns
a shrinking real window and also detects additional cycles.

## 1. Extra digits of the translated tests

For \(a\ge0\) integral set \(J=\lfloor R\rfloor-a\) and
define a measure on \(b\bmod D\) by
\[
 M_{d,l,a}(b)=3^d\Pr\{J>0\text{ odd},
                      \ J-Z\equiv3^d b\pmod{3^{d+l}}\}.
\]
In particular \(D M_{d,l,0}(b)=G_{d+l}(3^d b)\).
Use the canonical sample \(Z_v\) from [Sections, §1](../symbolic/Symbolic63Singular.md)
at real v. Write \(\nu_x={\cal L}(x-Z_x)\) for each positive
odd integer x. Use \(S_d(x)\) for the total of the first d odd
gaps, \(\lambda_d(x)=2^{S_d(x)}/3^d\), and \((r)_*\) for
multiplication by r. Define
\[
          P_{d,l}=\sum_{x\ {\rm escaping\ odd}>0}
                f(x)\left((2^{-S_d(x)})_*\nu_x\right)^{[l]},
                                                                    \tag{3}
\]
where the superscript means reduction modulo D. For fixed a and l,
\[
                \|M_{d,l,a}-P_{d,l}\|_1\to0\quad(d\to\infty).
                                                                    \tag{4}
\]
In fact with l depending on N as above and
\(0\le\rho<1/\beta-\kappa\ln(4/3)\),
\[
 \sup_{h\ge0}\frac1N\sum_{d=h+1}^{h+N}
    \max_{0\le a\le N^\rho}\|M_{d,l,a}-P_{d,l}\|_1\to0 .          \tag{5}
\]

For the exact formula, integrate over \(a\le u<a+1\).
By the inverse-word calculation of
[Plateau, (6)](Pointwise63Plateau.md), the contribution of x
to the integrand is
\[
 f(x+\lambda_d(x)u)\,
     {\cal L}\left(2^{-S_d(x)}(x-Z_{x+\lambda_d(x)u})\bmod D\right).
                                                                    \tag{6}
\]
Indeed after peeling off the prescribed d gaps one has
\(J-Z=3^d2^{-S_d(x)}(x-Z')\) exactly.
The tail in x costs \(O(1/K)\) beyond K, uniformly in every
parameter. Each eventually cyclic x costs at most
\(1/\lambda_d(x)\to0\) after integration, uniformly in a and l.

For fixed l, each function
\(v\mapsto f(v)\Pr(Z_v\equiv z\bmod D)\) is continuous at
every positive integer x. To see this expand the first l gaps.
For \(l>0\) each summand has form
\(D^{-1} f((2^A v-B)/D)\) with \(A\ge l\) and B odd.
At x the argument is a nonzero rational with odd denominator,
so it is a continuity point. Fatou's lemma gives lower
semicontinuity of each residue sum at x. Their finite sum f is
continuous at x, proving continuity of all of them. Since
\(\lambda_d(x)\to0\) on escapes, this proves (4).

For (5), choose
\(\rho+\kappa\ln(4/3)<\eta<1/\beta\).
At a fixed escaping x, all but \(o(N)\) positive dates d satisfy
\(U^d x>N^\eta\), by [Plateau, (12)](Pointwise63Plateau.md).
Consequently \(0\le t=\lambda_d(x)u\ll_x N^{\rho-\eta}\)
throughout the required range on the remaining dates.
Expand the l gaps at x, retaining totals
\(A\le 2l+l^{3/4}\) and positive numerators
\(p=2^A x-B\). This loses \(o_x(1)\) of the weight at x
by [Sections, (9)–(10)](../symbolic/Symbolic63Singular.md).
Each positive p occurs at most once by forward determinism.

The summand changes from \(D^{-1}f(p/D)\) to
\(D^{-1} f(p/D+2^A t/D)\). The shift is at most
\(\exp(-c_0 l)\) for some \(c_0>0\) by the choice of \(\eta\).
For each fixed A, the sum of absolute differences is smaller
than every inverse power of l uniformly in this shift.
Indeed extend to the full positive mesh of spacing \(1/D\).
Replace both sets of mesh values by cell averages using
[Sections, (14)](../symbolic/Symbolic63Singular.md),
then apply [Octave, (6)](../arithmetic/OCTAVE.md) to the
integrated differences. There are only \(O(l)\) retained A.
The full mass at \(x+t\) tends uniformly to f(x), so all
omitted terms there have total mass \(o_x(1)\) by positivity.
The l gaps determine the ternary residue, giving the claimed
comparison of (6) with its summand in (3). Truncate to a fixed
finite set of x, apply these bounds, and finally remove the
truncation. The exceptional dates cost \(o(1)\) on averaging
by the uniform mass bound. This proves (5).

## 2. An unconditional signed family

On positive odd integers define
\(U_-(x)=\operatorname{oddpart}(3x-1)\), with gap
\(v_2(3x-1)\). Fix a positive odd integer y. For each
\(d\ge0\) and every sufficiently large l, at least
\(c_yD/\sqrt l\) distinct **even** b with \(0<b<2D\) have
the following property. For at least \(c_y\sqrt l\) distinct
integers s with
\[
                   |s-S_d(y)-2l|\le C_y\sqrt l,
\]
the integer \(x=\lfloor2^s b/D\rfloor\) is positive odd and
\[
         U_-^{d+l}(x)=3^d b-U^d y,\qquad
         \text{total of its first }d+l\text{ gaps}=s .             \tag{7}
\]
Here \(c_y>0\) and \(C_y<\infty\) are independent of d,l.

Use the positive odd numerators \(1\le p<D\) of the rational
mesh of denominator D. Update
\(p\mapsto\operatorname{oddpart}(p+3^{r-1})\) as the assigned
level r decreases from l to zero. Write \(Y_l(p)\) for the
final odd integer and \(A_l(p)\) for the total halving count.
By [Meshes, (3)](../symbolic/Symbolic63Meshes.md), at least
\(c'_y D\) of these p give \(Y_l(p)=y\), using the uniform
density on \([0,1]\) and the strict positivity of f(y).
Retain only
\[
                         |A_l(p)-2l|\le C_y\sqrt l .              \tag{8}
\]
For \(C_y\) large this retains at least half the preceding lower
bound by [Sections, (10)](../symbolic/Symbolic63Singular.md),
since the reference probabilities \(2f(p/D)/D\) are
\(\gg1/D\) on this interval.

For each retained p put
\[
       s=S_d(y)+A_l(p),\qquad b\equiv2^{-s}p\pmod D,
       \qquad b\in\{0,2,4,\dots,2D-2\}.
\]
The residue is nonzero. The number of distinct b is
\(O(D/\sqrt l)\) by the compressed range
[Sections, (8)](../symbolic/Symbolic63Singular.md), as the
factor \(2^{-S_d(y)}\) is common.
For a given b and s at most one p occurs since \(0<p<D\).
Thus each b occurs at most \(2C_y\sqrt l+1\) times by (8).
The two bounds and the total number retained force at least
\(c_yD/\sqrt l\) different b with at least \(c_y\sqrt l\)
different s, after decreasing \(c_y\).

For such a pair, \(x=(2^s b-p)/D=\lfloor2^s b/D\rfloor\)
is positive for large l by (8), and odd. Compare the two
shortcut starts
\[
                      p/D,\qquad -x=p/D-2^s b/D .
\]
Parity is defined modulo two for rationals of odd denominator.
They agree in parity through s steps, including the terminal
state since b is even. There are \(d+l\) odd departures before
that terminal, by construction of the mesh followed by the
trajectory from y. The first endpoint is \(U^d y\), the
second \(U^d y-3^d b\) by the affine slope.
Negative integers stay negative. Taking absolute values on
the second path gives (7), including the full final gap since
the endpoint is odd. [Lean](Pointwise63Reflected.lean) checks
the signed path comparison and integer prefix identity.

## 3. Which of these paths contribute?

For each retained p, let K be the offset of the combined
length-s word from \(p/D\) to \(J=U^d y\). We have
\[
                  2^s J-K=3^d p=3^d2^s b-3^{d+l}x .
\]
The contribution of this word of \(d+l\) gaps to
\(G_{d+l}(3^d b)\) is
\[
                    \int_0^1 f\left(\frac pD+
                                  \frac{2^s}{3^{d+l}}u\right)du .
                                                                    \tag{9}
\]
Indeed the last display is exactly the required congruence after
multiplication by \(2^s\). The normalized Jacobian is one as
in Plateau. The counted words at each b are distinct by their
different lengths s. Equivalently one may subtract \(3^d b\)
from J, giving a **negative** congruent target and source \(-x\).
The real seed argument then takes the same value in (9), namely
\(-x+(2^s/3^{d+l})(3^d b+u)\).

If y escapes and \(l=\lfloor\kappa\ln N\rfloor\) as above,
then outside \(o(N)\) dates, by the height estimate of §1,
\[
       \frac{2^s}{3^{d+l}}=\lambda_d(y)\frac{2^{A_l(p)}}D
                     \ll_y N^{-\eta}(4/3)^l 2^{C_y\sqrt l}=o(1),
\]
choosing \(\kappa\ln(4/3)<\eta<1/\beta\).
Hence (9) is bounded below by an absolute positive constant
using \(0<p/D<1\) and the lower bound on f. The count in §2
gives (2). If no orbit escapes, the average of
\(G_{d+l}(3^d b)\) over b is \(G_d(0)\to0\) by Plateau,
giving the converse estimate by Markov's inequality.

If y is eventually cyclic, \(\inf_d\lambda_d(y)>0\) by (8)
of Plateau. In that case (9) is bounded by
\(O_y((3/4)^l 2^{C_y\sqrt l})\), even uniformly in d, since f has
integral one. Thus the very same number of signed coincidences
is possible when their weighted contribution tends to zero.

### Verification boundary

[Pointwise63Reflected.lean](Pointwise63Reflected.lean) imports
[Pointwise63Window.lean](Pointwise63Window.lean). It checks the
reflected two-clock identity with denominators cleared, including
the power-of-three specialization and floor calculation. The
angular limits, counting estimates and probability arguments
are written mathematics.
