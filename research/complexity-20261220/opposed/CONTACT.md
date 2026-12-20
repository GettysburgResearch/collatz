# When a single shell reaches its largest exponent

**PROPOSED, source-qualified.** Work in one hypothetical escaping
component of the positive shortcut
$T(2a)=a,\ T(2a+1)=3a+2$. No regularity of its growth is assumed.
This note gives a test at **one prescribed intermediate phase** for
saturation of an exact clock count, including a deadline on the
merger. The deadline can change independently at every scale. The
test works also when the least heights have lower exponential growth
rate zero.

## 1. The clocks and the statement

All logs are base two. Set
$$
 \gamma=\log 3,\qquad \kappa=\gamma-1,\qquad B=2-\gamma .
$$
Use odd launches, $Sx=(3x+1)/2^{a(x)}$, $a(x)=v_2(3x+1)$,
$A_i(x)=\sum_{k<i}a(S^kx)$. Against an escaping odd reference $X$,
a launch with $S^r x=S^t X$ has phase $t-r$, independent of the
meeting by nonrepetition. Use [Staircase §1](../orbit/STAIRCASE.md)
for
$$
 H(x)=x\prod_{k\ge0}(1+1/(3S^k x)),\qquad
 H(S^i x)=3^i2^{-A_i(x)} H(x),\qquad x\le H(x)\ll x .
$$
Only the absolute comparison is needed, so no large external cutoff
is used. Let $h_i$ be the minimum of $H$ at phase $i$ and
$f_i=\log(h_i/H(X))$. The heights within each phase differ by
powers of two, and
$$
       f_{i+1}-f_i\in\{\gamma-1,\gamma-2,\gamma-3,\gamma-4\}.
                                                                  \tag{1}
$$
In particular $f_i$ is Lipschitz on the integers. Put
$\alpha=\liminf_{i\to\infty} f_i/i\in[0,\kappa]$.

For $m\ge1$ and $D\in\mathbb Z_{\ge0}$ write
$$
 N_m^{[D]}=\#\{x>0\text{ odd}: S^D x=S^D X,                          A_D(x)=A_D(X)+m\}.
$$
These are the launches of phase zero with $H(x)=2^m H(X)$ that
have merged by $D$ odd returns. Put $N_m=N_m^{[\infty]}=\sup_D
N_m^{[D]}$. For $0\le i\le D$ define
$$
 f_i^{[D]}=\min_{S^{D-i}y=S^D X}\log(H(y)/H(X)),
                  \qquad f_i^{[\infty]}=f_i .                     \tag{2}
$$
The minimum ranges over positive odds. At finite $D$ one only
needs the cheapest inverse clock $c_{D-i}$ of $D-i$ gaps ending at
$S^D X$, with no unit requirement at the launch. Indeed
$$
 f_i^{[D]}=\gamma i+c_{D-i}-A_D(X).
$$
A cheapest word can be found by finite search, since the reference
supplies an upper bound for its total.

Let $s=s(\alpha)\in[\kappa,1]$ solve
$$
 \log(2^s-1)+\gamma-(\gamma-\alpha)s=0.
$$
Set
$$
 p=1-2^{-s},\qquad a_*=1/p,\qquad
 \tau=\frac1{a_*-\gamma+\alpha}.
$$
The left side of the equation for $s$ is strictly increasing on this
interval and brackets zero. Here $p\in[1/3,1/2]$ and $2\le a_*\le3$.

**Theorem.** On any sequence $m\to\infty$, take any deadlines
$D=D_m$, finite or infinite, and put
$b=\min(D,\lfloor\tau m\rfloor)$. Then
$$
 \boxed{\quad
 \frac{\log(1+N_m^{[D]})}{m}\longrightarrow s
 \quad\Longleftrightarrow\quad
 \frac bm\longrightarrow\tau
 \quad\text{and}\quad
 \frac{f_b^{[D]}}m\longrightarrow\alpha\tau .
 \quad}                                                         \tag{3}
$$
The same holds counting only starts prime to three. For example, at
$D=\lfloor\tau m\rfloor$ the second test uses the **actual**
$S^D X$. With unlimited time it uses the **phase minimum** at that
same date. Intermediate deadlines need only the one ancestor cost
in (2). Missing either requirement by a fixed positive amount
costs a fixed positive amount in the exponent, uniformly over D
for all sufficiently large m, by the subsequence criterion.

There is a trajectory conclusion. For each fixed $\epsilon>0$
the number of starts in the full shell failing
$$
       \max_{0\le i\le\lfloor\tau m\rfloor}
                 |A_i(x)-a_*i|\le\epsilon m                     \tag{4}
$$
is at most $2^{(s-c_\epsilon)m}$ eventually, with
$c_\epsilon>0$ allowed to depend on the component. Thus on
saturating sequences an exponentially small fraction can fail
(4), even when restricting to the starts merged by the deadline.

