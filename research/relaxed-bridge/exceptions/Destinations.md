# Which targets can be chosen with an early budget?

**Explore · PROPOSED, SOURCE-QUALIFIED.** This uses the same ordinary
map, raw moves and time by divisions as [Window](Window.md). We now
ask for actual destination labels. A label $f$ is Boolean, has ordinary
natural density $p\in(0,1)$ for value one, and satisfies $f(Tz)=f(z)$
for $z$ above some fixed bound. Examples include ever visiting a fixed
positive target and membership in an eventual-meeting component.
For a raw visit one may use the raw visit indicator on starting states.
It too is invariant above the target. All probabilities below refer to
a uniform integer $x$ in $[2^n,2^{n+1})$.

Fix $0<\epsilon<1$, allow $1\le h\le(1-\epsilon)n$, $K\ge1$, and set
$$
                      r_n=\sqrt{K(h+K)/n}.
$$
An admissible schedule spends at most $K$ violations by division $h$
and none later. Call $x$ **switchable** if two schedules yield different
values of $f$ at division $h$. This means exactly that one can change
the label of the ordinary path. For a visit indicator it tests **actual
reachability** under this budget, since no path can have reached the
target by division $h$ for $n$ large.

## 1. Three regimes

* If $r_n\to0$, switchability has probability $O_\epsilon(r_n)$.
* If $r_n$ stays in a compact subinterval of $(0,\infty)$, among either
  original label the probability of switching stays bounded away from
  zero and one. The constants can depend on $f$ and the subinterval.
* If $r_n\to\infty$, almost every start is switchable in natural
  proportion on the octave. More generally, for any fixed finite list
  of positive-mean labels almost every start admits a successful
  schedule for **each** request separately.

In particular the probability of being able to reach a specified
target of ordinary density strictly between zero and one tends to
one **if and only if** $r_n\to\infty$. A concrete example is target 5.
The visits to 5 and 85 are disjoint, and each has positive density by
[PR 248, Renewal §§6–7][renew]. Thus the criterion distinguishes actual
destinations even if ordinary Collatz is true.

For example, if $h=\lfloor n^{2/3}\rfloor$ the scale for the budget
is $n^{1/3}$. At $h=1$ it is $\sqrt n$. The total number of divisions
and the total budget enter differently in the two ranges. The existence
statement does not entail a fast algorithm to recognize an eventual miss.

## 2. Upper bounds on switching

For the first assertion apply [Window (2)](Window.md) with horizon
$m=\lfloor(1-\epsilon/2)n\rfloor$. Up to that date all states are still
above the invariant cutoff, so a common merger forces the same label.

For the upper bound in the middle regime we use two earlier inputs.

* [PR 242, Linear (2)][linear] gives a fixed positive probability that
  **all** labels $3^g X+c$, $0\le g\le L$, $|c|\le 2^L$, from one
  fresh $X$ merge in state and adjusted grade by $l$ steps if
  $K'_0L\le l\le A L^2$ and $L^2/l$ is bounded by a fixed constant.
  This is a finite tape statement.
* [PR 252, Separated §1][sep] for **one** arm gives
  $\Pr(f(3^a W+c)=1)=p+o(1)$ uniformly for $a\le C m'$ and
  $0\le c\le C3^a$, $W$ uniform in the octave at $m'\to\infty$.
  Equivalently one can use [PR 230, Flow (1)][flow] and shift the
  octave by boundedly many integers.

