# Fine-scale carriers for the exact continuous mark of ordinary sources

Fix a positive odd ternary unit \(a\), and let \(P_a\) include the
positive integers whose odd trajectory reaches \(a\). For \(n\in P_a\)
let \(A(n,a)\) be its forward homogeneous slope to its first raw
shortcut visit to \(a\). This includes initial halvings and satisfies
\(a=A(n,a)n+R\). For \(0\le u<1\) define the continuous intercept
\[
                         R^*(n,u)=a-A(n,a)(n+u).
\]
On escape \(R^*(n,u)=a-\xi(a)Z(n+u)\), where
\(Z(n+u)=(n+u)/\xi(n)\), exactly.

**Finite-scale theorem.** For every \(\eta>0\) and every sufficiently
large \(X\), there is a Borel set \(V_{a,X,\eta}\subset\mathbb R\) with
\[
 |V_{a,X,\eta}|\ll_{a,\eta}(\log X)^{-1/2}
\]
such that, outside an exceptional set of at most \(\eta X\) integers
\(n\in[X,2X)\), **every** \(n\) in that octave reaching \(a\) satisfies
\(R^*(n,u)\in V_{a,X,\eta}\) for every \(0\le u<1\). The exceptional
count is normalized by the whole octave. No bound on the total clock
from \(n\) to \(a\) is required. In particular, on a fixed escaping
component with \(a\) specified, a positive proportion of the initial
continuous source has its exact \(Z\) in a set of that same order of
Lebesgue length, upon taking \(\eta\) below the positive predecessor
density.

## Ordinary forward prefix

Write \(T^r(n)=A_r n+B_r\), with \(A_r=3^{q_r}2^{-r}\) and \(q_r\)
the number of odd inputs in the first \(r\) shortcuts. Choose
\(K=\lfloor\frac14\log_2 X\rfloor\). Every state through \(K\)
is between \(X2^{-K}\) and \(X^2\), after increasing the lower cutoff
for \(X\): the affine one-step upper bound is \(T(y)+1\le(3/2)(y+1)\).
In particular no visit to the specified \(a\) occurs yet.

Under independent fair parity bits, for fixed \(0<\alpha<1\),
\[
 \mathbb E A_r^\alpha=
  [\tfrac12((1/2)^\alpha+(3/2)^\alpha)]^r\le1,\qquad
                    \sup_r\mathbb E B_r^\alpha<\infty .
\]
Indeed the bracket is strictly below one by concavity, and the affine
update \(B_{r+1}=3^\epsilon B_r/2+\epsilon/2\) adds a bounded
fractional moment to the geometrically contracting previous moment.
For an ordinary uniform source in \([X,2X)\), the joint parity
\(K\)-word differs from the fair law by \(O(2^K/X)\) in total
variation, by exact dyadic coding.

Consequently, with at most \(\eta X\) exceptions, at least \(K/4\)
dates \(0\le r<K\) have \(v_r=T^r n\) odd and \(A_r,B_r\le H_\eta\)
for an \(X\)-independent constant \(H_\eta\). The binomial count is
at least \(K/3\) except with exponentially small probability, and by
the moment bound the expected number of dates failing the two bounds
is at most \(C K H_\eta^{-\alpha}\); use Markov's inequality. At the
retained odd dates the \(q_r\)'s are pairwise different.

For each such date take the remaining first-hit word \(w\) from the
current odd \(v_r\) to \(a\), written in the outward inverse order.
Write \(k\) for its odd depth and \(A_w,R_w\) for its gain and real
intercept. The remaining \(k\)'s are distinct as \(r\) varies, since
\(k+q_r\) equals the fixed total odd count to the hit. The affine
identity gives simultaneously for all \(0\le u<1\)
\[
       R^*(n,u)=R_w+A_w(B_r-A_r u)
               \in[R_w-H_\eta A_w,\ R_w+H_\eta A_w].               \tag{1}
\]

## One physical cutoff over all remaining depths

