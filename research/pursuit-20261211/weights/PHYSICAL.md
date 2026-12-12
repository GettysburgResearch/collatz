# Fixed positive gaps at the integer lattice

**PROPOSED written theorems.** Use the stationary joint real and
ternary law \(R,Z\) of the two fair maps \(x/2,(3x+1)/2\).
Let f be the specified real density. For \(d\ge1\) put
\[
 \rho_d=3^d\,\mathbb E
   \sum_{\substack{y>0\ {\rm odd}\\ y\equiv Z\pmod{3^d}}}
                     \delta_{y-R}.
\]
The convention here gives a positive gap when R lies **below** y.
Windows stay fixed while d tends to infinity.

* If there are finitely many positive cycles, \(\rho_d\) converges
  vaguely on the whole real line. The limit is
  \(E\,dt+\sigma\), where
  \(E=\sum_{p>0\ {\rm odd},\ p\ {\rm escaping}} f(p)\)
  and \(\sigma\) is singular and carried by the positive half-line.
  Formula (7) gives the whole limit.
* If there are infinitely many positive cycles, the mass of **every**
  nonempty open interval in \((0,\infty)\) tends to infinity.
  In particular, boundedness along any subsequence on even one
  bounded positive interval of nonzero length forces finiteness.
* Put \(L=\ln(4/3),\ b=(3/4)^{3000}\). Take the part on \((0,b)\)
  and project by \(t\mapsto\ln t\bmod L\).
  Under universal arrival at 1 the limit has compact null support.
  Any exception gives positive lower limiting mass on **every**
  open arc. This includes the possibility of just one other cycle.
* Section 5 gives one **nonnegative rational statistic** using
  binary words of length \(128d\). It has a limit in \([0,\infty]\).
  The limit is zero exactly for universal arrival at 1 and is
  infinite exactly for infinitely many positive cycles.

The missing step is an upper estimate at a gap in the support
associated to 1. Nothing here excludes positive escape or a
second positive cycle.

## 1. Inputs and conventions

