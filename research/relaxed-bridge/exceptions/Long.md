# Continuing the hindsight law to the whole pre-arrival range

**Explore · PROPOSED, SOURCE-QUALIFIED.** This is a transfer argument
for review. The primary inputs are [PR 248, Reference §§2–6][ref],
[Resistance §§1–3](Resistance.md) including its last-short-test
argument, the finite-tape estimates of [Choices](Choices.md), and the
mark comparison in [Rotation §§3–4][rot] and [Single §§3–4][single].
We use order only for ordinary continuations on short pieces.
In particular we never sample an entire long parity string as if
it were fresh.

## 1. Extended statement

Write $\gamma=\log_2 3$, $\alpha=1-\gamma/2$, $s_*=1/\alpha$.
Start uniformly in $[2^n,2^{n+1})$. Permit one violation at any
division through $\lfloor Hn\rfloor$, including the option of none.
For **every** fixed $0<H<s_*$, the full-information mark law of
[Hindsight (1)](Hindsight.md) holds with $b=\alpha H$. Explicitly
for a Boolean mark of natural mean $p$ invariant above a fixed
height, the fraction with at least one choice marked one tends to
$$
                   \boxed{\displaystyle 1-(1-p)G_{\alpha H}(1-p).} \tag{1}
$$
Here $G_b(z)=\mathbb E z^{N(b)-1}$ with $N(b)$ as in Choices.
The fraction starting at zero and able to change to one tends to
$(1-p)(1-G_{\alpha H}(1-p))$, and the reverse uses $p$ in place
of $1-p$. For a visit mark these probabilities describe actual
visits, including through the editable window.

Two features require attention beyond one bit length. The ordinary
base at the start of any local birth interval is selected by its
past, and a path chosen by hindsight may have an arbitrary birth
date inside the interval. We first capture the whole family in one
short record. We then show that the finitely many grades needed
from that record can be approximated using **only** ordinary
prospective maps through their observation date. The distinction
allows use of two different independence statements.

## 2. Observations and substitution

Fix $H<S<s_*$. Use times in units of $n$ with dates rounded down,
and center every grade $p$ at date $u$ as $(p-u/2)/\sqrt n$.
Compare the true sample with an auxiliary integer having fresh
digits through $\lfloor s_* n\rfloor+1$. For example take the
auxiliary sample uniform on its octave at that bit length.
All rescalings still use $n$. On both samples use the prospective
states
$$
      L(u,p)=\lfloor 3^p2^{-u}x\rfloor .
$$
At positive starting times we use centered grades in compact
ranges, hence $p\ge0$ for large $n$. The ordinary prospective maps
take $p=\lfloor u/2+z\sqrt n\rfloor$ for fixed real $z$, start at
$L(u,p)$ and record a later centered ordinary grade. At date zero
use just the ordinary base.

Call a scalar grade observation at time $s$ *approximable* if, for
each $\epsilon>0$, a common bounded function of finitely many
ordinary prospective evaluations through $s$ approximates that
centered grade within $\epsilon$ outside limiting upper probability
$\epsilon$ in both samples. We use functions continuous except on
sets of probability zero for the limiting evaluations. All such
finite ordinary lists have the same limiting law in both samples
by Reference §§2–5, with the short transition identified by Choices §2.
The maps on disjoint intervals are independent in the limit. A
bounded continuous function of any finite list of approximable
observations can itself be approximated this way by compact
truncation. So can a continuous maximum or minimum of their grades.
The ordinary base grade is approximable.

Here and below the residual of a label is its state minus the
unrounded common prediction. The simultaneous estimates of
Resistance §§2–3 give tightness of the centered grades and
polynomial residuals for all paths with up to one edit through
$S$, outside any prescribed limiting error with sufficiently large
fixed bounds. Indeed in Resistance §3 the error for the coarse
barriers is bounded by a polynomial in the number of coarse pieces
times an exponentially decreasing function of that number. Make
this less than the prescribed error by choosing that number large,
then refine. The linear predictions are exponentially large through
$S$. Thus no allowed path reaches a fixed floor there outside
vanishing probability. The same conclusions for bounded lists of
ordinary prospective arms follow from Reference §3 and the path
comparison.

