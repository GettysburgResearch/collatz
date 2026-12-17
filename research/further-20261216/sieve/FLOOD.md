# A subpower bound on the logarithm of the record mass suffices

**Proposed conditional theorem.** We use [Shadow](SHADOW.md),
[Polynomial](../bands/POLYNOMIAL.md), [Raw](../bands/RAW.md),
[Dual](../bands/DUAL.md), [Thermal](../inverse/THERMAL.md),
[Weighted](../inverse/WEIGHTED.md), [Fisher](../inverse/FISHER.md),
and their research inputs. These include the entropy limit
arguments of [Clocks][clocks] and [Pressure][pressure], and the
number-theoretic hypotheses in the indicated proofs. In particular
Shadow uses the rational Subspace Theorem argument of Cuts. We
do not verify the external arithmetic results here.

## 1. Statement

Use the critical transfer in Thermal at $p=1/3$. All logs are
binary. With $\gamma=\log 3$, set
$$
 T(X)=(3^e X+e)/2,\quad e=X\bmod 2,\quad
 D_t=t-\gamma q_t,\quad w(t,q)=(2/3)^{t-q},
$$
where $q_t$ counts the odd departures. A record at t requires
$D_t>D_s$ at each earlier $0\le s<t$, and includes the empty
record at time zero. For signed integer terminals y write
$$
 F_t(y)=\sum_{T^t X=y,\ \mathrm{record}} w(t,q_t),\qquad
 L(g)=\sup_y\sum_{t\ge0}
        \sum_{T^t X=y,\ \mathrm{record},\ |D_t-g|\le1} w(t,q_t),
 \qquad
 \Lambda(m)=\log(1+\max_{0\le g\le m}L(g))
$$
with integer scales. The assertion is
$$
 \boxed{\quad
 \Lambda(m)\ll_\epsilon (m+2)^\epsilon\ \text{for every }\epsilon>0
       \quad\Longrightarrow\quad \sup_g L(g)<\infty .
 \quad}                                                          \tag{1}
$$
Thus even growth like $\exp((\log(m+2))^{100})$ of the actual
record counts with weights would suffice. The hypothesis is
equivalent to the same subpower bounds on
$\log(1+\max_{t\le m}\|F_t\|_\infty)$. For one direction sum
over scales and for the other truncate the length sum at a large
constant times $g+1$ by [Ladders §1](../inverse/LADDERS.md).

Under (1)'s hypothesis we get all the conclusions of Polynomial,
including
$$
                   \|F_{N+1}-F_N\|_\infty\ll_A (N+2)^{-A}        \tag{2}
$$
for every A. In particular the critical series of [Atoms (2)][atoms]
diverges and there is no positive finite fixed measure with an
atom at the critical parameter. We **do not prove** the hypothesis
of (1). The subexponential bound $\Lambda(m)=o(m)$ from the cited
inverse pressure estimates is insufficient for our argument.

We record an unconditional intermediate assertion in §3. If a
normalized increment is large, the corresponding Fourier expansion
admits a law that has a positive power of the horizon in expected
jump count. The choice of law will be important.

## 2. Failure and a single law for all prefixes

Use
$$
              U_N=\max_{0\le t\le N}\|F_t\|_\infty .
$$
It suffices to exclude a sequence with $N\to\infty$,
$$
              |F_{N+1}(y)-F_N(y)|\ge U_N (N+2)^{-C}             \tag{3}
$$
for a fixed C and some y. Indeed excluding such sequences first
bounds $U_N$ using $C=2$ and the convergent product of
$1+(N+2)^{-2}$. It then gives (2), from which the conclusions in
§1 follow by Thermal §1 and [Tilt §§4–5](../inverse/TILT.md).

Use the clock and notation of Thermal §§1–2 and the choice of b
in Polynomial §2. In particular
$$
 d=38/5,\qquad u=d/(d-1),\qquad
         \mathbb E_\pi\log Q_t<(u/2)\mathbb E_\pi\log d_t .      \tag{4}
$$
Take b also large enough for Raw including its (16) with
$\epsilon=1$. With $M=2^b$ the clock t of b bits records the
grade of the final pair and the grade in the preceding bits.
Its iid law is $\pi$, $Q_t=3^{\mathrm{grade}}$, $d_t$ counts
the choices for the preceding bits, and
$\Phi_t(x)=\mathbb E(e(D(w)x)\mid t)$ for the numerator digit
$D(w)$ of Raw. Here $e(z)=\exp(2\pi i z)$ when used on a
phase. Write $N=m+bn$ with $n\asymp N$ and $bn\le c m$
for the small absolute c of Thermal. Keep its measure $\nu$
on the weighted m-step record origins at y with
$D_m\ge\gamma(bn+1)$. Every earlier continuation used here
preserves the record. The discarded part of the increment is
exponentially small, as in Thermal (3).

