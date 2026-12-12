# Fast stabilization of rounded distances

**Proposed written theorem.** Use the distance recurrence from
[SECTIONS](SECTIONS.md). Fix an irrational \(0<\alpha<1\), put
\(\|x\|=\operatorname{dist}(x,\mathbb Z)\), and let
\[
   u_t=\{u_0+t\alpha\},\qquad b_t=1+\lfloor u_t+\alpha\rfloor,
   \qquad d_{t+1}=R_{b_t}(d_t),\quad
   R_b(x)=\left\lfloor\frac{2^b x+1}{3}\right\rfloor .
\]
Fix \(D\ge1\) and take a continued fraction convergent \(p/q\) with
\[
 q>4D/\|\alpha\|,\qquad |q\alpha-p|<1/q.
\]
The first continued fraction convergent past the indicated threshold
works. Put \(M=1+Dq\) and \(N=M+3q\).

**Stabilization.** Every path staying in \([1,D]\cap\mathbb Z\)
through date \(M\) agrees, from date \(M\) on, with a right-continuous
step function \(f(u_t)\) valued in the same set. The function obeys
the recurrence at every angle. It is nonincreasing on \([0,1)\) and
all its interior jumps occur at
\[
                 \{h\alpha\},\qquad 1\le h\le D-1.
\]
In particular a path that is bounded this long stays bounded forever
under the indicated winding schedule.

**Linear relations.** For any family of such paths and real coefficients,
\[
       \sum_i a_i d^{(i)}_t=0\quad(0\le t\le N)
             \qquad\Longrightarrow\qquad \sum_i a_i=0.
\]
With the first such convergent, this replaces the iterated recurrence bound in SECTIONS by
\(O_{\alpha}(D^{B+1})\) when
\(\|j\alpha\|\gg j^{-B}\) for all positive j. Indeed for the
previous convergent denominator \(s\le4D/\|\alpha\|\) one has
\(\|s\alpha\|<1/q\). The angle
\(\alpha=\log_2 3-1\) has such a finite type by the input cited in
[ROTATION §1](../rotation/ROTATION.md).

**Sparsity at that angle.** For the Collatz slope, at any fixed
calendar phase the profile values occupy a vanishing fraction of
every long interval. For profiles supplied by actual folded pairs
the count in H consecutive integers is \(O(H^{0.906})\), uniformly
in D, the interval and the phase. Sections 5 and 6 prove both
estimates.

## 1. A cyclic return at the chosen denominator

Write \(\delta=q\alpha-p\). Call a date i regular when
\(u_i+\delta\in[0,1)\). The exceptional phases form a single end
interval of length \(|\delta|\). Exceptional dates cannot be consecutive.

At a regular i the q letters beginning there are a word for rotation
by \(p/q\). To prove it put \(H_j=\lfloor u_i+j\alpha\rfloor-jp/q\)
for \(0\le j\le q\). Then \(H_0=H_q=0\). The numbers with
\(0\le j<q\) are distinct modulo one, lie in \(q^{-1}\mathbb Z\),
and any two differ by less than \(1+1/q\) in absolute value.
Thus their range has length strictly less than one.
Starting at \(v=\max H_j\) gives
\[
             \lfloor v+jp/q\rfloor=\lfloor u_i+j\alpha\rfloor
                                  \qquad(0\le j\le q).
\]

We claim that for each bounded path there exists a regular
\(i\le1+(D-1)q\) with \(d_i=d_{i+q}\).
Suppose otherwise. At consecutive regular dates the nonzero sign
of \(d_{i+q}-d_i\) cannot change, since the same letter acts and
both maps are nondecreasing. Across one exceptional date the two
calendars read 12 and 21 in one order or the other. Indeed their
differences in accumulated winding at the three consecutive dates
are zero, then a unit with one sign, then zero. A strict order
cannot reverse across these blocks either. If
\(A=R_1\circ R_2,\ B=R_2\circ R_1\), then
\[
       A(x)\le B(x+1),\qquad B(x)\le A(x+1).
\]
For instance \(2R_1(x+1)\ge R_2(x)\) and
\(R_2(x+1)\ge2R_1(x)\) by the three residues of x modulo three.
Substitution proves the two inequalities.