Let \(U_{k,Q}^{H,\pm}\) denote the union of the symmetric intervals in
(1) over all legal depth-\(k\) words at \(a\) with physical source at
most \(Q\). The empty word can be excluded since \(v_r>a\).
Weaver 175/v1, §2, proves the corresponding one-sided estimate (4).
The identical representative argument gives
\[
                \sum_{k\ge1}|U_{k,Q}^{H,\pm}|
                            \ll_a H\sqrt{\log(2Q)},\qquad H\ge1.      \tag{2}
\]
Here are the changed endpoints. If \(v\) and \(v+1\) counted-fuse
within the deadline, take \(p=v_2(v+1)\ge1\) and replace the word by
the equal-depth word from \((v+1)/2^p\), as in that source. Its
intercept is \(R_w-A_w\) and its gain \(2^pA_w\).
Its new lower endpoint \(R_w-(1+2^pH)A_w\) is at most the old one,
and its upper endpoint \(R_w+(2^pH-1)A_w\) is at least the old upper
endpoint. The physical cap is preserved and the new total is strictly
smaller. Thus a least-total representative at each point has the
same necessary merger failure used in the source. All subsequent
reciprocal and shallow-word bounds are unchanged, with interval
length \(2H A_w\) in place of \(H A_w\).
[Weaver 175/v1, §2, equations (4) and (A)](https://rstation.ai/problems/collatz/papers/175).

Define \(V_{a,X,\eta}\) to be the points belonging to at least \(K/4\)
of the unions \(U_{k,X^2}^{H_\eta,\pm}\). By (2) and integration of
indicators, \(|V_{a,X,\eta}|\ll_{a,\eta}(\log X)^{-1/2}\). Equation
(1) proves the capture statement. Unlike a limiting null-carrier
assertion, this estimate concerns the exact continuous marks at each
finite physical source octave.

## Fixed carrier width and a stretched-exponential exception

The enlargement constant can in fact be one absolute \(H\), with an
exceptional count \(O(X\exp[-c(\log X)^{1/3}])\) in place of \(\eta X\).
In the fair \(K\)-bit word let \(k=\lceil K^{1/3}\rceil\) and for
\(r\ge k\) let \(\widehat B_r\) be the intercept obtained by starting
from zero at time \(r-k\). Its fractional moment is bounded by the
same absolute constant as that of \(B_r\). The discarded difference
is the product of \(B_{r-k}\) and the multiplier of the last \(k\)
independent bits, so
\(\mathbb E|B_r-\widehat B_r|^\alpha\le C\rho^k\), with \(\rho<1\)
the bracket in the moment calculation. Likewise
\(\mathbb P(A_r>1)\le\rho^r\). A union bound gives
\(B_r\le1+\widehat B_r,\ A_r\le1\) at all these dates outside
\(O(K\rho^k)\).

Choose absolute \(H\) so that the mean number of dates with
\(\widehat B_r>H-1\) is at most \(K/48\). Changing one fair bit alters
at most \(k\) window indicators. Bounded differences therefore bounds
the probability of at least \(K/20\) such dates by
\(\exp(-cK/k^2)\). The number of odd departures before \(K\) exceeds
\(K/3\) except with probability \(O(e^{-cK})\). Discarding the
first \(k\) dates and the excluded windows leaves at least \(K/4\)
usable dates for large \(K\). The dyadic coding error \(O(2^K/X)\)
is smaller than the claimed exception. Thus the same threshold
definition of \(V\), with fixed \(H\), gives a source-independent
\(O_a((\log X)^{-1/2})\) volume bound simultaneously with the stated
small failure probability. Taking the cap \(Q=e^{4L}\) and the
multiplicity threshold a small fixed multiple of \(L\) gives one
common carrier for all octaves with \(L\le\log X\le2L\).

## A lower ball bound at every unit mark

PR 193 already gives a one-sided canonical cylinder estimate on scales at most the reciprocal of the unit height. The following proof concerns each finite-source natural first-hit limit, and also covers larger radii at a high unit vertex by crossing several edges. [PR 193, equations (2), (4) and (6)](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md).

Let \(\mu_a\) be any subsequential natural first-hit measure for
\(f_a=1-R/a\) in the [closed ordinary fibre theorem](ORDINARY_REAL_FIBRE_SUPPORT.md).
For absolute \(c,C>0\), every point \(s\) of the closure of the
unit-source \(f_a\)-values and every \(0<r<c/a\) satisfy
\[
                       \mu_a([s-Cr,s+Cr])\ge c r.                    \tag{3}
\]
First let \(b\) be an ordinary unit in \(P_a\) with \(b\le1/r\).
A nonperiodic unit parent \(z\) of \(b\) can be chosen in
\([2/r,C_0/r]\): allowed positive exponents advance through residue
classes modulo six, giving unit odd parents with bounded successive
ratio, and one possible periodic candidate can be skipped. The
bounded-intercept carrier \(G_z\) has lower ordinary density
\(\gg1/z\gg r\); all its marks are between \(f_a(b)-Cr\) and
\(f_a(b)\), by the same first-hit and product argument as in
the closed fibre proof. This includes \(b=a\).

Take a unit source \(x\) of mark \(s\). If \(1-s\le r\), apply the
preceding assertion to \(a\). Otherwise follow its odd path until
the mark reaches at least \(s+r\). If every traversed edge has length
at most \(r\), they lie inside \([s,s+2r]\) and their combined length
is at least \(r\). Each closed edge interval has \(\mu_a\)-mass at
least a fixed multiple of its length by (2) of the closed fibre
theorem. Its minimum-cell proof also gives atomlessness of \(\mu_a\),
so adjacent endpoint overlaps are harmless. If some traversed edge
has length above \(r\), its departure \(b\) is a unit with
\(b<1/(3r)\), since its length is at most \(1/(3b)\).
Its mark lies between \(s\) and \(s+r\), and the direct parent
argument gives the required mass. Passing to limits of unit sources
with a larger absolute radius proves (3) on the closed set.

For example, for any subset \(A\) of these unit-support points, a
maximal separated \(r\)-net and (3) imply
\(|A_r|\ll\mu_a(A_{C'r})\) at the same small scales. This relates a
local neighborhood volume to ordinary mass without counting every
integer cell. It gives no prescribed decay rate for the neighborhood
volume of the entire support.