Write $\mathbf t$ for all n ordinary clocks. As in Thermal (5)
let $D(\mathbf t)$ be the integral against $\nu$ of the conditional
trit density difference $g^+-g^-$, and $A(\mathbf t)$ the same
expression with a sum. The plus branch includes the extra
innermost bit. By (3),
$$
   Z_*=\mathbb E_{\pi^n}|D(\mathbf t)|\ge U_N(n+2)^{-O(1)} ,
                  \qquad |D(\mathbf t)|\le A(\mathbf t).
$$
Give the clocks probability proportional to $\pi^n|D(\mathbf t)|$.
Given them sample an actual word from A as in Thermal §4.
The resulting full word $\mathcal W$, including its branch,
obeys
$$
       H(\mathcal W)+\mathbb E\log w(\mathcal W)\ge\log Z_* .     \tag{5}
$$
Indeed its conditional contributions to A are
$w(\mathcal W)/\pi^n(\mathbf t)$ as there, and the branch
and word determine the clocks. This part of the sampling uses
no bound on the growth of the $F_t$.

We specify a different way of sampling the Fourier labels.
For $0\le s\le n$ let $\nu_s^{\mathbf t_{\ge s}}$ be the
origin measure obtained by prepending to the m-step suffix
the ordinary blocks from s through $n-1$ with those clocks
fixed, dividing each block word's weight by its clock probability.
This uses no innermost extra bit. In particular $\nu_n=\nu$, and
$$
       \mathbb E_{\pi^{n-s}}\nu_s^{\mathbf t_{\ge s}}(1)
                         \le\|F_{m+b(n-s)}\|_\infty\le U_N,        \tag{6}
$$
where evaluation at 1 means total mass.

For fixed clocks expand $D(\mathbf t)$ in the two nontrivial
characters from the initial bit, then continue the Fourier
expansion block by block. At a prefix of s ordinary blocks the
remaining factor is
$\widehat{\nu_s^{\mathbf t_{\ge s}}}(M x_s)$, and the preceding
factors have absolute values $p$ and
$|\Phi_{t_i}(x_{i+1})|$ for $i<s$, with
$$
     x_0=\pm1/3,\qquad Q_{t_i}x_{i+1}=M x_i+a_i,\qquad
                         -1/2<x_i\le1/2 .
$$
Indeed, at a fixed digit $D(w)$ and an entering character
$\alpha$, summing $e(\theta(M Y-D(w)))$ over $Q_t\theta=\alpha$
in the trit character group gives the inverse character on
the legal class multiplied by $Q_t$, zero elsewhere. Averaging
the digits and taking $\alpha=M x_i$ gives the stated masks,
possibly conjugated. The two initial coefficients have magnitude
p since the initial difference is $p(3\,1_{\{Y\equiv2\bmod3\}}-1)$.
Multiplication by M permutes the two nontrivial characters there.

At each expansion, including the first, take the child with
probability proportional to the absolute value of its **whole
remaining term**, with the later clocks still fixed. That is,
for a later expansion use the next mask times the next remaining
Fourier factor in absolute value. The sum of the absolute child
terms dominates the absolute parent by the triangle inequality.
All sampled parent terms are nonzero. Hence the probability of
any full clock string and label prefix through s is at most
$$
  Z_*^{-1}\pi^n(\mathbf t)
   \prod_{i<s}|\Phi_{t_i}(x_{i+1})|\,
       |\widehat{\nu_s^{\mathbf t_{\ge s}}}(M x_s)| .             \tag{7}
$$
We dropped the factor p. For $s<n$ sum this bound over later
clocks using (6).

Write $\mathcal H_s$ for the entropy of the prefix labels
including the initial sign given just the first s clocks,
$D_s^*$ for the marginal clock divergence at these s dates,
and
$$
          W_s=\mathbb E\sum_{i<s}-\log|\Phi_{t_i}(x_{i+1})|.
$$
Taking logs and expectations in the marginal bound yields
$$
            \mathcal H_s-D_s^*-W_s\ge -O(\log(n+2))
                            \qquad(0\le s\le n).                 \tag{8}
$$
This also holds at n by the mass bound. Crucially, (8) holds
for **one law at all prefixes**. It persists when conditioning
that law on any event of probability at least $1/2$, with
at most one extra bit on the right since the marginal probability
bounds double at most. At the full length, without conditioning,
put $\mathcal H=\mathcal H_n,\ W=W_n$ and
$V=\mathbb E\log|\widehat\nu(Mx_n)|$. Then (7) gives
$$
                  \mathcal H-D_n^*-W+V\ge\log Z_* .              \tag{9}
