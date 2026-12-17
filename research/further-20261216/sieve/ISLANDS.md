# Prediction at every fixed power below one

**Proposed written theorem.** We strengthen [Shadow](SHADOW.md)
using the rational Subspace Theorem as in [Cuts §1][cuts].
The theorem is used only in fixed dimensions, though some
of the dimensions can be very large. [Crossings](CROSSINGS.md)
gives an application. Logs and entropies are in bits.

## 1. Result

Use the model and notation of Shadow §1. Fix $0<\rho<1$.
In (1) there replace the last support condition by
$$
               m\le L^{1-\rho}
$$
on every listed piece. One can still predict all its labels
causally at additional entropy cost $o(B)$, now allowing an
omission of the last $\lceil L^{1-\rho/16}\rceil$ dates in
each piece. If these are known zero no omission is needed.
For clarity we prove the following quantitative form.
Given $\epsilon>0$ and sufficiently large minimum length,
the additional data cost at most
$$
 \epsilon\left(D+H(Z)+\mathbb E\sum_P C(P)\right)
       +O_{\epsilon,\rho}\left(\mathbb E\sum_P\log(2+L)\right) .  \tag{1}
$$
The constants may also depend on the fixed clock model.

The construction has two main steps. First the supplied
labels on a fixed number of strips can be used jointly to
make a prediction, even if every strip alone is too short.
Second, a measure carried by $L^{1-\rho}$ points must at
some scales put very little mass on a large portion of its
interval. We use stopping at such intervals to keep the
coding cost small.

## 2. Prediction from many strips

Put $d=\mathbb E_\pi\log Q_t<b$. The case of zero mean
grade is immediate from the phase equation, so suppose
$d>0$. Use a parent interval of length l. It may be
truncated on the left, with distances still measured
from its original endpoints. Fix $\delta>0$ small and
an integer $q\ge2$ divisible by $1/\delta$, taking
$1/\delta$ integral. Split the original interval into
q equal integer children. Consider all the children
except at most $\kappa q$ of them, where
$$
                         b\kappa<(b-d)\delta/2 .                 \tag{2}
$$
On each remaining child in the actual interval, give its
jump locations and labels, and at each jump give the
cumulative grade since the actual parent entrance,
excluding the current date. The data include which
children were used. For a fixed $\sigma>0$ require
regularity in the following sense. On every subinterval
of the actual parent the log of the trit product differs
from d times its length by at most $l^{1-\sigma}$.

For sufficiently large l this gives causal prediction
through all except the last $\delta l$ dates of the parent.
To prove it consider a first disagreement at a date
before the omitted portion with a common history through
the current clock. Start counting from that date, let
n be the remaining length and use the integer differences
$A_j$ of Shadow §2. We have $n\ge\delta l$. The
disagreement lies in an unsupplied child. Take all the
supplied full children $[s_i,t_i)$ after the disagreement
in chronological order, so
$$
      \sum_i (t_i-s_i)\ge n-\kappa l,\qquad t_1\ge l/q .
$$
For the rest of this proof subscripts on s and t label
these children, independently of clock notation. The
recurrence in Shadow gives
$$
    Y_i=M^{n-t_i}A_{t_i}=M^{n-s_i}A_{s_i}\in\mathbb Z\setminus\{0\}.
$$
Each $A_j$ for $j\ge1$ is nonzero modulo the initial Q
by that same proof. In particular the three-order of
each $Y_i$ is bounded by b. Writing $v_p$ for the
p-order and $\gamma=\log 3$, the following estimates
hold uniformly on a hypothetical sequence $l\to\infty$.
$$
 \begin{array}{ll}
 \log|Y_i|\le b(n-t_i)+d t_i+o(l),&
                 v_2(Y_i)\ge b(n-s_i),\\
 \gamma v_3(Y_i-Y_j)\ge d t_i-o(l)&(j>i).
 \end{array}                                                       \tag{3}
$$
The last bound follows from the recurrence after $t_i$,
whose further increments have the respective earlier trit
products as factors. An order at zero is infinite.

We give the reduction for these inequalities, allowing
the intervals to have merged and keeping the same estimates.
For r current intervals, use coordinate forms at infinity
and two, and at three the $r-1$ successive differences
and the last coordinate. If two coordinates coincide we
already have a fixed relation. Otherwise the product of
the absolute values of the forms has binary logarithm
at most
$$
                -b\sum_i(t_i-s_i)+d t_r+o(l)\le-c l
$$
for a fixed $c>0$ by (2). For $r=1$ this contradicts
the product formula. For $r\ge2$ these are three fixed
independent frames at the respective places. The integer
coordinates have maximum norm at most exponential in l.
The rational Subspace Theorem in the form in Cuts §1
therefore gives a nontrivial fixed rational relation
on a subsequence. The number of original children is
fixed, so the pattern and r can always be fixed by
passing to subsequences.

