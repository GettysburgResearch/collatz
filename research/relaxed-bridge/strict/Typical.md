# A logarithmic directed distance for almost all starts and targets

Explore · PROPOSED, source-qualified. The selection of two small
endpoints below is elementary apart from the finite policy check in
[policies.cpp](policies.cpp). Joining them uses the subpower bound
in [Distance](../grid/Distance.md), including its analytic inputs and
the [cap-three certificate](../grid/Three.md). This concerns controlled
paths. It does not prove ordinary convergence.

Write $U(x)=3x+1$ and $D(2w)=w$. Use slots $U^k D$ with
$k\in\{0,1,2,3\}$, applied from left to right through positive
integers. Length counts **raw operations**: this slot costs $k+1$.
A unit is a positive integer prime to three.
Put $L=\log_2 X$ and $\gamma=\log_2 3$.

**Claim.** For every fixed $D_0>0$ and large $X$, one can remove
$O_{D_0}(X/L^{D_0})$ starts from $[1,X]$ and
$O_{D_0}(X/L^{D_0})$ targets from the units in $[1,X]$ so that
**every remaining start reaches every remaining target** in at most
$7.2 L$ raw operations. Intermediate states are bounded by
$X L^{O_{D_0}(1)}$.

The proof constructs a large rectangle, not merely many good pairs.
The outward and inward routes are chosen separately. Each reaches
polylogarithmic size in its own direction. From a retained start to 1
alone the upper bound is $3.828 L$ for large $X$. For comparison, ordinary
descent to a high polylogarithmic floor takes
$(1.5/(1-\gamma/2)+o(1))L=(7.228\ldots+o(1))L$ raw operations for
typical launches of size comparable to $X$, by
[Tracking](Tracking.md) with $K=0$. No optimal constant is claimed.

## 1. Local policies with negative drift

A forward action reads the current residue $x\bmod 2^{16}$,
chooses $k\equiv x\pmod2$ in the permitted range, and applies

$$
                  x\mapsto (3^k(2x+1)-1)/4.
$$

This costs $a=k$ multiplications and $b=1$ division. Under uniform
higher binary digits, its next residue is uniform over two possibilities
differing by $2^{15}$. Indeed, adding $2^{16}$ to the input adds
$3^k2^{15}$ to the output.

A backward action at a unit reads $y\bmod 3^{10}$, and chooses
$1\le k\le3$, $1\le b\le8$ to undo $U^kD$ followed by $b-1$ extra
divisions. Its predecessor

$$
                    y'=(2^{b+1}y+1-3^k)/(2\cdot3^k)
$$

must be an integral unit, a condition detected by the residue. The
quotient is greater than $-1/2$, so it is positive. This accounts for
$a=k$ multiplications and $b$ divisions of the forward path. Under
uniform higher trits the next residue is uniform over $3^k$ possibilities
spaced by $3^{10-k}$, because the multiplier on the unread quotient is
$2^b$, prime to three.

In each case these laws persist **within a sufficiently long uniform
residue**. After revealing the incoming residue, one further bit in
the forward direction, or $k$ further trits in the backward direction,
determines the next residue. The remaining higher quotient has been
transformed by an affine map with unit slope in that base. Thus for
$m$ actions it suffices to start uniformly modulo $2^{16+m}$ or
modulo $3^{10+3m}$ among units, respectively, even though $k$ can
depend on all revealed choices.

The finite assertion is that there are functions $V$ on these residue
sets, bounded in absolute value by $10000$, and deterministic action
choices on the residues such that

$$
 \mathbb E\big[g+V(\text{next})-V(\text{current})\mid
       \text{revealed digits}\big]\le0,
 \qquad
 g=\begin{cases}
 a-0.4b&\text{forward},\\
 b-0.993a&\text{backward}.
 \end{cases}
 \tag{2}
$$

To reproduce the check with a C++17 compiler use

~~~sh
c++ -O3 -std=c++17 -Wall -Wextra -pedantic policies.cpp -o /tmp/collatz-policies
/tmp/collatz-policies
~~~

The program starts with zero potentials in units of $10^{-6}$. At
each residue it minimizes the left side of (2) over the available
actions. The minimizing action, ties broken by enumeration order,
is the policy. During search the program adds half the minimum
residual to the potential with integer rounding. The **test itself**
uses exact signed integer arithmetic before rounding, scaling (2)
by $2\cdot10^6$ and $27\cdot10^6$, respectively. The maximum scaled
residual was $-43$ after 61 updates forward and $-2646$ after 38
updates backward. All states are tested, with nonunits omitted only
on the backward side. The declared bound on potentials is checked
on every update. Sums use at most 27 terms and fit signed 64-bit
integers.

## 2. Most local blocks have a good speed

Use these fixed policies. For all prefixes of $t$ actions with
$m/16\le t\le m$, require the cumulative counts $a,b$ on that prefix
to satisfy

