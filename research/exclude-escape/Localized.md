# Clock and multiplicity estimates for disjoint sets of residuals

**Explore · PROPOSED written proof with named inputs.** This
is the localization needed for [Differentials](Differentials.md).
It permits looking for a bad approximation at a scale depending
on the sampled residual. An $o(1)$ error for the entire law
at each individual scale would not suffice.

Use the notation of [Shape](Shape.md), with a fixed positive
odd target b prime to three. Write $w>0$ for a real log scale,
$x=\lfloor2^{w+v}\rfloor$ for uniform $0\le v<1$,
$$
 z(x)=\log_2 x+\gamma q_b(x)-\ell_b(x),\qquad
           Z_w=w+v+\gamma q_b(x)-\ell_b(x).
$$
Use only first visits to b. Denote the density of $Z_w$ on
visits (mass retained) by $D_w$. It counts preimages except
on a null set and $|Z_w-z(x)|\ll 2^{-w}$. Write
$\lambda=\lambda_b$ for the natural limiting measure, and
$P_w$ for probability in the experiment including misses.
An event involving $z(x),Z_w,q_b(x)$ implicitly requires a hit.

Take integers $j\to\infty$, $m=2^j$,
$b_j=2^{-m^{.66}}$ and Borel sets $A_j$ such that
$V_{b_j}(A_j)$ are pairwise disjoint over j.
Use $A_j(t)=V_{t b_j}(A_j)$ for $0<t\le1$,
$A_j(0)=A_j$. The following bounds can use any fixed
fractions of these widths in increasing order. Constants
are independent of the sets.

## 1. Local point counts

