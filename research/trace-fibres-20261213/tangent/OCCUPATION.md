# The ordinary occupation measure at the origin of the odd trit projection

**PROPOSED written theorem, source-qualified.** We use the stationary
real density and trit projection of [OVERLAP §1](../sampling/OVERLAP.md),
the simple-segment estimate in [CONJUGATES §3](../cauchy/CONJUGATES.md),
[LOCAL](../sampling/LOCAL.md), [BAND §1](../sampling/BAND.md),
[SOURCE](../phase/SOURCE.md) and [PR 237, TAO][T], with their inputs.
We keep only the odd final positions. This removes the final gap
weight of [RIGHT](../sampling/RIGHT.md). The negative real half of
the resulting tangent sees the whole two-sided ordinary path,
including **every lap** in a periodic component.

Use the odd Collatz map S, $g(x)=v_2(3x+1)$,
$L_q(x)=\sum_{j<q}g(S^jx)$ and
$$
         J_q(x)=3^q2^{-L_q(x)},\qquad r_q(x)=xJ_q(x),
         \qquad \nu=\tfrac12\ln(4/3).
$$
Use natural logarithms. For positive odd x,
$$
      r_q(x)=S^qx\prod_{j<q}\frac{3S^jx}{3S^jx+1}.
                                                                    \tag{1}
$$
Throughout any simple initial segment the product is at least
an absolute $c_0>0$, by the cited reciprocal bound on the odd
departures. The same bound holds on one lap.

## 1. A stationary observable

For independent geometric gaps of law $2^{-g}$, $g\ge1$, let
$(R,Z)$ be the stationary series
$\sum_{i\ge1}3^{i-1}2^{-\sum_{a\le i}g_a}$ read in the reals
and the ternary integers. Use the specified density f of R as in
OVERLAP. Let $g_q(t,y)$ be the density in t of
$3^q\Pr(R\in dt,Z\equiv y\bmod3^q)$, using its version by
expansion of the outer q gaps. Define the $2\cdot 3^q$-periodic
function
$$
              H_q(s)=\sum_{y\in2\mathbb Z+1}g_q(y+s,y).
$$
It is nonnegative and has period average $1/2$.
Indeed over one period the real integrations tile the line
once for each trit residue. Equivalently $H_q(s)\,ds/3^q$ on
that circle is the law of R minus the odd lift of Z modulo $3^q$.
For $q\ge1$,
$$
      H_q(s)=\sum_{x\in2\mathbb Z+1} f(x+s/J_q(x)).              \tag{2}
$$
For a word of total length t and additive numerator C, the
condition on y is $2^t y\equiv C\bmod3^q$. Its term is
$f((2^t y-C)/3^q+2^t s/3^q)$ after the weight, Jacobian and
trit normalization cancel. Since y is odd these are exactly
the genuine q full odd gaps from the signed odd integer
$x=(2^t y-C)/3^q$ to y. Every such x occurs once.

Write $w_E=2\sum_{x>0\text{ odd escaping}} f(x)$, the stationary
escape probability. As usual an escaping path is one that never
repeats. It then tends to infinity. By (1),
$J_q(x)\to\infty$ on escape and $J_q(x)\to0$ on periodic
basins, including preperiodic paths. Consequently
$$
        H_q(0)=\tfrac12,\qquad H_q(s)\longrightarrow w_E/2
                           \quad(0<s\le1),                       \tag{3}
$$
uniformly on closed subintervals of $(0,1]$. A negative x in (2)
has $J_q(x)x\le S^qx\le-1$ by the positive intercept.
Thus only positive x contribute in (3), and the assertion follows
from continuity of f at positive integers, its inverse-square
bound and the odd-grid normalization in OVERLAP and its inputs.

## 2. The negative-side limit

Use the ordinary limiting distribution of the global minimum m
of a positive orbit. It is a probability on the positive odd
integers by LOCAL and its inputs. At that minimum, set odd index
zero and complete the ordinary future deterministically.
Let $(Y_k)_{k\in\mathbb Z}$ be this path together with the
incoming ordinary inverse ray through the **first** visit to m.
Let $R_0^*$ be the limiting pre-minimum corrected height
$r_p(x)$ from an odd source x taking p odd steps to first reach m.
For either time direction define $R_k^*$ by
$$
    Y_0=m,\quad SY_k=Y_{k+1},\quad
             R_{k+1}^*=3\,2^{-g(Y_k)}R_k^*.                       \tag{4}
$$
In particular $c_0 Y_k\le R_k^*\le Y_k$ through the first
visit to any eventual cycle. We give the precise distribution
and the fixed-count limit used for it in §3.

