# Several distinct ordinary labels in one short interval

**Explore · PROPOSED, SOURCE-QUALIFIED.** For the lower bound
we use [PR 230, Arcsine (2)][arc] on ordinary real octaves,
including its cited inputs. We need only a **two-point** formula
for each separate indicator. The upper bound uses
[Families](Families.md). The argument distinguishes counted
classes on a fair tape from actual colors on positive integers.

## 1. The ordinary window law

Fix a coloring f of the positive integers invariant under
$T(2u)=u,T(2u+1)=3u+2$ above some fixed height. Suppose
$r\ge2$ specified distinct colors have positive natural
densities $p_i$. Write $X$ for a uniform integer in
$[2^n,2^{n+1})$, with n integral. Put
$$
   P(n,M)=\Pr(\text{all r colors occur in }
                           f(X),\ldots,f(X+M-1)),\qquad
   z=\min(1,(\log M)^2/n),\quad \omega=r(r-1)/4 .
$$
For every $0<\epsilon<\omega$ and all sufficiently large
$n,M$, with independent thresholds,
$$
                \boxed{\quad
         c_\epsilon z^{\omega+\epsilon}\le P(n,M)
                   \le C_\epsilon z^{\omega-\epsilon}.
                         \quad}                                 \tag{1}
$$
Constants can depend on the coloring and selected colors. Also
$$
              \log M/\sqrt n\to\infty
                         \quad\Longrightarrow\quad P(n,M)\to1. \tag{2}
$$
Thus a fixed sufficiently large window has
$P(n,M)=n^{-\omega+o(1)}$. The threshold on M for this
last statement can be made independent of $\epsilon$ by the
fixed-chart argument in §6.

For example if at least r ordinary components exist, then for
**any r specified components**, the probability of meeting all
of them obeys (1)–(2). This uses the natural mean statements
cited in [Components](../cutoff/Components.md) and positivity
by [Predecessors](Predecessors.md). A single failure would
therefore imply both success and failure in almost all
intervals with $\log M\gg\sqrt n$ and ratio tending to
infinity. No estimate showing that such coexistence is
impossible is known here. A finite exceptional set for the
invariance rule is allowed, so the law by itself does not
identify the component structure.

For the upper bound take $\lfloor n/2\rfloor$ common bits of X.
Throughout these dates every input and state stays above the
fixed height, by positivity and halving at worst. Distinct
colors require distinct counted classes. The upper bound of
Families at these translates gives the result.

## 2. A useful comparison of two charts

Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$. The following
observation will be used twice. Suppose a common integer W
is uniform in an interval of length at least $2^{n/2}$ and
two integer charts
$$
              3^{g_i}W+c_i,\qquad i=1,2,
$$
have values at least $2^{n/2}$, with nonnegative integer
grades $g_i$. If $|c_i-3^{g_i}\theta|\le B$ for the same
real center $\theta$, then their expected color mismatch
is at most
$$
       C\frac{1+|g_1-g_2|+\sqrt{\log(2+B)}}{\sqrt n}
                                      +O(2^{-n/4}).               \tag{3}
$$
Indeed use [Ties (9)](Ties.md) through $\lfloor n/4\rfloor$
fresh bits, with the centered residuals since the center
cancels in the displacement. The incomplete binary period
costs $O(2^{-n/4})$. All actual states stay above the
invariance cutoff for large n.

## 3. An angular experiment using many possible grades

Let $m$ be any real number with $0.9n\le m\le n$, and take U
uniform real on $[2^m,2^{m+1})$. For each of a fixed finite list
of nonnegative numbers a let $q=\lfloor a\sqrt n\rfloor$,
$l=\operatorname{nint}(q/\mu)$, and write $U=2^{m+v}$ with
$0\le v<1$. We claim that
$$
               f(\lfloor3^q U\rfloor)
                  = f(\lfloor2^{m+\{v+\gamma l\}}\rfloor)
                                                         \tag{4}
$$
except with probability $o(1)$, uniformly in m. Nearest
integer ties can be broken either way.

To prove this put $P=\lfloor v+\gamma l\rfloor$. There are
at most two possibilities. Fix each possible value of P
separately **without conditioning v**, then take a union
bound. Put $Y=3^q U=2^P(W+\theta)$ with $0\le\theta<1$ and
W integral. Outside at most two end cells with exponentially
small probability, W is uniform in an interval of length
at least $2^{n/2}$ and independent of the uniform $\theta$.
Run $\lfloor Y\rfloor$ for P dates. Writing
$s=\lfloor2^P\theta\rfloor$, the result is
$$
                     3^{Q_P(s)} W+T^P s .
