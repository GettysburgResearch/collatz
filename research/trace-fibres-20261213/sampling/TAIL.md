# Fair blocks at a specified ternary address

**PROPOSED written theorem.** Fix the strict inverse measure of
[PR 231, TERNARY_TRACE §1][T]. At **every** ternary unit, a short
proportional block far down this inverse word has a nearly fair law,
even jointly with the early part of the word. The error is in total
variation on the joint alphabet. The retained early part can have
linear length too. See [RAYS](RAYS.md) for a consequence for decoding.

We use the translated progression comparison of
[PR 225, LOCAL_TERNARY_PROGRESSION_LAWS (1)][L], with its stated
inputs, only at powers of three. We also use the one-trit version
[PR 237, TAO (1)][A] and the strict row bounds in
[PR 231, TERNARY_TRACE §1][T]. The one-trit version alone is
enough up through (4) below.

## 1. Path laws

Write $F_e(v)=(3^e v+e)/2$ for $e=0,1$. For a word w of t bits
and q ones put
$$
 F_w(v)=F_{w_1}\circ\cdots\circ F_{w_t}(v)=B_w+A_wv,\qquad
 A_w=3^q 2^{-t},\qquad D_w=22t-35q.
$$
At $y\in\mathbb Z_3$ the word is legal if $(y-B_w)/A_w\in\mathbb Z_3$,
and strict if each nonempty prefix has positive D. Use the finite
measure $P_{y,t}$ putting weight $A_w$ at every strict legal word
of length t. A word sampled below is always read outermost first.
We write $W_t$ for its first t letters, $q_t$ for the number of
ones there and $B_t,A_t$ for the prefix intercept and slope.
Write $W_{(a,b]}$ for letters $a+1$ through b.

Let $\gamma=\log 2-(22/35)\log 3>0$.
On strict prefixes $A_t\le e^{-\gamma t}$ and $0\le B_t\le C_0$
for an absolute constant. By [TERNARY_TRACE (3)–(4)][T] the masses
of the finite measures converge rapidly to $\Lambda(y)$,
with $\Lambda(y)\asymp 1$ on units. At each M we have
$$
 P_{y,t}(q_t=q)\ll_M(1+t)^{-1/2}
          (1+|q-t/2|/\sqrt{1+t})^{-M}.                             \tag{1}
$$
Indeed the grade masses are the convolution of the fair binomial
rows with an array of bounded absolute moments of every order in
its row index. Split at half the row length and use the binomial
local bound on the first part, as in
[PR 232, STRICT_ENTROPY (3)][E].

There is a finite Borel measure $P_y$ on infinite words of total
mass $\Lambda(y)$, supported on strict legal paths. Uniformly
for $1\le p<t$, writing $|_p$ for restriction to the first p
bits and using the sum norm, it has
$$
     \boxed{\displaystyle
      \|P_{y,t}|_p-P_y|_p\|\ll_M
          (1+t)^2(1+t-p)^{-M}.}                                   \tag{2}
$$
Its real value $B=\lim B_t$ has law $\mu_y$ of TERNARY_TRACE.
The laws are Borel kernels in y, by cylinder limits.

To prove (2), compare rows of lengths n and $n+1$ with $n\ge t$.
Take a positive integer Y bigger than $C_0+2$ representing y
through $n+1$ trits. For fixed grade q at n each legal word
is the reversed parity word of the shortcut trajectory
$$
        x=(Y-B_w)/A_w,\quad T^n x=Y,\qquad
        T(z)=F_{z\bmod 2}(z).
$$
Indeed all intermediate inverses are integral by successively
reducing modulo three and are positive by the inverse formulas.
They have the required parities. Conversely the forward parity
word is unique. These x lie in $[(Y-C_0)R,YR]$, $R=2^n3^{-q}$.

As $R\ge e^{\gamma n}$ on the allowed words, the mass with
$0<D_w\le c_0n$ is exponentially small for sufficiently small
fixed $c_0>0$. This is [PR 232, STRICT_WINDOWS (5)][W].
For completeness, take the first $l=\lfloor\gamma n/(2\log 2)\rfloor$
chronological parities from x. Their score is less than $D_w$
because the complement is a nonempty strict prefix. With $c_0$
small this requires at least $.60l$ ones. Each parity word of
length l occurs on a single residue modulo $2^l$, so the binomial
tail and $2^l\le R$ give exponentially small weight after the
factor $1/R$ and the sum over q.

Off these small scores, appending the next inverse bit multiplies
the old mass by $1/2+(3/2)1_{x\equiv 2\bmod 3}$, with the
two choices combined. The new test is unchanged on the first p
bits. Let
$$
       j=\min\big(\lfloor c_0 n/50\rfloor, n-p\big),
