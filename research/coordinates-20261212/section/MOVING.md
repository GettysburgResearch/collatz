# Moving configurations with a linear number of observed digits

**PROPOSED written theorem, using [GRIDS](GRIDS.md), the inputs of
[NEIGHBORS](NEIGHBORS.md) and the specific binary estimates below.**
[PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
already gives the fixed-family limit and permits $o(m)$ low source
bits, also for fixed unequal initial grades. Here the number of
positions is fixed, their offsets may grow, and the test can use a
**positive fraction of m**. The form of the answer is different for
that many bits. The leading cut constants apply again on shorter
prefixes even with growing displacements.

## 1. A full-color experiment on a finite tape

Use $m=\log_2 X$, $\mu=1-(\log_2 3)/2$, $n=\lfloor m/\mu\rfloor$,
uniform x on the positive integers of $[X,2X)$ and a fixed
coloring f as in NEIGHBORS. Fix $0<\delta<\mu$, $0<\eta<1$ and
$l\ge2$. Let $0=d_1<\cdots<d_l\le X^{\mu-\delta}$. Put
$k\le(1-\eta)m$. Test the **joint** observation
$$
      \big(x\bmod 2^k,\ (f(x+d_i))_{i\le l}\big)
$$
by an arbitrary function of absolute value at most one, allowed to
change with X. Require the function to vanish on constant tuples.

Compare with the following experiment.

1. Draw n fair low binary digits of w. Record $w\bmod 2^k$.
2. Set $V_i(t)=Q_t(w+d_i)$, and at date n group positions having
   both the same count and the same final state. Equal count ensures
   that the state comparison is independent of the higher digits.
3. Give each group an independent color of law p.

Let $B(t)$ be the binary probability of more than one group at t.
Uniformly in all these choices the two expected test values differ by
$$
                                 o(B(n)).                           \tag{1}
$$
Thus the comparison uses exactly the scale on which nonconstant
colors could occur. For nondegenerate p, even the conditional
laws given nonconstant colors agree up to vanishing total variation,
since any two groups get different colors with probability
$1-\sum p_i^2>0$. No conditional assertion is needed for a
degenerate p.

### Tightness with respect to the rare mass

For a pair let $s_t$ be its absolute count gap. By translating
the Haar input its law depends only on the positive separation d.
We use two elementary inequalities
$$
 \mathbb E s_t^2\le2\sqrt t\,\mathbb E s_t,\qquad
 \mathbb E s_t\ll\sqrt n\, A_d(n) \quad(0<t\le n).               \tag{2}
$$
For the first use the excursion proof of
[PR 230, CAPACITY §1](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md).
The second moment counts all jumps in expectation, by the
[finite identity](Neighbors.lean). Assign each to the jump out of
zero starting its excursion. Conditional on starting, the number
of jumps through t is at most a fresh simple-walk first return
time truncated at t, of expectation at most $2\sqrt t$. The
expected number of starts is exactly $\mathbb E s_t$. For the
second inequality, the first shows that at most half of the
first moment comes from $s_t>4\sqrt n$. On the remainder use the
conditional lower bound $\gg s_t/\sqrt n$ for survival through n
from NEIGHBORS §1.

Take $K=\lfloor(1-\theta)m\rfloor$ with
$0<\theta<\min(\eta,\delta/(4\mu))$. The two-date bound
NEIGHBORS (4) and the union bound give $B(K)\ll_{\delta,l} B(n)$.
Indeed we can increase K in that estimate. Let $R_t$ denote the
range of all the counts at t. By (2)
$$
                  \mathbb E R_K^2\ll_l n B(n).                    \tag{3}
$$
Thus cutting the range at $L\sqrt n$ costs $O_l(B(n)/L^2)$ even
if $B(n)$ tends to zero. This is the point of using the first
inequality in (2) with the finite expectation on its right.

### Comparing the continuations

Transfer the K-bit prefix to Haar measure as in NEIGHBORS §2.
The discarded mass from this transfer, the binomial bounds
and the intercept bounds is $o(m^{-1/2})=o(B(n))$ by the
uniform binary lower bound. All earlier states exceed any fixed
defect threshold. A single group gives zero contribution in
both experiments.

Conditional on a surviving good prefix with $R_K\le L\sqrt n$,
take the state of smallest count as common base z. The other
states have the form $3^{s_i}z+D_i$, with
$s_i=V_i(K)-\min V(K)$ and $|D_i|\ll3^{s_i}(1+m^4)$.
On the ordinary population the terminal colors have the
[GRIDS](GRIDS.md) law up to $o(1)$ in total variation, since
$\log_2\#\{v\}/M\to\theta/(1-\mu(1-\theta))>0$. Equivalently
start Brownian particles of variance rate $1/4$ at
$s_i/\sqrt{n-K}$ and run to time one. This uses
$M/\mu\sim n-K$. All statements are uniform at fixed L by
compactness and continuity of the finite Brownian experiment.

On the binary continuation z is fresh Haar since its affine
slope in the remaining digits is odd. Apply
[PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
The limiting terminal partition is the same. To see this jointly,
pass to a limit of the paths with the finite partition. Two
indices joined in the partition must have equal endpoint grades
in the limit. Conversely the pairwise probability of joining
converges to the Brownian probability of equality by the
two-particle fusion law. Accidental equality of states at unequal
grades has Haar probability zero by distinct slopes. Hence the
partitions agree almost surely in the limit, simultaneously for
all pairs. Assigning independent colors is a contraction in
total variation.

Both comparisons retain every test on the prefix of length k
because $k\le K$. Integrate the $o(1)$ errors over the surviving
prefixes and use (3), then let L grow. This proves (1).

## 2. Moving cut constants below polynomial scale

Now suppose $\log(1+d_l)=o(m)$ and $k=o(m)$. For binary prefix
events E through k extend [CUTS](CUTS.md) by
$$
 C(I,J;E)=\lim_{t\to\infty}
 \mathbb E\left[1_E(\min_{i\in I}V_i(t)-\max_{j\in J}V_j(t))_+\right],
 \qquad H_*=\max_{i<j}H(d_j-d_i).
$$
Take the limit at each fixed configuration and event. Existence
follows by the same inclusion and exclusion at times $t\ge k$.
The error below is uniform in the prefix test and the offsets
along every sequence with the two little-oh conditions. For an
ordered partition into two nonempty sets and distinct colors a,b,
$$
 \begin{split}
 &\Pr_x(E,\ f(x+d_i)=a\ (i\in I),\ f(x+d_j)=b\ (j\in J))\\
 &\qquad=
 \frac{2p_a p_b}{\sqrt{\pi n}}\big(C(I,J;E)+C(J,I;E)\big)
                         +o_l(H_*/\sqrt n).                       \tag{4}
 \end{split}
$$
Here and below the fixed coloring can enter the error. Again the
formula can be summed over all ordered unequal color pairs. The
probability of three or more colors is $o_l(H_*/\sqrt n)$.
In particular even for exceptional moving shifts $d=X^{o(1)}$
the two-arm disagreement probability is
$$
     \frac{2H(d)}{\sqrt{\pi n}}
                         \left(1-\sum_a p_a^2+o(1)\right).
$$

### Uniform approximation of the capacity

Take $t=\lfloor\epsilon n\rfloor$ with $\epsilon>0$ sufficiently
small and fixed. For a given pair use the notation of NEIGHBORS.
The moment estimate there gives $\mathbb E|Z_{t}|^{3/4}=O(1)$,
also at $\lfloor t/2\rfloor$, since $\log(1+d)=o(n)$.
Restarting (3) of NEIGHBORS at that earlier date gives
$$
                 A_d(t)\ll H(d)/\sqrt t=o(1).                     \tag{5}
$$
This also holds at n. The implied constant is absolute for large
parameters. Here $1\le H(d)\ll\sqrt{1+\log(1+d)}$.

A useful additional estimate is
$$
                 H(d)-\mathbb E s_t\ll A_d(t)^{1/3}=o(1).         \tag{6}
$$
Indeed the left side is the expected number of future departures
from level zero by a jump. Conditional on the current oriented
state, this is at most $C(1+|Z_t|^{1/2})$ on survival and zero
otherwise. This follows from the return and finite-trial argument
in [PR 146, THREE_RAY_UPPER](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/THREE_RAY_UPPER.md).
In detail, stop first at level zero. At positive initial level s
the expected square root of the returned absolute offset is
$\le (99/100)^s\sqrt{|Z_t|}+C$. Thereafter the expected number
of trials and excursions is at most a constant times one plus
that square root. Each trial has bounded length. Apply Hölder
to the surviving mass with the three-quarter moment to get (6).

For any subset S, the expected increase of
$\max_{i\in S}(V_i(u)-u/2)$, tested on E from t to any later
date, is bounded by the sum of (6) on its pairs. In one step a
unique leader has zero drift because each count changes by
at most one. Tied leaders have zero drift too unless some pair
of them is about to have different parities, a predictable event
which causes exactly a jump out of zero for that pair. The
drift is at most one. Thus inclusion and exclusion gives a
uniform $o_l(1)$ error replacing either cut constant in (4) by
its expectation at t, even for changing E.

### From finite groups to cuts

By (1) and (5) we need only do this in the binary experiment.
At t the surviving mass is $O_l(H_*/\sqrt t)$ and
$\mathbb E R_t^2\ll_l\sqrt t\,H_*$ by (2). The range cutoff at
$L\sqrt n$ therefore costs $O_l(\sqrt\epsilon H_*/(L^2\sqrt n))$.
Discard the other bad prefixes as before. Since $\log(1+d_l)=o(n)$,
the normalized original shifts are exponentially small at t.
Conditional terminal colors now use the same Brownian experiment
as above with remaining duration $n-t$. Hence the single-cut
argument of CUTS §3 applies with $c=1/\sqrt{n-t}$, retaining E.
The quadratic error costs $O_l(\sqrt\epsilon H_*/\sqrt n)$ and
the omitted linear term at large ranges costs
$O_l(\sqrt\epsilon H_*/(L\sqrt n))$. All other approximation
errors at fixed L and $\epsilon$ are $o(H_*/\sqrt n)$ by the
survival bound, Cauchy–Schwarz on the discarded prefixes and (6).
Finally the sum of cut constants is $O_l(H_*)$, so replacing
$n-t$ by n costs $O_l(\epsilon H_*/\sqrt n)$. Taking the limits
in that order proves (4).

Formula (4) is at the scale of the **whole configuration**.
A small individual cut might be hidden in this error. Both
statements leave the component probabilities unknown.