For integer $w\asymp m$, write
$D_w^+=D_w+D_{w+1}$. For the indicated j let
$A=A_j(t)$, $A^+=A_j(t')$, $0\le t<t'\le1$.
Fix $K=4$. For all sufficiently large j we have
$$
 \begin{split}
    \int_A D_w^+ &\le C\lambda(A^+)+O_K(m^{-K}),\\
    \int_{A\cap\{D_w^+<\epsilon\sqrt w\}}D_w^+
         &\le C\epsilon\lambda(A^+)+O_K(m^{-K})
                                      \qquad(0<\epsilon\le1).      \tag{1}
 \end{split}
$$
The implied error constants and onset may depend on the
scale comparison constants in $w\asymp m$ and chosen
buffer fractions. C can be absolute.

For the first assertion use [rapid smooth sampling (3)][rapid]
on the log residual, which differs from the log cost in that
reference by a fixed sign, translation and change of log
base. Majorize the harmonic weights of one octave by a
fixed sum of smooth positive source weights at comparable
scales. One may use finitely many overlapping rescalings
of a single smooth bump positive on a closed subinterval
of $(1,2)$. The test of A can be majorized by a Lipschitz
test on z equal to one within $2^{-m^{.7}}$ of A, zero
outside twice that distance and of Lipschitz constant
$2^{m^{.7}}$. This gives the bound, also for any real
$w\gg m^{.8}$ with the same main constant.

For the second assertion use a smaller
$M=\lfloor c w\rfloor$, $L=\lceil\sqrt M\rceil$,
$h=\lfloor M/3\rfloor$, with c sufficiently small for this fixed K. Use the early partners of [Octave (1)][octave],
with indices $|k|\le L$, at absolute date h, offset zero
and the following choice of fixed dates. Use both octaves
in $D_w^+$. For a sample with unrounded value X in
$[2^w,2^{w+1})$ take $j_k=\lfloor\gamma k\rfloor$,
and on the next octave take $j_k=\lceil\gamma k\rceil$.
Use
$$
      x_k=\lfloor3^k2^{-j_k}X\rfloor
$$
at date $j_k$ with grade k. Thus every $x_k$ and its
unrounded launch are in the **two** source octaves,
even though within each octave the date list is
independent of the phase. Let N count the partners
agreeing with arm zero in effective grade and physical
state at h. Every such partner on a hit gives a preimage
in $D_w^+$: all states up to meeting exceed b by halving,
and times and grades add in the common calendar.
Distinct k give distinct unrounded launches by irrationality.

For either fixed date list, write $X=x+u$, $0\le u<1$.
N is periodic in x of period $3^L2^h$ with u held fixed.
In the model with x uniform modulo that period we have
$$
                       \mathbb E\,(\sqrt M/N)^2\ll1 .               \tag{2}
$$

Indeed use [Octave §§1–3][octave] **in the residue
experiment** there, which works for each u and either
list. Both lists have $j_0=0$, $|j_k-\gamma k|\le1$.
At negative initial dates with $k=-a$, $J=-j_k$,
the initial residue modulo $2^J$ is
$\lfloor 2^J((x\bmod 3^a)+u)/3^a\rfloor\bmod 2^J$;
the ratio $2^J/3^a$ is in $[1/2,2]$. Thus before
revealing the ternary residue each negative-date prefix
is dominated by an absolute multiple of the fair law.
The common odd slope and the deterministic centering
$k-j_k/2=\mu k+O(1)$ hold for either choice, and at
positive dates the residual calculation in Octave §2
uses exactly $3^k2^{-j_k}(x+u)$ with these dates.
These are all the date and rounding inputs in its
three-arm bound and iteration, with length parameter
M in place of m. This proves (2) uniformly. Using a
single source octave and splitting by the rotating
date list instead would require an additional local
source estimate below.

Under the uniform law on either **whole** integer octave
conditional on any one residue modulo $3^L2^h$,
$$
     \Pr(x\to b,\ z(x)\in V_{2^{-m^{.7}}}(A))
                   \le C\lambda(A^+)+O(m^{-K-2}).                 \tag{3}
$$
Use the progression method of [Exact §1][exact] with
[local progression laws (1)][prog]. The first h steps
have fixed parity word on this residue and give an
arithmetic progression of spacing $3^{L+Q_h}$ in a
translated octave of length $U=2^{w'-h}3^{Q_h}$, where
$w'=w$ or $w+1$. The translation is at most $(3/2)^h$.
Fix c sufficiently small that the odd modulus lies
within the allowed power of U at precision $K+2$.
After another $\lfloor(\log_2 U)/4\rfloor$ steps the
endpoint comparison to unrestricted integers in the
translated interval costs $O(m^{-K-2})$. All these
segments stay exponentially high in w by halving,
on both laws, so their log costs are exponentially
small. Thus use the endpoint test of hitting b with
z in a slightly larger neighborhood of A, and go back
to the unrestricted inputs by enlarging it once more.
The smooth upper bound above applies. Boundary rounding
is exponentially small. This argument uses no hypothesis
on periodicity of b, since first visits before the
comparison endpoints are impossible here.

For the integral in (1) on low counts, sample both
harmonic octaves, bounding each by an absolute multiple
of uniform weights in the unrounded variable X.
The low-count event on hits implies $N<\epsilon\sqrt w$.
Apply (3) at each residue, noting that each has at most
twice uniform weight. Then use (2) with u integrated
to bound the residue probability of low N by
$O((w/M)\epsilon^2)$. Since c is fixed this gives (1).

## 2. Comparing a smoothed law to these counts

For fixed $C_0>0$ put $r_w=C_0 2^{-w+w^{1/4}}$, and let
$B_{r_w}$ be the unit-mass symmetric box of radius $r_w$.
Then
$$
         \big\|(\lambda*B_{r_w}-C D_w)_+\big\|_1
                                =O_{C_0}(w^{-1/5}) .               \tag{4}
$$
Indeed test against any measurable function in $[0,1]$.
The convolution on the test costs Lipschitz constant
$O(1/r_w)$, so [rapid smooth sampling (3)][rapid] gives
the average with one fixed smooth probability bump inside
the octave up to $O(w^{-2})$. Bound this nonnegative
average by a constant times the harmonic octave average.
Replacing the log locations by $Z_w$ costs
$O(2^{-w}/r_w)$ in addition to the exponentially small
weight error.

Finally
$$
         \sup_{|l|\le C_1 r_w}
                   \|D_w(\cdot+l)-D_w\|_1=O_{C_0,C_1}(w^{-1/5})   \tag{5}
$$
for every fixed $C_1$, also with $D_w^+$.
This is the bound in the proof of [Maxwell (2)][max]:
the source displacement is $O(2^{w^{1/4}})$ integers,
and the mixed-family estimate there up to date
$\lfloor w/3\rfloor$ costs $O((1+w^{1/4})/\sqrt w)$
plus negligible seam and period errors. Integrate (5)
to unsmooth, proving (4).

In a grid of mesh $l_w=2^{-w+w^{1/4}}$ let $\bar D$
be the average of $D_w^+$ on each cell. Then
$\|\bar D-D_w^+\|_1=O(w^{-1/5})$ by averaging the
translation errors in (5). Call a cell good if
$\bar D\ge\epsilon\sqrt w$ there or on at least one of
its two neighbors. The good cells meeting
A have total length at most
$$
        \frac{C\lambda(A^+)+O(m^{-4})}{\epsilon\sqrt w}           \tag{6}
$$
by (1), allowing a factor of three. Inside A the bad cells have total $\lambda$ mass
$$
                         \ll \epsilon\lambda(A^+)+O(m^{-1/5}).    \tag{7}
$$
For (7), smooth each of the sampled locations by
$B_{l_w}$. The smoothed mass from bad cells remains
inside cells with $\bar D<\epsilon\sqrt w$. By (4)
we can bound it by $C D_w$ up to total $O(w^{-1/5})$.
Where $D_w^+<2\epsilon\sqrt w$ use (1), and elsewhere
use $D_w^+\le2|D_w^+-\bar D|$. In these uses allow a
fixed intermediate buffer smaller than $A^+$ for the
displaced locations. The same argument permits enlarging
the **original bad region** by $o(l_w)$ if we call the
cells within two steps of a high average good. In all
these statements the main constants are independent of
the fixed proportionality $w/m$, while error constants
may depend on it.

## 3. Clock estimates localized at a selectable spatial scale

For $w=m$ or $m+1$, fixed $0<\delta<1/10$, set
$$
                 t_*=\lfloor(1-2\delta)m/\mu\rfloor .
$$
Given $B\ge1$ consider the two exceptional inequalities
$$
 \begin{aligned}
    |q_b(x)-m/(2\mu)|&>B\sqrt m,\\
    |q_b(x)-m/(2\mu)
        -(Q_{t_*}(x)-t_*/2)/\mu|&>B\sqrt{\delta m}.
 \end{aligned}                                                     \tag{8}
$$
There are nonnegative errors $e_j$ with $\sum_j e_j<\infty$
such that
$$
    P_w\{Z_w\in A,\ \text{at least one of (8)}\}
               \le C B^{-2}\lambda(A^+)+e_j .                    \tag{9}
$$
C is independent of $B,\delta$ and the sets. Error tails
may depend on the fixed choices. For this summability,
disjointness of the **buffered** sets is important.
A global central limit assertion would not supply (9)
on selected small sets.

We give the proof, using the stopped replacement of
[Center §§2–3][center] and [Gauge §§2–4][gauge], with
[Transfer (9)][transfer]. We work in log base two. At
a scale w take a fair walk of heights with increments
$-1+\gamma e$, $e=0,1$ equally likely, until first
reaching a lower level $H=m^{.8}$ or below. Write S
for that date, $H'$ for the final height and $A_l$ for
the fair odd count through date l, extending the tape
if needed. Thus
$$
        H-1\le H'\le H,\qquad H'=w-S+\gamma A_S.
$$
Draw a fresh bottom sample y at $H'$ with the harmonic
octave law **conditional on this tape**. Outside probability
$O(m^{-4})$ the original and bottom experiments can be
coupled so that membership of the visiting set agrees and
on hits we have
$$
 \begin{split}
  q_b(x)&=A_S+q_b(y),\qquad
  \ell_b(x)=S+\ell_b(y),\\
  |z(x)-z(y)|&\le 2^{-H/3},\qquad
  |Q_{t_*}(x)-A_{t_*}|\le \lceil m^{1/3}\rceil .                 \tag{10}
 \end{split}
$$

Here are details of this use of the comparison. Keep the
relative octave phase in cells of width at most $2^{-H/2}$
and at least half that. Keep as the mark the visit indicator
and both exact clocks on hits. In the one-step comparison
at scale $u>H$, conditional on a phase cell, the physical
interval has length $\asymp 2^{u-H/2}$. Erasing the odd
branch's class modulo three at any subsequent date h
with
$m^{1/4}\le h\le(u-H/2)/100$
costs $O(m^{-10})$ on the joint endpoint and grade at
h. Indeed this is the block comparison of Gauge §3 on
blocks of length $2^{4h}$ with the rapid trit estimate and
the same rounding bounds. All these comparison segments
remain above b by halving. The endpoint and grade determine
the visit mark with both clocks, since the earlier raw
duration is fixed.

First substitute fair steps up to date
$t_*-\lceil m^{1/3}\rceil$, using $h=\lceil m^{1/3}\rceil-1$
in the comparison and keeping the actual grade at $t_*$.
Stop the substitution instead at an early crossing of H,
which costs $O(\exp(-c_\delta m))$ by maximal concentration
for the fair walk. After successful comparison the grade at
$t_*$ differs from the prefix count by at most
$\lceil m^{1/3}\rceil$. Compare the mark alone for the
remaining steps until H, as in Gauge §3. The sum of one-step
costs is $O(m^{-4})$ by negative drift and bounded overshoot.

These comparisons are implemented by maximal coupling
first for the mark and grade, then for the mark alone
conditional on the fair prefix. The extended fair tape
changes that prefix count through $t_*$ by at most the
same nonnegative allowance. The initial cell is uniform,
so at the bottom, given the entire tape, the averaged
fresh sample retains its stated law. The two clock equations
and the common cell give the real distance bound, allowing
rounding at both ends. No assertion is being made about
a true orbit landing at y.

At the fair stopping date,
$$
 q_b(x)-m/(2\mu)
   =\frac{A_S-S/2}{\mu}
            +q_b(y)-\frac{H'}{2\mu}+O(1).                        \tag{11}
$$
With failure probability $O(B^{-2})$, the fair centered
counts through S, and the increment from $t_*$ through S,
are bounded respectively by
$\mu B\sqrt m/3,\ \mu B\sqrt{\delta m}/3$ in absolute
value. Indeed $t_*\le S\le t_*+4\delta m/\mu$ except for
exponentially small failure at fixed $\delta$, by the
bounded-increment estimates. Apply the maximal second
moment bound through the two respective time windows.
Given any fair tape, the probability of a bottom hit
with z inside the buffer needed in (10) is bounded by
$C\lambda(A^+)+O(m^{-4})$ by the first smooth bound
in §1 at height $H'$. This accounts for the first
term in (9). It remains to show summability over j of
$$
 \sup_{H-1\le u\le H}
       P_u\{ z(y)\in A_j(t''),\
                     |q_b(y)-u/(2\mu)|>j\sqrt H\},                \tag{12}
$$
where $t<t''<t'$. Indeed $j\sqrt H=o(\sqrt m)$, also
$o(\sqrt{\delta m})$ at fixed $\delta$.

## 4. Summing (12) by nested comparisons

Put $H_j=2^{.8j}$. For a finite top index K start a
comparison at log height $H_K$, and go successively down
to the first fair crossing of each $H_i$, $i=K-1,K-2,\ldots$.
Denote the actual fair height there by $h_i\in[H_i-1,H_i]$,
including $h_K=H_K$. Use also shifts
$l\in\{-1,0,1,2\}$, replacing **all** levels and starting
heights by their translates by l. The law of $h_i+l$
is thereby exactly the translate of the original height
law. We do not need simultaneous sample coupling between
different l.

Within one such experiment couple harmonic samples $y_i$
at these heights by the mark comparison just proved, omitting
the $Q_{t_*}$ requirement. The estimates apply also between
successive levels, since they only use a lower bound on
the physical cell length, and the higher height is now a
bounded multiple of the lower one. At each transition
($i$ to $i-1$) we have the height and both clock relations
and phase error at most $2^{-H_{i-1}/4}$ except on
probability $O(H_i^{-4})$. This is the kernel composition
in Gauge §3: conditional on **all** previous fair tapes
the current sample is fresh at its height, so one can
attach the next comparison using its conditional law
given that sample. This retains the marginal fresh law
given the tapes down to each level.

For (12) at $H=H_j$, the possible log intervals
$[u,u+1)$ all lie in $[H_j-1,H_j+1)$. For every
$h_j\in[H_j-1,H_j]$ this range is covered by
$[h_j+l,h_j+l+1)$ over the four l. The uniform
log weights on the latter intervals thus dominate
those on the former after summation, including after
taking the integer part of the unrounded launch.

The centers in (12) change by at most an absolute
constant. Hence the supremum in (12) is bounded by
the sum over l of the probabilities with the samples
$y_j$, using threshold $j\sqrt{H_j}/2$ and center
$(h_j+l)/(2\mu)$. Here we used the same distribution
of the **unshifted** height in these four integrations.

Fix l. The probability that any transition above j
fails is $O(H_j^{-4})$, summable over j. On all successes
above j, the residual event in (12) at $y_j$ implies
that $y_K$ hits b with $z(y_K)\in A_j(1)$ for large j,
since the accumulated phase errors are $o(b_j)$.
These latter events are disjoint over j. Thus, apart
from the summed errors, the sum of the probabilities
in question for $J\le j\le K$ is bounded by the
probability of **any** exceptional clock at those
indices.

That probability tends to zero as $J\to\infty$ uniformly
in the top K. To check this, first fix a lower index
$I<J$ and continue all comparisons through I. The
probability of any failure above I is $O(H_I^{-4})$.
Except with probability $o_{I\to\infty}(1)$ uniformly
in K the fair centered grade on each step down from
level i is also at most $\sqrt{i H_i}$ in absolute
value. Indeed the fair duration exceeds a fixed large
multiple of $H_i$ with exponentially small probability,
and maximal bounded-difference concentration then gives
$O(e^{-c i})$ for the grade exception. At the bottom
level I there are just finitely many possible y on hits,
so their first-hit grades are bounded in terms of I and b.
Summing (11) with the exact height centers from level j
to I now bounds the deviation at j by
$O_{I,b}(1)+O(\sqrt{j H_j})$, less than $j\sqrt{H_j}/2$
for all sufficiently large j depending on I. Let J
grow, then I. This proves summability of (12) by the
uniform bound on the tails of its finite sums. It
finishes (9). In particular the error tails in (9)
tend to zero uniformly over the disjoint buffered
families, since the only family-dependent step of
the error estimate used their disjointness.

[rapid]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/UNTRIMMED_RENYI_ENERGY.md
[octave]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/OCTAVE.md
[exact]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/EXACT.md
[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[center]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/CENTER.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
