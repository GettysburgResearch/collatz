# A uniform local law for every target with a strict record of the two clocks

**PROPOSED written theorem, source-qualified.** This note gives two-sided
ordinary counts, including a local Gaussian approximation, uniformly in
an unbounded target. The rule imposes a strict inequality at every suffix.
It also gives a disjoint partition of all positive failures. The existence
of even one terminal root in this partition remains **OPEN**.

Use \(T(2x)=x,\ T(2x+1)=3x+2\) on positive integers,
\(Q_t(x)\) the number of odd departures through t shortcut updates, and
natural logarithms. Put
\[
 a=\log2,\quad b=\log3,\quad \nu=a-b/2,\quad \gamma=a-22b/35,
 \quad D_t=22t-35Q_t,\quad h(t,j)=at-bj,\quad R(t,j)=e^{h(t,j)}.
\]
Thus \(h(t,Q_t)=\gamma t+(b/35)D_t\), with
\(1/500<\gamma<3/1000\). The numerical bounds follow for example
from \(.69314<a<.69315\) and \(1.09861<b<1.09862\), obtainable
by the power series for the inverse hyperbolic tangent.

For \(y\ge3\), let
\[
 A_y(t,j)=\{x:T^t x=y,\ Q_t(x)=j,\ D_t(x)>D_s(x)
                  \text{ for all }0\le s<t\},\qquad
 A_y=\bigcup_{t,j} A_y(t,j).
\]
The cell at \((0,0)\) contains y. Call \(A_y\) the record cone at y.
Equivalently every nonempty suffix of the path to y has odd fraction
**strictly below** \(22/35\). A source appears in at most one cell
at this y.

## Results

Write \(K(t,j)=2^{-t}\binom tj\), zero off its usual support.
There are positive measures \(\eta_y\) on a common compact subinterval
of \((0,1]\), of masses \(\lambda_y\) satisfying
\[
 c\,1_{3\nmid y}\le\lambda_y\le C\,1_{3\nmid y}                 \tag{1}
\]
for absolute \(c,C>0\). Uniformly in y and in real tests g of supremum
norm and Lipschitz constant at most one,
\[
 \begin{split}
 V_y(t,j;g)&=\sum_{x\in A_y(t,j)}\frac yx\,
                   g\left(\frac{x}{y R(t,j)}\right),\\
 \sup_j |V_y(t,j;g)-K(t,j)\eta_y(g)| &\ll (1+t)^{-1},\\
 \sum_j |V_y(t,j;g)-K(t,j)\eta_y(g)| &\ll (1+t)^{-1/2}.             \tag{2}
 \end{split}
\]
Taking \(g(u)=u\) gives the **unweighted** count
divided by \(R(t,j)\), with a uniform positive leading coefficient for
every ternary unit y.