**Comparison.** [PR 230, Ladder (7)][old] and [PR 244,
Radii (3)][radii] give the full limsup exponent $s$. Radii §5
already locates the least future height of a near-maximal family
when $\alpha>0$. [PR 244, Envelope (6)][envelope] analyzes
weighted sums merged by a date and introduces the ancestry minima
in (2). [PR 246, Lag tails][lag] gives a tail dichotomy. [PR 250,
Packing][packing] gives a finite-block lower bound valid on
every large shell, even without escape. Here we study a **specified
shell and deadline together**, the whole path bound (4), and the
transition even at $\alpha=0$. This is a consequence of the
indicated papers' proposed estimates. We make no independent
verification claim about their inputs.

## 2. The easy direction and a consequence

Let $h(p)=-p\log p-(1-p)\log(1-p)$ be binary entropy, extended
continuously. The identity used below is
$$
      h(q)-\gamma q\le s(1-(\gamma-\alpha)q),
       \quad 0\le q\le1,                                       \tag{5}
$$
with equality exactly at $q=p$. This is the tangent at p.

Suppose the right side of (3) holds. At phase b take a minimizing
y in (2). If $3\mid y$ use $4y+1$ instead, which has the same
next odd state and four times the height. This preserves the
deadline since at $b=D\ge1$ the only y is already a unit. Pull
this target back b odd returns with the exact shortcut total
$$
                 t=m+\gamma b-\log(H(y)/H(X)).
$$
The integer total follows from the phase lattice and $t/b\to a_*$.
By [Every row (1) and its lower-bound extension][every] there
are at least $2^{t h(1/a_*)-\gamma b+o(m)}$ such odd unit starts.
They have precisely the required height and merger. By (5) the
exponent is $sm+o(m)$.

In particular
$$
 \lim_{m\to\infty}\frac{\log(1+N_m)}m
 \ \text{exists}
 \quad\Longleftrightarrow\quad
 \lim_{i\to\infty}\frac{f_i}{i}\ \text{exists}.                  \tag{6}
$$
Indeed $\lfloor\tau m\rfloor$ comes within bounded distance of
every large i. Use (1), (3) and the known limsup, also reproved
below. The same equivalence with $D=\lfloor\tau m\rfloor$ holds
for **attaining s as a limit** exactly when
$\log H(S^i X)/i\to\alpha$. For this last assertion use that
$\log H(S^{i+1}X)-\log H(S^i X)\le\kappa$ and the uniform
lower estimate $f_i\ge\alpha i-o(i)$. No bound on the size of
a single downward jump is required.

## 3. Positive lower speed

Assume $\alpha>0$. Write $D_i(x)=A_i(x)-\gamma i$ for the
log drop in corrected height. This symbol with a subscript is
separate from the deadline D. Cut a launch at its least future
corrected height $H(z)$, at odd date n including zero, with
$t=A_n(x)$. It is unique by irrationality. Then
$$
 n,t=O_X(m+1),\qquad
 R=t-\gamma n=m-\log(H(z)/H(X))\ge0,\qquad
 R+\alpha n\le m+o(m).                                         \tag{7}
$$
The bounds follow from $f_i\ge \alpha i-o(i)$. At fixed
$m,n,t$ only $O_X(m+1)$ endpoints z are possible, as in
[Radii §3][radii]. Indeed $H(z)$ is fixed and
$$
   H(z)-z=\tfrac13\sum_{k\ge0} H(z)/H(S^kz).
$$
This follows by telescoping the finite affine formula. Every ratio
is at most one by minimality, and after $C_X(m+1)$ terms they
have a summable geometric upper bound by the speed assumption.

For a segment of r odd steps, u shortcuts, ending at the least
corrected height within it, the number of starts with **fixed**
terminal is at most
$$
 2^{s(u-(\gamma-\alpha)r)+o(m)}
                   \qquad (u,r=O_X(m+1)).                     \tag{8}
$$
The terminal and the initial state are odd. If $r/u\le1/2$ apply
[Ladder (1)][ladder] and (5). The final multiplier is least
also among intermediate shortcuts, since intermediate halvings
keep decreasing height to the next odd. For $r/u>1/2$ use
$(r+1)2^{u-\gamma r}$ by the affine interval bound. In detail,
the possible initial states are
$$
 2^{u-\gamma r}z-\tfrac13\sum_{j<r}2^{A_j-\gamma j},
$$
with all summands bounded by $2^{u-\gamma r}$. For $r/u>1/2$ the
linear bound $u-\gamma r$ is strictly below the tangent in (8)
by a positive multiple of u. This holds already at $r/u=1/2$
since $p<1/2$, and the difference increases thereafter. Bounded
lengths are harmless. In either case if
$|u-a_* r|\ge\delta m$ the exponent in (8) has a saving
$c_\delta m$ by strictness and compactness. All little-oh terms
here are uniform for the displayed bounds. Applying (8) at the
cut and summing the polynomially many choices gives the upper
exponent s for the full shell. Except for an exponentially smaller
number, we must have
$$
               n=\tau m+o(m),\qquad t=a_* n+o(m).               \tag{9}