Use the enlarged horizon $H=K\lceil h/K\rceil$ of Window §4 for
editing. Here $H\le h+K\le (1-3\epsilon/4)n$ for all large $n$,
since $K=O(\sqrt n)$. The boundary estimates there apply without
the later burn-in, regardless of the length of the remaining tape.
With probability at least $1/2$ the grade span is at most $C\sqrt n$
and $\log(1+M)\le C\sqrt n$ by Markov's inequality. Take the arm
of least grade as $X$. Each other current state is $3^g X+c$ with
$g\le C\sqrt n$ and $|c|\le \exp(C'\sqrt n)$ by (3) of Window.
The unread slope of $X$ is odd. Apply Linear with $L=\lceil C''\sqrt n\rceil$
and $l=m-H$ to merge every one by $m$ with conditional probability
bounded below. Only the actual positive arms matter.

This event is determined by the first $m$ bits. Conditional on **any**
such prefix $a$, the ordinary state at $m$ is
$3^q W+T^m a$ with $q=Q_m(a)\le m$ and $W$ uniform in the octave
at $n-m$. The offset is at most $2\cdot3^q$ by the affine formula,
including the zero prefix. Thus the second input gives both original
labels with fixed positive probability even conditioned on the merger
event. This proves the claimed upper bound on switchability.

## 3. A comparison list of powered launches

The remaining inputs are [PR 248, Pair (P)][pair],
[PR 264, Reading §§1–2][read], the rotation estimate
[PR 264, One (1)][one] from [PR 248, Angular (1)][angle],
and for §5 the prefix lemma [PR 264, Timing (2)][time].
We use the estimates as written and do not certify them here.

Set $\gamma=\log_2 3$, $\alpha=1-\gamma/2$, $Rv=\{v+\gamma\}$,
$f_n(v)=f(\lfloor 2^{n+v}\rfloor)$ on $[0,1)$. Write $j(k)$
for the nearest integer to $\alpha k$. Use a uniform $v$ and
$x=\lfloor 2^{n+v}\rfloor$ temporarily. Its law on the octave and the
uniform integer law have ratios bounded above and below by absolute
positive constants. For every fixed $D>0$, uniformly in
$0\le k\le D\sqrt n$,
$$
           \Pr\{ f(3^{j(k)} x)\ne f_n(R^k v)\}=o(1).                \tag{3}
$$
Indeed Reading gives this first with $\lfloor3^{j(k)}2^{n+v}\rfloor$
in place of $3^{j(k)}x$ by taking the tolerance to zero after $n$
tends to infinity. To remove the fractional part, prove the comparison
of the two integer labels under the equivalent measure where $2^{n+v}$
is uniform in the real octave. Conditional on its fractional part, the
starts have equal slope and differ by a fixed integer of logarithmic
size $O_D(\sqrt n)$. The low $\lfloor n/2\rfloor$ bits of $3^{j(k)}x$
are uniform. Pair (P) makes the failure probability $O_D(n^{-1/4})$.
The states stay above the cutoff throughout.

We will use two consequences. First the average of $f(3^{j(k)} x)$
for $1\le k\le D\sqrt n$ tends to $p$ in probability in the iterated
limit $n\to\infty$, $D\to\infty$. This follows from (3) and One (1)
by averaging errors. Second, for **every** fixed $c>0$ there exist
$0\le j\le c\sqrt n$ depending on $n$ for which the two probabilities
$$
 \Pr\{f(x)=0,\ f(3^j x)=1\},\qquad
 \Pr\{f(x)=1,\ f(3^j x)=0\}                                     \tag{4}
$$
are bounded below by positive constants. To see this, One (1) and
Cauchy–Schwarz give some $k\le D\sqrt n$ with
$\Pr(f_n(v)=0,f_n(R^kv)=1)\ge p(1-p)/2$ for large fixed $D$,
using the mean of $f_n$ by partial summation. Cut $k$ into boundedly
many nonnegative pieces each at most $c\sqrt n/2$. At least one
successive rotation gives a $0$ to $1$ transition with probability
bounded below. By invariance of Lebesgue measure this holds from
rotation zero for that piece and also in the opposite direction.
Apply (3) and return to uniform integers.

## 4. Approximating a desired power with genuine interventions

Suppose $h'=o(n)$, $1\le h'\le h$. There is an absolute $c>0$
such that whenever
$$
              0\le j\le c(\sqrt{h'K}+K),\qquad j\le D\sqrt n,
$$
one can select a path with at most $K$ violations through $h'$
using only the first $h'$ bits. Its resulting label agrees with
$f(3^j x)$ with probability $1-o(1)$, uniformly for fixed $D$.

If $K\ge h'$, spend the nearest integer to $j/2$ violations at
division $h'$ (decrease $c$ if necessary). Otherwise partition the
$h'$ steps into $K$ blocks of nearly equal lengths. On the first
$m$ blocks use the choices in Window (9), then continue unedited.
For a block of length $u$ its mean surplus $\mu_u$ over $u/2$ is
deterministic and between $c_1\sqrt u$ and $C\sqrt u$: the current
state has uniform low $u$ bits given the past. Thus a deterministic
$m$ can be selected to get within $C\sqrt{h'}$ of the desired $j$
in total mean. In both cases, for the final adjusted grade $P$ we have
$$
             \mathbb E|P-h'/2-j|\le C\sqrt{h'} .
$$
The error about the mean uses the sum of conditional variances
in (9). The ordinary arm from $3^j x$ has adjusted grade
$j+Q_{h'}(3^j x)$ with the same bound.

Given the first $h'$ bits, orient the two arms by their actual grades.
They are affine in the fresh quotient with slopes the corresponding
powers of three. Their displacement in Pair (P) has log size
$O(h'+D\sqrt n+1)$ by (1) and (3) of Window. Here the number of
violations **used** is at most $h'$ in the block case and $O(D\sqrt n+1)$
in the other case. Apply (P) for $\lfloor n/2\rfloor$ further divisions.
The expected grade difference and the log bound give total failure
probability $O_D(\sqrt{h'/n}+n^{-1/4})=o(1)$. This proves the
approximation, since the labels can be pulled back along the unedited
continuations.

If $r_n\to\infty$, we have $K\to\infty$ and can take
$h'=\min(h,\lfloor n/\sqrt K\rfloor)$ with a minimum of one step.
Then $h'=o(n)$ and $(h'K+K^2)/n\to\infty$. Approximate the entire
list of §3 separately for each $j(k)$. Its **average** error goes to
zero for fixed $D$. Hence the upper limit of the probability of
missing any fixed positive-mean label is zero by taking $D$ large.
The same applies to any fixed finite family by a union bound.

If $r_n$ stays in the middle regime and $h=o(n)$, set $h'=h$.
Use (4) to choose a power in the approximable range. This gives the
claimed positive lower bounds for switching from either original label.

## 5. A linear initial window with one violation

By subsequence extraction it remains to show both positive lower
bounds when $h\ge c_2 n$ for a fixed $c_2>0$. We detail the octave
choice since a lower bound on an unspecified sequence of intervals
would be insufficient. We use the construction of [One §3][one]
with $g=f$ (or $1-f$ for the reverse change) on an interval
asymptotic to the requested octave.

Choose $d\in[\sqrt m,D\sqrt m]$ and $k_-=-\lfloor d/2\rfloor$,
$k_+=k_-+d$ as in One §3 at a lower scale $m$. For sufficiently
large fixed $D$, the rotation mean and Cauchy–Schwarz leave a fixed
positive measure with labels zero and one at these two rotations.
Removing the bad cells in Reading for a sufficiently small fixed
$\xi>0$, there is a union of cells of measure at least $\nu>0$
where **all** candidates of the two types have their specified
labels. We use offsets up to $m^5$.

Take an even length $l$ close to $\delta n/(1+8\alpha\delta)$
for a sufficiently small fixed $\delta>0$, put $t=8l$ and arrange
$$
                  n=m+\alpha t+o(1),\qquad m\in\mathbb Z.
$$
Indeed choose $l$ in an interval of $\lfloor\sqrt n\rfloor$ consecutive
even candidates near this value. Multiples of $16\alpha$ have
vanishing largest circular gap over such a list by irrationality.
Then $l/m\to\delta$, $t<h$ and $t<n/2$. Timing (2) applies with
length $l$, $b=1$, tolerance $\xi/4$ and desired separation the
nearest integer to $\alpha d$. Its estimates (3) and §3 hold uniformly
for even lengths with $l/m$ between $\delta/2$ and $2\delta$:
use the lower endpoint in Markov's inequality for the success date
and the upper in the variance bounds. The resulting prefix event has
probability $p_A\ge\eta>0$ on the fair law and selects one edit.
The two adjusted grades at $l$ are within $\xi\sqrt m/4+O(1)$ of
$l/2+\alpha k_\pm$.

Sample $x=\lfloor2^{m+\alpha t+v}\rfloor$ with $v$ uniform on the
circle. Its law differs from the log-uniform law on the requested
octave by $o(1)$ in total variation. In each good cell of Reading
there are $\asymp 2^{\alpha t-\lceil m^{2/3}\rceil}$ consecutive
integers, much more than $2^l$ since $8\alpha>1$. Hence the event
and the good cells intersect in probability at least $\nu p_A-o(1)$.
On the **whole** octave the first $t$ bits are fair up to exponentially
small error by counting periods and partial summation. Under fair
bits, conditional on the selected prefix, both subsequent centered
grade increments exceed $\xi\sqrt m/2$ in absolute value with
individual probabilities at most $C\delta/\xi^2$ by Chebyshev.
The union of these errors on the prefix event costs at most
$\nu p_A/2+o(1)$ on choosing $\delta$ small before invoking the
lower bound $\eta$. This argument imposes no freshness condition
on the last $t-l$ bits inside a fine cell.

By Timing §4 the intercepts at $t$ for the two arms exceed $m^4$
with probability $o(1)$, by a union bound over possible edit dates.
For adjusted grade $q$, the linear prediction on the real input
is $3^{q-t/2}2^{m+v}$ and rounding the input costs $o(1)$ within
these grade windows. Reading therefore gives the two required
labels at date $t$ with probability bounded below. No fixed floor
has been reached by then. Passing to uniform launches and repeating
for the opposite direction completes the proof.

## 6. What remains

This describes the switch in typical destination choice for windows
bounded away from the binary horizon on its early side. The estimates
do not decide the behavior on a fixed exceptional launch. In particular,
using $p<1$ for the target 1 requires a counterexample, not supplied
here. Under the positive basin assertion in Renewal, **if** such a
counterexample exists, the same three regimes apply for that target.

[linear]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SEPARATED.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[read]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Reading.md
[one]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/One.md
[time]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Timing.md
[angle]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md

[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