Uniformly as \(X/y\to\infty\),
\[
           \frac{\#(A_y\cap[1,X])}{X/y}=\frac{\lambda_y}{\nu}+o(1).
                                                                        \tag{3}
\]
Also \(\#(A_y\cap[1,X])\ll X/y\) for all \(X>0\). If the left
side of (3) is restricted to dates
\[
 t\le \frac{\log(X/y)}\nu+
  z\frac b{2\nu^{3/2}}\sqrt{\log(X/y)},
\]
the leading term is multiplied by the standard Gaussian probability
\(\Phi(z)\) for any fixed real z.

One ingredient admits a relative version with no summation cost in
the size of y. Let \(\psi\) be a mean-zero function modulo 3 bounded
by one. For every fixed \(B>0\),
\[
 \sum_{t,j}(1+t)^B\sup_{I}
 \left|\sum_{x\in A_y(t,j)\cap I}\psi(x)\frac yx\right|
                     \le C_B .                                      \tag{4}
\]
The supremum is over arbitrary intervals. We also obtain a sharp
two-sided estimate for the total mass of the roots where the record
process stops.

Define
\[
              E=\{y\ge3:D_s(y)\le0\text{ for all }s\ge1\}.
\]
Then the full set of positive integers failing to reach one is the
**disjoint** union of \(A_y\) over \(y\in E\). Its natural density is
\[
          d_{\rm fail}=\frac1\nu\sum_{y\in E}\frac{\lambda_y}y,
              \qquad
              d_{\rm fail}\asymp\sum_{y\in E}\frac1y .              \tag{5}
\]
In particular the lower comparison uses all roots, including multiples
of three. All sums in (5) converge. The same comparisons hold on any
union of components disjoint from the standard basin, with the sums
restricted to those components.

The restriction to record cones matters. For unrestricted first
landings, [Weaver 12, Theorem 15](https://rstation.ai/problems/collatz/papers/12)
already gives a logarithmic excess in some individual landing counts.
A balanced long inverse word used in that construction violates the
strict slope condition here.

## Inputs

* For (4) use [PR215, localized signed trit estimate (2)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md),
  with its specified signed joint mixing inputs. The output has both
  the actual shortcut endpoint and the integer odd count on every
  translated interval. The use here is at an interval length determined
  by the multiplier, which can be arbitrarily small compared with the
  location.
* For the **lower** part of (1), the proof in §4 uses one elementary
  average over the trits followed by a bounded incoming exponent.
  Compare the selected-block approach to a lower floor at fixed
  valuation in [Weaver 12, Lemma 13 (39)](https://rstation.ai/problems/collatz/papers/12).
  No lower floor or selected inverse family is assumed here.
* The strip calculation in [TERMINAL_SHIFTS.md, (8)](TERMINAL_SHIFTS.md)
  is elementary for fixed tests. Only that version is needed. The
  packing argument below follows the elementary entropy estimate in
  [PR230, occupation section](https://github.com/GettysburgResearch/collatz/blob/e362ed721df8a09cd5ff61a2963bc6bf490c8093/research/ordinary-rigidity-20261212/altitude/SIMPLE.md).
  The count kernel calculation is related to [PR195, the escaping
  local height law](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md).
  Here the unknown component and every low excursion outside the
  record cone are removed from the kernel.

## 1. Geometry of the cells

Every starting integer from 1 through 200 reaches 1 by direct iteration
(the finite check is in [RecordCone.lean](RecordCone.lean)). On a trajectory never entering
this range,
\[
 h(t,Q_t)=\log(x/T^t x)+
     \sum_{i<t,\ T^i x\text{ odd}}\log(1+1/(3T^i x))
               \le \log x+t/603.                                 \tag{6}
\]
Thus \(D_t\to-\infty\) on every failure, with both eventual cycles and
escaping paths included. A nonstandard positive cycle has negative total
D even over one lap, by (6) with the initial and terminal heights equal.
On the standard cycle D increases by 9 per lap. A path in
\(A_y(t,j)\) cannot contain a repeated state, since a repetition puts y
on the same cycle and a complete final lap would need positive D. Only
the standard cycle could supply that, excluded by \(y\ge3\). In
particular two record dates ending at the same y are impossible for
one x.

Set \(R=R(t,j)\), \(R_i=R(i,Q_i(x))\). The exact affine expansion gives
\[
       y=x/R+\beta,\qquad
       \beta=\frac12\sum_{i<t,\ T^i x\text{ odd}} R_{i+1}/R .
\]
Since \(R_{i+1}/R\le e^{-\gamma(t-i-1)}\) on a record,
\[
             0\le\beta\le C_0=1/(2(1-e^{-\gamma})),\qquad
             R\ge e^{\gamma t}.                                 \tag{7}
\]
There is also an absolute \(c_0>0\) with \(x\ge c_0 yR\). For
completeness, on any finite simple shortcut segment the number of
sites at most Z is \(O(Z^\alpha)\) for some \(\alpha<1\). Take
\(m=\lfloor\log_2 Z\rfloor\). Ignore the final m departures and
classify each earlier visit by its next m parities. At most
\(O(Z^\alpha)\) visits have more than \(.60m\) ones. Indeed each
parity word determines one residue modulo \(2^m\), and the binomial
upper tail has at most \(O(2^{m H_2(.60)})\) words, with binary entropy
\(H_2(.60)<1\). Each of the remaining visits maps m steps later to
a site at most \(Z(3^{.60}/2)^m+(3/2)^m< Z/2\) for large Z, by
the affine expansion. The common date shift is injective. Taking the
supremum over segments gives the asserted bound by iterating through
\(Z,Z/2,\ldots\), absorbing m. Summing reciprocals over dyadic
intervals gives an absolute bound on the correction sum in (6) on
simple paths. Exponentiation proves \(x\ge c_0 yR\).

Thus the whole cell lies in an interval of length \(C_0R\), with
\(c_0 yR\le x\le yR\). In particular \(V_y(t,j;1)\ll1\) on every
cell. The positive-degree cells of a target divisible by three can
contain only the pure halving sources \(x=2^t y\), since an odd update
and every subsequent halving give ternary units.

## 2. Signed control, including the low records

Write \(m=22t-35j\) and choose an absolute
\(\epsilon>0\) with \(\epsilon a<\gamma/4\). Put
\(r=\lfloor\epsilon t\rfloor\). Take a sufficiently small
\(\delta>0\), for example \(\delta=\epsilon\).
If \(0<m\le\delta t\), a member of the cell satisfies
\[
                 Q_r>(22r-\delta t)/35>.55r
\]
for large t, because \(D_r<m\). The count of such starts on the
interval in (7) is \(O(R e^{-c_1t}+2^r)\) by the parity dictionary
on complete periods and the binomial tail. Since \(2^r/R\) decays
exponentially, the entire **unsigned** \(V_y(t,j;1)\) in this case
is \(O(e^{-c_2t})\).

If \(m>\delta t\), let \(r'=\lfloor\delta t/44\rfloor\).
Then \(D_i\le22r'<m\) at all initial dates through \(r'\).
Membership in the cell is therefore determined by the true pair
\((Q_{r'},T^{r'}x)\). On every subinterval of length
\(H\ge\sqrt R\) of the enclosing interval, the signed output measure
has sum norm \(O_A(H t^{-A})\) by the localized signed trit estimate.
Here one may first split at octave boundaries. Each resulting interval
of length at least \(\sqrt R\) is eligible for that estimate, and
shorter pieces have total size \(O(1+\sqrt R)\) times an absolute
constant since the enclosing ratio of endpoints is bounded. For
clarity the bound after this split is \(O_A(R t^{-A})\) on **any**
subinterval, which is all that is needed. Bounded t is handled
trivially. Testing the pair by cell membership, then partial summation
with the decreasing weight \(y/x\ll 1/R\), gives
\(O_A((1+t)^{-A})\) on each cell and subinterval. Summing over the
at most \(t+1\) cells at each date proves (4).

The same bound holds on inserting any uniformly bounded multiplier
of bounded variation as a function of x **within the cell**, at cost
its supremum plus its variation. This follows directly by partial
summation from the interval supremum.

## 3. A signed source term with all time moments

Regard \(V_y(t,j)\) as a finite measure on \([c_0,1]\) by the
displayed pairing in (2). Fill missing cells with zeros and define
\[
 E_y(t,j)=V_y(t,j)-\tfrac12V_y(t-1,j)-\tfrac12V_y(t-1,j-1).
\]
Write \(\|E\|_*\) for the supremum against functions with supremum norm
and Lipschitz constant at most one. Then
\[
            \sup_{y\ge3}\sum_{t,j}(1+t)^B\|E_y(t,j)\|_*<\infty
                   \qquad(B>0).                                   \tag{8}
\]
To check this split the starting integer by its first update. A
predecessor of a previous cell is used exactly when the new total score
is strictly positive, since the other suffix inequalities have already
been checked. Even predecessors give the first half of the recursion
exactly, including the mark. For an odd predecessor of u, require
\(u\equiv2\pmod3\), and use
\[
        x=(2u-1)/3,\quad y/x=\frac32\frac{y}{u-1/2},\quad
        \frac{x}{y R(t,j)}=\frac{u-1/2}{y R(t-1,j-1)}.
\]
Replacing \(u-1/2\) by u costs \(O(e^{-\gamma(t-1)})\) after
weighting and summing the old cell, by (7) and the uniform bound for
its unsigned mass. The remaining error is given by (4) on the old cell
with \(\psi=1_{2\bmod3}-1/3\) and the bounded-variation multiplier
from g. When the new cell is killed, an old nonzero term is possible
only for an odd extension from score at most 13, covered by the
unsigned small-score estimate of §2, including bounded times.
The input at \((0,0)\) is a unit point mass at 1. This proves (8).

Since both branches advance by one date, iteration gives the exact
convolution \(V_y=K*E_y\), with finite sums at each cell. Thus
\(\eta_y(g)=\sum_{t,j}E_y(t,j;g)\) is well-defined for every Lipschitz
test. A fixed shift \((r,s)\), \(0\le s\le r\le t/2\), changes
\(K(t,\cdot)\) to \(K(t-r,\cdot-s)\) at cost
\(O(r/t)\) in supremum norm and \(O(r/\sqrt t)\) in sum norm.
For the unit count shift the latter is twice the mode by unimodality.
The former follows by subtracting adjacent binomial coefficients and
using the Gaussian local upper bound, or by bounding the Fourier
integral of \(|1-e^{i\theta}||\cos(\theta/2)|^t\).
A one-date shift is an average of these, and telescoping gives the
stated estimates. The larger r tail in (8) costs an arbitrarily high
inverse power of t. Applying these comparisons in the convolution
gives both bounds (2). In particular the sum of each row of positive
measures \(V_y\) converges against Lipschitz tests, uniformly bounded
in total mass. By compactness and approximation this defines a finite
positive measure \(\eta_y\) on the same interval. Here and in (1)
a positive measure is allowed to be zero. This also proves the upper
part of (1), since the pure halving row has mass \(2^{-t}\).

## 4. A continuous function of the trits gives the lower bound

Use the test \(g(u)=u\) in §§1–3. Define
\[
           L_y(t,j)=R(t,j)^{-1}\# A_y(t,j).
\]
At every fixed date and grade the value depends only on
\(y\bmod 3^j\). Indeed choose any parity word of length t and grade j,
and perform its updates in reverse from y. All the even reverse steps
are doublings and each odd one takes \(v\mapsto(2v-1)/3\), integral
exactly at \(v\equiv2\bmod3\). Every integral reverse step preserves
positivity. The whole word is legal on exactly **one** class modulo
\(3^j\), by induction, since after every legal prefix the next
unused trits are changed by an affine map with unit slope. This also
follows from \(y=\beta+x/R(t,j)\) by successive decoding. Different
legal words give distinct x by forward determinism. Their suffix
conditions depend only on the words.

Thus the row sums of L define locally constant functions on
\(\mathbb Z_3\). By (8) they converge uniformly to a continuous
function \(\Lambda\), with error \(O_B((1+t)^{-B})\) for every B.
Indeed the row sum of the binomial convolution is the cumulative sum
of the input row sums. To compare any two finite rows on a trit
cylinder use an ordinary representative \(y\ge3\) of all the trits
needed for those rows. In particular \(\Lambda(y)=\eta_y(u)\) at
ordinary y.

Averaging the t-th row over Haar probability on \(\mathbb Z_3\)
assigns weight \(2^{-t}\) to each eligible word. Consequently
\[
       \int\Lambda\,d{\rm Haar}=
       \Pr\{S_i>0\text{ for every }i\ge1\}>0,                       \tag{9}
\]
where S starts at zero with independent fair steps \(22,-13\)
in reverse order. For the positivity, take \(\theta>0\) small so
\(m=(e^{-22\theta}+e^{13\theta})/2<1\). After k initial positive
steps the probability of any subsequent failure is at most
\(e^{-22k\theta}\sum_{r\ge1}m^r<1\) for large fixed k.

Hence on one fixed unit cylinder C the function \(\Lambda\) is
bounded below by a positive constant. For any unit y choose a
bounded positive e such that \(r=(2^e y-1)/3\in C\). The exponent
can be required to lie above any fixed constant since 2 generates
the units modulo each power of three. For example this follows
from \(v_3(4^{3^k}-1)=k+1\) by cubing. Take e sufficiently large
that the word from r to y with a single initial odd departure
satisfies every strict suffix inequality. Any strict record at r
can now be continued by that word to a strict record at y. Thus
\[
  L_y(t+e,j+1)\ge3\cdot2^{-e}L_r(t,j),\qquad
  \Lambda(y)\ge3\cdot2^{-e}\Lambda(r).                              \tag{10}
\]
This proves the uniform positive lower bound on units, and (1)
follows since \(\eta_y(1)\ge\eta_y(u)\). In particular (2) gives
\(L_y(t,j)\gg1/\sqrt t\) uniformly on units at large dates with
\(|j-t/2|\le\sqrt t/4\).

## 5. Returning to ordinary intervals

For any fixed-width strip and any real L the sum of K over
\(|h(t,j)-L|\le C\) is uniformly bounded. Indeed the count of eligible
j at fixed t is bounded, and the binomial local estimate gives
\(O_C(t^{-1/2}\exp(-c(t-L/\nu)^2/t))\) for positive t, summable
uniformly by splitting at half and twice the central date for positive L.
This also bounds the sum of \(V_y(t,j;1)\) over any such strip,
uniformly in y and L, by convolution and (8). By (7) all starts in
\((X,2X]\) use a fixed-width strip with \(L=\log(X/y)\). The
uniform upper count follows by multiplying by \(2X/y\) and summing
source octaves downward.

Here are details of the limiting count, to avoid summing the pointwise
error of (2) over an uncontrolled time window. Fix a compactly supported
Lipschitz function f of log-source size. In the normalized source count
use weight \(f(\log(x/X))\), and restrict to dates
\(t\le t_z=L/\nu+z\sigma\sqrt L\), \(\sigma=b/(2\nu^{3/2})\),
allowing also \(z=+\infty\). Put
\[
             g_v(u)=u e^v f(v+\log u),\qquad c_0\le u\le1.
\]
The normalized count is exactly
\[
                 \sum_{t\le t_z,j} V_y(t,j;g_{h(t,j)-L}).           \tag{11}
\]
The g have uniformly bounded test norms and vanish off a fixed strip
in v. First insert \(V_y=K*E_y\). The terms with input date
\(r>M\) cost \(O_B((1+M)^{-B})\) by (8) and the uniform strip
bound. For each of the finitely many remaining shifts \((r,s)\)
replace \(K(t-r,j-s)\) by \(K(t,j)\). On
\(|t-L/\nu|\le A\sqrt L\) this costs \(O_{A,M}(L^{-1/2})\)
by the shift estimate in §3 and the bounded number of cells per date.
Outside that window both kernels have strip tails tending uniformly to
zero as A grows, by the same Gaussian estimate. Releasing M gives
\[
       (11)=\sum_{t\le t_z,j}K(t,j)\eta_y(g_{h(t,j)-L})+o(1).
\]
As functions of v the integrals \(\eta_y(g_v)\) have common compact
support and uniformly bounded Lipschitz norms. A finite uniform net and
the strip bound therefore permit the fixed-test calculation (8) of
[the shift note](TERMINAL_SHIFTS.md) uniformly in y. It yields
\[
 \frac{\Phi(z)}\nu\int\eta_y(g_v)\,dv+o(1)
     =\frac{\Phi(z)}\nu\lambda_y\int e^w f(w)\,dw+o(1).             \tag{12}
\]
The equality uses \(w=v+\log u\). Sandwiching fixed intervals by
Lipschitz shapes and discarding the far negative log tail using the
uniform upper bound proves (3) and its time-restricted version.

## 6. Disjointness and the exact failure density

If x fails to reach one, (6) gives a first date of the maximum of
\(D_t(x)\) over all \(t\ge0\). Write y for the vertex then.
The preceding segment is a strict record and \(y\in E\).
Conversely every y in E fails to reach one, since reaching the standard
cycle would make D unbounded above. Concatenating a strict record
ending at y with this future realizes the first global maximum at
exactly that date. This proves disjointness and completeness.

The sum of \(1/y\) over E converges. On \([2^k,2^{k+1})\) use
the first k raw parities. They form a complete system of binary
words and membership in E requires at least \((22/35)k\) ones.
Hence the count is \(O(2^k e^{-c k})\). The upper bound preceding
(11) now permits passage through the countable sum of (3) by domination.
This proves the equality in (5).

One more argument is needed to retain the lower estimate for roots
divisible by three. In fact, for any bounded nonnegative function f
constant on each nonstandard component and zero on the standard one,
\[
                \sum_{y\in E} f(y)/y\ll d(f),                    \tag{13}
\]
where \(d(f)\) denotes its ordinary mean from the root decomposition.
Each \(y\in E\) is odd. Its image \(u=Ty\) is a unit with
\(u\le2y\), and \(D_s(u)\le13\) for all s. The map y to u is
injective on odds. For any unit u satisfying this bound and failing
to reach one, its record cone has density at least \(c/u\) by (1)–(3).
These cones have **bounded overlap**. Indeed the selected roots along
one path occur at distinct strict record dates. Counting from the
first such date the later scores strictly increase through integers
at most 13, so at most 14 roots occur. Summing over any finite group
of such u, comparing the weighted counts to \(14 f\), and then
exhausting gives (13). This proves (5) and its component version.

## 7. Exact transition to the next record

On a positive y put \(\tau(y)=\inf\{s\ge1:D_s(y)>0\}\),
with infinity allowed. At a finite date set \(P(y)=T^{\tau(y)}y\).
For a target \(v\ge3\), the preceding record on each positive-length
path to v is the first date of the maximum before that endpoint.
The sets \(A_y\), \(P(y)=v\), partition \(A_v\setminus\{v\}\).
Indeed consecutive strict records are separated by the first positive
score in the shifted path. Neither 1 nor 2 can next record at v.
Moreover
\[
        \sum_{P(y)=v,\ \tau(y)\ge n}1/y\ll e^{-c n}/v .             \tag{14}
\]
Such a y belongs to a cell ending at v with total score between 1 and
22, since the final positive increment is 22. Apply the unsigned
small-score estimate in §2 at each date and sum the exponential tail.
Dominated convergence using (14) and the uniform count yields
\[
             \frac{\lambda_v}{v}=\sum_{P(y)=v}\frac{\lambda_y}y .
                                                                        \tag{15}
\]
The measure on the right has a uniform exponential moment in the
duration \(\tau(y)\) after normalization at a unit v. A nonunit
target has zero mass on both sides. This gives an exact integer
transition formula with an exponentially small tail in the single
record duration.

The unresolved property is the existence of the **next** record from
each input outside the standard cycle. Formula (14) controls a late
record that occurs, conditional on its target. It does not control a
source from which no positive record ever occurs.

## 8. Uniform relative trit estimates for arbitrarily rare weights

On a component with a nonrepeating forward trajectory define the
survival
\[
        U(x)=\prod_{i\ge0,\ T^i x\text{ odd}}
                          (1+1/(3T^i x))^{-1} .
\]
It is positive and bounded away from zero by the simple-path estimate
in §1. On bounded components take U zero. In each escaping component
take \(f(x)=\Phi_C(U(x))\) with any nonnegative nondecreasing
\(\Phi_C\) bounded by one. Take any constant in \([0,1]\) per
nonstandard periodic component, and take f zero on the standard
component. In particular one can isolate a single escaping component
and take \(U^q\) with any \(q>0\), or a threshold indicator. Let
\(d_*\) be the lower mean of f in natural sampling.

Uniformly over those weights, all mean-zero trits as in (4), and
\(B>0\),
\[
 \sum_{y\in E}\sum_{t,j}(1+t)^B\sup_I
       \left|\sum_{x\in I\cap A_y(t,j)}
                    \psi(x)\frac{f(x)}x\right|\le C_B d_* .         \tag{16}
\]
Thus after summing the true signed trit errors over **all** source
octaves, the bound is still relative to the lower mean. In detail,
each cell of §1 meets only a bounded number of octaves, whence
\[
  \sum_{l\ge0}\sup_{I\subset[2^l,2^{l+1})}
         \left|\sum_{x\in I}\psi(x)\frac{f(x)}x\right|
                                                    \ll d_* .     \tag{17}
\]
The contribution from sources whose first global maximum occurs at
time \(t\ge n\) is \(O_B((1+n)^{-B}d_*)\), by restricting (16)
before taking absolute values.

For the proof it suffices to show
\[
                        \sum_{y\in E}f(y)/y\ll d_* .               \tag{18}
\]
Indeed on a fixed cell at y the weight f is nondecreasing in x
and bounded by \(f(y)\), using the exact identity
\(U(x)=U(y)x/(yR(t,j))\) on escape. Apply the last assertion of §2.

To establish (18) put \(u=Ty\) for \(y\in E\), so u is a unit,
\(u\le2y\), and its future scores are bounded above by 13. Take
the paths from (10) ending at u, choosing the fixed incoming
exponent e there sufficiently large that also
\[
            (1+3C_0)2^{-e}<1/2 .
\]
Their combined intercept at u is at most this left side, by (7)
and the fixed final edge. The sources on those paths form the
entire cone at \(r=(2^e u-1)/3\), with lower natural density at
least \(c/u\) by (1) and (3), since e is bounded and r is a unit.
For every such source n on escape,
\[
          U(n)\ge U(u)(1-1/(2u))=U(y).
\]
Hence \(f(n)\ge f(y)\), also immediate on a periodic component.
Use the same multiplicity bound of 14 as in §6 with these selected
subfamilies of the cones, first over finitely many y, then exhaust.
This proves (18), hence (16)–(17).

For continuous \(\Phi_C\), the ordinary mean exists and admits
the formula
\[
          d(f)=\frac1\nu\sum_{y\in E}\frac1y\int
                          \Phi_{C(y)}(uU(y))\,d\eta_y(u),          \tag{19}
\]
with the periodic summands interpreted as the chosen constants
times \(\lambda_y\). To see this, insert the fixed continuous
multiplier in (11) for each y, by uniform approximation by Lipschitz
functions. The same strip calculation applies, the source tails
are bounded as before, and the sum over y is dominated by (3) and
the reciprocal bound for E. Formula (16) needs no continuity.

For \(f=U^q\) on any selected escaping components, \(q\ge1\),
there is an exact signed balance
\[
 \frac{2\nu}3 d(f)=
     \sum_{y\ge1}(1_{y=2\bmod3}-1/3)\frac{f(y)}y
     -\sum_{y=2\bmod3}\frac{f(y)}y
                  \left[1-(1-1/(2y))^{q-1}\right].                 \tag{20}
\]
Indeed, for \(s>1\) split \(\sum f(y)y^{-s}\) by parity. The even
part contributes \(2^{-s}\) of the same sum. The odd part, using
its actual image y, gives
\[
 (2/3)^s(1-2^{-s})\sum_y f(y)y^{-s}
      =\sum_{y=2\bmod3}(1-1/(2y))^{q-s} f(y)y^{-s}.
\]
Subtract one third of the unmodified series. The prefactor on the
left has value \(1/3\) before subtraction at 1, and derivative
\(2\nu/3\). By (19) and partial summation, multiplying the
unmodified series by \(s-1\) gives limit \(d(f)\).
The trit part on the right tends to the octave sum of (17), by partial
summation within each octave and the summable bound there. The
correction part converges absolutely for each fixed q. This proves
(20). In particular (17) cannot be replaced by a bound of order
\(o(d(f))\) as \(q\to\infty\) on a nonempty escaping component.
The sign and size of the contribution at bounded record times remain
uncontrolled.

## Formal and finite scope

[RecordCone.lean](RecordCone.lean) proves on the positive integers
that failure is equivalent to the existence of a first global
maximum of D, including uniqueness of that date. For a failed input
x it proves \(t\le601^{22}x^{35}\) at every date with
\(D_t\ge0\). This is a conditional bound on a failed trajectory.
It gives no bound for when a previously undecided source first hits
one. The low-input check is kernel evaluated. The analytic counting
and incoming path arguments above are written mathematics.

[check_record_cones.py](check_record_cones.py) compares a forward
enumeration to the independent inverse recurrence for targets 3
through 30 at lengths zero through eleven. It also checks the signed
trit and rounding identity, ternary translation of the cells, and
the one-record transitions. To replay from this directory use
Lean 4.36 and Python 3.

```sh
lean -DwarningAsError=true RecordCone.lean
python -X utf8 -B check_record_cones.py
```