$$
    a\le c b\quad\text{forward},\qquad b\le d a\quad\text{backward},
     \qquad c=0.4001,\quad d=0.9931.
 \tag{3}
$$

Failure has probability $O(e^{-\delta m})$ in the finite uniform
models above for an absolute $\delta>0$. Indeed, each increment in
(2) is bounded and has nonpositive conditional mean. For small
$h>0$ its conditional exponential moment is at most $e^{C h^2}$,
by Taylor expansion. Iteration and Markov's inequality give
exponential decay for a positive linear excess over $t$ steps.
The endpoint potentials cost only a fixed constant. Failure of (3)
implies a $g$ sum greater than $0.0001t$, since $b=t$ forward and
$a\ge t$ backward. Sum over the indicated prefix lengths.

## 3. Transfer to changing integer states

The record trick from [Tracking](Tracking.md) works in both directions.
Take $m=\lceil C_0\log_2 L\rceil$ with $C_0$ sufficiently large
in terms of $D_0$. Work separately with starts and targets in $[1,X]$.
At action boundaries the cumulative map on a realized path has the form
$z\mapsto Qz+B$ where $Q=3^a/2^b$ forward or $Q=2^b/3^a$ backward,
using the total counts. A record is a running minimum of $Q$, including
time zero.

At a record after $j\le10L$ actions we have $|B|\le 32j$.
Indeed the absolute translation of each individual action is at
most 32 times its slope, by the two formulas in §1. Its contribution
to the total translation is therefore bounded by 32 times a suffix
slope product, at most 32 at a record.

Consider any such record with $R=\log_2(XQ)>6m$. The current
integer is at most $2XQ$ and a fixed current integer comes from
$O(L/Q)$ launches with these counts, by the interval bound
$|B|\le320L$. Each local period $2^{16+m}$ or $3^{10+3m}$ is at
most $XQ$ for large $X$. Consequently $O(XQe^{-\delta m})$
possible current integers fail the test (3), by covering with
complete periods. This counts only units on the backward side.
Multiplying by the launch bound cancels $Q$. Summing over the
$O(L^2)$ possible count pairs, since both counts are $O(L)$,
discards at most $O(X L^3 e^{-\delta m})=O_{D_0}(X/L^{D_0})$
launches. No uniformity of the actual integer at a record was assumed.

## 4. Routing

On a retained launch, begin at the initial record. As long as
$R>6m$, take the minimum slope product among the next $m$ action
boundaries. The full block satisfies (3), so it decreases $R$ by at
least $0.36m$ forward or $0.59m$ backward. A single action can decrease
$R$ by at most 1 forward or 4 backward. Hence the chosen minimum is
at a new record at least $m/16$ actions ahead. Its segment satisfies
(3), too. Even through the last segment $R$ stays positive. The
total number of actions is at most $L/0.36<10L$, validating the
range of records used above. Stop when $R\le6m$; the integer there
is at most $2^{6m}+320L=L^{O_{D_0}(1)}$. All intermediate integers
are at most $X L^{O_{D_0}(1)}$ since each segment uses $O(m)$ raw
operations starting at a value $\le X+320L$.

Summing (3) and using $-\log_2 Q\le L$ gives the raw cost bounds

$$
 a+b\le\frac{1+c}{1-\gamma c}L<3.828L\quad\text{forward},
 \qquad
 a+b\le\frac{1+d}{\gamma-d}L<3.368L\quad\text{backward}.
$$

The numerical inequalities use $1.5849<\gamma<1.5850$, verifiable
by comparing $3^{10000}$ with powers of two. Both bounds have fixed
slack. The inward endpoint on the target side is a unit. Apply
[Distance](../grid/Distance.md) to the two small endpoints. This costs
$\exp(O_{D_0}((\log L)^{2/3}))=L^{o(1)}$ raw operations, with
intermediate heights bounded by $2^{L^{o(1)}}=X^{o(1)}$. The sum
is less than $7.2L$ for sufficiently large $X$. To end at 1 simply
use 1 as the target of the small connector. This proves the claim.

## 5. A lower bound for comparison

For all but $o(X^2)$ ordered pairs in this problem, even a shortest
cap-three slot path needs **more than $2.1L$ raw operations**.
Discard starts below $X^{0.999}$. For the other pairs the positive
offset implies $3^a/2^b\le X^{0.001}$. With $n=a+b$ we have
$a\le0.387n+0.001L$. There are at most
$2^a(1+1/2+1/4+1/8)^b$ slot words with these counts by weighting each
digit $k$ by $2^{-k}$. Each word fits just one source residue modulo
$2^b$ and thus at most $1+X2^{-b}$ pairs. Since
$\log_2(15/8)<0.908$, the word count is at most
$2^{0.944n+0.001L}$. For $n\le2.1L$ we also have
$0.944n+0.001L+L-b\le0.331n+1.002L$.
Both exponents are bounded above by $1.99L$. Summing over
$O(L^2)$ count pairs proves the lower bound. There remains a substantial
gap between the two logarithmic constants.