**Theorem.** If there are only finitely many positive cycles,
then vaguely on $s>0$,
$$
 \boxed{\displaystyle
       H_q(-s)\,ds\quad\longrightarrow\quad
       \Lambda=\frac{w_E}2\,ds+
                   \nu\,\mathbb E\sum_{k\in\mathbb Z}
                              R_k^*\delta_{R_k^*}.}                \tag{5}
$$
This includes arbitrary escaping components. The second term
is singular to Lebesgue measure and atomless. The term from
$k<0$ describes first arrivals, the term from $k\ge0$ all
later visits including the minimum itself. With infinitely many
positive cycles the integrals on the left tend to infinity on
every nonnegative nonzero continuous compactly supported test.
The divergence proof and a sharp local test are in
[PERIODS](PERIODS.md).

## 3. The ordinary law in (4)

A fixed m can have positive mass only if its own subsequent orbit
stays above or at m and $3\nmid m$. The latter holds because an
odd multiple of three has no incoming odd predecessor. The odd
global minimum agrees with the ordinary minimum by stripping
initial halvings. For such a fixed m start with the ordinary law
of first hits at m used in SOURCE. Retain the actual real
corrected height $r_p(x)$ as well as each fixed finite suffix
before the hit, using unnormalized probabilities.

Here are details verifying these limits. For fixed m the correction
lies in $[c_0 m,m]$ by (1). For a source with a first hit,
removing a raw step changes that correction by at most $m/(3x)$
at odd x and zero at even x, prior to the hit. A fixed raw suffix
is unchanged when the visit is sufficiently late. Thus SOURCE §1
applies to bounded Lipschitz tests with an arbitrary bounded
function of a fixed suffix, setting the test to zero off hits
and on arrivals too early to have the suffix. At the finitely
many exceptional points increase the fixed threshold D there.
This constructs the joint law, equivalent to the ordinary real
first-hit limit in [PR 230, MAXWELL][M]. Fixed numbers of odd
steps may also be used. Indeed the bases
of the first-hit inverse law are transient after at most a fixed
cycle length in reverse, since a full lap is forbidden.
At a transient base one may use the natural inverse ray of
[PR 217][I], whose odd steps are almost surely all finite.
For a direct treatment of the initial periodic segment, choose
a fixed raw suffix longer than the cycle length. Each of its
finitely many possible endpoints is transient, since otherwise
the forward path would return to the target before the specified
first hit. Conditional on any positive-mass such suffix the
incoming law before its endpoint is exactly its natural
predecessor law. The same argument works taking a fixed raw
suffix of length one at a transient target. This proves that the successive odd steps are almost surely
finite.
In particular finite truncations of the raw law determine all
fixed odd suffixes.

The event that m is the global minimum is a fixed raw-suffix
condition on the first-hit law. One must exclude each earlier
vertex $b<m$ that reaches m, and their first-hit times to m
have a finite maximum. Thus apply that restriction. Summing the
resulting laws over m gives the distribution in (4).
It can equivalently be obtained with odd sources since initial
halvings preserve the minimum and the real mark, and do not
enter any fixed suffix in the limiting law. Exceptional short
arrivals for a fixed number of odd steps have natural density
zero by counting their raw words through length $O(\log X)$
for sources below X, using (1).

Write $p(x)$ for the first odd count to the global minimum,
$R(x)=r_{p(x)}(x)$. For each fixed m we need the following
fixed-count comparison. For any continuous test G of $R(x)$
together with the indicator of a fixed finite raw suffix,
$$
 \lim_{p\to\infty}
 \sum_{\substack{x>0\ \mathrm{odd},\ m(x)=m\\ p(x)=p}}
       \frac{G(x)}x
       =\nu\,\mathbb E\left[1_{Y_0=m}G\right].                  \tag{6}
$$
The same holds with an arbitrary fixed finite odd suffix,
by truncation if G is bounded. We spell out the changes to
[BAND (4)](../sampling/BAND.md). At fixed p all sums are finite
in mass, since a raw word of t letters ending at m determines
at most one starting point and $1/x\le3^p2^{-t}/(c_0m)$
on the indicated paths. The sum at that p over all sources,
using only a fixed suffix shorter than p, is twice the odd sum.

Compare the odd sum at $p+1$ to that at p. An odd predecessor
of any source x is $(2x-1)/3$ precisely at $x\equiv2\bmod3$.
For sufficiently large p there is no new minimum or first
arrival at this predecessor, because predecessors at or below
m form a fixed finite list with bounded first arrival times.
On the selected class the new mark is
$(1-1/(2x))R(x)$. Thus for tests bounded by one of
Lipschitz constant at most one, even if chosen separately for
each p, the difference is
$$
     \sum_{x:\ m(x)=m,\ p(x)=p}
       \frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}G(x)
                  +O_m\left(\sum_{x:\ m(x)=m,\ p(x)=p}x^{-2}\right).