We use a fixed $\lambda>0$ from Reference §2 for this horizon.
For any positive-time interval of length below $\lambda/4$ the
**entire** local record has asymptotically uniform law. It reads
every starting label in a compact centered grade range with
polynomial integer offsets from $L$, as explained in Resistance
§1. One may compute hypothetical edits from any such starting state
over that interval. All parities are determined by the record,
since each state is affine with odd slope in the unread digits.
Equality of labels, and ordering of states at a common grade,
only require differences at equal slopes. They too are determined.
Any bounded test of this record is asymptotically independent
of fixed earlier prospective evaluations up to the interval's
left endpoint, in the sense of Resistance §1. The statement for
indicators there suffices by approximation. At date zero use the
ordinary initial bits directly for intervals shorter than one.

Here is a useful substitution. Suppose a label at $s>0$ has
approximable grade and polynomial residuals, and follows ordinary
steps for a fixed duration $l<\lambda/4$ with $s+l\le S$.
Choose a small $\xi>0$. Approximate its centered grade within
$\xi$ by earlier evaluations and round to one of finitely many
nearby deterministic values $z$ with further error at most $\xi$.
Take the boundaries of the rounding bins at continuity points of
the limiting approximate value. Except for the original tolerance,
the label starts within $3\xi$ of its chosen $z$ with a polynomial
offset. Use the ordinary prospective label at $z$ instead.
The probability of **failing to merge exactly** by $s+l$ is at most
$$
                        C\xi/\sqrt l+o(1)                         \tag{2}
$$
plus the grade approximation and residual tail errors. Indeed
the whole family at $s$ in this enlarged bin with all offsets
up to the required polynomial bound merges completely outside
this error. In the uniform record use a logarithmic burn followed
by neighbor summation exactly as in Resistance §4, including the
center state. The estimate is uniform over the finitely many bins.
Weight each failure by its bin selection probability using the
last-short-test independence. This avoids paying for the number
of bins. The same proof allows the bin to have been selected at
any earlier time. In particular an approximable grade followed
by an ordinary segment has approximable final grade, by successive
short substitutions or a single positive short substitution and
ordinary prospective continuation. This reasoning also applies
to a bounded finite list by a union bound.

## 3. One birth interval

Choose a fixed $l>0$ with $H+2l<S$, $2l<\lambda/4$ and $2l<1$.
Consider $[s,t]$ with $t=s+d\le H$ and $0<d\le l/2$. A birth in
this interval spends the violation at a division after the left
endpoint through the right endpoint. Take the ordinary path and
all paths born in this interval. At $t$ select the two extremal
grades. In case of equal grade use the smallest state for ties.
The following assertions hold in both samples.

1. Both selected grades at $t$ are approximable.
2. At time $t+l$ the two selections, continued ordinarily, miss
   any label of the interval's family with limiting upper
   probability at most $C(d/l)^{3/2}$.

First suppose the base at $s$ is an ordinary **deterministic
prospective** start, meaning a fixed input grade for its map.
At $s=0$ take the actual base. Its bits for $[s,t+l]$ in the
uniform record are fair. Thus assertion 2 follows directly from
Choices (4),(5). For assertion 1 use the grid comparisons of
Optimal §3 on $[s,t]$, resetting relative to the prediction from
this starting state. In detail, for initial grade $p_0$ and state
$X=L(\lfloor sn\rfloor,p_0)$, a comparison reset after $a$
divisions at grade $p$ takes
$$
                       \lfloor 3^{p-p_0}2^{-a}X\rfloor .