$$
decreasing $c_0$ as needed so $2^j/R$ is exponentially small.
At fixed n,q the remaining test, including strictness, the
endpoint Y and the first p bits, is a bounded function of
$(Q_j(x),T^j x)$ where $Q_j$ counts odd departures. In fact
the unknown chronological prefix has score at most $22j$ on
each initial segment, less than the required final score.
All the other score tests and the first p reversed bits are
read from the known continuation. Apply [TAO (1)][A] to
consecutive intervals of length $2^j$, bounding the one
remainder trivially. The row difference against any test of
supremum norm at most one on the first p bits is
$O_M((1+n)(1+n-p)^{-M})$, including bounded j.
Summing over $n\ge t$ with a larger M proves (2) and gives
a consistent system of limits. The identification of the
real value law follows by $|B-B_p|\ll e^{-\gamma p}$ on
strict paths and the same bound on every longer finite word.

For units write $\mathbb P_y=P_y/\Lambda(y)$. From (1)–(2),
taking $t=p+\lceil\sqrt p\rceil$, we get
$$
  \mathbb P_y(|q_p-p/2|>u\sqrt p)\ll_M (1+u)^{-M}
                   \qquad(p\ge1,\ u\ge0).                          \tag{3}
$$
For large u the discrepancy between the two centered counts
is absorbed by the threshold. For $u>\sqrt p$ the test is empty.
In particular, outside probability $O_M(N^{-M})$ we have
$$
             |q_t-t/2|\le t^{.55}\qquad(t\ge N).                  \tag{4}
$$

## 2. A block and a separated prefix

For each $M>0$ there is $0<\delta<1/20$ such that uniformly
at all units y, positive integers t, $0\le h\le\delta t$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\left(
  {\cal L}_{\mathbb P_y}(W_{\lfloor t/2\rfloor}, W_{(t-h,t]}),
  {\cal L}_{\mathbb P_y}(W_{\lfloor t/2\rfloor})\otimes U_h
        \right)\ll_M t^{-M}.}                                    \tag{5}
$$
Here $U_h$ assigns mass $2^{-h}$ to each h-bit word. For
instance blocks of this form at dates $t_i\ge2t_{i-1}$
are jointly within $O_M(t_1^{-M})$ of independent fair words.
This follows by successively replacing the latest block, with
a geometric sum of the errors.

Increase h to $\lceil\delta t\rceil$ by projection. Put
$p=t-h$, $l=2h$. Use (2) to replace the infinite law through t
by the row $p+l$, divided by $\Lambda(y)$, with rapidly
decreasing cost. We show that the entire suffix of length l
is fair jointly with the requested early prefix in this row.
In the row comparison we can restrict the grade r through p
to $.48p\le r\le .52p$. In the row p itself the discarded
weight is rapidly decreasing by (1). In row $p+l$ a failure
requires the **total** grade to deviate by at least $.01p$
from its fair mean, provided $\delta$ is sufficiently small.
For the remaining r, $D_p\ge 3p$ and every length l extension
preserves strictness, since $13l<3p$.

Take a common lift Y as in §1 through $p+l$ trits. For a
specific suffix w of length l, grade q, the new weight on the
old row of grade r is its old weight times
$$
             2^{-l}3^q 1_{x\equiv B_w\bmod 3^q},                 \tag{6}
$$
by the legality test at the old source x. The old x belong to
an interval of $H=C_0R+O(1)$ consecutive positive integers,
$R=2^p3^{-r}$. Here
$$
     .16p-O(1)\le\log_2 H\le .25p+O(1).
$$
Consequently at $j=\lfloor(\log_2 H)/4\rfloor$ the score
bound $22j<3p$ holds and $p-j\ge\lfloor t/2\rfloor$.
As in §1 the old row membership and every early-prefix test
are functions of $(Q_j(x),T^j x)$. A test may be chosen
separately for every w.

Choose $\delta$ small enough for $3^l\le H^{c_{M+4}}$ in
[the progression comparison (1)][L], taking also
$3^l\le\sqrt H$. The comparison permits replacing the factor
$3^q 1_{x\equiv B_w\bmod 3^q}$ by one, at weighted cost
$O_M(t^{-M-4})$ against each such test after dividing the sum
by R. Here the counts of interval members in the residue give
an extra $O(3^q/R)$, exponentially small. Multiply by $2^{-l}$
and sum over w and r. The resulting product has the old
p-row for its early prefix. Apply (2) once more and project
the fair suffix to its first h letters. This proves (5).

## 3. Uniform size of the remaining real mark

Set $V_t=(B-B_t)/A_t$. For an absolute K, at every unit,
$$
          \mathbb P_y\{V_t>t^K\text{ for some }t\ge N\}
                        \ll N^{-3}.                              \tag{7}
$$
Use (5) at $M=10$ for the next $\lfloor\delta t/2\rfloor$
bits after t. Outside probability $O(t^{-8})$, all their
prefixes of length $r\ge C\log t$ have at most $.54r$ ones,
by a fair binomial tail for C sufficiently large. For
$r>\lfloor\delta t/2\rfloor$ the same conclusion holds
simultaneously for $t\ge N$ by (4), for N large. The expansion
$$
 V_t=\tfrac12\sum_{r\ge0} W_{t+r+1}^{\rm bit}
                         3^{q_{t+r}-q_t}2^{-r}
$$
uses the individual bit at $t+r+1$. The first $C\log t$
terms have a polynomial bound and the rest are bounded by a
geometric series. This gives (7).

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[E]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/STRICT_ENTROPY.md
[W]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/STRICT_WINDOWS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
[L]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