$$
Here and below such statements mean an exponential saving for
each **fixed** tolerance in units of m. Indeed any fixed linear
slack in (7) or (8) costs that saving.

**The intervening dates.** Before n take all record dates
at which $D_i$ exceeds every earlier value, including date zero.
Splitting at any record leaves two segments ending at their own
least height. Condition on the split time and both totals and
count from z backwards, using (8) twice. There are polynomially
many split data. Thus any record with a fixed linear discrepancy
from $A_i=a_*i$ costs a fixed linear amount in the exponent.

There cannot be a linear-size gap between successive records in
a near-maximal family either. For a gap of r odd returns and u
shortcuts, with its right endpoint specified, there are at most
$r+1$ possible starts for the gap. Every proper partial drop
relative to its left end is nonpositive, so each summand in the
preceding affine formula is at most one. Use (8) on the segments
before and after the gap. Compared to the total budget in (8)
we save
$$
            s(u-(\gamma-\alpha)r)\ge s\alpha r
$$
up to sublinear errors. A union bound over gap positions and
totals is again polynomial. Interpolation by monotonicity of
$A_i$ proves (4) up through n or $\lfloor\tau m\rfloor$,
whichever comes first. If n is earlier, use (9) and
$A_i\le m+(\gamma-\alpha)i+o(m)$ from the same lower height
bound, now for every $i=O(m)$, to finish (4).

## 4. Zero lower speed

When $\alpha=0$, $s=1$, $a_*=2$, $\tau=1/B$. The upper
exponent one is trivial. For (4) we use the elementary first
line of [Count tails (1)][tails] of PR 244. On an interval of
length $2^M$ the number failing
$$
       \max_{0\le t\le cM}|2Q_t-t|\le\eta M
$$
is at most $2^{(1-c')M}$ for fixed $\eta>0$ and $c<2/B$, with
$c'>0$. Here $Q_t$ counts odd departures in the first t shortcuts.
Our whole shell lies in the first $2^{m+O_X(1)}$ integers.
Fix small $\delta>0$, take a horizon $(2/B-\delta)m$ and a
tolerance $\eta m$ much smaller than $\delta m$. Off that
exception, for $i\le (1/B-\delta)m$ the $i$th odd return
has completed by the horizon. Indeed the number of odd departures
by then exceeds i, and $Q_{A_i}=i$. Thus $|A_i-2i|\le\eta m$.
For the remaining indices through $\lfloor m/B\rfloor$ use
monotonicity and $A_i\le m+\gamma i+O_X(1)$. Taking $\delta$
and then $\eta$ sufficiently small gives (4). No tilted estimate
at the endpoint of a critical cone is needed.

## 5. Why earlier deadlines cannot suffice

Assume a sequence of deadline counts reaches exponent s. If
$D\le(\tau-\delta)m$ for some fixed $\delta>0$ along a
subsequence, retain just the starts satisfying (4) at a tolerance
$\epsilon$ to be chosen small. They still have exponent s.
Their common endpoint at date D is $S^D X$, and $A_D$ is fixed.
Take the last record $k\le D$ of $D_i$. From (4),
$$
      (a_*-\gamma)(D-k)\le 2\epsilon m,\qquad
                A_D-A_k=O(\epsilon m).
$$
For each k and intermediate total $A_k$, the terminal suffix
permits at most $2^{O(\epsilon m)}$ choices of $S^k x$ by the
parity dictionary. Count the record prefix by (8) if $\alpha>0$.
If $\alpha=0$ the elementary interval bound gives (8) since
$s=1$. The resulting exponent is at most
$$
 s(a_*-\gamma+\alpha)D+O(\epsilon m)+o(m)
           \le sm-s\delta m/\tau+O(\epsilon m)+o(m).
$$
This contradicts saturation after choosing $\epsilon$ sufficiently
small. Hence $b/m\to\tau$. Applying (4) at b now gives an
ancestor of height
$$
   \log(H(S^b x)/H(X))= m+\gamma b-a_* b+o(m)=\alpha b+o(m)
$$
meeting by D. The reverse inequality for $f_b^{[D]}$ follows
from $f_b\ge\alpha b-o(m)$. This proves (3), using arbitrarily
small fixed tolerances in (4).

**Remaining obstacle.** A shell may reach the predicted exponent
only through very late mergers. No upper bound on the required D
in terms of m has been inferred. The condition on the right of
(3) still allows both a slow escaping ray and an exponential one.
The [finite checks](check_contacts.py) verify the identities with
bounded integer searches. They do not test existence of an escape.

[old]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/LADDER.md
[radii]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/RADII.md
[envelope]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/ENVELOPE.md
[every]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EVERY_ROW.md
[ladder]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/LADDER.md
[tails]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/bridge/COUNT_TAILS.md
[lag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/LAGTAILS.md
[packing]: https://github.com/GettysburgResearch/collatz/blob/57056632aa4c177ae13cbbe661d563364d2bb947/research/tate-20261220/PACKING.md