$$


## 3. A power of the horizon in expected jumps

Set $J_s=1+\#\{0\le i<s:a_i\ne0\}$ and $B_s=\mathbb E J_s$.
The initial one counts the first-bit jump. Let $K_s$ be the
sum of the causal clock divergences conditioning on all clocks
and labels before the current date, including the initial sign.
All the following preliminary estimates hold also in the
conditioned version of (8). Uniformly for $n/3\le s\le n$,
$$
 \begin{split}
   \log(n+2)&=o(B_s),\qquad K_s+W_s=O(B_s),\\
    \mathbb E\sum_{\rm items}\log(2+h)&=O(B_s).
 \end{split}                                                       \tag{10}
$$
Items here are one jump with its h following zero labels,
cut off at s. These are exactly the deductions for Thermal (8).
For clarity, in chronological order
$\mathcal H_s-D_s^*$ is the sum of the causal label entropies
minus $K_s$, with bounded initial entropy. Use [Gaps (11)][gaps]
with a small coefficient on $K_s$ to get
$K_s+W_s\ll B_s+\log(n+2)$, then Gaps (3) for the item estimate
with the same logarithmic addition. The initial phase is the
fixed nonzero trit character of order three up to sign. Use
the elementary derivation
of Thermal (8a). On a regular gap after a jump at date j,
the denominator of the entering nonzero phase is at most
$3^{1+b(j+1)}$ and the gap expands it at positive exponential
rate. Hence $h=O(j+2)$ and the increase of $\log^2(t+3)$ across
that item is $O(\log(2+h))$. On irregular gaps the total
expected length is $O(B_s+K_s)$ by Gaps (6). Telescoping
gives $\log^2(n+2)\ll B_s+\log(n+2)$. This proves (10),
including uniformity by testing any sequence
of the indicated s.

In the unconditioned sampling, $B=B_n$ satisfies
$$
                   \liminf\frac{\log B}{\log n}>0 .              \tag{11}
$$
If false pass to a sequence with $B=n^{o(1)}$. Condition on
$J_n\le2B$, an event of probability at least $1/2$, and use
the conditioned quantities until the end of this paragraph.
Choose $n/3\le s\le2n/3$ so that the expected number of
ordinary jumps among the last $\lceil s^{3/4}\rceil$ dates
of this prefix is $O(n^{-1/4+o(1)})$. This follows by averaging
s, using the deterministic bound on $J_n$. The entropy of the
labels of these last dates is $o(1)$. Indeed if the mean count
is z, the entropy of the indicators is at most
$z\log(e n/z)$ by concavity, using Euler's number in this
formula, and the nonzero labels cost $O_b(z)$ more.
Apply Shadow §1 with just the interval of length s, allowing
terminal omission, and normalization $B_s$ from (10).
Its number of jumps is uniformly $s^{o(1)}$. The supplied
data, including the omitted labels, cost $o(B_s)$.
After supplying these, chronological exposure has no label
cost except the bounded initial sign. The sum of clock
divergences can only increase under the extra conditioning.
Thus $\mathcal H_s-D_s^*\le-K_s+o(B_s)$. By (8) and (10)
we obtain $K_s+W_s=o(B_s)$, contradicting Raw (16) applied
to this prefix, since its ordinary expected jump count is
$B_s-1$. All phases stay nonzero by the trit denominator
argument of Thermal. This proves (11).

From now on use the original sampling and the growth hypothesis
of (1). In particular $\log U_N=o(B)$, and any fixed positive
power of n sufficiently small compared with the lower limit
in (11) is $o(B)$.

## 4. Power costs in the kernel and in physical partitions

We use two consequences of the hypothesis. First, for any
$0<\alpha<1$, the weighted sum in Thermal (6) for a partition
into physical lengths $u_j$ has the upper bound
$$
                2^{-c\sum_{\rm selected}u_j
                                  +C_\alpha\sum_j(2+u_j)^\alpha}.
                                                                    \tag{12}
$$
The atypicality test has a fixed tolerance and fixed b. The
exponential estimate on a single long atypical record in
Thermal §3 is independent of its polynomial hypothesis.
For the ordinary strings of whole record pieces remaining
inside a partition interval use the assumed upper bound
on $F_t$ for $t\le u_j$ in place of the polynomial one.
The removed pieces have the same exponential tail and bounded
overhead per boundary as in that proof. This proves (12)
with constants depending also on the tolerance.

