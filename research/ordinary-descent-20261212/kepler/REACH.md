# A stationary value determines all successful arrivals at its integer target

**Proposed written results.** This note uses the strict estimates and
disintegrations of [RECORD_CONES](../riemann/RECORD_CONES.md) and
[TERNARY_TRACE](../riemann/TERNARY_TRACE.md), including their stated
inputs. At the end we use the survival identity of
[Weaver, paper 176, §1](https://rstation.ai/problems/collatz/papers/176)
and the ordinary-to-logarithmic mean comparison explained below.

On the positive integers write
\[
 T(2v)=v,\qquad T(2v+1)=3v+2,\qquad
 t_y(x)=\min\{t\ge0:T^t x=y\}
\]
with the value infinity when the set is empty. Let \(B_y\) be the
predicate \(t_y(x)<\infty\) on x, and let \(d_y\) be the natural
density of its truth set. In the notation of TERNARY_TRACE write
\(\rho_j(y)\) for the stationary ternary probability of the cylinder
at y of depth j, multiplied by \(3^j\). Write H for its limit and
\(\mathcal F^y\) for the limiting unnormalized real fibre, of mass
\(H(y)\).

## Results

1. At an arbitrary positive integer y the following four objects are
   **Turing equivalent**, with uniform reductions in y:
   \[
                     B_y,\qquad d_y,\qquad H(y),\qquad\mathcal F^y .
                                                               \tag{1}
   \]
   The two numbers in (1) are uniformly lower semicomputable.
   For example, an oracle giving upper bounds converging to H at this
   *one* target suffices to decide every arrival question at that
   target.
2. Put \(N_y(X)=\max\{t_y(x):1\le x\le X,\ B_y(x)\}\), taking
   zero for an empty list. Then
   \[
   \begin{array}{rcl}
    |\rho_j(y)-H(y)|=O_y(j^{-b})\text{ for some } b>0
      &\Longleftrightarrow& N_y(X)=O_y(X^a)\text{ for some } a>0,\\
    |\rho_j(y)-H(y)|=O_{y,b}(j^{-b})\text{ for all } b>0
      &\Longleftrightarrow& N_y(X)=O_{y,a}(X^a)\text{ for all } a>0 .
   \end{array}                                                     \tag{2}
   \]
   A positive expansion of H has **exponential** tail exactly
   when \(N_y(X)=O_y(\log(2X))\). We make no analogous exponential
   claim about the signed cylinder errors.
3. Let U be the infinite product of \(3v/(3v+1)\) at odd
   departures v on the forward trajectory, including every lap
   when there is a cycle. The **single real number** \(d(U)\),
   its natural mean on all positive starts, is Turing equivalent to
   the pair comprising
   * the full arrival predicate \(B_y(x)\) on \((x,y)\), and
   * the predicate that a positive input has an escaping trajectory.

   In particular \(d(U)\) is upper semicomputable, and any lower
   approximations converging to it resolve those two decision
   problems.

Here a real oracle supplies approximations to any requested absolute
precision, and we use finite rational atomic approximations in the
bounded Lipschitz norm for a measure. Every oracle algorithm works
with arbitrary names of the indicated accuracy. All computability
claims are existence statements about algorithms. For a uniform
bound by \(C(1+j)^{-c}\) one may hardwire a single sufficiently
large integer in place of C and a sufficiently small positive
rational in place of c. These reductions give no efficient
cutoffs. None proves a rate in (2), decides all arrivals, or
concludes that the survival mean is zero.

## 1. Two positive expansions

Use \(Q_t(x)\) for the number of odd departures, and write
\[
 D_t(x)=22t-35Q_t(x),\quad A_t(x)=3^{Q_t(x)}2^{-t},\quad
 U_t(x)=A_t(x)x/T^t x .
\]
The finite product \(U_t\) has just the first t departures. Set
\[
             \gamma=\log2-(22/35)\log3>0 .
\]
The packing bound in RECORD_CONES §1 gives absolute constants
\(c_0,c_1>0\) such that on each simple segment
\[
       U_t(x)\ge c_0,\qquad
       \sum_{i<t:\,T^i x>Y}1/(T^i x)\ll Y^{-c_1}.                \tag{3}
\]
The second bound follows by summing the stated power saving on
dyadic intervals, and both extend to an infinite simple path.

For a word in the last-minimum expansion (5) of TERNARY_TRACE
take its ordinary integral preimage z at y. In forward order
its condition is
\[
             T^t z=y,\qquad D_i(z)\le0\quad(0\le i\le t).
                                                               \tag{4}
\]
Every occurrence in (4) has exactly one word, by parity. With
\(\Lambda\) the limiting mass of the strict kernel, define
\[
 H_d(y)=\sum_{\substack{(z,t)\ {\rm in}\ (4)\\ Q_t(z)=d}}
                    A_t(z)\Lambda(z),\qquad
 H(y)=\sum_{d\ge0} H_d(y),\qquad
 L_j(y)=\sum_{d>j} H_d(y).                                       \tag{5}
\]
In each grade \(t\le35d/22\). Both here and throughout the proof
the empty segment is allowed. In the fibre version the summands
are positive measures of the same masses, with the strict measure
pushed forward by the indicated affine word.

The strict measure and \(\Lambda\) are uniformly computable at
ordinary trits by (4) of TERNARY_TRACE, using finite date rows.
They have uniformly bounded mass, and \(\Lambda(z)\gg1\) at
every unit, that is, \(3\nmid z\). Thus (5) makes H uniformly
lower semicomputable. The cone masses \(\lambda_z\) in
RECORD_CONES, for \(z\ge3\), are also uniformly computable.
Indeed a strict word ending at z with intercept v, multiplier
A and input x has \(z/x=A z/(z-v)\). Here \(z-v\ge c_0z\) by
(3), since the segment is simple. Thus \(\lambda_z\) is obtained
from the limiting strict measure by integrating
\(z/\max(z-v,c_0z)\), using a fixed smaller rational in place
of \(c_0\) if needed. This is a uniformly bounded Lipschitz test.
As with \(\Lambda\), the mass is bounded below on units and
vanishes on nonunits.

For \(y\ge3\), let \(\mathcal J_y\) consist of all positive z
that hit y and satisfy the following condition:
\[
 D_i(z)\le0\quad
 \begin{cases}
      0\le i\le t_y(z) & (y\text{ nonperiodic}),\\
      0\le i<\infty & (y\text{ periodic}).
 \end{cases}
\]
Write \(A_z^{\rm cone}\) for the starts arriving at z at a date
of strict maximum of D over the segment, allowing date zero.
Then
\[
   \{x:B_y(x)\}
     =\bigsqcup_{z\in\mathcal J_y} A_z^{\rm cone},
   \qquad
      d_y=\frac1{\nu}\sum_{z\in\mathcal J_y}\frac{\lambda_z}z ,
      \qquad\nu=\log2-\tfrac12\log3.                             \tag{6}
\]
For a nonperiodic target cut the unique arrival at y at the
first maximum of D. This selects z as above, and conversely
a strict arrival at z followed by this remaining segment ends
at y for the first time since y cannot repeat. For a periodic
target use the first maximum on the **entire** path. The cycle
has negative total score by RECORD_CONES §1, so this maximum
exists. Equivalently apply its terminal-root decomposition to
the whole component of y. This proves disjointness in both
cases, including when there are different orientations of the
score on different pieces of the cycle.

Here is a uniform summable bound used for both expansions.
For \(X\ge2y\),
\[
       \sum_{\substack{z>X\\(z,t)\text{ in (4) for some }t}}
                             1/z\ll (X/y)^{-c}                   \tag{7}
\]
for some absolute \(c>0\). Indeed on an octave \(Z<z\le2Z\)
one needs \(t\ge\log_2(Z/y)\) since \(T z\ge z/2\).
The first \(\lfloor\log_2(Z/y)\rfloor\) parity bits must have
at least the fraction \(22/35\) of ones. Every binary prefix
occupies exactly one class modulo the corresponding power of
two. The binomial upper tail thus saves a fixed power of \(Z/y\).
Sum the octaves. Now (6) in density follows from RECORD_CONES
(3) and its uniform upper bound by domination. For \(y=1,2\)
we have \(d_y=d_4\), since the arrival sets differ only on
\(\{1,2\}\) by the immediate preimage rules.

## 2. Computing one value from arrivals

Given \(B_y\), determine whether y is periodic by checking
\(B_y(Ty)\). In the positive case compute the first lap by
iteration and write \(\Delta_y<1\) for its affine multiplier.
Use \(\Delta_y=0\) otherwise. For each \(z\le X\) determine
whether it hits y, and iterate through the first hit when it
does. Membership in \(\mathcal J_y\) is then decidable, since
in the periodic case \(y\ge3\) one additional lap suffices to
check the score. Thus (6)–(7) compute \(d_y\), handling the
standard pair via 4 as above.

In (5) and the analogous measure expansion, a source z contributes
at most \(C y/[z(1-\Delta_y)]\) in mass, since \(A_t(z)\le y/z\)
and further visits multiply the gain by \(\Delta_y\) per lap.
Thus (7) bounds the total discarded mass. For each remaining
z the first hit and the eventual lap data give effective
approximations by summing over a finite number of visits with
the same geometric bound. The tests (4) are finite at each visit.
The fibre version uses the computable strict measures and known
rational affine maps; a pushforward by slope A costs at most
\(\max(1,A)\) in the bounded Lipschitz norm. This computes
\(\mathcal F^y\), hence H by the constant test one.

## 3. Recovering arrivals from a positive trace tail

If x hits y for the first time at date t, either
\(t\le C\log(2x)\) or some single term in (5) has
\[
               d\ge(22/35)(t-C\log(2x)),
               \qquad A_{t'}(z)\Lambda(z)\ge c y/x              \tag{8}
\]
for absolute constants. To see this, first pass to a unit input
\(x'\) on the same trajectory, in at most \(\log_2 x+1\) dates
and with \(x'\le2x\). If the initial input was a nonunit, remove
the initial even steps and one odd step. After that the trajectory
stays in the units. An earlier arrival is covered by the first
alternative.

From \(x'\) through its first hit on y cut at the first maximum
of D, say at date i with site z. This segment is simple even
when y is periodic. Since \(D_i(x')\ge0\), we have
\[
       1\le z\le c_0^{-1}x'A_i(x')\le c_0^{-1}x'e^{-\gamma i}
\]
by (3). Thus \(i\le C\log(2x)\) and \(z\ll x\). The rest of
the trajectory of length \(t'\) satisfies (4), so its grade
is at least \(22t'/35\). Since z is a unit, \(\Lambda(z)\gg1\),
and \(A_{t'}(z)\ge c_0y/z\) by (3). This proves (8).

Given an upper approximation oracle converging to \(H(y)\),
take j large enough that \(L_j(y)<c y/x\). This strict
inequality can be certified by the upper approximation and
finite lower approximations to the partial sum in (5).
Such a j exists by convergence. By (8) simulation up to
\((35/22)j+C\log(2x)\), rounded up with any needed extra
constant, decides \(B_y(x)\).

## 4. Recovering arrivals from natural density

We first verify that \(d_y\) is lower semicomputable without a
periodicity decision. Reduce \(y=1,2\) to \(y=4\), and take
\(y\ge3\). Enumerate all z that reach y by dovetailing finite
witnesses. They are all at least three. Keep increasing finite
unions of their cones \(A_z^{\rm cone}\). Every finite union
has computable density. In fact two intersecting cones of
different roots are nested. On a common path their two record
dates must be ordered, and the later one is a strict record
even when started from the earlier root. Conversely a strict
arrival from one root to the other implies that the first
cone is contained in the second, by concatenation. This
comparison is decidable, since a strict record from v to a
root of at least three is on a simple segment by RECORD_CONES
§1, and lasts at most \(C\log(2v)\) as in (8).
After keeping maximal cones their masses in (6) add.
The supremum of these finite union densities equals \(d_y\):
all the cones are contained in the arrival set and the
disjoint collection in (6) already accounts for its entire
density.

For the converse, the need to decide individual membership
from a density requires a gap. In particular, simply adding the
cone of an undecided x might add nothing if some of its
predecessors have already been counted. The following two
disjoint incoming choices handle this issue.

Given x simulate until an odd unit \(v\ge3\) appears, and put
\(w=T v\). Check for y and for a repetition throughout, handling
either immediately. One of these events or the required v must
occur: after the first odd step there are only units, odd
departures recur, and a visit to 1 or 2 soon gives repetition.
The remaining question is \(B_y(w)\). The two immediate
predecessors
\[
                       p_1=v,\qquad p_2=2w
\]
are distinct units at least three. Both cones have density at
least \(c/w\) by (6) for a fixed \(c>0\), using the single-cone
mass formula of RECORD_CONES. Use the \(d_y\) oracle to find
a finite union F from the enumeration such that
\(d_y-d(F)<c/w\). The intersection tests between these two
cones and F are decidable as above.

If either cone misses F then \(B_y(w)\) is false, since in
the other case both cones would be contained in the arrival
set and the missing mass would be too large. If both intersect,
for each \(p_i\) take a cone in F rooted at z that intersects
it. We have a witness from z to y by enumeration. A positive
strict arrival from \(p_i\) to z gives a witnessed path from w
to y, which settles the question. Otherwise we have a witnessed
path from z to \(p_i\), possibly of length zero. Append the
edge to w. Compare this path with the path from z to y.
If y is reached there at or after w in these two witnesses,
we again have a witnessed path from w to y. In the remaining
case there is a segment from y to w ending through \(p_i\).
Apply this comparison to both choices. The two remaining
segments from y to w cannot both be first arrivals, since
their last predecessors differ. At least one therefore exhibits
a return to w. The resulting finite cycle lets us decide by
direct simulation. This proves (1) without assuming a target
is nonperiodic.

## 5. Quantitative equivalence of the rates

For fixed y the positive tail \(L_j=L_j(y)\) obeys
\[
       X\ge2y,\ N_y(X)\le j/2
       \quad\Longrightarrow\quad
            L_j\ll_y (X/y)^{-c}+e^{-c_y j}.                      \tag{9}
\]
For \(z>X\) use §2. For the smaller z only dates beyond j
can occur in the tail. These are absent at a nonperiodic
target, and at a periodic one require at least \(j/(2l)\)
laps after the first hit, with l the period. The geometric
factor now gives the second term, since the sum of \(1/z\)
over all contributing sources is bounded at this y by (7)
and the trivial initial segment.

Thus a polynomial arrival-time bound gives some polynomial
rate on \(L_j\), by taking X a suitable fixed power of j.
Subpolynomial arrival times give every polynomial rate,
and a logarithmic bound gives an exponential rate. Conversely
if \(L_j\ll_y j^{-b}\), choose \(j\asymp_y X^{1/b}\) sufficiently
large in (8) to decide all arrivals through X by time
\(O_y(X^{1/b}+\log(2X))\). The same argument with
\(j\asymp_y\log(2X)\) applies to exponential decay. This proves
all the claims for the positive tail.

For clarity we verify that signed cylinder errors have exactly
the same polynomial rates as \(L_j\). A cancellation at one
depth is possible, so a one-depth lower estimate is unnecessary.
For any \(M>0\), (4) and (8) of TERNARY_TRACE give
\[
     \left|\rho_j(y)-\sum_{d\le j}H_d(y)\right|
         \ll_M\sum_{d\le j}(1+j-d)^{-M} H_d(y).                  \tag{10}
\]
Here is the detail concerning nonunit cut sources. The initial
bound has \(G_d(y)\) in place of \(H_d(y)\). At a unit y,
every cut with unit source is directly controlled by \(H_d\).
For a nonunit source remove the final reverse block starting
just after the preceding cut as in (6) of TERNARY_TRACE.
The shorter cut has unit source and the possible removed blocks
of bit length t have total weight \(O(e^{-ct})\) by the
small-score estimate there. Hence
\(G_d(y)\ll\sum_{h=0}^d e^{-c'h}H_{d-h}(y)\) by summing over
removed lengths at least h, their grade. Insert this into the
initial bound to obtain (10). For nonunit y all positive
depths and the limiting trace vanish, and the result of (2)
holds directly since the only arrivals are by even steps.

If \(L_j=O(j^{-b})\), split (10) at \(d=\lfloor j/2\rfloor\)
to get the same bound on \(|\rho_j-H|\). Conversely average
(10) at depths \(\lceil j/2\rceil\le i\le j\). Use
\(L_j\le L_i\) and split at \(d=\lfloor j/4\rfloor\). With
\(M>1\), the sum in i of \((1+i-d)^{-M}\) over \(i\ge d\)
is bounded independently of d. This gives
\[
 L_j\le \sup_{\lceil j/2\rceil\le i\le j}|H-\rho_i|
             +O_M(j^{-M}H)+O_M(j^{-1}L_{\lfloor j/4\rfloor}).
\]
Starting from \(L_j\le H\) and iterating a fixed number of times
gives \(L_j=O(j^{-b})\) whenever \(|\rho_j-H|=O(j^{-b})\),
by taking \(M>b+1\). This proves (2).

## 6. A single survival number

The exact survival flux in [Weaver 176, §1](https://rstation.ai/problems/collatz/papers/176)
uses the odd-relative logarithmic mean b of U, with
\(D=\log(4/3)=2\nu\). Here \(b=d(U)\), since RECORD_CONES §8
gives the natural mean and \(U(2x)=U(x)\) implies the same
relative mean on odd starts. Partial summation gives the
logarithmic mean. Thus that identity and the root formula
[HARMONIC_PROFILE §3](../riemann/HARMONIC_PROFILE.md) give the
two expansions
\[
 \begin{split}
  \nu(1-d(U))&=\sum_{y\ge1,\ y\ {\rm odd}}
                           \frac{H(y)}{y(3y+1)},\\
  \nu d(U)&=\sum_{z\ge3}
                  1_{\{\forall i,\ D_i(z)\le0\}}\,
                          \frac{\Lambda(z)U(z)}z .               \tag{11}
 \end{split}
\]

The first series has uniformly lower semicomputable terms by
§1, so \(d(U)\) is upper semicomputable. Given \(d(U)\), each
odd H value is computable, by subtracting lower approximations
to all other terms to give convergent upper approximations.
All even H values follow recursively by
\[
 H(2v)=2H(v)-3\,1_{\{v\equiv2\bmod3\}}H((2v-1)/3)
\]
where the second term is omitted for the other residues.
This is the first-bit identity of the trace, also given in
[POSITIVE_LIFT (5)](../riemann/POSITIVE_LIFT.md).
The recursion uses smaller positive inputs only. Part (1)
now yields the entire arrival predicate.

The second series in (11) has uniformly upper semicomputable
terms. Indeed the indicator and U are decreasing limits of
finite rational tests and products, and \(\Lambda\) is
computable. The tail above X is \(O(X^{-c})\) by the same
parity count used in (7), now with the full dyadic prefix.
Hence each subseries omitting a given term is upper
semicomputable. With \(d(U)\) given, every summand is computable,
since the other terms supply a lower approximation by subtraction.
An input escapes exactly when a **positive** summand occurs
at some site on its trajectory. For escape, first go to a unit
and then take the first maximum of D on the subsequent tail,
as in RECORD_CONES. This yields an eligible unit, with U positive
by (3). Conversely a positive summand implies escape by the
vanishing product on bounded trajectories. Search in parallel
for a strictly positive summand and for a repetition. This
decides the escape predicate.

Conversely, given escape and arrivals, compute the second sum
in (11) using its uniform tail. Non-escaping z contribute zero.
At an escaping z, \(D_i(z)>0\) can occur only up to
\(C\log(2z)\) by (3) and \(A_i(z)<e^{-\gamma i}\) at such a
date. Thus the indicator is decidable. The product U is
computable as well: ask about arrivals from z at each site
through Y. Each visited site occurs once. The omitted logarithms
sum to \(O(Y^{-c_1})\) by (3). This proves the final equivalence.

The results identify the decision information carried by the
stationary quantities. They do not give an independent upper
approximation to H or lower approximation to \(d(U)\).