$$
For the reset dates $a/n$ is strictly positive at fixed mesh and
$p-p_0=a/2+O_{\Pr}(\sqrt n)$, so negative differences can be discarded
outside vanishing error. The reset and all its later parity tests
through $t$ use only the record. In this last display the difference
from the full prediction $L(\lfloor sn\rfloor+a,p)$ is at most
one on the same compact ranges for all large $n$, because
$3^{p-p_0}2^{-a}$ decays exponentially. Thus the artificial
grades at fixed mesh are approximable. Start with the ordinary
prospective grade at the first mesh date. At each subsequent
date use (2) on the previous comparison, then the continuous reset
operation with the base grade and deterministic inflation.
For this use of (2) the comparison has just reset, hence has a
bounded residual. The same applies to the base, with ordinary
polynomial residuals. By Optimal §3, in the uniform record
the two final artificial grades approximate the extremal grades
in probability as the mesh is refined after $n\to\infty$.
The record law transfers this to the true sample. Choosing a
sufficiently fine fixed mesh proves assertion 1.

It remains to justify the change from a deterministic prospective
start to the **actual ordinary incoming** base at $s>0$.
Select a rounded bin $z$ of that base's grade at $s$ as in §2.
We claim that for any desired small error the entire two families
from the real base and from this prospective start, including all
birth dates, agree as sets of labels at $t$ outside that error.
For this claim take a very small $\rho>0$, then choose $0<a<d/2$
sufficiently small, then a bin width $\xi$ small compared with
$\sqrt a$ and with $\rho$.

* By (2) the two ordinary bases have joined by $s+a$ except for
  arbitrarily small error. All births after this date now agree
  exactly between the two families.
* For both families, including births in $[s,s+a]$, the centered
  movement over that first piece is at most $\rho$ outside
  arbitrarily small error. This is Resistance (2) for the
  **whole** family in a fixed compact entering range with
  polynomial offsets. It also gives polynomial residuals at
  $s+a$. The initial grade and residual bounds can be chosen
  first on the ordinary base. The movement error goes to zero
  as $a\downarrow0$ at fixed $\rho$.
* At $s+a$ all these early labels are within $2\rho$ of $z$
  on the centered scale. In the record from $s+a$ to $t$ all
  such labels with the required polynomial offsets coalesce
  before $t$ outside limiting upper probability $C\rho/\sqrt d$.
  Use the whole-bin proof of (2), this time with the bin selected
  by earlier evaluations through $s$. No conditioning on the
  success of either previous test is used. This handles every
  early birth at once.

The two sets at $t$ consequently agree, including the two
tie-broken extrema, up to arbitrarily small error. For assertion 2
apply the deterministic-start estimate on $[s,t+l]$ weighted by
selection of $z$ through $s$, using last-short-test independence.
The finite collection of bins contributes the same bound
$C(d/l)^{3/2}$, since their weights sum to one. The preceding
replacement errors can then be sent to zero. For assertion 1
combine the approximants for the finite deterministic list,
choosing their individual tolerances sufficiently small after the
number of bins is fixed. This proves both assertions.

## 4. A marked finite list at the common date

We record the marked comparison needed at $H$. For finitely many
deterministic prospective starts at $H$, take their ordinary
marks on the true sample. On the auxiliary sample continue them
ordinarily to $s_*$ and assign independent Bernoulli marks of
parameter $p$ to their distinct labels. The mark vectors agree
in limiting law, **jointly** with any fixed finite list of earlier
ordinary prospective evaluations through $H$.

Here are details for the positive-time starts. Take a small fixed
$\kappa>0$ with $s_\kappa=(1-\kappa)/\alpha>H$, and the octave
$B=\lfloor\kappa n\rfloor$. Reference §§2–6 as applied in
Resistance §1 give the joint centered paths after $H$ through
$s_\kappa$, including mean localization to consecutive cells of
size $\lfloor2^{n-B-n^{2/3}}\rfloor$. First freeze just before
$s_\kappa$ to have strict slack on the cells, then use full-sample
tightness. Include every requested earlier evaluation in this
comparison. On the short common records the joint evaluation
law is the coalescing transition of Choices §2, and the limiting
maps after $H$ are independent of the earlier evaluations.
All starting floors have initial residual of absolute value at
most one relative to $3^p2^{-u}x$. Thus the same polynomial-error
bounds apply up to any fixed pre-arrival horizon.