Consequently the sign is the same at all regular dates in the indicated
range. One of \(i_0=0,1\) has
\(\|u_{i_0}\|\ge\|\alpha\|/2>D|\delta|\).
The dates \(i_0+jq\), \(0\le j<D\), are all regular. We obtain
\(D+1\) strictly ordered states in \([1,D]\), a contradiction.

## 2. A short jump list transfers back to the irrational rotation

The return in §1 gives a periodic path of q steps for \(p/q\).
It defines a profile g on \([0,1)\), constant on each half-open
grid interval of length \(1/q\), by assigning the value at each
of the q orbit points to its interval. The rotation permutes these
intervals and its letter is constant on each, so the recurrence
holds everywhere.

List the interior cuts in *temporal* order
\(\{hp/q\}\), \(1\le h<q\). From one to the next the left
and right values undergo the same nondecreasing map. Indeed the
only possible interior letter change is at the very last cut
\(1-p/q\). Thus every nonzero jump has the same sign and the
indices with a nonzero jump form an initial interval. Since
the range has diameter at most \(D-1\), there are at most
\(D-1\) such indices.

Move the cuts of indices \(1,\ldots,D-1\) to \(\{h\alpha\}\),
keeping the interval labels and right continuity. This gives f.
The recurrence is preserved. More explicitly, with a variable slope
\(\lambda\) between \(p/q\) and \(\alpha\), test
\[
       f_\lambda(\{u+\lambda\})
                =R_{1+\lfloor u+\lambda\rfloor}(f_\lambda(u)).
\]
The joint partition of both sides uses only the cuts
\(\{h\lambda\}\), \(-1\le h\le D-1\), including zero.
Their cyclic order cannot change. For \(1\le h\le D\) one has
\(\|hp/q\|\ge1/q\) and \(h|\alpha-p/q|<D/q^2\).
The equation on each open interval therefore persists by continuity
of the cuts and constancy of all labels. Right continuity treats
the endpoints.

The two realized orbits agree in their first D letters. At their
respective terminal angles z these letters determine which side of
every \(\{h\lambda\}\), \(1\le h<D\), contains z. Indeed the
sum of the last h letters minus h equals
\(-\lfloor z-h\lambda\rfloor\), and
\(\lfloor h\lambda\rfloor\) does not change between the slopes.
It follows that \(d_{i+D}=f(u_{i+D})\), and agreement persists.

## 3. Reading the endpoint defect

As in [SECTIONS §1](SECTIONS.md), the input at \(1-\alpha\) is
continuous. If its value is x then
\[
 f(1^-)=R_1(x),\quad f(0)=R_2(x),\qquad
                     2f(1^-)-f(0)\in\{-1,0,1\}.
\]
A nonpositive defect makes the first interior comparison
\(R_2(f(1^-))\le R_1(f(0))\). It propagates to every interior
cut, giving \(f(0)\le f(1^-)\), impossible by positivity.
Hence the defect is one, and the jumps are all downward or zero.

For clarity we check that the last \(3q\) sampled phases see both
endpoint intervals of every profile. Put \(e=|\delta|\).
The largest cyclic gap among the first q phases is at most
\(1/q+e\), by comparison with the rational grid. The next two
q-blocks shift that set by \(\delta\) and \(2\delta\).
The largest remaining gap is at most
\(\max(e,1/q-e)\) by subdividing the old gaps from one side.
For \(1\le h\le D\),
\[
   \|h\alpha\|\ge 1/q-De/q,\qquad
   \|h\alpha\|\ge e.
\]
The second inequality is best approximation by convergents. Thus every profile cell has length at least the largest
remaining gap. Every left-closed right-open cell is hit, including
either endpoint cell. Evaluating the linear relation at one date of
each endpoint type, doubling the left-limit equation and subtracting
the right-limit equation gives \(\sum_i a_i=0\).

The result excludes three distinct common-calendar two-tag paths
of span at most D through N, using their three positive distances.
It does not exclude a single path, and alone it leaves open the case
of two such paths.

## 4. Direct application to fourfold height ranges