Clear denominators in the relation. Its coefficients
sum to zero, since the coordinates agree modulo a power
of three growing to infinity by (3) and each has bounded
three-order. Write the first participating $Y_i$ as a
fixed affine combination of later coordinates. Its real
bound in (3) now improves to that with $t_{i+1}$ in
place of $t_i$, because $d<b$. Also its difference from
any coordinate strictly after $i+1$ has the trit bound
for $t_{i+1}$, by the affine combination and (3),
losing at most a constant for fixed denominators.
Delete coordinate $i+1$, retaining $Y_i$ with the
interval $[s_i,t_{i+1})$. Its two-order is unchanged,
all other inequalities persist, and the total covered
length can only increase. Iteration gives the impossible
single-coordinate case. This proves the prediction rule.

## 3. Intervals carrying most of the coding measure

We give details of the selection to handle nonuniform
spacing of the jumps. Work on a single piece of length L.
Use the measure of Shadow §5 with each weight replaced by
$$
                   1+\log(2+\min(h_j,L)).
$$
Write C for its total mass. This only lowers the weight,
and it still pays for all the internal distances in a
code on any subinterval of the piece. In particular
$C\le O(L^{1-\rho}\log(2+L))$. When $C>0$ let $\mu$
be the resulting probability. Use zero mass outside the
piece. There is nothing to select when $C=0$.

Choose a large integer K and an integer R to be fixed
below. Use nested grids at powers of K with one common
uniform integer shift modulo the largest size. Thus the
children are ordered from left to right. Let fine cells
have size
$$
   r=K^{\lceil(\rho/8)\log_K L\rceil}
$$
and start at the largest size at most $L^{1-\rho/8}$.
Allow a parent at each level down through size
$K^{R+2}r$. Later, when required, enlarge the fixed lower
factor $K^{R+2}$ by any fixed power of K. This costs a
bounded number of levels. We take $K$ divisible by
$1/\delta$, and $q=K^R$ in §2.

A parent of length l is eligible in size while its
mass divided by l is at most $L^{-\rho/3}$. This uses
unnormalized mass. Follow a random site of law $\mu$,
stopping at the first node beyond this density or just
past the last allowed parent. For every sufficiently
large L the initial mass per unit length is at most
$L^{-3\rho/4}$, while at the last possible size any
node containing the site has density at least
$L^{-\rho/6}$, by the weight at least one and the
choice of r. Thus the stopped density exceeds
$L^{-\rho/3}$. On each descent before stopping call
the step heavy if the child has conditional probability
greater than $K^{-1+\rho/8}$. Along **each** such
stopped path there must be at least
$$
                         c_\rho\log_K L                           \tag{4}
$$
heavy steps, for example with $c_\rho=\rho/5$ at
large L. Indeed the density multiplier is at most
$K^{\rho/8}$ on other steps and at most K always,
and there are at most $\log_K L$ steps.

Fix a small $\zeta>0$. Call a parent favorable if the
conditional probability of **no** heavy step in its
next R levels is at most $\zeta$, using the full
unstopped partition below the parent. Then at least
$1-\zeta$ of the parent's mass is on at most
$R K^{-\rho/8}q$ of its q children at distance R.
Indeed at each individual step the count fraction
of heavy children is at most $K^{-\rho/8}$, and
one sums this fraction over the R levels.

Here is a useful probability bound on the other
parents. Along a sampled path the expected number
of heavy steps whose starting nodes are unfavorable
is at most
$$
                        \frac{1+\log_K L/R}{\zeta}.               \tag{5}
$$
To see this, partition the levels into batches of R.
At the first unfavorable node in a batch, conditional
on the history, there is probability at least $\zeta$
that the rest of the batch has no heavy step. If a
heavy step occurs instead, repeat starting at the
next unfavorable node after it in the batch. The
expected number of such trials is at most $1/\zeta$
by iterated conditioning. Each heavy step starting
at an unfavorable node requires one of these trials.
The argument may ignore stopping, or cease trials
after stopping, giving (5).

We will use the first $1-\delta$ fraction of a parent
as its main part. If this part has mass less than
$\tau$ times the parent mass, the probability that
the random site lies in that main part, summed over
such parents of a given level, is at most $\tau$.
The probability of lying in a terminal $\delta$
fraction is $\delta$ at each level averaged over the
shift, since the site is sampled independently of
the shift. Exclude points in the last
$\lceil L^{1-\rho/16}\rceil$ dates from the covering
requirement. Every ancestor under consideration of a
nonexcluded point ends inside the piece, for large L.

It follows that, except for $\mu$-mass at most
$$
             \frac{1}{c_\rho}
                   \left(\frac{1}{R\zeta}+\tau+\delta+o(1)\right), \tag{6}
