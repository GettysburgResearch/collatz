# First meeting with the orbit of any smaller positive integer

**Proposed written theorem.** This addresses the two questions
at the end of §3 of [Weaver, rStation paper 178 v1](https://rstation.ai/problems/collatz/papers/178):
the leading factor of the limiting survival probabilities and
the lower order of **individual** late clock atoms. It also
gives a simultaneous ordinary count beyond a full bit length.
The factor in this problem has jumps, unlike the continuous
factor for [a fixed floor](../avoidance/PHASE.md).

Use positive integers and the shortcut \(T(x)=(3^e x+e)/2\),
\(e=x\bmod2\). Put
\[
 H(x)=\inf\{i\ge0:T^i x=T^j w
                     \text{ for some }1\le w<x,\ j\ge0\}.
\]
In particular the original clock and the visitor clock may
differ. Use \(+\infty\) for an empty infimum. Write
\[
 \alpha=\log_3 2,\quad z_*=\alpha/(1-\alpha),\quad
 \rho=2^{H_2(\alpha)-1},\qquad F(n)=\rho^n(n+1)^{-3/2}.
\]
Here \(H_2\) is binary entropy in bits. Let \(d_n\) be the natural
density of \(H>n\), whose existence at every fixed n is
[Weaver 178, Theorem 1](https://rstation.ai/problems/collatz/papers/178).

## 1. Results

For some absolute \(c>0\), as \(n\to\infty\), uniformly for
\(n\le(1+c)\log_2 X\),
\[
 \boxed{\begin{aligned}
 \frac{\#\{1\le x\le X:H(x)>n\}}{X F(n)}
     &=\mathcal R(\alpha n)+o(1),\\
 \frac{\#\{1\le x\le X:H(x)=n+1\}}{X F(n)}
     &=\mathcal R(\alpha n)-\rho\mathcal R(\alpha(n+1))+o(1).
 \end{aligned}}                                                  \tag{1}
\]
The two leading expressions are bounded above and **bounded away
from zero** along these phases. This proves
\[
 \begin{split}
     d_n/F(n)&=\mathcal R(\alpha n)+o(1),\\
     d_n-d_{n+1}&\asymp F(n).
 \end{split}                                                     \tag{2}
\]
In particular the count of survivors is \(X d_n(1+o(1))\) also
through the proportional delay, and the analogous relative
comparison holds for the individual atoms. These asymptotics
are for growing n. No assertion about a missing finite clock is
needed.

To specify \(\mathcal R\), take \(c_+\in(0,1]\) from
[TIES](TIES.md), and on the reverse measure \(\mu_-\) put
\(B(f)=D(z(f))\) as in [TERMINAL](TERMINAL.md). Set
\(c_\sigma=(2\pi\alpha(1-\alpha))^{-1/2}\). The formula is
\[
 \boxed{\displaystyle
       \mathcal R(s)=c_\sigma c_+
             \sum_{d\in\mathbb Z-s} z_*^{-d}\,\mu_-\{B<3^d\}.}   \tag{3}
\]
The strict inequality and evaluation at the **actual phase**
are part of the formula. The function has period one, is
right-continuous, and has left limits. It has jumps exactly at the countable dense set
\(\{\alpha l\bmod1:l\in\mathbb Z_{\ge0}\}\). Hence \(d_n/F(n)\) does not converge to a constant.

Here is the convergence justification. Every actual reverse
prefix is legal, so \(B\ge\sup_i3^{S_i(f)}\ge1\). Thus
\(\mu_-\{B\le3^d\}\ll(1+d)^2\) for \(d\ge0\) by
[BOUNDARY](../avoidance/BOUNDARY.md), and terms with negative d
vanish. This proves uniform tail summability on compact phase
intervals. Each term with \(d=j-s\) is right-continuous and
has a left limit given by replacing the strict inequality by
a weak one. All jumps have the same sign. At \(s=0\) the term
\(j=0\) has positive mass in its left limit by TERMINAL (1).
More generally, every possible jump must have
\(s=\alpha l\bmod1\) for a nonnegative maximizing length l,
by TERMINAL §3 and (3). At **each** such phase the atom of gain
\((3/2)^l\) from TERMINAL (5) gives a strictly negative jump.
Since \(\alpha\) is irrational, the sampled phases approach zero
from both sides. This proves the claimed oscillation once (1)
is established.

## 2. Reduction to two finite tests

We first count on the shell \(M<x\le2M\) with integer M,
normalizing by \(Q(n)=M F(n)\). Take \(n\to\infty\),
\(n\le(1+c)\log_2 M\), leaving slack in c for any fixed added
horizon. Use [WHOLE](../proportional/WHOLE.md), its transfer (2)
and its version of the [LOCAL](../avoidance/LOCAL.md) lemma.
All these upper estimates and local comparisons apply also
when n is **less** than the bit length. Indeed the proof of
WHOLE (1) counts complete periods exactly, requiring only a
lower bound on \(M/2^n\), and the correction estimates require
\(n=O(\log M)\). The same holds for all fixed date shifts and
for every compact fixed interval of source ratios. In (2)
of WHOLE we may impose either prescribed parity of \(T^n x\),
multiplying its main term by \(1/2\), by SOURCE (2) with
one extra bit. The new modulus merely doubles, leaving slack
for that comparison. Omitting this condition counts both parities.

Write \(X_i=T^i x,\ y=X_n,\ r=Q_n(x),\ d_n'=r-\alpha n\).
Survival implies \(X_i\ge x\) through n. By the correction
estimate of [SOURCE §4](../proportional/SOURCE.md) this forces
\(S_i>0\) for \(1\le i\le n\), since M grows exponentially
in n. In particular \(d_n'>0\). We can discard \(d_n'>D_0\)
at normalized cost \(O((1+D_0)z_*^{-D_0})\) by WHOLE (4).
For now take one r with \(0<d_n'\le D_0\), on the larger ensemble
\[
              {\cal W}_n=\{Q_n=r,\ \min_{i\le n}S_i>-U\}
\]
for a fixed \(U>0\). Below we can take U generic on any chosen
converging sequence of terminal heights, as in BOUNDARY.

At depth L use the finite initial test \(\mathcal I_L\) of TIES
with actual trit x, and the finite terminal test
\[
                        D_L(y)<3^{d_n'},                         \tag{4}
\]
where \(D_L\) uses all inverse words through length L. We claim
the normalized count of the symmetric difference between
survival and these two tests on \(\mathcal W_n\) has upper
limit tending to zero as L increases, uniformly for bounded
terminal heights. Both tests have bounded trit precision for
fixed L.

First, a failed initial test gives a smaller actual ancestor
for all sufficiently large M, by the affine formula at that
fixed length. In case of equal multipliers the sign of the
intercept difference decides **exactly**, as in TIES.
For a terminal inverse of length \(j\le L\) with multiplier
\(C_v\), equality \(C_v=3^{d_n'}\) is impossible when \(n>L\).
If the inverse has gain greater, it again gives a smaller
positive integer. In detail its source is
\[
                  (3^{d_n'}/C_v)(x+V_{\rm act})-V_v,\qquad
                  0\le V_{\rm act}\le n3^U/3.
\]
A nonzero log ratio here is bounded away from zero by an inverse
power of n, using the two-log estimate cited in SOURCE §4.
Indeed the log ratio up to sign is
\((n-j)\log2-(r-Q(v))\log3\), with both coefficients positive
for large n. The usual absolute-value two-log lower bound applies
to both signs. Thus the multiplicative gap times x dominates the
\(O_{U,L}(n)\) error, even along phases approaching a jump.

Conversely, if \(H(x)\le n\) then y lies on an orbit from
some \(w<x\), by forward invariance. If \(y<x\), the empty
terminal test detects this, since \(y\ge3^{d_n'} x\).
Otherwise choose the **last** \(w<x\) on such a path to y.
It is odd, \(w\ge (2x-1)/3\), and every later state through y
is at least x. Write j for the remaining length. If
\(j\le n+R\) for fixed R, this is a bounded witness in the
sense of LOCAL (1), with bounds independent of R for all
sufficiently large n. Indeed the multiplicative correction
is \(1+O((n+R)/M)\) on this path, and \(y\asymp M\).

We need the following precise feature of LOCAL. Except for
arbitrarily small upper limiting mass as L grows, every such
witness either has length at most L, or **itself joins** the
actual word at two dates at most L and follows the same suffix
thereafter. For the latter assertion use the proof of LOCAL §3:
after removing the initial date difference of at most K it proves
identity of the two aligned charts by a fixed further date, for
every remaining witness outside its exceptional events. The
middle and far length ranges were discarded altogether. Thus
the substitution uses the same w, including when the score
is one. Using only existence of a representation of the same
score would lose the tie test. The exceptional bound is uniform
over fixed R in the order of limits of LOCAL.

For a short terminal witness, the log separation above shows
that being smaller forces failure of (4). For the joining witness,
the two initial affine words leading to their first shared state
within the indicated dates give (1) of TIES, since their lengths
are bounded and w is smaller. This proves detection through
\(n+R\), subject to the stated exceptional mass.

## 3. No upper cutoff on the visitor

For the paths still passing the tests we may require
\(X_i\ge x\) through n with the same type of error. If a state
is smaller, its suffix to y gives a path of length at most n
from a smaller start, and taking its last smaller state gives
the preceding argument with \(R=0\). We may also impose
\(V_{\rm act}\le C\) for a large fixed C at arbitrarily small
cost by LOCAL §1. Then y has \(O_C(1)\) possible starts for
the given r. Discard the paths failing to reach \([1,M]\) in
the next J steps after y. Since these paths stayed above M
through n, the loss in normalized mass is \(O(\rho^J)\) by
WHOLE (3) at horizon \(n+J\).

For a last exit of length \(j>n+R\), the odd w lies below
\(2M\), and its successor lies in \((M,4M]\) with at least
\(n+R\) subsequent dates above M. By WHOLE (3) and injectivity
of the odd update this gives \(O(Q(n+R))\) such w. Although the
threshold x varies, each w serves at most J distinct retained
endpoints. From the earliest one the trajectory hits \([1,M]\)
within J steps, whereas every date after w up to any retained
endpoint must still exceed M. The normalized cost is therefore
\(O_C(J\rho^R)\). Choose C, then J, then R large, and finally L.
This proves the claim about the two finite tests, also for
any further restriction on y.

## 4. Passage to the limit with one-sided conventions

Take a subsequence on which the phase representatives
\(\alpha n\bmod1\) tend to \(s\in[0,1]\) from one side, and
each fixed relevant \(d_n'\) tends to d. The count cutoff
\(D_0\) may be chosen off the limiting endpoint lattice.
No fixed value of the phase repeats. In particular \(d_n'\)
approaches d strictly from one side. For each fixed L the
finite test (4) eventually uses \(D_L<3^d\) if \(d_n'<d\),
and \(D_L\le3^d\) if \(d_n'>d\).

Apply BOUNDARY (3) using the comparison in §2, taking a
generic U and the source ratio interval \((1,2]\). After
division by \(Q(n)\) the limiting measure for one such terminal
height is \(c_\sigma z_*^{-d}\) times the product
\(\mu_+\times m_3\times\mu_-\) with the two lower barriers of
BOUNDARY. The initial test is on the first two coordinates,
the terminal test on the last. Pass to the decreasing limits
as L grows, using §§2–3. By TERMINAL §3, B is attained almost
everywhere, so the strict terminal tests decrease to \(B<3^d\)
even at an atom, and the weak tests give \(B\le3^d\).
The barriers may now be removed, since \(\mathcal I\) forces
nonnegative forward sums and \(B\le3^d\) forces the reverse
heights at least \(-d\). This gives \(c_+\) times the appropriate
one-sided terminal mass. A term at \(d=0\) is included exactly
on approach by positive \(d_n'\), as required by (3).

Let \(D_0\) grow, using the two uniform tail estimates. The
limit is exactly the corresponding one-sided limit of (3)
along the sampled phases. The subsequence argument proves the
shell formula with \(\mathcal R(\alpha n)\) itself, uniformly.
It also applies with one prescribed terminal parity or a fixed
terminal trit condition.

## 5. A meeting on the very next date

Take \(r=\lceil\alpha n\rceil\), so \(0<d_n'<1\). Prescribe
\(y\) even and \(y\equiv1\bmod3\). Along every subsequence
in §4, **all** terminal words in TERMINAL (1) contribute,
including when \(d_n'\) approaches zero from above. Therefore
the lower limit of the normalized count of these survivors
on the shell is at least
\[
       \tfrac12 c_\sigma c_+ z_*^{-1}
                     \,\mu_-\{B=1,\ z(f)=1\bmod3\}>0 .           \tag{5}
\]
For each of them \(y<3x\) for large n, by the two-log gap
for \(1-d_n'\) and the same \(O_U(n)\) additive bound. The
positive odd integer \((y-1)/3\) is smaller than x and goes
in one step to \(y/2=Ty\). Thus **every one** of these starts
has \(H(x)=n+1\). This argument works also on dates where
strict multiplier descent on the next step is impossible.

## 6. From shells to the full sample

Reduce c to leave slack for the shell proof at \(n+1\).
For \(n\le(1+c)\log_2 X\) discard the initial interval through
\(2^{n/(1+c')+2}\) with \(c'>c\) still inside the shell range,
using the following bound. In any shell of scale M below this
cut, a survivor also survives to
\(\min(n,\lfloor(1+c')\log_2 M\rfloor)\). The shell upper
estimate at this earlier time therefore gives a total through
the cut of
\[
                    O(1+2^{n/(1+c')}F(n)).
\]
Indeed the dyadic shell bounds below the cut form a convergent
geometric tail after normalization, since
\(1+(1+c')\log_2\rho>0\); the polynomial factor in the
earlier time is harmless, by splitting halfway. The displayed
quantity is \(o(XF(n))\) by strict slack. Round the successive
halves of X down to integers, with \(O(\log X)\) total endpoint
error, also \(o(XF(n))\). On the remaining shells sum the
uniform formula of §4, whose leading factor is the same on
every shell. This proves the first part of (1). Subtract it
at two successive dates for the second part and apply (5)
on a top shell for the uniform positive lower bound.

Finally one can take X arbitrarily large at each n. The
fixed-n densities therefore give (2). The result does not
eliminate a set of zero density whose members never meet a
smaller orbit.

### Finite formal coverage

[Meeting.lean](Meeting.lean) proves the affine formula, the
source bound and distinctness at fixed grade in TERMINAL (4),
the exact direction of the offset comparison, the endpoint
criterion with **unbounded** visitor date, and the one-step
meeting from the stated arithmetic hypotheses on y. It does
not check the distribution of those hypotheses.