Suppose three odd Collatz segments lie in \([s,4s)\), and write
their folded labels in \([2s,4s)\) as \(Y=cx\), \(c\in\{1,2\}\).
Suppose at every common date their three folded labels are distinct
and have span at most D. Assume \(s\gg D+1\) with sufficiently
large implied constant. Their windings in
\(2^bY'=3Y+c\) must agree, since the numerator differences
are at most \(3D+1\) while dividing by differing powers of two
cannot give labels this close. The range forces \(b\in\{1,2\}\).

For \(\alpha=\log_2 3-1\), assume
\(\|j\alpha\|\ge c_0 j^{-B}\). If \(s\ge C N^{B+1}\) with C
sufficiently large, the winding schedule through length N is a rotation
word. In fact the accumulated angular errors are nonnegative,
nondecreasing and at most \(N/(3s\log 2)\), less than half the
minimum spacing \(c_0 N^{-B}\) of the unperturbed breakpoints.
At most one date can have a floor raised. If there is such a date,
increasing the initial angle by the error there realizes every floor
at once. This includes date zero. A finite rotation word reverses
to another such word by choosing an interior intercept and reflecting
the terminal angle through zero. The backward distance recurrence of
SECTIONS §3 now contradicts the result above. In particular one may
take D growing as a sufficiently small constant times
\(s^{1/(B+1)^2}\), using \(N=O(D^{B+1})\).

## 5. Sparse distances at a fixed angle

Here specialize to \(\alpha=\log_2 3-1\). At any specified phase u,
the possible values of **all** the bounded profiles in \([1,D]\)
occupy
\[
    O\!\left(D\sqrt{\frac{\log\log(10D)}{\log(10D)}}\right)
\]
integers. This holds also locally, replacing D on the right by the
length H of any integer interval and counting profile values in that
interval. There is no upper bound on the sizes of the profiles in the
local assertion. The same estimate holds for endings of a prescribed
word of \(\lfloor\log_2 H/2\rfloor\) or more rotation letters,
allowing **all** initial integers.

Here are details for the last and strongest assertion. It is harmless
to use \(R_b\) on all integers. For a word of length m let F be its
composition in chronological order and write \(s=\sum b_i\).
Then \(F(x+3^m)=F(x)+2^s\). To count image points in a period of
length \(2^s\), use the threshold maps
\[
     P_b(j)=\left\lfloor\frac{3j+1}{2^b}\right\rfloor,\qquad
     R_b(x)\le j\quad\Longleftrightarrow\quad x\le P_b(j).
\]
Thus j occurs in the image exactly when the pair of thresholds
\(j-1,j\) remains distinct through the P maps in reverse order.

Choose j uniformly modulo \(2^s\) and let \(Z_i\) be the integer gap
after i reverse steps. Initially \(Z_0=1\). At a step of letter b,
conditionally on the binary digits exposed so far, the new gap rounds
\(3Z_i/2^b\) to either neighboring integer with its mean unchanged,
using deterministic rounding if already integral. Indeed the old
upper threshold has the form \(3^i k+c\) with k the unread binary
tail and c known. The next b bits give a uniform residue of three
times that threshold plus one modulo \(2^b\), and the next gap
uses only this residue and the old gap. This proves the description
by induction, including the asserted form at the next step.

The product \(L_i\) of the first i reverse multipliers \(3/2^b\)
lies in \([1/2,2]\) since every suffix of the original word has
total winding within one of its length times \(\log_2 3\).
Thus \(W_i=Z_i/L_i\) is a nonnegative martingale with increments
bounded by two. The conditional variance of an increment is bounded
below by a fixed positive constant except on deterministic steps.

Stop at the first zero, the first \(W_i\ge R\), or date m,
whichever comes first, with \(R\ge2\). The probability of reaching
R is at most \(1/R\). The expected number of nondeterministic steps
up to the stop is \(O(R)\), by summing the conditional variances
and using \(\mathbb E W_{\rm stop}^2\le(R+2)\mathbb E W_{\rm stop}=R+2\).
Before the stop, every deterministic step reduces the two-adic
valuation of the positive gap by at least one. Since \(Z_i<2R\)
there, each consecutive run of these steps has length \(O(\log R)\).
Hence the expected stopping time is \(O(R\log R)\), and
\[
       \Pr(Z_m>0)\ll R^{-1}+R\log R/m
                    \ll\sqrt{\log(2m)/m}
\]
by the choice \(R=\max(2,\sqrt{m/\log(2m)})\).
Take the last \(m=\lfloor\log_2 H/2\rfloor\) letters, so
\(2^s\le H\), and count complete periods and one more.
This proves the assertion for large H. Small H costs an absolute
constant. For a profile one can use an arbitrary number of past
rotation letters ending at u, since its recurrence holds everywhere.

For example, prescribe the final angle and consider the graph on
the integers with two integers connected when their positive distance
is an allowed bounded profile value at that angle. The degree into any
interval of H integers is at most twice the local bound above. The
estimate is a sparsity statement, not the exclusion of all edges.

## 6. A power saving for distances of actual two-tag pairs

Continue with \(\alpha=\log_2 3-1\). In a common backward schedule,
suppose two folded paths \(Y_t<Y'_t\) have differences \(d_t\le D\)
on dates 0 through N. Assume
\[
   2^{b_t}Y_t=3Y_{t+1}+c_t,\qquad
   2^{b_t}Y'_t=3Y'_{t+1}+c'_t,
\]
where the tags belong to \(\{1,2\}\) and give the low factors of
\(Y_{t+1},Y'_{t+1}\), respectively. Thus tag one means odd,
and tag two means two modulo four. The folded Collatz paths of
§4 satisfy these rules with time reversed.

The distance profile f from §2 must satisfy a further rule **at
every angle**. Define
\[
 b(u)=1+\lfloor u+\alpha\rfloor,\qquad
 e(u)=2^{b(u)} f(u)-3 f(\{u+\alpha\})\in\{-1,0,1\}.
\]
The rule is
\[
 b(u)=1\quad\Longrightarrow\quad
     (e(\{u-\alpha\}),e(u))\notin\{(1,-1),(-1,1)\}.               \tag{4}
\]
Indeed on the observed paths the error is \(c'_t-c_t\).
If \(b_t=1\), then \(c_t=2\) forces \(Y_t\) even, since
\(3Y_{t+1}+2\equiv0\pmod4\). Hence \(c_{t-1}=2\) as well.
The same holds on the other path. The two forbidden patterns
would switch the location of tag two, proving the rule
on observations \(M\le t<N\), since the profiles already agree
by \(1+(D-1)q+D<M\). The tests in (4) have cuts
among \(\{h\alpha\}\), \(-1\le h\le D\). With D replaced by
\(D+1\) in the gap argument of §3, all cells are still hit
by these \(3q\) observations.

At any specified phase u, the **entire collection** of values
of profiles satisfying (4) has at most
\[
              O(H^\kappa),\qquad
 \kappa=1-(1-\alpha)\log_3(9/7)<0.906
\]
elements in every integer interval of length H. The first label
and both tag sequences are unrestricted.

To prove it, the first m rounding errors of the distance starting
at u determine its residue modulo \(3^m\), by iterating the
definition and inverting powers of two modulo \(3^m\).
The m letters contain \((1-\alpha)m+O(1)\) ones. These are
isolated since \(\alpha>1/2\). Except possibly for the first
position each one tests a pair of errors disjoint from every
other such pair. Hence the number of allowed error words is at most
\[
                3^m(7/9)^{(1-\alpha)m+O(1)}.
\]
Take \(m=\lceil\log_3 H\rceil\).
This proves the bound. The rule for a long actual pair can be
used at any phase of its eventual profile, even if the future
dates needed to specify that many errors extend beyond N.

As one small example the constant distance one is impossible on
a long actual pair. Its errors are 1 at the twos and \(-1\) at the
ones. Condition (4) alone does not exclude every profile. For example
\[
 f(u)=
 \begin{cases}
 5&0\le u<2\alpha-1,\\
 4&2\alpha-1\le u<\alpha,\\
 3&\alpha\le u<1
 \end{cases}
\]
satisfies the rounded recurrence, as follows by splitting also at
\(1-\alpha\). For the two intervals at which \(b(u)=1\), the error
pairs of (4) are \((1,1)\) and \((0,-1)\), respectively.

## Finite verification

[FastSections.lean](FastSections.lean) verifies the swap inequalities,
sign propagation on the list of regular dates and the bounded-chain
argument producing the return. It also checks the two threshold rules,
the tag obstruction and recovery of distance residues from errors.
These finite lemmas use standard-library Lean. The angular
coding, profile construction, Diophantine step and martingale counting
are written proofs.
