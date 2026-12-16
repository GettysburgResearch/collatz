# A linear deadline for words at arbitrary depths below the leading digit

**PROPOSED.** This addresses levels beyond the polynomial frequency
range in [Bands](BANDS.md). The position of the window is prescribed
and may move with the length of the segment. Its **width is bounded**
in terms of the word alone. No bound on the ratio of largest to
smallest height is imposed. The linear coefficient of the deadline
is sharp for variable positive launches.

The proof uses the [Furstenberg closed-set theorem][F] for the first
hit. For the strengthening to an unbounded number of hits it also
uses the [rational $p$-adic Subspace Theorem][S] and the basis
argument of [Charge](../rigid/CHARGE.md).

## 1. Statement

Fix a nonempty digit word $w$ in base $B=2$ or $3$. There are
computable constants $W,C$ depending only on $w,B$. Count from the
most significant digit. Skip that digit and the next $d\ge0$ digits.
Observe the following $W$ digits of each state, assuming each state
has at least $d+W+1$ digits. Use $x_0,\ldots,x_N$ with the indicated
clock. Write $\gamma=\log_2 3$.

| Base | Clock | If no observed window contains $w$, then |
| --- | --- | --- |
| $2$ | successive positive odd states | $N\le d/\gamma+C$ |
| $3$ | successive positive shortcut states | $N\le \gamma d+C$ |

If $N\to\infty$ and the bound in the corresponding row is exceeded
by $\epsilon N$ with fixed $\epsilon>0$, the **number of dates**
whose window contains $w$ tends to infinity. This strengthening is
ineffective. All statements allow repetitions. For example a cycle
with every state long enough has a hit by repeating laps.

There is also a direct statement with the integers as frequencies.
For any open interval $I$ in $\mathbb R/\mathbb Z$ there are
$K,C,D_0$ such that whenever $D\ge D_0$ is real and all shortcut
states satisfy $x_t\ge D$, the absence of
$$
                 \{2^i3^j x_t/D\}\in I,\qquad 0\le i,j\le K,      \tag{1}
$$
through date $N$ implies $N\le\log_2(x_0/D)+C$. Again a fixed
positive fractional excess forces an unbounded number of dates.
For a first hit it suffices that $x_0\ge D$. The multiples in (1)
allow a bounded number of neighboring mixed binary and ternary
scales when $D=2^a3^b$.

## 2. A finite consequence of Furstenberg's theorem

Fix a rational open interval $I_0$ whose closure lies inside $I$.
There are positive integers $Q,K$ such that
$$
  \{2^i3^j y\}\notin I_0\quad(0\le i,j\le K)
      \quad\Longrightarrow\quad \|Qy\|_{\mathbb R/\mathbb Z}<1/100.      \tag{2}
$$
Indeed the set avoiding $I_0$ at all nonnegative $i,j$ is closed,
proper and forward invariant under both multipliers. By Furstenberg
it is finite and consists of rationals. Take a common denominator
(or one for the empty set), then use compactness to get $K$.
One can search for the pair by increasing $Q+K$, checking each
candidate by finite rational interval arithmetic. No estimate of
the search time follows.

We shall use positive real readings $y_t$ with
$$
       2^{b_t}y_{t+1}=3^{c_t}y_t+\delta_t,\qquad
      0\le b_t,c_t\le2\text{ integral},\qquad Q|\delta_t|<1/100.
                                                                    \tag{3}
$$
Let $A_t$ be the nearest integer to $Qy_t$ with a fixed tie rule.
Whenever two consecutive dates both satisfy the conclusion of (2),
$$
                         2^{b_t} A_{t+1}=3^{c_t} A_t .             \tag{4}
$$
The difference is an integer of absolute value at most
$(4+9+1)/100$. At arbitrary dates this difference is still bounded
by 7. If (4) holds for every step of $[s,e)$ and $A_s>0$, then
$$
         2^{\sum_{s\le t<e} b_t}\mid A_s,\qquad
         3^{\sum_{s\le t<e} c_t}\mid A_e.                        \tag{5}
$$
For (1) just use $y_t=x_t/D$, $b_t=1$, $c_t=x_t\bmod2$ and
$D_0>100Q$. If every test fails, every rounded step is exact.
The first divisibility in (5) gives the claimed first-hit bound.
Even without a floor on later states, (4) propagates positivity.