Next, take a list of l prescribed disjoint nonempty intervals
I of the ordinary lift labels, their progression P of
[Dual §7](../bands/DUAL.md), and
$$
     Q=3\prod_{i<n}Q_{t_i},\qquad D=\log(Q/|P|),\qquad
              Mx_n\equiv v/Q\pmod1 .
$$
Here I specifies actual labels and E denotes the set of
admissible frequency residues with these prescriptions.
Conditional on the clocks, v determines the labels. By
the first-bit convention of Thermal and Dual, the same
kernel and test apply with the indicated extra factor three.
For every $\epsilon>0$ and $0<\alpha<1$,
$$
 \log\sum_{v\in E}|\widehat\nu(v/Q)|^d
       \le \epsilon D+
         C_{\epsilon,\alpha}
              \left((m+2)^\alpha+\sum_I(2+|I|)^\alpha\right).     \tag{13}
$$
We give the change to Weighted §§5–6. In Fisher (1) the
last bound may be replaced by
$$
       \sum_{\rm gaps}(1+g)^\alpha
         \le \eta D+C_{\eta,\alpha}(1+l)
                       +C_\alpha\sum_a(1+\log R_a)^\alpha         \tag{14}
$$
with $R_a$ the lengths of the box generators. In fact the
excluded gaps at the start of Fisher §5 already have the
total-length bound there. For the remaining gaps sum the
count in that section at $k=1,2,4,\ldots$ with weight
$k^\alpha$. Each generator of log length h costs
$O_\alpha(1+h^\alpha)$ by summing $k^\alpha$ below h and
$h k^{\alpha-1}$ above. The error weights $k^{\alpha-1}$
are summable too. Adjust the small coefficient for the
excluded gaps.

Apply Weighted §5 at power six, keeping its explicit
$\Lambda$ costs for complementary gaps and the last segment.
Their log costs, including the logarithmic side charges of
[Ladders](../inverse/LADDERS.md), are bounded respectively
by $C_\alpha(1+g)^\alpha$ and $C_\alpha(m+2)^\alpha$.
Selected segments still give the full exponent up to an
arbitrarily small error by Weighted (3). Apply (14) with
$\eta$ sufficiently small, using $\log R_a\le b|I|$.
The positive kernel gives (13) at power six after canceling
the index term, as in Weighted (7). Increase the exponent to
d using $|\widehat\nu|\le U_N$ and the subpower bound on
$\log U_N$ with $m\asymp N$. This proves (13).

## 5. Longer markings in item order

We describe the estimates with an inner limit $n\to\infty$ at
fixed auxiliary parameters. Use a small fixed $0<\beta<1/1000$
below the lower limit in (11), and a large fixed integer H.
A large item has $h\ge H$. For each such j mark the interval of
$$
                      l_j=\lceil(1+h_j)^\beta\rceil
$$
items ending at j, truncated at the beginning. As in
[Cuts §2][cuts], partition the union into pieces by taking
at the first uncovered marked item u the largest untruncated
length P of any candidate covering u. Select the rightmost
endpoint j among those covering u with length at least $P/2$.
Take the piece from u to j and continue.

Here are the size estimates, with constants allowed to depend
on $\beta$. For successive selected pieces write $P_i$ for
these maxima and $m_i$ for their sizes in items. One has
$$
         \sum_i P_i\ll J_n+(n+2)^\beta .                         \tag{15}
$$
Indeed the next candidate of maximum length ends no farther
right than the next selected endpoint. If it covers the
previous u, its length is below half the previous maximum
by the rightmost rule. Otherwise its length is bounded by
$m_i+m_{i+1}$ since there are no candidates crossing an
unmarked item. Sum the resulting geometric inequality, using
$P_1\le1+(n+2)^\beta$ when the list is nonempty.
For any large item inside a piece its candidate length is
at most P, since a longer one would cover u. Thus a piece
ending in h zeros has
$$
 m_i\le P_i\ll(1+h)^\beta,\qquad
      h\le L_i\le C_\beta (1+h)^{1+\beta} ,                       \tag{16}
$$
where $L_i$ is its length in ordinary clock dates. If the
initial sign belongs to a piece, omit that one extra date in
measuring and prescribing ordinary intervals. In particular
$L_i\to\infty$ uniformly as H increases, and for large H the
last $\lceil L_i^{3/4}\rceil$ labels of each are zero.

For $0<\alpha<\beta/(1+\beta)$, (15)–(16) give
$$
 \lim_{H\to\infty}\limsup_{n\to\infty}
       B^{-1}\mathbb E\sum_i(2+L_i)^\alpha=0,\qquad
           \mathbb E\#\{\text{pieces}\}\ll B H^{-\beta}
                                  \quad(n\text{ large}).          \tag{17}