Let T be the shortcut map, U the next-odd map. Put
\[
 a(p)=v_2(3p+1),\qquad Up=(3p+1)/2^{a(p)}
\]
for positive odd p. For d odd departures starting at p write
\[
 A_d(p)=\sum_{i<d}a(U^ip),\qquad
 M_d(p)=3^d2^{-A_d(p)},\qquad v_d(p)=pM_d(p).
\]
The exact product formula is
\[
 v_d(p)=U^d p\prod_{i<d}\frac{3U^i p}{3U^i p+1}.                 \tag{1}
\]
Use the following inputs from
[PR 229](https://github.com/GettysburgResearch/collatz/tree/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211)
and the external results used there.

* [Density](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md)
  gives \(f(t)\ll(1+t)^{-2}\) for positive t, with f continuous
  and strictly positive at every positive integer. Extend f by
  zero on the nonpositive half-line.
* [Occupation](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/OCCUPATION.md)
  and [Annulus (3)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/ANNULUS.md)
  give a lower bound \(\exp(-2204/3)>b\) for the product on any
  simple path of departures. The contribution to the reciprocal
  sum from states above m is \(O(m^{-\epsilon})\) for some
  \(\epsilon>0\) by [Tubes (4)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/TUBES.md).
* Use the same Tubes estimate (1) for the compact null set of
  normalized corrections to first visits at each odd target.
  We give a short route to weak convergence of the arrival
  measures using [Transfer](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Transfer.md)
  and [One bit (5)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/ONEBIT.md).
* For the assertion about infinitely many cycles use
  [Weaver, Paper 12, Theorem 14](https://rstation.ai/problems/collatz/papers/12)
  with its stated inputs.

[Plateau (6)–(10)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/pointwise/Pointwise63Plateau.md)
already gives the limit on negative gaps.
[Sides §§1–3](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/SIDES.md)
and Annulus give the periodic arrival measures, as well as profiles
in windows of **positive** exponential shrinkage rate. Here we
include the rate zero on the side below the integers, give the
alternative first-visit argument and use the gaps left by the
whole first-visit support of 1.

## 2. Separation into a diffuse term and exact centers

The inverse calculation in
[Diagonal §2](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md)
gives the density on the whole line
\[
             \rho_d(t)=\sum_{p>0\ {\rm odd}}
                              f(p-t/M_d(p)).                      \tag{2}
\]
Indeed, peeling d outer geometric gaps of total s, the affine
map on both coordinates is \((3^d x+B)/2^s\) with probability
\(2^{-s}\) for the specified gaps. At each positive odd y
satisfying the terminal trit test, the inverse is an ordinary
positive odd p. The gaps are exactly its first d odd steps,
in reverse order. Conversely every p occurs once. The factor
\(3^d\) in the measure and the Jacobian cancel the probability.

For a compactly supported Lipschitz function \(\phi\) on
\(\mathbb R\), let \(W(t)=t\phi(t)\). We have
\[
 \boxed{\quad
 \rho_d(\phi)= E\int\phi(t)\,dt+
        \sum_{p>0\ {\rm odd}} \frac{W(v_d(p))}{p}+o_\phi(1).
 \quad}                                                          \tag{3}
\]
This includes tests meeting zero. Take support in \([-B,B]\),
\(B>0\), and write \(v=v_d(p), M=M_d(p)\). If \(v>2B\), then
\(W(v)=0\) and the integral of the p term against \(\phi\) is
\(O_\phi(p^{-2})\). Otherwise the difference from \(W(v)/p\) is
\[
 M\int_0^\infty \big(\phi(v-Mz)-\phi(v)\big) f(z)\,dz
                       \ll_\phi \frac{\ln(2p)}{p^2},
\]
by \(M\le2B/p\), splitting at \(z=p\). For fixed p in an
escaping component, (1) gives \(M\to\infty\). Thus the difference
tends to \(f(p)\int\phi\) by continuity. For fixed p eventually
periodic, \(M\to0\) by (1) and both terms tend to zero.
Summable domination proves (3).

## 3. A short convergence argument for first arrivals

Fix an odd positive y. On a positive input u reaching y let
\(\tau(u)\) count odd departures to the first visit, and let
\(h(u)\) count all shortcut steps to that visit. Define
\[
 r(u)=u3^{\tau(u)}2^{-h(u)}/y,\qquad
 F_{j,y}=\sum_{\substack{p>0\ {\rm odd}\\\tau(p)=j}}
                       \frac{\delta_{r(p)}}p .
\]
Only inputs reaching y are included. The two labels
\(\tau,r\) are unchanged by initial halvings. By (1) we have
\(b\le r\le1\). Each measure is finite, since
\(1/p=M_j(p)/(yr(p))\) and summing the multipliers over all
lists of j positive gaps gives \(3^j\).

**Claim.** Uniformly in y, using functions on \([0,1]\),
\[
  \sum_{j\ge1}\sup_{\|\psi\|_\infty+\operatorname{Lip}(\psi)\le1}
                 |F_{j,y}(\psi)-F_{j-1,y}(\psi)|\ll 1 .
                                                                    \tag{4}
\]
Consequently the measures converge weakly to a finite measure
\(\eta_y\) with compact null support in \([b,1]\).
If y belongs to a cycle C, then
\[
                        \eta_y(1)=\tfrac L2 h_C,                   \tag{5}
\]
where \(h_C\) is the logarithmic density of its basin and 1 as
a test denotes the constant function.

To prove this put
\[
 e(u)=\mathbf1_{u\equiv2\ (3)}\frac3{2u-1}-\frac1{2u}.
\]
An odd predecessor \(p=(2u-1)/3\) has correction
\((1-1/(2u))r(u)\) on appending the path to y. Omit the edge
from p equal to y if that path would complete a lap. Also
\(\sum_{\tau(u)=j-1}\psi(r(u))/(2u)=F_{j-1,y}(\psi)\)
by grouping all the initial halvings. Hence
\[
 F_{j,y}(\psi)-F_{j-1,y}(\psi)
 =\sum_{\tau(u)=j-1} e(u)\psi(r(u))+R_j,
 \qquad \sum_j|R_j|<\infty .                                      \tag{6}
\]
Changing the correction costs at most
\(O(\operatorname{Lip}(\psi))\sum_{u\ge1}u^{-2}\) over all j.
The omitted edge occurs just once for a periodic target, and
never otherwise.

On \([2^m,2^{m+1})\) the sum of the absolute values of the
main terms on the right of (6), first summed in u within this
octave and then in j, is \(O_A(m^{-A})\) for every A,
even taking a different test of norm at most one at each j.
In fact, choose these tests and give each j any sign. Use
\(t=\lfloor m/4\rfloor\). At most \(2^t\) inputs could have
visited y strictly before t, since for each length \(i<t\)
and each parity word there is at most one input landing at
y at that date. Even a bounded error there costs
\(O(2^{t-m})\) in the sum. For the other inputs the exact odd count and landing at t determine whether
the path ever visits y and its first-visit odd count. They also
determine \(r(u)\) up to \(O(2^{t-m})\) by dropping the first t
correction factors in (1), since the state at \(i<t\) is at
least \(2^{m-i}\). Now replace e by
\((3\mathbf1_{u\equiv2\ (3)}-1)/(2u)\), with summable
\(O(u^{-2})\) error. On each block of \(2^{\lfloor m/2\rfloor}\)
consecutive inputs freeze the denominator at its left end.
Transfer with depth one makes the signed test of the exact
pair independent of the residue to error \(O_A(m^{-A})\)
in the block mean. The cost from freezing is exponentially
small after summing the blocks. This proves the estimate,
including uniformity in the signs and tests. The estimate
on the errors in (6) is also uniform with these choices.
Summing over octaves proves (4). For a periodic target all u in its basin are included.
With \(\psi=1\), the omitted edge costs \(1/y\) and cancels
the initial \(F_{0,y}(1)=1/y\). One bit (5) for the sum of e
on the basin gives (5). The interchange of the octave and
j sums follows from the same estimate.

Bounded total mass and Lipschitz approximation give weak
convergence. The support assertion follows from Tubes after
the reflection \(r\mapsto1-r\). The argument uses no rate of
convergence of the depths of first visits.

## 4. The full limit and the number of cycles

For a cycle C write \(q_C\) for its odd period, \(a_C\) for
the elapsed shortcut time in that period, and set
\[
             l_C=a_C\ln2-q_C\ln3
                =\sum_{y\in C}\ln(1+1/(3y))>0.
\]
The cycle elements in sums over C are the odd elements.
For a test as in (3), if there are only finitely many positive
cycles the limit is
\[
 \boxed{\begin{split}
 \lim_{d\to\infty}\rho_d(\phi)
  ={}& E\int\phi+
   \sum_{y>0\ {\rm odd}}\int W(yr)\,d\eta_y(r)\\
  &+\sum_C\sum_{y\in C}\sum_{k\ge1}
              \int W(yr e^{-kl_C})\,d\eta_y(r).
 \end{split}}                                                    \tag{7}
\]
Indeed group the exact centers in (3) by \(y=U^d p\).
First visits at time d give the second term, with
\(F_{d,y}\) in place of \(\eta_y\). Only \(y\le B/b\) can occur.
A repeated visit adds exactly k laps after a first visit,
so the corresponding term uses \(F_{d-kq_C,y}\), interpreted
as zero for a negative subscript. The tail in k is bounded
geometrically for each fixed y by bounded mass and the factor
\(yr e^{-kl_C}\) in W. This gives (7), including a bound on
the mass on each compact interval by taking Lipschitz
majorants. Approximation now allows all continuous compactly
supported tests. The second and third terms are singular
by the countable collection of compact null supports.
There is no atom at zero.

For infinitely many cycles take a nonnegative Lipschitz test
strictly positive on some \([a,A]\subset(0,\infty)\), with
\(a<A\). We can retain any finite set of cycles in (7) for a
lower bound on the lower limit. Along distinct cycles
\(m_C=\min C\to\infty\), and \(l_C\to0\) by the reciprocal
tail for a simple lap. For all sufficiently large such cycles
and all \(r\in[b,1]\), there are
\(\gg_{a,A}1/l_C\) integers \(k\ge1\) with
\(yr e^{-kl_C}\in[a,A]\), for every \(y\in C\). Thus a single
such cycle contributes
\[
             \gg_\phi h_C q_C/l_C\gg_\phi h_C m_C\gg_\phi 1 .
\]
Here \(l_C\le q_C/(3m_C)\), and the last bound follows from
Weaver's first-landing theorem at the odd unit \(m_C\) with
threshold \(m_C\). Its lower count on \((X/4,X]\) gives the
same order of lower bound for the logarithmic density by
summing over powers of four. Keeping arbitrarily many
cycles proves divergence.

## 5. Gaps in the phase support and a rational test

For the cycle of 1 write
\[
 K=\overline{\{r(p): p>0\ {\rm odd},\ p\text{ reaches }1\}},
 \quad
 D=\{0\}\cup\bigcup_{k\ge0} (3/4)^k K,\quad
 \Lambda=\{\ln r\bmod L:r\in K\}.
\]
The r here uses target 1. These are compact null sets by
Tubes and \(K\subset[b,1]\). On \((0,b)\) the first-visit
sum in (7) vanishes. If every positive start reaches 1,
the remaining measure is carried by D. Its phases are
therefore carried by \(\Lambda\). There is no boundary mass
at b because \(r\ge\exp(-2204/3)>b\) for first visits and
the periodic first-visit limit is atomless by Sides §2.

If a positive start escapes, \(E>0\). Otherwise, any exception
leads to a cycle C different from that of 1. For such a cycle
\(l_C/L\) is irrational. Indeed
\(l_C/q_C\le\ln(10/9)<L\), so \(a_C<2q_C\). Rationality
would give a relation of integer powers between
\(2^{a_C}/3^{q_C}\) and \(4/3\), forcing \(a_C=2q_C\).
For every \(r\in[b,1]\), the phases of
\(yr e^{-kl_C}\) are therefore dense even after discarding
any finite number of laps. By (5) and positivity of the
terms in (7), every open arc receives positive lower limiting
mass on gaps in \((0,b)\). Equivalently, test against a
nonnegative continuous phase bump times a continuous cutoff
positive throughout \((0,b)\) and zero outside. The same
statement follows from the divergence result if there are
infinitely many cycles.

For a version with only rational arithmetic let \(D_d\) consist
of zero and the numbers \((3/4)^k r(p)\) with \(0\le k\le d\),
\(p\le d\) positive odd, and p reaching 1 within d shortcut
steps. Set
\[
 w_d(t)=(b-t)\operatorname{dist}(t,D_d)\quad(0\le t\le b),
 \qquad w_d(t)=0\quad\text{elsewhere}.
\]
These nonnegative functions have uniformly bounded Lipschitz
constants, and converge uniformly from above to the same
function w using D. Indeed \(D_d\) increase with dense union
in D. For \(n=128d\), sum over all binary words z of length n
and put
\[
 B_z=\sum_{i<n} z_i 2^i3^{\sum_{i<j<n}z_j},\qquad
 N_d(k)=\#\{z:B_z\equiv 2^n-3^d k\pmod{2^{n+1}}\}.
\]
Then
\[
 \boxed{\quad
 P_d=\frac{3^d}{2^n}\sum_{1\le k\le b2^n/3^d}
                  w_d(3^d k/2^n)N_d(k)
 \quad}                                                          \tag{8}
\]
has the stated limit trichotomy.

To see this, truncate the stationary real and ternary pair
after n outer bits. Both coordinates with the omitted seed
set to zero are represented by \(B_z/2^n\), using the bits in
order of application. The odd lift at positive gap
\(3^d k/2^n\) is exactly the congruence in (8), since
\(B_z+3^d k\) must be a positive odd multiple of \(2^n\).
This gives \(P_d=\rho_d(w_d)+o(1)\).
Indeed the trit change has probability at most
\(2^d(3/4)^n\). The omitted real part exceeds \(3^{-2d}\)
with probability at most
\(3^d ((1+\sqrt3)/(2\sqrt2))^n\,\mathbb E\sqrt R\)
by the square-root moment. Both probabilities are
\(o(3^{-d})\). Off this event use the Lipschitz bound,
since at most one lift in a trit class can meet the
fixed support or its small enlargement.

For finitely many cycles (7) and uniform convergence give
the limit \(\rho_\infty(w)\). Under universal arrival it is
zero by the definition of D. In the other cases the open
complement of \(\Lambda\) gives positive mass where w is
positive, or the mass diverges by Section 4 and
\(w_d\ge w\). This proves the claim. In particular no
enumeration of hypothetical cycles enters (8).

## 6. Quantitative separation by a longer phase average

Let g be a nonnegative continuous bump supported in
\((0,L)\) away from \(\Lambda\), with \(G=\int g>0\).
Take \(k_0=3002\) and for \(t>0\) let
\[
 W_J(t)=\sum_{k=k_0}^{k_0+J-1}g(\ln t+kL),\qquad
 \phi_J(t)=W_J(t)/t .
\]
Extend both by zero. Then
\[
 \lim_{J\to\infty}\lim_{d\to\infty}
      \frac{\rho_d(\phi_J)}{JG}
       = E+\frac L2\sum_{C\ne C_1} h_C\frac{q_C}{l_C}.             \tag{9}
\]
Here \(C_1\) is the cycle of 1 and infinity is allowed.
For finitely many cycles the first-visit and \(C_1\) terms
in (7) are zero. For each remaining y, summing
\(W_J(yr e^{-j l_C})\) over \(j\ge1\) gives
\(JG/l_C+o_C(J)\) uniformly in r. Indeed the relevant
log range has length JL, lies below the starting point,
and contains \(JL/l_C+O(1)\) consecutive orbit points.
Apply irrational rotation averaging modulo L, uniform
in the starting phase by trigonometric approximation.
Equation (5) gives (9). For infinitely many cycles the
two sides are infinite by the bounds of Section 4.

## Verification boundary

[Weights12Physical.lean](Weights12Physical.lean) proves the
power obstruction in Section 5 directly from a closed list of
odd-step equations with departure states above one.
It also checks that against any list of N prescribed positive
rational starting points for progressions of ratio \(3/4\),
at least one of the first \(N+1\) points of the other lap
progression, counting its initial point, misses all of them.
This finite statement alone gives no uniform distance bound.
The rotation argument, the measure limits and the use of the
external estimates are written mathematics.

Run `lean -DwarningAsError=true Weights12Physical.lean` with
Lean 4.36.0. The seven printed axiom lists use only the
standard axioms.