## 3. Producing the second multiplier from time

For digits let $I$ be the open interior of the base-$B$ interval
defined by $w$. Put
$$
          k_t=\lfloor\log_B x_t\rfloor,\qquad
                 y_t=x_t/B^{k_t-d}\in[B^d,B^{d+1}).
$$
A hit of $\{B^l y_t\}$ in $I$ means that $w$ starts after the leading
digit and $d+l$ more digits. We will take $W$ large enough to include
all $0\le l\le3K$ and the full word.

For $B=2$ put $2^{a_t}x_{t+1}=3x_t+1$. In (3) we have
$$
      b_t=a_t+k_{t+1}-k_t\in\{1,2\},\qquad
      c_t=1,\qquad \delta_t=2^{d-k_t}.
$$
The bound on $b_t$ follows by locating $3x_t+1$ relative to
$2^{k_t}$. Iterating (3) gives, for $i,j\le K$ and $t+j\le N$,
$$
       2^i3^j y_t=2^{i+\sum_{t\le l<t+j} b_l} y_{t+j}
                               +O_K(2^{-W}).
$$
Increase $W$ so the error is less than the distance from
$\overline{I_0}$ to the complement of $I$ and (3) holds.
If none of the dates $t,\ldots,t+K$ has a word hit, the left side
misses $I_0$ modulo one for every $i,j\le K$. Thus (2) applies at $t$.
In the absence of all hits we obtain (4) through date $N-K$.
Now $3^{N-K}\mid A_{N-K}$ and $1\le A_{N-K}\le Q2^{d+1}+1$,
which proves the binary row when $N\ge K$.

For $B=3$ use $2x_{t+1}=3^{u_t}x_t+u_t$ with $u_t=x_t\bmod2$.
Here
$$
      b_t=1,\qquad c_t=u_t+k_t-k_{t+1}\in\{0,1\},\qquad
                            \delta_t=u_t3^{d-k_{t+1}}.
$$
In this case read **backward** for $t\ge i$,
$$
       2^i3^j y_t=3^{j+\sum_{t-i\le l<t} c_l}y_{t-i}
                                    +O_K(3^{-W}).
$$
As before, in the absence of hits every date $K\le t\le N$
satisfies (2), so $2^{N-K}\mid A_K$ and
$1\le A_K\le Q3^{d+1}+1$. This proves the ternary row.

## 4. Boundedly many broken steps

Here is the general assertion needed for the count of hits. Let
$A_0,\ldots,A_N$ be positive integers, $b_t,c_t$ as in (3), and
suppose $E_t=2^{b_t}A_{t+1}-3^{c_t}A_t$ are uniformly bounded.
If only boundedly many $E_t$ are nonzero, then
$$
           B_N\log2\le\log A_0+o(N),\qquad
           C_N\log3\le\log A_N+o(N),                              \tag{6}
$$
with $B_t=\sum_{l<t}b_l$, $C_t=\sum_{l<t}c_l$ and natural logs.
This is an asymptotic counterpart of (5).

We prove the first assertion. If it fails by at least $\kappa N$
along a sequence, $\kappa>0$, then $\log A_0=O(N)$. Fix the number
$r$ of nonempty maximal unbroken runs $[s_i,e_i)$ along a subsequence,
in time order. It is positive for large $N$. All gaps together,
including the two ends, have bounded length. Write $g_t=3^{C_t}/2^{B_t}$
and
$$
             w_i=A_{s_i}/g_{s_i}=A_{e_i}/g_{e_i}\ne0,\qquad w_0=0.
$$
We have
$$
       |w_i|_2\le2^{-B_{e_i}},\qquad |w_i|_3\le3^{C_{s_i}},\qquad
       |w_i-w_{i-1}|\ll A_0^{{\bf1}_{i=1}}/g_{s_i}.                \tag{7}
$$
Indeed the increment of $A_t/g_t$ is $E_t/(3^{c_t}g_t)$ and the
ratios of $g$ over bounded gaps are bounded in both directions.