$$
For the first estimate divide each cost by its $P_i$
and use $(1+H)^{\alpha(1+\beta)-\beta}$ as a bound up
to a constant. In both estimates use (11).
The positions of the marked pieces cost $o_H(B)$ bits in
entropy, where this means the iterated limit in (17).
For each give its length at log cost. An unmarked stretch
of m items has physical length at most $m(H+1)$, so it
costs $O(1+\log H+\log(1+m))$ bits. Use (17), (10) and
$\log(1+m)\le\eta m+C_\eta$ with arbitrary fixed $\eta$.
One extra end count or the initial item convention costs
$O(\log(n+2))$.

The jump count on a piece is at most $L_i^{2\beta}$ for
large H. By Shadow (2), the marked labels can be made
causally predictable with side data of entropy as small
relative to B as desired, first choosing the error in
Shadow, then $\beta$ small, then H large. Indeed (10)
bounds the expected sum of all the coding weights in
Shadow, and (17) bounds the sum of the log lengths.
Write Z for the positions and these prediction data.
We will choose parameters diagonally so that $H(Z)=o(B)$.
Supplying the initial sign at bounded cost is allowed.
As in Polynomial §3, write $K_m,K_r$ for the sums of causal
clock divergences conditioning also on Z, on marked and
retained dates respectively. The subscript m now means
marked when used on these sums. Write $W_m,W_r$ for the
corresponding mask costs and $H_r$ for the sum of the
retained causal label entropies, with current clock supplied.
Then on this diagonal
$$
 \begin{split}
  K_m+K_r&\le K_n+H(Z)=O(B),\\
  \mathcal H-D_n^*&\le H_r-K_r-K_m+o(B),\\
  H(\text{marked strings}\mid\mathbf t,Z)
                      &\le6.55K_m+6.2W_m+o(B).                  \tag{18}
 \end{split}
$$
Here the first two inequalities are the chronological chain
rule, and the last is Raw (2) using its allowed enlarged
pasts. Its logarithmic errors are covered by (17).

## 6. The index with whole pieces prescribed

We prove the analogue of Polynomial (8),
$$
                \mathcal H+dV\le6.55K_m+6.2W_m+o(B).            \tag{19}
$$
We detail the use of Dual because the power cost in (13)
does not permit paying separately for all the long gaps
on an infinite component.

Before making any mark choices pass to a limiting stationary
item law $\mathfrak p$ as in Dual §4 on the **original**
clocks, labels, phases and item lengths. Average at jump dates
with path multiplicity and normalize by B. This is possible
by (10), with bounded offsets of either end negligible and
compact phase coordinates. We use the two-sided extension
convention of that proof. The limiting log item length is
integrable by truncation. Let R be the ergodic component
mean physical length of an item, possibly infinite.

Fix $\eta>0$. We claim that in addition to prescribing the
entire marked pieces in §5, it suffices to spend at most
$\eta B$ further bits in entropy to obtain a list with
$$
                    \mathbb E D\le C_\eta B,                     \tag{20}
$$
where $C_\eta$ is independent of $\beta,H$ for the sufficiently
large H used here. For each fixed $\beta,H$ one first takes
n large. Additional intervals arise from blocks with lengths
between $k'R_0$ and $k'R_1$, with $k'=k'_n\to\infty$
slowly at fixed auxiliary parameters. Here $R_0$ depends
only on $\mathfrak p$ and $\eta$, and $R_1$ may depend on H.
Use the **union**, merging overlaps or adjacent intervals.
For every fixed $\alpha\in(0,1)$ the additional cost in
$\sum_I(2+|I|)^\alpha$ is $o(B)$ in this inner limit.
Indeed there are at most $J_n/k'$ extra blocks, and
$(2+x+y)^\alpha\le(2+x)^\alpha+(2+y)^\alpha$.

### Choosing the extra labels

Take large continuity points $R_0,R_1$ of the distribution
of R so that $R_1>R_0$,
$$
     \int_{R_0<R<\infty}(1+\log(2+h))\,d\mathfrak p
                      < c_b\eta,\qquad
          (H+1)\mathfrak p\{R_1<R<\infty\}<1 .                  \tag{21}
$$
Use $c_b>0$ sufficiently small for the elementary coding cost.
Partition the **entire** path into full blocks of $k'$ items
and at most two incomplete end blocks, using an independent
uniform offset modulo $k'$. Give the labels of each full
block whose physical length is in $(k'R_0,k'R_1]$.