$$
Here $T(0)=0$. It retains the original color since
$P=O(\sqrt n)$ and the initial input is large.
The desired comparison is with
$\lfloor 3^{l-q}(W+\theta)\rfloor$, which for the correct
P gives the right side of (4). Its grade $l-q$ is nonnegative
and differs from $P/2$ by $O(1)$, since $q=\mu l+O(1)$.
Conditional on $\theta$ both charts meet (3), with
$\log(2+B)=O(1+P)$ for their offsets, even at center zero.
The mean absolute grade difference is $O(1+\sqrt P)$
by the binomial law of $Q_P(s)$ before selecting P. Hence
the cost is $O(n^{-1/4})$ for each fixed option, proving (4).

Here is a consequence. Given any $\eta>0$ we can choose
a **fixed finite** increasing list of positive a, partitioned
in order into r successive groups, such that with probability
at least $1-\eta$ for all large n, each group contains
an observation $f(\lfloor3^q U\rfloor)$ of its own
designated color. The choices and the onset can be taken
uniformly in m.

In fact choose the a equally spaced with a large constant
spacing D and use the same number b per group. First sample
v uniformly on $[0,1)$. For color i the angular indicator
$F_m(v)=\mathbf1_{f(\lfloor2^{m+v}\rfloor)=i}$
has mean tending to $p_i$ by partial summation. For distinct
positions in the group, the covariance of their rotations
in (4) has limsup in absolute value at most
$$
                    p_i(1-p_i)\operatorname{erfc}(\sqrt\mu D).
$$
This is [Arcsine (2)][arc] since $|l-l'|/\sqrt m$ has
subsequential limits at least $D/\mu$. The real height m is
allowed in that source. Thus the variance of the fraction of
successes in a group is in limsup at most $1/b$ plus this
bound. Take b and D sufficiently large and use Chebyshev
and a union bound. For uniform real U the v density is
$(\log 2)2^v$, bounded, and (4) applies simultaneously over
the finite list. This proves the consequence.

In particular, by using $\eta=1/4$ and selecting one index per
group, some **deterministic** ordered r-tuple of these q values
has probability at least a fixed $c_0>0$ of the entire
prescribed color pattern. The selection may depend on m,n,
since we only use that the union over the $b^r$ options has
mass at least $3/4$.

## 4. Returning from the real interval to integer starts

Take $t=\lfloor\delta n\rfloor$, $s=20t$, for a sufficiently
small fixed $\delta>0$. Use
$$
              m=n-\mu s,\qquad
              g_i^*=s/2+q_i ,
$$
where the $q_i$ are the deterministic choices of §3 at this m.
They lie within the indicated finite list at every n.
We can assume $s<n/4$ and $m\ge0.9n$.

Suppose after the first t bits of X we select r shifts
$0\le b_i\le2^t$ by these bits alone. Take the actual
arms $X+b_i$ with initial grade zero. Let $G_i(j)$ be
their odd counts through j dates. For a sufficiently small
constant $\rho>0$ suppose
$$
                    |G_i(t)-t/2-q_i|<\rho\sqrt n
                         \qquad(1\le i\le r).                   \tag{5}
$$
We show that, **conditional on each such prefix**, the
designated colors occur on the r selected arms with probability
at least $c_0/2$ for all large n. The choice of $\rho$ is
made before decreasing $\delta$.

At date s put $V=X/2^s$. The prospective colors are
$$
                 f(\lfloor 3^{g_i^*}V\rfloor),\qquad 1\le i\le r .
$$
Conditional on the t-bit prefix, V lies uniformly on a grid
of mesh $2^{t-s}$ with one point per cell in
$[2^{n-s},2^{n-s+1})$. Replacing it by a uniform real there
changes any of the displayed integers with probability at
most
$$
              O_r\big(2^{t-s}3^{\max_i g_i^*}+2^{t-n}\big)
                            =o(1).
$$
Count cells meeting a jump of a floor. Here
$t-s+\gamma\max_i g_i^*=(1-20\mu)t+O(\sqrt n)$ is negative
of linear size. For real V the common variable $U=3^{s/2}V$
is precisely the continuous experiment at height m. Thus
the prospective pattern has conditional probability at least
$c_0-o(1)$.