$$
These differences are absolutely summable over p. Indeed
choose a phase for each p in any finite subsum. On a large
octave $[2^i,2^{i+1})$ the first $b=\lfloor i/4\rfloor$
raw steps stay above m and leave enough steps before m for
the fixed suffix. Thus $m(x)=m$, the count and the suffix
on this event can be read from $(Q_b(x),T^bx)$, where $Q_b$
counts odd departures. The mark is recovered with error
$O_m(2^{b-i})$ by dropping those steps. Apply TAO (1)
and partial summation exactly as in BAND §1. On subintervals
of size below $2^{i/2}$ use the trivial bound. This gives
$O_m((1+i)^{-2})$ per octave with a sufficiently large TAO
exponent, and the inverse-square errors sum directly.

The resulting limits are identified by Cesàro averaging.
Replacing $p\le P$ by $\ln x\le2\nu P$ costs $o(P)$ in
reciprocal mass. Indeed for $x>2^{CP}$ the raw word count
bound just used gives exponentially small mass at $p\le P$
for sufficiently large C, by the binomial lower-tail bound.
On the other octaves the first-hit clock satisfies
$p(x)/\ln x\to1/(2\nu)$ in probability on the event, by
[PR 230, COALESCENCE (1)][C] at the fixed target m.
The octave exception thus costs $o(P)$ by summation, allowing
a fixed small relative error before shrinking it.
The ordinary limit, partial summation and the factor one half
for odd sources prove (6). For each fixed odd suffix length
the desired truncation now follows from (6) with G identically
one and with finite raw truncations, since the limiting law
almost surely has that many odd steps.

## 4. Passage to the tangent

Use a Lipschitz test $\varphi$ supported inside $[a,b]$ with
$0<a<b$. In (2) at $-s$, only positive x contribute.
Split the x term at $s=r_q(x)/2$. The part below this cut is
bounded in modulus after integration by $O_\varphi(x^{-2})$
since the density is evaluated at $\ge x/2$.
For each fixed x it tends to $f(x)\int\varphi$ on escape,
and to zero on periodic basins. Thus this portion gives
$w_E\int\varphi/2$.

The other portion, after integrating against $\varphi$, is
$$
           J_q(x)\int_0^{x/2} f(t)
                        \varphi(r_q(x)-J_q(x)t)\,dt .
$$
It vanishes unless $a\le r_q(x)\le2b$. Replacing it by
$J_q(x)\varphi(r_q(x))$ costs at most
$O_\varphi(\log(2+x)/x^2)$ there by the inverse-square
envelope and $\int f=1$. For each fixed x the permitted
range eventually fails, so the total error vanishes.

It remains to sum $x^{-1}r_q(x)\varphi(r_q(x))$ over odd x.
For each fixed pair $m=m(x)$ and $k=q-p(x)$, (6) gives
the corresponding term of (5). Indeed for $k\ge0$ multiply
$R(x)$ by $J_k(m)$. For $k<0$ divide $R(x)$ by the gain
in the last $-k$ odd steps before reaching m. The resulting
test is bounded on the indicated support and the suffix
truncation in (6) applies. This proves the lower bound for
nonnegative tests without any finiteness assumption on cycles.

Suppose now that there are only finitely many cycles.
If the first q odd steps have not yet entered a cycle,
(1) implies $S^qx\le b/c_0$ on the support. In this case
the global minimum is at most $b/c_0$. If a cycle has been
entered, the global minimum is at most the largest cycle
state. Thus only finitely many m occur. For negative k the
odd state at date q is at most $b/c_0$ by simplicity before
the first minimum. Its remaining time to m is therefore
bounded by a fixed maximum over finitely many actual states.
For nonnegative k the number $J_k(m)$ tends to zero or
infinity with k and $c_0m\le R(x)\le m$. Thus k again
ranges over a fixed finite list. The same supports apply
to (4) by taking fixed prefixes. This proves (5) with finite
mass on compacts. Standard Lipschitz approximation gives
vague convergence on continuous tests.

Finally, at each m the mark $\log_2 R_0^*$ modulo one has
law dominated by the unnormalized phase law of that target.
This law is singular and atomless by [PALM §1](../phase/PALM.md).
The real mark is on a bounded positive interval, so it too
is singular and atomless. Equation (4) only introduces
countably many fixed dilations. This proves the asserted
Lebesgue decomposition.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[I]: https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/ordinary/NATURAL_INVERSE_RAY_EQUIDISTRIBUTION.md