$$
with some choice of shift, every nonexcluded site
has a favorable size-eligible ancestor, with main
part of relative mass at least $\tau$, containing
the site in that main part. Indeed if none occurs,
each step counted in (4) is at an unfavorable parent,
in a terminal fraction, or in a main part of small
relative mass. Use (5) and the two preceding bounds.
We can take $\tau,\delta$ arbitrarily small, then
$\zeta$ small compared with $\tau$, then R large,
and finally K large so that $R K^{-\rho/8}<\kappa$
in (2). All these choices precede taking L large.

## 4. Coding the marked parents

Fix a large constant T. In descending order of size
select the favorable size-eligible parents with main
mass at least the fraction $\tau$, subject to these
additional rules.

* Require that the parent ends inside the piece and
  contains more than $T\log L$ actual jumps.
* After a selection skip all smaller parents in
  its main part, continuing in its terminal fraction.

The main parts are disjoint since they are unions
of immediate children, and a parent crossing the
initial boundary is simply truncated on the left.
The sum of the masses of selected parents is at most
$C/\tau$. Their **number** is at most
$C/(\tau T\log L)$ by the mass bound.

Give locations and sizes at $O(\log L)$ bits each,
with total count at $O(\log L)$ further cost. On
every selected parent passing regularity, supply
all the children from §3 without any heavy step in
their R levels. This is the low-mass part, of cost
at most $\zeta$ times the parent mass before coding
constants. There are enough children by (2). Give
which children and then use exactly the code of
Shadow §2 for labels and cumulative grades on each.
The cost is at most a fixed multiple depending on b
of the mass on those children, plus
$O_q(\log L)$ per parent. The regularity flag costs
one more bit. Section 2 now predicts the main parts.
For a failing parent give every label by listing
all jumps there.

We explain the failures uniformly including the
dependence of selections on the clock string. Use
$\sigma=\rho/16$ in §2. At a fixed possible parent,
reference failure probability is
$O(l^2\exp(-c l^{1-2\sigma}))$ by independent
bounded-increment estimates for all subintervals.
The complete cost of a failed selected parent
is at most
$$
                      O_b((1+l L^{-\rho/3})\log(2+L))
                               =o(l^{1-2\sigma})
$$
by its density rule and $l\ge r$. At each level the
possible parents are disjoint. Take the sum of the
displayed deterministic bounds on reference failures
at **all** possible parents, ignoring whether selected.
Its exponential moment at any fixed parameter has
logarithm $O(1)$ per piece. Indeed use Hölder over
the $O(\log L)$ levels, which costs an extra factor
$O(\log L)$ on the parameter, still absorbed uniformly
since $l\ge L^{\rho/8}$ and $\rho/3>2\sigma$.
At a level even the sum over $O(L+2)$ parents of
the excess moments tends to zero faster than every
negative power of L. Thus the moment bound of
Shadow §4 applies after giving Z and the chosen
shifts, with arbitrarily small coefficient on their
entropy plus D.

## 5. Completing the code

Use the fine grid of size r on the parts left over,
including a possible truncated first block I. We
may process any fine block having nonexcluded dates
and outside the selected main parts. Those parts
are unions of fine blocks. Use the neighboring strip
J of length $R_0 r$ as in Shadow §3 with any fixed
sufficiently large $R_0$. It fits inside the piece
for all such blocks. Choose the minimum allowed
parent size above so that its terminal fraction
contains at least $R_0+1$ fine blocks.

At most $T\log L$ jumps in $I\cup J$ qualify for
the no-data prediction of Shadow §3 on regular clocks,
since $\log L\le(8/\rho)\log r$. On failure give
all the labels in I including its location as there,
at $O_{T,\rho}(\log^2 L)$ bits. The same exponential
moment argument with the bounded overlaps as in
Shadow §4 applies. On more than $T\log L$ jumps
give I directly. Its location and the bounded
overhead cost $O(\log L)$, in addition to a constant
times its mass. The sum of location and overhead
costs for these blocks is $O_{R_0}(C/T)$ by bounded
overlap, plus $O(\log L)$ to give the count.

For these last blocks, all nonexcluded jump sites
belong to the exceptional set counted by (6).
Indeed a favorable ancestor with the stated mass
and density conditions containing such a site in
its main part also contains $I\cup J$, by the
terminal-length condition. It has more than
$T\log L$ jumps, so its main part would have been
selected or already covered. Thus only a small
fraction of C need be coded directly. For the
single fine block straddling the omission boundary
give only the required labels by this direct method,
if needed. Its locations are known and the mass
charge can be restricted to the required portion
since the code needs only the distances between its
given jumps.

Summing the deterministic charges, their coefficient
on C can be made arbitrarily small. First make (6)
small with $\zeta/\tau$ also small as specified there.
Then take T large after q and the other grid constants.
The shift and count overhead is $O_{\epsilon,\rho}(\log(2+L))$.
For both types of clock failures use the moment argument
after conditioning on Z and the shifts, taking the parameter
sufficiently large. Positions of all exceptional blocks
are given with their data. This proves (1), and therefore
the result in §1.

[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