Now condition further on all s low bits. Write
$V=W+\theta$, where the remaining W is uniform integral on
$[2^{n-s},2^{n-s+1})$ and $\theta$ is fixed. The true
states at s are integer charts with residuals $R_i(s)$
about the common center $\theta$, so they have the form
$$
                       3^{G_i(s)}V+R_i(s).
$$
The prospective charts have residuals of size at most one.
Uniformly given the t-bit prefix,
$$
      \mathbb E |G_i(s)-g_i^*|\le\rho\sqrt n+\sqrt{s-t},
       \qquad \mathbb E\sqrt{|R_i(s)|}\ll1 .                    \tag{6}
$$
The first bound uses marginal binomial increments. For the
second, the real residual starts at $b_i$ and updates by
$R'=(3^e R+e)/2$. At t it has magnitude at most
$(3/2)^t(2^t+1)$. The next $19t$ steps use
[Ties (6)](Ties.md) at exponent $1/2$ with coefficient
$\chi=(1+\sqrt3)/(2\sqrt2)$, and
$\chi^{19}\sqrt3<1$. This is valid even when the choice
of shifts depended on the entire first t bits.

All states being tested are at least $2^{n/2}$ and no earlier
state went below the cutoff. Apply (3) to each true and
prospective pair given the s-bit prefix, and average using
(6). The total error is $O_r(\rho+\sqrt\delta+n^{-1/2})$.
Choose $\rho$ sufficiently small and then $\delta$ sufficiently
small to get the announced conditional bound. This argument
does not require the angular experiment to be independent
of the actual grade deviations between t and s.

## 5. A binary prefix of the required probability

Take
$$
    j=\min\{\lfloor\log_2 M\rfloor,\lfloor\sqrt t\rfloor\},
       \qquad G=\lfloor j/(r-1)\rfloor .
$$
After revealing j low bits, shifts $0\le b<2^j$ realize
every grade from zero to j at date j by the parity bijection.
Select r in increasing grade order spaced by G, starting at
zero, by a deterministic rule on this prefix. Thus the
shifts are allowable in §4. We prove
$$
                \Pr(\text{(5) holds})\gg_\epsilon
                     (G^2/t)^{\omega+\epsilon}                 \tag{7}
$$
for sufficiently large n and G. Here $G^2\le t$, and
$G^2/t$ is bounded below by a fixed positive constant times z.

Start at date j and scale $u=G^2$. Use the lower block proof
in [Chambers §5](Chambers.md) with a fixed integer
$L$ large enough that $c_r L^{-\omega}>L^{-\omega-\epsilon}$.
At each block from scale u to Lu we may demand also that
every individual centered increment over the block is
$O_r(\sqrt{Lu})$. Indeed the lower Brownian event in
Chambers §3 can use a fixed box around the displayed
terminal configuration, which bounds these increments for
the test paths with initial gaps exactly $\sqrt u$.
The event is imposed on increments, so gives the same
bound for our actual paths. Choose G large enough for
the uniform lower block estimate.