For clarity, choose a rational subspace of smallest dimension $d'$
containing these vectors infinitely often. For the coordinate forms
restricted to it, let $i_1<\cdots<i_{d'}$ be the indices selected
greedily from the beginning, and $j_1<\cdots<j_{d'}$ those selected
from the end. At three take the first basis, at two the second.
At infinity take the differences with the immediately preceding
coordinate at the first basis indices, giving a basis by triangularity.
Every coordinate is nonzero as a restricted form. The index intervals
$[i_l,j_l]$ cover $1,\ldots,r$. Indeed $i_l\le j_l$ by independence
of the first $l$ elements of the second basis. At each index $h$
the prefix through $h$ and suffix from $h$ have ranks summing to
at least $d'+1$ by their common nonzero form, so some interval
contains $h$.

Multiplying (7) on the chosen bases now gives at most
$$
     O(1) A_0\,2^{-\sum_l(B_{e_{j_l}}-B_{s_{i_l}})}
                  \ll A_0 2^{-B_N}\le e^{-\kappa N}.
$$
The covering proves the middle inequality since the omitted steps
have bounded total cost. Multiplying all coordinates by $3^{C_N}$
clears denominators without changing the three-place product.
In the first basis the resulting integral vectors have maximum norm
$\exp(O(N))$ by the recurrence. In dimension one the product
formula already contradicts the estimate. In higher dimension the
[rational $p$-adic Subspace Theorem][S] puts the vectors in a finite
union of proper rational subspaces, contradicting minimality.
Reversing time and interchanging two and three proves the second
half of (6).

A bounded number of hits in §3 allows only boundedly many broken
steps, including the $K$ endpoint dates. For binary use the second
inequality in (6), and for ternary and (1) the first. This proves
the unbounded-count assertions.

## 5. The two leading coefficients cannot be improved

Fix any window width. Choose a homogeneous digit (zero or $B-1$)
whose constant string cannot contain the requested word.
The following examples can make all the windows constant on the
stated ranges. They vary the launch with $d$.

* In binary take $x_0=2^k\pm1$ with $k$ sufficiently large compared
  with $d$. For the plus sign the successive odd states are
  $3^t2^{k-2t}+1$, as long as the remaining two-power exponent is
  at least one. For the minus sign they are $3^t2^{k-t}-1$.
  On $0\le t\le\lfloor d/\gamma\rfloor$ the top integer
  factor $3^t\le2^d$ has at most $d+1$ binary digits. After
  skipping the leading digit and $d$ further digits, these states
  have arbitrarily long blocks of zeros or ones respectively.
* In ternary put $N=\lfloor\gamma d\rfloor$ and
  $x_0=2^N3^k\pm L$ with $L=3^{N+1}$ and $k$ sufficiently large.
  With $q_t$ the actual number of odd departures through step $t$,
  meaning on $[0,t)$, each state is
  $2^{N-t}3^{q_t}3^k$ plus an error of the chosen sign.
  Indeed, dividing by the multiplier $3^{q_t}/2^t$, the cumulative
  additive correction lies between zero and
  $\sum_{l<t}2^l/3< L$. The actual error is bounded in terms of
  $N$ alone. Absorb $3^{q_t}$ into the trailing power $3^{k+q_t}$.
  The remaining leading factor
  $2^{N-t}\le3^d$ has at most $d+1$ digits. As in binary, a small
  positive error gives zeros and a small negative error gives twos.

In either example subtracting from a single leading unit can shorten
the full digit length by one. The long block of maximal digits then
begins at the leading position itself, so the required window is
still constant.

The deadline does not prescribe any one final digit, and the tests
need a bounded buffer of additional digits. The high states of
both possible kinds of Collatz exceptions could meet all these
deadlines. See [Bands](BANDS.md) for interval frequencies at
shallower moving depths, [paper 170](https://rstation.ai/problems/collatz/papers/170)
for height-averaged binary windows and [paper 203](https://rstation.ai/problems/collatz/papers/203)
for words among a fixed number of leading digits. No priority claim
is intended. [check_deadline.py](check_deadline.py) tests the two
rounded clocks, an explicit finite version of (2), and the examples.

[F]: https://math.huji.ac.il/~mhochman/courses/TD2022/notes-v3.pdf#page=91
[S]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