As in Dual §4, take $k'$ tending to infinity sufficiently
slowly that the selected-item flag in the limiting law is
$1_{\{R_0<R\le R_1\}}$. For fixed $k'$ this selection uses
only a bounded window at an interior item, and the probability
ergodic theorem gives the assertion as $k'$ then increases,
using truncation at infinite R. Equivalently one uses both
one-sided ergodic averages on blocks containing the item as
in Dual. The choice can include convergence of the expected
coding cost per item for the selected blocks. At **fixed**
$k'$ the selected costs $1+\log(2+h)$ per item are bounded
by $1+\log(2+k'R_1)$. In the limiting law these costs are
dominated by the integrable log-length function. Thus in
this iterated limit the selection costs at most $c_b\eta$
per item before the fixed coding factor. No uniform
integrability of all the original finite log lengths is
used. By giving each nonzero label and following zero count,
the resulting expected cost is at most $\eta B/2$ for large
n with slack in (21).

For the locations one can delete the known marked dates
from the calendar. In the compressed list the total length
is at most $(H+1)J_n$. The remaining portions of any selected
block are consecutive there. Encode their positions as a
list of physical intervals, discarding those that become
empty. With at most $J_n/k'$ intervals the entropy cost is
$o(B)$ for fixed H. For example give the interval count,
then each length and intervening distance by self-delimiting
codes. The sum of the logs of one plus these numbers is
$o(B)$ in expectation by $\log(1+m)\le\delta m+C_\delta$,
sending n to infinity and then $\delta$ to zero. Decoding
the compressed strings can use just their own items, since
the marked pieces consist of whole items, or one may give
the selected full strings with interval lengths in compressed
time. To be explicit, for the former option code each
selected, unmarked item by its label and zero count, in
compressed order until the specified interval lengths are
filled. Remove the initial one-bit date consistently, giving
its convention at bounded cost. This gives precisely the
union of prescriptions when the marked dates are restored.
The random offset, if supplied, costs $O(\log(n+2))$.

### Counting the auxiliary paths

Use the tests of Dual (4) on this union. Given the original
path data and the list, sample the auxiliary path uniformly
among the $N_0$ passing paths. These include the zero path.
By Dual §§3 and 7 it suffices to bound its expected conditional
entropy by $C_\eta B$. On the prescribed intervals all
auxiliary labels are zero except in a terminal portion of
each, of total expected length $O(B)$. In fact the lengths
are at most $L_I+1$ in the notation of Dual (6). Its proof
uses disjointness, and the clock divergence plus the entropy
of the supplied positions are $O(B)$. The constants can be
taken uniform since (17) makes the marked position costs
at most B for sufficiently large H, and the extra positions
use $o(B)$ bits. The initial date needs at most a bounded
charge. These estimates refer to the **positions** alone,
without supplying the original labels to the clock
divergence estimate.

The remaining dates lie in whole original items of length
at most $H+1$, since every longer one belongs to a marked
piece. Use Dual §§5–6 for the auxiliary entropy at these
dates. We give details of the modification for the merged
intervals. Take a further joint item limit at fixed H,
recording the original and auxiliary data, selected and
marked flags and the flags of the terminal portions just
described. This retains the original marginal and the
selected-item rule of (21). The marked flag at fixed H
need not be constant on the component. The entropy upper
bound Dual (9) still holds by its finite-window conditioning
argument, using the remaining-date indicator, the bounded
number $H+1$ of such dates per item, and all original
data, flags and auxiliary pasts with the incoming auxiliary
phase. The flags can be included since the interval
positions, clocks and auxiliary tests' terminal portion
lengths are known before the auxiliary exposure. At fixed
length bounds use finite partitions of phase windows with
null boundaries and concavity, then refine and remove the
bounds as there.

On the finite components the integrated bound is at most
$(R_0+1)\log|\mathcal A|$ after averaging, with
$\mathcal A$ the finite auxiliary label alphabet. This
uses (21) and absence of remaining dates on
$R_0<R\le R_1$. On an infinite component the auxiliary
jump set has finite mass almost surely, by the bound of
$H+1$ remaining dates and the total terminal-portion
estimate. The log return condition of Dual §6 still holds.
Indeed in an item of length greater than $H+1$, all
possible extra visits to the union of auxiliary jumps and
original item origins occur in a terminal portion of that
item. This is because the prescribed intervals are entire
unions of items and each allowance is a suffix of its
interval. The sum of those portion lengths is bounded by
the total allowance. Thus, on bounded item slices and then
by monotone convergence, the initial visit costs at most
the log item length and the later visits together cost at
most the allowance in that item, in the log-return
integral. Short items cost at most $H+1$ each. Pass from
the union to auxiliary jumps by the return decomposition
of Dual §6. If auxiliary jumps have zero mass the entropy
is already zero.

The tower of dates has the reference clock drift on its
infinite components by the same proof as Dual §6 applied
to the **original, unflagged** law, using (10), so no
future-dependent flag is included in that drift proof.
These original almost sure facts hold on the joint tower
by projection. The recovery theorem [Clocked][clocked]
therefore gives zero remaining conditional auxiliary
entropy on infinite components as in Dual. This proves
(20) using Dual (10), with the constants independent
of H and $\beta$ as asserted.

### Applying the estimate

The complete prescriptions and the data Z have entropy
given the clocks bounded by the right side of the last
line of (18) plus $\eta B$, including the extra positions
and strings. More precisely use the costs in §5 and
Raw (2) before the final diagonal choice. Given these
data and clocks, the labels are determined by the final
frequency residue. The entropy variational bound with
weights $|\widehat\nu(v/Q)|^d$ now uses (13).
Fix $\eta$ and the parameters for Shadow including
$\beta$, then choose $\alpha>0$ below both
$\beta/4$ and the lower limit in (11).
Choose $\epsilon$ in (13) so that $\epsilon C_\eta<\eta$.
By (17) and the extra block bound, the remaining right
side in (13), divided by B in expectation, is arbitrarily
small for H large and then n large. The term $(m+2)^\alpha$
uses (11). This proves (19) on letting all requested
errors decrease diagonally. In particular the choice
of $C_\eta$ before the large H is essential.

## 7. Typical physical clocks and the choice of diagonal

After choosing $\beta,\alpha$ as above, use
$$
                            k=\lfloor H^{\beta/2}\rfloor .
$$
These blocks are for the actual word test only. They differ
from the $k'$ blocks of §6. Partition each retained stretch
into blocks of k consecutive items, with a common offset
in the item order modulo k, leaving up to two end fragments
per stretch. Use each marked piece as a single block.
The actual physical word has b bits per ordinary clock date,
a possible initial bit and an m-step final suffix. Give
the initial choice and leave aside the first item block
in the frequency tests. The suffix costs $O((2+m)^\alpha)$
in (12).

The expected partition entropy and the expected sum of
$(2+u_j)^\alpha$ in (12) are $o(B)$ along the diagonal.
For the marked pieces use (17). The other blocks have
physical lengths at most $b(H+1)k+1$ and their expected
count is $O(B/k+B H^{-\beta}+1)$. Thus the power cost
divided by B tends to zero as H increases at fixed
$\beta,\alpha$, since $\alpha<\beta/4$. Logarithmic
description costs satisfy the same estimate. This is
uniform in the offset. Give the marks and flags, lengths,
and one additional flag for the test on each eligible
block, at these costs. The boundary corrections for the
first bit and possible zero-length portions use at most
$O(\log(n+2))$ further bits.

For fixed finite $R_*$ and fixed positive tolerance, test
each complete retained block of at most $R_* k$ ordinary
clock dates for atypical empirical clock law, as in
Thermal §6. Condition the actual word in (5) on the
supplied partition and flags. Its support obeys the
flagged tests, whether or not this data is determined by
the actual word. The entropy variational inequality with
(12) and $\log Z_*\ge-O(\log(n+2))$ gives that the expected
sum of lengths of flagged atypical blocks divided by B
tends to zero. Average over offsets. Up to the first
boundary this gives the same bound for the sum over
all retained k-item windows, with each length divided by k.
Windows touching a change between pieces may be dropped.
The normalized expected number of items within k of such
changes or an endpoint is $O(k H^{-\beta}+k/B)$ by (17),
negligible since k is chosen as above. The length cutoff
bounds each test contribution after the offset average
by a constant depending on $R_*$ and b.

Here are details for passing to the limit with k varying.
Use a diagonal of parameters with $\eta\downarrow0$,
the errors of Shadow going to zero, $\beta\downarrow0$,
$\alpha<\beta/4$ as above, and H increasing so fast at
each stage that (17), the errors in §§5–6 and those of
this section tend to zero. Include the first growing
finite list of rational tolerances and integer $R_*$
in the required estimates. At fixed parameters one
then takes n sufficiently large on the subsequence of
§6, including its $k'$ selection. All estimates asserted
by an upper limit can be enforced with a further error
tending to zero. Require also that the unflagged empirical
item law on the finite windows needed for the k-item
tests be as close to $\mathfrak p$ as desired. This is
possible because k is fixed when taking the inner n limit,
and only discrete tests of lengths, clocks and labels
are needed. In particular choose the total variation
errors for the k-item discrete marginals to tend to zero.
These marginals converge at every fixed k by tightness
and convergence on the countable discrete alphabet.

Take a further stationary limit adjoining the marked flag
of §5. Its unflagged marginal is $\mathfrak p$ and its
flag is constant in each component by (17).
On a finite component of mean length $R<R_*$ the k-item
length average tends to R, and its empirical clock law
tends to the clock marginal on the probability-normalized
date tower. This uses the ergodic theorem on items for
the length and each of the finitely many clock counts.
To justify the same test with the possibly sequence-dependent
retained indicator, one can replace the growing-window
test by a fixed-window approximation as follows. Use a
bounded continuous function of the k-item mean length
and of the average vector of clock counts per item,
supported where the length is strictly below $R_*$
and the deviation is strictly above the tolerance.
Choose it between zero and one. In $\mathfrak p$ it
converges in $L^1$ to the corresponding component
quantity, set to zero when $R=\infty$, by the ergodic
theorem with truncation for infinite R. Its difference
in absolute mean from the test at a fixed large window
is therefore small. These differences pass to our
finite unflagged laws by the discrete-window choice.
Multiplying by the retained indicator only reduces
that error bound. For the fixed window pass to the
flagged limiting law, and let the fixed window grow.
The same $L^1$ convergence applies there by projection.
Thus each such component test vanishes on the retained
part, since the original flagged-test estimates make
the growing-window averages tend to zero. A countable
exhaustion gives the reference one-clock marginal $\pi$
on almost every finite retained component.

## 8. The contradiction

Combine (9), (18) and (19) as in Polynomial §5. For
clarity, after multiplying by $d/(d-1)$ the extra term
$-D_n^*/(d-1)$ may be discarded. This gives
$$
 0\le H_r-K_r-u W_r
       -\left(1-\frac{6.55}{d-1}\right)K_m
       -\frac{d-6.2}{d-1}W_m+o(B).                              \tag{22}
$$
Both displayed costs on marked dates have strictly
positive coefficients. The upper limit argument of
[Clocks §§2–4][clocks] and Thermal §§6–7 applies to this
flagged law. The hypotheses used for the passage are
(10), including the causal divergence bound with Z
by (18), negligible flag changes, and the one-clock
law just proved. In particular the uniform entropy
tail estimate of Gaps (12) continues to bound the
retained positive contributions by concavity upon
including Z in the past. The first extra label costs
a bounded amount. The flag, current phase and
finite past tests are available at finite dates.
Coarsen on bounded age slices, truncate the nonpositive
mask logs, then refine, as in those references.

On each finite retained component, (4) makes the
powered mask pressure nonpositive, with strictness
from the mixed-pair swap. On an infinite retained
component the entropy minus clock divergence is
nonpositive by Pressure §5 and Clocked. Here too
the swap is strict. On a marked component equality
requires zero causal clock divergence and zero
mask costs, so the swap again occurs and gives a
contradiction. Indeed the dyadic phases forced after
these swaps have orders decreasing along the recurrence,
which precludes recurring jumps, as in Thermal §7.
All components contribute strictly negatively to the
limiting inequality, whose positive part is integrable.
This contradicts (22) and proves (1)–(2).

## 9. Remaining gap

The argument supplies no positive lower bound on the size
of $\log B/\log n$ close to one. Shadow uses
$\log(1+\#\text{jumps})/\log(\text{length})$ and makes its
charge small by taking this ratio small. To make the
marked costs in (17) small for an overhead of order
$L^\alpha$, our marks need $\alpha<\beta/(1+\beta)$,
and the physical and last-segment bounds impose further
smallness conditions on $\alpha$. Thus we used a bound
on $\Lambda$ by **every** positive power. For instance
a bound of order $m/\log(m+2)$ on $\Lambda$ would still
be sublinear, but would not make either the last-segment
cost in (13) or the marked-piece costs in (17) negligible
by these estimates. This is where the unconditional
subexponential information stops short.

## 10. Finite checks

Running `python3 -B check_flood.py` tests the causal recovery
in Shadow §2 on 252,423 label predictions, including 106,096
with previously seen data, and the count inequality leading to
Shadow (4) in 85,848 weighted examples. It also checks 360
initial Fourier expansions and 55,476 ordinary lift expansions
in §2 above, with two-bit blocks, by exact reduction modulo
the cyclotomic polynomial of a power of three. These computations
check finite identities only. They supply no evidence for the
missing uniform growth estimate in §1.

[atoms]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ATOMS.md
[clocks]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[clocked]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