Advance through the largest number of complete blocks with
resulting scale $u'=L^l G^2$ at most $t/2$, taking no
blocks if $G^2>t/2$. The date reached is
$j+u'-G^2$ and lies below $3t/4$ for large t. The scale
$u'$ lies between $t/(2L)$ and t. The successive gaps
are at least $\sqrt{u'}$, and all grades minus half the
elapsed date are $O_{r,L}(\sqrt t)$ by summing the endpoint
bounds geometrically and using $j=O_r(G)$. The probability
so far is at least $(G^2/u')^{\omega+\epsilon}$.

It remains to reach the box (5) in the remaining dates.
Normalize time by t and grade fluctuations by $\sqrt t$.
The current centered starting configuration ranges over
a compact set with gaps bounded below, and the remaining
time fraction lies in $[1/4,1]$. The desired centers
$q_i/\sqrt t$ approach one of finitely many strictly ordered
configurations, with tolerance tending to $\rho/\sqrt\delta>0$.
The probability of staying strictly ordered and finishing
inside the open target box is bounded below by a positive
constant uniformly. Indeed otherwise pass to convergent
subsequences and use the stopped Brownian convergence of
Chambers §2 and the open event of strict ordering and
interior targets. The limiting probability is positive:
each independent Brownian coordinate can stay in an
arbitrarily thin open tube about the linear interpolation
between its starting point and the corresponding target.
For example, subdivide time into finitely many sufficiently
short equal pieces and require Gaussian endpoint increments
near those of the line and the independent Brownian bridges
to stay small. The latter events have positive probability
by scaling and continuity. Linear interpolation between
strictly ordered configurations stays strictly ordered.
This proves (7). Combining (7) with §4 proves the lower
bound of (1).

## 6. A fixed list of translates

For a sufficiently large fixed integer G choose
$j=(r-1)G$ and fixed residues $0\le b_i<2^j$ whose
parity words have grades $(i-1)G$ at date j. This is
the construction of Chambers §6. Restrict X to the
prefix $X\equiv0\bmod2^j$, of fixed positive probability.
With these **fixed** translates and any prescribed ordering
of the r colors we obtain
$$
        \Pr\{ f(X+b_i)=\text{color }i\text{ for all }i\}
                                      =n^{-\omega+o(1)} .
$$
Indeed choose G just large enough for the lower block
argument with one fixed large $L_0$. For a given
$\epsilon$, first use finitely many such blocks to reach
a fixed sufficiently large scale for §5 at the chosen L.
This only costs a constant depending on $\epsilon$ and
leaves bounded initial data. The same geometric and final
steps then apply. The upper bound is (1) for the fixed
interval. This proves the threshold assertion of §1,
and gives a fixed set of positions which depends only on r.

## 7. Beyond the threshold

Suppose $\log M/\sqrt n\to\infty$. Choose an even integer
$t=o(n)$ with $t/\sqrt n\to\infty$ and $2^t\le M$, and
put $s=20t$. In §3 use all the positions in the finite
list for an arbitrary small $\eta>0$. At date t, on
every prefix choose a shift $0\le b<2^t$ for each position
to realize grade $t/2+q$, possible because $q=O(\sqrt n)$.
Now the grid error of §4 is still $o(1)$, and (6) applies
with $\rho=0$ and $\delta=t/n\to0$. The expected number
of color mismatches with the entire fixed list is $o(1)$.
Hence all r colors occur with probability at least
$1-\eta-o(1)$. Sending $\eta$ to zero proves (2).

[arc]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md

## 8. Exact order for two colors

For $r=2$ the losses $\epsilon$ in (1) may **both** be
omitted, uniformly for all $M\ge2$ and n sufficiently large.
Thus for any two specified positive-density colors the probability
of seeing both has order
$$
                         \min(1,\log M/\sqrt n).
$$
The upper bound is the pair assertion of Families. To strengthen
(7), keep the two grades zero and j at date j. Take a small fixed
$\alpha>0$ and $D=\lceil\alpha\sqrt t\rceil$. If $j\ge D$,
the final Brownian step of §5 applies directly, since
$j\le\sqrt t$. Suppose $1\le j<D$. Stop the grade gap on
hitting zero or D. By [Ties §1](Ties.md) the probability
of upper exit is $j/D$ and the mean number of further
dates until exit is $O(jD)$, with absolute constants.

The probability of needing more than $t/4$ further dates
is $O(jD/t)$. Also, for each of the two centered grade
increments from date j, the probability of moving farther
than $\sqrt t$ before or at exit is $O(jD/t)$ by the
martingale maximal inequality. Indeed the stopped second
moment is bounded by one quarter the expected stopping
duration, first stopping at a deterministic cap. For small
enough $\alpha$ the total cost is less than $j/(2D)$
for all sufficiently large t, uniformly over the initial
chart. Thus with probability at least $j/(2D)$ the gap
reaches D by date $j+t/4$ with both centered positions
within $O(\sqrt t)$ of zero. The final Brownian step in
§5 gives constant probability of (5) on every such
stopping prefix. This proves the lower bound of order
$j/\sqrt t$ in place of (7). The comparison in §4 uses
fixed $\rho$ and $\delta$ and so keeps this order.

The same exit argument removes the loss in (2) of
[Families](Families.md) for two colors of **counted charts**,
meaning two distinct classes. For that application require
only no grade tie through the remaining dates. When
$j=\lfloor\log_2 M\rfloor\ge\alpha\sqrt n$, select
the two grades zero and $\lceil\alpha\sqrt n\rceil$ at j
if $j<n$. Survival through n then has probability bounded
below by the positive Brownian no-tie probability over a
full further n dates. When $j<\alpha\sqrt n$, apply the
exit argument with t replaced by n and use this same
Brownian lower bound from the successful stopping prefix.
The range $j\ge n$ is immediate.