For a prospective arm starting with grade $g$ at $u=\lfloor Hn\rfloor$
its predicted log state at $j\ge u$ is
$n+v+\gamma k-j$, where $v=\log_2(x/2^n)$ and $k$ is its adjusted
grade including $g$. Use the first predicted crossing below $B+1$.
The state at crossing has mark given by the same rounded rotation
comparison as in Resistance §1, with rotation by $\gamma k$.
Indeed the initial predictor is exponentially large, the crossing
occurs at $s_\kappa n+O_{\Pr}(\sqrt n)$ and
$$
          (k-s_\kappa n/2)/\sqrt n
             = \text{centered grade at }s_\kappa\,/\,\alpha
                    +o_{\Pr}(1)
$$
by $j=n+\gamma k-B+O(1)$ and path tightness. The use of a positive
starting date changes neither the phase nor the crossing bin centers.
The bin errors of [Rotation §3][rot] sum over the fixed list, and
the earlier event can be included by the joint cell comparison.
Take the bin mesh to zero first for each $\kappa$. Then take
$\kappa\downarrow0$. The partition sublaws on distinct surviving
values have densities converging in $L^1$, by the final-short-interval
argument of [Hindsight §2](Hindsight.md). On each partition equal
values give identical marks and on distinct coordinates the
rectangle approximation and [Single (3)][single] give independent
marks. This uses bounded test functions of the earlier evaluations,
first continuous ones and then events with null boundaries.
The auxiliary terminal partition has exactly that limiting law:
on fresh steps after $H$ the finite coalescing transition applies
through $s_*$ by Choices §2. Before $H$ the ordinary evaluations
have the same limiting law as in the true sample. This proves
the marked comparison.

It follows that the same mark-vector assertion holds for finitely
many **actual labels at $H$ with approximable grades and polynomial
residuals**, if the two samples use the common approximants of §2.
Approximate the grades by finitely many bins at $H$ chosen from
earlier evaluations. In each sample replace the labels by their
prospective bin centers. By (2) the originals and replacements
merge before $H+l$ outside arbitrarily small error, with no low
state before merger in the true sample. So the true marks are
unchanged, and the auxiliary terminal partition is unchanged.
Apply the marked comparison for every bin tuple, each with its
selection event. The tuple list is finite before taking the limit.
Finally send the approximation errors to zero.

## 5. All choices

Take $q$ equal intervals partitioning $[0,H]$ large enough that
$d=H/q\le l/2$. Keep the selected pair from each and the ordinary
arm. By §3 and the union bound the chance that any distinct label
is missed in the true sample by $H+l$ has limiting upper bound
$$
                     C (H/l)^{3/2} q^{-1/2}.
$$
If the labels are covered, every realized mark is covered since
all arms stay above the fixed cutoff through that date outside
vanishing error. Propagate each selected grade to $H$ by §2.
For fixed $q$ they are all approximable, so §4 gives the marked
law of this list by the auxiliary experiment. There the selection
is exactly the extremal selection in Choices §3 with observation
time $s_*$, using the same tie convention. The terminal count
therefore tends to $N_q(\alpha H)$ from Choices §4. Conditional
on the terminal count and partition use independent marks for
the distinct classes. Let $n\to\infty$ and then $q\to\infty$.
This proves (1) and its two directional versions.

The proof uses two different short records: a local observation
for the whole family of possible births, and fresh comparisons
for substituting nearby starts selected only by earlier finite map
evaluations. It does not assert independence of an arbitrary
history from the following record. Extending (1) to a shrinking
distance from the arrival boundary would require additional
uniform estimates. For the density-one conclusion at the boundary
see [Arrival](Arrival.md).

[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[rot]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/ROTATION.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
